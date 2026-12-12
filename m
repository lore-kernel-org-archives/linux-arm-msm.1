Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070427;
	b=V9OX/JP2uqEC+jWfg3+h7UysD4EvYL39RiuJagsCZAaZSFaedPIZV84bNeUcl5FKKf8B
	 si57AFZLy5zAuhTO1nSlVCAi6h40prsZlS1W8UrZNJs5AvJdV3NNtLRaXJSmJaCp9QApB
	 Cg1fKyFehjYi208fY6n1NCz6O3CLdB3eVb0COrvui8APj1Y4kzkXdtvUsvzbAInZvVPT3
	 D9eXroyq4uFAFtew3KDe/U9CWrO/vtz7OuFsfPHVS5jeBBZbHaRTWiIEFrYmM60gVDIYi
	 BS1K+WVDmCbQ10a2XWUC8IFmUeOEUEP1pWk0wEfAvyHWZSJu/viwCu8SnRSKbOszuoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=;
	b=hweMCANVLlCo+cYjToquSbMPVUr3j1tPl4UTebcfsjvgZupNvSDi4+3nzYifGdax428o
	 FS77MA6MYC/wnS5FiEkJYdWsrN11ukkGv7gm1RIRv4PgZp6xIUamozP0m0eOw06ZCgzRX
	 nH5ZqfKGpNZMXFl2m6w5+7k4Ci+V4ckzqH+UXKNzAQNrjE7oHkpdcQwJZEPkBLRY4HP6Z
	 2TRK2fEVla2wkYpEe/ZIMeLqZtygKrA2LZlKfM5a83UYw2H0p27TEPycHuHFQ/uVk1qyF
	 9+/kJjgjo+t/45TXYQKfTbBkrmgyEywJ0kfOLAqbqafVamc893FpCpNDyPJg1JTpjTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mnyeh/9/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJP0+1Wj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6325606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6325606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnyeh/9/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJP0+1Wj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58X6a1828305
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=; b=mnyeh/9/03rtTALR
	ayWjlHfj+o++OJFCOVTTg0OiNEihVZaFY7u9hfNTWIaC8vn8TlZwrPD76OjPRlB3
	pNqzOR1DsLbXnuDewjOFKb8aMTZrI5VywB8iLCSfOoDKT//ndkRuYXQdg57ZYj9Z
	tTmkIBnsep6e07oNnG1mVEC/e1wG8tpxTQIJlRhlFeMITxBB3b1ygPMMJOQFWWUJ
	XUXIqLs5gTZtMvsV0NZzjzRE9xr11ieE+88O3tJpXB5U5Bfc4lR1oH7vUyckSgni
	3y8FQHQAIfarNb56pAKQuu/Gk0PR4TEBr31p/0STLUzQNyRumxEwCw9LZnCeZSMy
	uRGAPw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd8fsj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so27028145ad.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070424; x=1797675224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=;
        b=bJP0+1Wjm7MgNNI00YP4bVmA6jpDaxVRQLBMGll4t9IqMvg9scaFH6gP65YLAfkEQK
         l+ZuoxKSLp4bE9FmkW/sp3a0sBSurpul6jvV0XDCyaYDMj+U2CNH7K2qDyJXLP0dOI0N
         H3r83LdEC1wpaqDga7YWHbqD1kKw2AvK3qa3HyjfL4FtDkFlWZQLk9mK1N6I2b+4x8+M
         nj/t09TKv0MRnzPeO4028VnJlIJpKABGY2GxcYKCIGymwRrsf9vZL9GPEfoc5K3bxzyA
         jg4UhuouCa35Vb8EZf+wezzhYLOvAL1zzAgThXA9/vyNhOqso2ANQOL9h5zOb9ARSDe4
         HH0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070424; x=1797675224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=;
        b=q0fRs0LRfmD3fgIycUjZvTOYl6H1f7WbT1MOcnqkNEAwuI+ulTuS78/FayAiLtimfP
         hnEy8pC7vEM8nK1Joprpo9FVHZW6dwuR7aXTxrn20dlClooVAsmPhABhn8if662bAwEF
         0XT3YQ4FhY84xq1Tm36aBaIFHNWFasjb1gH+1vQn4HFhdntNyUBsVMupEHKShJAwa1+U
         XvjzfOobb2zloTTQ+T7BZfiPvqXkGAIe1ju4t6fgpR5uHwjuSGGfA9lFVrApLXrfM80n
         IrCVziwhRIqqX5o/qAhVgERQue5LtWqMSo7o05Z3I+2hqQmUbZoZialSHbzeEZxKSX1R
         kHfg==
X-Forwarded-Encrypted: i=1; AL+hErGb8prBOfDRpaNRmVv7iWzwPQiXUB8jvp2+4CD0mjUYDOvpvrU//7hxr4qYgMw26uDler0llNwWqREM3Al5@vger.kernel.org
X-Gm-Message-State: AB4q+uFoU5qhoBVOhg3oDuWUt1+6zQ3J6ru3pouRsIDlgTb/st9UvkDW
	Y6xam0H3ae9hK+GwLKwl82YEIzFwUiDrXGP48cAvUZ/M4YxEBrzBue4lMuradqiTiP+GcKyhHPI
	cHpYVSM6qAjpCdcwQbrrQBdtwoZIZq5BeASVvh7R+nFRUnt2Ty5reLTHKduLTyrjW2Ns03mcetu
	jG
X-Gm-Gg: AZFdTZekMafpzCBv3iE7Ax0qItYBjkas0EDn4IMs+X14XoOWue0BU2iKYdAllRR8XxN
	fV3FQvgEMbCSYReEbMNWcqPfSnPGEMK9YSXaJQFyWfyhT6V3qZu2hRyfpaibcxz8FHKAxNKKp3I
	lHPUG+2O5oeLcWCWZibox3totA4xZMjVZKGJWN+rEKXRE3JJBsKFIQFBHjLWS9BQG/ZwghNwlV6
	2q79bKo+IcdXg2QNK80vrYyE/BJO5/oJSjsKzvAxffg7FDW/mkIK4tN9GXXSUaiqOIcQBJ5DDZu
	bTbfyf/xWeHBVZ0bXEhkhrm1hWt3F4QteoOwpuwTcBn30pB+fnTu/lpC+I91vpFsugm0ou/WkDG
	YnpT6sPjQz6L5hB3TbwSOJzYGe2zAuBHQKakVMK7W/3ZgVR48ODTybU5BhITYIwP/uyqVtf8199
	H4dwhwDjwkF6YUTcyXzpc6
X-Received: by 2002:a17:90b:442d:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b8e9fe1ddemr316134a91.12.1797070424343;
        Sat, 12 Dec 2026 02:13:44 -0800 (PST)
X-Received: by 2002:a17:90b:442d:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b8e9fe1ddemr316116a91.12.1797070423871;
        Sat, 12 Dec 2026 02:13:43 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:43 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:19 +0530
Subject: [PATCH v5 2/5] arm64: dts: qcom: shikra-cqm-evk: Enable sound card
 support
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
Message-Id: <20261212-shikra_audio_dts-v5-2-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=6058;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=NwG2hflS4cpposrCE8f470wM7L2rop5uSTahje1wXFc=;
 b=4+7xgKlzJXgyZgvf6f3v53kijouiCTmYDPg36IgGmNDXD9ODABqRbT8IFgOUYAhgMa96Hx75V
 3HPzXIk3XS6DhS1h6kJWaQBjOLDVQSwvaqJ9ocMtHRtc9IJeFWn9+Lb
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfXxM2X7i1LloBm
 y7oEsZpeQuByuD+lRawy+30wMPGM7LTxErOkzURdsBhrj8wgD/bTqq9PABZuq0NJb0+BpbVZXDd
 u8d2lJDQf6PlG3ro/uPhv8xKq7F9wrVJ2qH6ngswY87rK2eTzDEnBEMG1+mjrdF4Hue7NIcet+i
 LSwRgmONYBigdTkDs9wGMqneiJplXcWQzpcY1tv/TwHYxXqdi7FVeRSPzZlVHkFanhOwMEBYJt9
 L3YWFOFj8f1LxmmU9WN+8K/908z4+m5uZTwoMx2SKzUS7eWSFT/qYu7k7iAJ4tzgYcz9IKdzwhd
 LOK2W5I8DxJd1cHovITnVOlVM8vlPpQcMG69hBnaGZHF2JrCJ8lClrouaYEkBQg4JKEsr3Tc+fg
 XbKdFk3jqFOZTa0BENjhLpKMfvK7Fvctoi5mOjlWbKbnXYDZ3TcYzyQys6UB5Ay3ELLFB8WmzjL
 STOSTvKVS64KZrMzuJw==
X-Proofpoint-ORIG-GUID: _PJnppW2RpvvLKM3WF1qkBAK6yOTVf_R
X-Proofpoint-GUID: _PJnppW2RpvvLKM3WF1qkBAK6yOTVf_R
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1d1e59 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=fe-sOyn2LSJR1eIrEhIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfXxHW5AOLVlZxa
 p3wtZ3rd6BfVUYO7PYfSTinQpu0ikAc5BfD3NZG5IHVOMBrYdqGj70iyyGCq6YkxgkUXcS3HXOv
 y+5EHyqk9GmgVLVKalBmawqz75v5kcA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Enable the sound card on the shikra-cqm-evk platform, including
the PM4125 (Rouleur) headset codec, WSA885x external speaker path,
and QAIF backend links.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  | 196 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi |   5 +
 2 files changed, 201 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index bde3b7d81ace..aaac14f43649 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -23,12 +23,112 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	sound: sound {
+		compatible = "qcom,shikra-cqm-sndcard";
+		model = "shikra-cqm-evk";
+
+		audio-routing = "IN1_HPHL", "HPHL_OUT",
+				"IN2_HPHR", "HPHR_OUT",
+				"AMIC1", "MIC BIAS1",
+				"AMIC2", "MIC BIAS2",
+				"AMIC3", "MIC BIAS3",
+				"VA SWR_ADC0", "ADC1_OUTPUT",
+				"VA SWR_ADC1", "ADC2_OUTPUT",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb",
+				"VA DMIC2", "vdd-micb",
+				"VA DMIC3", "vdd-micb";
+
+		pinctrl-0 = <&i2s2_default>, <&dmic_eldo_en_default>;
+		pinctrl-names = "default";
+
+		headset-capture-dai-link {
+			link-name = "Headphones Capture";
+
+			codec {
+				sound-dai = <&pmic4125_codec 1>,
+					    <&swr1 0>,
+					    <&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu VA_CODEC_DMA_TX_1>;
+			};
+		};
+
+		headset-playback-dai-link {
+			link-name = "Headphones Playback";
+
+			codec {
+				sound-dai = <&pmic4125_codec 0>,
+					    <&swr0 0>,
+					    <&rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu RX_CODEC_DMA_RX_1>;
+			};
+		};
+
+		wsa-speaker-dai-link {
+			link-name = "WSA Speaker Playback";
+
+			codec {
+				sound-dai = <&wsa8855>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu AIF_TDM_RX_2>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+				dai-tdm-slot-tx-mask = <1 1>;
+			};
+		};
+
+		va-dmic-dai-link {
+			link-name = "VA DMIC Capture";
+
+			codec {
+				sound-dai = <&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu VA_CODEC_DMA_TX_0>;
+			};
+		};
+	};
 };
 
 &audiocorecc {
 	status = "okay";
 };
 
+&i2c3 {
+	status = "okay";
+
+	wsa8855: speaker@c {
+		compatible = "qcom,wsa8855";
+		reg = <0x0c>;
+
+		pinctrl-0 = <&wsa8855_spkr_sd_n>;
+		pinctrl-names = "default";
+
+		powerdown-gpios = <&tlmm 2 GPIO_ACTIVE_LOW>;
+		interrupt-parent = <&tlmm>;
+		interrupts = <77 IRQ_TYPE_EDGE_FALLING>;
+		vdd-1p8-supply = <&pm4125_l15>;
+		vdd-io-supply = <&pm4125_l15>;
+		qcom,battery-config = "1s";
+
+		#sound-dai-cells = <0>;
+	};
+};
+
 &pm4125_hs_in {
 	remote-endpoint = <&usb_1_dwc3_hs>;
 };
@@ -37,6 +137,20 @@ &pm4125_ss_in {
 	remote-endpoint = <&usb_qmpphy_out>;
 };
 
+&qaif_cpu {
+	status = "okay";
+
+	aif@b5 {
+		reg = <AIF_TDM_RX_2>;
+		dai-format = "dsp_a";
+		dai-tdm-slot-width = <32>;
+		dai-tdm-slot-num = <2>;
+		dai-tdm-slot-rx-mask = <1 1>;
+		dai-tdm-slot-tx-mask = <1 1>;
+		qcom,qaif-aif-lane-map = <1 0>;
+	};
+};
+
 &remoteproc_cdsp {
 	firmware-name = "qcom/shikra/cdsp.mbn";
 
@@ -56,6 +170,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&rxmacro {
+	status = "okay";
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
@@ -113,3 +231,81 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&spmi_bus {
+	pmic@0 {
+		pmic4125_codec: audio-codec@f000 {
+			compatible = "qcom,pm4125-codec";
+			reg = <0xf000>;
+			vdd-io-supply = <&pm4125_l15>;
+			vdd-cp-supply = <&pm4125_s1>;
+			vdd-pa-vpos-supply = <&pm4125_s1>;
+
+			vdd-mic-bias-supply = <&pm4125_l22>;
+			qcom,micbias1-microvolt = <1800000>;
+			qcom,micbias2-microvolt = <1800000>;
+			qcom,micbias3-microvolt = <1800000>;
+
+			qcom,rx-device = <&pm4125_rx>;
+			qcom,tx-device = <&pm4125_tx>;
+			#sound-dai-cells = <1>;
+
+			status = "okay";
+		};
+	};
+};
+
+&swr0 {
+	status = "okay";
+
+	pm4125_rx: codec@0,4 {
+		compatible = "sdw20217010c00";
+		reg = <0 4>;
+		qcom,rx-port-mapping = <1 2 3 4 5>;
+	};
+};
+
+&swr1 {
+	status = "okay";
+
+	pm4125_tx: codec@0,3 {
+		compatible = "sdw20217010c00";
+		reg = <0 3>;
+		qcom,tx-port-mapping = <2 3>;
+	};
+};
+
+&tlmm {
+	dmic_eldo_en_default: dmic-eldo-default-active-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	i2s2_default: i2s2-default-active-state {
+		pins = "gpio100", "gpio101", "gpio102", "gpio103";
+		function = "i2s2";
+		drive-strength = <8>;
+		output-high;
+		bias-disable;
+	};
+
+	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
+		pins = "gpio2";
+		function = "gpio";
+		input-disable;
+		output-enable;
+	};
+};
+
+&vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
+
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
index 5668018c9312..0123aa88c901 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
@@ -256,6 +256,11 @@ &rpm_requests {
 	regulators {
 		compatible = "qcom,rpm-pm2250-regulators";
 
+		pm4125_s1: s1 {
+			regulator-min-microvolt = <1396000>;
+			regulator-max-microvolt = <1396000>;
+		};
+
 		pm4125_s2: s2 {
 			regulator-min-microvolt = <1000000>;
 			regulator-max-microvolt = <1200000>;

-- 
2.34.1

