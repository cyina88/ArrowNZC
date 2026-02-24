/**
 * Created by mverigin on 8/14/24.
 */

@IsTest
private class NZC_CalendarSplittingTest {

    @IsTest
    static void testCalendarExceedsRecordRange() {
        List<SObject> gapRecords = new List<SObject>{
                new VehicleAssetEnrgyUse(StartDate = Date.today().addMonths(-12), EndDate = Date.today())
        };

        NZC_CalendarSplitting calSplit = new NZC_CalendarSplitting(gapRecords);

        Test.startTest();
        calSplit.getDateBounds();
        calSplit.queryCustomFiscalPeriods();
        Test.stopTest();

        Assert.isTrue(calSplit.earliestDate >= calSplit.cachedPeriods[0].StartDate, 'cached dates should be earlier then record start');
        Assert.isTrue(calSplit.latestDate <= calSplit.cachedPeriods[calSplit.cachedPeriods.size()-1].EndDate, 'cached dates should be Later then record end');
    }

    @IsTest
    static void testGapFind() {
        Integer minimumGapsExpected = 6;

        List<SObject> gapRecords = new List<SObject>{
                new VehicleAssetEnrgyUse(StartDate = Date.today().addMonths(-minimumGapsExpected), EndDate = Date.today()),
                new VehicleAssetEnrgyUse(StartDate = Date.today(), EndDate = Date.today().addMonths(minimumGapsExpected))
        };

        NZC_CalendarSplitting calSplit = new NZC_CalendarSplitting(gapRecords);

        Test.startTest();
        calSplit.findGaps();
        Test.stopTest();

        for (Integer i = 0; i < calSplit.gapsFound.size() -1 ; i++) {
            List<NZC_CalendarSplitting.dateWrapper> gapList = calSplit.gapsFound[i];
            Assert.isTrue(minimumGapsExpected < gapList.size(), 'did not find any gaps');

            for (NZC_CalendarSplitting.dateWrapper gap : gapList) {
                Assert.isTrue((Date) gapRecords[i].get('StartDate') <= gap.startDate, 'Gap should never be before start date');
                Assert.isTrue((Date) gapRecords[i].get('EndDate') >= gap.endDate, 'Gap should never be after end date');
            }
        }
    }

    @IsTest
    static void testGapFind_missingDates() {
        List<SObject> gapRecords = new List<SObject>{
                new VehicleAssetEnrgyUse(StartDate = null, EndDate = null),
                new VehicleAssetEnrgyUse(StartDate = Date.today().addMonths(-6), EndDate = Date.today().addMonths(6))
        };

        NZC_CalendarSplitting calSplit = new NZC_CalendarSplitting(gapRecords);

        Test.startTest();
        calSplit.findGaps();
        Test.stopTest();

        Assert.areEqual(gapRecords.size(), calSplit.gapsFound.size());
        Assert.areEqual(0, calSplit.gapsFound[0].size(), 'expected no gaps for missing dates');
        Assert.areNotEqual(0, calSplit.gapsFound[1].size(), 'expected gaps for filled dates');
    }

    @IsTest
    static void testAlternateFieldName() {
        String startName = NZC_ImportRecordConstants.FIELD_IMPORT_START_DATE;
        String endName = NZC_ImportRecordConstants.FIELD_IMPORT_END_DATE;

        ImportRecord__c testRecord = new ImportRecord__c();
        testRecord.put(startName, Date.today().addMonths(-5));
        testRecord.put(endName, Date.today());

        List<SObject> gapRecords = new List<SObject>{
               testRecord
        };

        NZC_CalendarSplitting calSplit = new NZC_CalendarSplitting(gapRecords);
        calSplit.setDateFieldNames(startName, endName);

        Test.startTest();
        calSplit.findGaps();
        Test.stopTest();

        Assert.areNotEqual(0, calSplit.gapsFound.size(), 'no gaps found');
        Assert.areNotEqual(0, calSplit.gapsFound[0].size(), 'no gaps found');
    }

    @IsTest
    static void testHitMonthEndBeforePeriodEnd() {
        //TODO fill in
    }
}