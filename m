Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822413;
	b=ZNMdoxuacEEKajzUaYGbtp6j81aHNiZsdNlKsFzH5fEeDJlHU1rlpqfyvuN6mQrnHCvN
	 w6um84j3ejVwTXZH15C25Rbcumd0s83ZPIryXozkZWraR+0gb1Vk5EL4rzCHaboqFw0xE
	 PkpJGCytoRz6btfCAwthkbs7DfcnIXFHrtsOuxfYCi8B3YXdOTXe1E7CeuvC4y45cRYrF
	 w4dMtjfU7fbLLGomidppWIvmAjZzlADKt24dL/e5uCEwbufBxAGJJ2rgtaPwsO8xQJmfa
	 6NwRQnR08d6A+sOvilk4u/U/Hk5q9Cw4zKZtg8F/VIi6Qi07o5CYOCD8H2YrsmxmHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
	b=ayX9n3ZmbzrSRpNMRdkVVLD6JvkTfccqF7rurH555sEh5dKfTcYTTnueBF8TAYBf+PGe
	 H/FN2naHroDp2FyrRWZa5bdVyNXHLFqv44dxhNqO+MB6SHMdE/1DdscV3kynpose8tv5T
	 7TDM+xxQqbVFYtKExpMn1Ed4roXcOpKd7btom7cYk3L8MnvgtFc19VoOijBrmYur2+SyW
	 qu8/5lt7qQ2RxkzToC3xrKVjx349jWtMJDcC8qa2hv9tsGiRqXOOC1Pc4OZQ++s2pGDWX
	 XvSkAwKVvNgst2ogUQ2rqbMd4Fo0mGb+O6pKahRgcj9vlQvQGmumCbruiL8Jxv2EXKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PCqsvT2c;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3075606A698
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3075606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PCqsvT2c
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ad047710aso546509eaf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822407; x=1797427207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
        b=PCqsvT2ceRAU+vpdPofMaOFxi7g54ks6RM8yG0sdp3kzkctR5Xd82oPJL2S/tcbOgk
         Odk1T0/mcWPkWW7j8NZzQsnzHkH9ZgVO9sMh7GHRukKCK2sxDEPxlqTEPNlMyv6uNRnf
         O0EsZBOUXMfm+PkDLdCINix6pCKKrXnpzsVVhKY3+KyjKQotPxlQExypE9O4Ly4HdO7U
         OgfIPk4wK2CuIsKxUCAfdUmkF6QrzARE+KNcQKA+qboiMqSlg4SnUxdTKaIv+J3aXu6I
         PauRwzAFKobKCgLUealOGw45yO6uAOtmo/8w6Cq0upE1NIhInlfJvzugbPkbXVeWZX+r
         HHFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822408; x=1797427208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
        b=V85Su7DrS3PGS+Y/ip61lgl/qKnOh7mMLQd6ZgUmUp3Q5M22resW9Rm6vs6/2fNY6X
         SnKfOuoLVWx+Wkv+7tRlw7jEKn52AdJV5hvgbAnKE5CGgWuELnSa4aLQh9K5L6l91GQg
         2/eX+R7GSxDqyrodTwDMBTQeTpQA8G9eQeT+Gq8XJMZp7x6BZVGxhwyPolb89MUwxE5t
         b/4v3uOM/6W5ZnqQ6V1q8x46dcaZn0dlSYaImu7fOiQwxkmbD+P5nVq7DxYUAbSr4nRg
         C9zNiD958EQgitkSLfuoKlilb6dtEH2CRj8qnA00Qw1T1M1/PwdFXRj8SJhWxHvXw//T
         K44A==
X-Forwarded-Encrypted: i=1; AL+hErGJ337WuK26aAW5cwNJVO4GyNdtfUzkGlNNSE4QKh9gpmjDneyUlUvDZo+lzMoi7WVdDbD6JpLwZoFf7Nw4@vger.kernel.org
X-Gm-Message-State: APuU4Z8BC+14j+4WioPOTsjIYNaE0bvmWgT+vd0W0EPuITPPrZYYdXtt
	JY0pu9MOc+/wM7b5DYoYWXRcQ2pCSqFkB5diDtb8Wy7ztfmH3K3vHRgCjszAwUxoyw8=
X-Gm-Gg: AZFdTZdUtZiml0vC4Ic3UaKyY5KI8IIrh3DL1QSUt0ViaO13gtzXw6La5nZAH3rmyz6
	dBv/m+cftEOIa12nAQPD9mXIjef8jEg+SMF1K+XxrWlK8P9cpxgmQDdBARhuhb1Bo8Hh8UU0fCu
	87h5GzeZBijilKe2vuANc1YV5c0s4zYKYLq2vRf6k8a3zOD7JYgHOS1HNO/bGzFqMozgDQ5Tbq7
	/NLhvS3dCiSybd9I/VJz6rD1wicJrLX5+F5MAn4kpSYHm0POZ0X4ekoglbffrZp8ly6x+7Zsaw2
	8pV2kHyov4oN70SrQT+zofMon+ckajq7QZYHLtPLM8cjmEZio4ExdGDi3yv9uTfVKBHCGkErNPY
	QnPR87YVvC/FpNIZA9UDCFOQBVNG0znrzyQyL1Ig1V5RhXk9Rv/3vl9OmQZVeQXiqoQxngSz57K
	FqUqktmFcvCoNi10PuJ//1EdUvPoxVwWfeQ+OEBDvIEFARN7TocTT3T5cIgtnT0KilJfDMyVUJ0
	upsN5T7yWMA8wvvNwWO0AotyVc/61OQJ4sWST7jyHNc+/Lhf3sMIfehALFiZ+xzszX6nvFGiCYQ
	okpbL096rXPnvmFdVxq51jab6QSgGFX13ISH
X-Received: by 2002:a05:6820:3510:10b0:71a:fb85:d06b with SMTP id 006d021491bc7-71c29bd9b58mr1298255eaf.60.1796822407574;
        Wed, 09 Dec 2026 05:20:07 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:07 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/4] dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
Date: Wed,  9 Dec 2026 07:19:58 -0600
Message-ID: <20261209132001.1163105-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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

Define the binding for the clock and reset controller present in the
Toshiba TC9564 SoC.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Dropped a sentence binding that talked about two clocks being
      critical.
    - Added ">" to the description line in the binding so that lines
      are folded as desired.
    - Added Rob's Reviewed-by tag.

 .../bindings/clock/toshiba,tc9564-clock.yaml  | 72 +++++++++++++++++++
 MAINTAINERS                                   | 15 ++++
 include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
 include/dt-bindings/reset/toshiba,tc9564.h    | 22 ++++++
 4 files changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h

diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
new file mode 100644
index 0000000000000..4bb3eadd7ffc2
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 Clock and Reset Controllers
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Alex Elder <elder@kernel.org>
+  - Daniel Thompson <danielt@kernel.org>
+
+description: >
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint that provides access to various peripherals
+  within the SoC via its BARs.  These peripherals include a simple
+  controller to gate internal clocks, and a reset controller.
+
+  The TC9564 chip has a single input clock.  Internally a PLL multiplies
+  that clock, and the PLL signal is divided internally into a set of
+  fixed rate, always-on clocks.
+
+  The clock controller exposes a set of simple gated clocks, which are
+  controlled by two registers.  Each is derived from one of the internal
+  fixed-rate clocks.  A total of 21 gated clocks are implemented within
+  the chip, but support for enabling and disabling only a subset of them
+  is provided at this time.
+
+  The reset controller uses two other registers to control a set of 13
+  resets that can be asserted or deasserted.  Here too, only a subset
+  of the resets can currently be managed.
+
+  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
+  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
+
+properties:
+  compatible:
+    items:
+      - const: toshiba,tc9564-clock
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#clock-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - "#clock-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@1004 {
+        compatible = "toshiba,tc9564-clock";
+        reg = <0x1004 0x10>;
+        clocks = <&tc9564_xo_board>;
+        #clock-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 4ce4a9725d01b..7fbe970eb8bff 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28877,6 +28877,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
 
+TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
+F:	include/dt-bindings/clock/toshiba,tc9564.h
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
@@ -28884,6 +28892,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
 F:	drivers/misc/tc9564-pci.c
 
+TOSHIBA TC9564 RESET CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	include/dt-bindings/reset/toshiba,tc9564.h
+
 TOSHIBA WMI HOTKEYS DRIVER
 M:	Azael Avalos <coproscefalo@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
new file mode 100644
index 0000000000000..39353a8832fde
--- /dev/null
+++ b/include/dt-bindings/clock/toshiba,tc9564.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __CLOCK_TOSHIBA_TC9564_H__
+#define __CLOCK_TOSHIBA_TC9564_H__
+
+/* Clock IDs */
+
+#define TC9564_CLK_I2C		0
+#define TC9564_CLK_PCIE		1
+#define TC9564_CLK_MSIGEN	2
+
+#define TC9564_CLK_MAC0_TX	3
+#define TC9564_CLK_MAC0_RX	4
+#define TC9564_CLK_MAC0_125M	5
+#define TC9564_CLK_MAC0_ALL	6
+
+#define TC9564_CLK_MAC1_TX	7
+#define TC9564_CLK_MAC1_RX	8
+#define TC9564_CLK_MAC1_125M	9
+#define TC9564_CLK_MAC1_ALL	10
+
+#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
new file mode 100644
index 0000000000000..73af49a0a3bc8
--- /dev/null
+++ b/include/dt-bindings/reset/toshiba,tc9564.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __RESET_TOSHIBA_TC9564_H__
+#define __RESET_TOSHIBA_TC9564_H__
+
+/* Reset IDs */
+
+#define TC9564_RST_MSIGEN	0
+
+#define TC9564_RST_MAC0_MAC	1
+#define TC9564_RST_MAC0_PMA	2
+#define TC9564_RST_MAC0_XPCS	3
+
+#define TC9564_RST_MAC1_MAC	4
+#define TC9564_RST_MAC1_PMA	5
+#define TC9564_RST_MAC1_XPCS	6
+
+#endif /* __RESET_TOSHIBA_TC9564_H__ */
-- 
2.53.0

