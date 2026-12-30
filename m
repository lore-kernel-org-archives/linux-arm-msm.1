Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639476;
	b=H61xGf6yTjiZu1fqbKrUEWYamSfM6Mk/eGa7vp4MqiXJ1s61HhGHDfwmxT6FUQfWUcl8
	 ZN/kYBFY98mTRuurp88OHz/QA0AFELQLf+jGFdHyf8/4ltN7+3oFUWc7MbT8Pk1FODJ4Y
	 l2REH8bQfzF9lONIZuuVrq07akaQwGaanhslDmMQn+mBlLfYvDqynWF3A1pn6e6auMgCx
	 xnFon5myDIyfOGH7n2rswAHY+7ltbOfZErUYtwhg4RQi+UbiUTTiRN8KE5JQqThONQLws
	 jfBxN9bs8sVCx2ekaNZgKgOk/WkyxwBMUYlJcYTrkPjZ5R3aHSlKdMyY7rWHIqZj3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
	b=CX4OhBTVXkX93OOXQM4lwzdYGVXgiHVn8WAVhmPVCCEjDx+iMrcQtiLks6ZtFKoqIJr5
	 m/fbQxE0oohIfXBHIKR/9G8x1DmnZbdsUCx7rBNfkYK1teelrqLRHxMfHRMfl1qpUzaSm
	 niTG2ZLdXxzA53PrS1o3BuNzWLuvJd2f/PSFsFHjNw2qZo9RRj2pTsiuCyS66nzO3jUoo
	 G0Km9Pwcni+GpioI0QIWhQBX8gdMIGmdKqkQJFoAQtVHEmxv7DbFgYG79l2fiPrYumUw8
	 AGWDpqAiYXPl02Yogiatb1NmshNzZ0OOztSJA0A/qxCj70t6n1r28VBaTvARQW3b5dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB42A606A6A7
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 14:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB42A606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so51339785e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639474; x=1799244274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=GHl7Be4kvvge6Zrv3MYHpLN1Jb9qk0nY8NffQXMy2iVEOGLARoBOglM35Ucl0VXDRg
         I2GJ8zsBpv6fM4Jj35nZ1g7zz4GGeKQYXx5WZIZerGMWBfeq0D5YG6PbLfvhBZ0BO0GW
         S9vmQCEr+0GS//3fZTPReCfFTSQbcyIqlLoPKqrqeuA62YIDQVHA6gxqWzbG3YHT+Zs5
         SYm/F+SQJMmYcLHoHDVnwx072dO3VtWRNoVL9NAQAJJYfF2aharQg5C2tDeMeta4zGmv
         PzmelBotKo9ZD+GLyrXpkLmZpHyfuLqaex4glx8UVo2jG8KV0ZCX+lLB6a1CWC225aSU
         Setg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639474; x=1799244274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=Zt0zSP/1lZ1wxPmEKPrrpRbCyH7EuVOofKOHLZ7eFvUDrNQVoPfWBwZq6TJa7QgjPd
         axXC7F3yPn+AtmXEZOPmH+AamQSNn0B6LxvJQ7Yoz/Aop8L6jiOYkScW7m392ElfNZ8t
         ctzEQwPBvxjUeMO6RKYZVVYvHvGihuHUvod7aGjJ0xjnVcsUyPW3GIhA5s7HxV+3uSNt
         b0QXN/gENGHBdyN1KcZAyegk/fwsx2Xd92H8VFSDQab40kDUVHFlHClNpqETyxpvQ41Y
         Miq2zDFsXTb8zv4PW25KzeP6rcZSTRNqV/uLNRaTkdWpscXr3EF0s7uyA197ndfqBsyS
         xchQ==
X-Forwarded-Encrypted: i=1; AL+hErGBWwbyLY00BUcfJXqlFPRKfMsabLnoRID9ls5J1XZOZTQdHvAt5NMbqjHbog2k5wQ6p2dS5FSRt6IqXLCs@vger.kernel.org
X-Gm-Message-State: AB4q+uHUv89BpmCTJDVRFPEZwrPkVc/rLaH1RpNNx902V6jHf93cuKv8
	nzMZfnqDFYZ7KVHjkmsArRzcRkfhjwmmNlM6GrvmAkV1EGF6Gxf4DSDMdYiReZ7j72pKmQ==
X-Gm-Gg: AZFdTZc73mTZwO21bMigv+X2e+rezbQUUQwkmD8tgwqaVckSLZMVsdF85QPQbE025Q2
	wZuOt4Sw7M37letHIAJKVKVvJyvzbLZkTP1mkR9I3vsZrJgyLtiBPocn37IV4nf+/jZURmN2U3z
	84ZVFyNSowmUoQ2XlgwLAh7bz6UVik7tGnLDIMGQjcEVOSMb3K1toHvKIJ6O8pRKwUI8vNdWvPG
	NHywi1NIzpNf3Eu9t5GAwCNMzBCiiUJR4KnE7k83VtXX032nj6dK/0zB1gmyEUFxwgbJOESmtbe
	kWbqpFJ5+4WV6pnT1qqmmwOYZhrFaWyznuoPS1Jwx4fmlTW8Z6ZoMLjVBgiYT4utpV7LHm8wuBy
	VmAw4sfNLmRN5Hr1WbOIsiNIZTvOcx64I1luf0s5rw1LncLz5OhU90SuMd9Z6RJnA+C++n5VWjr
	bVzigkqeF1LhJJ7p59/HolrEiIfHo0FdHoVYY71xLg2XBTphq8oHTn0VAK/lWL4I04qjTfGZBeM
	7PBzHH9TwEANORVN2ClAQpDMvLuIZxTk6VULT4S9Ho+Xsn69O3zHzn3IJMlu0BlJDMtlFEAa8lK
	qy8nmEi7SuiZx6xoKGtTu+WYDvHk/1Q6P+1KZTh3fA==
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr413384105e9.28.1798639474102;
        Wed, 30 Dec 2026 06:04:34 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:33 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node
Date: Wed, 30 Dec 2026 14:04:07 +0000
Message-ID: <20261230140407.72041-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 86 ++++++++++++++++++-
 1 file changed, 85 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..96f49a2b4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/arm/qcom,ids.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8250.dtsi"
@@ -79,6 +80,17 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	camera_wide_vana: camera-wide-vana-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "camera_wide_vana";
+		regulator-min-microvolt = <2800000>;
+		regulator-max-microvolt = <2800000>;
+		regulator-enable-ramp-delay = <135>;
+		enable-active-high;
+		gpio = <&tlmm 31 GPIO_ACTIVE_HIGH>;
+		vin-supply = <&vreg_bob>;
+	};
+
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
@@ -342,7 +354,14 @@ vreg_l1c_1p8: ldo1 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 
-		/* L2-4 are unused. */
+		/* L2 and L4 are unused. */
+
+		vreg_l3c_1p2: ldo3 {
+			regulator-name = "vreg_l3c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
 
 		vreg_l5c_1p8: ldo5 {
 			regulator-name = "vreg_l5c_1p8";
@@ -401,6 +420,62 @@ vreg_l11c_3p0: ldo11 {
 	};
 };
 
+&camcc {
+	status = "okay";
+};
+
+&camss {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+
+	ports {
+		port@1 {
+			csiphy1_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1 2 3>;
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				remote-endpoint = <&camera_ov13b10_ep>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	camera_wide: camera@10 {
+		compatible = "ovti,ov13b10";
+		reg = <0x10>;
+
+		avdd-supply = <&camera_wide_vana>;
+		dvdd-supply = <&vreg_l3c_1p2>;
+		dovdd-supply = <&vreg_l1c_1p8>;
+
+		clocks = <&camcc CAM_CC_MCLK0_CLK>;
+		clock-frequency = <19200000>;
+
+		reset-gpios = <&tlmm 93 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&mclk0_active>;
+		pinctrl-names = "default";
+
+		orientation = <1>; /* Rear facing */
+		rotation = <270>;
+
+		port {
+			camera_ov13b10_ep: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <560000000>;
+				remote-endpoint = <&csiphy1_ep>;
+			};
+		};
+	};
+};
+
 &cdsp {
 	firmware-name = "qcom/sm8250/xiaomi/pipa/cdsp.mbn";
 	status = "okay";
@@ -498,6 +573,15 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	mclk0_active: mclk0-active-state {
+		pins = "gpio94";
+		function = "cam_mclk";
+		bias-disable;
+		drive-strength = <2>;
+	};
+};
+
 &usb_1 {
 	status = "okay";
 };
-- 
2.98.0

