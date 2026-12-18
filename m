Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599538;
	b=OKAvC8Mm2J/v+IllRFIkqTiFC8GnB6c13I14ugESQ9Q46DIuhWeZDOh/6bU2geDka0hc
	 Qd7z25f2mqyrZ9GPnDq3lP+Bpq9i3PCo8ye7vxfH+STMnuhJ9oybpVjGFT2+oc2kSVmgi
	 ZIfsUEMwM4f+B/YgNC7XBwt1LDrV3ljHcAjoNllVeuAkmyXqmnunU4/ygTzr04c8iVHSe
	 f1riPXv3L6FKrcBEYVQeWjZ6EURIlEQuc5K1x5+VJbFM7+kiJLqH8fPhRBq7k45HnNGN0
	 qsZ19p6J1iLUgz0kod9GsUUpnyxRSmAclX/nCjbeE8BQdA4crba1m6pctpHLw+Ja1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=;
	b=bILZOGry+6O+c3zJ5denAU3UWWe9S89DezI9iKlkHLeDABfjiWv2AiCpwyELukviUzrW
	 pU/HcKviqdd5MphnjIjs4UL1A+Mq0WDtfQEZsJYDKZlxncIVHD3fUUUcvmHtA7QffKP6v
	 kN0qZNoevL2KxwXeGpebIAesRT/4RUbK5ctwgzAYZQDBdgWbEzL2LCPctPq/hPovx4/Zn
	 jKtfgNlCy8UVf/gJSSOh5ACqELWkqPyYBwmS2OugpD/T0kh/CjheKDjG6fvsYsp6MN0Ie
	 NHRj12PPs+bmnomEylPoWJoQHjxnq3xAgmELUmUKsMU9JsmKPN1oD63g1shnmGsytPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWw2K3fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8BS2i8I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DB8606A69A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DB8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWw2K3fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8BS2i8I
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkuo3727345
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=; b=FWw2K3fqsnE5kXn9
	QJgTbeGbt1BIrfF8RtnYVdcIbQ2ziD4AKLanB9TWcT58feVKOvYGh8AxlT6bV23s
	IboRB7VGh8Aamko4E+nEF9dZyJuixRL3YXVjb4ldJ0u2AemTMTh9CEFXUUWXty8B
	o7JEGkMwh3dj0LmjC1RIzyCc3Rl9vBQHZu4d3IZjCatNP6LzAHpfZjZolh0xGn30
	V5GAyhrJNBwNjfyoyD7TdOzlWKphThZSgCCaRnOW8Qxs741igo9iLN9Br8m3ZiHJ
	M8FIlzgDRDOegj29EyzEtGIs+dJ448YHRkboUDtbkTKsSxeREbP5Xm34DUUAiPMA
	cdxi9g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9ktn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:15 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so35469775ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599535; x=1798204335; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=;
        b=L8BS2i8IjTa/ddiNZvYsbjNMdQIpaPDK2x9/SXfUHzuJmPySV5M1weeeTf+4sxQFqk
         OUNTzFLmlYHiKsOFsJK7CviCuygY9LfZ/R+8X/+Gu5Lmnx8xDqGx/ju/K6gUlvB37g+4
         IExQGY7mueIDfweKF5AWecduJHYbCzD3wQuCz1IAL21ADuY/C2B+/rsdc0aXjCsmS7RW
         QGDIQ+yTxEmBCmrAEks5n+gE1ugEFn/rS1qr1WTA+SO8zkvmGsFN2RzEZX+GI4bmUHVq
         VPevUb5Xka/Y2yBz7GbvH119QlW5i9vPLq3VXcd9SOZWZ1GRNbKGbvSjfhpCVxzSTccC
         NBbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599535; x=1798204335;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=;
        b=NgKdvtwDWnhZ3rtbfz0zSbbGEgOuxkXMfoHurGkQXPBz9hGOxb20x/f394KN4D33rh
         bkJlPYDM/UXnSRF/s+ASfBTkCK32qU/kLdtgzh95Q6oNz9ESCIzwuZQUVZIhZrcEbvWn
         NCgXM1iGBj1rNccPsNm4GZhaSFSRdJR9vPZZJjA3m323ok8e7cPLda5nc1EH+KXxkIGW
         7YSF5r+NtKhw9+DQKrSTN5QRgdUnoBMHV3sOZkuSk2MlkT4PPvK2N22sS2vrTAo0vbRO
         SpJYf0FvqdNQ1YFbGb40iHgiPmAHv8f7f4T3SRv/kOpMJP4wrZOTnAUAEAmUUfqKQW0k
         LJPg==
X-Gm-Message-State: AB4q+uEk+ZoKsdaylrMHECSYRBIX8i4lIY1yDRHEACvw9aPR5PxEpHC+
	rWVQRxA6keo6muGQd/iKIWOqNut54OvOLwOgf7cknT+6kaHpGTT1qj8HzPMGs6Cdmtf9r2MfQ/U
	dwwhsufSljDLIAqRjDWC9ALGJrZyJuQb0lf6D/PqX38hfwiiV/jJunO3hzNOvYPIBqaOK
X-Gm-Gg: AZFdTZdxvzg4aYoq5oBuH3HyoLBHzNICRfB2D46uCtXAYZP2W9pDQQYPrX+45ft0B0X
	Io8qNe7ZCU8HMcGJfqdkpUU3+tKLsvDWwhYj6KGa/je3cYqwwSFbZtDTfuDm3SiSLg5O1HgkYm/
	HCsRQedZfvDSqHcj+2OTjAxIvHYxc4B2ZutnZFTVnnW0ZMsdMtLLsgbeEPJvQ6CgD003BUh0bEg
	Spxut9Ezt8Cateu6sF80c0emG67FmSnKNeP2ZizUMlAHDLzqJ0iXplH84MbrcdH24ByQP/q+LMF
	O8aU1VWiMSWIvDAeJeArmh9JKNJlWQHbCGislOqpT+wKfVJ4QN3ktkKXCnN/xw+ecQ4LlbkXEuF
	yg39ZVkhiD+lyScy0gr3+LjWsJMWwx9QgUMdrhID2GZli5Mf8L17nYf0vAUJp1+YgSWhNXuq/5+
	qo/lzOWx9hzxRfmHWeemh+
X-Received: by 2002:a17:903:2351:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f548caa856mr53293595ad.21.1797599534524;
        Fri, 18 Dec 2026 05:12:14 -0800 (PST)
X-Received: by 2002:a17:903:2351:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f548caa856mr53293175ad.21.1797599533942;
        Fri, 18 Dec 2026 05:12:13 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm31724415ad.74.2026.12.18.05.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:13 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:41:52 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: eliza-mtp: Add sound (speakers,
 headset codec, dmics)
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
Message-Id: <20261218-eliza-mtp-audio-v2-2-d2783c6eb803@oss.qualcomm.com>
References: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
In-Reply-To: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599523; l=7425;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=/YIQ9dJvUEUoKc/VwmuB4EzUhdEqLXzMs/QAm7RAoTM=;
 b=Gp+Rt1kfygFKiMRjXlPRLRzU3J/lWFLenc5ZQTMfkfytkrx5xVVyyE6nMz7KhCtMp1zQk+eKr
 wH1fSuoURT6CE0nA/jcjrf1utkEy1ws9Wb6sHsv0at/l8MrJk2tCD48
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/xSNqwPE3vRE
 R9lOd58IEg17/hQ8fBVPKvGgipoA4xtkZYkBKTjsYNS2BxG78LWbL3SGrinB25RLFL6+kQ6TlGS
 iAgQPduREG5JnbIusUCHK9NvOFwPjsSq1eW8dvS7UWXU3TjkM4hJtqTjdBHx68Y7FRt+/FF4wSg
 pJa5Qt09npeqejrmFdak+/lcC/u25heRLZEMy2kMAXRQKBFYGytzsWg6lDBejsJWsXYJ+vgJpri
 Y+46yg6p4W8XHXV4sM/qbdlXUTu/G8arZbDga9YnIYRf1lDozPgeyCJw58FgPVYdT7c33uauQYO
 /nRkvX8kGA7xj7JjmUVbTWqFmGtzq5PUtAg1iAndX+c3oJ6G+M7mLBrVhgccms89qQUdjJkj0zq
 wkevrc0o6SFoVWEAb5oD7uSLmQISFHbL5gjLKliSXkAAFTUhTLZd3uP4UHVoiBDMwGT9T3UHFFP
 +cFCUSjO8I4kZiwSy2A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25312f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nu9baKes-IsuLHFeNCgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: OCenVkL9aM1GskEmCfrxsXCeKalqmJm7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXyFM7hbKS+CSd
 SWjp/x/JV5DhGZlVXOf2eqD7Yd40iYsuFcFRenyvQJI29IfONziMU5N8WyqS52mP1ZtTUEt9YeF
 U3aGheuGGSDSO5mwfgbC/h/QgBX2kIA=
X-Proofpoint-GUID: OCenVkL9aM1GskEmCfrxsXCeKalqmJm7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

Add support for audio on the Eliza MTP platform by introducing device
tree nodes for WSA8845 smart speaker amplifier for playback, DMIC
microphone for capture, and sound card routing. The WCD9395 codec is add
to supply MIC-BIAS, for enabling onboard microphone capture.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 233 +++++++++++++++++++++++++++++++++
 1 file changed, 233 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index f5980516eae1..dd79f63c363e 100644
--- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
@@ -26,6 +26,34 @@ aliases {
 		serial0 = &uart13;
 	};
 
+	wcd939x: audio-codec {
+		compatible = "qcom,wcd9395-codec", "qcom,wcd9390-codec";
+
+		pinctrl-0 = <&wcd_default>;
+		pinctrl-names = "default";
+
+		qcom,micbias1-microvolt = <1800000>;
+		qcom,micbias2-microvolt = <1800000>;
+		qcom,micbias3-microvolt = <1800000>;
+		qcom,micbias4-microvolt = <1800000>;
+		qcom,mbhc-buttons-vthreshold-microvolt = <75000 150000 237000 500000
+							  500000 500000 500000 500000>;
+		qcom,mbhc-headset-vthreshold-microvolt = <1700000>;
+		qcom,mbhc-headphone-vthreshold-microvolt = <50000>;
+		qcom,rx-device = <&wcd_rx>;
+		qcom,tx-device = <&wcd_tx>;
+
+		reset-gpios = <&tlmm 150 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l7b>;
+		vdd-rxtx-supply = <&vreg_l7b>;
+		vdd-io-supply = <&vreg_l7b>;
+		vdd-mic-bias-supply = <&vreg_bob>;
+		vdd-px-supply = <&vreg_l3g>;
+
+		#sound-dai-cells = <1>;
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -108,6 +136,90 @@ pmic_glink_sbu: endpoint {
 		};
 	};
 
+	sound {
+		compatible = "qcom,eliza-sndcard", "qcom,sm8450-sndcard";
+		model = "ELIZA-MTP";
+		audio-routing = "SpkrLeft IN", "WSA_SPK1 OUT",
+				"SpkrRight IN", "WSA_SPK2 OUT",
+				"IN1_HPHL", "HPHL_OUT",
+				"IN2_HPHR", "HPHR_OUT",
+				"AMIC2", "MIC BIAS2",
+				"VA DMIC0", "MIC BIAS3",
+				"VA DMIC1", "MIC BIAS3",
+				"VA DMIC2", "MIC BIAS1",
+				"VA DMIC3", "MIC BIAS1",
+				"VA DMIC0", "VA MIC BIAS3",
+				"VA DMIC1", "VA MIC BIAS3",
+				"VA DMIC2", "VA MIC BIAS1",
+				"VA DMIC3", "VA MIC BIAS1",
+				"TX SWR_INPUT1", "ADC2_OUTPUT";
+
+		wcd-capture-dai-link {
+			link-name = "WCD Capture";
+
+			codec {
+				sound-dai = <&wcd939x 1>, <&swr2 0>, <&lpass_txmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai TX_CODEC_DMA_TX_3>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-playback-dai-link {
+			link-name = "WCD Playback";
+
+			codec {
+				sound-dai = <&wcd939x 0>, <&swr1 0>, <&lpass_rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wsa-dai-link {
+			link-name = "WSA Playback";
+
+			codec {
+				sound-dai = <&left_spkr>, <&right_spkr>,
+					    <&swr0 0>, <&lpass_wsamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		va-dai-link {
+			link-name = "VA Capture";
+
+			codec {
+				sound-dai = <&lpass_vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -572,6 +684,96 @@ touchscreen@0 {
 	};
 };
 
+&swr0 {
+	status = "okay";
+
+	/* WSA8845, Speaker Left */
+	left_spkr: speaker@0,0 {
+		compatible = "sdw20217020400";
+		reg = <0 0>;
+		pinctrl-0 = <&spkr_1_sd_n_active>;
+		pinctrl-names = "default";
+		powerdown-gpios = <&tlmm 59 GPIO_ACTIVE_LOW>;
+		vdd-1p8-supply = <&vreg_l7b>;
+		vdd-io-supply = <&vreg_l7b>;
+
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrLeft";
+
+		/*
+		 * WSA8845 Port 1 (DAC)     <=> SWR0 Port 1  (SPKR_L)
+		 * WSA8845 Port 2 (COMP)    <=> SWR0 Port 2  (SPKR_L_COMP)
+		 * WSA8845 Port 3 (BOOST)   <=> SWR0 Port 3  (SPKR_L_BOOST)
+		 * WSA8845 Port 4 (PBR)     <=> SWR0 Port 7  (PBR)
+		 * WSA8845 Port 5 (VISENSE) <=> SWR0 Port 10 (SPKR_L_VI)
+		 * WSA8845 Port 6 (CPS)     <=> SWR0 Port 13 (CPS)
+		 */
+		qcom,port-mapping = <1 2 3 7 10 13>;
+	};
+
+	/* WSA8845, Speaker Right */
+	right_spkr: speaker@0,1 {
+		compatible = "sdw20217020400";
+		reg = <0 1>;
+		pinctrl-0 = <&spkr_2_sd_n_active>;
+		pinctrl-names = "default";
+		powerdown-gpios = <&tlmm 69 GPIO_ACTIVE_LOW>;
+		vdd-1p8-supply = <&vreg_l7b>;
+		vdd-io-supply = <&vreg_l7b>;
+
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrRight";
+
+		/*
+		 * WSA8845 Port 1 (DAC)     <=> SWR0 Port 4  (SPKR_R)
+		 * WSA8845 Port 2 (COMP)    <=> SWR0 Port 5  (SPKR_R_COMP)
+		 * WSA8845 Port 3 (BOOST)   <=> SWR0 Port 6  (SPKR_R_BOOST)
+		 * WSA8845 Port 4 (PBR)     <=> SWR0 Port 7  (PBR)
+		 * WSA8845 Port 5 (VISENSE) <=> SWR0 Port 11 (SPKR_R_VI)
+		 * WSA8845 Port 6 (CPS)     <=> SWR0 Port 13 (CPS)
+		 */
+		qcom,port-mapping = <4 5 6 7 11 13>;
+	};
+};
+
+&swr1 {
+	status = "okay";
+
+	/* WCD9395 RX */
+	wcd_rx: codec@0,4 {
+		compatible = "sdw20217010e00";
+		reg = <0 4>;
+
+		/*
+		 * WCD9395 RX Port 1 (HPH_L/R)      <=> SWR1 Port 1 (HPH_L/R)
+		 * WCD9395 RX Port 2 (CLSH)         <=> SWR1 Port 2 (CLSH)
+		 * WCD9395 RX Port 3 (COMP_L/R)     <=> SWR1 Port 3 (COMP_L/R)
+		 * WCD9395 RX Port 4 (LO)           <=> SWR1 Port 4 (LO)
+		 * WCD9395 RX Port 5 (DSD_L/R)      <=> SWR1 Port 5 (DSD_L/R)
+		 * WCD9395 RX Port 6 (HIFI_PCM_L/R) <=> SWR1 Port 9 (HIFI_PCM_L/R)
+		 */
+		qcom,rx-port-mapping = <1 2 3 4 5 9>;
+	};
+};
+
+&swr2 {
+	status = "okay";
+
+	/* WCD9395 TX */
+	wcd_tx: codec@0,3 {
+		compatible = "sdw20217010e00";
+		reg = <0 3>;
+
+		/*
+		 * WCD9395 TX Port 1 (ADC1,2,3,4)         <=> SWR2 Port 2 (TX SWR_INPUT 0,1,2,3)
+		 * WCD9395 TX Port 2 (ADC3,4 & DMIC0,1)   <=> SWR2 Port 2 (TX SWR_INPUT 0,1,2,3)
+		 * WCD9395 TX Port 3 (DMIC0,1,2,3 & MBHC) <=> SWR2 Port 3 (TX SWR_INPUT 4,5,6,7)
+		 * WCD9395 TX Port 4 (DMIC4,5,6,7)        <=> SWR2 Port 4 (TX SWR_INPUT 8,9,10,11)
+		 */
+		qcom,tx-port-mapping = <2 2 3 4>;
+	};
+};
+
 &tlmm {
 	gpio-reserved-ranges = <20 4>,   /* NFC SPI */
 			       <111 2>,  /* WCN UART1 */
@@ -604,6 +806,20 @@ sd_cd: sd-cd-state {
 		bias-pull-up;
 	};
 
+	spkr_1_sd_n_active: spkr-1-sd-n-active-state {
+		pins = "gpio59";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	spkr_2_sd_n_active: spkr-2-sd-n-active-state {
+		pins = "gpio69";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	ts_irq: ts-irq-state {
 		pins = "gpio13";
 		function = "gpio";
@@ -618,6 +834,14 @@ ts_reset: ts-reset-state {
 		drive-strength = <8>;
 		bias-pull-up;
 	};
+
+	wcd_default: wcd-reset-n-active-state {
+		pins = "gpio150";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &uart13 {
@@ -671,3 +895,12 @@ &usb_hsphy {
 
 	status = "okay";
 };
+
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&vreg_l11b>;
+	qcom,dmic-sample-rate = <4800000>;
+};
+

-- 
2.34.1

