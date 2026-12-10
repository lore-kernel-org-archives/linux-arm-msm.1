Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877854;
	b=ga6b3QI1Qc14jcJ2ktgyFUbIKYopq48ODrs3vKQs+NjpLosEuOtaqUHQbCs20bO9tVbe
	 xEMS4S84qonhgpiwrV0JKfUAOOw0iwsmFvzDJqNyuardyJw/2rLPvGmaeLSqJ5XnxaAu1
	 QEPtWKEDOaE9ypnrGitOtW34epz20+Ab2KTsw2b5XVg6TotKWDgPIYvGV9X0NL21OyNn9
	 C9T3AjVVhSaGJX+/b6ZXT1BFAiRwuCsFvjQvGVuZ6YcZoo6Cu8nGqC0hLMa4moNDboi9Z
	 r9eNpqOR0/SkJ7YiJk5Bldu4bI5hnIBXP8FUeuPm4xOg4EeEAdOXxrylzN5PqN12jkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=;
	b=1Y6HjSI9I5TcoPbKezW2oJhZxGqMAYjbS2Cg5M3AKJNS/IiAIPLkNx0Z7wDectxuTeoB
	 KCMrinM3jvOylC0kRRtE31GDErcas4McmqzZHKnq+AptOnsabuj5Ws7CErQYoBS1oK2Pv
	 hKm2+8hT/25nIXE6TWKD1gG969O+SeN+O6OKTqjB+0jDdrPIVecE2o+RJF/+suXW+Gbvd
	 vJuFHtRHgBRXKUopOCqwGRSKR6+6u7SDDrlh7q3yp8CZBqsl0u/9+lKR9RVOVE6qCJQbF
	 Omh5q+Yy76orFgcwBk6akIYZOfDkibz6qJd8LxDLNg6jXVKn6QCidkEub0abkes3Bdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBjt8zBg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gRfOaj2Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0A8606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0A8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBjt8zBg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gRfOaj2Q
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MgJMP1063573
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=; b=iBjt8zBg5Bp276Bn
	FMOV/hp1x7YYJVu3dNEsaMzCE5+z6qqjcMC4jY3+Tr1Akn/szKOHpdHOc6Ku7WZy
	c9thOFfSSUSBdo4YjKzYIPPpbRiKMfBldjHnKlCePxBYdADaJ3eKqPte3oDzskEk
	cch2/spfWi7pwztWxh0Ky3cu3cKWBWaUFs75CXbORPC+lVw2MznTXVmNJ3OHJIbh
	1YvEmw2lpClHMxV2SOWaOkPmLvGH5BTUZUq/03MUoX6+0d7D/NOhMnzp9UjL6sir
	6LJYeX6P2C9wMo9LYY7erjlb0LqFgp1E0IdrPhTWZSVFPYLpqYFLhlCa+eTU32uK
	wf6RWg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqv4kd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2457720eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877852; x=1797482652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=;
        b=gRfOaj2Qqg3/P5XHGa4YuamLZzhle8pUooSMKsfTDinD9xhxnISol/lXXuxYNvj1fK
         Pb6zschGbxBmBJYaKEuCrmsYppcAIN/k+jucHpqG0wK8VBEuL0PwI1nqIvfb7rTXRIcf
         CO6Dy3rw+wTOwhpcYH/5YKlTGQpyWmQzn9cwjnmlkqEFZlNoQsSZro/1RAxyMV+JVjPf
         WmPQDUweibJmEYfn5QbotDZH0nccfUisRl2X2jHYgIIknHdXhhdnAjDKl66G6uE/zsnl
         ziMneqrHa/MWggFXVm3yrJbsjURMUPrB8ws49hnW7uNBDY75oeoUT+8x9UkNkSbQn3IV
         HDtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877852; x=1797482652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=;
        b=W+K8Y3wk8QI0KTWhXhdHtUcAFQXe1OO69ocM0d0tML4KOGIqQlvRGQZi23p0BzDAsw
         PduYJjQ1hxcvfMPg+Uy0QGtF6TtLSEYsSK/ixzqgC/UqJXfe1OjClmGBFuS2SY9iIIuF
         X12u1OQLn9fNdP13a7M6+lpkHXENKyqzBHkhF+k8rArlErC1kPo1bC4Nl3LCwbJLQcrs
         Q+0mhIL8obp3epA/d3DvHpEiwbiTQOJhje/DlI3W8fuMY+H0JbBJL24q6a0IdPGdw0sh
         cNAnmtfLNNhDk0toaLHvIjSq5i+cJeTen8NZ4qk/kVPsdsMMdTEzASHLn4BWGVv1CAhu
         m7dQ==
X-Gm-Message-State: AB4q+uFSFwje+6Eefc7g+ZYHax7j2HmB2/HKXPn8Z5ggPK4fdb9zySlV
	VHKIaruTsgXffS8di0SmlOiyKyYsei6tVEEpEouZ7gpd1+xZ7Xpnu5rz1fYRr/+EnUY9XA1NiPm
	KkqcbSvbKjTVSKhBkmVwHdFrSicNa3x/AVQ8RcgneayD7Id/JzqoGTq60FrDZwoSgdKvb
X-Gm-Gg: AZFdTZdBqXpBXcExqTs5g45bnqemnGy4JBa6kd9xaozxvHCRtA/9ftzbCFiP0jb7qay
	oOTEDmdGJ11sQFYn1FQCb+T7E0i/BcRg0bhCKB/tYCqJHZ/Sqq7KYQK5zYu25YGcUKnSvisqdyL
	SeXmF4pjVigm1ZKHO8eqrvGsuXR69XGx08dQ5sx97fEKzporZ/QR/96CNE3C9Dcggc+Ar0ImSyh
	w9l5pxGGZ7SrIbRsFRZAvgF6WprX3VjpXtT41WeA7UgLsZ7D/AY77thZX4HK8+7jC8fd6OA5CPQ
	Ln18v0YzgJ6Za7959QUJzT/TLVYk3NnW5iX5aadkE2Br1ptOsV42UwpwIR8vYkBX+k2Xd7+kUbl
	71uuebXI7YGoYr3FEXX7ljo97ZA8TZqXmlEG4yvHwo8Zs6PQp5UJaEGvTwt8wE3JExfcvr7/fhN
	xYdldmoBcHkpIWjQ+H+nr9KNPsB1pDTwD6smBhva5RRK5yPtPIzURbbTCr3ssq/UA1oF3vtH0wo
	vo94ZoRvYvB
X-Received: by 2002:a05:7300:8803:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389bc604593mr4915420eec.40.1796877851980;
        Wed, 09 Dec 2026 20:44:11 -0800 (PST)
X-Received: by 2002:a05:7300:8803:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389bc604593mr4915401eec.40.1796877851486;
        Wed, 09 Dec 2026 20:44:11 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:11 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:13:59 +0530
Subject: [PATCH 2/2] pwm: ipq: Add support for IPQ9650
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
Message-Id: <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a2e1d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=JiOxuc53LlPSrTXlHKcA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX1ccGx3Elv+bQ
 gVhigKBd1y0SNwPmfo2l1VpIrJve2YBH8N6r0WzSObGuR09ipPsy1ZEFY9DUv6x4MVMLJeTVn7t
 UwZ/gK/WR2PRZ5Rd8yfyVQSpQKd2Fp4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX0tMhEyke2vjy
 5y0Ai/qPsousFs2sbG81EI7mRA/QzNnOMKbIxj2zSiYQXD94+Rfiy/w7W72VvjwIKEE8SgBk0H6
 NijqVHoekBr7+c3nIVAL9aHXTNzXrf8MpxOHkqtcS9IkOYXhW0yPhinTv5EfjU+AlSMv6KVUouq
 9ThCvBw4vTsOX852TCJEySakClJsbo1xHEnEGs4hUWu4r2slXmMKG50+UQ/+dHAKscCItP6qhY0
 x+6AU5Y463ShH6iM9FZru8wWLxphNFPGZSNz6WhUxSnh3SfSvE7e3Q4jNKV1lfRzyO7Plrveil0
 lQ70lM1LDgsTC1iiVc5Q8IdYTcpBqt4fFv3SPn+iUONSDKDy2FG5r2uiK8sVfuLQcUpUTTwK4lW
 Cav8vuTQI1PWg//rV3V1bSoONEhMjT5KnaQEzKTYLUoj9B3OQLu/n1M+AirNfIZISS0MPcRkvkQ
 lB3tcnL/E9jzrivo6nw==
X-Proofpoint-ORIG-GUID: r8p40lZo1C0cmSPBUa0UMfdRUbMJ-nlD
X-Proofpoint-GUID: r8p40lZo1C0cmSPBUa0UMfdRUbMJ-nlD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100018

IPQ9650 has six PWM channels instead of four. Introduce the device
data and identify the number of channels based on that.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/pwm/Kconfig   |  2 +-
 drivers/pwm/pwm-ipq.c | 27 +++++++++++++++++++++++----
 2 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 27c8a82b2687..94b98b1126c8 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -343,7 +343,7 @@ config PWM_IPQ
 	depends on HAVE_CLK && HAS_IOMEM
 	help
 	  Generic PWM framework driver for IPQ PWM block which supports
-	  4 pwm channels. Each of the these channels can be configured
+	  up to 6 pwm channels. Each of the these channels can be configured
 	  independent of each other.
 
 	  To compile this driver as a module, choose M here: the module
diff --git a/drivers/pwm/pwm-ipq.c b/drivers/pwm/pwm-ipq.c
index 3e1231b212b1..88bdfa3ca6d0 100644
--- a/drivers/pwm/pwm-ipq.c
+++ b/drivers/pwm/pwm-ipq.c
@@ -4,8 +4,8 @@
  *
  * Limitations:
  * - The PWM controller has no publicly available datasheet.
- * - Each of the four channels is programmed via two 32-bit registers
- *   (REG0 and REG1 at 8-byte stride).
+ * - The controller has up to six channels, each programmed via two
+ *   32-bit registers (REG0 and REG1 at 8-byte stride).
  * - Period and duty-cycle reconfiguration is fully atomic: new divider,
  *   pre-divider, and high-duration values are latched by setting the
  *   UPDATE bit (bit 30 in REG1). The hardware applies the new settings
@@ -27,6 +27,7 @@
 #include <linux/of.h>
 #include <linux/math64.h>
 #include <linux/of_device.h>
+#include <linux/property.h>
 #include <linux/bitfield.h>
 #include <linux/units.h>
 
@@ -58,6 +59,10 @@
  */
 #define IPQ_PWM_MAX_DIV			FIELD_MAX(IPQ_PWM_REG0_PWM_DIV)
 
+struct ipq_pwm_data {
+	unsigned int npwm;
+};
+
 struct ipq_pwm_chip {
 	void __iomem *mem;
 	unsigned long clk_rate;
@@ -207,12 +212,17 @@ static const struct pwm_ops ipq_pwm_ops = {
 static int ipq_pwm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct ipq_pwm_data *data;
 	struct ipq_pwm_chip *pwm;
 	struct pwm_chip *chip;
 	struct clk *clk;
 	int ret;
 
-	chip = devm_pwmchip_alloc(dev, 4, sizeof(*pwm));
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
+
+	chip = devm_pwmchip_alloc(dev, data->npwm, sizeof(*pwm));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
 	pwm = ipq_pwm_from_chip(chip);
@@ -244,8 +254,17 @@ static int ipq_pwm_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct ipq_pwm_data ipq6018_pwm_data = {
+	.npwm = 4,
+};
+
+static const struct ipq_pwm_data ipq9650_pwm_data = {
+	.npwm = 6,
+};
+
 static const struct of_device_id pwm_ipq_dt_match[] = {
-	{ .compatible = "qcom,ipq6018-pwm" },
+	{ .compatible = "qcom,ipq6018-pwm", .data = &ipq6018_pwm_data },
+	{ .compatible = "qcom,ipq9650-pwm", .data = &ipq9650_pwm_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pwm_ipq_dt_match);

-- 
2.34.1

