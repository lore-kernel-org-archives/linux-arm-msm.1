Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399609;
	b=QuE5p9KhwDPc9WTN3wl4ARWNzELVsusm9XyKAL/zR9aA7XrO098f74Mb9KsH4E3jYu8g
	 xpMsD8ypcWl8uplHF3PdDVGfHqnvgPhVNfBBxCCLgBIhBe3E6R5xPIL2wWA/fFJy+bL2r
	 8qBEAonOmNPSQAslWiXHg2UA+a0IUWFZeEj/JKDOXWDTk4qyNF//GHD/NSnLG3ajxpomQ
	 4P50gOM0raOGH1sEkHk14kSvgEVXGdTM18/FP23tY0qYIMOXjRAqsJz6j8l1a35jmhlut
	 wIeZzcA90XPD48IJHENerVPYgUMP2Es462XG5y0ZMJqeTJCfPRFXXYA8e7X/uHKLepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Jntyle5OgRJ+hT8ZRNEXVS+S8cAzXixIAJUohDxAM3s=;
	b=Xpm5SIjeXHYnW46NrkE+0f2G7e/+Gl1+iJqyESfOW/Nr9ZGTTBD8NZ5xPsYKSpMNAuJR
	 1YpUkTNFeFcNQ1cjiTBuk8FKt/AoqgKj6Yk3g6UFQ4S8E3EUGcVTgevkBmSjtXMYqCvpY
	 /oqplaGPEREDY8XXoQAi9e8XqySZFbcwRvhN/ubFlvpJhq4gArQ7+4lxi2T/IcAvBuIyu
	 X9H8bR6sDeg1f9vZTdu/ErJN44Ohp13Rl4nMi0Ep3VCdtHJLe8hVn/rUewWPkdX539tHE
	 HKPbjffwkUA59CY+3Y5kTvhnbbjPx8OaPhSbu+N5434Q/aZfNhQKGYXnzi6FSLar5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ePn7fCPz;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA5F60A2602
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA5F60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ePn7fCPz
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so782804f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399607; x=1797004407; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jntyle5OgRJ+hT8ZRNEXVS+S8cAzXixIAJUohDxAM3s=;
        b=ePn7fCPzX4V/myYaWg2IuIPX4XAU7VURXjIosfD2/cKJWbTD9kehzzr/WOVE/qEkml
         lQe0wys7xZC7Nenthg1/PBlnYASJ7XG3MTV4+KYIFDkSBSNEV2aWrd7H8sGtuQcFMdQq
         EPFS0R5nK3exX44GuqBagNZ2jNilHXdVd01JfKZEWw3QeaTNgEV51e+wehi52dD3WIOk
         D4oRz8bDtyPk+gRbvgzgOhfEw8PuVmwhP72Hn6WUU0sPB/FDwol3TJRqxq3YZm0Wgzr7
         TCG5RrbNM7SncN93MfRFb2xj4wZK9sgLQzFngIPpMyN94e1ulHEokwCNLCJIz8XdVqL1
         +SuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399607; x=1797004407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jntyle5OgRJ+hT8ZRNEXVS+S8cAzXixIAJUohDxAM3s=;
        b=eOxJmvsRCSlITSeA2/v2pXeM3l2ZTf81XTN3WWAcD1FSwz7GdSSNR8/01CpOcUjEfM
         kN44ScihfHsSKiqq+Y9afuP8/Bs//d7LA56FsCzNwi4X/XpnUa2QVReoLvGpu5AKvFCx
         m98xhZMdMqC1KpQ71yghMv5AfV4ZcdYQ8rXDPRWeRqb9T+0s2J25JrHblUN3e9YQy1dM
         Q18LZ5gmCVbJVzXrh4z+YGtNJ5bbeCMdaWGzmebfJmwux9GZiUq1n9qsTXqDpRhD/zxM
         UiUOWOcOD+iET8KKKljYKsCJ76ZHRxfIlafSDCuyAubH8oTSTsIQ/L8OBHU8gb2iwZtr
         wo9A==
X-Forwarded-Encrypted: i=1; AL+hErEXXDxyVYHiuvygHh5g3LZ6zWKcyr1dGaEE5kag0pr76ggbBIKSDKig2lBEvgiT1KJSWk+YEMo+IQP+iNLj@vger.kernel.org
X-Gm-Message-State: AB4q+uHiU+NerHfOAg7DbiqhehhIwsj3q+L8TYKTIAU2srTL69monQc3
	r/RqhB1Vfu++YLwLomTAoaMUVazox+NZ1HDlo501GlF36FOjpbSs7sI6+1GJCId8rxU=
X-Gm-Gg: AZFdTZfWfCbdtZDKkgW1gDcB5QO+HRZE1vVPMcezdrCHqax/JQKDVtN1xXLiaRkzY01
	BEx69kBKwqpbiYlh9LSLVbQDZgoMDAB/LkHrlNgsgjcuuH58AAgZUDpF9GQId273KOg2Mafm48Y
	NM2eeSq4A22YHcOj9/5Fk+bpMpwLnPeXvRhN2euj7xORF/GHbi8e4uMW3edM4UoDPbSOJtimH92
	DIJLHFmRbPh+PXERVXTTX0WLCzkn22IXsBtsHtXCi+9Ouqd8qP7dauuXV6O0/ueyoX49bx31E0b
	KcBm8Qxdmaj/KuqMFNui/7RF38J3Mx4J+W2Wl8j6pryOOIuYKWo264dra+PazTa7pBoVUzo8PPK
	DtgV91r99fA4LPxOF2pTSZIfm0vT6eZ8GR5LNdmEUWxGloyM/p+fxgYGUUMJuynCmoVQsGVjYAG
	xI6XOtsH9Qlob4ShE9oACnhrfAD8LAKi/6ncyz4PM0TUHfZq5z5ssv5qbR11/YxRgZaPbIqRE7p
	Q8WuYslLk/rz1i0DmVlBfopC+x0e2fDdJr8u4aDiNlMl6rnB07ZuitNiil4ERgolaUjpPyS5yJD
	SMhNEkGW7gOxEBvrkOozq/PCcLi+VlNXly5Po7JJxIrK4IrQZQ==
X-Received: by 2002:a05:6000:2608:b0:4aa:f018:e063 with SMTP id ffacd0b85a97d-4d1e909a750mr4125514f8f.24.1796399607142;
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:26 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:13 +0100
Subject: [PATCH v3 05/19] ASoC: dt-bindings: qcom,lpass-*-macro: document
 less clock when ADSP is not used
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
Message-Id: <20261204-topic-sm8650-el2-v3-5-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5435;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=8mrtUqFKUzfZOV1fU+rwzVsNqmnbPbH2N59Ci1ppssQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHrrWbD+xqWrXYnE2cI5/23P81x9FNLJTI5Q1/y
 FsLgaXKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6wAKCRB33NvayMhJ0fxoD/
 9oTxx7FGOuI525vr7Pu3EqokIUbT3AkOygX4MUK46+sgFy33cnZqu3kv0a3LGUoqdG3meWHbT3G6Nj
 FPxdGbTOmXV5tto5M1Uc6mouJzEqNKjZh1qGZ3w+0VJ20Gzi8T/RVwduWRbj+HMTGGqcEUwslWOmBJ
 ln/Ljbs+2dxojvsxu9r4CwEa3c3w4y5ZpEHHr4kAZKXO3qpt1AkMeBo4kLVmoq6l9I0x4Bv7YY1Z84
 1BmEGsOhKMeekdS+TrhiQr6Shzi/Zfe1kmnC5nq3mMoYLNWrUgttSGQ0hcu0j32BhcGhXwkNN+qIbz
 YsBt+9p1r/mVAL6Oizrq/K8udGKfNDHLalhfPNzmVFs+TLq12vJW9fHh7xuvB/vBdxFfEZMzaoN7p3
 bvgVOXuLC8C+vSaM65b5NHspv+uo5RuWqXSlMVfN6d5Hw7TdY/driWIxO/kWcl4K4doWHIXTAwcVP2
 pOE+PagVaUpmm/L5h3+QUaY+5CCSX5tjJB+sTFEpxexdxY4/i0h0eA8sZCcnjaVMIddarU0aFdZ/AE
 YfeRxyJ6nysYiHQHfeVl2/MEyNrT+ax+EYv5PLxcJrZuLuPjblO9hY+MkPpabiVYiy7Uq/LOQlyo/+
 gRIYT717TO4Q1Ykn4W5dglkN+gJ5SYKuJ1dU1VQvch+0S/Im/1H7tDbcZ+UA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On platforms where the ADSP is not used and the RX/TX/VA/WSA macros
are entirely handled by the OS, the macros blocks requires a different
set of clocks and power-domains to replace the clocks exposed by the
ADSP firmware interface.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml        | 17 ++++++++-----
 .../bindings/sound/qcom,lpass-tx-macro.yaml        | 20 +++++++++------
 .../bindings/sound/qcom,lpass-va-macro.yaml        | 13 ++++++----
 .../bindings/sound/qcom,lpass-wsa-macro.yaml       | 29 ++++++++++++++++------
 4 files changed, 52 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 5e1940fc3e9f..fc00ce1e739f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -134,14 +134,19 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 4
+          minItems: 3
           maxItems: 4
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
-            - const: fsgen
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+                - const: fsgen
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
+                - const: macro
+                - const: fsgen
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 6f5648a973cd..093343f96f67 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -42,11 +42,11 @@ properties:
     const: 0
 
   clocks:
-    minItems: 3
+    minItems: 2
     maxItems: 5
 
   clock-names:
-    minItems: 3
+    minItems: 2
     maxItems: 5
 
   clock-output-names:
@@ -138,14 +138,18 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 4
+          minItems: 2
           maxItems: 4
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
-            - const: fsgen
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+                - const: fsgen
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
+                - const: fsgen
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index a5466e61b0b1..3f8d0b4cbde2 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -163,13 +163,16 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 3
+          minItems: 1
           maxItems: 3
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml
index 9fedd80532e2..432839f05c58 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml
@@ -38,16 +38,24 @@ properties:
     const: 0
 
   clocks:
-    minItems: 4
+    minItems: 3
     maxItems: 6
 
   clock-names:
-    minItems: 4
+    minItems: 3
     maxItems: 6
 
   clock-output-names:
     maxItems: 1
 
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: macro
+      - const: dcodec
+
   qcom,dmic-sample-rate:
     description: dmic sample rate
     $ref: /schemas/types.yaml#/definitions/uint32
@@ -93,14 +101,19 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 4
+          minItems: 3
           maxItems: 4
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
-            - const: fsgen
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+                - const: fsgen
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
+                - const: macro
+                - const: fsgen
 
 unevaluatedProperties: false
 

-- 
2.34.1

