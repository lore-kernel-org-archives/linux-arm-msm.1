Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186917;
	b=2af0iI8TBStAobxvVJ+vdVlG6OnZgDR//i4CHxd1sWd3XQXqIa8nExlOvPjyN5cu2+AP
	 Hv9bd6GtCiUC0+ypyuDgxDdu7tirBF1pcP8Q4A1UdPwoTdVtLqgtsq2TAFUCUfhOO/0iX
	 N76bN/QaY4tGRxI0M6ddnoZdnbJgvhTB0W0gegF/oEhDkGw+65y2SmMHzMzO9+KuGia3U
	 ganyezVRfyv5kka45vKhwOs19JKXHn0gEKo3nhan4/MW+z86FSqDab4BOzxYrW91GxqOB
	 oh1CR6Whj+lSZzMav7lqXrcb1Il6rx9bRYniysxjeAKQwuYIT9/cmDX8CpifE5nCVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
	b=xA3S0AclMFeXER69gaRB5KxC2zcUbvm3peJbQFk/fWQARVBst93vHzU5jJ8jI9vaP0CC
	 hDDXpr62GGWtk8CPevBhv9y1ofOfuvyDzPPzCoxs1jctzKm/0Oicf/zxMGmYunM3M8BJZ
	 A4AAiAIYBhzrugfZtKx1+dmUc/P2Fgf7IwhVkSdzwa1by7u1Pj9rdKiJz7s7NtoONSY9o
	 mHK3dGtRwf2PZ0HVeMwq593thA9A0OzMkNdwM2HxWFenfDZ5/D2Alckcae+cRAge+7Sl+
	 EdMNlIAJv1Tle4yniW9gUJXNjMnis7woOe8lIAasp8skcQKanKCOxeOBvyVFJPMLVKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwyKZ9qr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bpTn/A68";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C0D606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 04:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwyKZ9qr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpTn/A68
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22ugUc3687434
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 04:48:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nI
	TyMjzD/E=; b=AwyKZ9qr6QOClqbHoeDvI8T4tLmpSCamTLx8g22TKqHXM8RIaFS
	2pbpnqBBKRNoQsaNHaSh1b7x8ADM3VgIYjvbP5MNjNuj0ZEp51Gk+u1PegtScVxF
	93hLpI25foRt2pP8PCm7StEuImkcB3xEg+xEpYdKISCOjpt5T9kSbk60tnMkKf+n
	ZeFBOJNcFdgerLxajkkrgYRHfDGesL5HuY1BwXUsiPyMrTV/iQVUFLwOjHElauLb
	Kkqmz/v9tELucdfAuxcqQ4RUpFbGtoMIyxLd+o9MRW9DUeFoQQ6A+yvDW7BqjTxk
	uTZUvFzApAVsocagwxGxbuEDC4WoDBVfbbg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k09q90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:48:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14717033eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 20:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796186913; x=1796791713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
        b=bpTn/A68eyy/YWX5IamgO4egdefugOY4UjrmAjsbwn3e8EY7UaM8U+qF30nO5jEvDY
         1pbuoF1O8XCcm76F8H1clzcRUQcEzMyr5gwyNPxsbI4AYYD6PJgOWcui+42oQa6So0Sg
         xylEbG2dzOu4AOTIuNfMlPBi5bGB/imiqMbb02UlSrgfgLJnjX107pLVVpu5hgr2xTOi
         +897WtKR+wVmNmqmQaXQWRHWahayxQGMDoLnZnpxx0FmwzYKVy2gcWr42axaS8mGOdvS
         8oUIhhDjYdUQqfAfZdaPINShi4eyCKVwNrdqinFX5FI17UdZB6f/bSAafGZxLDGwFn9s
         Pz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186913; x=1796791713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
        b=DfPpZRJPMuPmQ6I73M4tPWy1QdWcG38/iHfGVbyGHqh0VNSQHexgubcXmIBcZfuSND
         7uNQo2mYp3TjO/gxt+6jWFPw5bPvgY53JxEs0NHB68Q3eHexVwlpXEUGdxMqzbET7a2Z
         eDjhv2ui7zKjVwScWCkcOQiTDf+Gbc0hOwidZYbtvjXbnfbIWnvKvLFuLK50koFsj+Bm
         eRLLYHvXwwN+KJE9D2WEzWkaFJutP77mvpkD5iC00rMQu1a1M/qjD/07zYNTvDn2WBOg
         CooueKIhhTdaomQMtyXlA6hih+lrI1pPlQt2G2YppSV4adatVBcJ2TGWgGbq6ZSZqIsf
         zdXw==
X-Gm-Message-State: APuU4Z89CUv+zaizSuM/NiJJCZ3UV24ELdfNnrmkdB4KUDhIaxO71Mix
	oeMBd4VUcpfnIM7nC5VQh/HNQlv5dejhIm/J8jeoKloyW0bW3BRi887XY+pbu0i7vbLR3Yfj4GW
	NaSMYXHRvb4wZpg1jMJVtQMM1QmJKHVkONmXOiYFumzvBt+HhW0B6qPTFtVWzVAEYROlj
X-Gm-Gg: AZFdTZcEJHkHVqr+A5n+qMnvP4DMpCZcQv0wM5GduubtqzMafUEMDJH/tgOcEaOO5hj
	/LchGhyS8EdIt8RXW6avwLXfB7Rrg0zlbXN0fzbnnvOpOd+efI8wL/oJNk/IjW3R3jI07kyGQgH
	p05l/86bpgzWAbZFDM+zqiTP92vtUS/uNSxacg2w8hNS0azMFZZyyOt93c+J0pDK8CZwoCKV6MW
	8AxN90gtCMY7DAyFI9DhgEL9ZK1v5FaLXBDd/lrQWOQUqDJZ+Q1ovbxK84E22YXA6Q2LhrSQt5G
	2HvpgMYPz5fWZabSFwEbLzkAEZdbicPUSgdyGFRA+/+y1kd65GqIS1/5C0oHOQxRWxo8YZ29u8I
	06r+7k0sZ+jj80Iar6eowrSduGl01aLAzJPAALnhn4huwpzSbGgWTYg7uJKSYgFI2LhvF2SLir2
	Dz76yy1MCeCjfnNxwH1swn1wNnFdU=
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr26770059eec.40.1796186913516;
        Tue, 01 Dec 2026 20:48:33 -0800 (PST)
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr26770037eec.40.1796186913021;
        Tue, 01 Dec 2026 20:48:33 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm140598726eec.10.2026.12.01.20.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:48:32 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        abelvesa@kernel.org, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence check
Date: Tue,  1 Dec 2026 20:48:31 -0800
Message-Id: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXyoBhj6k1ipFW
 EYjjcWph7FZ9ancVIE1OSTG4qlT93MOCxCxu/+Fay43eYsc5ao3EQU5NrqPn8RUr1s3+HkfWDLs
 OJGeo3H0KKvG0ZclkoUn6gzAhg3VXMmbfFQIH6CgaUB2poNceDoZbbzYX5/sWk/miKkKWeIo8tK
 1SmdOFYmI3nUs90TE3ZJtCwzWVy6CxqWMFhHFji8t1nYRpkM2yQT0DfQGCgNGihzB6hbixpXZM+
 tGQSbY5zNzbtZat2qDUxDzAQLI54xy6sm7UGY54VJ7c+qCoKOGoG6IWteTiKk/CeLpXbWWlZ9TD
 dSHIwnB3mRbAvg//uzmiIALcudrspUBZgiQ+gkLU/Av41qYWILD7cY0uOAWS4ocMnVliXNM6xUB
 egZKbY3NzkDB4v7KZNvQ5uVlZNan5LkBezd78KolOv99ICZSsFTfivb3eJN7FMwknjRBN9KwF7S
 198DCCkjaiNLnTBH8gA==
X-Proofpoint-GUID: qigAnZCwefQa6Q2u-3JWT9T_Y1kVdjsv
X-Proofpoint-ORIG-GUID: qigAnZCwefQa6Q2u-3JWT9T_Y1kVdjsv
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fa322 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=en5Wsr_ZPYP0Fusxmy4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXyaq8kTEnvBW/
 w1uVy+wXonradQjhNSwz7fcOGj0xb/iRK5i8H+bBdLrHXdABOrVAcza5/RINz4TspFnDiSq+7uX
 WU2Vh56d8rYDPhXn20TTqUN5Iqh4lkw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020018

The driver decides whether to clear the AON toggle enable bits by using
the USB AON toggle enable register offset as a presence indicator. On V10
PHYs, that register resides at offset 0x00 in the COM AON register space,
causing the check to evaluate false. As a result, the AON toggle bits are
never cleared.

Add a dedicated flag to indicate the presence of AON toggle registers and
use it to guard the corresponding register accesses. Also rename the
aon_toggle mapping and offsets to com_aon, as they represent the COM AON
register space rather than a single toggle register.

Fixes: eca0e717aab1 ("phy: qualcomm: qmp-combo: Add support for Hawi SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 27 +++++++++++++----------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..35fcf8681c62 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2513,7 +2513,7 @@ struct qmp_combo_offsets {
 	u16 dp_txa;
 	u16 dp_txb;
 	u16 dp_dp_phy;
-	u16 aon_toggle;
+	u16 com_aon;
 	u16 usb4_serdes;
 	u16 usb4_pcs;
 };
@@ -2592,6 +2592,7 @@ struct qmp_phy_cfg {
 	unsigned int pcs_usb_offset;
 
 	bool invert_cc_polarity;
+	bool has_aon_toggle;
 };
 
 struct qmp_combo {
@@ -2600,7 +2601,7 @@ struct qmp_combo {
 	const struct qmp_phy_cfg *cfg;
 
 	void __iomem *com;
-	void __iomem *aon_toggle;
+	void __iomem *com_aon;
 
 	void __iomem *serdes;
 	void __iomem *tx;
@@ -2749,7 +2750,7 @@ static const struct qmp_combo_offsets qmp_combo_offsets_v8 = {
 
 static const struct qmp_combo_offsets qmp_combo_offsets_v10 = {
 	.com		= 0x0000,
-	.aon_toggle	= 0x0400,
+	.com_aon	= 0x0400,
 	.txa		= 0x1400,
 	.rxa		= 0x1600,
 	.txb		= 0x1800,
@@ -3065,6 +3066,7 @@ static const struct qmp_phy_cfg hawi_usb3dpphy_cfg = {
 	.pcs_usb_tbl_num	= ARRAY_SIZE(hawi_usb3_pcs_usb_tbl),
 
 	.regs			= qmp_v10_usb3phy_regs_layout,
+	.has_aon_toggle		= true,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_l,
@@ -3428,6 +3430,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
+	.has_aon_toggle		= true,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_refgen,
@@ -4095,17 +4098,17 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 	void __iomem *pcs_aon = qmp->pcs_aon;
 	void __iomem *pcs = qmp->pcs;
 	void __iomem *com = qmp->com;
-	void __iomem *aon_toggle;
+	void __iomem *aon_base;
 	int ret;
 	u32 val;
 
 	if (!force && qmp->init_count++)
 		return 0;
 
-	if (qmp->aon_toggle)
-		aon_toggle = qmp->aon_toggle;
+	if (qmp->com_aon)
+		aon_base = qmp->com_aon;
 	else
-		aon_toggle = qmp->pcs_aon;
+		aon_base = qmp->pcs_aon;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		pcs = qmp->usb4_pcs;
@@ -4155,9 +4158,9 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 			SW_USB4PHY_RESET_MUX | SW_USB4PHY_RESET);
 
 	/* override hardware control for reset of qmp phy */
-	if (aon_toggle && cfg->regs[QPHY_AON_TOGGLE_ENABLE]) {
-		qphy_clrbits(aon_toggle, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
-		qphy_clrbits(aon_toggle, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
+	if (aon_base && cfg->has_aon_toggle) {
+		qphy_clrbits(aon_base, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
+		qphy_clrbits(aon_base, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
 	}
 
 	/* Use software based port select and switch on typec orientation */
@@ -5386,8 +5389,8 @@ static int qmp_combo_parse_dt(struct qmp_combo *qmp)
 	}
 	qmp->dp_dp_phy = base + offs->dp_dp_phy;
 
-	if (offs->aon_toggle)
-		qmp->aon_toggle = base + offs->aon_toggle;
+	if (offs->com_aon)
+		qmp->com_aon = base + offs->com_aon;
 
 	qmp->usb4_serdes = base + offs->usb4_serdes;
 	qmp->usb4_pcs = base + offs->usb4_pcs;
-- 
2.34.1

