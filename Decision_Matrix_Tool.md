# Decision Matrix Tool
## Interactive Decision Framework for Solution Selection

**Date:** February 11, 2026  
**Purpose:** Step-by-step decision tool to select the optimal solution

---

## Step 1: Budget Assessment

### What is your implementation budget?

- [ ] **< $30,000** → Go to Step 2A
- [ ] **$30,000 - $60,000** → Go to Step 2B
- [ ] **$60,000 - $85,000** → Go to Step 2C
- [ ] **> $85,000** → Go to Step 2D

---

## Step 2: Timeline Assessment

### Step 2A: Budget < $30K

**When do you need this solution live?**

- [ ] **< 2 months** → ✅ **v3.0 Minimal** ($18-28K, 1 month)
- [ ] **2-4 months** → ✅ **v3.0 Minimal** + Consider enhancements later
- [ ] **4+ months** → Consider **v2.1 Simplified** if budget allows

**Score:** v3.0 Minimal = Best fit

---

### Step 2B: Budget $30-60K

**When do you need this solution live?**

- [ ] **< 2 months** → ✅ **Import Mgmt + v3.0** ($42-56K, 1.5 months)
- [ ] **2-4 months** → ✅ **Import Mgmt + v3.0** ($42-56K, 1.5 months)
- [ ] **4+ months** → Consider **v2.1 Simplified** ($58-83K, 5 months)

**Score:** Import Mgmt + v3.0 = Best fit

---

### Step 2C: Budget $60-85K

**When do you need this solution live?**

- [ ] **< 4 months** → ✅ **Import Mgmt + v3.0** + Enhancements ($42-56K + enhancements)
- [ ] **4-6 months** → ✅ **v2.1 Simplified** ($58-83K, 5 months)
- [ ] **6+ months** → Consider **v2.0 Complex** if budget allows

**Score:** v2.1 Simplified = Best fit

---

### Step 2D: Budget > $85K

**When do you need this solution live?**

- [ ] **< 6 months** → ✅ **v2.1 Simplified** ($58-83K, 5 months)
- [ ] **6+ months** → ✅ **v2.0 Complex** ($82-117K, 7 months)

**Score:** v2.0 Complex = Best fit

---

## Step 3: Organization Size Assessment

### How many employees does your organization have?

- [ ] **< 500 employees** → Add 1 point to v3.0 Minimal
- [ ] **500-5,000 employees** → Add 1 point to Import Mgmt + v3.0 or v2.1
- [ ] **> 5,000 employees** → Add 1 point to v2.0 Complex

---

## Step 4: Platform Count Assessment

### How many platforms/locations need quarterly reporting?

- [ ] **1-3 platforms** → Add 1 point to v3.0 Minimal
- [ ] **4-10 platforms** → Add 1 point to Import Mgmt + v3.0 or v2.1
- [ ] **10+ platforms** → Add 1 point to v2.0 Complex

---

## Step 5: Automation Requirements

### What level of automation do you need?

- [ ] **None - Manual is OK** → Add 1 point to v3.0 Minimal
- [ ] **Basic - Some automation helpful** → Add 1 point to Import Mgmt + v3.0 or v2.1
- [ ] **Full - Complete automation required** → Add 1 point to v2.0 Complex

---

## Step 6: Regulatory Requirements

### What are your regulatory/compliance requirements?

- [ ] **None/Minimal** → Add 1 point to v3.0 Minimal
- [ ] **Moderate - Some reporting needs** → Add 1 point to v2.1 Simplified
- [ ] **High - CSRD, TCFD, Evidence management** → Add 1 point to v2.0 Complex

---

## Step 7: User Experience Requirements

### How important is user experience?

- [ ] **Basic UI is acceptable** → Add 1 point to v3.0 Minimal
- [ ] **Better UX would help adoption** → Add 1 point to Import Mgmt + v3.0
- [ ] **Excellent UX is critical** → Add 1 point to v2.1 or v2.0

---

## Step 8: Scalability Requirements

### How much do you expect to grow?

- [ ] **Stable - No major growth expected** → Add 1 point to v3.0 Minimal
- [ ] **Moderate growth - 2-3x in 3 years** → Add 1 point to Import Mgmt + v3.0 or v2.1
- [ ] **Rapid growth - 5x+ in 3 years** → Add 1 point to v2.0 Complex

---

## Step 9: Integration Requirements

### Do you need integration with NZC objects?

- [ ] **No - Standalone solution** → Add 1 point to v3.0 Minimal
- [ ] **Yes - Link to NZC objects** → Add 1 point to v3.1 Enhanced (+15h)
- [ ] **Yes - Link to carbon footprints** → Add 1 point to v3.2 Enhanced (+9.5h)

---

## Step 10: Energy Use Automation

### Do you need to automate quarterly carbon footprint creation from energy use?

- [ ] **No - Manual entry is OK** → No additional points
- [ ] **Yes - Aggregate to KPIs** → Add Option 8A (+12-15h)
- [ ] **Yes - Create CFR records** → Add Option 8B (+20-25h)

---

## Scoring Summary

### Calculate Your Scores

| Option | Points | Total |
|--------|--------|-------|
| **v3.0 Minimal** | ___ | ___ |
| **Import Mgmt + v3.0** | ___ | ___ |
| **v2.1 Simplified** | ___ | ___ |
| **v2.0 Complex** | ___ | ___ |

### Highest Score = Recommended Option

---

## Enhancement Options (Add to Base Option)

### If you selected v3.0 Minimal or Import Mgmt + v3.0:

**Consider adding:**

1. **v3.1 Enhanced** (+15h, +$2.25-3K)
   - Better NZC object integration
   - Source data formula fields
   - Better traceability

2. **v3.2 Enhanced** (+9.5h, +$1.43-1.9K)
   - Carbon footprint integration
   - Comprehensive emission source coverage

3. **Option 8A** (+12-15h, +$1.8-3K)
   - Auto-aggregate energy use to KPIs
   - Reduces manual entry

4. **Option 8B** (+20-25h, +$3-5K)
   - Create quarterly CFR records
   - Intensity metrics in Lightning reports

---

## Decision Matrix Table

### Quick Reference Matrix

| Criteria | Weight | v3.0 Minimal | Import Mgmt + v3.0 | v2.1 Simplified | v2.0 Complex |
|----------|--------|--------------|-------------------|-----------------|--------------|
| **Budget** | High | ✅✅✅ | ✅✅ | ✅ | ❌ |
| **Timeline** | High | ✅✅✅ | ✅✅ | ✅ | ❌ |
| **Complexity** | Medium | ✅✅✅ | ✅✅ | ✅ | ❌ |
| **Automation** | Medium | ❌ | ⚠️ | ✅ | ✅✅✅ |
| **Scalability** | Medium | ⚠️ | ✅ | ✅✅ | ✅✅✅ |
| **User Experience** | Medium | ⚠️ | ✅✅ | ✅✅ | ✅✅✅ |
| **Features** | Low | ⚠️ | ✅ | ✅✅ | ✅✅✅ |
| **Maintenance** | Low | ✅✅✅ | ✅✅ | ✅ | ❌ |

**Legend:**
- ✅✅✅ = Excellent
- ✅✅ = Good
- ✅ = Acceptable
- ⚠️ = Limited
- ❌ = Poor

---

## Recommended Decision Path

### Path 1: Start Simple, Scale Up

```
Month 1:  v3.0 Minimal ($18-28K)
    ↓
Q1-Q2:    Use and evaluate
    ↓
Month 7:  Decision Point
    ├─ Working well → Stay with v3.0
    ├─ Need better UX → Add Import Mgmt (+40h)
    ├─ Need automation → Upgrade to v2.1 (+$45-70K)
    └─ Need full features → Upgrade to v2.0 (+$65-90K)
```

**Benefits:**
- ✅ Lowest initial investment
- ✅ Learn actual needs
- ✅ Upgrade based on real feedback
- ✅ Save money vs. over-engineering

---

### Path 2: Balanced Approach

```
Month 1-2:  Import Mgmt + v3.0 ($42-56K)
    ↓
Q1-Q2:      Use and evaluate
    ↓
Month 7:    Decision Point
    ├─ Working well → Stay with current
    ├─ Need more automation → Upgrade to v2.1 (+$20-30K)
    └─ Need full features → Upgrade to v2.0 (+$40-60K)
```

**Benefits:**
- ✅ Better UX from start
- ✅ Self-service bulk import
- ✅ Still reasonable cost
- ✅ Upgrade path available

---

### Path 3: Full-Featured from Start

```
Month 1-7:  v2.0 Complex ($82-117K)
    ↓
    Full automation and features
```

**Benefits:**
- ✅ Complete solution
- ✅ No upgrades needed
- ✅ Enterprise-grade

**Drawbacks:**
- ❌ Highest cost
- ❌ Longest timeline
- ❌ May include unused features

---

## Final Recommendation

### 🎯 **Recommended: Path 1 (Start Simple, Scale Up)**

**Why:**
1. **Lowest Risk:** Small initial investment
2. **Fast Value:** Live in 1 month
3. **Learn First:** Understand actual needs
4. **Upgrade Path:** Can add features later
5. **Prove Value:** Test with real data

**Expected Outcome:**
- **Best Case:** Stay with v3.0, save $40-55K
- **Worst Case:** Upgrade later, still save vs. starting with v2.1

---

## Next Steps

1. **Complete the scoring above**
2. **Review recommended option**
3. **Consider enhancement options**
4. **Finalize decision**
5. **Proceed with implementation**

---

*Use this decision matrix to systematically evaluate all options and select the best solution for your organization.*
