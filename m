Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621828;
	b=ndfRSrGH46Xva3a4Mc9G1RRbKTbhfQUBJ3c+3+hFYlrSFqa8w13cExhPTirXJwuAP9Nk
	 uy0fTn48Nf90Q9YdLfxyM1WnPAf4UQd7bw0yGajaIzW90ch3KXRwI/j5TPhVYwxIJTyh+
	 ED9+/HkKGKyNeXfRD+dHy9Vfh14cPup8RU6rrrkwcjfLuIhz1PooGZyb102TgsgWBNc4B
	 Kme53UL1x0ChPKV2eXCTtYgUbUq5BYpYpINw4GDBuNTWu3gf64MTF/Xt6vf/nb207i1+t
	 WwdaU9R5+Lsa7OvGpLSOOwZSlcTxJf88lrOTxGb7e6Cpc+Q5SLZUeXl//bF0LQKF8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=Lt9Bk57aHGFlELiUFlwtY8sDuPgYeOnBUaCsCpy2/1g5Xtjn82I1d0rIJoyAdAJrm7Qp
	 FyVvsxrpGLrRUIGWJYg7LmNSxLMtPSyeHEoGgcNbiuFYK8UzCh0U1F/11ueGyEp7dtfBN
	 MCUXlOFb85o6sZ5QIVvfYKI9OmiCw36VDdYLT56u7s3H1GsIg6TWu99xphUz6g/CJzQiu
	 VJHgP5WnE6z9BLqcQu0lHbyiNN4esl0QOkiyUlb9PBkCRFNZ9gTezlfeg38uajNJoHTqz
	 MM2jcH0I+WsiB/J3Ofz6Elma3Ez7FOllSd43xfDN19VQ5Fa4sUJAJ2mM3dcNGnEejOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWXJhHpu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ae/QHblF";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE71606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWXJhHpu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ae/QHblF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6amlI3308086
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=UWXJhHpuITfXaXMg
	6WJQXdsjMhvRj6vgSEkZxviWa6WL6qY0zvwC/y6Eat5gTZcggms7z3cw6ublgeRw
	oVLB37fCxd5X/Dcx/SMtHqOTiu1Ernn/kiNawovCQAk9T0yoSYSPNJodJjVaSj0e
	I9uMBEAgbvR3KGhtpnxVaqWFfRVawzsM5jrcHSTXM0zDdDezBE/2Q1fT30UyDvIb
	QHCD2Lx2Dj5mV/cIDoVsKVPNrVSFL4lSnpUUCHn+u+GqpdHW1FsnfbJfTLNHpg6i
	c8UgFD3bv9R5JZv6c1LrXgiSy+fpcv078RuCNNB0oht9JwviMzkK+hal9j97dL9N
	WZ4N5Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt653-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f86c061182so6281085ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621827; x=1799226627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=Ae/QHblFTlWgecaNL9HTxDNMpcZ2iyQSVcLjk5tWA5DUBVTner4zKxmv2OPhwyG2zZ
         vSRxXGDVsf5fwzkkP2o/0t+w76yzQ8F5ez2AKIfmCsJ5dAzvM9bAUVjMo14bJL0b3eA+
         8GlD9wCG1BDllYgYUQJTChKjG5hRmeB72T+C/wCa/PStj4PgzcDpq/JaT2E/Gy7C9qjS
         l56aYw8EgyHrLLE4xfVdoiM5F66gDobrkCQcWTc40QiwKIxoG0deG0bFLKxc5LjuInMN
         VKLhhfzXHFgtX18ucsQ5sqBG8Y+ILV5lTdNhOOjArY5YjXDs/bZe8Hu6ne40jwFCw/kM
         wzFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621827; x=1799226627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=t30MMvvoZyFRKgngFVncL+E6WZCE0Ap48+hO89guGdJM0Lc4HwFq2zrAVKAmyll0kx
         kDwql4fO2lsgpzULKlspePGd2JnpDQjccZxJUYh5+TWW9b4jR6zcYgbpX62EeaDOxbk/
         WMAJFK2u3oGiaEiR9jv5uKPijup5Seuw/sFPsl6SxgfkDH1vJzhNP3xsOIitMSfPlTIU
         dqOOINf+EweXmV5EypWYx13H8b2k0yDFo1PtD6Jn4emBtAws0Nr8mgXXzgrUIX5fqvvw
         XO6Iys1YetKgeyM1/VbgzJoDqCelAdPZ7DT0A7Wpg8d9IXtDSkerZfmSHkvyeHVaK2pb
         82Mg==
X-Forwarded-Encrypted: i=1; AL+hErGvm4pDDYszCbxDOWxdyTx6B5+2c2XxToqUGOD/eqTOBlPHCgiCrKQLGX9lTVJvAfi6/zcRmmMwxbUT8J4s@vger.kernel.org
X-Gm-Message-State: AB4q+uGsR6gAaHKYbmGJnuPKIsJRjl6UGoUkCR4M9HDE6Bx725h2ZBBI
	SlwdEVNHRqV7dTsnMcm14BIr2OHyZb7/bPPyOlbO/eIRIFuHh1+khBZ/7VQVIgpQ6KAPsdbfyrC
	zT3Fu4+DRESqjXRsbY6Nd0iOeq3Th76C3NWVfEmdlDYQiLhsmbg0w9PjhBflUjfGT1oqM
X-Gm-Gg: AZFdTZdtZ73NyMsUGoM7wza53BNmQ5EyjO2p2P4o9SqKmC60BI3vEwtYiL00k7FS2vA
	CQPDSJOmZVKZZkb+ZmX6a+1uVoXCRAgupazHks3C0lOChCVKMnui8/20ZqEXNjEpSd+3J/10cFB
	83hovho0JbUpyvf1KOwRXW5GrCd6JJIcFxDDXJ/Agy8wV4wiNpjkImZTUHrr55RYavvkLZKO1j0
	IBPfY1qgrs1QMBC1y3T+Ef3bAvRAiRWBE6MCYRLq+5gr5Eoh4Qmbl398r29oSEuWJLnzYgpSjCP
	qZXjJJOto8u9qp3jE68QmTS36/znR0nhXW8e+DXnkAfUXOjBgnU+sNk+59lkKWEVZcVU2/4H7ga
	laiBmGHioJe4OInS2KnZz7Et4i0QmtwXqkBX0GFn1FHn5k1G0kE+5JbYfzP6J2yc0XvpdFsD60g
	urqwbuQWLcE4FaPw==
X-Received: by 2002:a17:902:dac5:b0:2f5:5728:e1aa with SMTP id d9443c01a7336-2f772128cc2mr188274945ad.33.1798621826458;
        Wed, 30 Dec 2026 01:10:26 -0800 (PST)
X-Received: by 2002:a17:902:dac5:b0:2f5:5728:e1aa with SMTP id d9443c01a7336-2f772128cc2mr188274725ad.33.1798621825918;
        Wed, 30 Dec 2026 01:10:25 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:25 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:47 +0530
Subject: [PATCH v11 5/8] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261230-pm8010_i2c_support-v11-5-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=rKrMu7j2oRwBeB5YmArFzIc0mFr+Rc4NqKPPCrNxG/35mYTXzV65o3tW0KnVGyWFZp+CxSylv
 NVY2zVeQbkvBUuoDyQk+yIkHGNKz0+qk9VN0SQ/koyhqdXmFNJjPUCT
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXxvlSWrg49SKE
 2nIxFCUZK3iDpJ85GK5WTGec5EWtAnz9Z4n1DdVAUX0OLfyqHTC5COiL1fEqYDNzaQae7ZHuXjE
 p2kOExBNppeRoP0ZbjWIoxZIwAPVr+4=
X-Proofpoint-ORIG-GUID: T85Hj_sR7GP4gxqfJfPNp5HOURCMVqQO
X-Proofpoint-GUID: T85Hj_sR7GP4gxqfJfPNp5HOURCMVqQO
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34ca83 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+QqFE7s70cXb
 bcTWnX9fT2VjJPIJYa3ccIXorq3IoHlMTJU9MU1MJAcBwMzwEG+fbYIoyxWPHcwF1QSqRl39XEq
 ncP3eoXmvXiXhOLM0owcGhfDwioBXtcOs5f7Ao4TGS4Zs8Hl8LLd//GyItj6JB3FeAAsfCySDgn
 R2RUivLGW4QRAsfZTnQPzalLBgZDrbXcxdgSSyP2jZZDAoImgFP8u4zw68HV2vlAUcqcaxGQ1mg
 Lu9aIiI9VwuExP1KZjkxSaXrCViZbGmlXt5WzWIEomcL/N1vL0ImAfUSRZhHGEPXCh+Hgk1eJsx
 kCgdMxM0urrODDqn3nJKBSWCdp/a4Fd/JXnatciEk+ZRICRZLAXVS2IVPqfLZVl4cq51EkSktWU
 GVmZKHDDprgrHDI1RRCS40Ob996/VHCePhEai7Y47RprcNwD0lsfzSpfpzM4GZniDu3oAmEU8Fs
 k2yzRvSqkGmBCSAWpCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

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

