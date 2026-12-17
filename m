Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525219;
	b=myGS3wAgy6FTd+EcFtJjt41jrfhoRnoOHSr16fi2Ct0Is7ddEXBO9m/3DLFY9azUj1b4
	 DLAmEi8NAy1NIOxj6+mWhKzJLZWIQiCBr9qI+JxQcNWLLlIacAZG6h2n4GVhoyeWMav+t
	 eyYrEi9O6WogbhSi4hTX4P3FHnwo01opAqmY3xiZyiZt+6V0nGi2J4qL2K7u0abdtZDnA
	 o7xKw9qtU6yQU/nzaOyMPS/Lyh6nKir1+sVp2t+ux079L1T4uuvJkF7ec3i2hNPCr9PN+
	 RPX9+bfD27S9eM+d+rJNn/nBS30eYcariW7B1JU6Cezxaoyub+r9eP2CrF5VTeEk6tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=;
	b=aAbmhwybnOtUg5tBNj2OJICv3a/uRxLnmf2sdsCP7EX8kunmc3H6Y7pwYYrewG2HyqqL
	 O5CJicHG4ICfdGsLFqCVyHA3p2hL7YgAkykBu2eUr5mkJdHBy/HTGY6cO2xXVlJ7xvk0y
	 tX6D23nP0dDcD45ufRsURvLe37DGYRcke/z3/IeLpnEuWaQ6V7U4r0JGW1kZ0PdMS/oWo
	 23TZyVegVYk3QEqfwAjthtdCv2WDrRk5H3zZTNPsiZxSlMkQhXTosmCWFPjnMp7gZe7RY
	 kpg5Hazqc8qLWilkoz1YSx649cxUXLwTJAtROvaJOzUCzbAjbnRcgll15cB/v1Trorg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NysixreF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gndnPYl3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AC6606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AC6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NysixreF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gndnPYl3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcdTg960129
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=; b=NysixreFPbW6B9ML
	q6stCEwpSiKCK1dcaO1XfhmzuO0DaN0aJdaaMt96/K1YMLsi6kBAqVE8iKbL1gDG
	9YzlaqtRJfBnVnBIt4yaLWPf8fmsYVsx2sqlu1YlQ1gT0gwq20qdKaveU3fRx+2b
	qXOWtJO7BevajS6Ae84q6G9bORBiImvCizKHeMmT7jLtt4dw1H3wXy+GncjQO/4s
	cKtXPAtUl+g3tO33VvnZMdAimTZmUSQ4cdaUGIVrmEGDMxVNHUvyJxP3Q+3otdch
	Uj0fT9IKG7Cj5XR/Mi8I/2D1hDGlCysIy5SggcojeJB0lcTnB69cKJlwrJojOm13
	NCAY0Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunsedh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso762763a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525218; x=1798130018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=;
        b=gndnPYl3v1v3BYoTqP/ExFGNqFHXHjdbQCDvkpdBJAAWjcmF+HlJeaWKLWGMCuJUdH
         ka2byRAGHCAifzjsybJLCP54vfIs7gBOqo6RkOijKmXNWZZceQ6XKWpUL96CzOBMc9jj
         kyU0M4Oi71jvXm9PI5Uv+g4Hkv8v+fK+Nl7At4Qti0b+AFesKpJCI9BbwcIVDtYSVhTz
         O8WoFr8eJHK6B9I4ocZ/PJXCcztJikv37keJLJAlQ3qOrgGGq8bc+K85QtJ3vRQsqFeo
         9uuGeOe2Y0lzJQgkJu/FiIVyHgz6pil0y10lU8u3ATpGLy2VFdo8H6SQw1e31t5uMKk5
         7l3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525218; x=1798130018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=;
        b=GhcQQMtEl71mG5mE1qKKS5UHCQ/8TYd+yeS+tCEzkwkVnRXJ8bAyYc38qeju8fNA1w
         4LKOyAeaVC3lH46tWCmT1VVCZsu9CboF74djdj/c3yJ3GZ9nDVE0m1gM/SWzY9Gkyd1H
         4D32dAYcxtEGhpcvJuA1ot+eKrex9pKaZLtovasr4XT3Y6vO4qHGNjavrn7rKkhRqbpQ
         PIWjvKw7O6U4PXskMnioLDFqulBLN14qsJUGXRB6c58M3oOE6TSeelej00SNBo3lDD7v
         VhtfHKIo3AKa6QiSljox00lq16x1mxBdePmJf8y/V+si9Gd3u97NOmHnWbFv6LvEFWuE
         zPCA==
X-Forwarded-Encrypted: i=1; AL+hErHzX81isvWXiTSkH6mqLtULZ5UGnF5BHlL/5i/TctT3Ze5/9KJlBA0rlSbhYNUPfnv/J/hjkzPb2Gk0eTEg@vger.kernel.org
X-Gm-Message-State: AB4q+uHB55Az0x61zIpJABhlheqmZa9xcj0dpoCmziNXOFLeWXN8FCbE
	5adnAf5Pi0FBFGnXNljp0eob1dLNLCwyqsQ+Sz/zb/Bm4wgRp+0CDD+JIq8iaaM5jBMHKpoV0ZM
	lMN/7haK47e4Y9RxLksaa9SAC7ULswaRxM99/LlPcZJeh5zVBDjU+Grvoo4UJCb/q2XNa
X-Gm-Gg: AZFdTZcra94x46VGTL6G9QguWZ0z2pJNs+wwEOJQ+qAdr2xZ1gFMSyOyrp+oqltObrJ
	IXMCJwvlTrRppL4ve43fqqBijf6kYcekoOlUFGqWbxyM+D/46gwLNqHRXkhMe4Mrl82YkUKNOBY
	kW5kpY3JtH3WgK9sLxdSTu/jswd0nL/fZjGAZFt9UOxWzIfHhskGvyH9uQ735cOzKyAjSCvkfie
	m/ih/FewsjjgY3PzPm7Aoo6GAYsVVKXVag4A6tUSviRBofhiRhE549aIPt7FDlP09knQz79C27e
	TLdmTi+ij3GQYkHTzsohjs5mf73ftdGDBsCufXune3c3lY4aL9Nu35Jot5WLIv1u3p9Z88Un1Is
	PYoJ5rh3Jf37rWKGLfMooipm0CS+LlBqwcOLc72WMxs8gklF+uOzxLHf6gWgK2mWUyWDnRvX7uW
	U0lEkiE4WCVD760jKge60J
X-Received: by 2002:a17:90a:d2c8:b0:3b9:4632:acb4 with SMTP id 98e67ed59e1d1-3b970174349mr1779537a91.27.1797525217516;
        Thu, 17 Dec 2026 08:33:37 -0800 (PST)
X-Received: by 2002:a17:90a:d2c8:b0:3b9:4632:acb4 with SMTP id 98e67ed59e1d1-3b970174349mr1779508a91.27.1797525216828;
        Thu, 17 Dec 2026 08:33:36 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:36 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:54 +0530
Subject: [PATCH v6 3/5] arm64: dts: qcom: shikra-cqs-evk: Enable sound card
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
Message-Id: <20261217-shikra_audio_dts-v6-3-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=6434;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=WMhduKFiwUJ0wjfX7I5JPFSCIyueRvIRzWhvbFSSDZA=;
 b=i+TbbXnSkxAeGK5fCQufHV4TlbbfITdXz54aYsWOhnO19YjYSNagKrGsRJ7+TTtZA0i8Ihyrd
 prq99ean1VfDdmtY5g7zk6MXbYzVr9OlZ2O3wSkFYrxWlsaQn2Izsyd
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXxIAik1eQBIIy
 eRZei0cAOjW2YkTlM5SlJhJYScHAx50S7VRHS/zK0rjwTb1qAa+zcbFptEMfHzpT7GflVcU65Nb
 I3IJqLNUjh09XFWvfvShfUapwyCCyGQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX6XRrLV16+Ots
 9Ui4idwun8fBEOgAfAQ0rXccvP0piVr8taldr4wd42KNIrkxHsbczDubrYepp89YckNsJWf6z3y
 Os5yZkGRXkTSRhwkNzyOqlqrIhdbzQ2NQ5sA40HfJ/U5JHhm+vJedayOaEeHlKKmmOhw/blqDn/
 9oWqJQMrnaOpzTlPgk6w1nnwZHmR3JA4K5lTUbeGcjHlov9JsHnYfwOIxl4QN/5IvrOVjJRU4R3
 bgUr9nSnfeAzfj2SI2zs0z+B2QuiI3yfnO3YH0JcuRNtdl+x7ezU/3KJJC1ghwZaT1KWRGMqTVG
 k0/65AR8SI4nI9LxqCEZLHHQQ7JsPT+DQubYm9wG93r7Rm/JV7sE0l/FWtuKKXOb7oiDZfpe3Ic
 o/fjVNSVIZN0l/a/+MiByjmBbg7F1bo5a6oU6EGA6q8FQ78iC9KCK2osggj/mKpwKk4v/CI1WyV
 prLs3kz6pjI4BGGafyQ==
X-Proofpoint-GUID: Ji32ti2LBu5letIi43ORN6H_I_xnIldz
X-Proofpoint-ORIG-GUID: Ji32ti2LBu5letIi43ORN6H_I_xnIldz
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b240ee2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=iETtpjqIYf2pE8itLM8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065

Enable the sound card on the shikra-cqs-evk platform,  including
the PM4125 (Rouleur) headset codec, WSA885x speaker amp.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Also enable the required LPASS macro along with the necessary
pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 235 ++++++++++++++++++++++++++++
 1 file changed, 235 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 2ded25c4304e..0d43901155eb 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -23,6 +23,139 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	dmic_eldo: regulator-dmic-eldo {
+		compatible = "regulator-fixed";
+		regulator-name = "dmic-eldo";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 71 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&dmic_eldo_en_default>;
+		pinctrl-names = "default";
+	};
+
+	sound {
+		compatible = "qcom,shikra-cqs-sndcard";
+		model = "shikra-cqs-evk";
+
+		pinctrl-0 = <&i2s2_default>;
+		pinctrl-names = "default";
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
+		headset-capture-dai-link {
+			link-name = "Headphones capture";
+
+			codec {
+				sound-dai = <&pmic4125_codec 1>,
+					<&swr1 0>,
+					<&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		headset-playback-dai-link {
+			link-name = "Headphones Playback";
+
+			codec {
+				sound-dai = <&pmic4125_codec 0>,
+					<&swr0 0>,
+					<&rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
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
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wsa-playback-dai-link {
+			link-name = "WSA Playback";
+
+			codec {
+				sound-dai = <&wsa8855>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_TDM_RX_2>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+				dai-tdm-slot-tx-mask = <1 1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+};
+
+&gpr {
+	status = "okay";
+};
+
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
 };
 
 &pm4125_hs_in {
@@ -33,6 +166,33 @@ &pm4125_ss_in {
 	remote-endpoint = <&usb_qmpphy_out>;
 };
 
+&pmic4125_codec {
+	vdd-io-supply = <&pm4125_l15>;
+	vdd-cp-supply = <&pm4125_s1>;
+	vdd-pa-vpos-supply = <&pm4125_s1>;
+
+	vdd-mic-bias-supply = <&pm4125_l22>;
+	qcom,micbias1-microvolt = <1800000>;
+	qcom,micbias2-microvolt = <1800000>;
+	qcom,micbias3-microvolt = <1800000>;
+
+	qcom,rx-device = <&pm4125_rx>;
+	qcom,tx-device = <&pm4125_tx>;
+
+	status = "okay";
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@b7 {
+		reg = <AIF_TDM_RX_2>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF2_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+};
+
 &remoteproc_cdsp {
 	firmware-name = "qcom/shikra/cdsp.mbn";
 
@@ -52,6 +212,18 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&rxmacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_RX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&vamacro>;
+
+	clock-names = "mclk",
+		      "npl",
+		      "fsgen";
+
+	status = "okay";
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
@@ -75,6 +247,54 @@ &sdhc_2 {
 	status = "okay";
 };
 
+&swr0 {
+	status = "okay";
+
+	/*
+	 * PM4125 RX Port 1 (HPH_L/R)    <=> SWR0 Port 1 (HPH_L/R)
+	 * PM4125 RX Port 2 (COMP_L/R)   <=> SWR0 Port 3 (COMP_L/R)
+	 */
+	pm4125_rx: codec@0,4 {
+		compatible = "sdw20217010c00";
+		reg = <0 4>;
+		qcom,rx-port-mapping = <1 3>;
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
+	dmic_eldo_en_default: dmic-eldo-en-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	i2s2_default: i2s2-default-active-state {
+		pins = "gpio100", "gpio101", "gpio102", "gpio103";
+		function = "i2s2";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
+		pins = "gpio2";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-enable;
+	};
+};
+
 &usb_1 {
 	dr_mode = "otg";
 };
@@ -109,3 +329,18 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "npl";
+
+	vdd-micb-supply = <&dmic_eldo>;
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};

-- 
2.34.1

