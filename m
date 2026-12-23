Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985097;
	b=FfOYToMO1S2OL5PQpZAu9MhjFTsVehfTOa9Lgawe1vIQu8oYEQRdao0M6LO851DspXgH
	 a+0LzmNh5kQdwhzDghe5f+DkeuYp8mbDw4l4RH+tt9npe/2BOYZpyDxffbLARDpr+V4Km
	 G3I3EBI0R9O1KNWXjFpMMVhJu9Lure9F6s8vW/TRRM+A/nn9q4+qcKwjN7hni6S0C+lZG
	 wq8a6F86KYb32+eIdCdsgVzaFaIi9pCnJI2tWg3aQeu6wqr4uTmuyVhfJ0hyjxf+G0m0/
	 nG39e+dXEz39FrGphPvj9d9fkEfCRoGJi6e9VuQp0JIWEefJowzhWJd1Qt/aW7xh8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
	b=lXLK556Zlvuxu6WWBxt/nfj74aHvT47n8c9MOSniO5MHPP/KoHJbkkX+fRn9Cd6LiCqW
	 rUlleJKGNBo1XdN2b6E7lgecTFndWeDxhVF5MYILe9D/xn4LE2XcttjviFdcpnKJ1SmC6
	 o8sz91B6yA33SHyM9lkDMpJbArDBzS2vfu5ZSaIqn2D6qrSEY0zFBIFnt2de72oWrW4S4
	 oFnLsoajH5cAquTqAfll/j04Q+nel/ag5/VBrNXBG7FGkoac6fFcfLvhFc8hhZS6k7VAi
	 zDhtgdbfuU+deaMM6GBiFgkjOsk52kAKxDOQrmKnU4ik6vlv7Q0Jb5fI4UfbtdFONXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BRa4L+s3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbFUwd+m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E2A606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E2A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BRa4L+s3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbFUwd+m
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaRtZ666442
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=; b=BRa4L+s3kQVIUpeX
	NX7yCG3iJKEig7/T4h9jzG0Aju/tqhtAKqUs1a+ipIqXdOI7YKrySf4DrtDJ38Am
	DtZNpGrpShtpq47+CwuB/guefnXLA201V8IKxzys0aaY8RngpoXDxI/T4DywDSU6
	DFDFSmjEe8GPSm965qowwmfSQb5LmokWdhcgbWCu70v2t+/iT2zmNLx6kvv/f9Tz
	eLAsn37T5nMzUxXRYnIsnG2Hb8QJ1HUlEiVmHtMB3DRSsbQLgQKcgx53xOBZzBZo
	pvBoMT5HCCJuzIT/adBFgXU2WCOB+A/fD0h8VPuqTrs5CBpsLh+tmf6aaBABhFXH
	meK9fw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524f0b3854so321504485a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985095; x=1798589895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=hbFUwd+mgaMiQBs57dlXQ9Nd75ihyp21fN7+H+LpCqMAPsHIayBYa6pCRzdtv9fLLV
         fIqZdJgEyiXIwKjua/J8WrgBJGAXA7xQB/nzJ+k96+pf+BxjqmkArUMquYEbAPnqRq01
         B9W+UgjN72sIk2SRAK0cRNqKPBpXRoS6JgE6uMA0F/h2RekZYvRrbmuZuWuaw0clULfV
         J6PMTJrl0m85faOMimGZ6YZwBYQX5tszR/vORnCp4ghVL1V2DVl4iAtpWQuz4PL+bDLL
         KE0Grgvd/sAs4nxY/+HdXojQjKzS5h5vYwheyW0IAcOcSmkotLFmfXIPcQaG/TEjGqZw
         f9bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985095; x=1798589895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=LRR8hCg3gX4lbpyT6xjjfcxbl9ad5+Wo9o4NotDqcejBj6K4tPm0iBlHAi4AXi93CG
         8yqkwRvCM+MGR6BZMLLaGruSKBrjQiB4lffXcEgW+c4bvNVuiGk7VtP6wT4kmYrDi/MW
         pv1tpl+5LnJHSc8qegMgEgka7PeQcYdzcNzvhAgUMZWq9yHJrh2bmU1Kl6FLMSQqT95E
         UrRjGs5tRzZIOiU7otYXBYVVv2jzFCSCgFMtXTkt9augKbMdSjAC83Gmjz57zVBtYoKF
         LjQEhgSN0MvGnZjGFyBSUVZLPmWWKwVhk3Bt/rl7UVbqJ06jysQ4fSi0MHbFMoXE+UiD
         +zyg==
X-Forwarded-Encrypted: i=1; AL+hErEu6IvHTOzM54b4tc+E87z5THoA540Aiyyv7YnfH1Y3J2mfttWsgPdLGKPCjsAURVhr0mVVfJzfbOtVRQQn@vger.kernel.org
X-Gm-Message-State: AB4q+uFYSb1Pamz9tei5b27dQpzKS5yVga3WqGRRjuokLzVGvOB266V0
	JQYcAjQDSHozz+OdHgqAM0KQLl3TGuFyuo3tZi2KpCPpywePSCR37p7UHXhoj2a6iuJk45/3u8a
	0KiLrlPFtRxYSgWda7GCHYdOGnHJ7lTEOQTnLdo7Yj/UMskUmFNxHaxK2b0VO3CJklZUX
X-Gm-Gg: AZFdTZfBDcy4cMjfqzWr2pWFdSL8CqvrUEcCU+EeHa4p1nyt6wz0w1elN700cVyUE2X
	H6Sv3dZRrevQSe7/1vnxGa0bfsgAp0CmFUUB7oSXP368kBmv30+MRhafHlEmsSp5Du078muTY5V
	nV9R24cQzCBEvRG92Wmx7dQyaMH8mpyP7LrYBo3CvPvL45fcGAOeRz4p0mAfTLMrRKXRjXXMoiS
	mvr38cm7NAYODLfpbGv17eDJrxrlZNoVc2PWHLc2v4d/1OwDY4HBOAAL6V60PmabdXshjvI/fLM
	wXWBDGafqcDiQ9F689Eqvkj4qAiS5YciSSb3T7VfUTz0JIUH+avkzfzvN4LGZRob2PAob7nEv2Q
	Fefip/UZNZXyYDjp0d8G4Ba5DwQQUJEOgwSefrXk2gHXQ7v0iAG2Rb+Yf0fDPGL9FAU9Ha7E5Lz
	1gcUemIVHYE2ugk9OiQIL6OD3RgEaCiop2Q6r16Vdw+M4z9ZOBV9M7B0+vnchS+6h2GDgecQz8
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724403085a.61.1797985094761;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724398785a.61.1797985094283;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:09 +0200
Subject: [PATCH v3 15/19] iommu/qcom: program BFP (prefetch) settings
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-15-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2350;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mtqBXV3p/lfjkpsYPpPNzfOWiBDjNWJMSElUgDOjeJg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFia5BM4Y9ZF2BkPl0dqQamKmA1QWHutZEr
 w1neq33W2CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1RkUB/4lgnAzMyei7GAHQqTChVGHAZtUvVh5mA1DDgNdHZ29kpWdKJu9OAGthsZvdpNik7EPA/o
 g7Nxva5+xaCUhZEjRNTl9bCaAgG+x/Y23I2RjzJ1pwXyc+bZM/6bfaMOkEKEobB8llWSVUU85Vl
 O2gYrEN8L9F/KaufS7EV+6DqN8lsSTwdZxwPcWsdWEaf4Y5sxONxugCYkQE8tjmj/e3vhhWXVGF
 tjIomNbYzCpSejZofPw/tbzYFxMr3P8gALx+sDLfi0xjUq+uZr8n05UADT/Gk4IxUix/NIUFVSx
 CY0KvWoKy9yFsskoKnpKMK/FVvdgurZKt1bOUQQ3E4haD3mO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1347 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=EvwcIIbpTKIbZiPouOIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: -8fDB0ENBxWDom3GtksmLSVfuakJxtRb
X-Proofpoint-ORIG-GUID: -8fDB0ENBxWDom3GtksmLSVfuakJxtRb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/g00snkn+hST
 OGgU4czVU6aOVsesuk31MugpFeemAt0jeIn0G71WF/PgXfJA4f+VaePp1JvM4n7OZ3dBavVQEEh
 xoNMCgK0J3gbk0o+xqlyVygrBiHdwJg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+xeqo3J1qjH7
 7dWwhk426y0zzTP7Ooz015/cWzNzB4FMTJReG1oRuSU5a87NZCQmwZ9Ii+2PkwNTSqJB+v8NBY9
 EHKLcIiwee90kgLEbZnYFR1TYP0wR9nQrlMRiWVogu70HoAnRNCmO1PSGtWzGMC2w4NZ35hiBb/
 C9GAHFhZLlG9rnGCz7AAecuyO+hzVpSsyRLvL/YIjOIBAHVOSnGCluqULsGsG/tHFqABoxmdt4L
 RHTW4DpcTA3SPJ9/rp6F1Zz7BA1RgNoFzc1yb9fFdmSyAFI68+noPFYCBJR3ytI/+tN5f9LjmEL
 fRLerXvEXDceHu5M365+cdaPDEfsVhRFweZDxAASMIxtCTTrk9wHPb0Hx4fFDvZceM1lD0CyCw9
 VWJZHmvysXLIzDcVUolFskusZQz0JGAaNDIivRQQLhZkYUVwXPU6yRG74aBzsAZTymgnDtFYvca
 TOontC4yrucDP6ozVIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

MSM8974 QSMMU instances require additional programming of the prefetch
settings in the instance-specific space, with the tables being specific
to a particular instance (rather than the SoC). Implement support for
programming BFB tables.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 011d9ce408aa..09742d3e3afc 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,11 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+struct qcom_iommu_bfb_reg {
+	u32			 offset;
+	u32			 value;
+};
+
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
@@ -63,6 +68,8 @@ struct qcom_iommu_cfg {
 	bool				 halt;
 	/* faulting transactions must terminate rather than stall */
 	bool				 no_stall;
+	const struct qcom_iommu_bfb_reg	*bfb;
+	unsigned int			 num_bfb;
 };
 
 struct qcom_iommu_dev {
@@ -274,6 +281,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
+{
+	const struct qcom_iommu_cfg *cfg = qcom_iommu->cfg;
+	unsigned int i;
+
+	if (!cfg)
+		return;
+
+	/* The BFB registers sit in the implementation-defined space */
+	for (i = 0; i < cfg->num_bfb; i++) {
+		if (WARN_ON_ONCE(cfg->bfb[i].offset >= SZ_4K))
+			continue;
+
+		writel_relaxed(cfg->bfb[i].value,
+			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
+			       cfg->bfb[i].offset);
+	}
+}
+
 /*
  * Halting the micro-MMU quiesces the translation front-end: it stops new
  * client transactions being accepted and waits for the outstanding ones to
@@ -1109,6 +1135,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		mutex_lock(&qcom_iommu->cb_lock);

-- 
2.47.3

