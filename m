Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308857;
	b=OOvkQcZbp6WnMFmE0jhru+RLOHLArazaSI6JAS96q0/FaS5OmeJnh1V/UVyw7XvmcJnd
	 57UyjNSHUA3ewdW5CX+kNzWUtb15ZxsK1Ion1ZTPcJgFJd9/X23hAXk5Qbc+78pU7QDj4
	 UkHIVQTdQnfFm2X6ORuFfeYQsUF+wg8h3jdLZ+orv/52KJL9gjIPsn3N6us0oAbVmIH/o
	 JEWolQQ7KOfKr2ipibqBM6PrkWb2R0yC8R/yI3Jg2eyitFI1Ogdz3R3KfYWJQRN/BE+P5
	 BZyCoLopt/HzjsAhrByUpepkD8oheL98OZbUuAdoRExin+5SylyBH+CKy8pJdyQc/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=njsFOdVb4RVse/18vLHdvVSYaHNcw0GZCpZBLyb5HSHY8Gdg8os+hsTjoanZ4BePtkK/
	 EErfmI0rLYRIQyEP7NaCKJyQmvDUDd7Q4/JuzJJ2sBLSVMu+aeO86xdvZA7nL7WSM9sk2
	 xMB+u/ntXS13TiLy8hR5/TGLA6FkkIvv0xbkk5k4BWaGYu1x8g2/anzPrewx9oHqnmwEz
	 Rdk1m/JvgrQzOXaPvnSdstpiOtqLh0YXHlY3bzP9HhtHNGj46S1VEC6Xn1QPUESfMqR+8
	 phuv+pV187Ha53ud7B1HhLIekUtBnl3iXUS301ktEJJ1kB3IlgKI2EsWdmsX/0Ax9rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E434606A688
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E434606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso2916885e9.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308856; x=1797913656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=0zMNJfaEAXc5C0F/TXIo/IY4gbZjDZ0o7FVMpDyhGzqMT36C18cpFHoGGc35ZwxjWh
         ZN+cm3TzVeu1VO5iPg0pFvVs6DFcjUM02fDI9H7j27h0aYXdOMewWfwSZFOn6XKj22nb
         OX/7SMH8QtTp+HPwTEhzgLwlXoUNHkpyt+aim/8gHa8IwEv88MADQi8KSd8ej8fcttzu
         E5pYG/jCkv1ZgGwZazhgLEQYHcxiOwp8a1ql333jJSBtvNTdf/pprXk42CBb/UBTOdfz
         52UprSNWIGtaXDCJsEMZPA61jPZ69m+k6rDvJTTf++WRplk93t0NE8sbj41ncs53Tc8E
         HoZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308856; x=1797913656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=NqIX7/bKuDdjTPu1si+oX6kaQbq0EZwLlIounhmX39wIHeMoD5bJFzV8F8kIdxAHYl
         uCdKD8oCGz4Jbq+72RIkYonScURNyWY0lJoUC7Esg+nJAjJuamtkft+CifM/RRWex6G1
         bdS4NQFdUJcgNyMHPIXRMZf8/rtp5Al5tbAB+g6j2UojOY677454jk4ijFvOrhL9i/pI
         oAhZA7MTXqeDm1bSji6bsbmdjc1SjpecpAYNhpQDseE6mz5l3zD5MBk8BNXgROC7g3Nq
         +7lcM7Jv1oH48Fxe9cGvy6ElkYsHjArmaAQJxXaxZHWcSUXJX+N/8x3/2d1YpEXwEBfz
         t6JA==
X-Gm-Message-State: APuU4Z+rZNN6Wr7IKXUqcYe1KqnXs+ZfpzCl36SnUWeBp52mFQTPcbh+
	bantjH/iHPGEdRiRdzoeYU+cAVYJMCvJm2UT4SxYhuo3QYG9tp1bc/APrE2hu2wSUe0=
X-Gm-Gg: AZFdTZcKvkMXMwglwygwafTfXYiufN/sR28KIM44Qytuo1FclZWjPq5nE7qkQLs2DpG
	0EAOuxVzAW9EukrU0dtLydu2kZBRFmzU2HR+w8R4BqwVBXhxNBtWG72q4Jyp5ws2lXyN5tMR9xL
	RQtb7iUQQIl7C2LGBJ95k6h6jSJRDngHWfWCt4nlNFkIlXsPRkgBVKeW4kpz0dJoNL+A3Vjd4eD
	YQsHB8PjO5mXANwN3B2D9DQrAz7bOIL+Lb/a8CVt54oqw5rTeqtlhWBxVaeZIH+k8CWS93B/Qgp
	rNeuxebfiN1JM2ubu1Py9A2Rjk1yfmxOS+rpze7vlNdpm/AHg01Umzi80e5uY9ww9E18a2JX4aJ
	FsoGZJiRpJCs/WKDFi8jLDHFSLlDibv3T0ifWjFsOjbJVrXkcXa2+RapQ3bcfJdwVFRSn6KTSWu
	sa/OvDgpWM7zOMj4I5G1AHTO7ItjxWT5hlioTz36s38UHfmxAvOTrerm3xCmcE7PrZd1RMlYtud
	bAvzasTcYEOY2cLEA+jtdYyTZhn0cOPppZn6/2MAPOwn+fTkCM0IlMNyfYSEyEwl10CFtoPICY5
	e0dmQHgK08OCEHL4zHO9vOLPRLaHMIGwnA4kHogdOBQzOCkHF8lE+8qbyU4Ji2ZpMG9+12Lff6p
	evrenSWkMJFiA704cmagzglY=
X-Received: by 2002:a05:600c:3e0f:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd8c2eea07mr12285065e9.18.1797308855541;
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v8 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Tue, 15 Dec 2026 05:27:24 +0100
Message-Id: <20261215042726.73674-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

Document the LG SW42902 I2C touchscreen controller, including
its interrupt, reset GPIO, power supplies, and panel touch properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
new file mode 100644
index 0000000000000..e8ef2d325635d
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/lg,sw42902.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW42902 Touchscreen Controller
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The LG SW42902 is an I2C capacitive touchscreen controller used on the
+  LG V60 (timelm).
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: lg,sw42902
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low hardware reset
+
+  vcl-supply:
+    description: 3.3 V power supply
+
+  vdd-supply:
+    description: 1.8 V power supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - vcl-supply
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "lg,sw42902";
+            reg = <0x48>;
+
+            interrupts-extended = <&tlmm 39 IRQ_TYPE_LEVEL_LOW>;
+
+            reset-gpios = <&tlmm 38 GPIO_ACTIVE_LOW>;
+            vcl-supply = <&reg_ts_vcl>;
+            vdd-supply = <&reg_ts_vdd>;
+
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2460>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a7dbaca40de64..b64e3ab9f81e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,12 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW42902 TOUCHSCREEN DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
+
 LG SW43103 PANEL DRIVER
 M:	Abdur Rofik <rofikcoga@gmail.com>
 S:	Maintained
-- 
2.39.5

