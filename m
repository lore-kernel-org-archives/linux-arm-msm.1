Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141298;
	b=EH+s2NRdzaPVqXH95sf4BHJgSQdcx71ttIZqSGqnshusim4FqglwyhFFkWttQsfeNeAG
	 a6RgR2tdGy8zn8yZViaYohLDlO7Dz5cV+5AR8TAL1IREthZLCMWu9V5At02N77hiqh7x1
	 E2vFO8s2zjF8u1ghoj5cGfILNf1BGIw2JT8qjVJ/VLZPJyKAAfcdATnjfkVUEVhmO8g85
	 KBMWR32u1u7EIpfSXJ4h3WRiAjsquM4XmmeycX+NdtlDvSPmpJgMGVyC015N6yuQJ/a/L
	 w7Siu0D0aelSPFsDo40/M/cM57+RurQz9jPPxDrpzOFyuRtGmrEjC19d6VqvxNGYqbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F9hicz3837z+E+x2RmLhM8YFl2YGGnuF1fw64SIa/NA=;
	b=T8HMACasOZiA3x3udZnCGtE6dh6CCeDwY336SxcdTSWX7YQe8kKN9GZsJ9YmG7Nr7HjF
	 Q9OWbMtZSvYnq35we8rrBiUYtRhMPlPwWtImSiHYE/gfusgY71nDM3Tog48YlAiGpKWmm
	 RSijQT3EsNpDVppfvyVYu8i6USow8AANeTLq6u1VtoEVZ+S57r1Vf5joyHTenwr2pLc3T
	 mscOd5/iyHpMdzDotpAFxJ0MJpqhQB2tfz0XSzsvg3kI+XFCJ0UCC7Mfus4rnSqRIxdMx
	 mAFfhoo8etXaPc0EGmQFXK5/tN28RgVRzIlb8cVrp2Qnd+33Vts5/P4/PC1obXiYmbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=EpKpVEEt;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6B6606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB6B6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=EpKpVEEt
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862a5b64755so6537732a34.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796141297; x=1796746097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F9hicz3837z+E+x2RmLhM8YFl2YGGnuF1fw64SIa/NA=;
        b=EpKpVEEt0dxiKRv7t1N4Z8CJstHULIJJ7Ey0gnqeSS5PCUT6jqNwUgotEGRVCWlMdt
         CMDwZmzxv+d7KIpFJXwyEXmTf1RdPTsW0AjSpoluteYfkfXSDLR6RX3fJRgYExiIAFrc
         e5/L3FUhSWxa/TVV+gCjSkFCgT55Wq2GPEugSy43uzCiI8p93KifkqikMbH3aem6CrEQ
         LJhtrqfooKdP5d69kvVPfJYrsn39u+Hn6BeA2eOzQ8o0MtWZjaYkV/m0Ha5onxeT3hrw
         lvp7mRPVVUwz6WZBUqpGdhl/PfYF6TRxcJpvcYq1SbUwoYFK8J24UznacuoyPmBxpzWB
         rJ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141297; x=1796746097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F9hicz3837z+E+x2RmLhM8YFl2YGGnuF1fw64SIa/NA=;
        b=XtYcYgWi33KUpzn46SGbARgiiOw/Ppr3rlnsFVleNTPUvuXO4BAl3AwsbF7dh/g0F8
         xII2SwkPxlji0Tmyc1uSmEAMRG8cgDibW9LsGFMzg2VtEYqk+0eauD/f8OVqmuPCMe9F
         gLHYgRtPi9/jNLwpvcgqsgJVv3jBjhhMs0J2AeV/awmXuh8kQwnmqUeLg9QStcWFlYbC
         2i8VH2qyvEykZRipeCQYMN9dYjPA0BLVdAe7JRNSmAVSIHyhFx14PuFqjKmlKUBr7Kzg
         AzDRZydSbbVJ9yF6WZ+GZlWFSWkzAypn/jqNGNqfdRB63hi98DxzdRB5IFMkWrK8Pipc
         XXbw==
X-Forwarded-Encrypted: i=1; AL+hErEHdWBcrSpWB0gDulRp/h45pVU9UFpOY7hHkKFIEH0Z77bTYZuoo5u2Qv9tehuj/at5nv/XssoMKRTdezAz@vger.kernel.org
X-Gm-Message-State: APuU4Z+luvSXelrTuWGxO4+FbTVwFDEt3BdIfUtEdQOpShsUR26hkGRW
	Q7sKoJCzjvTDkKfi9X/5PLmtgQUZlEYgVSrK7hoGJ6ro4cFR2spDI3M2ejsZSJwlzDM=
X-Gm-Gg: AZFdTZe3pwMzBddXo78/nA7YNy9tH3rgfxL8K0ipFWD9yG5Dgg2qdbj78rlGPzXrvKC
	15xcUNBz2CnDX2QuBjHz5BrKttFAaLW6xm11zwckmbjiqj0xzlLUarTC3onR6dOdjH41AYP3aeb
	iiedEoksQf+7nMfbKmmjQXVmwSaA2DIcXX8gowbWISVrajdx8MjGHChcnkQZ63ql7++W8TL4jv9
	RyKYGcUTX2nMJMO/eNn5WooUgJVSw/tuTzvx1JxFs2rn1OOPVlcNPXs7JYrjFWVOBuoe1FqKTEd
	dUaOAy+A2TRx78b2iHnXP6Ui1mWmb6N1ph0nW6ieyfNo3Mdp+0F6987IS8Ct69x6NDThR6j043g
	3yqICN0ai0WxYYIY4Yk0L8jqr+fNi4MqhqbqJjJl+2/ve1Wq7ZyT9NaHg+FGfQYvKXGabRmn9z8
	cruIzziy31aUX2eCjPYutk3zYWplcW92Ij76srYte39NQsxIUX/jbXEZIctxkTNWTumc/0eYNlk
	aaAGUe6Tf3Qq2BhTvKNosaw/DbMF/uyNjYsiLuNo2UlwPEwxXIKU8jSwoHPIL20pbz1Nt+i2/2Z
	xVo0sJjtdHJThfnesNWdw3wyXHGCYt+UbY4G
X-Received: by 2002:a05:6830:25d2:b0:862:9f06:8655 with SMTP id 46e09a7af769-8631549fdd7mr39130364a34.8.1796141296537;
        Tue, 01 Dec 2026 08:08:16 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm27182439a34.20.2026.12.01.08.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:16 -0800 (PST)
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
Subject: [PATCH v4 1/4] dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
Date: Tue,  1 Dec 2026 10:08:06 -0600
Message-ID: <20261201160810.2422466-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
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
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v4: - Reset IDs are now defined in a separate header file
    - Clock and reset ID symbols now have a "TC9564_" prefix.
    - A missing space in a guard #endif has been added

 .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
 MAINTAINERS                                   | 15 ++++
 include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
 include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
 4 files changed, 139 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h

diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
new file mode 100644
index 0000000000000..0f55d18c61193
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
@@ -0,0 +1,74 @@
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
+description:
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint that provides access to various peripherals
+  within the SoC via its BARs.  These peripherals include a simple
+  controller to gate internal clocks, and a reset controller.
+
+  The TC9564 chip has a single input clock.  Internally that clock is
+  multiplied by a PLL, and the PLL signal is divided internally into
+  a set of fixed rate, always-on clocks.
+
+  The clock controller exposes a set of simple gated clocks, which are
+  controlled by two registers.  Each is derived from one of the internal
+  fixed-rate clocks.  A total of 21 gated clocks are implemented within
+  the chip, but support for enabling and disabling only a subset of them
+  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
+  to make it clear that they should never be disabled.
+
+  The reset controller uses two other registers to control a set of 13
+  resets that can be asserted or deasserted.  Here too, only a subset
+  of the resets can currently be managed, and the I2C and PCIE resets
+  are treated as critical.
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
index e7652ab2061a2..0a30100222123 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28723,6 +28723,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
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
@@ -28730,6 +28738,13 @@ S:	Maintained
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
index 0000000000000..540fef71016be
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
+#define TC9564_CLK_I2C		0	/* critical */
+#define TC9564_CLK_PCIE		1	/* critical */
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
index 0000000000000..942a284b0d2f8
--- /dev/null
+++ b/include/dt-bindings/reset/toshiba,tc9564.h
@@ -0,0 +1,24 @@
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
+#define TC9564_RST_I2C		0	/* critical */
+#define TC9564_RST_PCIE		1	/* critical */
+#define TC9564_RST_MSIGEN	2
+
+#define TC9564_RST_MAC0_MAC	3
+#define TC9564_RST_MAC0_PMA	4
+#define TC9564_RST_MAC0_XPCS	5
+
+#define TC9564_RST_MAC1_MAC	6
+#define TC9564_RST_MAC1_PMA	7
+#define TC9564_RST_MAC1_XPCS	8
+
+#endif /* __RESET_TOSHIBA_TC9564_H__ */
-- 
2.53.0

