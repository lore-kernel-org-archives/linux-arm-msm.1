Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=v82SHi7FjO5kMEJ5SV/y6+NRhShbChgP+QBgCZRkASZm9KHURIEK1ug0zj20QsTyE5to
	 rCdYQ+/T7S/8+RhGEMEIm/b8Xl3UtVYBiiHfxXNPdPKIHXgvYJshmPVBX25ZqW8B8hwI5
	 VaKbqRPsdX6rRPXbgdgXsPuUnN37qNlCXPCbbyU7GUWM6bL9zGeTRBYEwVdviFlbDryal
	 2O51vaAwlJ5cfzt+UdWd+4WnCtE6SXq8EEuntP3jp4mnIU+8VWXuJK6PbHcFAfzxYv9cB
	 d3AJG1bVjlyGRxL3Nf19urpZucCXox2NXxNMavyOMFNF/vCDdcuKVF7arn0YsR0ksfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
	b=c5BS9Xo+dJKECXZW/MB5Z4mDPb7QI+lABG9apfA7o04tV/kUTMBjArAZe5TLFBx/ssH4
	 qOcFFGAp17U6CUKTygL//UqEH/p0YTFrWPYiQLfXUKROprKl57xDygcg+bBpomzaSFtja
	 qhXU03qExdpi+sqroCt4KdhYOyTS/XX7W1H+KmZ3jhIdRYdq4dEqOX+nlwC6kHvwM1U4K
	 7hK9+btZLlgtVNblNwFf1UCChNJwpQGWw0qW3N1FG+YYPmGWuoUpcnAGYcHYiDJAa2vu1
	 YNmn3R+DtU/rjhraSO7xMikI/HOCgl+kxvAf5T1j1qa5j4kTcFBz9ECoPXGFgTR9ZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7040606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7040606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598f0c533fso133484266b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=Nx80UWWS5VeiDeR0yDxsXcbSMTNV0F+CVBGh0mq4xD7s+nGXl4/DlmVWIRkgWLSqJS
         PwLdw/8sEGkSDQXK8cK3JVciqFCth/f0RtrpBSmh7+CFScZwewFEdLw3ieBX9Oeolt66
         aWXPFi+TqAU/KWFc3uSEnkqvLKB6Wfp7vqkwa2y176CWZIkyvowKFEL3sgJOh7mzSF//
         oXoWWmUpRLor6MiI10sWI1c0TX3vvd4SHSTm0MVuQZyFiSDsVPO4gKgDbjF7cEhTsfM0
         EsPXqxb5z20nxe2La/iJ34qIjdp3jQVqnPTH48988FG4Is6DEYEj0ShBaOrApvSr87Gx
         gurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=RvO0URwf+WcAEdBgfuTNzO2VpXfgItd92otfzwc/3fqxfOzY9hUvTjy70i9WqP5hUS
         Yii6b9O37b8HWamq7rtmeQCJgnQ5QFEBRbjMNRNblUlKjdPNtP+z4lrfANC0UE8rcdWu
         vCqWwlaeHuZW645pcf6Z5AOzs9dPQu3BIQu0drwuE+vQbbIZw6I1sMN1unb8TDN1knFB
         4j/c9p4SMJNtOFkgTfk14Y18hCpMZ5KXyV4h6ufGFcLwBJXRJX2/8H9enw3CRNsSlUBk
         TDs8IUkVkrK5W10tK/Ykm04OiNNQSqIm87dRu2WivukCGmLz7Xp8l6hdrrC7bBLPuQjI
         WJIw==
X-Forwarded-Encrypted: i=1; AL+hErEAzNJAtT6LlrNm/lqbBoQ0ohPt6rEUDBotEuMgv0WNo8TWpNCHBh/65jskKY2gmvU4/OLN0DmNPrf4mUVo@vger.kernel.org
X-Gm-Message-State: AB4q+uF+a2FaM8ooOeiwliZkzpznWnG1VcVcccs/hRx0d5jg1X7RX0dF
	kMyBFx7afWWz6l0Qm/Hrq0qgYgC8nHktOoXjDxabII5HEX8gU53GbOk/9Hhd3YlMFHY=
X-Gm-Gg: AZFdTZf2E+bEsLSmimYCoOyTcm4UZ5MAwr0RjG5CjJ/piCuPLBNP55SjZTGGBrTl4TT
	3aTPaXFnFZf8lRXAQogpk+DrDVmSnDBpRaNZNq1hbz+hw59nPeLjgBOmjPdVuS9DFVrmX2nfZOF
	ZpTcwrw86+laeHw2ioF27rQjE5ibpC6R92bvpPunF1zQv3GzgLJ1vTJ3IF3LWvkWLTUE8w1fPMa
	v32bxOaAaf9WEkJhPBezuT/fLdU9pUPGKozMq3Q4GJjA5yD6ChmSnqrIoLQMGwAvNuNWD9ux98j
	GvlB3AG//jAjO6fUBCbUg0Mt4bLAny/SG05HVJ4tOurNKuykTzTGANxyrnWSlKeavi0F3lWuqA+
	n6uv22oDZAW+x+/gkqWa28M4p0LmKzrl+RipY6vvIOhQABwx+y0vPSXxzUJ8XZt+V5ZZxtM5EZo
	UrNdFixcJZ0/35AFxkzxvChgbnJXCxD7YeHzIRmImV1XCHiRTC28mrFbIZlv6Yt07IUfI1igH2b
	Wwepc1vqoQa36M8KeYf030tk8mTfbRHUPpEWTPsXEu8CxSwFMzgpnt5ByFElZ5TlvA4+j/L80uZ
	WohaUxj5J8+HbC3paPneT8/aZSdZ0ridrRubb36YHpXF9ILAp+ntkqtto4h13m97epmdqw7tNnw
	VmqRvpvVRccnx1t5ZMzIRjc3uVjEg
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c59ea937367mr155251466b.39.1797949943429;
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:16 +0100
Subject: [PATCH v2 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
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
Message-Id: <20261222-px8618-v2-1-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=eFtROkGJrJ794WR+ES7p5UCq2S8V+n2kTJmxSRUDtoQ=;
 b=mAwadMA5Bn+aSYRwPVK7/VYCObpZssfbz6K3GwhH5pAo/KvnApgg7YRYSTrUu5uQUZTn+8Mb7
 IXXSPtHU9tLDNvdhAHmXbFgWAsr9lCXtkONHU8DMojsPqCiRCYqaBo9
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
2.56.1

