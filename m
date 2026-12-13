Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197669;
	b=Qf7hTaQuI7Nnf9GD6VtCv/SkxNdx3W6gJ91yqtQ6FYO8Ke+bgNpKV+sBKsRCxwoiEYPk
	 qrbKpktuIUHiwVCBMOUk790meHtNjhBY60qW0mclzfn8JEyQTSBunNQNAwW/iTU2TWpoC
	 jV1y0xss+O/Fgas9uwoQ7lewuUZLIltdn5K+rEeVea5cmXZ06j46RlNKOfpJ3q1drBPay
	 y6A7z8CBMiXIJoNxbBOmXoiTz3Tpc6rYf1oeZUpA/seZHm6qDv29ds1mU4RbyRnx153eg
	 BlMW90FrHUjbQ03YmN0bmkUIjW4sQZTB6BBfPLxNIN+WGhlJ39IjFYD6BYfHNQNwHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
	b=JxklI/q3LT0hX+uKrCK9X2y2TU7XF4UQtMF4sIOvSmFgWKTw7kqjFf+c7f8E75xGyVKA
	 vmlYyjsBvLMccNlYId2iNynbdekIaGziVUhWwS/o/EOXxdj153C8J7J2hj8Dul3ulYW1p
	 c8SzGs/ePIuT7P/z6NcKRpws3J4t6EHb7JtDw5GNKM23C9ihvIFOjIoANRNzcblpDbCei
	 xm56vRCo//ASU4Ux6oFqkR1U1ZreVpd+dKZEsszQDx1CGodKRi+iQVQSJpqT7OSk5j5Oe
	 6C+oRCo3NJQbZNgBoE+kkBfHHxMax4C5InQcfxTYuz/vN7HzRtSHt8ShC8g7Ep8iwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v80ZfCxq;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FB7606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FB7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v80ZfCxq
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2941094a12.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197667; x=1797802467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
        b=v80ZfCxqIkUn8N+slUompoV+9rGspv7sgjRGQ8jQIYicNMvKR4p+m5nlYTuioiC5X9
         tNDa3jAXjfI0IZr8DuL2NE0taHlfoYJ2dO6GSfOdD+SyjQFfzBC7XghULPKOb64WxxIg
         ysBZtWaRnneV6OAJmRPDK1JkddU1SiR0Ws+Ugas5anO8GJ5z+kPLCEpbQhLclEuHbEVr
         Czh3vPsI38hzbw4T3IOn7JFWbC0mlmDNoCyV3ybMflqt0I5jc6tz2giRZquHegG+cVs+
         Tc4aN1fY3/ZWtzo/qNG7h5TKrqgzwQv41CNKunK7Un4v9TH/nkTd/OJhDletQumFOFgQ
         5A/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197667; x=1797802467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
        b=Ho4/OQ1xTPUQSNSMOdykOBx7h32gY0I+ux1uRothkXUvCoVboZeoH2qSQO+GMdn1N/
         NYn3QnvdxuC/snXEhbNwCS2tdnDTQ7+tAuITuRTNqaW0I4q6ea4PhMJiqZt/3uolgovK
         TxBC0MWuAEiDwV8nv0JDIxuMsGm+El14EaaResbVwGr+FTPUAI9sjjORy2TmwGUWlOVl
         gT8DMXMOQ3wdhJdNgqUct8jW8ckXSgwO1IporTByAtgOVSsD5GVwz8JkKcNwVZPGWPR4
         H0xldZs2mZ5pqFD6bOkioGNBD5rqzgg6BX4l0LIeZJ00idZBhTH+NKerygUY4wpwa5Ka
         0rSA==
X-Forwarded-Encrypted: i=1; AL+hErGiTScxv+WATPsHWveMzO+WnC6vXnexeothOaIZjI/wJSWPDJf5/3wMdrQvgBcw/tBoa86l8MH8oSuk7tlW@vger.kernel.org
X-Gm-Message-State: AB4q+uH7S61Z+AviYEKKTdC7uED24sMLfZ0MdqXXavro8DpNlf3q7Ex6
	bddPONntvdpoBI86GvO2Z5bWOgT36l805cKDBkhF+yqt2KyzLj8+ETY=
X-Gm-Gg: AZFdTZerSf6SkgVGGtV+oeGJyPXxJDrdE5izfLJm8nWKnfo/OUhbtjCx29P/CwfmxKY
	DDbPCwnrkqtHAJVRS5ZaSsO/U7z8tlVQ5CVVCXInSXSEcXwrwKE0DXUCGXsDuwoRnkw1wd5F2Er
	aEANx73TZNnMjMeLqqpLcy7Mu19JzvUCbaBPzVZl1yBSSi8yBl1jQ360SWVDsNpsFeMSgIcQ3+e
	8ldvj0NvZbS13vYIknyoOzFCyBPpLitS97q6XFi+3+EH/h+et9TpwO+1Sr7VABUbo0P9amhVFJW
	6PnqtaT+0fYYhFb0+7cwyahn+vgZWXm8KPoDKrys+JE0XLiPBM+2is4Tbh7xqady3A2HvmJsnj+
	6A5JF1VhVzstBIxRPFiLIAaSus+4P95bewPy4ykaA2sI7UsppToe9HcbTYx417LqE6LmNnaez8R
	G6612sMpWJ5OkM/9OMjG+wRTN/Z6rJ0i4F4B+jZb94cmkmsIaF2L558E/NezHHfT+Ken2szvT8N
	o8f7nUFNN8xaHmxBTe2KrxnCTugrULz4Kb4gD7VLFn4Qw0AvL/6nZ7HFApi9/jRbXOfmdxQeEGV
	T1UFCDbe0dgidHpL33BQ0VGGhttw/DASEMqVp7CWWXjcRyqqBZqhVa69gUb9XyUSnWQXYQJIZhp
	kERVnyDC+gLRPCU45T7y4x2Tvo8uic+cXDUsOHhlQZsIqburUwWjmvug4dQ==
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr371607266b.3.1797197666810;
        Sun, 13 Dec 2026 13:34:26 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:25 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] arm64: dts: qcom: sm6125: Add UART9 node
Date: Sun, 13 Dec 2026 22:34:21 +0100
Message-ID: <20261213213422.81366-2-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213213422.81366-1-majidhhdri@gmail.com>
References: <20261213213422.81366-1-majidhhdri@gmail.com>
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

Add the QUPv3 wrapper 1 SE4 (0x4c90000) GENI UART node and its default
and sleep pin states on GPIOs 10-13 (qup14) for Bluetooth HCI on SM6125.
Use interrupts-extended (as in sm6115.dtsi uart3) so board files can
append the RX GPIO wakeup interrupt without deleting an interrupts
property.

Register, clock, IRQ, and pin muxing match downstream trinket DT (which
dedicates this SE to Bluetooth in its SoC dtsi, so the pin states live
in sm6125.dtsi alongside the I2C/SPI states). Active and sleep pin biases
follow QRB4210 RB2 and QRB2210 RB1, keeping RX pulled high in sleep for
GPIO wakeup.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm6125.dtsi | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index 5f558b54807e..55f44c000e65 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -669,6 +669,66 @@ qup_uart4_default: qup-uart4-default-state {
 				drive-strength = <2>;
 				bias-disable;
 			};
+
+			qup_uart9_default: qup-uart9-default-state {
+				cts-pins {
+					pins = "gpio10";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio11";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				tx-pins {
+					pins = "gpio12";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				rx-pins {
+					pins = "gpio13";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			qup_uart9_sleep: qup-uart9-sleep-state {
+				cts-pins {
+					pins = "gpio10";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio11";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				tx-pins {
+					pins = "gpio12";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				rx-pins {
+					pins = "gpio13";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
 		};
 
 		gcc: clock-controller@1400000 {
@@ -1191,6 +1251,18 @@ spi9: spi@4c90000 {
 				#size-cells = <0>;
 				status = "disabled";
 			};
+
+			uart9: serial@4c90000 {
+				compatible = "qcom,geni-uart";
+				reg = <0x0 0x04c90000 0x0 0x4000>;
+				clocks = <&gcc GCC_QUPV3_WRAP1_S4_CLK>;
+				clock-names = "se";
+				interrupts-extended = <&intc GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>;
+				pinctrl-0 = <&qup_uart9_default>;
+				pinctrl-1 = <&qup_uart9_sleep>;
+				pinctrl-names = "default", "sleep";
+				status = "disabled";
+			};
 		};
 
 		usb3: usb@4ef8800 {
-- 
2.56.1

