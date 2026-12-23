Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985058;
	b=U8w5wkCM3zDxba0KmHgka7oLXInAMIpMWozfVPK+2ggufjWVtvVJFhUImKYIhL3tUNbx
	 swZ4hdzu2xRCOvBeRU3bc1MMTUiSp8N/YRi11wnEMEVYZrHKHFFR6izacyO2aKAxi0aS/
	 z14YM+t6a65Gxrc/OSiELe+fTnk1JMr6UmbHWWR/eZ+OQ+6hAs2eLY5qlMGmtscSJaGIO
	 bacdG/XMgBha4Tr8be0FQCCGSUtFRy15KaYUl6ThA3J5VdZfjiJI2ZBMcqXt705Kp5f6f
	 QCuzl+5JnaihBrD33gT+rhCBKQPLMTp/Q6MJDB78mRhoIFHYFv5jsdlnx+nU5cofp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
	b=ZKgzVcDlSWhpAjbb9wp2TQ79Pg4GBOHV/Ef/kU0NIIwK5a6xajcVMfIR3aDPA1sfr6yW
	 7EQZujuSvLDdHNKH3pccRRmBNIH2wwMKMQT02neXTyIWh2k6wXmI7qZHcz+a6YfupKIva
	 AxRlpZVJwdHNBUaud6eJaSXYY7wUMXGTRQp7VJS66hEZBI1I76yX+89FB+MGbopG1Pvdf
	 v4y3QLrZzdE+RHXNH9ZK9NZl4QVfzIbv0jowjenFTkMW1Z5Yx5zFlid/aLF8oPOC3lpgI
	 xKIh0AZCYHzje9WcJ4/AgUwp4RfpJSKYj7pRb81Iw3bFM/wMiFc2qhqvW1CMxz2szpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVV8aKxm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyRdixog;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB3C606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVV8aKxm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyRdixog
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaO8a666431
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=; b=RVV8aKxmxVj0t7vj
	0hHipuy4OheKxaK6adG3lFT5IV00tHxvh/9+D5FNxWDH8i/oVgLM6mNmVOq4WKOj
	7Vc3aultEzmEgKBzpn77gmeGq5McEt2e8MLYt+Q/qvs8clrYQGEzVBOwNGFWdbcy
	Co3VElfiAVmdzcqZDxHftelAcRDVWpnaS6uHWnwMjK3gAtTWUAghJPQTQarDmS1T
	f0Y3DT8KIKyJt+NLRawjV7iIBd4u2mUHdRqkkeHX/QO1svjrCf/IlGJmUDNeuYmq
	l4A7EALV/waXLlQZWDfluCmdXQrGgPMgJZbc9btBRitFVkrVFVL4Z6quY2dnMWd3
	GKWk9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95275a70b81so300971885a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985056; x=1798589856; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=FyRdixogyUiOiq0Fdy5X4T2iB0SZSiC0Fw0yHlsFa9vUN7Kb1O+Nd7wrF4Mdm30vmh
         flPeYNyZHVdZd4DxfVg2k0SxWFhuzg3e8sEyKCGDjo7CM3axx4l74OEVuCIreZHclL3a
         5kfqSx8sXhW4L4e5jD/ImoL6tdt8p4uSZxJWOiJz8R3+/haNO7Vt/C2E8qL9j6KIzv7F
         hqoOVZOjgyct1nrsmz5prNSEJJAmnwrpCtzjuwUH3rUaov8kVBdUxbwoinZf45UGOLuI
         /PQKct7S+QDFCiXmTnkUcVHMd/RGDwwW6tQFyaa/NdLHq9+rMQLQqkyTvZ4pfjnMmAEw
         O1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985056; x=1798589856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=03nh61HgYRs385GhBSaulBBPsG+Uj7N+RZxm7jfDctivUJy6w+t9t3MaVJeliUNn7L
         wwz+pLbdwUbhgkUMabOhm6SDFi4xsrRfDWEMO/doPGohewFtiVrbEsU2eNJFo80H8cmB
         Qa5ST78C4f3l134HMX9Lh2nwd7RiJe4Pry1UsOWUL1OpT64ADnDU0YJtngEeNflpURWw
         bLjZbsgfEF9MTgKYlzu4PTqo68tUKyjZNCoAfnL/4bJ6XnSEsQQQww75MPVSdQwW+W+z
         47hcoXT1LtDHG12f8eMOJ0Cux5X2/5aJjhka2utwpYRY/ZoDvpP9DjOqW69ywsBwAabA
         oeOA==
X-Forwarded-Encrypted: i=1; AL+hErFUDBKZgxz+a6/MMnRgKcCR9O4le5ZKG/SQ1wvh9B9C/70gpCzgiYHVD4f4c5XjXKbN135CrdshdbFzbd4Z@vger.kernel.org
X-Gm-Message-State: AB4q+uGj/PEb33YdzkBtj+9/X46f5UvaMPTL/uiiVR6m6/JABVAOWM77
	hBAoC48jCo4EAETrCgloCY1tX6dPkdQ50k/Qsp27kONc3DIwgeIlE+hQBvJS9a9wTFpVS2jUC9Z
	f2tBPCcgTKzAaYHNrWsAxskBmKUJVkPPgoTlb36pR+1gbATsj9rTBs7c7Hk83TAqcsogr
X-Gm-Gg: AZFdTZd3XOGCpGKA6hdSIw2ebmiWEDP4AS0CIdcobl7Urwm4BmyKO4ofNi3+uquMGX1
	d3Cbw6NfYYuBXV7nhF3mRAR1LBLM1kbFarc9xL8tQvc8FwRUQtxcCWmX4BD+yiu2QtElcPXcnHP
	XFs6rltTMgvsQeYb+SL123st9gLYJ/54itWHr0TGZH1+WvRFy6JF085g7HXAfYEG1b0U28J3R11
	Cxzf52GpqJlkcQp9UFK/iBDPMKDIG2btQOLk1Ffe6U0k4UPwdPnt2tgM7FaIhMM/tSDFUVSKLSL
	U5EkeXC80hFrcIYgsFxlD6Yap0+IEJpxfOefim6mRNlOoS3SYUiY/87dkvbCP9b0Kdm4q0vgWPT
	mTH281JntFnty6W3bMIebbRhHhD1wUNT798UggesNNGDY3J2w1lqaRsrswU95JSNNhC4X0Ra/CJ
	QC5UCxNxVlXOHEatfLeVeI/WwBvl5uyPkQT22ajKk32Pw/TLTTMoxomgMc/SA8Itrt/dpti+l9
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737019685a.21.1797985055827;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737015985a.21.1797985055342;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:58 +0200
Subject: [PATCH v3 04/19] iommu/qcom: don't report faults on context banks
 without a domain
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-4-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Diec0FN16Zz06FBQAS4twfdqfyZScZvxh8xHgDYweRA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL+I/IKrLnA4Hr5JXUnLv6OxlGeSKVf1xGFd
 KmXO17XexyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/gAKCRCLPIo+Aiko
 1XY6CACMXUm0dGhLwl5tr7LHcEWirrYZNLfzzDquR78Ml2/6WyltqWh1qcw59f0PffCDexKg3HV
 2eqW0r62ByUU5fNhFbmzWTLtS+nll5MAERd9h2dJf/MSZX69zfxYC7BfzydbeIZotRT79dtZaml
 7dBLBxI6QxCA9sHUxaaMenOu3M/0wTxZqPf6pRs+6FGGDUFrwq6yJQQMo0g4y2nznDHCPttb8V6
 ztqeOqz7RFuZyDPsznUF2x+4IHIdgpc7H0++j47vSC/R8faHqbWVnLUwBk8HVXQ5E3GohsVdY5N
 WQGlny5vevQdsxW2CVox4dry0hQi2bW/d59huAtNIGkxDP5O
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1320 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=bieYQG2z9jeEDpsVe9MA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: KvAawYUdot3N0rL6szYZaJE6aQtRrCFb
X-Proofpoint-ORIG-GUID: KvAawYUdot3N0rL6szYZaJE6aQtRrCFb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1Aj8O/ZtbxaV
 mJoh4p5JadQ06YQv8FtuEvAtzQW6T1/88kKZDeml1AS7BaedAuDjMTpDhvh6j4lO+ihhtMqMRj9
 vLPUAZpKBy75HuFdIOCyqu7q8o1Z8/g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7ow69Ym7GKRZ
 IztOWmDlsVG7/ovePOUYWsulcJLo2qmMCidov8SzuZFYn1tdoAsHRSkl9RkzEqTbAt0/3ug9DOa
 hL9gBNrAbzegL8iu4N+bGsu4cvFwxEB6zaN4REhX0QZfOr8iXeEDyO61fJZmNS+7AbjGs8XlJc/
 vpsJ5ef7r6/4vszCgFHJAMe6vRdHajDb3bwrgbmS4dPgGgmnRLN0w9i9zwW9f7bFff2axS8oEqn
 ilvRItiSCqQt5t63nSAQtf77O9m9CIuc7O3EUWxwQ1iLdH3S9hdks3jFVb4PrD/Nuoi2v871+7f
 vCTL3XtxQ7Ev9yGv4gszcwLc3Q1D68q8vwnV3ursLDAHUeFHWZsGCJwwrmauN8AUEogylzW/34M
 rZOZoEcJxHSwpXQcnkrjx9I8wUwKtBPRQnnag0pf8SgATESDGzCbOgID6u4GflmbzQIKhnYjzbw
 o4hP15Twk25xSg9vvLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain. Detaching the domain races with the
handler in the same way: nothing stops the handler from loading the
pointer before the detach clears it and using it after the core has
freed the domain.

Read the domain pointer once in the handler and only report the fault
if a domain is attached, log it otherwise. When detaching, wait for a
running handler to finish after clearing the pointer.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e2fb0fd22ff..32dfbb04b002 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,7 @@ struct qcom_iommu_ctx {
 	bool			 secure_init;
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
+	int			 irq;
 	struct iommu_domain	*domain;
 };
 
@@ -191,6 +192,7 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
 
@@ -202,7 +204,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	domain = READ_ONCE(ctx->domain);
+	if (!domain || report_iommu_fault(domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",
@@ -270,7 +273,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
-			ctx->domain = domain;
+			WRITE_ONCE(ctx->domain, domain);
 			continue;
 		}
 
@@ -310,7 +313,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
 
-		ctx->domain = domain;
+		WRITE_ONCE(ctx->domain, domain);
 	}
 
 	/* Publish page table ops for map/unmap */
@@ -418,7 +421,8 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 		/* Disable the context bank: */
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
-		ctx->domain = NULL;
+		WRITE_ONCE(ctx->domain, NULL);
+		synchronize_irq(ctx->irq);
 	}
 	pm_runtime_put_sync(qcom_iommu->dev);
 	return 0;
@@ -727,6 +731,7 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	ctx->irq = irq;
 
 	if (of_device_is_compatible(dev->of_node, "qcom,msm-iommu-v2-sec"))
 		ctx->secured_ctx = true;

-- 
2.47.3

