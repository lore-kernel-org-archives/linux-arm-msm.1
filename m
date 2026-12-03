Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305956;
	b=VDUNaSNl5V6YWwg8oM9DsJEnoS+Sm3Yt1HSi2hTlr6dpB0SbMqV8ZGlF2wwHDP+IMpQY
	 Dw+DuxoVX9WaVdDnZOBVs2Qlh8DRL408qwvR8FWAMC1NmBYLhFrkqawOdfjsIal+6xIoi
	 dnxtCnwXrLoOx+TVsYjHy0SlhzShOdPYDnDGmdvXyUJuWrayP6vOtRf7q8WnwoqI6cY/1
	 FLNbsWmHVu8hNT2aeZtZ9ZrOQnfbzqMCoKko42f6xL2bM30J1HSSVXHq9x6Rwu/+26SRC
	 FRseeLO0f5eVXrRzhUdefbQLMitSyWSE+tdeZjMBwpICCqQUw79senCj/C60UTHnPzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
	b=rw1XHXtCzrpvmI7jJlnzS8Dr9/1vUFEx8dxFjOCaylvdKDGq86rkW0Nz4qnKkoqY0ri2
	 GkZMa1pHK9/3Jib9bLXJR3efD4+k2uH0btYX4sLFT2dBVvix4uAOXV5lxFz7f+4sNIL60
	 Goagp/S3H2VZ3DMmOkq5nzxxZ/4O8MipE4h7RQR8zMNk9IvTxBMQKsbvbBPgOhpVXd9PS
	 jDB9qZOE01kCmi4WsBZO/PfXOwht0clDuwDBvoMTovc8aidZvmHOUGC9NhfE6lYu37eUH
	 f5WFK9r4JmhlVpemTN16s9h9NbQKi3SZwXTnPzEuiTDPHdqsoIKh7K3oorm/lC7HJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e96t3GJi;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F3F606A696
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F3F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e96t3GJi
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso173318935e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305954; x=1796910754; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
        b=e96t3GJidlLWzCv5/D/VACu29VGi41VhZyJo89fyMEXgREhBO2YZlXfxEHxWWfpB4k
         1y2kyYg3zbRAoOpnkqNzPkKHKmKU5JU4Gnrdlgb+lIu84JJWAIjsXytEgLKDoQQLU2d3
         gMG95Px7T34VtXarTMSIv0J5b2SmJAe2Sp+ujUAcDwlKToZFOpFD1l5Ptb9VatGTaLnz
         4Tci/geSuMnMCGlBHOXu5cW5MPrR/kxhVNJqVDFmaMUgmRK1loAcm/ud06Me/1GAln01
         NuozbV0liiF87oGJWqpefExWU0ncqsAxFjCOx+vxX/o/MXduPrmHo24n1IEOAONoPtz9
         IC1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305954; x=1796910754;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
        b=b8EhNblzGK6b4SS0S/eWHOPiiIr54MQaNUEsBgovnTJUkLN8cBNdRmnbGvduf8gQVZ
         RKNXCXp7ouXWu6m5a2K1GE2T63KYJzTsvYPqYfmRdzwuAr22WNR1L2hT0FzOQism1fe9
         oPtQlHxgjaPkURNWL6ryltMQIToweHnfYqUpxh4S+C9TFlLGFyl3C0wHYyujpFxTpFHc
         Sdzp3PN6Lm7Gr5u1ocF5yoczGHi1225srdpA84jnWECG6KiWNxqakrX8ELt26+mKtP6w
         fSOVXjFImyRGYU2qRaeQnf4G2I6Z9pqSQkJ/m+m1e6wF3BE7eHZBUS1uDoI2Kj6AKDPO
         gs2Q==
X-Forwarded-Encrypted: i=1; AL+hErHkXZkA3e1Pj8CkMarZGxj6/RocRKAbVWJICk3D9skpsyEMMTixSUDa+CO8r0AVU+ABk8nQEBbqjxnFaCzN@vger.kernel.org
X-Gm-Message-State: APuU4Z8/nZzIDEaYyy+JOCRF7OCSUU8Il7Aw3B+LDssW3rRbdTQD7z3j
	EzHQHoFu7OP7HnXoIHJWnTqwfAFIB42K2INKj1owVRI02U8JDm7mH9RgCHmx49eEAVw=
X-Gm-Gg: AZFdTZcOyMdoNnxN7+fRjnntCBA8kZ4LvWahpswMxvB3mw2CcDEd8zSL0t+OTWKYbxS
	HPL+BQwllyNskrwB9hG9c6cFJXYSBlrUJYci+Y9y3Lb6lyvKW/tCbN6JbecDRsX6mTv3UUdrO9g
	VmTD9L8NE5tKtsX1PDNpsjDzBoLiGvquCNv9HcEaE5MW425zdWMBxDMWa6K0GAJKIUHz7wraC+F
	i5AMjXy6dZ5tFxUis0U9TTd/Ta4hLHc/4LkkvuHIz/yWe4OgHf6wXXJJefO5D9SqUgBhG5z9FCk
	dGe605UiJCp5oQGglWBPLLSPy5r1nHknknXBbucWafjqmlN/83ZZA3WGmApAxoN8KKbgxXZBUwN
	XT4njk5QDwUNv4GuEE/z9/pvqFbR512H9ySZXpjY9htzssebdvD0RjDpzF06Vr8+7K+gVvMeNnj
	PojE2Y1hcrq8He3NrOXNIjVaIdYTD3wOkRpmsAP+WVAxieQwtOmsV+yyT0BI17rgV6c5PE4/G/O
	e3XRK9onhAiGI8TH+YT9EaKA9iptLSc3BEehXeuR3yDJxhBDsKFu6tBI2mMCjnDueQ52hivNejw
	3jo7UF5aFO5nBJuksw/3kur5kL/uBZ0u0NNGTcXWYyhJzdWw
X-Received: by 2002:a05:600c:a115:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bba5e19362mr413141285e9.33.1796305954356;
        Thu, 03 Dec 2026 05:52:34 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c77sm84047065e9.2.2026.12.03.05.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:33 -0800 (PST)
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
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261201160810.2422466-2-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
Date: Thu, 03 Dec 2026 14:52:29 +0100
Message-Id: <179630594987.3767986.13646328260055227206.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7027; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QkabBnUNjbWUcyoXoLnAaQQojDgABLRKKxPLmTLzP04=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCJfLxBvlzjlzQ/hfluHx5wo1bFVGypfHbPU7mW5+rs
 +m691yso5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABPJF2X4p2F96sfiB8fmM8Sr
 c/x7XvNEsIAhKHzXkXvTHOexKiSf+MDwVyIqlCXgqU5qgjtnRMyh2zeE/5eLSxrr9CcXPumtULv
 MCgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> Define the binding for the clock and reset controller present in the
> Toshiba TC9564 SoC.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v4: - Reset IDs are now defined in a separate header file
>     - Clock and reset ID symbols now have a "TC9564_" prefix.
>     - A missing space in a guard #endif has been added
> 
>  .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>  MAINTAINERS                                   | 15 ++++
>  include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>  include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>  4 files changed, 139 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>  create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>  create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
>
> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> new file mode 100644
> index 000000000000..0f55d18c6119
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Toshiba TC9564 Clock and Reset Controllers
> +
> +maintainers:
> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +  - Alex Elder <elder@kernel.org>
> +  - Daniel Thompson <danielt@kernel.org>
> +
> +description:
> +  The Toshiba TC9564 is an SoC accessed by a host system through the
> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
> +  an embedded PCIe endpoint that provides access to various peripherals
> +  within the SoC via its BARs.  These peripherals include a simple
> +  controller to gate internal clocks, and a reset controller.
> +
> +  The TC9564 chip has a single input clock.  Internally that clock is
> +  multiplied by a PLL, and the PLL signal is divided internally into
> +  a set of fixed rate, always-on clocks.
> +
> +  The clock controller exposes a set of simple gated clocks, which are
> +  controlled by two registers.  Each is derived from one of the internal
> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
> +  the chip, but support for enabling and disabling only a subset of them
> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
> +  to make it clear that they should never be disabled.
> +
> +  The reset controller uses two other registers to control a set of 13
> +  resets that can be asserted or deasserted.  Here too, only a subset
> +  of the resets can currently be managed, and the I2C and PCIE resets
> +  are treated as critical.
> +
> +  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
> +  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: toshiba,tc9564-clock
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  "#clock-cells":
> +    const: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - "#clock-cells"
> +  - "#reset-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    clock-controller@1004 {
> +        compatible = "toshiba,tc9564-clock";
> +        reg = <0x1004 0x10>;
> +        clocks = <&tc9564_xo_board>;
> +        #clock-cells = <1>;
> +        #reset-cells = <1>;
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..ed55ac25ac4c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28332,6 +28332,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
>  F:	drivers/media/i2c/tc358743*
>  F:	include/media/i2c/tc358743.h
>  
> +TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Alex Elder <elder@kernel.org>
> +M:	Daniel Thompson <danielt@kernel.org>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> +F:	include/dt-bindings/clock/toshiba,tc9564.h
> +
>  TOSHIBA TC9564 PCI DRIVER
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
> @@ -28339,6 +28347,13 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
>  F:	drivers/misc/tc9564-pci.c
>  
> +TOSHIBA TC9564 RESET CONTROLLER DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Alex Elder <elder@kernel.org>
> +M:	Daniel Thompson <danielt@kernel.org>
> +S:	Maintained
> +F:	include/dt-bindings/reset/toshiba,tc9564.h
> +
>  TOSHIBA WMI HOTKEYS DRIVER
>  M:	Azael Avalos <coproscefalo@gmail.com>
>  L:	platform-driver-x86@vger.kernel.org
> diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
> new file mode 100644
> index 000000000000..540fef71016b
> --- /dev/null
> +++ b/include/dt-bindings/clock/toshiba,tc9564.h
> @@ -0,0 +1,26 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#ifndef __CLOCK_TOSHIBA_TC9564_H__
> +#define __CLOCK_TOSHIBA_TC9564_H__
> +
> +/* Clock IDs */
> +
> +#define TC9564_CLK_I2C		0	/* critical */
> +#define TC9564_CLK_PCIE		1	/* critical */

"critical" is a Linux driver policy (CLK_IS_CRITICAL), not part of the
ID ABI. Drop the comments from the header; the driver is the place that
documents it.

> +#define TC9564_CLK_MSIGEN	2
> +
> +#define TC9564_CLK_MAC0_TX	3
> +#define TC9564_CLK_MAC0_RX	4
> +#define TC9564_CLK_MAC0_125M	5
> +#define TC9564_CLK_MAC0_ALL	6
> +
> +#define TC9564_CLK_MAC1_TX	7
> +#define TC9564_CLK_MAC1_RX	8
> +#define TC9564_CLK_MAC1_125M	9
> +#define TC9564_CLK_MAC1_ALL	10
> +
> +#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
> diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
> new file mode 100644
> index 000000000000..942a284b0d2f
> --- /dev/null
> +++ b/include/dt-bindings/reset/toshiba,tc9564.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#ifndef __RESET_TOSHIBA_TC9564_H__
> +#define __RESET_TOSHIBA_TC9564_H__
> +
> +/* Reset IDs */
> +
> +#define TC9564_RST_I2C		0	/* critical */
> +#define TC9564_RST_PCIE		1	/* critical */

You WARN() and error out on those 2 id. Why expose them then ?

-- 
Jerome

