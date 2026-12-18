Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611997;
	b=kuIWxyCvf8j2Ahzr4JIga1aJ4K9tATxfvRJ4IZJCJycZVVbhGeXP2CVyMiUzguxuIxfh
	 9u545LDuhMvesyWDkgfKBAcVfLXUIqlGlF9hM2VbToHPAuMdHQKLvHNvs24kygq6dI+5m
	 B0FEZVyBa984MI0nCqjaHOV9dlWOwuxj6mTcOUGZrqpr8SRCmwSpp+eZ4tvKE3kwcihKR
	 IXf4CP9Tuja7d5CcNtwD58W1U954oVkmX92pBDChg4wwf4+5FORVFkAx1CNVgesT+a0bp
	 yeZWUEOoi/Eye3bYMrXW8frwmLBebxo+LeiROx1GGC1xXD1XajB//kjhAo64R5fty8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
	b=s7UYKrPh0jDXESDv03QDC/n2ohNw7wezDNZuJKEJnOAP+RczeZYsVhTs1GofdYcNsg9I
	 pv0vsUrh7gL/z89yG+pJ9ODbuswI1q8XAJb/IoyHhrvWnDeasFjlG8tAszd2dPm4Ek/wo
	 3w4d7SL7Fck0c4l5F57/eJlRmnCBaRqvpWCYWzaziiIHePglCDMCtQo9Ukxe4XHgxZNQn
	 4dAsSbkZ7Q8+iDAan7Wxuit/bwMO+B/boGiSOSG5GW+gsO1miBHiNXLMzRuOYjSDUZfC5
	 iY3IcKYQ9l67Zqd7W73U79POCjKCk4Du8taExvof/fR4c/M39FBfEpI/H/Z/zkL/z7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=nwN2Wbu4;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844C460A2620
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844C460A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=nwN2Wbu4
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598afac7ebso66636066b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611996; x=1798216796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
        b=nwN2Wbu48mBPDbe0yQjVyxmwoWHzn0ts8C4naclfjUBDqFBordmRmU4I+vN8FDbwh1
         1WsktfkW4XoaQz4LsJCrZQ+pCX+sHyrSat2KwFjRY9Hz3GELTkU9gEfndL9cHcMK7k7J
         cW7vXia27j2IOYPkor1JPFFPtA6KtJBnXdcMBuvCm6gylN9dSFPUJasFFVqftdE9rNYd
         0MTGm1qSqdrRGO6snaDRMevzZyjLwUxqOkC/egGJ+i00lz3o0N+sTkPrFNopX+A8IINv
         cxJKmA2M2uq+eMPsAmIfNiA6vEQb7uQZP6Ch3Cv277K/fuTG1KeWjpNKMh91UcqeXnmU
         iUng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611996; x=1798216796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
        b=vN0VEjj0BQEA8AqM7fLkd37sWaeeDMNuK4FAVjxWW+W09G9WtjFsf+Y+J7OVACMzqO
         wzgCziScX+QXPBMud3OuAW58u6ulcP1XjeW7rqx5OAkfZRUx6ZexiLvzdAJqc/dtNwtG
         3aZw8I/NHqMj2OrVlF/vB38DOMf0N3lusp7Yo6smsw4R8viITUzmjbeJh7YZ9aWropz7
         3zwb3MKiKXlVTI5r4AwVW2ejNHZzcbeQVTpQ6G6JMJy6lb6Ay0mI1s0f0sSBMMO3G/JW
         f/LptNTqDJOqwOHKl3eRfFe4H8+1l3AwE5+vVGOw7Q79EkXegc/VDwRQzdjdcbCe+pu9
         2QqA==
X-Forwarded-Encrypted: i=1; AL+hErHUpjtIuw1Uv5jqNhqn/uodpjG0d3fCP7a32OlgfEd/YYWUR3F98dUT99w5SYBcEoN+u4ILrpUj7/AdEMJT@vger.kernel.org
X-Gm-Message-State: AB4q+uGwyzabiRPEsJ8F8/bClrJXRfgv1u/ldPf0Ajm0/MFOoK66Qt3i
	FnhQrKs1UOl5nQvZ6QaljUv7jWliQ+hAWHoqXsLXObiZMz7C40pMtlRwxkQ4zRtPNFo=
X-Gm-Gg: AZFdTZceeK8YJkuI8KYF4VllOozzpVTO/QtCUeLyTSt5yQJCAsrlDHKcm5YNB8Jh6mZ
	E/8c0gpQ9v7Mlq6umXF9E7FKgdgbSMB955k8sSRRM9hZBLCk5PXx5zF8qQ49Sh3MdYQcjrCu1XD
	064f3HOhxgwVx/C/vvcUWIV5jc+EqNVff+R/6GvT6oRGGE1pLNSfLLzPMaPsIJpVxCNP5SMEehc
	ktRa+1md83XBoSNLhmjTe72TYNX5aK+WFpT/RYfDN7e7hxdPcObglX1z2NV4iY0nevMlPedGOSX
	rwg2ccUrr6d9qY7Cqk2IDh0MEkqL+bpAH5LBWIYrmBBndFu5m2ZhNmE6+xcAyhcZAMvgmsxXbWc
	FBtAvXpzHxA68zy5zFhvujkPlxUJRjA7t8gXdVAUUawYTechtafnmM0XIsiohdWm7cgsZiMODPz
	MBFk3cCiu3EOcWhXfNi+g1H4aWfom1yY/0MLEslWHQ7Km5wPALA9IDjqYNISK8syYA5d1o8bHwU
	O+GleiAzvbmtrJCGffAsa1QpHkE+llHY1NAwkrDhQ9yW4ZsS/ctJWRkU4y2CtCzDDVku0XI1pLp
	0RT4nZYrUxA2uv+/JE+mQXHrS4TFpcQ7VB0WdZxc9JUK121lEgwyjsTkqL9pilKxB7oxgLk9bMG
	mm66r4VJg0X8b826YVTP/FnaTfDVd
X-Received: by 2002:a17:906:9c8d:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c56a3788fc0mr415661266b.46.1797611996037;
        Fri, 18 Dec 2026 08:39:56 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:55 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:44 +0100
Subject: [PATCH 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks
 PX8618 bridge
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
Message-Id: <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3653;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=QUX62MN2Ge9d+vTHuKrTh1f6C6vYaGB34rRyNqRyeHo=;
 b=NdcP1lxwy8c6HTD0XYUQGbXYG5neifplwipIEtJlbjf3f6pXj3qa19MJZAl9xNMM+vL3fXbMi
 Rj9EgFyVAIWBBxlxceUAUR6Ff4pnS1nlLw5K3zM70WB2Q4tkrQXTzp7
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 102 +++++++++++++++++++++-
 1 file changed, 99 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..c5484a806295 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -81,6 +81,23 @@ lcdb_dummy: regulator-lcdb-dummy {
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
 
@@ -816,7 +833,45 @@ vreg_l7p: ldo7 {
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
@@ -848,7 +903,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +911,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1158,24 @@ xo-therm@0 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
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
@@ -1231,6 +1304,29 @@ platform {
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
2.56.1

