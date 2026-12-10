Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912485;
	b=iUclePeVHY0VsCKUt23+fpV9N8BEFNb/MGBx+D4NfHA+VadLg+oZsIssrLzMdqdpLAUn
	 scI6Wqi2bIU3mcs+9vbaBBtYowVsmusM12HcD/MG+y+1bF2DRTjufigdwKqBRHldcbts+
	 LJWRGt5oNcVyGtFVunDvRQsFjfUHxCn0GXIQaRkvYNVUfzLffYVUMnIY7kk9apguQ2Iw2
	 JCFMtmrd1yFIzhmhk80HemFvUJnlfw1VBL5bDnjDysCYuBBk1JP8wCaXZosTMcF0UFMFM
	 LNTIxFk/QqbHnwRsh6V5n3lTJSxIPNWhCw3TI3KGTHHzrzCqWSdPnCdVI0gI/EICeIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
	b=go4V+un9fqNEFGjLO5mXLig1UYbp2KIKm5ZPNk/EiK5wcu/R6w13SCWauANL5MFappwI
	 gqJZ3JNa0LxMokEz+ofBwygYY2cZVuVA/f9Hu20sNMiJCev9y+i88dVQQNi+oRXeeYE1W
	 fMyCOTvqn3gPHmwbQsdjOSFRJCPpRWOb3T3NwDJDNb/7nUwyQIxsYaieEbgpImTfiVAVh
	 5zRhgY1qAaLkkGyV5QYe+JE0Z7Z3eDcw9vYl9DG4OaN3BPjTTs2K8Nw7YpF8YpOSlLmaM
	 amgqZemHz/0gE4KxkGI2PWRo/5vnv1PAzv9vWGx5fZxjie33BFzNbRfBNa1lNFAy+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F017606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F017606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso6577555e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912482; x=1797517282; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=VMLLpjdN1gjeMG+jOr/obupijte/Et88SZ9RJA39iKWCJKzCRHf+ya79ih0v7+C+ze
         crjYlTc2QXE+Uf/CiQtQr6vXqRiFLEphfgrIpiuUmVoGiPsI8cie80MAYBQE67OZ50Vr
         UnYC/4lBVf9u65axr+wnGHwUy5sT1LndeYbQOWJPnKWA8PThF+IW2SoSxzjbX+6g0MjE
         vTVcRo9LXJTI0M0mGBgXiXeFcew31oB1aY/rAEBGh9FUqfYAtg2/EKAUjDlOo1IlkP2U
         xmQv8zdUxXMoGHl4ZwugkUk5ltk/vOwx741GZppf1JuzRd4quaDtqzHg+pnFkn7mKz6c
         No/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912482; x=1797517282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=cZLZI74LQDwrxynDn9eLqyg1UcIfKMx3Eh6FaCwjrFymKe4ieGlELHrr8CEWjmMqI+
         YUMK9NsyeBCUMIo7mKZxBlYG49aD9zVcIydknRulOYzw5CK1SLPx2MymACOgEvl3RSJd
         5r4oNepI7bkMslQm1gyzUcZImpa+otNCYgLB0zaqZY0FPSHFuILmOXBIkwp/Dfp37rdH
         wKbBFVnOEUgjzmxFE2wLbfa58TP96ZwxxmxGts/iq0OYy4jQgbHXshtNiO/CC4NkSGMe
         uQ/WGA1t42yy3X3psSkyZIADFLo9Wx8RzxEfB9eDlaps49nHRWmEfF296Bqo1CIDPsCi
         fTkw==
X-Gm-Message-State: APuU4Z+2CiJym4rIrNMuNipOA4BT+VIZDFy3y98YePXfA5KcF19hlBb8
	sby08VJRA69uilGCL58BbS4aR05x8egPNi3i3rAH+3WuKwKcnoA7V9Nm
X-Gm-Gg: AZFdTZdWZg03Fa6JwzdPL+/m+vTD6k5ttiOD/jPBTt9J5kBp+qRPWRxUjrRuGHVZMRE
	LGCuxTpm4WRasfgunvWFT4JkA7s1C/maN2nanLUXehugpCQTZ7l+rifoecleb7FrJSa581YUEKX
	rphkSdXosLE0p8LVjBU0hAhvArJG2RqhDbnZUeqpqEf6ULRPlI4y3ib1CcxQgxUsxSN1F6NIJtj
	VmklR3M3xRxiFRg4jIF2rOySui8Kd5eFh+f8ENmvKSvTpZzIcp448NyDX72PpNMe0w8rXqyd0xq
	S3hDwHsVspTca3tK9a0+wzR9fzvQvpXpB+2khR1rPZ6bas7DRW1+jgEAh4s2K6csKfBtEK0mH1c
	+f3e5by2UzDqSUiPOSiTM5kuT+n6nCK0xLGAXZ+T8IjD1P92fj8EjJW75seXyYr7R7Gq7n5HpVH
	59hCVxamy9KXDOhqV8J74E3b6LpYAOJuPSYBxTH7iB68DkkyVeAF/fpb9bKRm41KH91VSt3C9Y5
	aH0rTYNq0hiD4hlcGITaIld+xjJsdo3TyzpyYNEXfRa+SGGigyDTuWn68cDtgnEomzPu8j1ySlN
	M1EZkRu1W39KpNfF5oiWGwM/17JQvL4RGwnQpN9yN925KjUnMI3Ak0PZQEiIl8YVZ4PmQ3K0JKi
	u
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr120093225e9.9.1796912482434;
        Thu, 10 Dec 2026 06:21:22 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:21 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:42 +0000
Subject: [PATCH v5 02/10] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261210-halliday-dts-v5-2-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=qI1ANHLFSThX6wk6K4wL5yRvpsI7T5zO0ukUGRlM6/8=;
 b=XD+2EFeW2/yrHC52MI9/zGDhIyPvQ48/Ucj+bpbvy2Yh6nulGkGxN8FTSfgk+0MLUBF5GITIv
 spUZUHs5iGgBlVhLcjh40xoU5qf8iRGDMBYgTMnoGoGt23Nn8ONkzL0
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.56.1

