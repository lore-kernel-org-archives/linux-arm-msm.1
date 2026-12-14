Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242581;
	b=ceHfzNL8jP9Iu6zvW4gdbmfMMUWp61R7jbzShMH8se7NiHPvG5j48HNLsZcL85KyPpbl
	 vckCOpn6Ki10rMfIoAu27UZMKiYAPzZ5ua2B27oqeyNBLO7ewwjibEcflSROgNPUHAuKb
	 W55tAB4EOqNhBTDwU2/cjKWRIMLZ0a8Ae6jSew1oOKtWpXVEo3KZhcZXuF2yPQ7lE60EC
	 m9voCL0AxpXeadLLmG8IvD0wXsGcmZWUL0nJoCnSzKs+D6ISnzHfEuI64dleSvwY3lD4U
	 y6emxAWT3I9zgdOiRZAi+lrm0he2g28PTgL5pjxbrwPHw1gycZXr8eCnrLPqcwbhIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/0WNGDby339V70E/3H+HLzAFi9VzdsIJUvarpc+DmFg=;
	b=kWmyZw5w9JTHkU3mJ28jKiPEr7D+GyWMkq8206KR9hGuB996Oem36rKa0dBZqLiJ6imv
	 +0dxUXzB2Z8oiPwJ6CSvXK4AvqI+wtVOYwDNGDTpML++UxcNqYC3NIblGtKVSM2bZGjaR
	 PV1slVzYHXCzGbmh6/mw7auSCBfhspiZP8q9yEB+M5Ro3Q9k4ARynUFM54laPRffMAQqd
	 2xacDI+mkjwn/gvLrK/uXwUYkSIj3B8/b+7W5uEA4duZJl3dUFBrwyjuzY3WEJS2Ejdus
	 1aUKFKlmI5oM5+PMlDIhWz0+gdIszbCdsi1ULsMlZ2Hffzh+Xx9GJmNxK51or1IwDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgPq3MT5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAB8606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAB8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgPq3MT5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so461374eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242581; x=1797847381; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/0WNGDby339V70E/3H+HLzAFi9VzdsIJUvarpc+DmFg=;
        b=EgPq3MT59DdxEgvG3809LcSUtU/RKk/5vBkRV/dfYQSIAJ6qB7c7fpP9vU7tRUiUZN
         slHGp5esnR6j2ccorsfz/7/YG1uOFpJelaNLZ/e8nxBTAXJnpESlnZLq3HtNoa26NLcp
         7FONCWtSSjec0h0izWVkTAKFYB7hIDZKpvLykYb5JqSDACJsQrnpc3HA3Yxcy2ZNUdXj
         qpmDAkHaFkc2LZqGbgyQhgZwpBNVfWckm89Gaiw5sbqV3N689Kwa2XXg590lAmeEJEht
         68AVCTDEx/PFRE7lqwTk4M/D2BtAtBOeybtjxsAA4eN/7b8pCS2f1cmOkmt84WwffBes
         sGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242581; x=1797847381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/0WNGDby339V70E/3H+HLzAFi9VzdsIJUvarpc+DmFg=;
        b=qkj4lycaGSkA8XhkT3KEsWlf3aQeh8LnHlnsIaZePxhgAReSowguDe8WQ+8JiZ9VGq
         6q8jATa4sHH0peJORiJ2KUmYn99bHRlBGWhT5GOnWPJoGhuXwmfw05y9J8/5kHoGN2WV
         dqwqEv43sITU44qMYEPwL+RokZqHX7pr8mGUqiuTeUWqOC19HqbT6hMiFXy2rMRr78U6
         eB0zidbGBlFoAV1zknGD//2C5FVLHw73+dyKhsiJm0vfOJHS4CZaMEjn0RYmdzbaQyyP
         LKvSiL7bRZZ4Kv3svdrfzS019OsDzqiyNAYQimHfOg5mojQPv2T+M/kxq6R8ElB2SZcs
         28UA==
X-Gm-Message-State: AB4q+uHwCFnJ9gU6IGwPgBnlE3AQvY8vxm6dBtcH7+Be3b2usPrQqn9/
	xcNCO611RjhZO+0fW9nXAqBOgsM7aFOgKLJATUw9yufUo3/uReeUVBda
X-Gm-Gg: AZFdTZduQ4Wnb6a47esMFl0+/RUfRUuxIRTPx7llYxsjKXHpmLzK/FR0O6gsJNiRz58
	eJrgiZRK+zcwLHdpfueSy4gYXI0olVmoARWPYxL+WqNvJimcCsFGYy7rt6YWhJ4lAhz7xu7cx0c
	4PLl3xoD9BpC98ZQ2jzC0CGDXyTHbK4NtEMZ9u0ALROKgKJGWKc8IhUC0ZPH5moQW9ZIHI+jrD2
	7EPbn+FJFRsShFgZVudFEYaLAcL5XXlEfmraie2S/hop7eBkHgGRjf01cTEFugG7v7L+ZyZHfdO
	VAaZSFKqJzjjtDqNI1C93DY3f/HQFhc4dX5kZIxYlRlfLi7ACzwjon/4QNBE9mKCHtWiSI4Z1Rr
	xB9E83XQYKg+AM9a4CeW36rEfOZh7R/BZDla8JY2AW/qhvekmgWXLCjk6pCZLhOxew3K1/oXjw5
	uCaKzcUqvsRRbuh16KauVdpppkW6yffyFwdYZmSGq1jWIOzlwosYlv44Szae4tNnEmBl1x3DyPP
	8tLpwlrJEzUXiHQhltu4GMg5SrsumaUZn3pRyAJ32cr37ulNzNJB4GFHxP7w4kJpiom/bvgRzaE
	bTMnHcmCZ3WBuhgCXzBrE7jMICahNDcnyGlNmy0vfhX3oGzMkX95XpSy05EbLxUTJFYIYLKSZVY
	oJWRc
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr7846602eec.21.1797242580587;
        Mon, 14 Dec 2026 02:03:00 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:00 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 2/6] arm64: dts: qcom: sm8250-hdk: Add LT9611UXC HDMI bridge
Date: Mon, 14 Dec 2026 18:02:21 +0800
Message-ID: <20261214100225.2115624-3-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214100225.2115624-1-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

The sm8250-hdk has a video bridge chip LT9611UXC
converting MIPI DSI to HDMI, which hasn't been added
in the dts, so we have no HDMI signal.

Add the 1V2 supply node for the chip and the HDMI connector node.
Enable the i2c port of the chip, the display controller and DSI port.
Add the pinctrl of LT9611UXC's RST and IRQ pins.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 106 ++++++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index ad60be5d5..9dd380fbe 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -24,6 +24,29 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con: endpoint {
+				remote-endpoint = <&lt9611_out>;
+			};
+		};
+	};
+
+	lt9611_1v2: lt9611-vdd12-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "LT9611_1V2";
+
+		regulator-always-on;
+		regulator-boot-on;
+
+		vin-supply = <&vph_pwr>;
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+	};
+
 	vph_pwr: vph-pwr-regulator {
 		compatible = "regulator-fixed";
 		regulator-name = "vph_pwr";
@@ -377,6 +400,72 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sm8250/a650_zap.mbn";
 };
 
+&gpi_dma0 {
+	status = "okay";
+};
+
+&i2c1 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	lt9611_codec: hdmi-bridge@2b {
+		compatible = "lontium,lt9611uxc";
+		reg = <0x2b>;
+
+		vdd-supply = <&lt9611_1v2>;
+		vcc-supply = <&vreg_bob>;
+
+		#sound-dai-cells = <1>;
+		interrupts-extended = <&tlmm 1 IRQ_TYPE_EDGE_FALLING>;
+		reset-gpios = <&tlmm 2 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&lt9611_pins>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				lt9611_a: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@2 {
+				reg = <2>;
+
+				lt9611_out: endpoint {
+					remote-endpoint = <&hdmi_con>;
+				};
+			};
+		};
+	};
+};
+
+&mdss {
+	status = "okay";
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+};
+
+&mdss_dsi0_out {
+	remote-endpoint = <&lt9611_a>;
+	data-lanes = <0 1 2 3>;
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vreg_l5a_0p88>;
+
+	status = "okay";
+};
+
 &pon {
 	mode-bootloader = <0x2>;
 	mode-recovery = <0x1>;
@@ -392,6 +481,10 @@ &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 };
 
+&qupv3_id_0 {
+	status = "okay";
+};
+
 &qupv3_id_1 {
 	status = "okay";
 };
@@ -412,6 +505,19 @@ &sdhc_2 {
 &tlmm {
 	gpio-reserved-ranges = <28 4>, <40 4>;
 
+	lt9611_pins: lt9611-default-state {
+		irq-pins {
+			pins = "gpio1";
+			function = "gpio";
+			bias-disable;
+		};
+
+		rst-pins {
+			pins = "gpio2";
+			function = "gpio";
+		};
+	};
+
 	sd_ufs_cd_pins: sd-ufs-cd-default-state {
 		pins = "gpio77";
 		function = "gpio";
-- 
2.47.3

