Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893132;
	b=STlqXAd3xhyyCAF9OM/cx/ujsOzMsvhx/Tq/CiCAXD/r42XMPwlQJK5l6SX/da5eR5Jg
	 K19mcu5nbd1r+34yoCEqg+HkRtu7NIz4HOPiXPg+8GiqX2IdFjb8Hw/TFMtBHQVJvXIhE
	 3iG+5Ixomw7XgiIqlddXAxxPvy9bAzaWamqXLCGED6znGn1jo8ntkiMXSttEh1EGvmR1C
	 iXXf3Ti4mS/+EsNu1jmL4Gnu11MTSb+IUSSFpLMUE4Y5Sl5gGaPeniaIw5+sLw6k/M+gR
	 Otl1O162DOI7eLa1P8ZOvm00HOFVDrf0H2t9XnFJSqyF9U3bd7UALQOGl3U3Lhn/V/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=UGDj2E58eoa9rAQjmjESfMUv135LV94/Jm36B/POSEg=;
	b=2M9+CMMLIObhNoMaqDWeYfjgabSAL5MEwVuMH3z21hjUic3/DNbS6S7Sn+h+m9L/BPq0
	 AjP/GMsRCDowoDGBh5JLiykas2+6rYKjEYe30o/PWVlysgxzGqhr0GrrrRDpR0g57SkH2
	 ipSA6wDRteBCs8hdBY41YinTG0+yqeQqCrAV41SS3upITLAIUapg63r4/51HqndXvll6S
	 knBKmVNytNvceHceGrdPCDpvrFlfCKVbw8l5/r2lJXgBYWx2zw6y2JXP9rVMhC4pd2Wtm
	 P22/CthSK/OcWjkOT/zlq9+IVNIHqB6Z3EtdpUSgxwfD5PljskRQ9WIhtAeunbdZNaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qgiflnpe;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1176F606A335
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1176F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qgiflnpe
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so320473f8f.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796893130; x=1797497930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGDj2E58eoa9rAQjmjESfMUv135LV94/Jm36B/POSEg=;
        b=qgiflnpeG4y0jaz7FckUGYnChXLWCT/bgG5zMInYUGVTcMObJmBOKunB5ijMSZTIZn
         /M530v/KsVp7h32Fzda5x8OKho3Tctpj0EClCt2s9qQzz4ArSEpgmblPJgDP87H310HR
         L5cIsqXPjPXzvKdkh+zAR2HmwWvcirV3KWgZnwVMkDIVDDpjMA0RTMvd5dLkxwKEoyLO
         TSKQN6hTRlc96N7i2iqtoFT57oD+dsH9AZfgvBfemfnAg8mqbmwVtfaRIhhm3ciXcr5X
         UGtZeSpOkb5Bn7ZDBJtQ1KeAWhZ5Lj68FisxfFTbgi2eGQWlTx0MK9cLJetcPe6f1T0I
         07rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893130; x=1797497930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGDj2E58eoa9rAQjmjESfMUv135LV94/Jm36B/POSEg=;
        b=PlrLaJrYATlmbKV94jpridlKnpBJqgds2FJhUnLuY8QzWppbkekhkIvEdEidr5X5qi
         zcClymp22gOWUT6sMNj24KOwdZ3+pL0yzlEYj7Q+VfWdT9a+GaM4lsmmAsAxb28ZmBZF
         v3Gb97CYVBNGz2Lvo5MsXT0RzzbnNRct5uNyxstXd3p8ULPHHacFjsBzHvy2yCqwgwF7
         uGgp9frz/KxKuhW5CAlbybiXouWPNBuyUKDJn+JgV93FWU9qdrxg0PQNwbT1WumSXpkm
         +qokGSlw1+73aPAe5tdZ44CzmQE3TOS23DZt0BOvqwGQv9tpqawyVM4T2GNelDn0Rp8i
         r6ng==
X-Gm-Message-State: AB4q+uGtccyQI7sTApqKnYyPB8FdwkLPcj6baUT7afguoOx2APIAOtfj
	69KCxJyHw8q+p3iHZJtFI1ThOm44ppXFyw/qmuiNAmx7l+4KD3avvJhyOKELGNpX6uU=
X-Gm-Gg: AZFdTZcFPVWi5kFl8J5tseF5J2aIfkw+01OGKeu94NjErQCpTfCRH8aY/jt9JxF76H+
	YquZHco4lM5UYg8nUEeLS95kPeUwFb2/7aeOhzL404HOmkQlxxvDKhMubJo8NMeLukZ4C070k8k
	/YWksm9PYjBoap1YcLvrFdtDkdKE0NjHHt/j2eNN/LJMzS3JyNEJMOrLDnsbS2+7bsSTHd4A9no
	mGdGwN1pnfm56dVYG/GGAUspF4x3UQ6VeOCTbjCjBv45TmJHPKwCuxzTyCs8GhE48GjP2ua7Pw6
	Jtf7f/A186id8NQDNUM3w5ZkOejzdiaqV5tFVgFVxFxOlgqG2C7gariF0eyAe9Zbz9KGWfdVla1
	aseGAjIL9DRaEZfzaxZ2Ou4x+kUoE0LOAi5oUYD3W5oaJG+akkWSB1lPAio0BmijAPh4YkqVL3V
	DfgSusl5K7aUEcH8HQAZz5CkOMTe0GGFUlxsZFpLJFsxaaH+MFaneVpaTFe1LZ9pBcKApzku9xr
	TRv9Ub6DX12DhhS0a3qbNd/ORc9gT4r0jhCJFIbWVTqW/7zCVrDY/vZti5ame81dtpYX2xLApfH
	bS+fdE0rc+tfug5zA9fSEsrCbByZPXkyIMLsuwbEExQ1kgt8b1I=
X-Received: by 2002:a05:6000:29c8:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4e0410c270bmr6534907f8f.7.1796893130144;
        Thu, 10 Dec 2026 00:58:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e22346a2e3sm2557537f8f.13.2026.12.10.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:58:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 09:58:45 +0100
Subject: [PATCH v4 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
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
Message-Id: <20261210-topic-sm8650-el2-clks-v4-1-6f67aecea077@linaro.org>
References: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
In-Reply-To: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9089;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=6S3wbOjw5JpSy+PSiEiHItyorlvy1vDhydLJddA7iMk=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGmnHF7vCYehKLVMdUckclTzVlnnsTlhD/Rm2oY0a
 jbiaonKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxppxwAKCRB33NvayMhJ0cMXEA
 DMFZo9BYgnRFcwGOd6NPgIApl7QiJX/z7p2QjCtVHxKOfKWo30HkidpLQ8Q20/Phg63/d6FEa4crWB
 HwZZOQVUgxzqdnmxfKl87UAvgeVrVeQEnVIdTramJb/sARzj+JCUG+7d9pUHTLr3iX31MtBViXzxl8
 oxxz5SDQSk0mqpA+TXxmP2vXqdidoEYtcAtQJUWoKInQ/nNNHFHYa/B4OZYKsiO5Ng/M7DwYafLTv9
 zng/aOJc4tl9V47ZXb+SuGF9nH5D1Fz6mumzTG5+hQbwD5wBNZPC2bUAqpJnNVm4FTk1E7BtBDMtR5
 DaunEdYLJRM/GMm/C3rtgGByFoebTtfHDC6XNEGfHjke5N/AtBHfIyUa1FzlivLD0mRjEZ8HyTQIH+
 sei6Z0nuRRosbRfAAIxMFGGZlic8wQiJHH1J8XfRvAEJa/LDuw4m2Kutke+Y/wCrakJkdVIjUsnlZK
 JKzfPGa5pkVglC0m37vZYt+B9hFH77EKMsheLBtt5NG0olY/dXaXbi95app78yaHbYw6+nsiNJ3GR5
 2PL1XN0S1WB2xa+fHh4KBWHndsyYreZAmZ2d2V44+WeKaFH8QA4/SL/28iiXpAfiCoABkgrYR0MSXg
 3bQX1Z4js+lPSJe71cyOOtPP1EMYf1qIi7t/+jmIxHHSkIbvi4S6kXeCViwg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HM, core, audio and AON clock controllers need to be
described to drive audio from Linux without the ADSP firmware.

Document these clock controllers and add their clock & power domain ids.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 175 +++++++++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
 3 files changed, 252 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
new file mode 100644
index 000000000000..de8a621da007
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
@@ -0,0 +1,175 @@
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
+        - power-domains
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
+        - power-domains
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
+        - power-domains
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
+        - power-domains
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

