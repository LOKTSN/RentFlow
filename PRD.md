Hello Claude. As a Senior Product Manager with two decades of experience, I’m handing over the **RentFlow Product Requirements Document (PRD)**. We are building this for the **2026 Hong Kong Web3 Ideathon**, focusing on **Track 1: FinTech Solutions for Personal Spending and Savings**.

Our goal is to build a "High-Innovation, High-Viability" protocol that solves the HK student rental liquidity crunch. We are moving away from speculative crypto and toward **Real-World Asset (RWA) Securitization**.

---

# Product Requirements Document (PRD): RentFlow Protocol

## 1. Executive Summary
**RentFlow** is an AI-underwritten RWA protocol that securitizes rental contracts into liquid assets. It enables **"Rent-Now-Pay-Later" (BNPL)** for students and **"Guaranteed Upfront Liquidity"** for landlords by connecting HK lease receivables to global DeFi liquidity.

## 2. Target Audience & User Stories
*   **Tenant (Non-local Student):** Needs to pay 12 months' rent upfront (~HKD 200k) due to lack of local credit history.
*   **Landlord:** Wants stable cash flow and zero default risk.
*   **Investor (LP):** Seeks transparent, yield-bearing assets backed by real-world cash flows.

## 3. Functional Requirements

### 3.1 AI Underwriting & Privacy Layer (The Brain)
*   **Document Intelligence:** Must use OCR to scan University Offer Letters and Bank Statements.
*   **Privacy-Preserving Verification:** Implement **ZK-TLS** technology to verify Web2 bank credentials without exposing raw sensitive data.
*   **Dynamic Risk Scoring:** AI must output a score (**300-850 range**) based on student profiles and verified assets.

### 3.2 Assetization & RWA Protocol (The Muscle)
*   **Lease Tokenization:** Convert a signed 12-month lease into a **Non-Fungible Token (NFT)**.
*   **Risk-Graded Pooling:** Automatically allocate Lease NFTs into **Prime**, **Standard**, or **Growth** pools based on AI risk scores.
*   **Structured Tranching:** Smart contracts must issue **Senior (80%)** and **Junior (20%)** bond-like instruments for each pool.
    *   *Senior Tranche:* Low risk (protected by Junior), target 4-6% yield.
    *   *Junior Tranche:* High risk (first-loss), target 10-15% yield.

### 3.3 Payment & Settlement Layer (The Highway)
*   **Stablecoin Integration:** Use regulated stablecoins (e.g., **USDC**) for all rent payments, landlord advances, and investor distributions.
*   **Yield Generation:** Idle security deposits must be staked in **ERC-4626 Vaults** (e.g., Aave/Compound) to generate 4-5% APY.

### 3.4 Incentive & Governance Layer
*   **Native Token Utility:** The $RENT token shall provide fee discounts for tenants, staking rewards for investors, and governance voting.
*   **Value Capture:** Implement a protocol-based buyback and burn mechanism using a portion of service fee profits.

## 4. Technical Architecture (MVP Scope)
| Component | Technology / Standard |
| :--- | :--- |
| **Blockchain** | EVM-compatible L2 (e.g., Arbitrum/Polygon) for low fees. |
| **Asset Standard** | ERC-721 for Lease NFTs; ERC-20 for Bonds and Native Token. |
| **Vault Standard** | **ERC-4626** for standardized yield-bearing vaults. |
| **AI/Privacy** | Python for risk engine; **ZK-TLS/ZK-Proofs** for off-chain document attestation. |

## 5. Non-Functional Requirements
*   **Security:** Multi-sig wallets for protocol treasury; time-locks on smart contract upgrades.
*   **Transparency:** All fund flows and default rates must be auditable on-chain in real-time.
*   **Scalability:** Architecture must support expansion from HK students to the **Greater Bay Area** lease verticals.

## 6. Business Logic & KPIs (For Developer Awareness)
*   **Revenue Streams:** Tenant service fees (6-12% APR), Landlord discount premiums (2-4%), and DeFi yield on deposits.
*   **Risk Buffer:** 5% of total revenue is set aside in a **Risk Reserve Fund**.
*   **Year-1 Goal:** Reach **$5M USD in Assets Under Management (AUM)**.

---

**Developer Instructions:**
Claude, your first task is to focus on the **Frontend MVP Prototype**. We need to visualize the **AI Scan UI** (generating a credit score), the **Asset View** (the minted Lease NFT), and the **Yield Dashboard**. Ensure the UI reflects the "Trust and Innovation" required to win the 25% Innovation score.

**Are you ready to begin the Vibe Coding for the Frontend MVP?**