Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363468;
	b=LjLNehb1i4dgycFewxvf7Q925Thji/vhWj3bWwrORx7VqKji9l0VoVgwlRHM5qgnHAJ7
	 Y+zPRjT6jZlPEmoUoj+jV7cRgHItkhg7xJMuL3vK2BTtax1v5I+jfR6ukqOeO54D/ogvT
	 QOWBV0Mss2JoUht3SYuL2IhD3RNmzNiRx6eO8GtG+iOmQ3EkEdfsNBtCbZhJ8uwPKaH2z
	 Uyp06x1FNR+fBJOmz5WHH6aF8NB5reatEoeLtPlO9nINIWZUs4lfCpVZGhTdROF8YuaIC
	 i7jFYeaxQGpOBD6oDTx4jlN1DtKY+Gt7GgsuCX+rLwUstUchCn+ef87LlUAL1IKHIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
	b=XWxCCq0DmXrq0cj1dPxZH3MJCLFVHNawCqgQBx1JeTUCUNqKZGjyC5ogzGio3z8wWwXz
	 1axQXxmjQJJwG/doF41Yp7ImrpnMyA2JkOXmNL5/LOg8QMb+VPTGCkzfgKvtJbfOpdI7I
	 /FHG5rEFCKtBbv3gtCBSZPuyP/IEO88jEHRfy3zHeF4mAw/u5/LlDYjTyPT/D2ySUZhxF
	 uhs9HP9hYblye6/UUIXnJ2mRcOvsWkEoz2Yz13k2XCve5asqgYy9oaH2Gk1PXNpKgT5xY
	 emhc4/Wsk0Q9Zbp90z9FemepcvXpZBy3q/mjQkA3UJb1oh4NlkN5RFXREsqIGyyX2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JvzUgc3+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B3A606A332
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 05:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B3A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JvzUgc3+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GQH31440663
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 05:51:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=; b=EQLdLkCIrWmOFarF
	xVUiuVunfo6xLs6fRMhyfh+6xDWbqxeUPR7jTIUcDJD0JFSMO5S6Z6L7xBmbTOl0
	DULKl7eM+6pUYexuTPrJmifkSJjGkcfVmbIXFZZChwgC7Qn4F+5trWvpOMZ5tN/T
	Y5IJ7hOzh/Qeaw/Bga1pHG0DNKq2rC2v9ZJ1AOHI6W/5iTEKnyeBIibiioDXJASD
	V0R++s6R6xk5TJDSTbKlgcPieqX32sAksh9xQtQabVG48V/vg9AUCRbXlFXQgmoY
	oAJT6vF0DCkW1qPJwa2W4Oov5o34aEgI2FJ+4+a5/KuZnslgUCvsOt1AwHpXiYV0
	ACVksg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rg3gy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:51:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso534401a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 21:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363466; x=1796968266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=JvzUgc3+Qm4uLYoYeuOSaP6vABpcNlJD2gBAIVtSuqQps04g+x1hsQ0htHr/16bW0a
         iexQIZVP+Khgk2D2at3FCl/qoz3TJymMdkIFnZ1VXVK29Tt7uK/6gPtb3aZ2JL1bsPde
         AEE6mTjr4hfE3PsATL51kOhVHMBdgyydGtgX2YRigu1pocMZM0WHGYVvX+M5jpaoaVnd
         mo6H/8jqJFjdAwIcLbp/VTx+ybvrTutKPB90ddyNBV5FvDj91SImLlruG6gleEAkyJk7
         nra8W6NxEL79PF+v/HXfjhWiObq7uEq9W2n6nQ413uS1gfhDnTcrjPzzW1vrhJAOZtOL
         62iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363466; x=1796968266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=xE9WBbMfHHkSX001cxlhCs5eKxaWji8+Phxf+lyJmEHCfr7Q33xCaP1iJmv+ibbuSL
         LUa8X5huNr4ekAY86jIM4I15C6axysb4CF+Jua/KSNISDSTPzjgSBWBtWWgCuu5LGf98
         xpChC2qsY/7poWMoHRHSy/7knT3wWL47OoIr2A+kYJch2CuS5PcVgRC+Aao5NALK9hMM
         NAywAMYYoaLu2w34/LD3M4gU/tofyl2Iaxq0H/kg48o1MRF5knqNef5ZaZdZ/MJ8yehq
         4QDpYA44dTo4ig2v4nZyL8pVYdXwH9/0x81K8BA4Futy3CT3BAymJf57mtLQZl7nBnfD
         88ng==
X-Gm-Message-State: APuU4Z/dM9KWEdpZEOvCDUNTpVu/Ccrr9KC1Gffu8nZ5zScE4GGQ46uj
	jHpv7vG4L4nPC9gZKVa4EqyIWaLyRK5TRknjEogH8C+OmD2EWhJKEZSXNao+D5JQmxS5IJOFwxQ
	ptFAKFKjY4kw9pEWz6ox1oMadEvD6gFCq0CWmn39o2cOni3b+dGvHiMB0ScVCoOVvFEoz
X-Gm-Gg: AZFdTZfzrXGC0KjULdsrRcRSwyoVNqkihInlfmXyQ8BpF3qbkyOIrRe2qhtk7tqsB7y
	pdUieGNc3TbhYtvOpDJuA8UwF1G6f8owcOu7PM3GYvRjRgfG4L4/GYhOHdkKPWEDc6ujRswjnlH
	nndQnnCYmIGzaS7FLzNUY64fsjo+uYFqWJEPuSkcnfAsWy/ZjJIlchy7k9lWluUKgtZgHh5EQYv
	MQ/Am+SXyl9Rw/Yyd6emVDHSn2M53G0Of9tIkZvtqFtNowinpcKwFXkacyduuvGKapzDKosXPmV
	yZK3unKjLnuSNAj4O70WNYaP2FYrs2f0IJ9O97nAJMYoGRoEBxKat4vDPhWYWEOKwk6+2gyBBZU
	NZrGEjhKfQRwUtCIW7xWWWwQhrgJdNBOPgIK0VL9M6jy0A4YMfkmERLpnw3apzF0mOElb
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811799a91.38.1796363466498;
        Thu, 03 Dec 2026 21:51:06 -0800 (PST)
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811772a91.38.1796363465759;
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:06 +0530
Subject: [PATCH v6 5/8] mfd: qcom-pm8008: Drop GPIO support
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
Message-Id: <20261204-pm8010_i2c_support-v6-5-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=2884;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=p45ltCTOXmm25G6aHTO3+F2gbZklXBgNcF/v7eXUuOk=;
 b=MhKwp1U5nBzloKqEGU30UFrOCNexQ3Qva+YZtgHHsXT7H+TDWDZ2rM0nkwk3iazmVPzrqw50h
 p5dVZD7XEhcDVy0pXqsMPNwm085jyDTGE4JmpeWaVc3cTWqjOtcOWhk
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: TvuWgHjSTPyeTOjk1vRRPGi62QKVDLO-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXyFwsTguYQr+U
 Gcf+9bvc+NeKSM9HgNxNC1x4VD4zp27TUAbFjaGX3/0urF0B1c2xlvDRftxLaaS6OR70R+zCssR
 yLoNQIyf/aywgIpItZNaRSPiEfBbc3w=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b1254cb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=-NFQ3DzUh64S9De9z5UA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: TvuWgHjSTPyeTOjk1vRRPGi62QKVDLO-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX95B7CniS8qVi
 sP5Vv71absnOol24nxy/QdZAlxw5AQCA7jZoli1xXkk3iAKrU0jyDJtLX4nO5ngHtGwKt6ElW/V
 tzjSB6qZ69a6vKk26ZldiYY7c9i2fFticC7lpj1Im/uzLughk4diiQFqnjNwq4NYwHIQnTODeUd
 Y2zbSAb/Byxh6yz6ypIBBDGU+bVZvhG4lTGAYJ0/bwA+KhZrybpv6tAxurkWymhdqOG3NPvEEah
 tD52PEXYCdUbsnxHd2yT2VbgMb8uPQzyqsH0OpfHxVz7JB9Q8owtf94mqdYAy1Rxrj7vQJCuUp5
 cZdTuiOmrJUv2RdlCO+b6UJ7erYpOImltvyTOhV/b3/sO44yDzTm0HD7FXrf0nZaMTMrDslG3M2
 yrjZshweTAiS0MY+OFNyE9rFyDB9U6QRDjT8qJh7HzveTuT6PBJTVdOABMixPv+4cqBf4nMpVLd
 l95mp96EKIqKLlqPALg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

GPIOs used on PM8008 and also the upcoming PM8010 have fixed
functions (reset and interrupt input functionality) so it is
not useful to expose them for general-purpose usage. Drop the
GPIO MFD cell and associated peripheral definitions.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index c1d522ecc938..8cdf4fa5423a 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -31,19 +31,13 @@
 enum {
 	PM8008_MISC,
 	PM8008_TEMP_ALARM,
-	PM8008_GPIO1,
-	PM8008_GPIO2,
 	PM8008_NUM_PERIPHS,
 };
 
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
-#define PM8008_PERIPH_2_BASE	0xc000
-#define PM8008_PERIPH_3_BASE	0xc100
 
 #define PM8008_TEMP_ALARM_ADDR	PM8008_PERIPH_1_BASE
-#define PM8008_GPIO1_ADDR	PM8008_PERIPH_2_BASE
-#define PM8008_GPIO2_ADDR	PM8008_PERIPH_3_BASE
 
 /* PM8008 IRQ numbers */
 #define PM8008_IRQ_MISC_UVLO	0
@@ -52,8 +46,6 @@ enum {
 #define PM8008_IRQ_MISC_OTST3	3
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
-#define PM8008_IRQ_GPIO1	6
-#define PM8008_IRQ_GPIO2	7
 
 enum {
 	SET_TYPE_INDEX,
@@ -84,15 +76,11 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_MISC_OTST3,   PM8008_MISC,	BIT(3), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_MISC_LDO_OCP, PM8008_MISC,	BIT(4), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO1,	      PM8008_GPIO1,	BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO2,	      PM8008_GPIO2,	BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
-	PM8008_PERIPH_2_BASE,
-	PM8008_PERIPH_3_BASE,
 };
 
 static unsigned int pm8008_get_irq_reg(struct regmap_irq_chip_data *data,
@@ -180,7 +168,6 @@ static const struct resource pm8008_temp_res[] = {
 static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_NAME("pm8008-regulator"),
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
-	MFD_CELL_NAME("pm8008-gpio"),
 };
 
 static void devm_irq_domain_fwnode_release(void *data)
@@ -252,9 +239,6 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 	}
 
-	/* Needed by GPIO driver. */
-	dev_set_drvdata(dev, regmap_irq_get_domain(irq_data));
-
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
 				ARRAY_SIZE(pm8008_cells), NULL, 0,
 				regmap_irq_get_domain(irq_data));

-- 
2.43.0

