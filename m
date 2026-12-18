Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611996;
	b=T0Ngvja+72JX8iYIhXWrFH++KxBtR7tz0h89515eIvWnAtPtu11il9mtJiLiUDE31ggS
	 zgcaZ/nsNFKGUmHzRnxTJD9unm1ASHpkfKWKVP+R6kCh2UGRiwJl3rmY0DPk9RJ5F5DB1
	 WBXorDLxsEccboSU8WN9Kd98vtfrznX3Q2QwxGRHi8j1fUueouQY6mbdSMhQIfrbWoALB
	 gGRK4U0aF5aJAzCc1z9UAxxbGo4oJB4PrL/A2BhmCk1PX+SJ2cbJdBwYhXYsJ2bTyi5fO
	 NPwkKzPNOCz03RkBZoF7FqVJQxJPwFACbU2WSWf+Du11lHAG4WTMkqWuBZOL/VpqhBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
	b=hsvAIhe1P64ENVDwsGVQkeS0hd7i7ipPETmBhTzkESsHm7F37/ycredkKnBDZG3u3KwI
	 /FX7euqKYERqOZITddWdzmsyhn4WMm02IbCIGTzrXK0XEjocCohaEM1JeE61sRzDDv58t
	 FdNSAAMNx2pX9B1HKNDU5lv9KxTFpmqqWzllGlnQNyLaFk3mVd4EZMXDK6fqCXKhtTKqS
	 Ex9bwfOW3I/IqPXNRbje30uCASupcX8Z8VMWvsEf2fV24HDN5ellG958cIeKuAq26w/xE
	 mtOL+BqKtBYdHcE9gpS4sS7tmkNxvQyZHVFP2YZoD+4R2Y1kbwiwAsoaVn2I0iOB5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=v5mkOZhF;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FC2606A6BC
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FC2606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=v5mkOZhF
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so324089266b.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611994; x=1798216794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=v5mkOZhFEtGzhzyYSZFEI+pcpPf+oGxej+QTJwyPOXDQaxAa9bMLV3u6WjgOTt1PnL
         0Tc729jVheHlPo5jn+FXN6fQnT2/d0oDo8CB74y/vIDXzoVfGRNlqvemYu7T26qI8waJ
         kMWfDkICdeDizIwB8IvMCsZupwBJ+7DxE3xZ9eXOaZzqH7vh5+EGk7A3hQRZH5wwhVLV
         /9W1YqBPUqEpvrFR37yM2weao2TVw9FiEZ0YnWv3SqTpW6Gohc5LgtjN/s79JZ1zSs7Q
         9kG+m55sZsGoKNlStMjaxXVxbBAXJT095EwEp6SKTalBkRT8sDnZetPf++Lu/G8hNggq
         DWqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611994; x=1798216794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=NVuu92f7LOGLGWM/KNTkI2s5YvLly7wk2MoqdkFcxHTlHG+T5JHKnRLJVS6GwtP5VI
         +NExKbMfsRd/XPSMohk8GJMMAMPewyt5fYc7f4wJXTYrIPT5VRyUvWphi8LZBBM3SfOg
         jN6RHHF+bu7UzMKul7qeGz0bx9oHvDNyu1Prc1b5GEtfwgwA54IjhzvxEb2vZMOSzrCP
         xBrEiy1bz3i9wXrrRvM4pQpVNWZqVRFt/3YSqVltcXt9QKZlIx5bByarHIe9NIAdabe8
         OlTpHhNRhLodQhA7AZuXkQD4eOqzY0tXNXKIwjMiAdiBRU8/8R+SDhXUucGAJTBFGSEF
         Ndzg==
X-Forwarded-Encrypted: i=1; AL+hErG1ek6Qk1JODbxjIpZXaq0SLB5qMAl2HTihEslnAhGPjo8jPPXXAz3Je8fgwH5ua42zh5rdYH43pemSmSOo@vger.kernel.org
X-Gm-Message-State: AB4q+uFyPAQINtiv/rh47rKYvCoudf3GYV6MBjSeo1P6hBsTkqWk90dU
	4JKSMYZCYdZawUJqBpvc0qgVmOEDDoUoDepFuhR7T+rZGWHO01L9cgunfqcYRFqooDA=
X-Gm-Gg: AZFdTZf61yM52XjTMEtd4A/0FPJSttkRGK933u7IJ8Gi3kDTpwz3SujDrAdgCrln1RK
	2I5sUkrmea5NBSG3Dx/ad0MkTftG+BcgVXJQiXS4dcRz8lgOH28O/BNz58OTy5ljHn/SrewaOcL
	RMmWgfHYnQBJIbCF8CLS/OvRi65gafv5+SKTpzKdTIVtz/qXVsSOl3+E6Zf8plOsrcfuNazzZ2H
	gQiaYP9rUVaDeL/fm+PqbmvUW/OM5l9g7Qdm5X6376JcL5zUsIM2GNVoWmNXBxZ0GK+krCULeZB
	188wDsGHrUaNFa5QQ2psLtOs/dqEbJm2dQ/U1+DL5uA1tdbdyqyC9zMgyNTmmkDmcrHpUvOkcyC
	SBN+fIQUKl5LdmcP5pzdfAXp9mOD3nacVHGPJtCRnqj5TLDTkqg/BpNI7FlnH4ev15yAV487dc/
	uXKxrCkUmzOfHhvAUW26UUdkBnRi0NR8CfCUpbt82atXws5bG9uuarE3Kf8DtwSTRpdXjtZRqiC
	m20C0FargXbUAC61PdJsGaDyMhnaFUpK58wP0IE5RiEOthtCx/rrcQrJWDmrEvGqe3H946+lVLl
	cL0GUSHlVNPUdu59HfMMw4cnQ5bwh8Ih66GbdtYf7zXRyA7b60Sg89Oy/f2ubYlmRnWGoikqzcv
	2aQ6p9D2dh6Nl6UseVqCRVlOxCHN8
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c56a3525c4cmr431805366b.12.1797611994077;
        Fri, 18 Dec 2026 08:39:54 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:42 +0100
Subject: [PATCH 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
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
Message-Id: <20261218-px8618-v1-4-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3412;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=k5q4C5GgfGy3u0XK5u/jvQXRUBTtl7HuIvKZKDvQO0E=;
 b=+rndeqWwyELJtpafv6MUNDW62r3KEEVJUmIvYav4Y7OZvJYaKzLtxKnMw4sUyPUFiNhMFfwf9
 89bR6Eq48h6DVPFytaSBgBRAgWDhoo2R21GgQhLAuey5rXejU1P7lw7
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..bb7616943cc0
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Pixelworks PX8618 DSI bridge
+
+maintainers:
+  - Luca Weiss <luca.weiss@fairphone.com>
+
+description: |
+  The PX8618 is an IC that sits between the SoC and the panel to provide
+  adaptive tone and brightness, color accuracy and HDR upscaling.
+
+properties:
+  compatible:
+    enum:
+      - pixelworks,px8618
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Clock connected to XIN pin.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to active low RESET pin.
+
+  wakeup-gpios:
+    maxItems: 1
+    description: GPIO connected to active high WAKEUP pin.
+
+  ready-gpios:
+    maxItems: 1
+    description: GPIO connected to active high READY pin.
+
+  vdd-supply:
+    description: Regulator for 1.8V power.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI input port
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI output port
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - wakeup-gpios
+  - ready-gpios
+  - vdd-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@26 {
+            compatible = "pixelworks,px8618";
+            reg = <0x26>;
+
+            clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clock-rates = <19200000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+            vdd-supply = <&vreg_px8618_1p8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi0_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    endpoint {
+                        remote-endpoint = <&panel_in>;
+                    };
+                };
+            };
+        };
+    };
+
+...

-- 
2.56.1

