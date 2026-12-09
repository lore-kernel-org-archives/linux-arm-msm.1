Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830368;
	b=e6etKtHHYyFhBEA6OBGMgk9Xdsb0VKTyxvxoBoxiFqKi+HyhDTcus+nO8kssgNeQDKVf
	 sMqXGTnJuL4lWar6z8y2rOTYzU/ut74HuEiC99R71o7wF2tKMoqhsBXv1WsraiWtHv04w
	 Li66tydFSlNAhC+L5e5CvdqrAvkvyZGpciYgh8EUVrOCP2RGHF0ZdNkKaUnw/TMs/x6vF
	 i3ST240qB/XexsjPwkzD7B/jITCh8q6yuiu0LpTEbRdyqa7tcnSYGJHTAMPT+MCu07GG5
	 WL0PSLZYGvI/f7t6O6jIXSIj96koq4nNWoCWqjugnDogCFzMl6u74A2dLZmNfxY3Kkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=L8R4FNqbvwSSGNxxUt3xI4f+V3wrofMxstTH9n+YQbw=;
	b=Sf0nEDrnUNwb0eKJnUyQ4X6wMlS63Orn/gtzhz9+NFCje7w3H3ty+kSrEcogOTnyxecJ
	 BuH1c+hwqe51/anxbMgJkkO1DpY4moKjnEijOE+v6+wTdMp5Wz1844xIHmPzY7moo37I5
	 8wLPb9qJYw+rahfryC2QHYaws0C9UglKpxdRzgc9+vXP+7vlH3NuR4V53SF349vn52KuN
	 r8AgWtN4Xtw89YRVqgkN3gjhU+jx6gzVnySOwA+RuYGHu4CNi2IwUeOa9eHjxY+akjDZo
	 8Q3zWe8BkXNq6RyQCxPRX2w3FZ0w76OQemfoAaSmEJ9RAZuUFA24K4RRcXrF5aUJwOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X6nNK1X+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2490606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2490606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X6nNK1X+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1020330f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796830366; x=1797435166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8R4FNqbvwSSGNxxUt3xI4f+V3wrofMxstTH9n+YQbw=;
        b=X6nNK1X+YkKdhmSHHMtkYPGwxvBYryAknwO/AYSXsu8hwIaSl1FPkOuvK70c0Ef85H
         S4i4FWskd00Bw1tf2qK4E+gOq9f1Q6t0mPmrwoZEcb2gP8e5BBLs0AcJoIw55IoScFw/
         27BwkGhLXn/UxBVwmKxfP19saj2964PGavu+RsiIo0ZhlvRnu72k1h4SZYuF9UbIMpQJ
         dVS2vpH6n9aHtpAU6BLahw2E9M00SYqLTRGZdX6iyaaVRl3AsMdq8h6mtwrREVW/s4uM
         iJPh75xC9B+anVy83OIv7Esr9egzQ7hfTCaHmGlNnY9gxb1sBvDAdsSdq+83vVVB4ldJ
         +Z8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830366; x=1797435166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L8R4FNqbvwSSGNxxUt3xI4f+V3wrofMxstTH9n+YQbw=;
        b=tpyThyD2EHvls98D6T+3NP5SWZ9uoCGFCR6Dd3HeX5DZj91HXRu3iXFnVEwCZD3yKt
         q/+n1620dJg5WNJSJqOZuYTL0UkNBVLW7/V7C1L/a1n5m9mYg0OZMokr6LnYwcAiHGVI
         cNRf9Er/mozDEejEmlfRpEi64Z+MFrudNBcnBcF5SaAt79+CAi73T2ZofW9XLqUSN2jG
         MyYMZZn1dUsx/iOoTIpSzFXujNV+ZV+xv9oNHVhJowpXBmYQK3fa176jDxOcVh6TnegC
         uq3GL+1xQ9jYj9fTkqgUhRHJoS3CEhgkMhlN1iPZbM5lTDWAiTOYtk5xaY6b2XV6ubxp
         0u/Q==
X-Forwarded-Encrypted: i=1; AL+hErGJeqvqpNpltvNw3dIVXQ/r4SNrnHg7wW3Q6gVrpmTX02FOhRe81PNr9c3mQpf0tZmsf2IhFtlDApvENLx5@vger.kernel.org
X-Gm-Message-State: AB4q+uFrsvRW2LtJdG9lsZGopfxntyOEfK+IVCLj9MCvTf4uXHW2kkbs
	RkUB6a6/Kx3wY3aDtaruIX8sGfmp99c0viHPxwF8bZMgn3vjH3Wm43iEbyxlGjXSHnQ=
X-Gm-Gg: AZFdTZfw/oVrFXtTUNGlda2FTrs4LYQdmJG6AQwRM6YHtDOIgK9eg3K/+tXsHdtdved
	wawRWLg7O9TJp+37dhPyPEdhPp6lqWfl5UHXqH/s8RgCWt09Yj+CNnah00XJm6W8kw0rhGQKwMy
	tNWqfH8hGmFEr761qObw/x2UXIpsA5gmsFigGWQlXWmswaE6VQdiE8+RD7/yMYL0Eze91sGQRuY
	PpXRpp69DVxJHMPySyOYF+B13Kshr+I28q57/wbloap6kZXg0tMRKwP5bpncqgKDO+BQ6hasRyn
	4s9Vs9XS/Mt1HVzLKjWEdB1PhnRIJswhZdM7qdMsN81QeVrXbpgnV5Ffy6/fLDUpjChnhignTRd
	6Bba1o4TOHyn6bxPSPaOqI03uKzS+hFNKj3KCDP4hyoMVFk5M1zCoUhCIHa6ul3LIPv6P39m2C/
	FwmFP7Eq9C9Mga/i46AXoHyHQQsdSooOt6TVawQ9THPqwZVuMag5eV883y918tPcizJJ/OhGf8x
	GhjDAakpnX9PxM0Fmm3Ih9eg6fnyt74RuSxtRY43c6Y24vAqCnF+fi4iNJ4m2aSMTpvXF/m73lt
	ecB5K8jL9OuEfaHtT28FzFxhVmttpH8MFnrxBoklDpXNvoxMDn0=
X-Received: by 2002:a05:6000:144b:b0:4b7:6d41:eba1 with SMTP id ffacd0b85a97d-4e04adec06cmr5004016f8f.18.1796830366005;
        Wed, 09 Dec 2026 07:32:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7294179f8f.2.2026.12.09.07.32.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:32:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 09 Dec 2026 16:32:42 +0100
Subject: [PATCH v4 1/2] dt-bindings: pinctrl:
 qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP
 is not used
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
Message-Id: <20261209-topic-sm8650-el2-pinctrl-v4-1-5b55b500d0ed@linaro.org>
References: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
In-Reply-To: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2278;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=SzZmLVC+V1D0q4Ydu6kLllnhIcyh5z3RwQop/8W5zCM=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGXSbx62rV+Pr1tUJaWlr8tiuF+xcalP4lbHj3qGt
 v47eMt+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxl0mwAKCRB33NvayMhJ0TqrD/
 0f/XZYQNWJdIOu4HKCItZORx0/2JOz4WitaJUjJLz52eh9PQpuGgQH1d/cfn7zXxTxGF3r5axALru7
 mvNK4Z/rx0yvzwUqSy4BmqVADLgsP1+ciV9bOTLHlAfvsbROZPdWWhcXpJ3kFJ46zzBMqsmqureZPG
 mm11+ItsteFW54CZXwhsJa0DWuqXG2XvP9r3zj0r0rQJiPqsk8kCD6czl8ZEdSg8S2V6/eYTbTPKew
 Elh8W/vhNL940Tc/VzDUZI1ajycuxa1KlOvrKYoR3+4jJ2ct7WnaF2CfAageTQ7DX1T1ygEgkzdj/A
 AARIoJdH61axlnAaqGN5rq0CgpKKglBEEZ+GzVGoQOHe1agrs0byUY31K8eOfVytlcVy5EK2gfK9Dv
 s2X/verZHw6Pf7nT+uz9YXGSa0XkTcry0g8tvjMAkFNrWvyakHrxmzXn+dbOV1iSyvZGlTRfRUk82X
 w6hsUXXxBdVos6uwo0J6xviWxJ0xjvZtHuN606mXPCofnNy8ovCFtwkB1Ok5Ykw1Yn92Y4OsVAQSdl
 tdxRX6L7qaNr8/sFEsNciBVlIDVGOyeldqaTsFT4AMVRS3JWMu44aDTs9LvKlhY6kvul4cJ1hCg90f
 e4Svh6PXTgmq6R0jVR/o/v9JlTJ8eyIGMRVGX3MDYttzgRa2mrns9+DhyDlw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On platforms where the ADSP is not used and the LPASS TLMM
is entirely handled by the OS, the LPASS TLMM block requires
a different set of clocks and power-domains to replace the
clocks exposed by the ADSP firmware interface.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
index 1bf08860a4ba..aca8e0735102 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
@@ -29,11 +29,23 @@ properties:
       - description: LPASS LPI TLMM Control and Status registers
 
   clocks:
+    minItems: 1
     items:
       - description: LPASS Core voting clock
-      - description: LPASS Audio voting clock
+      - description: LPASS Audio voting clock, only for ADSP based platforms
 
   clock-names:
+    minItems: 1
+    items:
+      - const: core
+      - const: audio
+
+  power-domains:
+    items:
+      - description: LPASS Core HM power domain
+      - description: LPASS Audio HM power domain
+
+  power-domain-names:
     items:
       - const: core
       - const: audio
@@ -79,6 +91,34 @@ $defs:
 
 allOf:
   - $ref: qcom,lpass-lpi-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,glymur-lpass-lpi-pinctrl
+              - qcom,sm8750-lpass-lpi-pinctrl
+    then:
+      properties:
+        power-domains: false
+        power-domain-names: false
+  - if:
+      required:
+        - power-domains
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+      required:
+        - power-domain-names
+    else:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
 
 required:
   - compatible

-- 
2.34.1

