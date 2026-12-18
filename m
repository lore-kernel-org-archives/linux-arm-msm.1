Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588178;
	b=Gy9t7OqCuiacMvNy91JJz48Pl2q4ZVlNIA+E12eshlV4q1mvsJRYeWQJ6KXkMIbPe5zI
	 AD4QyJWwSWrSW2SJyJzy7sLAqNppWS2PgD270H1oVf9l1VheyAqHStLOSBV1OqjikNbYv
	 5tJYyzZ1fM/c/R+WOd1Gj1XapLIolzZTIQsOfuAChQjm1CnA6RBRS9/lTYZT5TT42qaZl
	 uBCZF8t2Q8PwIzT2uKPxYzm6ruUNMW7SgVUsgtmnii0mgWkj2jDXd3BS4IhQkMaV041nQ
	 Jv4KRu0botVodfUnCsLl0kJOzKn2ULxb7itAA1H5e30T2K2GVqo5ydr2WxY8mhYP9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=owZkNLcRt/cEeGBHLhtn9nk3KJFpRbenytrkM99nsyQ=;
	b=owh/73ZQybj88ws+EPU1cwhqN2dY5h/u3NOVwy1YTvIQ/qJGWxP64YS2rDjz9XoCILmW
	 VBfyRubleNmjcBb7nXNjsPrho+EOiWymMCZCoKsbfssIWMuZfq2s0gssYGDEH2x+4mkxt
	 kSBey2KRqRPiOj9cXG3iOpzslWvppjIjKWySFfFlmJhvwbzaZacrInAp5OdWp9jM/P3ox
	 msXhridVS9mKQakRmL4lTb2roy8SvRLeT/0ASCL7PPPbYFdd0ZacH7ncPA11fUhXmM53N
	 KFVm76+vRh2EcZ2mn+ewO0wePHPBgmP8wqny4UQJj6bQ0YeVryOYICVHVMBZd6/bhBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RvqXpfiK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977D8606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977D8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RvqXpfiK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1248148f8f.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588176; x=1798192976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=owZkNLcRt/cEeGBHLhtn9nk3KJFpRbenytrkM99nsyQ=;
        b=RvqXpfiKUTcQSWV9zkLLp4qtOTrNIWBl1RpHZ9ljgRG6c40TIjzJnZDapvljKzhG6J
         GPWBpMNE5bI30wPbM8SX9p4DdceHSoOpg7h7SI8+t8z1HaeXN5b7nw0rd1LXUb2Mnwx9
         Od3MRRlI9GYO5/4sZsbyuI/SaD0P+pKZu4OJiqH+SX6rPgpaXUEyJY7k2cow9PK/6gry
         JoArDj3PY/WQsJxkpmXhgBqW770BpU9REBEmTIFGr8YS0MFExCryM6wJy6g5/w5BUHQg
         9hT7imTiBy3vWgT74MnQ+Waziu2va32sotiV93JITDCCSMIbDiw1YV2dHepagVc6QVKQ
         x6zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588176; x=1798192976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owZkNLcRt/cEeGBHLhtn9nk3KJFpRbenytrkM99nsyQ=;
        b=aQAKLFySafAIobxiA9Fq/ABWxnpXRGfyWCOzZ+UQCvnnO6gN42hvdzieJB6HeKge+2
         xD/TvHFG6T4+nPOYgRbW98CZrwtrmH+heP+JecoKR0sdadgcH1MgnaJO23gKB9iZCEFY
         mkTGeULwf2tgEyQ9fkWnDnfhq+q1Tr3wT56x/nc42HB7jHEBkMKu4o+QPRy3wBhEZRUO
         mNX0GcXcN2iyVFVknlwalhd+5Xm6FcfyNzlm3GSAxESVhY0z/cBc3kQ0EeOTtpDN69TW
         Md6+/Bo6FJoLWmablyrmNK4l1fHOeqjLrZ+DHdqw2ZA3sbqeD/HJ3cudgNItfrJvPdgt
         e9tw==
X-Gm-Message-State: AB4q+uEVvy0zOZneu6AwLCns53QUNgB79Kvl7SWXxaKgrWf7UwbzkZYO
	4Giz6RG1TGymY6T7wwcR8BmP27+t2NHNiw6UPU5EJfFubs3RjJeYcCYKAMw6jU7Y3/Rd7pHq2lM
	poZJU
X-Gm-Gg: AZFdTZdnYg0uLL5ykDKBiGGvH+FqjxMTuddJCMylA0WjRFkvK4GfHA1Nbrnj6Z+NDET
	IcZpQrsGRdGQI8MOb49EaPlfKL1MVzAEJKy31wnVck7bkSNJHkwQspGTkLhJZJ6kddxosppPZo4
	RVde0wyIOSqxqgD3JUxNRi4yysYW+ih0omQFlhvBdPRm7YXEUBFbyyZsXXxfvplaDNQCuVgofzB
	53wx3P+s8PdWK+6NziMtVUmvBE6CghiSVPuV6jmwwCSpXT02wm9LcieBxIH4nG86MkfV0AD11uM
	dAxXfbAVKi5XOlf+6k5sgPp94oGlvofxYaYsnzvTF/Prk258u5L+Jth0+o4RZwZUL7zRGl4z0TK
	GxQGXVPSELEfZoHvuZ4NYt4+yLfrZEeR33eHHuqkVjyGKyN3sspflFW96a4ArUMZt6nAJyt/9b7
	pILalgQC+nVd2s+5GIElPAnOYG8+nGkVBu9AucZZYHZgc3X1Ggn9r9S/6RDxNEtTO25zAtyXPyA
	7Zg0m/Yic+tEkAzavqf7QLB0NQle4kzHehg8dDNRRFODKp4wPoRnpsBJRyLa+IgBI2omnu8ACRb
	rcWp4LExiV7IYnn5Gtgj2jerOvuItF4OAE0pTMScckTfAw0URocxkYxKfMrQZMMiGG6K0gc=
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr83539035e9.3.1797588175827;
        Fri, 18 Dec 2026 02:02:55 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm322785765e9.10.2026.12.18.02.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:02:55 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:02:51 +0100
Subject: [PATCH v7 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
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
Message-Id: <20261218-topic-sm8650-el2-clks-v7-1-c1dd880dabb6@linaro.org>
References: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
In-Reply-To: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8987;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Qzk19abQnhAJNLUT3ksMSHgNORW+KjnUaRQpygLjV1g=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQTMjEC0MlTB/FwhwPtThpn7kSVwV8Dd37uu04zM
 1lRxO4+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUEzAAKCRB33NvayMhJ0bB+EA
 DIpd9kE5TVsgsnCVUO0AqupCDJ+O8A+Gg4y9GUx4V5KRcSpty/MsyRoY6g52b34BQxV4vrDd4iKjBL
 k4yWmmrf3v07GR5f1csIYha8kZMwt7aC0N9mCMfmwECagcwnUzGVb7IbwYsZqyQq5lDgxIs+CWmpl4
 CEMYXY13hZpegcgKnJ+C1KCUpynu5yAJ3N6RET1xGJDYE9vZUGcaMV/DnO0dsUURn9QW5YdzGGE0nb
 B+BDLsS0/ohFsOQ2xPjyy3ezWRmtrLHJA3dotvIKeT4B0/NbHBsDRwrJ22RJmZWS7KDemetLSZt2dV
 U1QojOkLDXCeuwu6e6Y7Ukw7eDTnvziUySiHEl+k/iMm6vOealSHhsjrS1Hd4wOXrkZz4zxub+TUJq
 bsE0k0f0FYJSDuf7L7DzMuIq0qNviRZPiaMGePYC09ulfbvhX8bJ9CcZtsW3RXqgVwt/py+62VdBqX
 +VFjT2B3PPHf7+8kBcR1cHR4YL3ikRu+3xt0UMnBEsNdlNmtRqKyZbL5V/9CjD7LpS+36CuY+qXzqh
 +VAbud5jCh3rqhUUveErpiMoYGNq7ie7Lq4JqkhWm9fYRAJlGT9+WrcyDlonDNpwQDORjtd9oZhJdi
 8StxHS02JzDArTIxRQv78CmJXCD6mdQ9gv8mYiiYEW7Fi8HhHepDnoYhQQmg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HM, core, audio and AON clock controllers need to be
described to drive audio from Linux without the ADSP firmware.

Document these clock controllers and add their clock & power domain ids.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  45 ++++++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  28 ++++
 3 files changed, 247 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
new file mode 100644
index 000000000000..deb51ba4c7e8
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
@@ -0,0 +1,174 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm LPASS Core & Audio Clock Controllers on SM8650
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description: |
+  Qualcomm LPASS HM, core, audio and AON clock controllers provide the clocks
+  and power domains of the Low Power Audio SubSystem (LPASS) on SM8650, used
+  when LPASS is driven by Linux instead of the ADSP firmware.
+
+  See also:
+    include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
+    include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
+
+properties:
+  compatible:
+    enum:
+      - qcom,sm8650-lpassaoncc
+      - qcom,sm8650-lpassaudiocc
+      - qcom,sm8650-lpasscorecc
+      - qcom,sm8650-lpasshm
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: bi_tcxo
+      - const: iface
+      - const: tx_mclk
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 1
+
+  '#power-domain-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - power-domains
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpasshm
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+        '#clock-cells': false
+      required:
+        - '#power-domain-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpasscorecc
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+        required-opps: false
+        '#power-domain-cells': false
+      required:
+        - '#clock-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpassaoncc
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          minItems: 2
+          maxItems: 2
+        required-opps: false
+      required:
+        - '#clock-cells'
+        - '#power-domain-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpassaudiocc
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+        required-opps: false
+        '#power-domain-cells': false
+      required:
+        - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
+    #include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    clock-controller@6bc0000 {
+        compatible = "qcom,sm8650-lpassaudiocc";
+        reg = <0x06bc0000 0x38000>;
+        clocks = <&bi_tcxo_div2>, <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
+                 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
+        clock-names = "bi_tcxo", "iface", "tx_mclk";
+        power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+        #clock-cells = <1>;
+    };
+
+    lpass_aon: clock-controller@6e00000 {
+        compatible = "qcom,sm8650-lpassaoncc";
+        reg = <0x06e00000 0x30000>;
+        clocks = <&bi_tcxo_div2>, <&lpass_core LPASS_CORE_CC_CORE_CLK>;
+        clock-names = "bi_tcxo", "iface";
+        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+        #clock-cells = <1>;
+        #power-domain-cells = <1>;
+    };
+
+    lpass_core: clock-controller@7b00000 {
+        compatible = "qcom,sm8650-lpasscorecc";
+        reg = <0x07b00000 0x58000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+        #clock-cells = <1>;
+    };
+
+    lpass_hm: clock-controller@7e00000 {
+        compatible = "qcom,sm8650-lpasshm";
+        reg = <0x07e00000 0xc000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&rpmhpd RPMHPD_LCX>;
+        required-opps = <&rpmhpd_opp_nom>;
+        #power-domain-cells = <1>;
+    };
+...
diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
new file mode 100644
index 000000000000..96cfe041d3dc
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/* Copyright (c) 2026 Linaro Ltd. */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_LPASS_AUDIO_CC_SM8650_H
+#define _DT_BINDINGS_CLK_QCOM_LPASS_AUDIO_CC_SM8650_H
+
+/* LPASS_AUDIO_CC clocks */
+#define LPASS_AUDIO_CC_CODEC_MEM_CLK			0
+#define LPASS_AUDIO_CC_CODEC_MEM0_CLK			1
+#define LPASS_AUDIO_CC_CODEC_MEM1_CLK			2
+#define LPASS_AUDIO_CC_CODEC_MEM2_CLK			3
+#define LPASS_AUDIO_CC_CODEC_MEM3_CLK			4
+#define LPASS_AUDIO_CC_RX_MCLK_CLK			5
+#define LPASS_AUDIO_CC_RX_MCLK_CLK_SRC			6
+#define LPASS_AUDIO_CC_TX_MCLK_RX_CLK			7
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK_SRC			8
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK			9
+#define LPASS_AUDIO_CC_WSA2_MCLK_CLK			10
+#define LPASS_AUDIO_CC_TX_MCLK_WSA_CLK			11
+#define LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK			12
+#define LPASS_AUDIO_CC_CDIV_RX_MCLK_DIV_CLK_SRC		13
+#define LPASS_AUDIO_CC_CDIV_WSA_MCLK_DIV_CLK_SRC	14
+#define LPASS_AUDIO_CC_EXT_IF1_CLK_SRC			15
+#define LPASS_AUDIO_CC_EXT_IF1_IBIT_CLK			16
+#define LPASS_AUDIO_CC_EXT_IF2_CLK_SRC			17
+#define LPASS_AUDIO_CC_EXT_IF2_IBIT_CLK			18
+#define LPASS_AUDIO_CC_EXT_IF4_CLK_SRC			19
+#define LPASS_AUDIO_CC_EXT_IF4_IBIT_CLK			20
+#define LPASS_AUDIO_CC_EXT_IF5_CLK_SRC			21
+#define LPASS_AUDIO_CC_EXT_IF5_IBIT_CLK			22
+
+/* LPASS_AON_CC clocks */
+#define LPASS_AON_CC_MAIN_RCG_CLK_SRC			0
+#define LPASS_AON_CC_AUDIO_HM_H_CLK			1
+#define LPASS_AON_CC_TX_MCLK_CLK_SRC			2
+#define LPASS_AON_CC_TX_MCLK_CLK			3
+#define LPASS_AON_CC_VA_MEM0_CLK			4
+#define LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC		5
+#define LPASS_AON_CC_EXT_IF1_CLK_SRC			6
+#define LPASS_AON_CC_EXT_IF1_IBIT_CLK			7
+
+/* LPASS_AON_CC power domains */
+#define LPASS_AON_CC_LPASS_AUDIO_HM_GDSC		0
+
+#endif
diff --git a/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
new file mode 100644
index 000000000000..68bcff789be0
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/* Copyright (c) 2026 Linaro Ltd. */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_LPASS_CORE_CC_SM8650_H
+#define _DT_BINDINGS_CLK_QCOM_LPASS_CORE_CC_SM8650_H
+
+/* LPASS_CORE_CC clocks */
+#define LPASS_CORE_CC_DIG_PLL                           0
+#define LPASS_CORE_CC_DIG_PLL_OUT_MAIN_DIV_CLK_SRC      1
+#define LPASS_CORE_CC_DIG_PLL_OUT_ODD                   2
+#define LPASS_CORE_CC_CORE_CLK                          3
+#define LPASS_CORE_CC_CORE_CLK_SRC                      4
+#define LPASS_CORE_CC_EXT_IF0_CLK_SRC                   5
+#define LPASS_CORE_CC_EXT_IF0_IBIT_CLK                  6
+#define LPASS_CORE_CC_EXT_IF1_CLK_SRC                   7
+#define LPASS_CORE_CC_EXT_IF1_IBIT_CLK                  8
+#define LPASS_CORE_CC_EXT_IF2_CLK_SRC                   9
+#define LPASS_CORE_CC_EXT_IF2_IBIT_CLK                  10
+#define LPASS_CORE_CC_LPM_CORE_CLK                      11
+#define LPASS_CORE_CC_LPM_MEM0_CORE_CLK                 12
+#define LPASS_CORE_CC_SYSNOC_MPORT_CORE_CLK             13
+#define LPASS_CORE_CC_EXT_MCLK0_CLK                     14
+#define LPASS_CORE_CC_EXT_MCLK0_CLK_SRC                 15
+
+/* LPASS Core power domains */
+#define LPASS_CORE_HM_GDSC				0
+
+#endif

-- 
2.34.1

