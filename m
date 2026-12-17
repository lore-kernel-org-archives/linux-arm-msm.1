Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525223;
	b=OBvyODjYNZNgAfe96YE1xI+IvOqkoGFzZ3YPTuHXkKOU6S7Syi2tAR5VuITN00B0azl1
	 LWgm06W5iAk/5Q+YiopcYeihwHWVtilyuKbmcypKR+7G6+/rAN0pbfDSyfgsNvX73Jnzb
	 ZQd4QA14eaIhSI15S/cS19Xc+WEHLINhhXtnVmk96skA+kKtOWYEoKREEJKD9y14yC3dw
	 XPfVxp+1cYDnZFV2ZcPfDcdq7haj5yztie0ycbXI7O5d9+DywIskZXcyc4v9Vw/f9N56i
	 D0fwCDxoKVV7kkGYg/rzrzTYKR8YMnGdSFNlg8NhVDCwb4ruuckwlEoeRQOS+Zx7Fdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=;
	b=h00XlSm7IG1fLeepzsK0ZKghypWjP7O6EkU1lxOPXBVlae4Vo27+QIJdf3yYqMgrm3HD
	 pnGfpKrVjj/Tfiry8QeFEls06btVuCjxshtIkPxAmtab/oryAcWegIqbTW+Jy39ZZRtjz
	 s7mtyV7BmOOvIsO4sID87uIn6nzZOJPfBcCadX412QKwCgH4+/r6nOWixACX5nq16cW4M
	 tHz1wiEp0gCtLolGZPiNmodAMp2ImWoNvzU5txDaFy4wxLu3hYTRRCUXvYTUH9gNpz1m/
	 gd4FUZOqTxXHe3AcYrLAgeE0hsb0ua7u9yhx+Z3ZkE1XkhP4bcCxvugzJ06JD0J+bXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FV2CZ30/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKK+DKM4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25889606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25889606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FV2CZ30/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKK+DKM4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcbRK3860195
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=; b=FV2CZ30/Im9BkIe4
	XMc+ok1tHO0gs8OIskDQsB1RQL6ynFrNDbRL9Q/QlGPRXvzSqKy5nxs4iajZVlXU
	vJPiJWj7Px4/Uea/grt18IDWqGOyGjvci7vCaRDC5ZgEgv6o/IsGfynAbNDvEdCD
	Gtrl2fDP9iFzW6E6agnPgHQlZOpREK6VUL74sKNbRKadUNF8bl0GadVCNaeiJUko
	qwRI1l673WG2Tanc7bNvEdi6vypaEhUS0mXbQ+2aT919L1zj3cAqAkBhLxsKdy/4
	y6B/Q9yOXJ//C5Z73i/ty9Mctk16l0iR44bpnPnlvAvcMfccIOEj0GjLez/T/Rfg
	kGbUtg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yj6nv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:42 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso1117974b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525221; x=1798130021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=;
        b=EKK+DKM46M+ZuQ1qxIniMQSPrImpqF+C7P0eZie/3ZsFsCP3uBBRqSbAYcIFxE93vz
         tWet154xh4LjZaKqkeyvyqKx8NEY9ahow6qfoJX7xI/wXPUr9hI31JMnlGqEbtqB85Ao
         GXhd5abG4eYBFBD7hG4OjVv1Den4ihka0AvDafAB8nXvjx8xbVCMi7y7v9ptHhn6rx3z
         ukN56uy2K/D9OnztVggUED965kvEb8S9dLbuH7tIksQ7TycJD9+AVVOPFE2DK0Axpl79
         zkSRnwX7QW60JWnIgDZBslfMFJsE+wq9V8innAuQtXvCrL8Vz3JkOa13Nayi2kuPzM2g
         E1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525221; x=1798130021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=;
        b=kPfOXg0vM1++aCfMspQOlbBM22JwrIBfRpUNRP4qKskC3HRIQE2YrK3awahagU5051
         Zy/tU5BaaJrUfCzq2lFArqN4KF536w1speKTyxAiZZFgGgiGH2c7KM8UTMCJ5EmAPKu9
         4JKurHMd99Pyuo4btgZlOePdH60aWJuPmGGNaiJHcBb0LUTUs1s4OmBimNh7LlKq824o
         ene1OEnXAFHtbeQf6MEkWVR1YhaSwGWKU84DGdp+uSQriJgVnU0keqeh0bZcr43rhhwO
         3w6PBr5uP4/G1metlf4nkK2bFhFKRGebwI1Lx1WxQXfFLTt1tLcNuWHuVvlZNye/wqre
         Scyw==
X-Forwarded-Encrypted: i=1; AL+hErEM94XTlReJwQmlzO+VMOMKaG6eFB9FyJ1Agns2+u1ePulHnqUxOPu+2kez1z2jT4/WYAy2+QyEXB0ASrJS@vger.kernel.org
X-Gm-Message-State: AB4q+uGaR29jbirueoLLV7pU+CaIas4i81g5dgpEq3iCfPzZZ3jsUuDC
	l55i2wRF1cL3h6RaDh/WQxSY7K3tSaThp1jNif3dniYBYyMbNA0fhaSPalXinAhC5HeL+nbSE6Y
	tIWZXo0drh6kQNb6sd4yd+HRcIDOWAod5ehBJu8Vt0+ihGmTUpd9FwWDDWQ/WzlLYSXWzLZUlFa
	0i
X-Gm-Gg: AZFdTZd10xkrQuTqzm5ZomEx0XLc3SuyH/1pcL+FUabnw/TmQ3dmSMwJ9HjHPg5V7D8
	eI3J0o6683+eTMFtQaQtNJG4bGzIT2U62pLVfmkXRQNCGf9/b2+QECULhX+9h4DD6Dlc8scxog9
	d3/nikdq7Fz+dPwC7PWIGNsxs43tPeO2n5lO3LcD0+PNZKgxMJ6HM9s/YYWBPN2kBeEF+SLbH4R
	pmQBkXkPAZXytGeDDiBf9VbUz3Gt70iXTdtpMgK1Pn5yRkQww2qmHdznXjMORBE6lD1yDwGfp9t
	h2HHZi4vIAH39ISw++a1DqjIvIgO4Xid8PfFL/xYct9Qef6vA8vSGzunImKlGeQG875oZboLSXB
	hLCu0Ef9hSx+igbmFW202JUC5ji4cEy9t9YuYJsq8CgSiRciayWRXV2eSL0dRDDKx64XAauEvET
	BoQGBbXNU18dMIIqzdod0/
X-Received: by 2002:a05:6a00:3d0f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8f213086fb3mr2089799b3a.55.1797525221324;
        Thu, 17 Dec 2026 08:33:41 -0800 (PST)
X-Received: by 2002:a05:6a00:3d0f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8f213086fb3mr2089780b3a.55.1797525220843;
        Thu, 17 Dec 2026 08:33:40 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:40 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:55 +0530
Subject: [PATCH v6 4/5] arm64: dts: qcom: shikra-iqs-evk: Enable sound card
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
Message-Id: <20261217-shikra_audio_dts-v6-4-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=4781;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=8AdFDXaqB1EOvRMbI749dwDIEjDPuoejYpRfqIts3nU=;
 b=FClZzDgH+4CKtdvvL7MAhT2wQ3KADAfqy854rTwiMvQR97+H5FqDuU4YhwDg6xbif70c5J+QA
 okwwCrLMD5cCHKO47nA8U24b2QINqpCfZzNWX+nEfQvoXmYPOhJMKaL
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b240ee6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=gAFAZ2oFMDLOpEcE9BkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX1BrJSSxeNpAE
 N6jtT8TILPro8p3M6YAo8NAhzeuzGRazUJyEJSRy5+zNV3GmzeIvcBlPb087Gp/DqJemq/kt5TI
 rOiXRpqZrYCPco+cn9C6VsaBmi81ZuU=
X-Proofpoint-ORIG-GUID: bGnla6KXzQoF6cBLEoPVCN1O3rrMU2b-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXytZR4kl0ChMs
 UM1TGjcZc9agABp2g8m2bNG4+88TZAcU54TFk2SLxBhhgDt7F6DEKUwlhO+ivp7UVffQkhR7YyH
 7AuDbwOilmJ8vJHput2LxMOvPzJTjREWFuO1ZOHYJ5SlxjKxtyUe7ClDRcA2eGIT5FPUEgS+iah
 93nSw73jin7Cz3xQdtOyHWorm3bNn8SeYsDFj7sQ1e1tA6tQnRb+XV7Q3m+uvEl29ObimK7Ng2B
 rv1o5jm6B5wzW60sYgbX9cgn+UqGmJxYslguQAl3umkoPNEY0xZhYr5NQLfdMMZN+2aTW49f3fh
 vJEozC38dkOuUz7zF1YcDQ+s6Iv8rMgS0uPTKa1WLd8iwf7o33SvDSqW8bdotFzmOyBBluCEonm
 IwnE6ugKRhKZy0NHhelrrEWPkumhz+3XBfgzL6yqM8X1U9LQb8fa628TY75vU3ab1YmGayCVFwo
 gmCYnkRIbgVlpSOBHrQ==
X-Proofpoint-GUID: bGnla6KXzQoF6cBLEoPVCN1O3rrMU2b-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065

Enable the IQS EVK audio card using MAX98091 on I2S0 for primary
playback/capture and VA DMIC capture through q6apm backend links.

Add board clock and pinctrl states required for codec IRQ, external
mclk and digital mic routing.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts | 170 ++++++++++++++++++++++++++++
 1 file changed, 170 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
index 5df30ad8211f..de15128cc784 100644
--- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
@@ -23,6 +23,132 @@ aliases {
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
+		compatible = "qcom,shikra-iqs-sndcard";
+		model = "shikra-iqs-evk";
+
+		pinctrl-0 = <&i2s0_default>, <&ext_mclk2_active>;
+		pinctrl-names = "default";
+
+		audio-routing = "IN12", "Headset Mic12",
+				"Headset Mic12", "MICBIAS",
+				"IN34", "Headset Mic34",
+				"Headset Mic34", "MICBIAS",
+				"IN56", "Headset Mic56",
+				"Headset Mic56", "MICBIAS",
+				"DMICL", "Int Mic",
+				"Int Mic", "MICBIAS",
+				"Headphone", "HPL",
+				"Headphone", "HPR",
+				"Speaker", "SPKL",
+				"Speaker", "SPKR",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb",
+				"VA DMIC2", "vdd-micb",
+				"VA DMIC3", "vdd-micb";
+
+		pri-i2s-playback-dai-link {
+			link-name = "Analog Playback";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		pri-i2s-capture-dai-link {
+			link-name = "Analog Capture";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_TX_0>;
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
+	max98091: audio-codec@10 {
+		compatible = "maxim,max98091";
+		reg = <0x10>;
+
+		pinctrl-0 = <&max98091_default>;
+		pinctrl-names = "default";
+
+		interrupts-extended = <&tlmm 28 IRQ_TYPE_EDGE_FALLING>;
+		clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "mclk";
+		assigned-clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		assigned-clock-rates = <12288000>;
+		#sound-dai-cells = <0>;
+	};
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@99 {
+		reg = <AIF_MI2S_RX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+
+	dai@9a {
+		reg = <AIF_MI2S_TX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
 };
 
 &remoteproc_cdsp {
@@ -89,3 +215,47 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&tlmm {
+	dmic_eldo_en_default: dmic-eldo-en-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ext_mclk2_active: ext-mclk2-state {
+		pins = "gpio110";
+		function = "ext_mclk";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	i2s0_default: i2s0-default-active-state {
+		pins = "gpio105", "gpio106", "gpio107", "gpio108", "gpio109";
+		function = "i2s0";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	max98091_default: max98091-default-state {
+		pins = "gpio28";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&vamacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "npl";
+
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&dmic_eldo>;
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};

-- 
2.34.1

