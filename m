Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399610;
	b=mPPxF+UIoBNbNqv3njk9hH8jt3Dhj2DlDxTQhXbJ94SWEXUmv47A38E6H0ylVS99mp51
	 gykTsXFDfoc6VhrQJ+VrxVngSjDu15IqfP3GRaq4VJi9CCqiKr7WefLpvwE1yJkUg6Kg0
	 3MWhPSd/MuDEickQxl52vriEnicuZL5rU21IsYE3aL9BViQw1i6ndUBwMC+TEnisAUheg
	 fmFCdO7URooITrbgCWF/AaMcIx/ckJi4x0cCnlMjFxsYWWtfxcKXz02jzUuMwRzaaPsyn
	 ntfxYSZVzQLoEupusyPaI+koJHgFBQS3q3/BaFNUwJfxQah0QVewIFlmITrsQ0wI6fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
	b=nLJpY+CYcqXXFkHEDUNRAUPE6lKwPiXu4Le+rm2GExHU6Ua1/mr37IjzRUxH4zeBvHMz
	 3RlVx4oE9k0nzlfngCe4ZDs0zwOR4KvYQ5n2pLV5Tbo018/LAHMFzAzyKUC93XhiSQhn9
	 ozr2kDEthDSKRqCkNEdqNkLkagBm0H+bGhxgqP3+Wez0y0SeMPP5rSmiag+9J8gKIMQj4
	 1JPM6E45m/pDDLTfhirl5MTOD3WDfNoePOXL+iGWgtwx+ZcbjCTvi3LOMB0h5YvT9GD71
	 C/5SmMlxnsboCt3DW9OrOQqBAhttjbR0PvsYBYwTgSz3qlc1FVk4V60n3HBK2KB8QWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F5F60A261A
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F5F60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so963614f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399608; x=1797004408; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=GmP8+HXXZ7AbK4JaE5rKaOjqC3eDoFk1+1r8KbtxjOJDGmaADt3LnJRD4k9jKMUo8l
         bUjro2KEzyCZekgU7nz/B3GnzT4qr7X8yLPojhC+8afPa3+aWVXK/MnQDqXmsUekbnGo
         8U6ejGk7wrgkQVktuUSEyB5fLvnhZACzzzff+jjQ3394SkO3EjzXshhqhACveqLkGoWI
         JKGIYviku0FssLF7REhKKHa2VsjM4UkFYgWQGf8egVvxwveP9Aw1G27c2Yrh8yqw121x
         OlwcVtVIvMLYQjDDTwltzeXJH8c29Fiy/jPGjmJktAm+j5GisL5JFf8kyepIK9qXmVlZ
         XdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399608; x=1797004408;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=J9JbS70l/RhMFfzYwtBtlltX30nRdvvw9zzRFbKiXqLsUcfLEoef051rWPp1cJvtwT
         DsEA1mOhSfmiIf6kn/293SPaSBHOVjBK/85RK6CPniuDQmIKn9Kaaj0ReyaksVjayJgo
         3XaOqg6mnB6oj1K3gWxa92L66DgWX2xw4v9DLyl3fWe8XnepGkHpc+F4UokwhP+ksOus
         p/nInpFkU0Jf0qtZA6NHZODvy1xgUkYh9MqOv8J8Sncyh/AvrwYTXoI6OewkwBTqf4bZ
         Cjz+AF7AtjxIL24HiPk0vNNcmIaAsUa9cg98M7sE1yptPMUmZZm4iqTlFVN+9/JUY6KI
         oFkA==
X-Forwarded-Encrypted: i=1; AL+hErFqL3SFimyxyDpx6lEtBp/ABNeC3NcaTkt9RQ0tFrZmnHL65kX67Y9kr0m1LikhqGhsooZhCeehviTJmC7K@vger.kernel.org
X-Gm-Message-State: AB4q+uGcjaHlmXq8bRxQCkOQtpQduc343w/mp3vbmCnQB2kZs2xRd4gC
	69bKzscvXrOJNECYaCREeVdQBtyDzcv49VC5XOSoj1xyyDzgVnrvgkEyDZbhNBMxJnM=
X-Gm-Gg: AZFdTZc7y6+8z0pkYemPdOf1jLAKhKGQnky66okk7NrcFBKNG/z26s8gHKVdgULG3aL
	g/dKxvs1KKwyvCNyb1ObEYrh3VvfPjz3YZNstep7Dh2x5orOtQS3R6Nk0mRiLJu9coQKs1Ngj9e
	PPPFl4SNDhwy22LWBibIsL+7iCWo7E/rm1vzZVGsJqijcG9C0vQ5a/x1l1j6yN0sabo/vEDHL1B
	SdapJoCsRQKyXoAyD7K2Z+yo/XFlKV2Ar7AwUI4KmH15kY1e0nhDu7GpUdNJEDBtj65RRx1iPNk
	rMwU6fpFqGTuVYCXvBI5udYs+WEiZjGd9j577nWXWDRjM0UWt9FSAU5BHn8IYZkqOz3921hnM8Y
	BighUzxP8dngzG6+6Q7aWbpSpHT+KY2If03FNZ37xBHajPKkSVVUZaVKfL++l2TIkwb5qJTK8VF
	kbX26is9DKDpAhn2XHLVxRfjya/hFsTEeshmTXUM0C7E+3M2/WbsRDvZdLy99Dj7GCsoYMBES3l
	o/kL0Z8KSAecMjhgCNkTeN4rQlioba8sUd4fSJ9LoyNYJffHNxyLmX8bqAXmnhVLoQhGaZ8GU3+
	IFgB6qpu9gm2icC0bMg6z0bbAHhsk8f7v3rXMAdSLj7TXzsyfg==
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr4350055f8f.44.1796399607977;
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:14 +0100
Subject: [PATCH v3 06/19] ASoC: dt-bindings: qcom,lpass-cpu: document the
 SM8650 LPASS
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
Message-Id: <20261204-topic-sm8650-el2-v3-6-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3708;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=bULZy5kNz8tOJ5AClQBv9Ib8hoAuvrQ3kPpn1OA6mWk=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsEbDo57KpPoUnyRGsv2nJJEiJbw86dDTPyisE
 oI7hgT2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0VdOD/
 9COtBM3I4hbW761mfvgQplKHdXlUcKlS+PZ+gb27+DfXQW8XCPmjN+VnnSR50w5yTdtYkyD9IBJSRZ
 YVIPhK1oSRJpNxRElYmhUhpZ4hwTFjs0xCTOnO36k8WK+KcuC5QRAHui1QfUHCEqZqyn3/7r3Nstao
 dRP4/3e8Ssgkoz9X0gWqjV+gpHZdUY995zZjaef2czCGQYMclHHQdN/3EN0TofJj/fon63nJ8copdh
 I35bwAOsqg7QvLTJdRFINdunl/eHpjin64MV7mwrnFPZ9wfHs4yvkkEuICID9ImE7jWk6OXk8qM93k
 wfdrvKbZ7L1OUjj0F8cBfHJhBmimuG9P4EHfzbmt7MPrO8mOTLNNt05plcgHOoFWwPH/G3AIFqke7X
 7iMiRWP/KKTdO/M0ZSTPuIbflC/xa8nUPI8XV+eZp0uNwb7VpMrxXf6YmG906d+YhGOAL0d+1OC51g
 9hO1zNgEVTbZ2lWxMpKeNuuHwWyrm+/tS1/5sejqOhEOdSyFGdqmtc3cSmrsrH+82Es0SorEt4eQO1
 xF54fay1pCaLU463Ag1dvxUUVvUAFqgY87IoTylRkk7LFolQfqILjs8/yog1/mxh6/VkpQr4lS2ke6
 pPYr405C1lcmIpVRWCgTRrBd9xm2jhlcSRJa8xCWstjjDi/GoEpc2fQ5evDw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS can be driven by Linux through lpass-cpu, with extra LPAIF
instances, LPMs and clocks compared to the other SoCs.

Document the SM8650 LPASS CPU registers, clocks and interrupts.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../devicetree/bindings/sound/qcom,lpass-cpu.yaml  | 74 ++++++++++++++++++++--
 1 file changed, 68 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
index 3a559bd07a79..f431173a0e88 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
@@ -23,32 +23,33 @@ properties:
       - qcom,apq8016-lpass-cpu
       - qcom,sc7180-lpass-cpu
       - qcom,sc7280-lpass-cpu
+      - qcom,sm8650-lpass-cpu
 
   reg:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
     description: LPAIF core registers
 
   reg-names:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
 
   clocks:
     minItems: 3
-    maxItems: 10
+    maxItems: 16
 
   clock-names:
     minItems: 1
-    maxItems: 10
+    maxItems: 16
 
   interrupts:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
     description: LPAIF DMA buffer interrupt
 
   interrupt-names:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
   qcom,adsp:
     $ref: /schemas/types.yaml#/definitions/phandle
@@ -59,6 +60,8 @@ properties:
     maxItems: 3
     description: Phandle to apps_smmu node with sid mask
 
+  dma-coherent: true
+
   power-domains:
     maxItems: 1
 
@@ -241,6 +244,65 @@ allOf:
         - iommus
         - power-domains
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpass-cpu
+
+    then:
+      properties:
+        clocks:
+          minItems: 16
+          maxItems: 16
+        clock-names:
+          items:
+            - const: aon_cc_audio_hm_h
+            - const: core_cc_sysnoc_mport_core
+            - const: core_cc_ext_mclk0
+            - const: core_cc_ext_if0_ibit
+            - const: core_cc_ext_if1_ibit
+            - const: aon_cc_ext_if1_ibit
+            - const: audio_cc_ext_if1_ibit
+            - const: audio_cc_ext_if2_ibit
+            - const: audio_cc_ext_if4_ibit
+            - const: audio_cc_ext_if5_ibit
+            - const: audio_cc_codec_mem
+            - const: audio_cc_codec_mem0
+            - const: audio_cc_codec_mem1
+            - const: audio_cc_codec_mem2
+            - const: audio_cc_codec_mem3
+            - const: aon_cc_va_mem0
+        reg:
+          minItems: 8
+          maxItems: 8
+        reg-names:
+          items:
+            - const: lpass-hdmiif
+            - const: lpass-lpaif
+            - const: lpass-rxtx-cdc-dma-lpm
+            - const: lpass-rxtx-lpaif
+            - const: lpass-va-lpaif
+            - const: lpass-va-cdc-dma-lpm
+            - const: lpass-wsa-lpaif
+            - const: lpass-aud-lpaif
+        interrupts:
+          minItems: 6
+          maxItems: 6
+        interrupt-names:
+          items:
+            - const: lpass-irq-lpaif
+            - const: lpass-irq-hdmi
+            - const: lpass-irq-vaif
+            - const: lpass-irq-rxtxif
+            - const: lpass-irq-wsaif
+            - const: lpass-irq-audif
+        power-domain-names: false
+
+      required:
+        - iommus
+        - power-domains
+
 examples:
   - |
     #include <dt-bindings/sound/sc7180-lpass.h>

-- 
2.34.1

