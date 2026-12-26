Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288747;
	b=eZaTDC2Z9ye3RRADiXySP5ckXX+O0Ie1+UvDUXMWyVQrbgEfCmPzBx02A29xp5VX1aSX
	 N/uFJtevFdSRudIsdBrBOdoDNgeKkdXpAzcf3lFrr78ubHdDxMqUL8wzWoc3Jl0dZ0BTa
	 SVceMWJJbQ/+IWGybrszaj1aooQZB2oAc/ipOrpYjLqpSSmEvc+QrEdd2VSDmuXK+dPrO
	 E5c1JcI6KY4fGCqYTiYBM4hsXrecgnxWDmqlQMQpuQSSi4EupAUdkYGpSw9Ton7tATtTg
	 CWey7LhvN0LGwc58FH6ad+GrbocM3eNH33wpWlKhuZEPw87jEzMkodLrF5fz8G/VNIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
	b=Hnh7e2C7HsPV04XA3Cq+zJszCyPQ0E2Y6vqvFXW0JFRUmhphBSnUfsE7PP1570fuuyFi
	 9JAeD1bqX1gB9yvzB1Z7U22zNt2khKNARNTcobfo5nzGznQ76XL8GeX7bHJO3fytcZx2C
	 tbDDXoAQCHik2nhhWGe1Tx4s+LYSjA9R6lKTzb4sA9GAg8O52t1xtkGnLShF3mmWj9Zof
	 m9w0pKa5uM1VreJIIcrtm+nhpitBoMwW3g2bTLLqB4WCidsA7F/CQWFV2tI8VrBisYG3i
	 +SRxMPNVUcbBJd3ugB/yNsZiJoeoi3fym7UAL380cjBShw4tMkf42J1aPHjeJc0P6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h32gifU5;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551CC606A320
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 12:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h32gifU5
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2236458c88.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 04:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288745; x=1798893545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
        b=h32gifU5n9M6j1AyQQqLZq6c+u9XFzwuvxEjV93MUYb/Ge0SmZ6v/QGfVAq7Eaq1st
         2e0kMsyKgqpzlkWsfAibiDXNEEXaEYInHxMVCfyBmVUEXqr+ViTPTAtGd5y2R4lI1iG3
         +wpW15PLhVysO+HfZzVpfj54SW5/rkOm/LLGHztPU3SXYl90GAFiyw9QPLBdGOYOlhVd
         kOq/gQ0zOLUiXUEmEXBeFw6Kf97bLNoPOr17bRHAsJ8oXiG5VnrcbTMcYbGyooPpqSQR
         +hpmDDRW8pDdxOPADcp7oq/FTR0ltsn6snlym7gGG5DItjQcU1CBp0857wnrSdnWUpWX
         /JDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288745; x=1798893545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
        b=1nuvkCuzmd/pmRLjX55CxkOoTOLlIKbARXKZA/JbKmPaqsNTjcyukQ1gVkXLUVJp3m
         SFkxFaVbCPW1AhquThBML9GJBAHePJ+BN+D/7HojhGuCdRNv0xYHG4k9s704je9OXoqj
         HK7e1ZpkGg0+Vq4kWETkxj0K1pBMmZzm3+oG2t4W7rH7wgTdS9GbskgGDtkfKMGqZhjS
         evsasN0e0wo5FPgqmbM7Ck5F/bMAMU0vzbcfv7k93WcziVILYzwRgEf2yJCRkUa0uIfL
         2x8wgnyP6xAjmyzSmvY8BhhH2IhZ8x2xiPhrZBhLp9EVj3sOBv63dPEsjfg5T5nyPlZG
         yw6A==
X-Forwarded-Encrypted: i=1; AL+hErHwPiGWgivNYv5r91CT3IO9i+oi2yL1cQ72MWM8xQYs4i7dNKVOEzQCLqC1FSU2GYmd73+H78pQQJPZcLqI@vger.kernel.org
X-Gm-Message-State: AB4q+uFI+T77QS+nPKpsVV5knRhjk1FwBvwsaFxK5o4yUuQYx7mjV7gE
	skfTO69PqglEQ+qZ/maK1O6Pp1rwefEkJg6GSBeoRyvfgL4xfWtFi/vB
X-Gm-Gg: AZFdTZdCz8WUG5MUQ4vZWAAe+SpKtEZQ5yO6NvGcxf3yOqb9SEiHDEpgITFLM9UtdB3
	aSQXgb2fNwFsulfGzZ9kNHpvso+QsIQLZHjYsmSq7YRox9agEeejTbT9Xx8CXVL7qBS+V8lOdQ2
	k/vgp5uc0sJ/WxYMyyuWdjCsX9m8ETdRgW5POIuZOsJpp29BlOaNB/kUBDqFPmGGcNwzrSI6Z/f
	iG3eB5TBKYwRzb833gHwEcs1Ny0RVQqTV0mSHV0wk0DG4JLNSQV389LnFwmMDRTZCg/DweOuMdM
	ri04WcMETCDrKKc4NsiIV9E1WWT8rFyhELX23PCc7IvtkSnWR+MekgU/2Qhmdm+ZX3qu5tB9J68
	jbqV+dwoR0q+QKRGQowDGF6XRpgAQZWHWEdPBy4PPJP1q/37WXeq6RSdYpDn6tiibW0fo69UuhK
	ESg3ViXRZrLGCWRW7oCMsht2IJ+MUdFmJX/9gXkZYC/rGW/7sReNyV8mIXDrbUj9T2FEgY6gUyv
	tbIdVnIxbsxjsbRowOrw7OIgCWs5l3kFo+RgXVLRcSfro6bUagQFzfTyJ/jWcmm855QcBUeVB4V
	atgwZEBLbSGtqAoGTZZmackIarOTtQgF1dFrCKEy3Hpcp7ftMQD/BYYEtJ8B18l3A8w7f4mHN6F
	4NF0O+Ew2KM6Gd9cZ74kjeSnJ9DK2hFYQk5rJ2ScKbA25vB2Uf31OoPQFpAz3KsTTHOyO7CxlNW
	NQV/mGwaHtb3laAjxAihCVW4I=
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1c9b6b6c44dmr11895013c88.16.1798288745106;
        Sat, 26 Dec 2026 04:39:05 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.39.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:39:04 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: power: supply: Add Qualcomm SMB1351 charger
Date: Sat, 26 Dec 2026 19:38:25 +0700
Message-ID: <20261226123826.63923-2-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226123826.63923-1-thenguyen1024@gmail.com>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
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

The Qualcomm SMB1351 is a switch-mode battery charger with an I2C
interface. Some phones use it as a parallel charger next to the charger
in their PMIC: both take power from the same USB input and charge the
same battery. On the Vsmart Active 1 (SDM660, PM660) the SMB1351 is
powered from that input alone, so it does not respond on I2C while the
input is absent.

The SMB1350 has the same programming interface, and the two can be told
apart by their version register, so the SMB1350 gets its own compatible
with qcom,smb1351 as the fallback. The version register of the chip on
the Vsmart Active 1 identifies it as an SMB1350.

Document the chip with the battery it charges and its STAT output,
which it can drive as an interrupt line. On a parallel charger,
power-supplies refers to the PMIC charger whose USB input also powers
the SMB1351. The SMB1351 can also be the only charger of a board, with
no PMIC charger to refer to, so that property is optional.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adrian Nguyen <thenguyen1024@gmail.com>
---

Notes:
    Changes in v4:
    - None.

    Changes in v3:
    - Drop the Assisted-by tag: since commit 1e035297ffda ("docs: remove
      Assisted-by references") the cover letter carries that information.

 .../bindings/power/supply/qcom,smb1351.yaml   | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml

diff --git a/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml b/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
new file mode 100644
index 000000000000..468899c15fa2
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/qcom,smb1351.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SMB1351 battery charger
+
+maintainers:
+  - Adrian Nguyen <thenguyen1024@gmail.com>
+
+description:
+  The Qualcomm SMB1351 is a switch-mode single-cell battery charger with an
+  I2C interface. Some boards use it as a parallel charger next to the
+  charger in a PMIC, taking power from the same USB input and charging the
+  same battery. On some of them it is powered from that input only, so it
+  does not respond on I2C and loses its configuration while the input is
+  absent. The SMB1350 has the same programming interface, and the two can be
+  told apart by their version register.
+
+allOf:
+  - $ref: power-supply.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,smb1351
+      - items:
+          - const: qcom,smb1350
+          - const: qcom,smb1351
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description:
+      The STAT output, which the chip can drive as an interrupt line.
+    maxItems: 1
+
+  power-supplies:
+    description:
+      The PMIC charger whose USB input (VBUS) also powers this charger, on
+      boards that use it as a parallel charger.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - monitored-battery
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        charger@1d {
+            compatible = "qcom,smb1350", "qcom,smb1351";
+            reg = <0x1d>;
+            interrupts = <61 IRQ_TYPE_LEVEL_LOW>;
+
+            monitored-battery = <&battery>;
+            power-supplies = <&pm660_charger>;
+        };
+    };
-- 
2.43.0

