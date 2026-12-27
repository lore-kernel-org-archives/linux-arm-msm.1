Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355751;
	b=W+bvT1FfrJmm2Q4WxJewF0l+VctfEUJ4A5i/P2ZDz5joROj0i9f95597HVuC3enKGowF
	 yA1VT9wXajJM6zhWrvwbbQPw8oxRk06jU5D12o4+mAA/0mngbGIOn9CcFh86GIA2fib6Z
	 r0Bk8J1JpgOmAv0o3w9jlBV2MptdJCkbZjQFvVYblTd8DNvul44JHf7UpXeDSnhUJxamy
	 rrRQ92qu7/uhDimOJxFaNpYiOp+tgN3dVBECv9IhaapzknB15wqTBFNZeXhW7TpDdvIvt
	 EnOFMaYms9vgVJPwoDlmIL4oeHlBaKYZVMJOV3MLzLjc2bUJ3qzrbdLvrVuSj/2NPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=TiJ9XkH0eAjMT54Pa68IZNBTff0lJ7OYywCp2OgygEMAm6sEmBRj6tLxnLfW3ZtoN9lR
	 kKPAbrxWr07QtMKmBnIU9AlGEbKadlFqPAiMOEz2M3aZWNcuBERTgfPEXZXQpHfkUxdvR
	 8hrGb5wuNd9mRZoPc5i4nIJxYGqzFqCh3kySpK7GjVInn0EhTX6WxovQiUrKaG+Gg+/X7
	 04Zbu6yzE3de1N+Qy78IMs5hW9/qHi8/1RVSpHJh/ZGXJ+BBmlvut0CUM1BziaowTErs5
	 soGLLBqKN5aF8CfsWvXZ8KweCaCvyvm9NZZhMLd36IYIZbF1oXZBzsmgRFjUtpdotFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EF6606A68D
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 07:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EF6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so29379355e9.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 23:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355749; x=1798960549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=lch004ESHOk1IRZHRgEpX+CME1y0aGz91k5Se6soph+sGTtmzRVvLU1B6Gdatk24KN
         SP1DKC79oQVaoJBZWc7WePe+lUmNC9jEgyG4Amw1PzlXZPm7BJeUAedEG8Rn+zKLCPf8
         +ndogKsRkdUiKtdK/GCO+MRDI9Kjb0haTht4+9pQPz48UQH+SiCJPB/Ebx1VzpybNb9e
         153EidGttL9KStdnkBXLbDgZxU5hRki047diSa7Mzoi1PtOA3rxnjAJQvw/d2bYmR/eC
         tcK6yZzs1DY+y6AsgM7Vd8P7w+rV5/jpgtKFYvVrgYqnyUgjreYJvcRapTlF/NRz8s2C
         iYSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355749; x=1798960549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=mlSo7ZwAWJwtlHE/awB5Xw1Fxl2vpnP066rOtpUAHUumjULi2uTLMFzMsDxsvam0iP
         gU6ljHy7njS08KNgKhEDKkjjIuoQKaxVoZEPi0fKgam0pmOuBZbvIRRbuHYmh48IbNC2
         Tb5RYqIx8U6kxPQypiPxzC+4DmeVpw5ce3MlwyIRLHVxDG/2YVthHQkOAtML0+FHkFpR
         P7Z3rdNLp4Lz1cdrJPW2UV8cv/ltrlJkT01G7seEaJqxNcN8RU8Dd2Ww48RH7bw/IOOd
         NBQGsHKHQuspLaeDr+kJD2wWBciy0M3P6a5d9CXBp36Kd5vMudkal7reuPbF5KJGoErH
         ZzLA==
X-Gm-Message-State: AB4q+uGkOrdJYzfnqT+vdjXEiK5MPrQtbUHCd0ehhN3Yas2SjfOH5Z7q
	pCCrq1+LFT1yINK/9qqcPjme0tgp3JeOVtlB7iz9iJNY0iM48+Uhj7ZDOWnhyNq9
X-Gm-Gg: AZFdTZcwJ5G56pA5esy8eYBCsxFENu2T6DfF+2n6nxr01y9mk5HngkLej46TQUC3xcn
	jiAFQ7NRIbzFqrCBEyJrOFLfzUtwHja4+i5RSS/f0VI+VQqreq/Otgh1e1yBMRw0m54s0K0q2BH
	lOo97104nVJvaDMfeRtYPfrtryuVoFrfPAXuq3CzBpGEFjejdzys3r09iECO+uiALitBj3NbcA3
	SRzY7UrnBiAEzvQksm+unPYqZNd4+k9klHnIsZXML46th6RKZBEDKnkFcro5pw/1KB0XBIkz01A
	rZoJu/+Q1O54FWFHI9mg2VK7FrIBxzDxHgK8uwGQo+/5gHLNw/5VxwPah8jFNXjrRmdea6EyFYp
	G2QUIq2zgPIMO5WvO+gKFe9qTeCp1HJDG9RYWw2DW0K4+kct+IQv+2MC91V/oGGzJijxwgH7aN6
	F+PBujnsE2UTgud98KsWAadzPcEJgS5tg9mcaGc3Rlt8O/UYAImjiLIXXWptBPIP+vcoYYzMTr6
	TLXsk4shE73d1gwdnuGLYO/cT7eLshLDcxDxefoI00/XYvKSN9xgRX4wjzyca8z6p+P1Y74W4Hl
	//DS+P2+PSAhbcDbNCFxjf/VOE1hqqbxB8IwX6+3Wh1lPQYtCBsVODSggBgW/kqwcY0FOb8YUB9
	FvhX7Cr8lYP7Wgwtw5WVyB2jxsXGkU8+plc4HSEySx8Ha
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr267157965e9.34.1798355749130;
        Sat, 26 Dec 2026 23:15:49 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 08:15:39 +0100
Message-Id: <20261227071544.11513-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

