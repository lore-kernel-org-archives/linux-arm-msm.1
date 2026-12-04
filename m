Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392249;
	b=d5VJ54y/trekxxNR16C9kOrPc/ep0Ys+r/40kDjJUOWcUXWGnUSLVfXVDVvHpKSyTvN3
	 SXm+vUjkrwWMK5+BMG9cF33ydNTm10NoTjFOigpXv8lHQCZ8k8bufOr8tJF8el/9hc/aP
	 rsQW1bBFF6EdJGcE0fTlCp2nPhTgtakk6OycRaz62N0IGTrRnq4WYjbVpsWKYNTMLY1jr
	 JZD2v7rZX+AzJBBqrhKKRkkNY6t0MYpw4w+Qltw7DtlJ760ZiaB3xUhVOhi2OLNwediJ+
	 0OeaB2hGotezIxQpRa8pMYoz1UfAAWlm2uNwJpi7MmkBgT8Ol7oVUVB5FesGiDJFc2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
	b=KBJYxnIkzLoBRwn42oHmZn6z820xIt+kDZRVScAx5rKlMJeQ2AcktzeBkRlUyenm8VKR
	 aUIRsxljE1Ff9DmqbOSJk2Sn0+WQ0xzpQpOSAEFw89UPS/Z3LM39W6TBGHZChTfCDufoE
	 FEYaxOCN7E+cm09P47KHLmhV23d6rHH6UhNsylWyLUC27w4YyZ5Zpe9dcC2WwlGtUjTRe
	 6nnUP3PuoQIzqFiNaSO+K35BtuTIFyROjTvnSY7jswxBOZjhnogAr6gWAhbbpiz0HAvwN
	 mbahYV1WNWSJmrx5n0NtHsLxD3tqLOKQ/thhmdE0keywRFdSU2p6wfrMDHY2oqnDy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dya/nD65";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4E3606A685
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4E3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dya/nD65
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so448251b3a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392241; x=1796997041; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=Dya/nD65DJGK3NOwWYgaAba4cGuscs3WFCdyjE2knZRt5i3u2kr6GNNxuVyxEqWmXV
         g4OQKrEZsCCwBuMJHo72ibliyATynWJeiJdP44lWt47VfRd65GJWK76UrOXI9sZzNs3c
         Q8iIerl/vDGmj/VubmSKoY1O/UDAkXSZW1HmNdaN+EyguvS5q0aMukc0wuXvuVM6rlFj
         72XTdiTWABqczLl33EBGa9UjaJMONUVPoH7KiaJTBLSEjxzIQq8wint38pp//kAU5tLk
         vsYux6EnSZdhKLMaV4hgjtUOrRoXVTwjEKQj5xxaKU3Xn6kabfPbQXeGm1NsBWNwGlAg
         bvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392241; x=1796997041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=l8dRuTXCVr9Y55BbXYUi0gOmK+8SCCYgLLsePhbAvdCo3ogsZ5L/duHlSBFwHZIj8J
         A26TuW3w8Nefygj6UQaAEZ8/UnMzVB0/n/kxOAoe5DflbyfZiCS0abVyneayNfeR0vU0
         cTCEBrWPNWQiW1bE3BdZfddvTB5s3RFCzzf6OMXDhFPdbxCKVDwaSqZKi5GMEWm4TFYK
         1wEVq/Ctg+d/Mg+YiFOb7xWr3Bd+asct6Oz548ac64ofIoR7POgTy1+ap+LUjG+fobt2
         z07H2JkMdl9lbwVuRaMsJ79h1GoSeeRz5FXhsGepkqaYBKtHB/WPPc84zvgGPUxIHqa+
         gFfQ==
X-Forwarded-Encrypted: i=1; AL+hErE1VEEvB1TiOFzqmU9FhJ5WULnuZZjIMc1eqNgY7zzdsiuLbNyhB7ULEQqb+mlCqklg4XSsr0PhsPWxaOXK@vger.kernel.org
X-Gm-Message-State: APuU4Z/GwPRHW0uKBnEYcj/sNBfYtUwbH6WbNqiNVRoh/TbyEAVKviy6
	kmt/F7D/ooYJkjqPgkOBpSiV1Pc3sK6lETgHuzH761mV9xrcnFFACQbA
X-Gm-Gg: AZFdTZf4z1EQvmB5nk66tj2w6OxnaCQRNJWGthMlR0DfPT6mOojRdK+TzgfxD6u5rjk
	7TpSsqRqGTushQly3y7VY7mjUKmNAidhwdBV6Nqhjt3JbxrFHECXtK5KT7rgxJpPSc5VcyXgVXM
	k4FHugor1LCNOqdsTrN6Debu12PbwyJS9+k8Fko/Z+pGYElnUC59K5TSX76bfk2K5ktNTfN1dSm
	g2HGaPEV5WMB2UJz+Gstf/r2eKtVxCWw4coke7fDBaKnUcaqeE3bNiI32xSzWfCW4Ei4jJb+PmO
	0b3VMjpe8nZStOIHY9Ab8NAdX0dUUfuOmPVk6/bfcdZGisRW3q+pIMurSlvXPomxE76+ODojwpS
	e2odSSXz6WuFhik5zXQ0MhMIK2BzySz5sXsCIGK5xVBu9oyO92aG2BhGnV2hW1iU+RkA1lIIh3y
	jBBoxfxxV281ZHI8qwvvOipmsajuoYmGPZRwCvssG7iuGgtGV+XANR4uWMfYMvdaEDR+ta/DxWE
	VYFJ5GBgRFi/TUDoDQR86PS2dMsWEPWfq1ak+CmDuqw2ZnB+8tMXF6tFg0EzYyjibKBYnw3rjxc
	TEi2Jvmy8p5Z+M7EhrFcEdBtI73DvYv2GIo=
X-Received: by 2002:a05:6a00:b4c:b0:892:fae5:f979 with SMTP id d2e1a72fcca58-8de2e7c3d4cmr1938663b3a.55.1796392240815;
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:55 +0700
Subject: [PATCH v6 3/3] arm64: dts: qcom: msm8953-xiaomi-tissot: enable
 front camera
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-3-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

Enable CAMSS, CCI, CSIPHY2 port, and the Samsung S5K5E8 front image
sensor on the Xiaomi Mi A1.

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
index fccb9c4360cae545b52fbff06bc5ba024a62da75..3fe1a2486bd132bccbaf18d71dbde93a51cfa2be 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
@@ -76,6 +76,57 @@ vph_pwr: vph-pwr-regulator {
 	};
 };
 
+&camss {
+	vdda-supply = <&pm8953_s3>;
+	status = "okay";
+
+	ports {
+		port@2 {
+			reg = <2>;
+
+			csiphy2_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1>;
+				remote-endpoint = <&front_cam_ep>;
+			};
+		};
+	};
+};
+
+&cci {
+	status = "okay";
+};
+
+&cci_i2c1 {
+	camera@2d {
+		compatible = "samsung,s5k5e8";
+		reg = <0x2d>;
+
+		clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clock-rates = <24000000>;
+		pinctrl-0 = <&cam_sensor_front_default &camss_mclk1_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+		vdda-supply = <&pm8953_l22>;
+		vddd-supply = <&pm8953_l23>;
+		vddio-supply = <&pm8953_l6>;
+
+		rotation = <90>;
+		orientation = <0>;
+
+		port {
+			front_cam_ep: endpoint {
+				data-lanes = <1 2>;
+				link-frequencies = /bits/ 64 <420000000>;
+				remote-endpoint = <&csiphy2_ep>;
+			};
+		};
+	};
+};
+
 &hsusb_phy {
 	vdd-supply = <&pm8953_l3>;
 	vdda-pll-supply = <&pm8953_l7>;
@@ -169,6 +220,7 @@ regulators {
 		vdd_l4_l5_l6_l7_l16_l19-supply = <&pm8953_s4>;
 		vdd_l8_l11_l12_l13_l14_l15-supply = <&vph_pwr>;
 		vdd_l9_l10_l17_l18_l22-supply = <&vph_pwr>;
+		vdd_l23-supply = <&pm8953_s3>;
 
 		pm8953_s1: s1 {
 			regulator-min-microvolt = <870000>;
@@ -302,6 +354,13 @@ gpio_hall_sensor_default: gpio-hall-sensor-state {
 		bias-pull-up;
 	};
 
+	cam_sensor_front_default: cam-sensor-front-default-state {
+		pins = "gpio129";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ts_int_default: ts-int-default-state {
 		pins = "gpio65";
 		function = "gpio";

-- 
2.47.3

