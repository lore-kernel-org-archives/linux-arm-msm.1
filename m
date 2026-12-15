Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308855;
	b=IFxn1LYg1nQEjAY/5RRkdSFnjQVKYH328D2BELOWSDZtNdW7O+aIdqAplulXYc5vDycF
	 XAAkStXxNR4mZE1jY/HXe3gsF67XXEAUtZTR09b1AKg73Tgp7+qe0Vxd3+yBfVmPMF4zb
	 wIhf09CyWr1NjVorX5n6d/Ni9Q5zh/EhkdVQsPmry4uT/Az8S8K9HHjCUOU7fOz6CVFPi
	 4jUqSkCq79kSVAJKTkTbOX7SmEM3zNPJ8itqqkdtNYDtueH4fBc3U2q1YHame0NnoMHh6
	 N2oWuv/8NhCHqOzpzGkIjrb26Bb7SAWN5htzbAVFbg4a3nx7eEpSBjux9P/XB3Q5FMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=t9UgvNppK179iIwcEKlWNt4CoqgChQtYVrta952MJfiB3AwItX8ZxzjDy2/OMUU0HtYN
	 XZuGhPDIZ0CumDO6/2vpsYKykx+3d67ZTV8O3jUEGXwZSYdi3Js719JHyhErrdTC0ukwH
	 qtQssft95V2sipn3Ctc9UirKH1ggYL5djf/ku3/IdqgDpb1jqwLmMA0x4Gsr3TWp3YOfe
	 qIBHR9a1GFA+SboZwE0qN5FAwqkH21vEJcL5ZQ3NXQqF0WI7aw/1PJncIpAqJq52OtP4R
	 oy5+DKVN8dRbLom7q34BO/ZYIf/7tGXocOaVvcvXrGIriovTdNc6Y7Yv07yL1Vt7dxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B264606A688
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B264606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso217512f8f.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308853; x=1797913653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=POfd4XRkLKCvl/KQiInrOMfoauJjfdQc6RcKyMhxboNu2wWavvkTsxrC1pSeaC5PsI
         s8w6OtY1WjI+8j4soAyAnaMoOnHVo/v3pNogTirvxEAHhI6KmSZND2ZRY7HBjNsK15Ht
         Jq/YYm4aeI821Xeh04syvV38BQlM40MKppuacCUqjs2k2VOd5oBjTQu6XuaBnB1pzTF+
         VAJDBZasd7b59Eoi7X9/Cr8S8RowhEtgi4a82weeil7PW7vV107c+cCZJiQtapKZwuYB
         yrH6/GoIXtPva/lfddLT8/RFq7Mh/9/FMXDYN68asDeJl9q0wjBRVgBOatXvDmSAkL3T
         m2KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308853; x=1797913653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=19o9XPMJe2l5MBPezqwo4MJJ4mUvx/PZMOkCbZpR1loH4gJMyLSlZuysgC0rXklsjj
         4RgvlCxDUWQmWl+XquIodrS+8RSssANOKaXaE4AtI91z7sVbA4tWV4t6dtcDz4KMSsI0
         c9EuOKSX8TR0PCivIzNWGObU0gmv8zxepKM5rhQD+5NbgA9WPtx85m5Qi76nv710az0C
         MHoKJsB48Gb7G5iVLDNoXa+kmqHDsx5G0IUit3yFzbuYNqnFWTF41Ya9Sz7qqLmtAlPo
         IoS98DV4DFrvxAViAaqlSoM6Rx/Ci2u3MCHac3ZS31TnPQu15XAi5kxwysIrGfY+vjzs
         gaIQ==
X-Gm-Message-State: AB4q+uHKOpyLwBU1Pjm4k2vKWE0hmF9IpUj/P5a0o/i6wvk/cB2F5f6S
	Dl2VV7/Qlr0vZvhsFL+OdMtge8gEpriHos/jMHMSKmt5qvovbqhUQwsChAZrzbdApDs=
X-Gm-Gg: AZFdTZcY+LBY8RkH38ythrnWZLUNqfgcf5ey/hG7s4ycqcCWmEXhIxEyA0ug5hMPaMy
	wFYys3HGpI6ytAuSQH/pzFTVTZCqTjcVarxWk3JUmh3Eh/se9x1mqxMutGlbQUGTV4WBwR4NKWc
	7fO1+jfiiXSRaLuNv3bAsZdZg1+IfRn0xv0IXHyUWOP5ltCIg0XJZN6lWc/V0+Lff95QYZm7d6t
	vE6eto7XZFLJ1uUyYisv+vv3fXOlkDKFzuB+26E4eHSIccM5XSQjc6hyIcnlnkBQSokkOzR7Zov
	V/Z3wP8O5FRuItxdTQ8mRzYsBsixPStgFU7JxEbAT+NRKIfUPpX9jBQOHW3JlQVTfisNtuMcG77
	drsAN3kJeOQJnXqL+iFDMD54M+r03v7FerGUBQSefex4L17G3Xyu6rUw764Rq/F17QJfdH9gWSH
	KP3N/XhL8HZFSN7NLBb+lVF9k82DdpKPbqKl2JL5j8W8S3bexmqQJaspnGnj768GQLBfVh2P0mp
	lC+DzJKbuS9EUEd/ESqikssYASaTLwPnDs+YO6C00UtB/BKINL3BVaANbUCyAhqxtrB2qF8+uVg
	MZJb/iMsUlFvOsc1ltKAP2XiVnLiaXl0fvPp0oG/mC36l0fwVrpruUmhaoN2bo1PUD/ikPN6ZMO
	hxC9dTGkebBF2LSh7J5l2/8k=
X-Received: by 2002:a05:6000:2992:10b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4e559d473admr10344768f8f.33.1797308852542;
        Mon, 14 Dec 2026 20:27:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:31 -0800 (PST)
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
Subject: [PATCH v8 2/6] dt-bindings: display: panel: add LG SW43103
Date: Tue, 15 Dec 2026 05:27:22 +0100
Message-Id: <20261215042726.73674-3-rofikcoga@gmail.com>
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

