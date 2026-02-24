/**
 * Created by mverigin on 12/23/22.
 */

public with sharing class NZC_Logging {

    private static Boolean doLog{
        get {
            if (doLog == null) doLog = NZCMasterSettings__c.getOrgDefaults()?.DoLog__c;
            return doLog;
        }
        set{
            doLog = value;
        }
    }

    public static void log(String msg) {
        if (doLog) System.debug(msg);
    }

    public static void log(String msg, Object data) {
        if (doLog) System.debug(msg + ' ' + JSON.serializePretty(data));
    }
}