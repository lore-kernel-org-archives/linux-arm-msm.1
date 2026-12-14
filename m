Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245204;
	b=2DoU2Bb/k5InbSIthI59TGR/jO/ovhvyb/nr0M+1jBs5mJ4zyMQUszMWnHytJUIHXj6j
	 0Mx4/KhBIl76gLk5gFQWrWn08Db1iuMEzQcV4C4gDFXMQO9klDqtbAsqFN5RO90a56QKc
	 rrJWKhjodF5VUfs+5Ao345Wl1ikdtty37l60h2kvTJOSf60Gne/Kb1JdTkGe9w5p18iqa
	 NWLD+tGY0Itbq5COJMg9Qpo+WwfmqhBLRF8lfJXC6Mdumcw4QDsZ1F8Dkd3a3LWnVGYwV
	 W6ni0CqBCKCfYRuIC2+O63qXMhbHVdr1zL5bs5KEpzOE7Pk+CnKNGzUtbvrqCvmKutg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=Yrz3eqZF6eoed5xnGPIvHmEWOK7mIzKYE7160HF0N9NUN2WTrYh/1DsLQL3CuUTGljxN
	 Cp0ZEDBXYag0J/Gj+aJ4/2AJ1lHm0bsW2YHPW4j37/x8fvNCZdnYI/SG+TLiwWaIJIncS
	 ByXSgFlxQXEgx1A1mJI5RvV3oQapD/wrxBgK72KW52DWvQK/fT5BV0PwcewR+6rhny2j8
	 svSfntb0H9iK7n/GSYvqxASaUe0G7KZXGQWKXgq/UQ+TRqd6a/NPfjocBV3Jz2HJ6/ijf
	 ByH6QCy/qufpmwunC1UMCBuq5kwbHRZCs+lAQTNN9c6fUhbG538cGyJTzR2RhbL/YkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7lwKua8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKnT+Ctn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F313460A262F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F313460A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7lwKua8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKnT+Ctn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6mU1510048
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=p7lwKua813riHCkj
	gkY8HgWOgFZNcIcXnCwpM8sh6dxDl8nIj5TEaAVciyVXU8tRfBZCnCaOuVvTq80q
	9luIZEx+2W0BMLfXKoMX7zRGiPhNHDOh0KLJ/nMH2IF+kCOcCRSrba4OqONHRsIM
	EvizXP25Hl4igOCBysys+oiG985f8HTx6lDDy0SU1UU7yDm27bM1K5zETvMRbHpL
	bQ6Rjt4CeGd1x4MfZdJaSvyNZUV3nSy0IBojuPfC5AnF4gefNViB+zAkaSERUP4n
	TIcUgFdbAOwBG8ZLV6HBMXwdcrBE9bZWMzZ+pXUagA0ENkSG6RAs297o3F5+QDJZ
	QHzqFA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9885r9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1088194a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245193; x=1797849993; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=eKnT+CtnCzmaEeK6e5QrDS3FxKzQ2ISi3Kid12kZ9Fj2W5JdNA923eN/YAcxndCXzi
         wd0olaIAEjFg6j68yuVxoIptE/Btp0fBpRooEwSozVp4OZjnWaLDlzgmCGimd/apYkr0
         IwrolyoBAW3R9zhkg2WsnCmmW6oC6/E57cVnLDLb65KVs95rrr4GPAVLSFMJFnMBkzd5
         iX2gHVzwp9evFJjyzNgpSHYJ0x679E/oC2KaTfoG2BE0Ny23RTtQ+G+XovrgCfrgXRHy
         bgHL/+aH6AyeZAA3r/WNBrZytx5K9N9u3h7ZLyavMXrRun1cNmAQ4jw20Oarhf127IBA
         FCEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245193; x=1797849993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=VmqgKALhdb+bvnNxlaeCsmN3sZXltwyqZKX0jSkUlUgXijCCCJfpnFgXCYMhICLt7G
         nOrnOkvwVH2y9ea7UebntXs14reZe1YhKrm+BoPdVynP+ru6IbXx93vT0ClJ0eU/Esho
         MIk57qX5duNAJAp0hnsDVSzSccCQwVHjtPWH1VJwRbUOaAMa8UEqP5R/uAhAiZSohryr
         Ommyq0AzU+fdG0BOr2sE38gRUGoCpWqHBnmIJRfv5IAPYWMJCYNdNC2Hq5Uk0FLOzJVg
         12AJsKyS+3nJ4JIKrXpVX4YR6ZSKsEwpf7+NCZjrGdvOvxGMaiGz6E4UPyM/+ybXs5Iv
         4YxA==
X-Forwarded-Encrypted: i=1; AL+hErGi+cn013gP3Yp4+aS9mN03UjI+eSmHV7UxPI/4OXADFfYLPawZSWIWTc7m4EDnm2B31rcqC6AJg8CQe7s9@vger.kernel.org
X-Gm-Message-State: APuU4Z9YYjzeNcrXJ7pMaAk1Di0ctDH7r6cMc+9QGqQl1BDzeAzBy6bn
	Ddc0jcNAcjAyNd0inRiKhrx31V40Pl6sbdR/NdQBXHdkD9HJBMUkc1WuSTxRllgGd07dqtCZzqo
	6DOtZ8hCbeTahVH32ln0mXdjWD1bHEY5X9b9iu38iHFs82hfocIUVLYemZI0F0Kmnd0lx
X-Gm-Gg: AZFdTZdO6NkBF0cjsJL039UPLQruHqLNL8I3/dCHDpwjGgUtMtebSzNGPy4dH/BCTSr
	RpVcfYQoQ7MYHfvCvtwGzXH2It03VdXkJ6OdvXOxxaFEJPO6QGYXubkuyXfqixEzJh4DtgHCZr8
	aQO7hGhEQBhcspohhamGRACiGdy8g7xinesyVjBiwO+bptbbvljARSj9Zpwx2eS6aKUzn2NbrG7
	ON3Y6saq0Ra6aesikPvBPN9TwYtfNil7VT8l/o3ir8kBGKcGhQQtIo4LcEwohikFaaZG1YuAaoE
	RlISApAn6yE3/gDUCqcZnqld2agqNs/So/vIb18i8TMIM//2vrCe7wEnajWeZOzTct7+X+2cdf7
	s8AfkA0mXNNInGxN/40SKEEPrqOchwjPtNNCAVIlIrOp60neMfIenaBivvpmVMGwf9y5PZzg9k1
	oBUmLhbhmfXU9ishRq6cRz2XEAY/qGDpoOt7Zrpuo9coXzF3ZCCA==
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780210637.13.1797245193514;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780184637.13.1797245193029;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:32 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:34 +0800
Subject: [PATCH v25 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-8-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=ZrHIEI5uX0gmNd/NKsNOtqMYX7yUzsosqAt7WjxZZbpcxKICQfW9zvlxNbGvcST2ZPGi19Clz
 Yb68M+pFmw8Ce7LjZjEvJfMKzKypUYoq4Nsi6ZKK/AsCUz2QZRLqKTx
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fc90a cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: bNNHYL3WCHkU76BhR7jN_3VIpYXlJ8fL
X-Proofpoint-ORIG-GUID: bNNHYL3WCHkU76BhR7jN_3VIpYXlJ8fL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXwPJz9WVhmTWh
 0S/e7E/SasMfhoCPph1eWfAbrO05QTXU6k4GpYWM7wsNHEMaQjk4XucywXvtsOj3oToiwM8Oe10
 eXIgAdDu+8C5hqqGjDBcsEnLrvVou98BiboZN3kMftO4aw2i+GrP4jDu1U4jMTvlYDfPdOD8+M2
 4up2PkujlcX35vv5lbl8GpulFJsu24IJSrIS/ApZnmpqiaWUouShpFFsD/QIx71IiDyjndF6YM3
 80BO4koXOYvvXm8ZyMgG4RIAutHLAi//cd4Rw/uFdySozHScqY3jZI6QfDPcg9cBd78GV8FIo2P
 2I6Ya0huyEPO+46ke6GIQkYVmt3NZq4qpe9XOpXToRLPMMj/IJiUJfSFUfX1gPBF8W8KPMCmivW
 72927X8zf6v36HV0wvwQuWwMOGi4eAFwU0O3WSOqsOWWm1j7jK0VonlMd16lPq/Tc/mVFXuZpKh
 rQ7jz/qQzHXRRDbzzMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX4AWNvKTXVtV9
 J2VHD/RPaAGp2ytYS4ZGwf0NtJbVP0Gba95dhjPtCAEN4HZ36JT93KhONI6lNFIqCv27En4XXh/
 yW3d8waSncy4RAQcQUE36ATASWNkooc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

