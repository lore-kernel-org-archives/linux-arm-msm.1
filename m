Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457970;
	b=0+XhUpBdBjuLdD7gpniNF36hqIY+THUStpISChey6Zw/ifPAzvbRh00ZGJK64wBsRZJR
	 AeqU7x+M08xLeZYgFfvZ7n/CcuEV2hA2DQK7BUUNIILP5wi02Vj7ha3gH3LUadMRjznFK
	 6b0z8NHqHJc4OE8aKS4Lo4Z1wrYQnU1aB1pvGAK7ekvDHyL55R6dl+zntbnlfH1CvfAfA
	 A3zRnlkCewckiqgSiaVuMwIV2OuEuqD9MPPFktNgQJwVkf8ckErufJiLMcL7wjHrZT3Ch
	 32uyzHu8KM2ShCpbpA+4aZhvBENlKSsrGEpJ1xk0Geo9FCe7x4ofC+9lhFBH1Jeh4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
	b=rgULIMFsZAGuWhh1rFS/EtI8acnFDjCVwVvGYjjFnn/PK6jFuCIH8eyh0ZsAVw0G81Op
	 K5pTm8q0TOs10Oe69tbcZqN5Jnr350HoHLRsBbG3+EMUICQx277B2aNiAYhaOZ7qql6lo
	 PC4naCpy+WX7qv0mw9RzqWiAC8eMMece4eVvF3/A4lU+Uro72PnnZI2mH+LWKmTLi/8Ns
	 lc/VVIm9Gdjzl/RfV6V8vtCe5Pe+EY7l5LyAr3rXoUXp1KahQkl8qZ0aC/xNO25ERR70M
	 dD932AdQb97qxu2BPUdQU6Yi5bEe4OeFA0Di8T0F2Vi5g7AZEBk/QkXbiHj2V/9DUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2A2606A69C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2A2606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f53ed6a424so504165ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457969; x=1798062769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=pwBSoKCrQlMpx5GSaTn2r4YF0aTTuJU4IRseYxRk+6izGarme2Fx4IVCJxWv1A4PGR
         Tq5/SCmbzgf+nuG9KQsSEsueSXDQdpW+il50uBKAVovVx/68goj7QN/3zeDdf2fE4gTz
         G8BnNoU5oLV+f/VAX4LQ2PBjkvReEJ8snzGWg+jsuP84vyt5XUwYnjmMBJZLVvJ6ogHv
         Tooyj/iRfr5CH7a8w4V6MQNfyx+I/36iq7KrqUhDJXUX0kBinRrRunmSO/Qtp6rbrAu7
         VwCjD2vYpigCJ4/ipy/laFz2zMaKHnjmrTKpeDMUFPNKsvhUQ+2M2GknEBTNlwadx8aW
         jyNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457969; x=1798062769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=sUzILiDh6qw3XH/FwtIlsqBheApejqduYG50RND7cE/iBNXALVZhus7aDvT3euG/kF
         jGxINvEa0oWvlYrhSg7gfZMCs8Wq+xev5E/4FHvtlRfJMrq7IGjs4WvcclgsSyRB8tlJ
         Z1ewu6BaivhPTAHhElxm2mXqKCdf67MuC0WWzqJFgErc7xCKJcJqgHX+3QjX39pDtM51
         zoGtyhDyf3FyI/5qmlWRu57GMk69+hMMK+KcOK6l2y54xyEl8jla90DbzSd5ZeUnqtoo
         nDmsRGd97NeBmCW1tY0gORQeXBi5e3REaugF3NpvfTl3cZvrUjpW7UDl2igjlyNpy4xi
         AkRw==
X-Forwarded-Encrypted: i=1; AL+hErGMdISG1vehv9VE+BuQ+rwUid+sXM71pEnmUU5IgsBz+bsJwyhkQZFgwRTYCSp6b1ORIYBOnAW8bHy1+yCO@vger.kernel.org
X-Gm-Message-State: AB4q+uFFxfhHDp7hpw/USQ8MGmYMcxoOfsBdRYqXEVkqhb5tyjCuNx5v
	GtwU4ymn6INak9fqZn7SebVI8cvq8w23spDtHp9GVivM9Yx+bIHGm6Ko
X-Gm-Gg: AZFdTZcSWXQtXoK5TMVZwN+/bc+qNOkv9gK6jWGmdl8f0wY7oOw9D3b/8k91cxiNp8z
	WYLvNhNKu1wAtvDb3GibgI0iHxlIsgBB3RlN2XXnOZgeWAIE3rqwRj+5/AQONpcjbSgWWOHZkOT
	lskBODh44JqT7zyO4NIoux+aay9r8CPpBW2jz8S3GC8dHlhHOO0tHptdzKe1cfyUpyRqY8ylIKT
	YUi1Vc0Jh8rSlIsiUokwU9/hs2ASE4UGpYKt9dw21kWxqzNt1TgBvTNz9XXGSnmV78IrPaqklap
	VDcsafKsyXq5rHi0lT3XK5IopZsQ/38PhmJsxS6QuAtLbVwAFSyOuzSElnlTeKwZozlbhTUjWZu
	ulTAG0LG9/s+IcdrZJ1iRjXbA+6MN6cN3N/3bRnJe8q8O4CaNB8E4MbKfESKLmiKxmeCcjzfjW+
	sn90/AJv31PJezUR6+3GAedm46bHxWi1yvMpWbHlaCz75viSjkiOXed4faBTh/KVb/au3Ta2osr
	t1AQhRTWFY2TrR8Nf3ZT4JBR4IwqmBhWRqU4R2lgLcgVMcXaePN+5digexE8t6hh+45LKh5mwd0
	MvsYJM/a2fiBUkr7eZgChEtL/FpvYkIMnYv64ggDnNT3XjPVpP3iJ22Ua+l8CvdcOhoe7WGjjEx
	UhKANsZ9yyaBf4rw2STVzZ0bcVyHq/N/xoPX8UKNvI7fumpeko9fb68+N8nKVujK9Cqssa5mOqf
	P17BKkjUhc
X-Received: by 2002:a17:903:41c8:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f545d6b3f4mr583505ad.10.1797457968940;
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
Date: Thu, 17 Dec 2026 03:22:32 +0530
Message-ID: <20261216215233.1962-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261216215233.1962-1-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 (Snapdragon X2) has an embedded controller on I2C
at address 0x76. It runs the fan and the keyboard backlight, reports the
fan speed and its thermistor temperatures, and signals hotkeys and
backlight changes on an interrupt line.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml

diff --git a/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
new file mode 100644
index 0000000000..c87a378126
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HP OmniBook 5 16 Embedded Controller
+
+maintainers:
+  - Rahul Pon <theflyingrahul@gmail.com>
+
+description:
+  The embedded controller of the HP OmniBook 5 16 (Snapdragon X2), on an
+  I2C bus. It runs the fan and the keyboard backlight and reports the fan
+  speed and its thermistor temperatures. Its four thermistors can serve
+  as thermal sensors, indexed 0 to 3.
+
+properties:
+  compatible:
+    const: hp,omnibook-5-16-bf1xxx-ec
+
+  reg:
+    const: 0x76
+
+  interrupts:
+    description: The EC's event line, signalling hotkeys and backlight changes.
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@76 {
+            compatible = "hp,omnibook-5-16-bf1xxx-ec";
+            reg = <0x76>;
+            interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+            #thermal-sensor-cells = <1>;
+        };
+    };
+...
-- 
2.53.0

