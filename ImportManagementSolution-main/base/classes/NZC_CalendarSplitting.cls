/**
 * Created by mverigin on 8/14/24.
 */

public with sharing class NZC_CalendarSplitting {

    public class dateWrapper {
        public Date startDate;
        public Date endDate;
        public String periodName;

        public dateWrapper(Date incomingStartDate, Date incomingEndDate, String incomingName) {
            startDate = incomingStartDate;
            endDate = incomingEndDate;
            periodName = incomingName;
        }
    }

    @TestVisible
    private List<Period> cachedPeriods;
    @TestVisible
    private Date earliestDate;
    @TestVisible
    private Date latestDate;

    private String startDateFieldName = NZC_ImportRecordConstants.FIELD_EUR_START_DATE;
    private String endDateFieldName = NZC_ImportRecordConstants.FIELD_EUR_END_DATE;

    private final List<SObject> gapRecords;
    public final List<List<NZC_CalendarSplitting.dateWrapper>> gapsFound;


    public NZC_CalendarSplitting(List<SObject> recordsToGapFind) {
        gapRecords = recordsToGapFind;
        gapsFound = new List<List<dateWrapper>>();
    }

    public void setDateFieldNames(String incomingNameStartDate, String incomingNameEndDate) {
        startDateFieldName = incomingNameStartDate;
        endDateFieldName = incomingNameEndDate;
    }

    // get fiscal dates
    @TestVisible
    private void queryCustomFiscalPeriods() {
        Date incomingStartDate = earliestDate;
        Date incomingEndDate = latestDate;

        String query = 'SELECT Type, StartDate, EndDate, PeriodLabel, FullyQualifiedLabel FROM Period WHERE Type = \'Month\'';

        if (incomingStartDate != null) {
            query += ' AND EndDate >=: incomingStartDate';
        }

        if (incomingEndDate != null) {
            query += ' AND StartDate <=: incomingEndDate';
        }

        query += ' ORDER BY StartDate ASC';
        cachedPeriods = Database.query(query);
    }

    public void findGaps() {
        getDateBounds();
        System.debug('earliest date ' + earliestDate);
        System.debug('latest date ' + latestDate);
        queryCustomFiscalPeriods();
        System.debug(cachedPeriods.size());
        System.debug('earliest cache date ' + cachedPeriods[0].StartDate);
        System.debug('latest cache date ' + cachedPeriods[cachedPeriods.size()-1].EndDate);

        for (SObject gapRecord : gapRecords) {
            List<NZC_CalendarSplitting.dateWrapper> recordGaps = new List<NZC_CalendarSplitting.dateWrapper>();
            System.debug('iterating');
            //binary search to find start bounds
            Date dateToSearch = (Date) gapRecord.get(startDateFieldName);
            System.debug('searching ' + dateToSearch);

            if (dateToSearch == null) {
                gapsFound.add(recordGaps);
                continue;
            }

            Integer leftIdx = 0;
            Integer rightIdx = cachedPeriods.size()-1;
            Integer searchIdx;
            // search for relevant fiscal period
            while (leftIdx <= rightIdx) {
                searchIdx = Integer.valueOf((leftIdx + rightIdx)/2);
                Date foundStartDate = (Date) cachedPeriods[searchIdx].get('StartDate');
                Date foundEndDate = (Date) cachedPeriods[searchIdx].get('EndDate');

                if (dateToSearch >= foundStartDate) {
                    //go right
                    if (dateToSearch <= foundEndDate) {
                        // found match
                        break;
                    }
                    leftIdx = searchIdx + 1;
                }
                else {
                    // go left
                    rightIdx = searchIdx - 1;
                }
            }

            if (gapRecord.get(endDateFieldName) == null) {
                // procurement item or bad dates on EUR
                recordGaps.add(new dateWrapper((Date)
                        cachedPeriods.get(searchIdx).get('StartDate'),
                        (Date) cachedPeriods.get(searchIdx).get('EndDate'),
                        (String) cachedPeriods.get(searchIdx).get('FullyQualifiedLabel')));
                gapsFound.add(recordGaps);
                continue;
            }
            System.debug('Search match ' + cachedPeriods.get(searchIdx));

            Date finalEndDate = (Date) gapRecord.get(endDateFieldName);
            // find exactly how many time slices to create
            while(true) {
                // use newest start date
                Date gapStart = dateToSearch > (Date) cachedPeriods.get(searchIdx).get('StartDate')?
                        dateToSearch : (Date) cachedPeriods.get(searchIdx).get('StartDate');

                Date endOfMonth = gapStart.toStartOfMonth().addDays(Date.daysInMonth(gapStart.year(),gapStart.month())-1);

                if (finalEndDate <= (Date) cachedPeriods.get(searchIdx).get('EndDate') && finalEndDate <= endOfMonth) {
                    // finished loop
                    recordGaps.add(new dateWrapper(gapStart, finalEndDate, (String) cachedPeriods.get(searchIdx).get('FullyQualifiedLabel')));
                    break;
                } else {
                    // use earliest end date
                    if (endOfMonth < (Date) cachedPeriods.get(searchIdx).get('EndDate')) {
                        // if calendar is earliest don't increment period set date to search to this date + 1
                        recordGaps.add(new dateWrapper(gapStart, endOfMonth,  (String) cachedPeriods.get(searchIdx).get('FullyQualifiedLabel')));
                        dateToSearch = endOfMonth.addDays(1);
                        continue;
                    }
                    recordGaps.add(new dateWrapper(gapStart, (Date) cachedPeriods.get(searchIdx).get('EndDate'),  (String) cachedPeriods.get(searchIdx).get('FullyQualifiedLabel')));
                    //move to next period
                    searchIdx += 1;
                }
            }
            gapsFound.add(recordGaps);
            System.debug('gaps for this record ' + recordGaps.size());
        }
        System.debug('gaps total ' + gapsFound.size());
    }

    @TestVisible
    private void getDateBounds() {
        if (gapRecords.size() < 1) return;

        earliestDate = (Date) gapRecords[0].get(startDateFieldName);
        latestDate = (Date) gapRecords[0].get(endDateFieldName);

        for (SObject gapRecord : gapRecords) {
            if (((Date) gapRecord.get(startDateFieldName)) < earliestDate) {
                earliestDate = (Date) gapRecord.get(startDateFieldName);
            }

            if (((Date) gapRecord.get(endDateFieldName)) > latestDate) {
                latestDate = (Date) gapRecord.get(endDateFieldName);
            }
        }
    }
}