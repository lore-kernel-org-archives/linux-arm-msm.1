Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499042;
	b=SHXbR7y1F2OWlMKLxgivDN0q4sUMYiB/7+T2KsGQ7yKKlYDf0TowhaiZhT33ok+Utx4u
	 C0nxZq4KwSSdTQ4QXS2tAUxF9jQXnKvE+W6mikfvBuvQa6iXfPZXmUOZgljexm0hTV325
	 M9Ip1ktgjHEIUXzgcf47fTz7CM33qNPf1bPfDSk9oQCIADRpI2DBgeJU9HolyZzpLL9YO
	 LlKG2E3K+o9rokjPjdM3xQX4Nn34OqQyNp3CvFpCcaQSypEKJxv8zMjhWh9IZ3zvMf1be
	 G/DUtITqxM27QFpuOKAeORsPVHvMbMQ9KfH2WFUWJa+txaiD4hlPrLZTeg+P9tbKYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
	b=EASzT8yUgMBkHegdltzYNbLJZyj+gmWhrjSQubVEVN7Sfa8B372C0D7m7FpORMSM0KuU
	 G7kEGGk8BP5bUn2OoWSL1YFeEsjlZGvhXp6Z2AfrIwVsrHsez4stR9NRBYRPfi++9LTbg
	 cT9aLLfa6XHsXrPoMgsyCbZ1jdTR3+o+bxDbxN23WKttxbcC6O+QLMJFP+CfaYZ/x4/nB
	 c2+m6yyJ5ujLOjIQ7HPG94n0nE2hOy4cydF386R9nFfwlfBMvSyaEgvb8LQf0PwD4DVBV
	 8DI5V53eqCt1N7RULTfPr/+pOowDlo8Yr9c3q7c8QaRj7B6GpVZv968a4fx1rg6zqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nmCb+M+c;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70504606A69A
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70504606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nmCb+M+c
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so3876325e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499041; x=1798103841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=nmCb+M+caVnLhuwHQ5ejcSvQek+DguYLHSGTNuPmIXcm3a2aJu+Bvp70VlAlrG5o0E
         yVApXH2bsP/jXW1pxuBepGbR/xnuKNKhRVUVKmVfbWCLO7l3BY/KoiW0ogCn8qZZ5PVO
         pWoS7m1CzLailw9Xkt0ukN46sLgpf5yn8qxYxBG4GbejkkAVy7qa7tWjNwf9vs6IOrDn
         86wxUvDLoJ0q6peFhcC5edsAlNUP5NcRIRwmXFRRvQa2AYIPKwSdKBTbZIeZG0QcSkcq
         JKX5bdFz7BQZ3qsX+mKYOo6iQ+QWZQSXe6nYvVm7ZjLtDXbMLuya9HSu+LZNOXhNpyXN
         s4kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499041; x=1798103841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=gjFxLSw11tY9M8s96usNDiippIk68rxVsBvlzi7QgKOFZtqkqbhG4Y2JpcyS/J5rDF
         CTobH0G+HmFjJgFhbncRTWR7jFbY84qLQPrV7RpJ1INZ4RctK0FDI4X8c0C+cWcWW8bM
         vDYAUWiRYWgaatcBGTbhyiTPm6Ef51PSbtab981KY0Ucw7b329gRHOE/LKdY/lVMOmCg
         A1vbnZTfIaYOlIodYVQTa7dtYpTrB1d6adxBQETx+QVnCytuRjV35Os184sNSO95x4Y0
         +aXPO5/b9fT+E+g22+syrxGu5p7R5YSOD33nLBB9qkmSjfxfQo2rpKBE5pjRj3wHAWYy
         p6VQ==
X-Forwarded-Encrypted: i=1; AL+hErGkqqFR1piYO+dNIKkWoL6AoMuQDiJDh2jfVpUM54eZ2dQF9DnceFptFmfgfy7+IVjgVALtIlrjirbog0p1@vger.kernel.org
X-Gm-Message-State: AB4q+uFKcCRkqKFqgwmCJIGYdOEcMRAlf0Ciyk/u0Y8O6aTHBzxKBzkU
	DDktVA88XKkzkEXI9N7m838/38bSqK9il7EECOmq5gAM/eNz6mD4z71tftjzzJ7K8+E=
X-Gm-Gg: AZFdTZc4FFhH1dxrNXfk9y+xaihYB5Q41fNLI7y/tHSFrCPSAAbvYv3nrmhE9Omt5u9
	pI0wk28YPl99RsoQjuSp98YZ40ORCanhmziWPZfCiyrQ3BPUxN0k8BzTof2yzwQPjyzmFSUZBiD
	TTzfGpNdJQY6NNDjhJfWOZ3Mec0unMy/BbrsFtwY/s/kIeD8N7IZKNpKYhBZlEHjymfNMTj020I
	mnb/UUVOdNVV96acD+EkO6Mp0k79UT1GobB7qAlm2UUZYqR/Kukft2OT6yhjxzpn7yKDAYQ+vGS
	2saTQE1Clx80gAnE9846agxQpN01zpLKc7Q20z7dJfELEWZ532E0BsrfGKuEHzxvSb5Jie1woVt
	zXJGt4hVauTfFt0Fe6VolRWYen4NviYDyx95Wre+QjNzSCW5n+rd7j4/hHV4YFYjZqW0550TCMI
	8NDsADI1lHYrIaWhgMRsTb5g6xFL9htdGQOIYEDEXZ0dumfmIsP9NudGOCQNJNDzBP6HoyIDXIu
	eK1q5qwen+V7bj6DvkD1MTOAkS4zYmHQeCjtw9ET/5oR8cUHA8ZqEMJXiY4R+DzfRmlNZQVUqWK
	r0E3t+KrKymc5maTXcYQAC2/1tRCU/GfCH0hpA8oViKQqeMlIswq22bmkSmYAv0=
X-Received: by 2002:a05:600c:1988:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd9e0badfbmr22131705e9.13.1797499040721;
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:23 +0100
Subject: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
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
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

On Qualcomm MDM9607 the architected timer is present in the ARM Cortex-A7
CPU core, but testing shows no corresponding timer interrupt at the GIC.
The vendor software uses the memory-mapped architected timer for
interrupts and does not describe the per-core timer.

The architected timer itself is functional (CNTV_CTL has ISTATUS asserted
when the timer condition triggers) and the system counter remains readable
through CP15 even when timer interrupts are unavailable. This can be used
to measure elapsed time and to generate periodic events for WFE loops.

Allow the standalone arm,armv7-timer compatible to describe this mode when
no interrupts are specified. Keep the existing interrupt requirements for
the other compatible combinations.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
My thought to make interrupts optional for arm,armv7-timer instead of a
custom compatible was that the timer itself works as intended, only the
integration in the SoC omits the interrupt. This is somewhat comparable to
a generic I2C touchscreen or sensor without the interrupt line connected
where we need to fall back to polling.

I'm happy to make this conditional to a qcom,mdm9607-armv7-timer compatible
though if you prefer.
---
 Documentation/devicetree/bindings/timer/arm,arch_timer.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
index c65e48a155ab..34364b78fa18 100644
--- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
+++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
@@ -108,6 +108,15 @@ oneOf:
   - required:
       - interrupts-extended
 
+  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
+  # but there is no visible interrupt in the GIC. The timer can be only used as
+  # a counter, so the SoC must have another working timer to function properly.
+  - properties:
+      compatible:
+        const: arm,armv7-timer
+      interrupts: false
+      interrupts-extended: false
+
 examples:
   - |
     timer {

-- 
2.54.0

