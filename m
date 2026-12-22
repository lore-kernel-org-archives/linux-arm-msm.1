Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949947;
	b=yxSeXOIPykv3fawhPUf58+JjeIV93a0wE/DGMHfERGIHYxDe/ti20W97/byZqD2AUhP/
	 3rhJ8tX5xCj+IysPdaug3ZPmhdc5rVjtJmhfKtaIldAxVG0ENCqaUL9oUKMNj15Ujisym
	 L9lszXm1Y4+l9cMN+YGrPx5VyWjCDMlAHgeosyye/DU7mO41lrkWtXtboAwSkcpuYiNnf
	 zB7nGhqzpFxVChNmbGiXqF/rQWwL++2JYO5ihiWNIr1TtRmsDxGztTtUM4HR9oahBFn2v
	 Oeury4LTuVPNB+XStbMKqhNH9VK8dT2Ei8zb+bVTbptB//aSqGotgqOLzdo6+e9JCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
	b=Ot09eWP8+GmvpB1xwq3a+XJSs++X6Kxlyk4p5gpZqa/8JaKHoeL0g/rdx1RGcPt17v3b
	 HcR0RMJgTlQP7ikotuzlxZB9n3HDApJ5zcZ1qwUjoDL9awXnZL5A9qpuxMYrmgaEOsfM6
	 pUMXQXvTv/KmA3gDqgl4PFXM35Se8inZ3srUkE/eI1D1F6IwOG015JPl/vQKLwcHOC3Y7
	 5sSMC+j7AFUftXlpAEcIaf1yBvjQxJx9Eo5gTAkvZkVABHaF3aiZUb6U/1ivGRxEiSTqj
	 JvLtrnx/27q7ggTWzEngYcu16BHllvs/synyw8TQd1S/dws1GZK6KZp3FoXr5WcBaJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="M/Z17pww";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4888C606A6A8
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4888C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M/Z17pww
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so136432866b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949946; x=1798554746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=M/Z17pwwS8DDtzweOrcbPftC+cpi9KltraH3cd7Lrs7jgyHlGTWzgIKT9ZfVRMWXhx
         pVk9t32mLCAWu9ojD0F/1iTQeCALkUk1Ahob+7AGKiuz6kMaXzjXXtxjGYIxrrCccqrt
         TsIPPqyfDLPqkMJitRCdAQdjslUIKIpJCL7ygwW0kFpoy+tj7R8MAw03pDrTpkEDhT2u
         fGdh2WWMEporj98m4lD1ZI0uu6hfUkOjUAdM5yJkrcnM4un08UfqnvwqRw8RZdFGRvmU
         VQZzo8SI+9U90YT0o4lVR8nfwzZi+RaOHzroCUTzsAhn0862jK2Y7clP+U1tsx5Rp7BP
         xWCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949946; x=1798554746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=YCUsaheIo7wxvBVGImCvtc1ohnSjFI/Q9NqyrhI7wzt0lWFxTbmYRKtwtMVhf06pmV
         rpDiZqoB6UAxzbuRDNNYV7KBIUa8xrLoL8lBdBnQpDDXD8x+K3GOC//omrZZ6D0WlG2o
         RgsZvaY1NjQg4rjCid27nheUHOIOWDoFWTHFb1h5fb5O2S/bZZSOTjbKZ2l+Glur6hAd
         t34VTRu+y9XMiD38d0rqXPw/7lz4kCAo3wh6GlHDycTitQBkHRbr9nES6CQZmU3CKaKn
         hJTOdDz+CmduzbjS9F+3v7APdRETWG22zD8XRVoyoXuhJdr9fE0393wD079hkwIVoOp7
         MuYQ==
X-Forwarded-Encrypted: i=1; AL+hErEuB/19JqDJC3J+8nxjqsvoVfh/CkYAAOqSYCw6Gt44epLMZ8f+PGQ4mhGSI0PrEmOHemK5ul0cd7eemF+l@vger.kernel.org
X-Gm-Message-State: AB4q+uHzZTEKcBYoqc784L84U8cFbTu9nK8arSXY466+L4yBskarrDBT
	Ja0Y2nD3/WSU/AuK2MBHkMsjtpWnk/Mc8b3e1N9/ikYKGBiJP+qJHdM5Rb/C9MBsf08=
X-Gm-Gg: AZFdTZeVyBEDR2gehDwQ5PnmODt+G+LDrHbFPXe3sdLZHwqV/JCF914SYI8EMcw1500
	gO/Y11fs4LYVYJ6Ta41utxE8Wt8HxRc+fjUx8y1Xjz22ROKCBANfQdoZUHqbEdvkU62hI+gwsGQ
	twCvQ0bukLCU7UpXK1YqNIQZDsAC5MbCmNhrzYBnRR0/u4kwJUQtOBYkgkKQcDar6doim3+q/Xy
	v8wM+mGteegrl0ma6BVQX/xT0jJQ5TIhgDf/G+620rsTlKAF2DYG6PI/DkeOxmDbN8FE/s81F8v
	ZRQmZkJ90lGy0KpRDYgI3fKpe0J4dr+vNNAUMcQ/ApOocLv6wUm13bzFAJBkK7GyGrz2ctoso9A
	OnkcI/Qt9lwQSZ8rJ3ZbeXjdKjqngyJ5P4NDpsA8O+6eD+jEu4BADxsxrStOswgg3RAUJWRs9Dz
	xapgGcdCmX0Of6jnHi8kddyICdvSUXSOuHwIq34g7bkKmEGaTZq8l9rcXsM5Q4vCP/Sv7h34gWd
	pbADkVdble4+724dUx4quGwsaBgLW3583NvclndUhVMVPdjGZwxkRIR+8ZE8GGNfM86nsIlawgF
	awnkBr2Hc+HRdJvoxn6ROTgoyKAyctYq2H/aG6iuRWFw6H/U83pVjCN1PZOtMNUETt/Joib79Ja
	80a+phaJXaU3IYN50/cbb8y6UhCmH
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr166164866b.44.1797949945676;
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:19 +0100
Subject: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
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
Message-Id: <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=IyYf3RBIUB008JijrECAvqNTttiKCCR64IBkbhSCW7s=;
 b=sNmATVcfZC91lX6iZawW6OECB6P2kPPiluSSucy76K8VSzMuCegN/76njm5LTqozRfomaOJRy
 Wcr7nsc04ADCShcX5jN60FS4TFr+lL1R1ddKLEnorE4YoRFkr4n7Nio
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..34334fcb9896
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
+description:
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

