/**
 * Created by mverigin on 12/8/22.
 */

public with sharing class NZC_UnitConversionUtil {

    private static Map<Integer, Decimal> unitConversionMatrix {
        get {
            if (unitConversionMatrix == null) {
                createUnitConversionMatrix();
            }
            return unitConversionMatrix;
        }
        set {
            unitConversionMatrix = value;
        }
    }

    private static void createUnitConversionMatrix() {
        createUnitConversionMatrix(UnitConversionValue__mdt.getAll().values());
    }

    @TestVisible
    private static void createUnitConversionMatrix(List<UnitConversionValue__mdt> unitConversionValues) {
        unitConversionMatrix = new Map<Integer, Decimal>();

        for (UnitConversionValue__mdt units : unitConversionValues) {
            List<String> keyParams = new List<String>{
                    units.From_Unit__c.toUpperCase(),
                    units.Output_Unit__c.toUpperCase()
            };
            Integer hashKey = createHashKey(keyParams);
            if (hashKey != -1 && units.Conversion_Value__c != 0) {
                unitConversionMatrix.put(hashKey, units.Conversion_Value__c);
                reverseKeyStringList(keyParams);
                Integer reversedKey = createHashKey(keyParams);
                unitConversionMatrix.put(reversedKey, (1 / units.Conversion_Value__c));
            }
        }
    }

    public static Decimal convertUnits(Decimal incomingValue, String incomingUnit, String expectedUnit) {
        if (incomingUnit == expectedUnit) return incomingValue;
        
        Decimal factor = getConversionFactor(incomingUnit, expectedUnit);
        if (factor != null && incomingValue != null) {
            return incomingValue * factor;
        } else {
            return null;
        }
    }

    public static Decimal getConversionFactor(String fromUnit, String toUnit) {
        if (String.isBlank(fromUnit) || String.isBlank(toUnit)) return null;

        return unitConversionMatrix.get(createHashKey(new List<String>{fromUnit.toUpperCase(), toUnit.toUpperCase()}));
    }

    public static Integer createHashKey(List<String> args) {
        if (args == null || args.size() < 1) return -1;

        String combinedKey = String.join(args, '');
        return combinedKey.hashCode();
    }

    private static void reverseKeyStringList(List<String> incomingData) {
        Integer leftIdx = 0;
        Integer rightIdx = incomingData.size() - 1;
        while (leftIdx < rightIdx) {
            String extractedValue = incomingData.get(leftIdx);
            incomingData.set(leftIdx, incomingData.get(rightIdx));
            incomingData.set(rightIdx, extractedValue);

            leftIdx ++;
            rightIdx --;
        }
    }
}