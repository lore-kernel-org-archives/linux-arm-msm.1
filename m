Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046694;
	b=Ur95kMzIOGZLz6+BH9zXR+lRM4osAp+fD981pCEn3odEaW75TkhXoToudlhWqyoE5cKi
	 9/+Z/Bkte1IsQ6tUt5hPES7fUR9uQx7PSgnKjAqKmJQIonut6VCpT5EjRHr99x4T3puPR
	 gBCCKNGbTnOwLGWPCJSfC7fa8/WidOUF3+4rlzJvV0U98zrRU0rO20yJiCsk6mUuzvwES
	 V1MHUKy5/ncth/vXylBkA4UoAlX9T70Uhl5cfNx4uSOm7GkWHMx06M99ECFg54bvXG+mn
	 R4QsHpw4mVlUEm+ZfPnZHnPFkbiCWneReiCdnUuAx9wH/giIOfeZhyld9W+J7VpXBiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=1MUvN/tWMNEmP6B7cgNZhbWJznifvdKw24CREnbazearwyOXcoHyjen/Y2AryBazJon7
	 f9dTCWyQLnTzZ2wRsGo8VTeHcAojW54qfPWlK0tyQasWLgjXyo56sxHL8/LbOYjqWLuPR
	 2+tRLNfF8d4ISxIrEiLXwfspLjVbN3yTu03y92ZHxBweffGltothT0OSro3YO+Ck8Xcso
	 cl+KfZZDHMNV+p5Ans7SvMfWG3KveoL99NCHIWn11nzknOKX6xZ2ug9bjeQLiYz69tzNg
	 wnGjxpWXm9R/D7l8WLaI7bN8gf8Prn8PKHuAdytNzqEvFIgS4GK2KQpK2hE+Tt4vghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3662606A69A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3662606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso12029815e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046692; x=1797651492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=uROUsi91cp3qUP4lQTF28Hz7Lc1IMjH03czO8ioO5uectJ1TLWlv0jolamXCN5x8JU
         41ct7g4toXo7AWtMO4K6lbnt5Taj0QZrVjM+4IlBOVEG6haPZOGs2NuqA15l0CtEBI5n
         DYV2/AtWNJawO2o/NxjBWgy3C0hCO+6q7egKHgKeIk2riB2CSJSIHCZWBks4Hnj75SAW
         qR77jqrgeAveuBQSxoQ4C5W2w8PFAeqMyuSKT9oSbCINp2LVmc4bnNvbsfhGxSQVQLEc
         jwN483e8hGkXsg13LeoMlvbb+egCXMlZ6FAuyFDoJaOqacwYvSWtd0KrWKEQSVqa8WZn
         jJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046692; x=1797651492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=PMk1TGH+fPkY+O743Rku/POcn2sYPfToBfZJD/kqSzEtpbwdd6UM+3bXWPZRFqDq3b
         hJHvY/+LjK68sODo5+Mn5gmheTQcpJnAxFd7pniuzR+qIIiUZe9r4/w2y1VGE04CBqWA
         jOqVFlN379Ecd7iY/Aobpk/K3E8Q9NAIC8bo8eJpbahPf3+bWRmyL/IRtZCKIzylWyUx
         BmFEPEcmzCKyX7EMonxcuZPYssj5RajKTAJSN8dIoDvhw5GnfD+lp5dSlWGhVSks1Ysm
         0RNjjlFI6zkJ7xdLLumZbZxZZQcLH2BBU35ffV5Z6TaaPW1ue86ScqVVDnEJxKt9c6bK
         OnAg==
X-Gm-Message-State: APuU4Z/j/hyiAWxZygOgx8PVVTXvfSaeOnDWkF3CGlpInAtvyqkgyJ3B
	tfb4q/aoRgE2YQG8thk9jl7dgxUVMueo0qYDsHMzBZ40ficClliF6gikCBl8FXP7
X-Gm-Gg: AZFdTZeohap9z1yd66rhGaerF2R3QUved6K1KrFjc1LmalRZ7sqHZujtYVsN8RA7KaM
	YdCXCZRkYzZzG6UDjYTEPGNwSb3B7GtgZESzLkRC+8sAJpQIfxMEP1tNVRRE0VRrFstdRqu6cXW
	HsxEC4EDt1YJkHhoTMeLt4Gy1OKltKCka/QkkEMBM7+d61XZGBxAG+JpGiujKLa0Lhl1CjKzuzU
	E/lNHnHoUs32zp7i1uo9nGBfhzzASCFhIlVtYSGpl4GlTOPcyUxSkMM2ZckwdFd5CKCCCHkmGDu
	M9a0AEGnX/Dk/6I7d0yHZWoq98JjA10qPPXDBfYMI/PDQiyvXENPQRmTM9Sk4O/VNI2YazWek+m
	2xI5OlHCacLWGEbaeI8OJRaGjEacjpn0xJS8DYGDweHvy11lkg7ZyzzkwPqYs8UqbPGVpj5Isop
	wJle9IztfHRR8bqiilhaYNEZWRf29o3YAByn9T1TLi8j+COoVV8shXt1/ktEjqvW9c/BhQmI+0K
	ypUDa0UbIfHgQTz8tGokV41PMhaOd8c8jIK5Pe4d2OmjxxEz1jwQPhmAfphNwRhtm5xCK18kz6A
	GUSt6yedX/sG/I2A1BOahqW/OQ3jGBzCTPbn1DsPys2an3de8NbyJpezIlJliV+HsHlZzTlbCR1
	d5FS32OAYy5rRwtvj1HSTbFxGrA==
X-Received: by 2002:a05:600c:468a:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bc34d8c542mr5698795e9.29.1797046692411;
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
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
Subject: [PATCH v7 2/6] dt-bindings: display: panel: add LG SW43103
Date: Sat, 12 Dec 2026 04:38:03 +0100
Message-Id: <20261212033807.32422-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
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

