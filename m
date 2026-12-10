Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919307;
	b=DT345yiNgMjoTnQMP8QLHx4nItCE4H64dUv1QL8vNgA2alS9pKG9Xwux2VjSEZ3zyKF1
	 DpDz4YldLuc0LMw9ps+BLb88gfS7R2tet0fx9KtPx6LFVDHvCLyIVpFZ3kk+VX48DBuK7
	 owj4DLM0m6UlBtQdPquGVbZWOBa7HQr4AtGLqZem9LEVLWpa/Vzq01Flvq4/yI6obNSr6
	 rixp1eNuc25TMa6Z++1gxPmnF8U03u7RkOfV0/c10/JA1qNrRA4USscXF62y8+IStcL6B
	 A9k/NpI7cCuQtoQ4mWQvJZwJmeNC0tNd+CNUX0Pr462q5hocwxAgGY2WB609Ph7FBvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
	b=vK0ev5miIVC0ii8E7BqIWsdSQh6s9YSu+HIIlWmg2LuaZgoNMHQh2hALNaJ5ba+uDXMj
	 6O+yCYEFHucnKXUez3tr1O/uRvqVW3kEXgJ+crGD1+toieVok+2XbQYo2pp23qPeNS2VE
	 uo4Lb4/yzlqQb2HI+4EHJIAGGvY4UuqBGeIve+gURiqdZNCnLogNAdWbYZwpKF/dx4ILA
	 dQqWyhMTfra/LfVC6dikSFj7ZfKfVigwFo5UMmI98gckW32L1h8lxrCHtjLBUtrmWJhjo
	 qjI9N4ZR6yczd9K2OO7wxXmtw64PGfH1h+HKxRUCaLY1QR27ZdSRgp4cksDRGWpm11g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72AC606A699
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72AC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1174946f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919305; x=1797524105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=VzxIg7wSF0Hvwkd4euOZjz9NxDP19AavAprzfHDcKDAgq+pD0iPpOUEZ0AYCHr/Yd8
         jqyFPPsxKEhzpirWrMaV0tNOAGF80iH8CxHQGZc/ghP3gG9M4Y5cUdGi55r/OwWkAx7y
         bgq/m29VR3Qkf0piqQUCioau7YemmdKp27f9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919305; x=1797524105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=qDtM1Ox2IgXDVsdF2pxV9nMsqfV9oa253XDFpd38+lHsony3vgxReDXHQx83jLz7Fl
         nA4PXJuZzRYSEo0qq7BE1OqekK7It6uH5Ns1nmfLQU6C/gRcmmsJI6yAeiCDkCf3oItH
         5/b71f2ue/oRkqUMJixSnlu22L+zQlzzGzOLtG75C76z7NjvhgnwOMhc3H6Cw29X7HUu
         stQ15jrAoU557KEqlef4FxLW9y2bnKXcIk1xp3iOMbCfCq8wwjx5eaGOnlp6W7aiHZv6
         m685SHr9fbuh6hvURCN2nWMVbXjTr4apII+bxKBBff7CV4v05UvgMujYaaTdllqmQdTB
         6Bpg==
X-Forwarded-Encrypted: i=1; AL+hErHFHssQAg+I8wEDIUroMm2Rz4fqpOTRxgM5zctysqDQddcbj/N89vdZ9qOooBw5fj5LBlz8mOmdxV/C0LQR@vger.kernel.org
X-Gm-Message-State: APuU4Z9RUx+XnJXtIghOZzG+q4UEm5Mqa5AhEtIUw09C6Tci2RylA2CW
	WbYU1FupeM9w/7b3Uhn9YvhKbakC1sh6NUvqaJdLKiXarnP093JEE0zh4WUse3Ltx9U=
X-Gm-Gg: AZFdTZfC99Du0Oe+NhtFhSKzPvsv1InJ1vUVuEF+uSwWs8FHAlXMNePL2AHJ+lmUHTG
	vv/1CxCdjc7kpOQDhMGdnjVki9OmGuR4Qj1emSFJUkp2FYJU/ZqEI0V5EWMrqObRSFHFgnZcaUF
	efbLNrhmIwMqNVHB0nL1g2lbWotepwWNMggsS/aFXOwt/zb2AksX8dkL41yTo/63StKpdhT9zZm
	grUqqNhveaEMgRNHXYM5xeUvI10ndeHHjH1VgiNRNJNyVVyxP3YtcBZgt5wYTXnM2W/o5xGwOvJ
	zuj9to70Yc6lsEetTfL1OSFbxuFWTTVqv0Vd6ZTNxnbOIWPXTlCQS3Is9VRIjg6SoJgSImYz/Tr
	8OsdsdaEdkp2buJIX4XHXjXfeGj3deyyuFIR+3FBCn12ci8gSmvUamif3LiwktYhI2a63C1zQTx
	6sCg+FtbTNEhuqb57HpoAAGplythgNwFUviQtOLwcTh5a3RFwremc5oIsWDubS330mjCgmjRU9M
	Hk9V1I7gLoLQPoGPteCmS73Ala81kn5SwN0M4xoJ4z25zh4wc9gUloUU9WwE4FHBW2JJTRgb8Gw
	hjmRhBX3ffofor4vlpWccBQONC+nZIOnC//PMik1nNdBjgHfuqBnIfn9QXm0CQ==
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc0ed35848mr119276565e9.34.1796919305176;
        Thu, 10 Dec 2026 08:15:05 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:04 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback
Date: Thu, 10 Dec 2026 17:14:57 +0100
Message-ID: <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..201b77e58a35 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -289,6 +289,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 
 qrb2210-arduino-imola-el2-dtbs	:= qrb2210-arduino-imola.dtb agatti-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index cc0afb63bb6d..518e21323e1d 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -111,6 +111,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -132,6 +134,23 @@ platform {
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
 
@@ -203,6 +222,14 @@ cpu {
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
@@ -259,6 +286,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -340,6 +368,21 @@ &pm4125_vbus {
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
 	firmware-name = "qcom/qcm2290/qupv3fw.elf";
 
-- 
2.56.1

