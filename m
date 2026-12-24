Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130768;
	b=S3ge90sPGUJQIAp5MizS7GDxZ5riK6eeGTS7+R/BiyqCbQx/pSiO3nsOmMO6c9HkPeVe
	 U1Lboo1+VNoLe3hIfofZdHMk/O6ZbQycpklR2r3ikrLTGrFf6jTX1Hh1JUODRrgWjFut1
	 aJMZT6rjf/7uMko6JHEI3TJeCaDFEVVlS7MwY1tHByRQbtrR1TwO+R8O+zH5hK4wgTsAJ
	 z8sUFaqlTnX+/d2W9xShzG4BxHQvt5TScF/naP3msycU3vpdTMnLp58MWPQg1V5il/hPk
	 hGcPprXW0J0VBgUakV0FpZAo/j8+GbeSt7bTUcJWnpzvHuoDfQTXPzRB8o+yerSUXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
	b=Lz5YG6eVQ6JHYmBlV1eon6h2jtteOOUoHqSlY25v7YJ7QTJfcaWwZbUldzhVy8UT3CFB
	 F2xBSXonA3YCu7hEc4/1Qn+ufS01lOiUIdKDp94xTseEmaoHzs4h2gf6dzm6SMUW/yh5v
	 Vs0LbD6LPgyP0I5NWIghOuV2Pqmno1Wl2QatCi5Q5lnge5uX9Md18mhCG19TJlDJIhNLT
	 Hw2pnhYyDJN7JqnmwG8yDku5Sy4hMYv3NczHzmI1XfTcnr37j56HD/CnQrITwzOISJwG0
	 U0SG039ofTerVgGSLENBFipl+I5RmvEYG0fcbdbiBxWiCVO9XI65WlawLkc9JQ2hDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA7dSd5q;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A12B606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A12B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA7dSd5q
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so20527045e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130766; x=1798735566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
        b=MA7dSd5qAxQRxRap6L1DstbrjzHCaEaBz+7koH9wcTxJcQ1uP5UeU4tmjRISeflqHS
         Wk9P4pjslN9/5k+zGPZ7ERd+8OWOVR5ldXn5DtO2J9HqIiUrQg4dUBGIyTTbFQ+wWjVn
         KOC6L0Hui8GE/NJV1oXJdR9Ie2Vo3HW/36sOqYlATEHAhgeEsK9NrJn30QbzNMPalnP9
         cqcDwm6OKNgMeiDaaoEaOR0GJjidwWvEbKPXdcKFHOuqO3UKv7vIONq7ifOifpW/zgYK
         EjLxSkLFbC8OpuFDa7H1hR57jz9UlTKF1j4aowd6lFaOMEfwlI0GtmTgCd6ERQveOhum
         x+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130766; x=1798735566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
        b=QEVrPNi7eSb6RB/NsX+NE/W9wMHnG4D5XFyFHQy7vfUU9qAFz6OT2p/mY++BAJXqnn
         B3kOVBtgnOc/z4p71aPBZ0NT1b6jPDAZjvgTSHcAAWWHA5MD0lBO2EQWDSpC36dCgqYE
         VrIcaAvhVxaz5m8lhqI9Up4DO+e0K4XmtpUCPyMxCZZiyqrcEr9LMxa3prTkuDEpr6rh
         v5DBH9z4j+YSt/Xz3Uj/8nlXXGxNE6akY1SZgafzo0xciPlJLTLSX+kFs+RfrWTvgWuI
         Fc9oGUDkah6sHiniPT6k5OlPyxJn3U8s+dTZyOc5JEgdFuWgrWQc6XcaZ56tOEuIR+i0
         7JaA==
X-Forwarded-Encrypted: i=1; AL+hErFrgublgcf+Q7gNhHO0JDsZzM5y9CJhAe6HMfWzwZQBYG5KepqMKauGN5jxcAntwbDhTuCo+xHDo27diSsA@vger.kernel.org
X-Gm-Message-State: AB4q+uG1wWkmo5G4xrSnv474OH709ygZrHQeCksA9Eip6SwALZg3oxxx
	3Umcn7by/iK2OjH5lsHuMRcZNH3NzlOPkxMAWQEVn17asc84OelZ4m5t
X-Gm-Gg: AZFdTZfhbfV8nquzSvPyJPYPdtsdkA5iVizfSGnYSmXI7jB387fpxShdIGWqhzEPaQG
	uHaPwk3bNmhCfhihZF08EFJSF/1xyVPp4ZH//vp0gMNZv3SVWFqCA1DcxT7cDEuBFv0tS1k2YST
	HIKMAurE/hi7VrpFkPewOdd6ip8iaC76hpgTQ6W0hf0Sq90Q0BhS6nQ4kCG+TVt7SHn/OuM14fk
	gDyEhTd/nClm34OyFi852onoJ+ZXeyx/JNeC4QSK232cUCrBHiPCJ1ms0T6o1z6NZrK34GdU3L5
	s5g4JWUTVGsN4A+PCRZEThK9FovXW/nTpGQltiotjpOzm+ORN824bbY0hD4Oq5CpZh6P3Im03L4
	oqio6ichY5KZxmPw+GEiJgh6WFv7mi7PHlpZ1YqHZNQU/pmrqvSq8EpI1shW57XZ4DNsxjt+HK9
	AquR/CIXVWVg1Tqatzd3rRTouXLfK74IfWU4/gmwce2vhcOk4RcJaM7tGlgIivjJXAd387VbKA5
	xO0vHDxSWKtH/qp+FrpR4lEzq6iq/6Gl4vbePvRnqqHrTbMxtmcivUWrdrInbvywDJh9K5rhRjm
	kXIosjXcEPDycjQa8Mfj82HH5oeo53DSc3POlKPj2PmZbJCkkGhumo0HBxPoBDK/vM+MCWjUT73
	Q8cr4bzsFMvLrd6Y0AWImbuHMlHxIXIZs7iBh2dXJcnitAXBn5rnaSanRHrejc48cMH1lkaKlZe
	E3IjYr2d5NemRF2K9BCGM9Bp9ZlPAvUkd7Q5Fgv2cWMCdc6ZNy1eMLMHw=
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr166518175e9.31.1798130766477;
        Thu, 24 Dec 2026 08:46:06 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:06 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Thu, 24 Dec 2026 17:44:32 +0100
Message-ID: <20261224164554.970498-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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
Changes in v4
- List clocks before interrupts in the example.

Changes in v3
- Set #power-domain-cells to zero for the single APSS domain.
- List clocks before interrupts in the schema and group the
  Qualcomm-specific properties at the end.

Changes in v2
- Document the speed bin and fusing revision cells and the optional
  qcom,cpr-mode register in TCSR.

v3 https://lore.kernel.org/r/20261223203117.1652562-2-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-2-robimarko@gmail.com

 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..25bc1102c330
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
+  and adjust the supply within limits derived from SoC fuses. The IPQ8074
+  APSS controller provides one power domain for CPU performance states.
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
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  vdd-supply: true
+
+  '#power-domain-cells':
+    const: 0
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
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - vdd-supply
+  - '#power-domain-cells'
+  - operating-points-v2
+  - nvmem-cells
+  - nvmem-cell-names
+  - qcom,apm-ctrl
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
+        clocks = <&xo>;
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        vdd-supply = <&s3>;
+        #power-domain-cells = <0>;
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
+        qcom,apm-ctrl = <&apcs_glb>;
+        qcom,cpr-mode = <&tcsr 0x6008>;
+    };
-- 
2.56.1

