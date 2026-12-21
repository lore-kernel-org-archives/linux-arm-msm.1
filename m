Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835556;
	b=DkKVtWgZjY5RxD3rpLaUhlKNI5T0OJ/E5P2G2clOqt38wE6zlTPaGUJLqjy5Zegk/uTN
	 hs0If2CMgDJCdCZNix8PDHPPiHe+48c7g4omEU/f5yltxPFX8lY584Ku2lQnUg5cPsY2z
	 PQWkr0q7NgWuJqqvXDupPSfWZRXSNJr9Q8zB4AiwTq/SeRJ8TsE95s4d9T8bWl1Meqyiu
	 3/IJN5K4jSKVom87vK0bb4sRCtGo87FYZPpG8Xf2pWUjlHEXItM9AxJTuH/3fhP7CM5xS
	 /SpJ4hnPCL3C4sV18Z+1LMb11uiyaRNSZvT8KUTZ60rCgeAuOZzZzZgmVlYNFK+GhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
	b=1ENYjHiAg4G/moMibamxnd5c51XiwkQxwyLEgsy0EwSHAlsl5cDYITBnBgqjwyhdqWU7
	 N6X2RpBAmGdcAt54dIRYHj0+2odK+gFa8kgBte3HEBd5uUyhsSfLtVkVA7Xo4IK1YqQmg
	 lVJXk7EhpUVFN3MjCkYSDL2ceaoYHVOp3mEP3zuEDPXbCkeXb/7qxflM0GNkVINZTHel9
	 QGxx42SA2TdYFdMzi/4fzNjribN9yQPDQZyYSsKL2fbtMaYolo9K3NG8wFBJ1LPFnAdBw
	 TYH9Kv/EecSm73m2dAwT3N3MXnompaSSPKwplV8LEJHhH3VL79sdndm7WXUEYVvt4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C33606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C33606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6fenS2634500
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=; b=lk524u29A6g1fr6X
	1Uqg4vn9l/UCSwuovasrnpGaNMrTt9pywxvCCx8gHyKa2Av9zAHNWYe65ZTP7W51
	1cDibXbByjDbtgpPR//Azww1xfdTyrk0A5vIAJyo5i0m9rs/0nldD/V7Mdi+GtpS
	DSYF3RXXkXVa+rwu4Zn+gvBm8pOUUtZwqC00ru3Kl5/VwmW5Quezoo/vZgpZ6HH1
	GyMCRspbIgc2IztOSRCbWE7Eu8WaSkIaBLIkjqGpd68bUM+ILtpJa4z0ycp+ytrl
	t/vqZYo6WNd5CQJuzuw58GfwlrVF0oqOKXGugXMwRrzPeq7TAtHkgqaW+wy9ZFSJ
	0ZwXWw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qr0e6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so12756313eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835554; x=1798440354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=NzORp9rfM18JnGNi8CcefTe50mH/lPLg9W1Mgj4kwns0SrVqJy2N6RstMRqpmUjOaZ
         kyB5oxZo/XGAFGFUV9FRFuFApgzw3MN6wEIKIAK/6AMaV6Gu9iAKRkxe0/mzK/WWY0LF
         waYVHe55jCshgiwcJdhsu8zTGpdaYmSeP94Ey9ABW20RyPN5Qz8LEefxcLEQ/DYQZyc0
         tLFi9L8emW52sgydytZTwVmU2PDaMibWlU8jdG+7RC4F5XDrmUbAzI0rrdlffVH7atp2
         0rFjXBz8v8PrQQVvSrN5rUVssBtRHLU17/tkkA93shG4/ZXllRk1sbEQNp2HwCgkhnPq
         D1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835554; x=1798440354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=nWHZI+KGBh+Uh5C/IUYeoBlYgWeulDYJKLVNz+QgffAFILVVihgVKh3vtwPgtGyBEh
         IB4v8EeT9RysgF7+gGdjYbpIsDv9/yM0kqbmXqzm8rhjDbB0ZYemV8LVOewgrrwSg7Iy
         8kEM1bAFuy+zEDjX+TnBMfr3gaHtUlTg+HXNQpy8pHUSAIMcOKdlWnHPKunkRXKmFrO4
         yhCCRBVGJFdWIL0x1UyTjHb7byQnkPN0UzsKj+z3Pi/Q0OrIFScK7A/zXkx3ItQdya0P
         ql9Ds0Z8h0dYak9FB9ra0iC1EpYmP5QsB54+yPijzrzoSYJtBzmo2oVVfowifxY25lN3
         LfzQ==
X-Forwarded-Encrypted: i=1; AL+hErGRV/F2bsx8B9ZNtqQcpnTbuqDoYw858CrwD3olSlD6/zD10c0B2XOThZAnogCS4DWXBfaA8BDB1/oYgQzc@vger.kernel.org
X-Gm-Message-State: AB4q+uHKGLbin0I8baSJJhyuofTP9886aM/zjPnPxGG5l7eduvjYJR8r
	rzqqfszKMahoDjqG4qtqevKywPl+tErHwgt74BC9QLizYWDqX1BdeURDM02UY4a7WttnqBzEXhV
	T56iFqD+ypMehRh5mbYh3jqin4TQfwfadngK+ryYitcw/3IIsrqvgq99/3W5L5CIhkIN2
X-Gm-Gg: AZFdTZfob5KMKoWZaYsVj2s8zAlDDLL2Wp3YJULMCsYR39nO5NQJoFkoFG48MYPIE17
	WkJsfbmPx0uEa7/yjEAZqLt0szzPgTR4prcfYrhCZight1xxa4tr8Oeqj0ybWsfOxBntNcgfTdv
	eloc23XzGDInicZZIAcf6Rt9hDOuKKkbWYsJTc++rVFMJNkOFF7/TRWULXFC5HXNT5D1zMevzgj
	G5MzNTts/QNY8/+QcDerbEsxacX74R/cPhaQsSEESy9rHLCokQbVOJBXbP8VRG90nOCpIL+kfje
	ZME0DA5rN7b4v87Ar/UhkDhNE+UKc8PnIxWzop/PgLKXPB3Lsrws+iGuJwNQzvyN72tE4X+QWUB
	4wgDqSALez/ojBuboy1yVWWRKwrp4RyMAhhJ9ukVqQQGp1mAQ48kHHBlQbP6Mu9iz0jOI8/Ui5W
	Hrld/S8b7UlS0Yy3eO/lbPM59gLUS9B1C5HhPxkevCwHwfqz988Cwp1brIUAHj6H2PjhG6RBzZM
	Nq9p8ZxE4LSzcALXQ==
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589991eec.30.1797835553778;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589956eec.30.1797835553317;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:30 +0530
Subject: [PATCH v4 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
 related clocks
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
Message-Id: <20261221-icc-v4-2-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: MA1CFynyyFxEb-z9kPy-TczflMn0FiGZ
X-Proofpoint-ORIG-GUID: MA1CFynyyFxEb-z9kPy-TczflMn0FiGZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX2UKAits7nAxr
 Ss4QNojnSNobCXuybS0FILk/HhOXYdxMjyKpZ/S7niDwJIa4SKCPVOWKaNwrKSLZyZjv2Of/Gmv
 D6N4+A+Xds9dZq9JFj7qideW91OOpCQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXyQNZ8pmxk8fq
 yif0moM5rYN26UuidfX039NslHDFli22Wh8nDWuLVAq1z/MaebBMPtkFC/DxFrwOxiCGH1H1oxe
 uAUh+bXJtx9tm4bB88yQWjhrOye2BvezejehVHrxIbIE2rXg9lpV3v0KIdpzXIhlbmBlJegcieW
 mkDe8YVhjzNUzNy3Ye5RrM1g27ZWxpf/K02bAYuD72jcOl5RaAqryLCaLUNSUoiln5FqkSR8J3j
 WudZNgE6cK93qh+F8UdE6bZfarLnKDUxdtfTkCaSbNBRfooh/S+mTh72gwwJN71ehp4f8uj62oO
 iQYXZJa1cSKYu10euioc1lhXL2aLjMba1V9CbhN0vugR5Uf9SJZi+NDBWqBhr6ZIsLxLJh/Gag7
 qNkWCJr42Ou+gY+Nh1rsyrGd6fF8z8qjclfPmjHuZD+4LBGpF2eofYsj53cNN+IRvoJHJmRTQ/u
 jQXLRDl5s+RvzPM1dmw==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28cb22 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index d15bcfff1759..a89fec2b565d 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -4,11 +4,13 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/interconnect-provider.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+#include <dt-bindings/interconnect/qcom,ipq5210.h>
 #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
 
 #include "clk-alpha-pll.h"
@@ -2606,6 +2608,16 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
+#define IPQ_APPS_ID			5210	/* some unique value */
+
+static const struct qcom_icc_hws_data icc_ipq5210_hws[] = {
+	{ MASTER_CNOC_PCIE0, SLAVE_CNOC_PCIE0, GCC_CNOC_PCIE0_1LANE_S_CLK },
+	{ MASTER_CNOC_PCIE1, SLAVE_CNOC_PCIE1, GCC_CNOC_PCIE1_2LANE_S_CLK },
+	{ MASTER_SNOC_PCIE0, SLAVE_SNOC_PCIE0, GCC_SNOC_PCIE0_AXI_M_CLK },
+	{ MASTER_SNOC_PCIE1, SLAVE_SNOC_PCIE1, GCC_SNOC_PCIE1_AXI_M_CLK },
+	{ MASTER_USB, SLAVE_USB, GCC_CNOC_USB_CLK },
+};
+
 static const struct of_device_id gcc_ipq5210_match_table[] = {
 	{ .compatible = "qcom,ipq5210-gcc" },
 	{ }
@@ -2634,6 +2646,9 @@ static const struct qcom_cc_desc gcc_ipq5210_desc = {
 	.num_resets = ARRAY_SIZE(gcc_ipq5210_resets),
 	.clk_hws = gcc_ipq5210_hws,
 	.num_clk_hws = ARRAY_SIZE(gcc_ipq5210_hws),
+	.icc_hws = icc_ipq5210_hws,
+	.num_icc_hws = ARRAY_SIZE(icc_ipq5210_hws),
+	.icc_first_node_id = IPQ_APPS_ID,
 };
 
 static int gcc_ipq5210_probe(struct platform_device *pdev)
@@ -2646,6 +2661,7 @@ static struct platform_driver gcc_ipq5210_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5210",
 		.of_match_table = gcc_ipq5210_match_table,
+		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.34.1

