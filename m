Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123402;
	b=FElAbexAXxXpwnsb9VO6MHCmyCEab0HBUdLSNVp+H6EHbOjurx4WfOm7VAHLa8RrhZBI
	 vqVp50HcFzZwa2Lr3NPUj/YTeC1uBrHJBw6k0/1rDMp9ntRdoBTKNe3zq4nacHkTOPUOo
	 10o7r5qcvE1omNImTtPnX395W6xflNsA7gy2OF7PIxMf/VkSqBJyBKNxDSbbXHNs5E1EL
	 +FHcr8SOermMKSNraxWVFM27yqeLTObDuVdEVcXsWINwVSrgjBi+jH/MZdS0k50/57XCg
	 WcqmQTprvQfY9dxhfAKl6C8KbNTkChfH2209LJ6qaXyaCEhTOu/soOBzmOOc1Pmwghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
	b=xhrCFbIDXG4bYVs6E9saMsx9Pb+oHYigc/0VGrVrQIzpL79IohDuXMmtwCtI2irVh5I+
	 j8s4RJyP8bP0Z/9eUr4FrzU52KTXAuDeZLsCxumEKkCl0ifbbB5Ejzhj7WNf2rkujpGrr
	 cVdUfa6vL3hH25DVDQSLLnS8sPVVeTKETtYdWaciBv9BsWzZNqkKWTzd88/YHLmaf2vos
	 xmr84uyhJbNUtGpeCrlAKaCFrblvjEKgd+pDiQ6LFsx5e5df5ee3HBlp94hDxCcklUuz3
	 xdsw10Th7exCKs49LuVDixQ5U0iKQtEodvTXK8oie1kXMgZzgWNZh1abiYKNQLrM4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lKrbxjK+;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF913606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF913606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lKrbxjK+
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a574bffso888574066b.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796123399; x=1796728199; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
        b=lKrbxjK+AdSNyE3FwsWV5JHjPIXQq6ffJ7LoruGe+2HcVDL2Zlegb4ar1RbcAZjydw
         gKRPRksdvVu056TZKlDdc3cdszMXv8mvQ1pjh29ACiJ+Dlle61dVQqGivPT/3Xee8vSo
         wC8I6iXpSjWYgaALQsk90vy9R5WYt44SreVBbA2sYWIYv3DVckkJ0TL4T+5nzlf8f1mK
         N6IWnvByxsfSkLyvizQzrf4C2Pm1ofeMGGdAVsLzTbHx8RG/cDc4tVO99pa5eeB7GG7I
         qIoP0Sl8WuHLNKElgkbcloidAeXZcWglGvK/gzgaMekG6rAZYospYumefqdU5nM4CY8W
         3rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123399; x=1796728199;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
        b=GJ7Bp8v8FzRKn84WTYkYQwv9bbuJpkI7BFGg7X5lnq/Q56b156+DQEFJFGfQjGlDLy
         HJpupIStwW9ju66bA95Kxian/2pk0kXdIN8nLTXFKcst69uqjM6H3ee3SQ+US286bclw
         +tiGc6j5DgeVrrWjgPe9kZM32ghWnOJ3tYwFfT466sUSRjQEYzuFs5mm5F0iFV6pkYP+
         emZyQP3MuZBjq/C/gtyXgw5TCw2LkjJtMuvgx1o2ZxMo7Ctszwtp/z2fSDkl2vV+5+pO
         5r+IhtNPuGZrIH65QDgADLsbK6qxEIhaPCVLXYgZyoUd/UINCxnqonCihXgxK68IKhnA
         fbSA==
X-Forwarded-Encrypted: i=1; AL+hErHPqaB424AyRyket3V1IQaM4f5wXOJuF13mi0ofyULuoN4/uWyl9v3pU3SyfewRhjYRNW85TY1izwdOO7rW@vger.kernel.org
X-Gm-Message-State: APuU4Z/X+v4RRhwBz7iJJwrLHxnE1rnfEflQAU0XQrICCxGr2dstgi3b
	YsDphGKqbcGSGU+836cUi3kQCtRq8Kb6z6BTfXnMmrKAHoptfKG28naS+5d/ZatiSPo=
X-Gm-Gg: AZFdTZdkmr5KRm5pti7xK0mxIagKtPUTcYoPirg+9ccpQU5OJ8GSkA6OqmlwGrVA+Bg
	K7FSJLWaDQcfiQ4EmosPzR0VPMZiri4BeXyhSIKmZjM6WIibLTwMvs6ujnVuBlAp6II1VXTHrxf
	0Yuq7vNo+al6oZErLdj2EiV7U4f//5yurBCqEDPGVa00PTcyucxJvQblHSiKfegBAgLfd/b/3Dt
	92u5UYGD+QftvBueBFHLJpz1WOMBQMDyAzGGZC9JFxIPHa2uIm243dx89MXAfWi41D21SV/b1aX
	Iah9zIAF3KZQJlc8Dq9rakdlhb1m18cA/y8a/y+Unb946SOZeVnKDox/U4O2tFmRyUc0rKZZNwN
	+Q4LXFu1ObIdm9ceHpeI/32/vqbtNFI1GjtPOc96Dzv5Lz7U1/dvFqNigCdo/6nEjxkMk3D+ta7
	0jH6PV38bG5JB8ZilDsV5LKFklOjUkDhXENG42ymvYEaKM6DBMxEp70iPpVPfwbXRE0rpG5IcNz
	jbWsdtXU7EzJQfHCoMVBbArRH1lUBwxEnLWRi3CFIfeVtVhRHLqJypC7OqxtIkmK5ln+R1/8AYw
	/kizQo1VVmuIaolwQo5JuWrcQx8DrEZ2IMa0DJCtDeRax/MyrWfoj7ZG49h6/X2DLkoWURINMbw
	CJR2xyfYGJhlM1GohEfA1rYP/muek6w==
X-Received: by 2002:a17:907:e8d:b0:c52:3150:1034 with SMTP id a640c23a62f3a-c5231501223mr1431766b.33.1796123399444;
        Tue, 01 Dec 2026 03:09:59 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1290254666b.3.2026.12.01.03.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:09:59 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 12:09:56 +0100
Subject: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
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
Message-Id: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA3MDLaoVxEXmfhXo7aViYpQe
 ndHXX6L92ZyFIPTrpmp4GVu01gRVw3pWcYT2I7VlELqYgqRfdh0bWCVwZ31NunVuYVgmwXrLD3
 V8l7Q2/t33R/+9me+QB/fFS3LB7E5diJ3AAAA
X-Change-ID: 20261201-sm8650-camss-clocks-5eae9bae4baf
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796123398; l=1880;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=6PC5QFS2iWVbeAHj8BVf1vCKvoxgv/329C+ZgJYb85g=;
 b=08NaXdaopSEEr5De2IGLs42L/T4w0zI9j9YZMXamYoLXN2xPkGTob4DK6HZ4P6mZvo7nQzCkc
 yeL2FgcadaTA5wBf7naPfDMFEI+N+T9q8hbBIQI+QniBKSbzd1uOuhX
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Found by manual code review. Since in the current camss driver both
clocks get the same rate set, I don't expect any changes in behavior.

Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Not tested on a device.
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 86fbb0fd6472..bb771c95c3bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
 				 <&camcc CAM_CC_CSID_CLK>,
 				 <&camcc CAM_CC_CSIPHY0_CLK>,
 				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY1_CLK>,
-				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY2_CLK>,
-				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY3_CLK>,
-				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY4_CLK>,
-				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY5_CLK>,
+				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
 				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
 				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm8650-camss-clocks-5eae9bae4baf

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

