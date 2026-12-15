Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343175;
	b=riX4QKk+e4PKb9+Asuq58kOJD0VYXZDiwMNcqrLuPktuk6znMTAqdzmuvzyI16qMS2Wd
	 Bo9KCPflZ4VM6gozxZ0rG3FUI1wQrEXcczCl7qjn49BKP0g1LW2EvCirFQNyaylKPaF7e
	 Sl3wYxdjMv+piO2M/qmU4GLefRHQVgf+7Y1rQwN8FEdkVRfNrx7Kz+O6dw3qBRDsyATaE
	 s+5G01YDZY5qWDQpfi84bs4nBlUiCrg3hv4n4fBnzOtzqhrkOyFMglZEdNXhDraRg8ueb
	 cdlX+T6I+7hiAHe4r5rMkAGBiXSebXIDKOZmVWF9gW93Cqj0lxyACUOIOFPDSPDMjKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=AztBg/EJESY/isswv1VgJOVZkW1dPmrGBbe4tcp/EogI0+UP7XBPLLnQR7ETffMa6FRN
	 X/wF40AEu2uQgZOpaPnE+Xk2q/bhGB12aU6k6oKywH9leDCTuCHV4Ex1E9I4Q7EhrW7si
	 8cfWgalu35dmj0wWiOfgv2/s5mcs+Yg8EqMm4Eo68SYR+1gtXYaH9D5/m57bNpi7ErGM7
	 q3a7F9xNVeFjx36uhm+3KUQIwX9tQWN4CtnCXlCG6O3ytGVv77vsxCQ+9v6zkdhB5xHsQ
	 2037Cw6LPdDV0kcMPBWMR8RsQMYXz5FkXgPaoC/T9QGP17L4jXdBt6wcFahK6KRRr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dgDI/6Yi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvCoXCv7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B141606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B141606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgDI/6Yi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvCoXCv7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZRl1263484
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=dgDI/6Yip5UXHVtd
	yjp/0RaqpmlANrvrVcOFUiIxrTdv/AcdZd9wrcRUCXsMtgn6JqAyh61orvh/kURj
	nYC7XJJ2OcRH9xVsgvejSH1iV+rMV837MtBp13yLhkNVmP6IDlbh2BXlStrH9dIu
	6htEjDb1C8C14iO3sj5nCOBSUDgbpK42fmotOuySJJMbp74PLirYHa4ahsIX37lt
	LdMluJkvBqmPuEbAiuJ851bDQ9G71m+W0ekPWqhHIVTGhUV7AvhjRiJKv8YEabUS
	NHMdB0TijyGtyr06+YGCnhhAySA5Q3lZsGBsXHRhP1mGEJDIczw2zDCksrr6HJSJ
	VCE+eg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf34nt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso977563a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343174; x=1797947974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=hvCoXCv7Y64dGwC+6We0V5HclRr6uy+Z76hZ77kMPBAULf5IUPWrvFu2iySjyiSWmx
         ezIaBQy/phL0xTGMLUS9HoJ8biY7Z4nKpu9Lcv3SJlaEUo+KDr1PjbA0F+ybC75B15pC
         /OpNq3zOJL04XF1lXbdZtdBka5iMPDng+CtNKbRBP5EZmIvBbAAqIJ7L06V5AT7KdFSn
         ojtkAM6aOWSO6C72jp6bJn/qpuMoipmPtOFh931S/JDh0FNbaA4zB3q13ap8JUYL7Ik6
         1m0iAyNpoYxJ9mNESdGfuMvLhc6s5lxJSU4BfkaUBftd9KqDA+yOEQiloBFv69uZkRqJ
         FHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343174; x=1797947974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=j5kgN4vwmQkCTIs2eVvlG2FXK3bYOQ47mI+gOzsvu+qUbFzl3i6oPWM10IWj94jOFj
         KKv0vt3dRD0nMNa9Ar2TquPDF1IauE6t+EqQeHdJtfG+zBTb7aBC0OLOdZxJRr5Tdc11
         LKNh6Ha9aVEp6wkGnMSMZISOUG7Wensk4Yia0I79GBpJOPEtctS+De7QDH0St6+cxwXY
         98HpTK67rYSknGMvNKV/zB9RZ7EkXRd49egcxJjTZAHz7oq98h9yfXOCte/9m638o+rZ
         elGsZA77vuheBii1dxJO+7hmhiO7Nq55lHXCyfvcGbOVm9Z8va59Tc67HUjkTnp+U1sP
         hcWw==
X-Forwarded-Encrypted: i=1; AL+hErHu/E0BfMjNxZsjvooBHFtf7H3b96FtMZ/G33bz0K59YZ1gftlKsPMGnvLWf+v8LufwKFkCBzhJzD6mpjj2@vger.kernel.org
X-Gm-Message-State: AB4q+uGCphOAVNjuRtZWwiR19oZI3lEf/e1Z6WPxcDMxFm5sCPRsAeVx
	wAmRrpGgXJbL/ZmyHvAnrVOnB2nU6ZCLL6PffCxLEVw7ktgbbRHpuhjM5Wq1lVSOEzrS9XD+DfM
	NdVQfIKb+rYw+L8lj27IAvjJtTlpR8Val57Ukbvh2ecp8BOyv2s3q1pp2aX+8azGnDyIr
X-Gm-Gg: AZFdTZdejRIpirKSadr0uR4ClM1dmAfuP5Pfi7ZL0pHm8dB0fnmZHLt4B9WkQuWcVhg
	Zge3D/FI/u/vRCRN7yIQ+8gWLCh0ev8KsglVI+yuczdViXvnOC/1yb8VC5yn7YbvCllrWSQZ8Zc
	nlChSNroUuz0xkAIQKeyrsUI55/j72S/elHq5ldTfIjPo3p7M5SkmA+M+PuHGtSv1HhLcDspn7o
	KXWjZHAldKmTcbW2hjWFV9o7JCk/KPl7XDaQqLMiLE18mVd1I5+aLzVk+lkxpNNA+0YL67rxOid
	qep0VWVe6BZeKsJt7BylTzPqb4ivk6wugss2IO8TNuhJmFEqc42R9oly7VwANLDedyFUUJVDvEk
	dq5IzVVqZ8Z7AVO5Jg6pYrF4W/xWOaXLi1d+gyndpOh/68/S3tRZkfGWdozc2ahvbSMMZIFwYOQ
	rAl/1NwylOYkRv
X-Received: by 2002:a17:90b:5788:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ea012c01mr8513496a91.57.1797343173869;
        Tue, 15 Dec 2026 05:59:33 -0800 (PST)
X-Received: by 2002:a17:90b:5788:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ea012c01mr8513461a91.57.1797343173271;
        Tue, 15 Dec 2026 05:59:33 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:32 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:46 +0530
Subject: [PATCH v7 5/7] mfd: qcom-pm8008: Add PM8010 support
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-pm8010_i2c_support-v7-5-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=/bnTQwXBq5cABE3S1itSfw7LxytnnpeleADXDrjTJssszR/FHbuKsh/vC9f1IFiwWIrk5c/N9
 BceuqBCcYbiCK+7Thu7W4CtaJIxGjVsf9d4norkOD3vqGZJLcb21U9K
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2147c6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: hI1o35kjguuASoPtZ_T3he2xfDDZudHI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7wDM1YA9ji7g
 fEXcexJLosS/98tqirDrC+kXxqHDoOvqNZqooRLHH3m2CZCRo9l3lGbatteH5ynk147iKP4Bl45
 C5gV6WVObi2O32gPsjSe+mEfW0jIRfn5oKoj3eVp3/QlU4KuwhucJx16tdQ3J6PF/Ni6lrxVn/8
 Uw9b6FY7XLyCnYPWmEubcohShn/KAjfEFWS6IDxr3zmwrwach9Ex7pf9VL6t2/2M50BizDsblXr
 Q4jLrx6iWcaYnfGkvOqR+/xKdHD/1AuFm6cyfyuUOM8bibTO8XWD4V+yUqLpXkZav4whw1D7FiT
 BW6+ZmBi1CiYwVHa0YJ+BeZnBf2dYJHK54KPZp6JiTQLZTMc1b8DXiyBcmr/IDH75ZRbt2r5XTz
 YDaRLPzh6U0cwclCwd10BvjFJEib2wdmMSlhbIcLYlq8xlnIBDxs+f31lYNBkoQ10O7IwD0gUwm
 O6Qc+004Mtq6De7dcnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9OPMHWDdCYJ+
 dJ+aVokUyRFijvoK/ZB84HRMTsRcPmx//UbpXib6vzJxCwyuXcaPS2NXI2JE+2f7oihtu23978d
 iKT8nT0sz430hS2hhIcGxjyluprSyxA=
X-Proofpoint-ORIG-GUID: hI1o35kjguuASoPtZ_T3he2xfDDZudHI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008. The device is
generally designed to serve the exact same function - power camera
sensors and the associated supporting hardware.

PM8010 supports both I2C and SPMI communications. The latter case is
already handled, since it reuses the same peripherals as other PMICs.
The I2C front-end is more less the same to the one of PM8008.

Plumb in the necessary changes to support it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 76 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 72 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index 8cdf4fa5423a..e127b6fce849 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -34,6 +34,11 @@ enum {
 	PM8008_NUM_PERIPHS,
 };
 
+enum pm8008_chip_type {
+	TYPE_PM8008 = 1,
+	TYPE_PM8010,
+};
+
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
 
@@ -47,6 +52,9 @@ enum {
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
 
+#define PM8010_IRQ_MISC_MBG_FAULT	0
+#define PM8010_IRQ_MISC_LDO_OCP		4
+
 enum {
 	SET_TYPE_INDEX,
 	POLARITY_HI_INDEX,
@@ -78,6 +86,12 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
+static const struct regmap_irq pm8010_irqs[] = {
+	_IRQ(PM8010_IRQ_MISC_MBG_FAULT, PM8008_MISC, BIT(0), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8010_IRQ_MISC_LDO_OCP, PM8008_MISC, BIT(4), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8008_IRQ_TEMP_ALARM, PM8008_TEMP_ALARM, BIT(0), IRQ_TYPE_SENSE_MASK),
+};
+
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
@@ -146,6 +160,25 @@ static const struct regmap_irq_chip pm8008_irq_chip = {
 	.get_irq_reg		= pm8008_get_irq_reg,
 };
 
+static const struct regmap_irq_chip pm8010_irq_chip = {
+	.name			= "pm8010",
+	.main_status		= I2C_INTR_STATUS_BASE,
+	.num_main_regs		= 1,
+	.irqs			= pm8010_irqs,
+	.num_irqs		= ARRAY_SIZE(pm8010_irqs),
+	.num_regs		= PM8008_NUM_PERIPHS,
+	.status_base		= INT_LATCHED_STS_OFFSET,
+	.mask_base		= INT_EN_CLR_OFFSET,
+	.unmask_base		= INT_EN_SET_OFFSET,
+	.mask_unmask_non_inverted = true,
+	.ack_base		= INT_LATCHED_CLR_OFFSET,
+	.config_base		= pm8008_config_regs,
+	.num_config_bases	= ARRAY_SIZE(pm8008_config_regs),
+	.num_config_regs	= PM8008_NUM_PERIPHS,
+	.set_type_config	= pm8008_set_type_config,
+	.get_irq_reg		= pm8008_get_irq_reg,
+};
+
 static const struct regmap_config qcom_mfd_regmap_cfg = {
 	.name		= "primary",
 	.reg_bits	= 16,
@@ -170,6 +203,11 @@ static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8010_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -180,14 +218,43 @@ static void devm_irq_domain_fwnode_release(void *data)
 static int pm8008_probe(struct i2c_client *client)
 {
 	struct regmap_irq_chip_data *irq_data;
+	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
+	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
 	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
+	unsigned long pmic_type;
+	const void *match_data;
+	int num_mfd_cells;
 	char *name;
 	int ret;
 
+	match_data = of_device_get_match_data(dev);
+	if (!match_data) {
+		dev_err(dev, "Failed to get driver match data\n");
+		return -EINVAL;
+	}
+
+	pmic_type = (unsigned long)match_data;
+
+	switch (pmic_type) {
+	case TYPE_PM8008:
+		irq_chip_desc = &pm8008_irq_chip;
+		mfd_cells = pm8008_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8008_cells);
+		break;
+	case TYPE_PM8010:
+		irq_chip_desc = &pm8010_irq_chip;
+		mfd_cells = pm8010_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8010_cells);
+		break;
+	default:
+		dev_err(dev, "Unknown device type: %lu\n", pmic_type);
+		return -EINVAL;
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -233,19 +300,20 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 
 	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, &pm8008_irq_chip, &irq_data);
+				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
 	if (ret) {
 		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
 		return ret;
 	}
 
-	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
-				ARRAY_SIZE(pm8008_cells), NULL, 0,
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,
+				num_mfd_cells, NULL, 0,
 				regmap_irq_get_domain(irq_data));
 }
 
 static const struct of_device_id pm8008_match[] = {
-	{ .compatible = "qcom,pm8008" },
+	{ .compatible = "qcom,pm8008", .data = (void *)TYPE_PM8008 },
+	{ .compatible = "qcom,pm8010-i2c", .data = (void *)TYPE_PM8010 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pm8008_match);

-- 
2.43.0

