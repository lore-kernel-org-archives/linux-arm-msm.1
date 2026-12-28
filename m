Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441750;
	b=1a7r/LQ24zowcAk7dc/AqgImnXcmQxDpcZKdXkzr4jNvbpd/OhPkF73YfdjQvI/w432C
	 FN5m2r2X4gxcX9HzQJ9giAbQHPCnkxGnZfhyBDowviiOlB3GQJg8HcTCRFddbEg6GKbXN
	 JJgygA/ZOtabQDNQ4u/VpphFXP/oTDjGS7W6nYa/9fxnLPflIhh+bO/qjgAw/BpOWWtqh
	 LeiTzl2RG4EiPHHpOiBtjILDXXWnKZE244muUSwla/ItDmYwhxJeyKcJJuUlCFyZ1pWhT
	 xQ66BasDS0BBBcqO6Z9qU8FFnTvwilBC2sUoNrDGt4y2sNGloCEAfv4BgCum/zP34UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0KNpRTy39Puw3IuwCzfZ8n7jvm4IiETJMFBSO2rA5ao=;
	b=T8x1Uaw3E0u/QsPt2KrGbLQnQuIfDYG/+tQ/8/PruvzrqagfYMnI+jH/eKhoYmb/8dPb
	 dI0GMapnPQYStuFP4rBCOP9BUYnG6TTWA+Rr4tMV15gqMimj76D6kShftiI1ad3LFOlX5
	 DBosg3t7pUguzAO4WjZ7B/riFHghR6dL5JDT2AOq6fZIXnC4OgFLXE+8Koan6Ew4qIM0g
	 b30Lh5mKT9Z2SxPozCEtxl3476HtunvqndUes9SmwJiQwAtXFpcj+PyZCBc0jpSyfTrsy
	 L41/ia1/6cbqhNH41AT2QhEdDfN7a18nAueVQA+p0oP5oZly383FVqQyJhS0sJPOvqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aw/jqf/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASAxVoWE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FD9606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 07:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66FD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aw/jqf/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASAxVoWE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pPXW3817666
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 07:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0KNpRTy39Puw3IuwCzfZ8n7jvm4IiETJMFB
	SO2rA5ao=; b=aw/jqf/7ZF2jC32rFW/60OVG048WcVoIEBHIhT0lXr2Gr4Eo2qg
	ba5pG1cMbjnA81ruC46u6M70L1t5RqxRMR4GlVU1kvSUyI0sg051JSRB4zyO3cdv
	Al1NZ/W5alf60spIicf0btqg2mF94kwRYjHlQ9pNAXIZkxWa5FtJLDzoUf83OJOc
	1y/rhD91dqh9YXp6pS5TWPGx52mo8PCgYEtMSw12HqghcsGvxmhdFQW7zG+a/XNv
	+oxPDgDQ6HdUnvHiLxIsVn7Z996CQs3KNzCvBybwsJ1rwBYzc38x2QjG9BvPJY0i
	SKMmvDgBxntcKqZGmxq5LirCzaSWXv/orng==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ymarr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 07:09:08 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so2621883b3a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 23:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798441747; x=1799046547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KNpRTy39Puw3IuwCzfZ8n7jvm4IiETJMFBSO2rA5ao=;
        b=ASAxVoWELjhB1p9iPo3RF72eLmIkLXMPv9eONxQq+tMdKG4qNKBLCfoul7TCvtuzqk
         rmmR/fuOd5SlxoakGZ5qM0UIl+Dyt5IN2pa69GS+t3x4wV/WiLTDedNzW7gIH07nEzNp
         hKWdoBa3WNxqdmDhJxnHNHwhyQc8aYIasWslylQiyKIYLy4stJQOJ64xQpwkHb0+nX7c
         srAjqWhKvu7WlxSeouZlm8qCyQCExV3UJAtjvgx75VHmJBhlYTNKtmTkH6dBcGDg0Y63
         bvSOMWkBXQsFW/Ss5wLi3O/jbrr9uN3wejk8cmXaL7dBqLs5goc4jlRggPvSlbND6ept
         7HQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441747; x=1799046547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KNpRTy39Puw3IuwCzfZ8n7jvm4IiETJMFBSO2rA5ao=;
        b=wi5F+7r51ZHbXsSAaoUFTmw/o7IMpp4t6ifhJwXpFnchCFp+oySnyiaumG/ticIrww
         c71gMIPPvNclxk/jKNKllPT294cwwJF68EuRCTajqyfhwoFvDyk/F8JlgOvR6alkNKSi
         H9X/x7EIILKITDKyQV5VtLeB4RKG3Y1TNc4mP+e38GBK4iSL7m80bUJkrVZJhFbJK8WZ
         E7tWAkYPKUdRL6bce6sFYKcaQfdVjfIsZ7ZaDP6p20OqVUXYVGfbhq8BqCNKPwNWsMNC
         Nhr2dorhhhlC2YcX5HInbiMLOycQ9omSyj1twGeIMLzXaWd4ZO5/PeR7fO63Vbopa9y3
         ZE0Q==
X-Forwarded-Encrypted: i=1; AL+hErEy10dD8eBgq6cL5yoU3q6WdJYgpTOFDbJlsuGrUyKtXIaIuGuyRsYS/kkSslaHsQs6KGI65sp9LxKyvXeI@vger.kernel.org
X-Gm-Message-State: AB4q+uHd9yA8VExKsBTByHDPtGXL5YFrshhuefPBF/ro25PYUdTwkOlv
	lw4kDY4OsomHTFH92ma1x0N3Pl73LsNumFid/ROsnzMR3dW3mugPLJ1CN3NKXdAjzg1TcZerLXl
	Xe50Jt5dWzfFxeTid9OGQq8v+t663iCUbsTJZzXuQqLhrgIDWlm/+0fzlLx9yz7IdZ/WF
X-Gm-Gg: AZFdTZexaI3RuTzT9ghuwJrTQusyxSeqK4m0KrdcAyb17O4Fm9XvNTGL7a7UW+3EO42
	FLtnaAxMOBoauVA7OUP2SVClUTAYQx59yINgSdLOEmmep5QiqfD8kz4lLR8+6FPglBd1p4C518n
	3Q4D4liGw8pd3dYck1yL74SK00oWFi7j6iruD+LdGU3skMp7vC/uelf3bZSdmCrSOEhm6ynIJU/
	HjfgHg40S/NUpwHnWKfZZHdc9xLhqjaQW+1bkyZZtOXG4nIkAwT09syia3hxluC1THKOBy06dQ4
	UYEWWs9BdO+//PSWjhntAZ7Nvn8x4L+NZzwHNmG3M92/n46jiHfBx2sr9diRSGgruHfu3JQVZZc
	ER/RDF5DXZSD01waE6xnP54n0yYI1wOGnPjy2WHcI8zWxOVyrC8a9ozk5zRJZri41pkcZm6xIAy
	9og7TNGuXdSw==
X-Received: by 2002:aa7:8886:0:b0:8f2:3438:5b3d with SMTP id d2e1a72fcca58-8f274dc5ef0mr16084101b3a.43.1798441746766;
        Sun, 27 Dec 2026 23:09:06 -0800 (PST)
X-Received: by 2002:aa7:8886:0:b0:8f2:3438:5b3d with SMTP id d2e1a72fcca58-8f274dc5ef0mr16084084b3a.43.1798441746280;
        Sun, 27 Dec 2026 23:09:06 -0800 (PST)
Received: from hu-vnama-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm19620070b3a.52.2026.12.27.23.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:09:05 -0800 (PST)
From: naidu nama <naidu.nama@oss.qualcomm.com>
To: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        konrad.dybcio@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
        nabige.aala@oss.qualcomm.com, ritesh.kumar@oss.qualcomm.com,
        esteuwu@proton.me, ronak.raheja@oss.qualcomm.com,
        krishna.chundru@oss.qualcomm.com
Cc: naidu nama <naidu.nama@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
Subject: [PATCH] phy: qcom: qmp-combo: select active DP TX block based on lanes
Date: Mon, 28 Dec 2026 12:38:54 +0530
Message-ID: <20261228070856.1339446-1-naidu.nama@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfX8tfXP7mWDjsU
 m/ZxUuKl5emGEbxDp27ncOm6RDjS4IbibhOYh/kwQAnlvjjQ90Y7WeR6ffAb6QkkN3VNC05WCiY
 0px45QhcDviyH52PIjFYk96tCc7fuGc=
X-Proofpoint-ORIG-GUID: bsLxETDshg2su_gVsdtcZ1gykRZnLRbe
X-Proofpoint-GUID: bsLxETDshg2su_gVsdtcZ1gykRZnLRbe
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b320b14 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=4PlCWb5gbN4MSf833pUA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfX54bKp+2uw9lt
 7dZgmPRKZ+Rl4gMmFLYWdFpfycWWVAB1oEHdO3m2uAOZ98LM1Jj5GFKmIzMJ5N43QRX+BhCwgeq
 3nG8iV6mJ/bftjQ8d5lqwjpnNNJRaHyImDpFQu7UKY+Onl5KOAj1n3PvU7nK7HP3S2v2kCtahX9
 k3mQOnctwksq8bDejugvmGYGQMwaQ8n1I5B7iy32+ndDdEedzO4wcQuSsDSqArhzIaxGTtNMJLT
 Q732CIopWFjS2TVK3zx7vKvFXsgrbpQsZQttbOapbXe0ci0hHrkkrPrkQmLc2APvpRDDXGhlt23
 Hx+gIUYZZw8YC2V0unz+jkg4eJ8XClm8gRf1K01mJGZRqywpPStwzNrszNnsOtVypb32iUFStYl
 KIES4kklF1wsQV/AKK+Iwu9cN81+q+PY13ikIJBFRa8D3CtI/5OjJxcrJqH9lDvXx2P76pYbrMm
 9x1JdIYNYSWi5img3MQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280027

The QMP combo PHY uses connector orientation to select the DP TX path in
reduced-lane modes. Avoid programming the inactive TX block when
DP uses fewer than four lanes.

Added a TX mask: select TX0 for reverse orientation and
TX1 for normal orientation in 1- and 2-lane modes, and select both
blocks for 4-lane mode. Apply the mask consistently to the DP TX
initialization table, drive and emphasis settings, and  PHY
configuration.

Keep the feature opt-in so other QMP combo PHY variants retain their
existing behavior.

---
This series is dependent on below series:
https://lore.kernel.org/all/20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com/

Signed-off-by: naidu nama <naidu.nama@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 84 ++++++++++++++++++-----
 1 file changed, 68 insertions(+), 16 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index e609815019dc..d830c1ee3076 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2616,6 +2616,8 @@ struct qmp_phy_cfg {
 
 	/* true, if PHY needs delay after POWER_DOWN */
 	bool has_pwrdn_delay;
+	/* Program only the orientation-selected DP TX block for fewer than 4 lanes */
+	bool dp_tx_orientation_aware;
 
 	/* Offset from PCS to PCS_USB region */
 	unsigned int pcs_usb_offset;
@@ -3441,6 +3443,7 @@ static const struct qmp_phy_cfg sm8750_usb3dpphy_cfg = {
 
 static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.offsets		= &qmp_combo_usb43dp_offsets_v8,
+	.dp_tx_orientation_aware = true,
 
 	.serdes_tbl		= glymur_usb43dp_serdes_tbl,
 	.serdes_tbl_num		= ARRAY_SIZE(glymur_usb43dp_serdes_tbl),
@@ -3613,12 +3616,30 @@ static void qmp_v3_dp_aux_init(struct qmp_combo *qmp)
 	       qmp->dp_dp_phy + QSERDES_V3_DP_PHY_AUX_INTERRUPT_MASK);
 }
 
+static u8 qmp_combo_dp_tx_mask(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned int lanes = qmp->dp_opts.lanes;
+
+	/* Keep existing behavior for other PHYs and unsupported lane counts. */
+	if (!cfg->dp_tx_orientation_aware ||
+	    (lanes != 1 && lanes != 2 && lanes != 4))
+		return BIT(0) | BIT(1);
+
+	if (lanes == 4)
+		return BIT(0) | BIT(1);
+
+	/* CC2/reverse uses TX0 and CC1/normal uses TX1. */
+	return qmp->orientation == TYPEC_ORIENTATION_REVERSE ? BIT(0) : BIT(1);
+}
+
 static int qmp_combo_configure_dp_swing(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	unsigned int v_level = 0, p_level = 0;
 	u8 voltage_swing_cfg, pre_emphasis_cfg;
+	u8 tx_mask;
 	int i;
 
 	for (i = 0; i < dp_opts->lanes; i++) {
@@ -3642,10 +3663,18 @@ static int qmp_combo_configure_dp_swing(struct qmp_combo *qmp)
 	voltage_swing_cfg |= DP_PHY_TXn_TX_DRV_LVL_MUX_EN;
 	pre_emphasis_cfg |= DP_PHY_TXn_TX_EMP_POST1_LVL_MUX_EN;
 
-	writel(voltage_swing_cfg, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(pre_emphasis_cfg, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(voltage_swing_cfg, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(pre_emphasis_cfg, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
+	if (tx_mask & BIT(0)) {
+		writel(voltage_swing_cfg, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+		writel(pre_emphasis_cfg,
+		       qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	}
+	if (tx_mask & BIT(1)) {
+		writel(voltage_swing_cfg, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+		writel(pre_emphasis_cfg,
+		       qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	}
 
 	return 0;
 }
@@ -3959,12 +3988,17 @@ static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	u8 ln_drv_lvl;
+	u8 tx_mask;
 
 	if (qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl))
 		return;
 
-	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
+	if (tx_mask & BIT(0))
+		writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	if (tx_mask & BIT(1))
+		writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
 
 	qmp_combo_configure_dp_swing(qmp);
 
@@ -4133,6 +4167,7 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	bool reverse = (qmp->orientation == TYPEC_ORIENTATION_REVERSE);
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	u32 bias0_en, drvr0_en, bias1_en, drvr1_en;
+	u8 tx_mask;
 	u32 status;
 	int ret;
 
@@ -4140,6 +4175,8 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	if (ret < 0)
 		return ret;
 
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
 	if (dp_opts->lanes == 1) {
 		bias0_en = reverse ? 0x3e : 0x15;
 		bias1_en = reverse ? 0x15 : 0x3e;
@@ -4157,19 +4194,27 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 		drvr1_en = 0x30;
 	}
 
-	writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
-	writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
-	writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
-	writel(bias0_en, qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
-	writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
-	writel(bias1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
+	if (tx_mask & BIT(0)) {
+		writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
+		writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
+		writel(bias0_en,
+		       qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
+	}
+	if (tx_mask & BIT(1)) {
+		writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
+		writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
+		writel(bias1_en,
+		       qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
+	}
 
 	writel(0x03, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x23, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x22, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 
-	writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
-	writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	if (tx_mask & BIT(0))
+		writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	if (tx_mask & BIT(1))
+		writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
 
 	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 
@@ -4435,13 +4480,20 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *tx = qmp->dp_tx;
 	void __iomem *tx2 = qmp->dp_tx2;
+	u8 tx_mask;
 
 	mutex_lock(&qmp->phy_mutex);
 
 	qmp_combo_dp_serdes_init(qmp);
 
-	qmp_configure_lane(qmp->dev, tx, cfg->dp_tx_tbl, cfg->dp_tx_tbl_num, 1);
-	qmp_configure_lane(qmp->dev, tx2, cfg->dp_tx_tbl, cfg->dp_tx_tbl_num, 2);
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
+	if (tx_mask & BIT(0))
+		qmp_configure_lane(qmp->dev, tx, cfg->dp_tx_tbl,
+				   cfg->dp_tx_tbl_num, 1);
+	if (tx_mask & BIT(1))
+		qmp_configure_lane(qmp->dev, tx2, cfg->dp_tx_tbl,
+				   cfg->dp_tx_tbl_num, 2);
 
 	/* Configure special DP tx tunings */
 	cfg->configure_dp_tx(qmp);
-- 
2.43.0

