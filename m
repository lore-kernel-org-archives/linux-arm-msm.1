Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270307;
	b=EJYsy0Se4i407cx8XrKd2xkKbpryFPsnZyjMXmVE+XRSi5CW2Jd6mZvu9CVBwkK4Rari
	 rzWNhDOqOD8NJ+kTpRB5jRrF7L67WRKoWwFoicep9YcMM7mT1b05L/sIAkx0NdEh0ALq4
	 btovj/4QSMzgGdAFyjcfo2PrtXLIpTLlgWJmaBcgn9jz3EPqcF0Aj6SEl/wFCqOXR3hua
	 S2ghqIJejsUEqMS7GD4rPbfS0K27uk8hfvMdGjwV+4LW+ae2tbb0W6oZZKzLh4U49ri/W
	 EO+5U9w2SadmNZBANiRay1rBCZr1BKxp53nMwdAfsACQcN+dgj36MGTRLdYQd0cHyyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=G3CM492ALUIvNqvt1TMipWy71ABEgQVMr59OkIe2DP0=;
	b=YpNuVrKBK+Io5Q4zUEeFoGOGuNRz8XhL8L52zGOWIZSkZV8XdovfxKgc/fi2Fe10FAs4
	 x6CTR2GyNmBkztKPIHen7yJrih/F/Mr6C9O8ZyaEhWeQbS0vyLm7466hx+wSoongrbyTv
	 WCirH52hGFXZJvE9FL1urb3E3ih4yMz2bVboof2ofD7unz8PRA6NDEQJhcDsxLGc0KREH
	 ocfI5pVmnfgRCq+gd1qGMFcnhziuV4liJcPgKxv9Y6Ps17/8bgqpuNAmGZYenqrYpDkGn
	 dLq/ft5zuBwIhQ74r1dEbJ2pH8ka2DwrUSAnImfKIIq5RUkaQgLIOemNwdlBWubXWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AGpNs9Du;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5B4606A692
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF5B4606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AGpNs9Du
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2153357f8f.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797270302; x=1797875102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3CM492ALUIvNqvt1TMipWy71ABEgQVMr59OkIe2DP0=;
        b=AGpNs9DuwHcSndjC0HtVf73XnAyj6FFR2YTIzpp4OKsFKF3k+xJcU36296x8I0+6xD
         N0hePDdshcMPEJyyb2VfuBX4VTsZsUrhuoe2XrLPhsF8I6CU7mK1Va8wkbkPdA8ALJZi
         EdX7iDTolAs+7tycTA1W6+NBHe+BhlPbUEi3KkzuNvQt+JntuuFHvKGu27SU6dV0JTWh
         3q84qV86RpJIHIGvccQAmIe0ZzwKJQvQTbp+YKKjOZ5heATjy/3GUN5AmM9VFbNS4cvX
         +ihfFcnFEOiWlj40Ne3nb+UZv/29yQGJfuaOpMKnTiTD6pi19coRlZSHVvFmrZ1XDg2V
         hfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270302; x=1797875102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G3CM492ALUIvNqvt1TMipWy71ABEgQVMr59OkIe2DP0=;
        b=ATBLdCuQgWW31Wbj0ZxXrUY0DG9x+hQpTBlsuK7G1KJM9T1HpvIS8TfC8OFAiGm8IH
         TcXwiM+uJkxwhqEJe7EGIu+JunAlP7v7gjkrqIGgvfERDSTC/S5B1WYoJ918zzyYon02
         7M+gQv2QDDDW3MVDvv58YTrOxuTX7KLYKbvK99qV/EGdNlGm3NkP95sPAimQKJiCjLnt
         8Eh3T+gN+ASWZ3/uCNcT9Cd9tsdGMFnSimiK4W2gVGBm5nZRwa/MJwUHv2nrKA0HF4nj
         vpG9jH+xsV+8iZLqMz1b2gYABA0CUa65+0uVkC7RS4KRMY/ambJR32blM25HqK5DIqv7
         mRZg==
X-Gm-Message-State: AB4q+uFcgP1D8r3u8vmTx86zHKmmj0JLRLA5ZR73g1jpl7APZWo/ShvW
	42yB4lbud6I9JCjd6QoMNZIaC+wTnW9n0mm5GPEy2hNgye8ExVfOINXOi3zQTZvuwzE=
X-Gm-Gg: AZFdTZdsCgPL3wyZ43TgsXMC7LkyspgdFVIciYvSLPX57E84glLDSxRo2fmOlXDyY0N
	PWa31WpZO1T3y2lBh6wQskcuwsApGuXxFDMdd9GiUzFAJOaa9cW9ARM2ut8kxdru6KFGbcYDIwC
	Y2znra1ADS+dlu8asgCIkyVona/tPYK/9qnELTs0SGEN/GO/18MHgk9y+eS4Wm2jbfzfNrdw7N/
	DpUShBCJ3IeqUG3avVqrm95lYejWmAeYBpzywR+BoffZAgwS8/HfR4+vDcW2jOMmlzRIMTpljEb
	DJ8qhdOO0m3Qr6iVCESOyGrEtKbCB7j7uRmkKAeL03HJtagbrnYUzOZct9uK3O9P3VdfTR0fzGN
	XxqEknGPFscGxumkdzmvY3bhLjlg2rg80hCzYo0NCVzGLF94eOxXL7A0g3qAidmq7vBHQUdeq+r
	85ymWIpTx51bNyooMC2Y7JN23BA1N5TobkbfxY0lt3B88ipm/0/RYbkk3UK3u+Z9M+O6dBGVljA
	bfZrmFdEm9myAUAo8i8eXxKAjAdBcmOfzu83lwSTcYHingJlq3afbJhU1oO27EKTIsiBvNj9zOb
	lKmMHzn24fhpsLeedeXAeDZ5CSfBi2rZ6gV6GsZk+xwSinmJB18wpovmqFx0SHfo7Je8N+j7
X-Received: by 2002:a05:6000:4285:b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4e4e837ecc8mr11722087f8f.47.1797270301702;
        Mon, 14 Dec 2026 09:45:01 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10631923f8f.40.2026.12.14.09.45.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:45:01 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 14 Dec 2026 18:44:57 +0100
Subject: [PATCH v5 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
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
Message-Id: <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8969;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=GIXONok16+G69q9O09PE306Lf8bZFNipBpcREnMRaUQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrICsbZR10ehxy28kf6cjr5na+YjQS7Sviv8AHJCqy
 J8GF0O6JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayArGwAKCRB33NvayMhJ0c1vEA
 CUEdfXYp/SxmOa1JB4endELqb/Jv1gtI8IH0ia3iIWbfGYEzJIFaL+KGzHpvpB0JglD7/5BnFTvfcu
 zb/UYEi4Kf+IcecMGwlXegFs7zGvs/RNz7NMof1lGkC16YqsdN3eECVygwizbqpJnq2mdk7bh6Q+WB
 ymy09cvfaeY6I03e/iLHrWblpcU6HBVRKk4bkWLkZg+LEwdGDuwWlvtf8BYPaagC4XwkvLxOnzdWHq
 iTKvwE/wJsqB5gCJcTI1wTJBnKOpFyhE8hNenxcaLpdkNpHJJLX2+l2wgLqcKxKrrHbvWEcDUT/uyf
 i+uWLtqCvPUiT5xPygVFlKCMxz1OziGDas41ovnOzg1Lzi3eDCBefDr4wACGmhCTMfFLpaVhQmGP+J
 531eT21Cwk+2iU/IG3ouJVh6tUW+tlPOXl9iDTijCl0/ESgCRgabQKBVOwvFQPxN7FWKvTxHW5Y9Ux
 wOhFfGHiX870jOIWLL/OhmTBOlnRi9OrRT5Q+faRsilBFC8iSBQKJ62Dn51v/ljXaO9YrZYoyMZLtq
 0o4TAo4JjeGc2Jh0OCYesXo+hszCBm3PFEVqJrE2FIVN9erBBgTpThwNiIjXW2HLSII+5Z8ZCHBTbD
 s+cj3NyAxY0/4YKWiIO2EZG5Qkm2xd8b3TF5dpGfEodeNClrsSI1bAvDG/6Q==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HM, core, audio and AON clock controllers need to be
described to drive audio from Linux without the ADSP firmware.

Document these clock controllers and add their clock & power domain ids.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 170 +++++++++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
 3 files changed, 247 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
new file mode 100644
index 000000000000..6d8d3f303e2b
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
@@ -0,0 +1,170 @@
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
+  - '#clock-cells'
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
+        reg = <0x07e00000 0xa000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&rpmhpd RPMHPD_LCX>;
+        required-opps = <&rpmhpd_opp_nom>;
+        #clock-cells = <1>;
+        #power-domain-cells = <1>;
+    };
+...
diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
new file mode 100644
index 000000000000..1e37ea2cbef9
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2021, The Linux Foundation. All rights reserved.
+ */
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
index 000000000000..2849729a2e56
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2021, The Linux Foundation. All rights reserved.
+ */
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

