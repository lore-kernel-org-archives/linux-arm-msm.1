Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704858;
	b=etBaFSR5JdygVqukxqR6araz7QWnDrJ7Q94hfuIa305fTQ3LbzLbPFC9ZW4f2rF8Gn6f
	 1aGknTjmkL+tRkiN92GdKKdltIGMgYDP/j6LYw4K70kp1gGSLpVZ2ivT3UmqPs5TjbuQw
	 xS7xNOWkUud5Wk0xgpNOjgs2Yn4bkYZgJm31drjFyOVHu0ywdViLeHdxUMDSMd9xRd5xM
	 xwGVvtby9OL58VTmw2QjWQT+9EZGrbukoSpqS+ikub6CAbNVT33mt+kQdTXsXAYlLTv8N
	 C9pJErp3Zoxlln5mGMsB377WoRkytIEq/W0xJtYIklQG1duab851fA0VzgG8xbol4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
	b=EbLBcHt/eADpnL7WS/IR+COhIXSwjNAzLPyztdW5YXxC2cHr1x+M9t4FV6iubp2FY+y1
	 DkGPOMQaeOCtEQlHP9S1tF9DhARbFK4SS/3vsu4fMxI8LQXkVVOA1kyFyK3qie0pwmvob
	 kYxAutxlTAfR9aK+WD7I1ItBPm5X2ueq48vjZfl4II8inxHAePNRGmDBdLTAC8vpQ/tXL
	 9uq7+pfwUZLb8GaZnZ16PABlVDJjbSUdkNX9j5xTmwGuDYqRXD9id3Kd92qrZcSp6VUN5
	 mbpYnB7MSTNa9ew5H+MzH9F5MQ74Ca9Rw66hf+t+JvS7smZEa+6YUhmMU/idIjilE4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zWbiws20;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE81606A68E
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE81606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zWbiws20
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so5725990a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704856; x=1799309656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=zWbiws208bUhniO2wf5+43VL+x2IrDxhIgkLE3N5qqd1SDSqIqjqyVjfA4fidkaXaN
         zn0EfEvhJFWXAnvubf/b6/8RWwcyTut6hh4+N3S47EVetJwRsaAx4+lkqNQjDPaq9Vxb
         zEAUthQ+8ga7xDItaTk+Qn+QThvhS+w4ES0pSFAniw+Wd6mCqvUm99FtpARIEVBs/uTC
         pTucyOuWqkik/RCEMZ8Sb2UMFdAo7gfZi827sf3888HUOG+Vzz/ybkLi6NArWc/2Tema
         7xiBjrQtuTKowHujbaqAmek1AbZVzTIBoa//PLoQ0loU1rrK0i0rI0TylfDQ/K4PYhaQ
         dptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704856; x=1799309656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=Xkjtj55eEJ0Pm09pJQE1IRr7tZJGz8K0rcZ1yM/sGhFO8kGjkJMTDJXvFPv35CS0hn
         6mMEjfVAH/MH11HxnPm0tLpZodzyA7sb0dSu6b+86NkUf9UTCFgJTf+R8isCYYJjeRpz
         Y601NePe9NhPEzZPTO3vbi/fqJzVI3CiGyWyoTBjMY6nQnM9jCuQ1qdMS2EV9F82w2Es
         OHlFgVpq4w5eJCrzXrSnY+Sqe7Io1OqZeXfnoe9AfVcSymt6rahlBUzM4C2xUC73jsKb
         XtVk/qfSmIjFLdTZGq8RWMBFH8/PrtRUNmV+JNT5GchkcYmaFpw0VgMLnm+yAWqPQqon
         18sg==
X-Forwarded-Encrypted: i=1; AL+hErH51r7LQI/49c+w2rzkG84HiReUuOz/tm0hGZjJL/sOO6NWeROQp8Qko6fuYjnwklmgTG4hhlAk76X64657@vger.kernel.org
X-Gm-Message-State: AB4q+uHSTylrr4OaeRhtVKu621+5CBH+/6/xvH03kCAHUwGBFMTJOy1s
	+5c0kluyG3Ab4/YRyte47+VFr/LAT0MZGG7RIeK2Y0spPxQMYpf97Qp29G1tYWgNoeM=
X-Gm-Gg: AZFdTZdXA5zvXvze/aj/Bw5mXPkYHnwU0SUpnPhEIod/LLnvhiLzTRUNgvHCMqPVvIA
	iRYmqI6BjTtbLGOwrxueQ0QYWoz4GVoL+Pa5wpwuii0NIYqL432RQ/LQqyg8iD1beceUD4XzFLu
	QdBjCRE1b28nXhljVNCsWdA3pRk6wmEGY/eNkUGjZnd1Oq+DIXcqYaE0g35RfBCkTOztvfist44
	Fgi2IeSweMaVkTXn1SjJp5BlRqw4Xhewk9jlA/pJD9KVoqTw68gst/syi/MMqrwhSjqCyxcb74A
	wIxhRlEk6ns06x7RRBbol8VpqjL2Gwrbi/a8DAgVo5m1h4h1XP2I3ew2CZxQaUY6rRketvOe3jT
	ha5v+YvfARLQQUQKFE2eQhkVw2k8LB31bAo2r/3NaJwlh84nbqMCb9qLlrEcgvUZnP/LZ7PE9MY
	qt0jBfxPTNf34ocltlMJ14uWX8oByXpTcg8rh7htr3/qBKVDvsLL2ggk6GKChcLm9w05iXBo0ir
	GbgmWTGic6eU0Cxo65x1PyovXYkX3OAdh22Gon7Php8oiGdbo2Jsrm8bliDOSiqK5CThREPLGNo
	KzK7YNsgpqeC7xNsa0jdBSms+kz/IfS+EW3g57oAG7wV5HlLW/I9Nhg4a189jHPHmNInpbSgCEA
	hazFGUTr3gmzqcGYVB9MCtT2Ftmto1BGl6OSG4e1YT88lY0bcfmFPSwKPU1no/04g/pef4lE=
X-Received: by 2002:a05:6402:1952:b0:6bc:a904:b397 with SMTP id 4fb4d7f45d1cf-6d2fce4bc05mr14898305a12.1.1798704856578;
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:05 +0100
Subject: [PATCH v3 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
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
Message-Id: <20261231-px8618-v3-7-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=4079;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=deygcbgXuGIwKu4TcnGXEg4MULjxmuBhsDvF+nEaAZc=;
 b=zxTkgctcmka1Pu9UYhHQp3mp6mmiyIoD8I+u/1wweU5islF2bTy8V+nsdMEk/VpnGd6CgGWd/
 nOiVbg74H25D69x94xgxIDNNlVkrdEkcvcYm2eqAres6XiH6W7U0imd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..dfc6081cf0b9 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -51,6 +51,7 @@ framebuffer {
 			clocks = <&gcc GCC_DISP_HF_AXI_CLK>;
 			vci-supply = <&vreg_oled_vci>;
 			dvdd-supply = <&vreg_oled_dvdd>;
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -180,6 +181,23 @@ vreg_oled_vci: regulator-oled-vci {
 		regulator-boot-on;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 42 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		vin-supply = <&vreg_bob>;
+
+		regulator-boot-on;
+
+		pinctrl-0 = <&px8618_1p8_en_default>;
+		pinctrl-names = "default";
+	};
+
 	vreg_usb_redrive_1v8: regulator-usb-redrive-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "USB_REDRIVE_1V8";
@@ -885,7 +903,44 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* Pixelworks @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_px8618_1p8>;
+
+		pinctrl-0 = <&px8618_default>, <&px8618_xin_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				px8618_bridge_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				px8618_bridge_out: endpoint {
+					remote-endpoint = <&panel_in>;
+				};
+			};
+		};
+	};
 
 	typec-mux@42 {
 		compatible = "ocs,ocp96011", "fcs,fsa4480";
@@ -1035,7 +1090,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1098,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1230,25 @@ wide-rfc-therm@4 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+
+	status = "okay";
+};
+
+&pmk8350_gpios {
+	px8618_xin_default: px8618-xin-default-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_FUNC2;
+		power-source = <0>;
+		drive-push-pull;
+		bias-pull-down;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pm8350c_gpios {
 	pm8008_reset_n_default: pm8008-reset-n-default-state {
 		pins = "gpio3";
@@ -1462,6 +1536,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
 		bias-pull-up;
 	};
 
+	px8618_default: px8618-default-state {
+		reset-pins {
+			pins = "gpio40";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wakeup-ready-pins {
+			pins = "gpio43", "gpio47";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio42";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	disp_reset_n_active: disp-reset-n-active-state {
 		pins = "gpio44";
 		function = "gpio";

-- 
2.98.0

