Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130758;
	b=JHr4vQrB5c2bn2g77GDGrGZ9lMkQtiTyhgwcaFfW1zlQ/OsevD/JLjcYY5BNvUpNZywq
	 bM5lqzMuO1shgEzIhw6W93d4z1nkqqQl2QhCPwHBpcvQY8mbQkBoXSj+v+6pavf+KoS3t
	 1Zp+QBFap3z1WLUUsiNJ6iAAxHJ/WB5VbPY2yNU4RqSXLfy0kkbs3sroeJDD/fYQpH+6v
	 Z8bMoQaU1IeFee02Rp+lzrUMOMNuEs0QCfFKUT5357LrZ9X5R/hHUhINxAg+Rxq30kGbg
	 vO7dsmYIpwGzFHCuzDxqWVEeN7uv0qgPIyTB06NnXBikzhZJl2MY+DcBc9ofsg6Ewcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
	b=rKgoOIqhV+osI83WV4easYZHFLnEI4gisxZC+u0Je7sjrPSaRlpXCoYlmjHnJ8Jim6GG
	 6VN2v87yPplbom/QnBpNffv7cB/+T2SJdxgDevhzKHRVJpSC13fQ0ercQPjUKSojGywh0
	 qNVcrpy6TaJ4g8yLGd48r3xxUoTSCfnSIQcDfoRyjZAeZYoF2GWNYPleOkJRh0VtG0Iw6
	 OWECXq5YMonz5RLySv7mnSLYtHZNt6soWSDXVJjbq+BCh0CzykhO/fgNh/CaqXccFbjzn
	 ORMFoPRPPX36thKkn3xasw4/N2HWY7VOvFvje9LleOA1f2M4fSoGgQoBrFGe7lxmcQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Ni+VvWGG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9907606A693
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9907606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Ni+VvWGG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso914256f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130756; x=1796735556; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
        b=Ni+VvWGGcI6Pd/71hfJVPwXxMCKmuDYQ4SsoUpCdWQI+Q5TyzezrjNSaVytUvqBeSg
         MJHs7MqibFBnKXzSi56iHIYKK2eGSD1ehHPoDck0nOroQZQda5GHqAGoQRRmYRM4O2y5
         Cpd128WxArAiX/MlgzPVSrkrOhlGFWuYVJjlY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130756; x=1796735556;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
        b=0ww5OpjakRYr6ScCZYKjdRzviU09zot8KY31XqE3TxogMGGCHbXP9daQHEoBB0l+TD
         1CsBE/wFeAgXIqxdemA6yGJ4FaNo0Id30xxLPGf0szpuCn+KXc/kfm/PYV3VMjrSRRBS
         Vl8VvfKe0jJdedhIAMtnMLUAGlWzOopukZY7Q03Mr5z9UAA/M0sPep3HTiJwngV5HZAG
         Re20vdxcNKw75KmWMTX8XD4RJcW2XPzez8Tyv56JNVUX9vq/6CMNto0eCJ55r6dJoK9c
         lMnLVqriTsg0CWoxC0Z+OGzYR3MDGKcBQG4MremZ5YGppfUY1ipbmjS31gFcBJt/dykF
         TW8A==
X-Forwarded-Encrypted: i=1; AL+hErEXp1SzFp6UAJLF+O0UmYAfHY54lWkEBEd7x063UNTmOQPlnIz/4Pv3M5FkaIixc0gzcIZBLIbNIk+PPWqz@vger.kernel.org
X-Gm-Message-State: APuU4Z/3v+NFjdI9f7Qz/unVheQiuhdvlCgwtRnNXRD+7Z8fMIDPhpaB
	XvEEAjy3fAueKniMtAWTwVmIDYUaJ962RZ9+h3ut9iE2UaAtOOtsZMIpTNOYOuaYnhZ+S51MlXY
	WYLvDTDad3smNN7CK3AA15B8CKl4hdgwQI0pmWunIlQ52qJExjkia00JtnwtP
X-Gm-Gg: AZFdTZe1JjVjdyQAZ/O6J6grt87jWsjq6m7cHAtYZ1UAIZhhCvLvH5TiK4SIPlwFb5h
	reYh3EWerfbp0ESbln6X+wDcITrozDzSwgMW86ToAr+qfKpqrIHbvOIkCfmy0rcLWZHbaGCn3UU
	9V67y4JyM5NgeczpzD5BYjm/JZbKPBe4NTliMcyjOrmPGiGCAaNku7HrweuHZ4y/+r047y3DqnQ
	m5W1Jwv0AdLlqVaBpIhquuyjmCDKDxXcyBrZnT7NKUMDAyRJe+IRhjTcrHu7vqvEonggXIkMZC6
	+5k12+9J2ahkCsTT/clGOtAsDrGg6M47VBMXpOy+VZpVU3wqLGv7zKv2g/VHpsgihcfKJUuF2Bt
	zTYwWmrFIcjA/BrXPE009tQVu00t7e34kpirI6YQcSjKU/G4C/O+BAD9by72Ka++K4P/FUwJtuw
	C5NbXH5V6TvbOAEU/9xiH+sCyk1kX9dlobcJOBkj14+ePJuMQGXGtxeZvlEwbypx2rfNTdHlrIA
	H9Ns9oIQY7AKvTMIjrHfdzjwXFbafd8XyB3FGfB3WJjZmpP5d2VBzNFtay4V0Vffy4J2wYJzy7z
	DuyACbNssCNywen92tZH6uW1Z3w7XRR5gLtXLYyZ5nRCe5H70Qs+SjPX8TfBzg==
X-Received: by 2002:adf:e010:0:20b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4abb2ce4bb5mr54483631f8f.26.1796130756317;
        Tue, 01 Dec 2026 05:12:36 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:36 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback
Date: Tue,  1 Dec 2026 14:12:09 +0100
Message-ID: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The UNO Q drives DisplayPort over its USB-C port through an ANX7625
bridge. The bridge takes audio on an I2S input wired to the LPASS
Secondary MI2S interface, data on SD0.

Describe that path: make the ANX7625 a DAI provider, give Secondary
MI2S its data line, select the LPI I2S2 pins, and add a DP playback
link to the sound card.

The ANX7625 takes standard I2S with its channel length fixed to 32
bits, so the link sets a 32-bit cpu slot width. The link name matches
the one used on RB1, and a MultiMedia4 frontend is added because the
qcm2290 UCM configuration plays HDMI/DP audio on it.

The DSI lanes also go to a panel connector. A panel there takes DSI0
away from the ANX7625, which then does not register its DAI, and the
whole sound card fails to probe. Label the DP link and build the DTB
with symbols, so that a panel overlay can disable the link.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..21248c7525c9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -277,6 +277,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-rb1.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index e99d2a56dc28..0754f3271496 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -112,6 +112,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -133,6 +135,23 @@ platform {
 			};
 		};
 
+		dp_audio_link: hdmi-i2s-dai-link {
+			link-name = "HDMI/I2S Playback";
+
+			codec {
+				sound-dai = <&anx7625 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6afedai SECONDARY_MI2S_RX>;
+				dai-tdm-slot-width = <32>;
+			};
+
+			platform {
+				sound-dai = <&q6routing>;
+			};
+		};
+
 		hph-capture-dai-link {
 			link-name = "Headphones Capture";
 
@@ -204,6 +223,14 @@ cpu {
 				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA3>;
 			};
 		};
+
+		mm4-dai-link {
+			link-name = "MultiMedia4";
+
+			cpu {
+				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA4>;
+			};
+		};
 	};
 
 	vreg_anx_30: regulator-anx-30 {
@@ -256,6 +283,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -337,6 +365,21 @@ &pm4125_vbus {
 	status = "okay";
 };
 
+/* Secondary MI2S uses SD0 for audio on the ANX7625 DP bridge */
+&q6afedai {
+	dai@18 {
+		reg = <SECONDARY_MI2S_RX>;
+		qcom,sd-lines = <0>;
+	};
+};
+
+/* The qcm2290 UCM plays DP audio on MultiMedia4 */
+&q6asmdai {
+	dai@3 {
+		reg = <MSM_FRONTEND_DAI_MULTIMEDIA4>;
+	};
+};
+
 &qupv3_id_0 {
 	status = "okay";
 };
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
