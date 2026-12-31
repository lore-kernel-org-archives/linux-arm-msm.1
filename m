Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719000;
	b=xoVDGY4t80iGFRXkPjbH1akpXeXLNMMnvzGc/IT5NNY8KZQj2FNbVWFbv7jbk/eQ3L3s
	 cM+8awLR5i7iyy0jJNzivV6SJsxcAkTLJkDhW/PDHYa/IG/Gyp2uXl1SCLlEcJWKA56Sm
	 jLTcsL2Mzc8+iJpZZ4Y+Yo4TBPm8xGLzv3XVBEEG7QJkncnLovnjEtcAbQQu+iA/QJ2hH
	 5fa7XXvm66i0HPjOfX0EmgAr+Kk3urKSU1YhiEGhJPC4ejMTdHW9xPPhSsYACfjifyLNd
	 DVLyOPP6jjmJWGiWqopU0HUDTG9zOOeENEEpcubdJQagQvz1KbizWg0KZNrVuEkGgFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719000;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wRUeiTYM9WyiVKmG8wpFnrXvt3Ooll2kTrYuhWzilNc=;
	b=a4Ttmw2aVzsRG+KlmpjLc3wAW6CniTLAxtxq3UZKgVnFn59oMaVMhh5VeGM+nU7QLyJZ
	 Z/3nesiXAb6O267/CY8Ctq82e+nh+3hQV3yj7W97M6BdLPRSqbiK3955zE+UGe5iPJoqp
	 k0lxjzqyv3sjDCe9k1I9CiQhcn4OpWWKHeP5/iXCxsH9+BVbc5j55KoXtECJITLOAgNCt
	 6atvCACc0dObuoiaiXvXDKuvRyD5fDGWWcYxKfXrfw35oPsrHpN2ypm7ZdWBGXPHDrmQv
	 KVJwpLXmBBqt272xHXXtH1NlRZJWZKdKGXvxUQZZHmR8qS0SPp/EwCVrf1rj1lzQbXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="QuLAFyA/";
	arc=none smtp.remote-ip=91.218.175.143
Received: from out-143.mta0.migadu.com (out-143.mta0.migadu.com [91.218.175.143])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83D4606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83D4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QuLAFyA/
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mID8M6L2B4h5x1T0i+v7TPR1M+S1kIPAHMWrBKHxyOs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798718997; v=1; x=1799323797;
 b=QuLAFyA/luxiDPqSQLO0Ovra0ljpC7uYCp0cQMjJqOJy5Hsh4iI5UYsLZ5RXrJs+3I4pLZYO
 TISSTlMJCLRmYInrNa9hJZC3LoJzh4shBpdJxcP0Ikjl9Jc2Coa8wOftwLJ1MuRJINyr9ZIn+yY
 dskwwlMGDGFGfhZAaFnH7qi8=
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cf908d5328de3159;
	Thu, 31 Dec 2026 12:09:56 +0000
X-Mizu-Trace-ID: cf908d5328de3159
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	Trijal Saha <trijalsaha2012@gmail.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 2/4] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Date: Thu, 31 Dec 2026 13:09:29 +0100
Message-ID: <20261231120937.36072-3-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231120937.36072-1-luka.gejak@linux.dev>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

On some Google Pixel phones, the host talks to the clock buffer of the
cellular modem over an SPMI bus that is wired to GPIOs. Add a binding
for such a bus.

The host cannot detect other masters, so the bus must not be shared
during a transfer.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
Changes in v2:
- Reference spmi.yaml for the bus cells and child nodes.
- Use unevaluatedProperties so the common binding can describe them.

 .../devicetree/bindings/spmi/spmi-gpio.yaml   | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml

diff --git a/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml b/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
new file mode 100644
index 000000000000..ecc8fbf2f173
--- /dev/null
+++ b/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spmi/spmi-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SPMI bus on GPIOs
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  An SPMI bus whose two lines are GPIOs of the host. The host does not check
+  whether another master uses the bus, so it needs exclusive access during a
+  transfer. If the bus is shared with a modem that uses it while it runs, only
+  use the bus while the modem is held in reset.
+
+allOf:
+  - $ref: spmi.yaml#
+
+properties:
+  $nodename:
+    pattern: "^spmi(-[0-9]+)?$"
+
+  compatible:
+    const: spmi-gpio
+
+  sclk-gpios:
+    maxItems: 1
+    description: Bidirectional clock line, released between transfers
+
+  sdata-gpios:
+    maxItems: 1
+    description: Bidirectional data line, released between transfers
+
+required:
+  - compatible
+  - "#address-cells"
+  - "#size-cells"
+  - sclk-gpios
+  - sdata-gpios
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        compatible = "spmi-gpio";
+        #address-cells = <2>;
+        #size-cells = <0>;
+        sclk-gpios = <&gpa3 2 GPIO_ACTIVE_HIGH>;
+        sdata-gpios = <&gpa3 3 GPIO_ACTIVE_HIGH>;
+
+        child@5 {
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.56.1

