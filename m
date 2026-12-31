Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710751;
	b=Z44CMb3jE5zds9JwmWVTM9eQskfUVUeGHn8wRx+xqFy6TCGTja6O91kQwEkspUllLqHM
	 ng7k4hnTNBw9TzHCLBp6wved/A6chb3dBptSz8khdFHkm3Cqdv/b9hxXDD4Tgwz1X/sgP
	 8FPOAJx3+fT4DTI/hffoP3ioUyvHkhh3+ICI4S1O8A1pleRTkEesDEVXcbfhPWT9O1jMJ
	 xkOkjMGzz7qRqXJKdcG75k/3XvFAwgVGie6hp8Q9RVHVcMNkRVsoG64xo2gHDpIkgbT1Q
	 PA9iu/Oyz3WFn4lx699Q8BGuAMKnvl8KJeI0UdJDb+k2pN/OC2sKVe3/BfhUaUQ31sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
	b=L/YqMLZvGc2BWmcQmxM9LjAtltZJyfzmBkevUO2NRQIR7Kqb/Nmw05+ehkrEfwbmRKvB
	 Rtgbg/dGDLcqfCedLBmB/1DCQsKgAYf4Kv8fYNiTBBXLSnd/jN7XWlZUINZ7zrNWKW62O
	 kF39I5sQ10FHqWqA6W0YOg6edspq67v5NM+qKCdC9TtlDJttNuhFbU998CRbRb37M8rbz
	 w3XRgW6MJBe6ZljIUZXb0Rj0xsN7/sWgp2IO12yEk0L1FaD6IzJgktpRepLbjU+azWE8I
	 pNuvfE7ek1UOApLVCIgkLS8pZvqD77aN2vMn9fZUGQAm77ouw0hnptusY1FBVLsZXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="O6/dNyP3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI0vYYfR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CB6606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CB6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O6/dNyP3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI0vYYfR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V8rU3828530
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=; b=O6/dNyP3lH1lIsfH
	7Q8B48jLMq2Q1CXoyOjETkavdunoGujqLDEWL4IO3ChsiqSs47STn231RuuSsBw6
	G4E+TVgHYBRA2n7Ebd6ufoEQcC1Z0pU/ZYOIqDRcVifuorEQ3hgfPU+1a6fH2Eyt
	fC8qzwHEQNjHhIyqQWROhnQKOXw6NF8WGkb9UU4wobc031/BYPNxn+10iCVj94b7
	aYAXPfGPWh2KjdUpgx8E+UdNjTBeqhB60kEEBMI5xwP2lV6SEDXrt2aC+PjvPU2b
	iQqHIpz9XAbe6BbMFjVp9W/A80pXktAgEHKQE8Bu19pGMP2QXA1X9/knla+u+8NK
	u1Fxhg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40y5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71af31576so70706365ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710750; x=1799315550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
        b=fI0vYYfRpfjHmcfxuqx5rV4Hx2gi78F7SBqAgsivJVhqc9nqFwpTXKtyVUkOMJR0vH
         Mudpu0EvA2J+qWFf66dXriFyEbDoJGgSSsGcFcqx1+pDc5N2c5GYE+1J5Sg4Vz9d22ev
         VTs91OVRpllum6bbgLqhooAVAFDIebbdjwkNZN6OYGeb0kXPUWLuEQFJw5q7RVWVdfOW
         2Rl7uAvWX2QeZHnGc1A3ZUotPJXt8dOHNvL5LZm4Nv1lkt7+aaJXpS5r4AwlUYHZJna1
         L84r6d/jDo2LPnJWVSJEbbK00CwBu67d5evEV5rwQxjLew/AUi08wShS16DZ61xZXktE
         vAbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710750; x=1799315550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
        b=pBR8I4Zfv3CIJXN1AO35dZoW1sLvtjjZTxkWeO07cFZO5JJXzpcTBs6Z8y7v3mm+Up
         EYksz3QPg9YjLIA0go/X2PNHeUdlV1FLLvoh+m7n8Rl5jhClkFa1DjQDjDPBQOluKpJR
         hoGYrMvQkk9KGoJ13yovU2tS3BGS9cj24siMc4y8d5AQGbQsONHOfPLnZqKpb7A/6dIX
         VmvQSysP8viwRrXv4y8Y8PM5jsae27hD/uy7FdhBDVUYaEs/graG7bzYOJh3wXd3lt2L
         gPpGujJ5UuWq82IzniXF77awR3abFX5/V/03ZlEN2eotFrFxS5jEiYZNZ/DErSEn4nsM
         LcYg==
X-Gm-Message-State: AB4q+uG6S3+cyWZbpmEdsOThbLaukqDDNINvft1+Fz3YXaOkq+fROxtj
	G+P5+OBiG30u6XiZkK15RbnrMHaQnPM7rULjM9EvPSWrfnz6RWg61PYS/RIGnVCSDhpDLvI2EbU
	o0AsaKjjAVv75rkUcXpSsPtT1E7xsZCvFuZvfoR9moO7wBDcRtBmDC9PkWl17kGPmQnuC
X-Gm-Gg: AZFdTZeVFQHtiVscfalLWsOQCEYJJAwT5Sg0ijUTUif+9u68A1IaMinfLHcphQcsKlj
	umPTp4WLGuewNO1NLw53IuwMSDie5/zWygXG3UyH+eXXOk1rEq0DG0r8JE0UaIAWLzsYPo+T2t5
	oTqR48dF3uULpo+QknxVPPU7l43YzRjLTTGEyAMQVx0EK41QsIUv2F7NIWm9qs8I+Qc4r11FohP
	NbT+IP1FmPTOjUo/kNF0TaOMl2UMSByo74aRXlhQ/t5bKTENYZ/sqbkkTBAtyRNlK7GGRhC459D
	a9r4ZrqSbiucebh9D0y/QLUQrXPl85aeqFE4VtOkw/eygKdNfSHhAfII3/IATDyquinHazPKkmq
	6BYsXwRul01yIU7MiHxk68PTr8Eo8iSSrG3gnQmoepCH0XvDiMi4GzKEtbNaqBX93Mrs4dzbVSq
	EdAUM=
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr234448445ad.35.1798710749594;
        Thu, 31 Dec 2026 01:52:29 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr234448255ad.35.1798710749001;
        Thu, 31 Dec 2026 01:52:29 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:28 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:57 +0530
Subject: [PATCH 4/7] arm64: dts: qcom: glymur: Add ADC support for Glymur
 boards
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
Message-Id: <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=8782;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=MepiqS+47kHACLKipohBE6eAee/usxwXXDT1SZbGN3o=;
 b=6mU1oL+kRWs98vdsT8rV2FFP0rihzc64AwjfCecpkAbt7hJFOGjBxiZIb3wGWcPn93xLmK7Al
 sMxEALg2bmEArSZy5lFptcQ/5cLLsToWMKPsWEt8jTAE39ZDvZnDpOD
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX0A87HC2HLntR
 vrnIPqrJ0kxF3XmmSNVncKiQ4erIQfO9o5Pupv4P5puKig/DaQV3L+dJ+/lATebkPqbmftEW85r
 HOjorCcvDDbHTCc2LT7Q+UFpqT7bQs8=
X-Proofpoint-GUID: 9322hrAMcewFB9CLT2cgIx27TAS_G2mi
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3625de cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=5GrCnCWAaQCD6vnymB4A:9 a=3Twl01LU5zo1QbzG:21
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX46xGMHaGGWbh
 qTAYW++2w3Dac842uZbIhCK1XlDu1ch87DoAWpmBTuejqd+SX+P5EtpqDSK7nXU7kkuox8fXlWr
 0EfAU8KBPmYEA6CmA/dCppJU2ogysMQ1w/L92pJgCk5JIBtR0bP0ODjtaL6nQEPKR3h1/NiHYKn
 QsBcW6YMPnGUy7tUAiLRjVjBXsGHfHCvYxOWAsWbJr7begk2AE3cZMyQeyuyyS/5iUIFOXIZWiS
 0F20hvnP6A3rzaHjD59mrKMMVWg0JsfzHBQR4zOle/AE2gLFubMEhAvVmQqy4ZkO6qOeJRGNyeT
 WJiDiF7RjT5i78CxwBMwie6ulLnj/28ydMePtcuy8ui5cE0AzoVzpV3iFAzTo5xqaUXrT0FDBjo
 O0PSFxFXT11RZ6GK6zqTvH9MF9Xy8/qbOHZ62l/ZtYwy2PGqTQhpNJTXQFoN9yEtpA+0cb60aGr
 GWOpMpI1IQ1issGoSqQ==
X-Proofpoint-ORIG-GUID: 9322hrAMcewFB9CLT2cgIx27TAS_G2mi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310039

Add the ADC channels under the PMK8850 ADC node for the
other PMICs on the board with ADC peripherals. This includes
voltage reference, die temperature and VPH power channels
per PMIC.

Add a thermal zone corresponding to the PMK8850 xo_therm
ADC thermistor channel to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature reading
from the newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 +++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++++
 arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
 arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
 5 files changed, 261 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
index 439838e8a27e..78bff09ab734 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
@@ -12,3 +12,35 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD";
 	compatible = "qcom,glymur-crd", "qcom,glymur";
 };
+
+&pmcx0102_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmk8850_vadc {
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmcx0102_d_e0_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmcx0102_d_e0_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmcx0102_d_e0_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmcx0102_d_e0_vph_pwr";
+	};
+};
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};
diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..bf9a35ed97d8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -126,6 +126,26 @@ pmic_glink_ss_in1: endpoint {
 		};
 	};
 
+	thermal-zones {
+		xo-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+	};
+
 	vreg_edp_3p3: regulator-edp-3p3 {
 		compatible = "regulator-fixed";
 
@@ -688,6 +708,21 @@ &pcie6_port0 {
 	wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
 };
 
+&pmcx0102_c_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 2)>;
+	io-channel-names = "thermal";
+};
+
+&pmcx0102_c_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 2)>;
+	io-channel-names = "thermal";
+};
+
+&pmcx0102_d_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 3)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0110_f_e1_gpios {
 	nvme_sec_reg_en: nvme-reg-en-state {
 		pins = "gpio14";
@@ -711,6 +746,11 @@ nvme_reg_en: nvme-reg-en-state {
 	};
 };
 
+&pmh0101_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0110_f_e0_gpios {
 	misc_3p3_reg_en: misc-3p3-reg-en-state {
 		pins = "gpio6";
@@ -724,10 +764,162 @@ misc_3p3_reg_en: misc-3p3-reg-en-state {
 	};
 };
 
+&pmh0110_f_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 5)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_f_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 5)>;
+	io-channel-names = "thermal";
+};
+
 &pmk8850_rtc {
 	qcom,no-alarm;
 };
 
+&pmk8850_vadc {
+	channel@100 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 1)>;
+		label = "pmh0101_offset_ref";
+	};
+
+	channel@101 {
+		reg = <ADC5_GEN4_1P25VREF(0, 1)>;
+		label = "pmh0101_vref_1p25";
+	};
+
+	channel@103 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 1)>;
+		label = "pmh0101_die_temp";
+	};
+
+	channel@18e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 1)>;
+		label = "pmh0101_vph_pwr";
+	};
+
+	channel@200 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 2)>;
+		label = "pmcx0102_c_e0_offset_ref";
+	};
+
+	channel@201 {
+		reg = <ADC5_GEN4_1P25VREF(0, 2)>;
+		label = "pmcx0102_c_e0_vref_1p25";
+	};
+
+	channel@203 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 2)>;
+		label = "pmcx0102_c_e0_die_temp";
+	};
+
+	channel@28e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 2)>;
+		label = "pmcx0102_c_e0_vph_pwr";
+	};
+
+	channel@500 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 5)>;
+		label = "pmh0110_f_e0_offset_ref";
+	};
+
+	channel@501 {
+		reg = <ADC5_GEN4_1P25VREF(0, 5)>;
+		label = "pmh0110_f_e0_vref_1p25";
+	};
+
+	channel@503 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 5)>;
+		label = "pmh0110_f_e0_die_temp";
+	};
+
+	channel@58e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 5)>;
+		label = "pmh0110_f_e0_vph_pwr";
+	};
+
+	channel@700 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 7)>;
+		label = "pmh0110_h_e0_offset_ref";
+	};
+
+	channel@701 {
+		reg = <ADC5_GEN4_1P25VREF(0, 7)>;
+		label = "pmh0110_h_e0_vref_1p25";
+	};
+
+	channel@703 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 7)>;
+		label = "pmh0110_h_e0_die_temp";
+	};
+
+	channel@78e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 7)>;
+		label = "pmh0110_h_e0_vph_pwr";
+	};
+
+	channel@2200 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 2)>;
+		label = "pmcx0102_c_e1_offset_ref";
+	};
+
+	channel@2201 {
+		reg = <ADC5_GEN4_1P25VREF(1, 2)>;
+		label = "pmcx0102_c_e1_vref_1p25";
+	};
+
+	channel@2203 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 2)>;
+		label = "pmcx0102_c_e1_die_temp";
+	};
+
+	channel@228e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 2)>;
+		label = "pmcx0102_c_e1_vph_pwr";
+	};
+
+	channel@2300 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 3)>;
+		label = "pmcx0102_d_e1_offset_ref";
+	};
+
+	channel@2301 {
+		reg = <ADC5_GEN4_1P25VREF(1, 3)>;
+		label = "pmcx0102_d_e1_vref_1p25";
+	};
+
+	channel@2303 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 3)>;
+		label = "pmcx0102_d_e1_die_temp";
+	};
+
+	channel@238e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 3)>;
+		label = "pmcx0102_d_e1_vph_pwr";
+	};
+
+	channel@2500 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 5)>;
+		label = "pmh0110_f_e1_offset_ref";
+	};
+
+	channel@2501 {
+		reg = <ADC5_GEN4_1P25VREF(1, 5)>;
+		label = "pmh0110_f_e1_vref_1p25";
+	};
+
+	channel@2503 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 5)>;
+		label = "pmh0110_f_e1_die_temp";
+	};
+
+	channel@258e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 5)>;
+		label = "pmh0110_f_e1_vph_pwr";
+	};
+};
+
 &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 	status = "okay";
diff --git a/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts b/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
index 5b4c6f80cfab..7820c50f4457 100644
--- a/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
@@ -12,3 +12,30 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD (SiP)";
 	compatible = "qcom,glymur-sip-crd", "qcom,glymur";
 };
+
+&pmcx0102_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmk8850_vadc {
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmcx0102_d_e0_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmcx0102_d_e0_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmcx0102_d_e0_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmcx0102_d_e0_vph_pwr";
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/kalambo-crd.dts b/arch/arm64/boot/dts/qcom/kalambo-crd.dts
index a596d13b8881..cf4e10fd3614 100644
--- a/arch/arm64/boot/dts/qcom/kalambo-crd.dts
+++ b/arch/arm64/boot/dts/qcom/kalambo-crd.dts
@@ -12,3 +12,8 @@ / {
 	model = "Qualcomm Technologies, Inc. Kalambo CRD";
 	compatible = "qcom,kalambo-crd", "qcom,kalambo";
 };
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};
diff --git a/arch/arm64/boot/dts/qcom/mahua-crd.dts b/arch/arm64/boot/dts/qcom/mahua-crd.dts
index 4e4b253b3e94..8aebc6f0ad21 100644
--- a/arch/arm64/boot/dts/qcom/mahua-crd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-crd.dts
@@ -33,3 +33,8 @@ &pcie3b_phy {
 	vdda-phy-supply = <&vreg_l3c1>;
 	vdda-pll-supply = <&vreg_l2c1>;
 };
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};

-- 
2.43.0

