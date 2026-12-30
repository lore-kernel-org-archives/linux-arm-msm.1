Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639472;
	b=PBhPjK+5QBa2Kc804lMTYZZ3yTS2FN6MRTshJBE/3bxKbxDwmhoU9b/Oc1BcBmeJ4yjo
	 MI/gfLtjWf7AL+MUtp5NWbyMU286UMJMYiekxowoK2z+FumPvX5gIyC+WCxc9oFISfnVX
	 bleaz1+FfsSCj/fpFb8gCTDjzvbp4fehJ/OfKQ0agzgpdjP+NM2x7u0ucLiJ9u1zn4+yQ
	 W975MgNUkiXqgMPNiBrNeklof7i1SM47OYwQluPEkj89Vf+nJ4JmDENhduKUp4m4LuZTl
	 8Ru4LBuir3yXvIxl/G7z/5MRK6iweCluFvLiqBEsrmDc7wYNV96FTaTHlYRvqSCth8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
	b=yWCrNlU+jjc33w/yrVmjC6+7J3nO6QV/qXOV+VgaXgfYsdgWW4FKnX+zQo6XZ8EY3Ubd
	 fs/8AZAon/FC/celZ43r6qQ+1Y/ExfgNWv9IToELvb1PXZuANHOq6BMFbGPPgz/KmO5Aa
	 wBOQvmUNpXJWrPjHnGTa4DWzuxv70b8yycSSitgFmGiQ25SvodXl2bXuPyNLxd2AjFnTJ
	 +gSDyl5C4h6rM2S6UaAQ1bBvGQnWIRJk9nTkkHGvmiJ37pHpeMRr+UEKsAx+eOx0+Bwa7
	 uguxftzhtZTUt7RlSCodnM/g/fT2yT9jZs6dle63KwXzag6tiSbi07fjw58Y8slBmYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E92606A68F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 14:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E92606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso56144475e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639470; x=1799244270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=00Ikxzl3LRa9lrZ36bpd6c3k8qTGLIOMSwR+/fHhdJfXkPALJKakQQu13RnvBqZwOn
         cZdIqzM/kwvmx6zsSXAggzAElgBpQC1GzabQvWYG0M7T6LIfPV6fuCfcukzQVNfC70V7
         W4KLv6j67XtXDuToEOUHt292bWaNsL7lV5xGmravavup5jgEaKsjz5khZwSAPXHz5nqR
         qMvY9TtfQMxcAPcSzmZ426oH/penqTbS43A6sYd4r2r11NkrFkZ2KvTsJBEkDMzxJ5EM
         Uq1fmq9KwGZcizzij1preU2Cv7sRWcCaNTqbfEWvSHaXAnuUh4GTeQk06hZyf0ugGGvh
         Ff4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639470; x=1799244270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=j67l64O7fnMShqcy+VhSywf7wrqlLll5ZGqJ1TAG82r0bvz7c/s6ZT23hG/pcDQv6H
         UdUzqZbwLe4al8/4Vnl1F3guIbAFeiLsPjr4Lk+3xLnweK06t3tGhp2cI2wV10uxeuKO
         gQismbeFiqhnjr1ryUCV7s2WAgkeCOv1K0cgN/0d0Nx2SquxMPiK8EyCKJ9XHxOtpECL
         1iAaBl8MZUuDSJjoedktyI9zKVPadqok4D1oKwIROaop+DK0vzndyvClvPKzSdcVLtWi
         38Dt5MRjiM2H+3cSwQRzWE01M6ilfItXL9g7PvCiPd7Y0+s+cgYr/PmoR8ah/xyDFDli
         bVwQ==
X-Forwarded-Encrypted: i=1; AL+hErFCFfoOGc0AOqBB7aOFw+EM3EbiMcH7y2bEVx7rE9YmBpqdlhf0cLu1HoBepYWfJowadff2SdtBLIA75jYP@vger.kernel.org
X-Gm-Message-State: AB4q+uHdkOeJxLF34EoRDfFeErsIzHYEx6RlReHuj7FGjbNyXGrbtI3G
	2SGuXcjRV8Sn3QNHyV9q3ENjn1nrQT8OGig3KJMq+WBuPe8ROO+R2s0H
X-Gm-Gg: AZFdTZfV6KrQ2SKR07IX0Ps9BAH4EqAws13PJ4GoUnFN/jX/UypKmUCG+ks+/qRStoP
	HdvvrAeybxA/2HOjPvPhPucmrURnYSUoAWo2xzRJ+j9o3HLWFhUXMhMXDmtVFLPC/CjsNKPzk4M
	yemCsV+Dq/fCdXBgv6N0n9oWy+X2KBozZISu+qLVFdix+LFdrsZVpvOroUa/pVKLTwrjgOeuCXY
	/gQq66Yg3EMy7l2RLKo2mMRjv3TNqVvbWe4z3DNfBB73FmC7IRGIOf/0p2sgvDChYn57LSKcZjq
	2zITVpekdGOr/+BE+21S7NlfsqYosKSCpEfteFCty+RonwgyF8ENfVMVltLIvaVyejnRGOU1tOp
	ZuRFyCuhOPbOhs4srtJsxevcsooLerd3wuaUQcheIiTu6j+qkBR/Cgd0n1yXOLM+6QLKMoeoa9S
	oQ1gOtq2z6a7kmPEnNL64cecDrEJ41F9ZxbmctXcpoFvZt2P+5iV7ZPrke0A2nBg7A7kv95czi4
	De75tS3CAQNf1UIGMwEbbXTDUlGwHxmZH9DgrNmj/fzemLeHU6xxW0CV8wlkRj9ksttWiDaDwc+
	QGEgPQfkNNo1mHMwEsHjr6+RWPdMz5pMnhYX6+PxKQ==
X-Received: by 2002:a05:600c:e552:b0:4bd:d2be:c881 with SMTP id 5b1f17b1804b1-4bdd2becdc3mr332898945e9.0.1798639469871;
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Date: Wed, 30 Dec 2026 14:04:05 +0000
Message-ID: <20261230140407.72041-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Add Device Tree bindings for the OmniVision OV13B10 13MP CMOS image sensor.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
new file mode 100644
index 000000000..eb909f6af
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13b10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13B10 Image Sensor
+
+maintainers:
+  - Arec Kao <arec.kao@intel.com>
+
+description: |
+  The OmniVision OV13B10 is a 13 megapixel color CMOS image sensor controlled
+  through an I2C-compatible SCCB bus. It outputs RAW10 Bayer data over a MIPI
+  CSI-2 interface using either two or four data lanes.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov13b10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: External clock (XCLK/MCLK) input, 19.2 MHz.
+
+  clock-frequency:
+    description: Frequency of the external clock in Hz.
+
+  reset-gpios:
+    maxItems: 1
+    description:
+      Reference to the GPIO connected to the active-low XSHUTDOWN/reset pin,
+      if any.
+
+  avdd-supply:
+    description: Analog power supply (2.8 V).
+
+  dvdd-supply:
+    description: Digital core power supply (1.2 V).
+
+  dovdd-supply:
+    description: Digital I/O power supply (1.8 V).
+
+  port:
+    description: MIPI CSI-2 output port.
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            oneOf:
+              - items:
+                  - const: 1
+                  - const: 2
+              - items:
+                  - const: 1
+                  - const: 2
+                  - const: 3
+                  - const: 4
+
+          link-frequencies: true
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/media/video-interface-devices.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera@10 {
+            compatible = "ovti,ov13b10";
+            reg = <0x10>;
+
+            clocks = <&ov13b10_clk>;
+            clock-frequency = <19200000>;
+
+            reset-gpios = <&gpio 93 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&ov13b10_avdd_2v8>;
+            dvdd-supply = <&ov13b10_dvdd_1v2>;
+            dovdd-supply = <&ov13b10_dovdd_1v8>;
+
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+
+            port {
+                ov13b10_ep: endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy1_ep>;
+                };
+            };
+        };
+    };
+...
-- 
2.98.0

