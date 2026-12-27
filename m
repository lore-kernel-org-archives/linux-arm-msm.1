Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346790;
	b=tz+++g34jBJIwXAIh9dFlatWgWtQ4st7OSxKOLpHN/GUtHKiLr+D6MhPoRwy3aTsWxEn
	 G6/WKSGmduIUrqN4oiE7LPXPTgYThYJFx5XPP7/RUqaV2pxi04KfPB0BZgNLsowtn5Rdd
	 /0TyvZYxZr77PaHhMeQV9kem2ICLjJVVltijdrtNSYJKCp9r40oA0mn0ey6X6dvUGe4wN
	 7nmfvKDHKeeldLQY7Kd/W8M8VV49sGXQDaIVumv+tMRLuxMo+i+GRLP/Bw8vFmbngHNom
	 Kr1IOTQgC74CzAekXv8nciPexh3EsBgmKZ1gSU4Hzbj9V/Wl3b3DlAGwQTL+ruVlogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=lFK1mXaym4y/8Vp5Gyrpr4BOkQ75eT1NiHFGOb32DVkAXG8oahhbvOPp5sdW+Nla3Z53
	 cvDl3oJEguvvhIxkNOmv4rnAYJQV2SsgOHaier+Cg/A44F47wUz03CPp8zB+wSFLtL7gS
	 4VdrMMRIjbZ8kUf22ncSefVsAYxiRHpkX9Np6eqCnrwHztw+iGUlQmK9zwe2T3RoZ8W69
	 55+7fM4DBSwvy3jBDbUg9vqz82vbnHpUmbXMfK4CfnzanpPwtFHXSXrnUND6U6OXjj0tt
	 D3BBkCXdABm4IBtkfI9FxnwnIqCJLeNakqtWmDvmTeqeZamtolV8NkDqZvoXhq7yYpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91767606A326
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91767606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so611606f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346788; x=1798951588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=vyDKn3vOoXZnVM8ohlAQrZYNAuVpNvLhfPbklcLtz4nIKjjFc8LcmqibVKakeDf7jg
         MF2leCleFlG197JklAtBGFXIpy7kZkurLLkBVpwUNJrEJGvLtYeTo7YfNrtTrUSAotMJ
         m0KMIOvuJH707t1QZhwu5ziU/d9sFq0YRzCqCO76slOySJNSAV4uv01ocFvP1useaY2M
         MNAyYklMQQmhDpNfgItDWPWJIyVwKyW4G/v3DzrHMxAb70gLGK4JeTXrLd/1ZjNimbAR
         1q5jBHy2c3UjD6iXGCllxK3agSEn3pbng/XGwTGOGb9G/pVFu0HTULnGRgZ8qaxy6b6/
         VrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346788; x=1798951588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=POh9ZQa6rO4eiMyW0vGQAquA+TKceZSSSMYeGPAYv0xGXJch8uCjJewMmH0JwmQTZC
         vxMexLRe4TAYFm3KaRrUQT3h8PWkxOOKehed2hvP+cJ9Lem3/UWYwCXNNSGxJR3hBgjt
         Y306Ae6ivKpf2mRBW8k44ok5eAKQMLqHHc4jrI1IbkNGwrAD9AvdS128SeG+tGQkAle2
         1kTyVQekZgSwR+uB/Vm81P4cacqkrZxj3nIkrIpwBhMcS8Na7ga6UeBtzC+WgtacYI3v
         zezWjeO6aQEFxCdN/UVHWTkcHranqAl3c22HuC2/zyu+BaRh9RfC44eXSZK/T7qjw7ff
         Fm9g==
X-Gm-Message-State: AB4q+uE99EAwYAS8pSTMgHC11G+wTzHGj1Dtyhd1Ay0KIk5qK8IZ8bLI
	IsFXLa2Mjft/MQHqsKu7VosF7Mo4eZ9Jprlnd+VAfRd1iy8JtMT+JL8dlHvD8Y2O
X-Gm-Gg: AZFdTZeMvHXyC64Uvj8OQFBm24/x996caoMIAdQZvnYMBmL1vZ/EqUBbCdI6fmYcBoS
	QB6BK4KKFoXgxEaqlr+VBuT904u49vE3YO60Sqq7ifyKOnivgjgtY5xVVvVG28gKZqOnYt9eliB
	w+EnWeHvqASeUTEeXmw3c8cP8O1Zr9xtJG+ulh5T12v03cOicGE7aqnV5nl2LxtYWmOZu5iNI6F
	zAYyoM7RM65uif6vseNVvpTOctalLqooGkkRiIwfJz1yrBeJ8EeRRFcfDTwucR1z0w7oyzhDdtW
	qe1AMrsxsNal0SuUYPWeryhDy1cZ+pqHYWNLj+xJFQKLxugvuBnMdjTGGgZc/XhsJ/1eF/Mut4p
	9YwLWKAoZK8N+HW+OS46LmdQjQBqKOnkIlgbz6dZhvDvhTKywoB7OqI1TLjvZdQoRGaUfjaUrOX
	7j6D65t1CINE59TP5uWgE6ek+IepP1xC9guLwRFDYK9ZZUZelT2duS3iHq+LlgTPY9FpAK/Y3Tw
	tQoWGTSt7qSbLqFxy+BilDsVXhTNI+0jRfCpSHmvhVWWP2y4N3pZsDEUnBsOPONSG6nMB0Wq2e0
	MJhHWl48/nEBY8KU7cJ0hx/k8bTIYLE/sV8kF6ne+EIzcg/a1f26kl/RXfr1h4asLfoEzGEP15H
	nGfyqj2LeoXieZ0y0aRclNPWbhFM8zztdoDz/+U+xsW7z
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr8262589f8f.8.1798346787987;
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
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
Subject: [PATCH v9 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 05:46:18 +0100
Message-Id: <20261227044623.20952-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

