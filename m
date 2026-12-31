Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704857;
	b=RxRIAC+aUi/vrH6AY2Ynek8bI4WU5/umY7FrMnOZaZVKhOpa2MForVP/6qIb0cus7YXS
	 V2j6cgVW/BW9cjWL8OShd5AePVJmB3sAzQEFRcroyEojCrL/+Y4mdJGM0/DfbxLetr2Oa
	 qBu3TbLKuaU/0HDAmK2ImttkdYo8Gf5s+XAkY/0CRWsdIqy6RcW0EJozw85JoOowZiCja
	 4eI44y93NK6ZTo7Pj70hXesC3R+cQvgo1fTB+WOJz+eg87Vn2tp7M9lsU4XHrES4lssz7
	 gN4VA/zsdMbURGh48tomWxTDiKrEu1ErN9h1IfaDi4MpaKgll6iEb4jmQIsB0eNjJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
	b=1eBDftA2bQtKKlEc8ggBvrs0xQ3qAO/eyEQfUuNjOq5UDuTZAo8/8Yl2RytWvvlA0Fkw
	 zKPOvt6tQDMtdxlBDSu4HVBbuvkMl1c/vw47t9dYEUiuujzhgXAYtowTIw6utPvOkkNcl
	 LvlnmBm8lELaG2FAzfmzvS6t/UEyfjkgZrSbjIkM49MHu2L6j0ErGy94Dom52DKIMOyiy
	 GepPINsV7H8DMx27Ds0o0ig4u0R4SxyfkD0t+bBDRag7HZ1E8HEdDJPs22jr9URXuZn/8
	 g/+LiHxSIyQ27orzII2FMkCFKyKGCJS+kKSFwY60UPNxVc5lHhG5Ct44yC57sAPxa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ThKRkLyc;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B93606A68E
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B93606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ThKRkLyc
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so5725958a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704855; x=1799309655; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=ThKRkLyc9OjBRIiaptoQcmY1DEd87zf/QRA5JtXY4PNH7MgDMOXe0UAtmbOvASISZq
         5PYHACsPmnoV0NFrGaip6VuoGA7uGTp7TMklsjRYPF14owkzVaO6HeJGDsTju6Ajco0K
         zVtY+v+14kPtPAQPzr3zmkbU4ignqdY+oqSQ69VHQuNbEESQuQ8hx/rH40ang1Glf1ts
         epE5YXEgZf6HrvyKF7hSRTUNQqLpwDBP2XV9N4lmt5pup4hLh+9fl19H8pdj0hIgjcUQ
         hDbOcACDKpR1ht/r0nj/id4rFeBkAjfiU2DskMe8vj2V0WebWdI5d1kt45tYVp6cnpYk
         PBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704855; x=1799309655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=YiQwiDHQNH4pLS8BAOe+TYOpX+MywPqqNk2dWGfQK7Mo00XTNzAnqVtlVLicT6kx7X
         HE73jG6JFLD8SeldX+7ViRas6aGON3hc0y7PhPYeHhcStsXRlbnLD7bFmqPINLEqxgpb
         BW6abHymYuIImlkR2YuxIZ/m6a2SMBNGpxJQcEuspEW0o2mr4XNHECk0j0Uie8EIx8BW
         ihffpuOXw9zCC4TQyoO9YJ+1rG7eF31OF1L5Gcy4Xe7Db1SpuEIfpKCkP/orfHnGs8pG
         LJLZa5UegO9FIxTMuIQAIn9DfeEbEt/Kw17JITeBvWVTmTf/m19yxAvc9N4DwVAsmQ77
         Qdrw==
X-Forwarded-Encrypted: i=1; AL+hErE3Jb4eEh5r6HlSyg4Kf/0ul1UmPVqnU5fd3Cw9oJatFJJX2+43vuODZ4xpqWJTChdjY12Lx+ch5mC9J2Dz@vger.kernel.org
X-Gm-Message-State: AB4q+uGV3Q02cnASBHwYF2Q3aR/cpU+3/Ur7soSPtEVE9zaVB/F0q5kx
	AxKOfoI1YseT92NP41pfaBmHSACGzH71DV3Z06rWMhzMc9CLKLw3nv3gc9nBHQDWODM=
X-Gm-Gg: AZFdTZdo3/J9/uJLyA1/HGxNBcR6d9XlOY82G6oq50OMnndchFybRnfgK3duSqA7Aak
	He4iicSAjRsIFQfhQ0KTdlC7AVRHDrQDx/UB4xq2yQHIIT2ad9R7vg4IjVU/6mgFuC+ryYtiyAt
	LdEbSFfQx2z/Un2vEBb+J6NEqlfKa38fTr4uD9sWU54MtYIX6RErTLuC02Tkz207OMBpMsls5da
	47wbOmUE47jqhq7bgd+8jPDzuMbxKOlX7CQeZ9MVy+zbyiMFOM6uOhiQ2D5tHA1hBlOnPnOKak+
	zrzs/GgaNxNn0Js5dv2zP9r7Sx6t15VEhsD0BRb8Azby3/z8ITSoMHF0lSN3LR/2SOJO4pXSyok
	lUx2G3htGqHrk68KRmnPBP/0AAUoMQjiMSKtzU40QqhBqWvmVACrQULLWZdnmBfjDIbnWeMC52u
	O0xAzPP0qqOWb5UEdRaOl68TmSum99wtqWEhmaGmx7RvtGHkYhnZgiLBAghFRlH9dC3WstzJVP4
	71PwMK1L8IT4t/WDDPq/DPZ+b6uRzil8ywUsboVZEOEtDPE1AEw5tT3vjYizD7pZ5o/H+Oz0r0p
	yBac+eHeyCdlEkKMNcNAipo3QcyEjpU64XsjgQQgiOkIXHAFIHKPmpreaarSnazNaJXST+6Rpki
	ljcM6gB1jZ+gsIj0+u+cmMEB4a1Ud4WPcCEqOuB4MlmyCDxDfpDncXr0iQ3GJ6iXxr568IFutXx
	s+AqlHshtgw41DZS6h
X-Received: by 2002:a05:6402:4513:b0:6ca:743e:f29b with SMTP id 4fb4d7f45d1cf-6d30083af83mr15501425a12.36.1798704855044;
        Thu, 31 Dec 2026 00:14:15 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:14 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:04 +0100
Subject: [PATCH v3 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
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
Message-Id: <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3933;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=C3Kie5wWhm3m6SRQ13kLrASzwBHuBTX58cRK9dQ2bdA=;
 b=Je3GWUjHno0+fYLBKUgaaRVRNFfFI+fsnW9XwuObBAOCyvB8WbHkH0H1DQILTX8Z1xljxioAF
 26bzL33+RdQCgkwQbdi9vD+L22qZYjXoWKytlRCrEDbNEFU+8h58A7X
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
 1 file changed, 101 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..96312586379a 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -58,6 +58,7 @@ framebuffer0: framebuffer@a0000000 {
 			height = <2340>;
 			stride = <(1080 * 4)>;
 			format = "a8r8g8b8";
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -81,6 +82,23 @@ lcdb_dummy: regulator-lcdb-dummy {
 		regulator-max-microvolt = <5500000>;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 10 GPIO_ACTIVE_HIGH>;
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
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -816,7 +834,45 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* PX8618 @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 28 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 49 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 8 GPIO_ACTIVE_HIGH>;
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
+
 	/* SMB1395 PMIC @ 34 */
 	/* awinic,aw8695 @ 5a */
 };
@@ -848,7 +904,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +912,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1159,25 @@ xo-therm@0 {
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
+		pins = "gpio1";
+		function = PMIC_GPIO_FUNC_FUNC1;
+		power-source = <0>;
+		drive-push-pull;
+		bias-disable;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pmk8350_pon {
 	status = "disabled";
 };
@@ -1231,6 +1306,29 @@ platform {
 &tlmm {
 	gpio-reserved-ranges = <13 4>, <56 2>;
 
+	px8618_default: px8618-default-state {
+		ready-wakeup-pins {
+			pins = "gpio8", "gpio49";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		reset-pins {
+			pins = "gpio28";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	qup_uart1_sleep_cts: qup-uart1-sleep-cts-state {
 		pins = "gpio61";
 		function = "gpio";

-- 
2.98.0

