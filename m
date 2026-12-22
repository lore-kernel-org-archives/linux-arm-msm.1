Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967117;
	b=SZJdTJdDSWRUsPxCe2M3bzojUd2i+Z6Pepl/TFE2b8Y3FNFZB4jlabNiq/inJg2KX4Is
	 LY0r+2KJ4jAx6RAzpmwm4FkYdOvxMttw8EADByTBK8jLoyYtzGEFHpg8ZwE0SFkQjBBXi
	 FHam1A2g289MVpaHMCz9/OqiOCxE0oD5l8nzAo6/Pya5cS6LpUUghjWdmec52ETC88oyS
	 TMdQruTCl+ZGiZxHSTgdxwY7EDBoP/0hb0Oqi2gAqSOEi1wIGVPWdBfB6M1MK9Tu6yOe7
	 P7X1EoqBBWBJs3XjE5+rkonVvsuCzMjVb2wQcUcYUyBce2aslylb+RngmpBCM3UcEmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hgrqLBzM05gfsJG04QlJaMZgglU0k56oZd3w5Q5ovpY=;
	b=QARkQYzZ/DjU9hJrd8pXp9p9hiLkkkriILkMlq7XB/5NymbPf5BC/17+ozFqWkBE+yPz
	 HFGWOs70tnRJrZHI1EGzeJoK8ati0ayHYXaQx6QpJa/ORt1GIjeqwveNASjFzfXIroSeT
	 BkkrevmGaOqHZZRK8LRhx44CBA2ITmJrFd4dUtK6O8zJ15ydMNghlDU9ZJR0/gXVKfh1i
	 pWlu6DzXPr9ILaCgXRH3kqLFP3BsQoOOye+fHSjNPMyjD8Mbu7y2ak8UgNEPU1FYG7UNt
	 mJTdTwJfLnPez8ZzqVL12Kf4orwj7GyR0c3AI2XpUrhAvUFGSpJ7Oa3UWM9oNEwHv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp01xDvO;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC40606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC40606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp01xDvO
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6509835e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967115; x=1798571915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgrqLBzM05gfsJG04QlJaMZgglU0k56oZd3w5Q5ovpY=;
        b=jp01xDvOTSBwrk8/R0dwFqUgJxGRMoS5PRvx4RBOBdooj2lR/tItVvzgBSvcFfHGC1
         VKihbcPbJ5HdWsP1LoiL959p6sUkmD5MnWKexpDaOQ1JyIoTOOnrE7jkgknNm9CXxGPc
         q7vfsM2rGSvpQwBlErN+QMKSWtEPieNsmmj33jO4xtmGA9OHKKIukLO7v80td8U7ll/p
         RtU2PPkdOK4tSMXYoTpbnCS6d5NXLedGYD2XQJOOPi6AkC4B7N3WcMhGV+kTNK+Uftin
         lyRpdyUAYaSfwLhh9K/+CMO199dC7j4y7KxV438zJWJLZ22fjmaWlE9E92hpn8bFAugz
         Qajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967115; x=1798571915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hgrqLBzM05gfsJG04QlJaMZgglU0k56oZd3w5Q5ovpY=;
        b=oBb7axlXN6wVNKuI7IyHc/AagH9tUcpZ7/OOi2U4oeyNJNeWnK1k45vPr9sY3NdsPz
         PcfvsTbrBxZwzAziMs/OF1sXuy3DZy2FLctK+t1Rf4fEIwSWLtDdJb+gt4QBj+tmlQZH
         iitG8ijzlRSeS7PjDQtJ7wFgOARl3mhDFarVJ/DkGv5XGDUYg1ycX803VanNPXU1Xw38
         Yl+kqX/VMsoFMtI8xWOKvXbeAVHI+w1iCPzPKj8mdKEZdSjtToUMWH04XbvvSrktSGgL
         p1VowH0AsZQhws1fhKTtRvAFgLT/PTb21u0satrYD1giKqb+Bb+GiOIhL1ZQIiifxaow
         Na2w==
X-Forwarded-Encrypted: i=1; AL+hErFmsE0zyCR04eNWbZnr6ngT8CQa8HbDC5Y6b45kDKNIyO/J8xi+kxpzkf+Z6KdOsVyj9NJvGX29KKGoRB0G@vger.kernel.org
X-Gm-Message-State: AB4q+uGrTTbYI4pSrT4CfVOTXHhR+clErEudw9bBUuODzxK59EELPkiH
	EkWfcfayTG8XFmCmgmcMnyIs9TQqNtcHyPin1Vaj++TNDErd/N4U+KUH
X-Gm-Gg: AZFdTZdXaQl69JFuPjo1W7XP73qJ3tmvLGJSQeufbtiAweIMS2zG2vDVPoRPjh5lT9w
	/y+vtAYSYx29XMO7OnBaFnjxtcjq6sfni+X6ICifuvN9HpLEjEaFl8MWenOmMiuRjGzNafKlo+Z
	xcoRLRjAtHqfii2KxcNC2D7CaghnEQyc1SqsSndxjUc3JG8AdSIExnY0gJbq57GghHQypKttkdZ
	1dp0PjoUHAAbzrmnwPAdpaKT2Y/KDizCKe+z1cMfzHxiO+n5YkuEKQ9L5cVxsAWMruTRuDDjOFs
	1zfLs2X1EkOmMj++JTgr0EurBQuezCEtKUmTnq0wANmaaU+U03jJ4bLrOzG4wZB4jakBSEVIveF
	4Azgzc6JAODS3r+rr0WsP5eJ0PMLvRNP9H24Bsyvod9uRM0saWS4VxiG+o2WxRsFo466Vxy1yMR
	5JR2NFBcTdzMyxRzmH43lfyvNmaRF02JSIEX63vdiCKCv2S0i2U2nz0VTjG3CJFgyXlbI936gPp
	liuaY+eN6krsyrJhhtHLn8pftTPHQqiCNognzzRV3XgTfyvaaw09Mspdq0z4SWF2AMgL5mlGfJf
	YaqlXqWLkvrzVclNhMF7gjCQFBNFy1Z+GfLz1uwvpWAK/WsB7ji37PjgGxOxUhx6b2GFlBZYzzl
	rVShwdAVk4/VuTvRk88EVBPpC80cBHBLFLJvorhpfvWQVqpG4xQUUIzAZWL9f4Z1pHtDfS58/NY
	0ZhcwCxyGvg6IjH4lzdahBnxjYFqYHTE4O3ORsk0pQysF+rRUiQFcV
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id 5b1f17b1804b1-4bdd6324795mr6159065e9.14.1797967115004;
        Tue, 22 Dec 2026 11:18:35 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:34 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v2 1/6] dt-bindings: power: document Qualcomm CPRv4
Date: Tue, 22 Dec 2026 20:17:04 +0100
Message-ID: <20261222191825.1086039-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

Document the Qualcomm CPRv4 voltage controller and APSS power domain.
Describe the IPQ8074 calibration fuses, including the speed bin and fusing
revision, and the APCS array power mux control. Describe the optional TCSR
register that reports the firmware-selected CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..953dd75fd265
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/avs/qcom,cpr4.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Core Power Reduction v4 (CPRv4) voltage controller
+
+description:
+  Qualcomm CPRv4 controllers measure ring oscillators in a voltage domain
+  and adjust the supply within limits derived from SoC fuses. The IPQ8074 APSS controller
+  provides one power domain for CPU performance states.
+
+maintainers:
+  - Robert Marko <robimarko@gmail.com>
+
+properties:
+  compatible:
+    const: qcom,ipq8074-cpr4
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  vdd-supply: true
+
+  qcom,apm-ctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: APCS global block containing the APSS array power mux
+
+  qcom,cpr-mode:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the TCSR block
+          - description: offset of the register with the CPR mode
+    description:
+      Register in which the boot firmware leaves the CPR mode of each
+      controller. The APSS mode is stored in bits 9:8. Mode 1
+      disables CPR (reference voltages, open loop), mode 2
+      selects open loop on the fused voltages, 3 closed loop; 0 leaves the
+      choice to the operating system.
+
+  '#power-domain-cells':
+    const: 1
+
+  operating-points-v2: true
+
+  nvmem-cells:
+    items:
+      - description: Fuse corner 1 ring oscillator
+      - description: Fuse corner 1 initial voltage
+      - description: Fuse corner 1 target quotient
+      - description: Fuse corner 2 ring oscillator
+      - description: Fuse corner 2 initial voltage
+      - description: Fuse corner 2 target quotient
+      - description: Fuse corner 2 quotient offset
+      - description: Fuse corner 3 ring oscillator
+      - description: Fuse corner 3 initial voltage
+      - description: Fuse corner 3 target quotient
+      - description: Fuse corner 3 quotient offset
+      - description: Fuse corner 4 ring oscillator
+      - description: Fuse corner 4 initial voltage
+      - description: Fuse corner 4 target quotient
+      - description: Fuse corner 4 quotient offset
+      - description: CPU speed bin
+      - description: CPR fusing revision
+
+  nvmem-cell-names:
+    items:
+      - const: cpr0_ring_osc1
+      - const: cpr0_init_voltage1
+      - const: cpr0_quotient1
+      - const: cpr0_ring_osc2
+      - const: cpr0_init_voltage2
+      - const: cpr0_quotient2
+      - const: cpr0_quotient_offset2
+      - const: cpr0_ring_osc3
+      - const: cpr0_init_voltage3
+      - const: cpr0_quotient3
+      - const: cpr0_quotient_offset3
+      - const: cpr0_ring_osc4
+      - const: cpr0_init_voltage4
+      - const: cpr0_quotient4
+      - const: cpr0_quotient_offset4
+      - const: speedbin
+      - const: fusing-revision
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - vdd-supply
+  - qcom,apm-ctrl
+  - '#power-domain-cells'
+  - operating-points-v2
+  - nvmem-cells
+  - nvmem-cell-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    power-controller@b018000 {
+        compatible = "qcom,ipq8074-cpr4";
+        reg = <0x0b018000 0x4000>;
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&xo>;
+        vdd-supply = <&s3>;
+        qcom,apm-ctrl = <&apcs_glb>;
+        qcom,cpr-mode = <&tcsr 0x6008>;
+        #power-domain-cells = <1>;
+        operating-points-v2 = <&cpr_opp_table>;
+        nvmem-cells = <&cpr_efuse_ro_sel0>,
+                      <&cpr_efuse_init_voltage0>,
+                      <&cpr_efuse_quot0>,
+                      <&cpr_efuse_ro_sel1>,
+                      <&cpr_efuse_init_voltage1>,
+                      <&cpr_efuse_quot1>,
+                      <&cpr_efuse_quot1_offset>,
+                      <&cpr_efuse_ro_sel2>,
+                      <&cpr_efuse_init_voltage2>,
+                      <&cpr_efuse_quot2>,
+                      <&cpr_efuse_quot2_offset>,
+                      <&cpr_efuse_ro_sel3>,
+                      <&cpr_efuse_init_voltage3>,
+                      <&cpr_efuse_quot3>,
+                      <&cpr_efuse_quot3_offset>,
+                      <&cpr_efuse_speedbin>,
+                      <&cpr_efuse_revision>;
+        nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+                           "cpr0_quotient1", "cpr0_ring_osc2",
+                           "cpr0_init_voltage2", "cpr0_quotient2",
+                           "cpr0_quotient_offset2", "cpr0_ring_osc3",
+                           "cpr0_init_voltage3", "cpr0_quotient3",
+                           "cpr0_quotient_offset3", "cpr0_ring_osc4",
+                           "cpr0_init_voltage4", "cpr0_quotient4",
+                           "cpr0_quotient_offset4", "speedbin",
+                           "fusing-revision";
+    };
-- 
2.56.1

