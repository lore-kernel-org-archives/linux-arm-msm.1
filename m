Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704850;
	b=uFjuN/pje6lTzJT+Pk4F/1YAcsUm1Y2kTYRPzPZx0Z8QQu+eEqq4gqiH6odDHkDdr+Fp
	 9pLgxlW6iyjuFclzj55YAh0sLyDqj/8+s5WFZolCyBpjP2N9L5sQmPYMrI+oG5tcTTpCp
	 JW9pPnS/PfVLP62vgZPAxitPhxxwg8oynIJFjCuvezEFBuYX2lnDdGQ2lm8VrQ+6EsZ38
	 m3PoO1GLfUMEKmSyPUbRPmFsZdFSP6AdNBypcH4hgePfyX9YHBeC1auqtGJYqpb/BMN1Q
	 ZvRK8lpMxNRzgabDPacHwGIr6fsudRHIDEUEo8RQn1sMoirSCKsxwuazGXcEQwwPjwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
	b=LDwDSo7XN+sAUNQfgaXSO63SV/R4AKoVgke3U9q2HDJr2M+5Lmig3m3Nwmm6Brot9Z7w
	 QYE8WJXpuJdtSmi40hUUKBW6GjnMEd2kP8WYme8C2ZuB6Q5IgDCV/WmbkIrfuowS7EOVb
	 aVt90nR+WwiCQKFqRAV00e5M7jEOag2sD6iPRDK2JZGVD3e1FAW4CgtpbNyGde5+KvkVW
	 lERMPFpAYm1O4FdMI779guhZlxHNH/HKdlpRbnIUxuzcyd9cymbdYiGjy6KbR1URU0jdP
	 q4LZxWvww7Pst42ZBHngEBVVZTGIkCt7nahFPBlL/GVKctRbg6V0WAkI7yNE+dTtnzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392AA606A695
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392AA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so4131654a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704847; x=1799309647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=4CWkBd86TeQUk0g0wFH5dQRyTbXF6wkfyi+FBcLPp+ET/oPFLaYw4ReF3phOoLYzA+
         tNhPRP/1f+s7A0nNx+WuYOvvBaoqfkIQnYUU9mED87J/UcQWf8I5PvTSkHgPZoEjqZhh
         nhsgdTMpPxFbU97VPQJ14jUspZXX8IJ1LbPNcTcIbNTJZtskMwube5EqoDSFDPWm+FKL
         bu0Hrdq4YVqftNsj2iBph/CNJ90BIUHuloxGL3u/9ZvctYJJfB6PDpftKLA8aeCEKbL+
         9iv2rcb0GcEJGQ5rJafxg4GHuNCNLN3EtVZiN1xzTfHxvQq9weRB4TdAIaZnSMpwtVip
         W89Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704847; x=1799309647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=Lia/b2/e/5UEyeFg+So7UErJOXgjKBPoDEdLiKi3LBZDuCZiUSDtwGPgA7Id9/ZWCe
         Qv+KLlDNO47cpAIygzkET2O/93a+tVZQ8FjaG2c/oLibEy2eA64olZBDDH0WksshbhTV
         8yuxTySb242AknABSuoEni5+VXhVllN2Dx9Hmvvo+zLRsAShpFss1GKNt530IfEehT6Y
         zcaLZjC5MjQuBVd5ZoNR606spL2VrbDbi4ME/HeDHEXkP/1zhyfJuQ5zdCk8ong3M9wm
         L48+25WruY82xWHNSbMwXWM2JKU9eaaq1jaMZLVyNTS6Io2W61YvhVcfeHKWocdPEXr7
         Rc6w==
X-Forwarded-Encrypted: i=1; AL+hErFgBl/pz08k+KWlsVhZ+9ro9N0s3LEQUQj6q7mCFXK2OwIvaNZKg8RLrm4u99DKGVlXRlCmdRl+jPpysbBc@vger.kernel.org
X-Gm-Message-State: AB4q+uG1afJYvxj2ugQwhQOQ4D72JUaOXAQ4J7xOdE057yDCbirnXy9F
	/CExF74yKzeLCUAepOpxYjoiuLMbUebkTIdU5PjYEH4MYdG/9DPcKjTp56RM4uhGcEU=
X-Gm-Gg: AZFdTZdKMYMaLONA7KTjtjBrVicFKCQD9uA6U7ep3bKqODoG2kDvlscl8xxU92dcRV0
	Znj7Z3QXEe4LMRUnXr+/HcxBMDP3CWFALtEAjwPrE6qX0gUwegBRO3QG5pAxiIWL6IkeE9eG7s6
	oQdcD3t1A+swhlFyF8nhUncjFLcs2dZZ7Z+fnB89lzFcgaG3Osknlw0gLuH7s9wbq6w/sw9vyDD
	0ovEjKsxZQh55j7ct94f2WV4slROX6lcQ5wA/sOBhnhC18RAcXe5HlVjJZGtHtFsbPqAXR0dQtj
	1bd2d1JOl4h8XtMREED2qwcGIwXX1G8r0/lWh/8H8NK8T0/tpR2Sl/9zPH3l8P+vE8AsGVnAwuo
	dzMbkr9SA9eTQz71sgfqRoBMXCAUwRAnvVokmWWiAji/pkt4TWZ39Q15lAtqwF7qUooTzBvsELh
	NQ4s534WD3Wf7IYMS80vRagBeaMUmAmCTZA0mohqzqMt7b9uQTddBXn6BM6lFavB82FcmXk/Od0
	qMs2F9A0fqtNwHTwURNikrppSFxqrKfGFHNpUsHcrMLkRaqM7hhw4vdjk1XPwtPQa7+YXq1F78g
	gPJjiV+VjTh3+b/oN52oh6qKGWDT0HmS5JhletvKAq7dGEKM5gZUC9+nqGslXFTAt2qIsec0zYf
	htkoPprg2AaEbc0yUr163La2DeOqyMbzwuOlh4nNwfxYBK8aO+t0XJLZGSB0+wQ/KnNbznr8=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6d2ffda3506mr12934778a12.39.1798704847622;
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:13:59 +0100
Subject: [PATCH v3 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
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
Message-Id: <20261231-px8618-v3-1-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=rCTHwOlMD2x7VRKTRLBmQS5jfqxBPJKUzU3nbqseqCQ=;
 b=gVl0+cQ1PY+QcwUGCfIUNai93FdqtsdHWl3O9GAJnYRavw+CLSFsUEIDq7kYOkhOb+gmphL0T
 e0voCJJY7A0CEcy1AxsoVCBCu/MmQwHBPcBUXWfWOl9g9t6yQB4T/fB
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.98.0

