Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871432;
	b=11FDPLm4d3zRCXXovh9E6m9wAXhlmW+FEaM7z8ypDvV8ayKfJTp9RblON+zv3nOqBZjv
	 zamg6bT8KesmgU/DT9dN7CpQN3LEgQ2v2VMJB55O/Tz6F8Lwyblq6bAQljMJOSW3+8fAF
	 3+ijTd3tuSwJSKoF6HKAPRUpLhzz9n+FUMl1zrf243w/HEut/zl16CfsSBcZGUeMtMsFj
	 34BFTVJM71VGpRYapb3STqkGO0J2j7iK8lo/8zutGogucFnJIxixITxQDPx6WcAE9qpeu
	 iPur15gmNG7+tsbHCY6S1vA6vJCUKovZ07m+r1ioqp341PuPcM1PvDBoeRJ2GSmc91g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KfBHz30L3D6lCFu7rcb5GttdjUnmi4zfhNN72SeAZ0=;
	b=28r5iFlapcR+jea7dxUVesqLUllwqyiKTkKjKda68W/5S18QdcUHJ33vwWFmuabyYzM9
	 CHMVQvMQoOCFUX7pdFoMJuTiduVDPhqkS9z2cs28mv8n5+wIpkEy9CM3kt1OcfeaJovTn
	 9n8GjaZ8cidrmHXslTdazTudtu2WX5hU3XgzjsLcHWT3a8oTIzsu2VOEZiOOyT53pNpno
	 Gkbhl8RFgXm7xj7kuWN1oIP/l59kFBQyJpFpHNaSvHmEMQCh8m8t7TUEErl2sze3591Dh
	 g+y1OR8iimCREe+YvJzi/rEiXs01SKD6DfU6aiZzkAqy92oERlxc2ZR1y2wRGIBiLlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIwUcRdd;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D18606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D18606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIwUcRdd
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8bddb1172a4so308479b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871430; x=1797476230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KfBHz30L3D6lCFu7rcb5GttdjUnmi4zfhNN72SeAZ0=;
        b=PIwUcRddcujV4czsAtKh9ZypZu3oGBo7r/PUx7bt9JLYaoa92rUNnAVfoqk6I+FKU4
         FxxlXdHtV47vZJrdrbYlS6qSRvaB12GBfpyUorp/2s97LjnKdu3bMNLPCxOlf+hf8Ltp
         auFEeA8mzolFixIpHoZmDbYcv2tl8fcyj4QOOo3ccteQACwiGy8ZK6c7ITrEh54dACuC
         QMQe1CPGCqkD1LxU+8Kw7AljUthVu0Q9itP/WRn/daJrUjNhgrd34elK3eRVgXSij2RX
         f/dzQuLTgxuBz2xvMdorPTYihHDq2ltc2c6i+TJcljWei6fv7Zh+SthMqvWQQFTQoxD2
         fsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871430; x=1797476230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KfBHz30L3D6lCFu7rcb5GttdjUnmi4zfhNN72SeAZ0=;
        b=jZPSFkhAljWrHCRBf66xzVRs4/mC2TtODQKwVdTd3OFfMbCoJbxdMOAQdNCMI9HfJb
         aTJUX18QM1JYrR4EtIn3suQkkZqVmd3AOh+krv7oeuh3EAxJJfN5k7USG/9cKY0JRAGI
         sLpSck7ArzoHj57DtK+3BN8fZO0NXGEVIMYd/UbVkb8IpJ6k96XGu8zWOps2vrRNTgJu
         E2sW29FQPaO9KYhp10MhD2IG9riJc29OIOdL5u5UPMJur2Ys0gqGW2ZF07B9p2vEbfTE
         pPlaO2PgWzTI0SmgNMBLyJVZtwi1NtQIDVwBFUE8qEiK7ZarFTqGtk/l0qlMGaPg9pWN
         t8eA==
X-Forwarded-Encrypted: i=1; AL+hErF5xqmV+i8cBpulECVfas2ngXjwygtWoiKaQu51l3H6AvvZSA7z0dK4J9fAcTxgaE/ZTfeCbymI3OGA0owh@vger.kernel.org
X-Gm-Message-State: AB4q+uF4xAwoS+heQWIVMgUszkuf7vhmkpha+SONtEHfChRmc6AvtTiU
	5DSYgLAd8BYJGhMtvc6DNKLcxiKJm4F2KE8VSahK1bUkv1aN4VB0q5D7
X-Gm-Gg: AZFdTZehQkdP/xpib8to4W6SYsZGRVDAkTVCYKG4V1zkDSaz/Q/zFd6qOYvvoFrCfTp
	rbui6TqLyy/Ayun5f+v+YNMjy5eaasoRmBp6P8jccZHBqvyaG5FADceEVlLqlPCidNna6Fv3929
	Fkrpr5q2Akyf8bGCp4x7KcdJsU0XXKjFjShkXlAUfpswZMBzy7KU4mpdbnxjpC31PwZwA6PyHiP
	Dk1cvKVxTCWLWh5NnstI4VCFaSnz8y7EgYnPl1Pz4q6LDBWyAmVLAYpepEZqPA6vbdP8zjtyOrV
	bahGTCaxP/1qyuKM/4seByWYFub7dNk5G7A5HKOQDSSowCLkzOd4aAlDlxqJ7t/o7NgUAxtGQ7o
	8N4PiFXrAc8GrG4xvdFPJdt8wUgKotX9dWtLZkJjQR9kcu7UZOY8sRQ0NcSbxXWZ7moWg3UOiHu
	csVnIuWmMg/VVnmBotBnw/biJA+4eA6L989aovoIjrf7NaoS9IYqL9jF9kHhPMrSmOYeHOwZTRi
	vJrX9Q826B4uIqTlLsuPDJ9ggBSHvuTwk41pnvBsjiOcYhE3RG5WBeahqXC4WPTjDvSzASmiZwP
	RDgopJRultUYe6oU+Y64/y9ZWBN8fv0x
X-Received: by 2002:a17:90b:4fcd:b0:3a8:9db2:a59 with SMTP id 98e67ed59e1d1-3b87f08f3cfmr5564701a91.0.1796871430332;
        Wed, 09 Dec 2026 18:57:10 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:09 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Subject: [PATCH 4/4] arm64: dts: qcom: sm8250-elish: describe the board keyboard MCU
Date: Thu, 10 Dec 2026 10:56:12 +0800
Message-ID: <20261210025628.3190701-5-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

Enable the second USB controller in USB 2.0 host mode for the onboard
keyboard MCU, and describe that MCU on port 1.

GPIO127 (KB_3P3_EN) enables both the 3.3 V rail and the S4A 1.8 V
load switch. Describe the two fixed regulators that share this GPIO
and give them to the MCU as vddh and dvddh. Leave GPIO155
(AP_SOC_SLEEP_N) as a pulled-up GPIO. Describe GPIO83
(KB_AP_I2C_INT_N) as a rising-edge interrupt on the MCU node. Keep
the USB2 PHY supply properties on the PHY.

Cover state comes from the MCU's USB reports. GPIO83 is the
notification pin and is left for a consumer that needs it.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc822..289459eaa6012 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -170,6 +170,27 @@ vph_pwr: vph-pwr-regulator {
 		regulator-max-microvolt = <3700000>;
 	};
 
+	/* Both MCU supplies use the same KB_3P3_EN signal. */
+	vreg_kb_3p3: regulator-kb-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_kb_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		enable-active-high;
+		gpios = <&tlmm 127 GPIO_ACTIVE_HIGH>;
+		pinctrl-0 = <&keyboard_mcu_supply_en>;
+		pinctrl-names = "default";
+		vin-supply = <&vph_pwr>;
+	};
+
+	vreg_s4a_1p8_mcu: regulator-s4a-1p8-mcu {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_s4a_1p8_mcu";
+		enable-active-high;
+		gpios = <&tlmm 127 GPIO_ACTIVE_HIGH>;
+		vin-supply = <&vreg_s4a_1p8>;
+	};
+
 	/* S6c is really ebi.lvl but it's there for supply map completeness sake. */
 	vreg_s6c_0p88: smpc6-regulator {
 		compatible = "regulator-fixed";
@@ -954,6 +975,20 @@ camera_front_active: camera-front-active-state {
 		bias-disable;
 	};
 
+	keyboard_mcu_default: keyboard-mcu-default-state {
+		pins = "gpio155";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-pull-up;
+	};
+
+	keyboard_mcu_supply_en: keyboard-mcu-supply-en-state {
+		pins = "gpio127";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	wlan_en_state: wlan-default-state {
 		pins = "gpio20";
 		function = "gpio";
@@ -1004,6 +1039,40 @@ &usb_1_dwc3_hs_out {
 	remote-endpoint = <&pm8150b_hs_in>;
 };
 
+&usb_2 {
+	/* USB 2.0 only */
+	qcom,select-utmi-as-pipe-clk;
+	status = "okay";
+};
+
+&usb_2_dwc3 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	dr_mode = "host";
+	maximum-speed = "high-speed";
+	phys = <&usb_2_hsphy>;
+	phy-names = "usb2-phy";
+
+	keyboard@1 {
+		compatible = "usb3206,3ffc";
+		reg = <1>;
+		interrupt-parent = <&tlmm>;
+		interrupts = <83 IRQ_TYPE_EDGE_RISING>;
+		vddh-supply = <&vreg_kb_3p3>;
+		dvddh-supply = <&vreg_s4a_1p8_mcu>;
+		pinctrl-0 = <&keyboard_mcu_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&usb_2_hsphy {
+	vdda-pll-supply = <&vreg_l5a_0p88>;
+	vdda18-supply = <&vreg_l12a_1p8>;
+	vdda33-supply = <&vreg_l2a_3p1>;
+
+	status = "okay";
+};
+
 &ufs_mem_hc {
 	vcc-supply = <&vreg_l17a_3p0>;
 	vcc-max-microamp = <800000>;
-- 
2.47.3

