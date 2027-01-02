Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888963;
	b=Y4Ho9w3kmgn3EZs63yHRfjFRciI7RQiQzVFbP5a+Cs+ZdSaj4eyQLqci8LIHju3PyPmt
	 qXtr1gvkkgdsjzDishstcNpOgEXx06p6SCXhWyd4Rur78y3lf+Up5fXmgKo8DWw0h/Vj4
	 CxmT1252RPi6OBnpqZ2vih+iTCzu/ROm+HWI+EsTwN2RNv59/a8DWglINun8+dZcZVf5x
	 ubYRSrKAKXveZOI7hdh5V6NHxPKFZKy7TOKyCOSOr3St9VGcB14QKvL55gstMSEhHCs3j
	 bVzqEoHavetjepnkwBcAwmK6aZyaRFcUEBjUWn481eb+L1TB5wtm2PPN4+UCZwQOvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
	b=IseLTQZPoozCPPETGfAB4m9xEvS56OAdyhAMlqzRBNrKNDwaY4cqZbmbIjULzO3+5jce
	 9fU7gy2VcjVLOBFVi0aNW1pU5tvts1PC3hkg0mwv9FY0CBHmoKVNmD+WfWweH9+B5lIH0
	 AqbTH1/GL7CLxAKL9NGWty1jmy9lRitlcnhZN3tEUZ+KQ9aZRvtrGB01w2JCHLgA2UGny
	 bhUvpK6Og8Cr0RsBoecULaF2sKTtxKslSlcaffVxZgxOpr5sVc/AC0Kl4Ucf98ybGq76X
	 6NXLEBaNAHHsJp+lLoye435yGcwlnN5fCilLj5zPO2Ptsyi3LHROqlwMyNdJcjuXTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvcdgZ4y;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EFA606A687
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 11:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EFA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvcdgZ4y
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so62765395e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 03:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888961; x=1799493761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
        b=xvcdgZ4yeaKEWhPV3IUiQsioNLQxSshXHNo+UETz+VK/5gHMnUYR6r0R91lcEPIRbU
         zxoNFRyLclKMjJ3i5PvEgKibDyrb9/1r4inlWkgYWoG+zJi52K4FiPFvuz8rd5DDDCux
         B7jEFHubMoCHJoW7ElNQTsqvP3QROVqiyJAdAwCKXwXiVXVXdFnWmdrHNTfHVX6NR91Z
         6FGzVhLEasSayDrowtpQ+pEH4xZYqIjPYI0d2e+WaxtUTF9O5RC/3/IDeq9qmoDTFP/d
         X39p1YOC7LEArpGE0quqdIZevwRyLX9UDfB9Bi5S1VQCSliuzPxZg2zGcdfrI1XgqAM3
         mkWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888961; x=1799493761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
        b=jbh2+cczreV9olh4ZsUpaTfqwxDkGEHJ5F52/UM5n6dDLU+SqsXo+LhaYylyS726XO
         IW0vDkMp3tJ610ppUEOCwPAjfNsXJ+Dbzhlvq3OKYnpyHddHogoAFtJon2su87Y1MAb+
         nuWgAPRV8ml/L7xRuSCYN0t8VvLWVV0DnT04BBNga7Sb1ZJl7LzkSm9VPgKu3r/5MPd4
         ncs9zj6cH3O1uAcK1uu2miN2HBDhShq4MUoZP8rYyYeeGJxDb9AzS3C/o9AY0q4lMFsS
         I4sLbs1uDhhGYdvKDJsxYR92fgDzG6RbppeXx3jJwMkniOYV6vKueKig+58CUajhgxSm
         crsA==
X-Forwarded-Encrypted: i=1; AL+hErGCUqTb3EC0yPHkxFKVVXK6BT8tB6yLZfizu0piC4UALnw2qiH/q2L9vKu4iUh87qJsjI3C5+I2p3zffRRA@vger.kernel.org
X-Gm-Message-State: AB4q+uHpA+pFMcgH/gf5kMOXuvuPl06emOyy1uUPa+o5ZN+IAA2zHmY7
	DM8jOt3FzeVF5yZO5yNgxngc8IRO4R3378iKo/zKc2755UJt7mkZ6CFo
X-Gm-Gg: AZFdTZegTmxF0uzZw+AX8SeOMsm1pL2BJ+2XmT7A2BSsALxSJomInLqzx/5MRq1v2iR
	Ms00zIrKhMIenrlo+sHLrPt3nSBFBuasu582RJgr1Ag68kZhNT0f0YcT7AqxnzASyAVzz/qZR3Z
	L32tbGqJUK+iYzu6Jkbim/+6BMsWrutYZZQy9eT3H0VkOZcurHZB/+aKmXckG9QRrttuF/skgHE
	ehY+Cb4f4Ra7dYGKusq4zcrke2lGfKBwm8wf5cu4fxPxByLG+lQrpT2jbqwGAqtaGH7LkjIUl1C
	DCJQ11XVnRCLZ+aNB/2aEi3flM9bGVLG1LGz5kthCu32eyUTJ2iC1F5Ul5vWxXYFIZpD8OPW4iV
	r5aXhoNXV06yl1p/ue1MkgMgOMZ3t1yy45Xzfru6s6TmO0JK4VRDOIjSHLDJwAljdlVqFn+6IAl
	RWWXbf8CpaY43DrPTdIE/5iFXn0GEimpoaNaX+G+EIbugbc0TDYjQPJnpRFKLX4BCJgIaH35mjF
	OXymRptGzL07wEBdmtxlV8Am2KKhHjscOmoKty8qEq5BTmBZfA/OyKlmOdDiJT75eKgC4zZ4MBF
	FWLU8mikOPbwue4WKel8tHvtGV8Bzeu8x2OVJxkCZGR3
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr532946785e9.3.1798888961503;
        Sat, 02 Jan 2027 03:22:41 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:41 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: enable display
Date: Sat,  2 Jan 2027 11:22:21 +0000
Message-ID: <20270102112221.5509-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102112221.5509-1-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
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

Enable the display subsystem for the Xiaomi Pad 6 and describe the panel
supplies, dual-DSI controllers, panel endpoint graph and pinctrl. DSI1 is
the bonded slave and uses the DSI0 PHY PLL clocks through
assigned-clock-parents.

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..0a94a3b00 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -79,6 +79,26 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	display_panel_dvdd_buck: display-panel-dvdd-buck {
+		compatible = "regulator-fixed";
+		regulator-name = "display_panel_dvdd_buck";
+		regulator-min-microvolt = <1300000>;
+		regulator-max-microvolt = <1300000>;
+		gpio = <&tlmm 36 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+	};
+
+	display_panel_dvdd_ldo: display-panel-dvdd-ldo {
+		compatible = "regulator-fixed";
+		regulator-name = "display_panel_dvdd_ldo";
+		regulator-min-microvolt = <1300000>;
+		regulator-max-microvolt = <1300000>;
+		gpio = <&tlmm 13 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+	};
+
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
@@ -447,6 +467,83 @@ backlight: backlight@11 {
 	};
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vreg_l9a_1p2>;
+	qcom,dual-dsi-mode;
+	qcom,sync-dual-dsi;
+	qcom,master-dsi;
+	status = "okay";
+
+	panel: panel@0 {
+		compatible = "xiaomi,pipa-nt36532", "novatek,nt36532";
+		reg = <0>;
+
+		vddio-supply = <&vreg_l14a_1p88>;
+		dvddbuck-supply = <&display_panel_dvdd_buck>;
+		dvddldo-supply = <&display_panel_dvdd_ldo>;
+		reset-gpios = <&tlmm 75 GPIO_ACTIVE_HIGH>;
+		backlight = <&backlight>;
+		pinctrl-0 = <&sde_dsi_active &sde_te_active_sleep>;
+		pinctrl-1 = <&sde_dsi_sleep &sde_te_active_sleep>;
+		pinctrl-names = "default", "sleep";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				panel_in_0: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				panel_in_1: endpoint {
+					remote-endpoint = <&mdss_dsi1_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in_0>;
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vreg_l5a_0p88>;
+	status = "okay";
+};
+
+&mdss_dsi1 {
+	vdda-supply = <&vreg_l9a_1p2>;
+	/* DSI1 is slave, so use DSI0 clocks */
+	assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
+	qcom,dual-dsi-mode;
+	qcom,sync-dual-dsi;
+	status = "okay";
+};
+
+&mdss_dsi1_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in_1>;
+};
+
+&mdss_dsi1_phy {
+	vdds-supply = <&vreg_l5a_0p88>;
+	status = "okay";
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -498,6 +595,31 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	sde_dsi_active: sde-dsi-active-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	sde_dsi_sleep: sde-dsi-sleep-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+		output-high;
+	};
+
+	sde_te_active_sleep: sde-te-active-state {
+		pins = "gpio66";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};
+
 &usb_1 {
 	status = "okay";
 };
-- 
2.98.0

