Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704859;
	b=e62vCl4PyQ3SZW5cOjW+vkfLmnA2wB3MOw2MUnxOwDYkChLHPPJRyKbNFcLbOjvqsYdi
	 KUg9hoYo/KqDn5dvC3mm5QaWFnsaqI1bac2qvv6ett1EB7apUlwhexx32SZ3ab1STFkai
	 do9cQjyA8J+dQh21ucb+GxF2DiAWRBOCq3Mc8wJWWSuiiyj6ZT18NYhwoLiYUgs0hXBL1
	 FXxwToHjk+BrDzGboOyITPiYZerslrKHlRz/HucMepEhfW4uFqx1BZT2TxyLX8KDHxMnc
	 MdQHTyk2d9IHTTsiW6w+INEXbcIfRgJEaFuHuoKdYHctPoiEpSZkzNV4F30E5KMe8PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
	b=zdXogdOANddNrtA9KqbpBEv6IZ4CK1XJc7CFMZd+w6WKZcpso0kflbXIWi7LVRZlege8
	 sJvDjh3V4lQ0VbWS/5VGjLoSfbB2biDxTHQfSUVIFZcqdpTAOgWUu0YhetXrzSHobO2wM
	 m6cs2aUhwzgIagBoPgmYlZcVLzo2FfCBTu1HD6ATGwHnmkoAOMpteJqjlOyfrHErNqfMK
	 VjsztnMHwObqYa0gmsEbV7euNeWTTeFv/CeVMm/rUc6OMJt0Hvvu6e7oUyhihD0h41J9b
	 KJaSpGwizjq9Sh/qz1XZUt6+hHNdqjN4EUeZ2OyfmDmQmLm/CB3hGsPh/PH1yJuXn2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89754606A6A8
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89754606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso6600981a12.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704858; x=1799309658; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=gqADqtmvGLyqAaxncmLYFdQBDbwNboQvOJc9CfnnATHW6wEIESZR8A1NdKCE4Mo5zU
         x5IJM9u5YiTR6LsIdmAc0gPJw2FuezGROFka+9gFPF2C/Jc/V3r0WTDxqzLKAvf7jgXR
         gnpx0aqiQtC3gyPsRnMAiV6v8mS4Ciyax7pvDbYPIkw/gbr6j8P7/be0maNx0odKPcT0
         fZwKduAGFbDFYoJp2WP9TAwtAr6tx8+UcIts/jM2xgUdR17N4mBmoWORiNo4F/YkHM3t
         +FL6eilhteHnsXaEWCjLz62lK4Sms9gwRCdcoLz7UBYleBnZEAHn1cNH7/wBRzdXcK6w
         7blQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704858; x=1799309658;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=w5en4atSFCkZ3bcEu0JmuCj/CAC16Ro2qJQaCe9e4L2mcvZeiUoTmpuQrij6tzLMc6
         H6pHxRGeM0YbJVz3+EX5xQzARNE8lOnIBBcAcgQZOTh1YrUYh1bW4iKajT3rChsBdsMv
         Vz+Bqkol2zAMZ0WQDJvyM9ZNoJs/ZVkBbqd2eO9vVXdLjY/DHYQsJ9iHWEkYe1APds+w
         XpJfJT3q2zIESDksL/CNQ3MTvC66FQIu+dDZSy7iXZzMc7kRA74J6kDz6zNnFhoMnwd3
         JIaQahUEL565sG4SovrUgXWzvNdx6uYaMlkOf5vadZiuIQyYvtgOxtVxX5HtiVlECO0n
         yD7A==
X-Forwarded-Encrypted: i=1; AL+hErGs7jaB7GtBFBDs6VSNkRB/rRmkPN1RKEgd+iAfSr/WYAC1aWNd9nd3xKaQrR71RlCMOfsYnkS0DzmeIsxB@vger.kernel.org
X-Gm-Message-State: AB4q+uGYE1tgeWmZXXlaHwApcvzO7zMlGHNvfNw5gkCqQebCNGCecgde
	rZMivL7dd9k66k8UuiAi7mJdB9c7mjO3j4XoePwHtld7WfbECIejoIMFm8HHDBD2S70=
X-Gm-Gg: AZFdTZcXLLMEjJtPkRJ+aTAZLjC7Tg3iqd6dkBmRR3dkI3Jm+v+p2Ddndb39Ut130h4
	0v/bsTFWZvkJBSHVCqBzyjZKeGt2vp5HP7b8ITNQaHX54EM7Wbx8ZlzJun7W4p/0SQAcYe7+Jt4
	bhjbWYTLqELRUfg9Sk29Lnr9ijN8ABESD3C4ZzwUVQrRUJYq0NWFneNEL6VHDK4T/FIzHg45gDx
	sAGXFsJ7yNSx5XQwmNsltxP9+wEHhj1PYSHQMwlvloWXue1L73yAj6AfX6jzbX12MNAq6kQlx8J
	zER2ZkWCexFQrzH3AS2Y5N92viUtvqlKJRBxWTiDHvczBgzqcOJXE+DamGIrqxNKyCHH3kCjLIN
	HukN28grqx38UDwyWrGBSm5l3P23MtzI8+QMWgQCst/D9ruvIc/0h4ljAwKoTW8JczsobjWA6x6
	9CUaHqAOhQRoBOpjlGYdkuFw0hC2ryPT6eXaEzADJGHFRqdYzj5oxnn/BigWKoD/jKzbaprRJBB
	VoQVuiVaurmlBAdmyYNpO12YD36Yhswix7xFHdmV7unS4bV2KzWj5/J4oDfFI5+bACN86Awob2y
	ic0YQ/eY4/V1L60Ld4UNkibW7MNqnqGC1SEqhZEtYV8KtP7rldThQ3604UsjNDuBXVGtQsAJw4w
	QXUZxXtrqzHyMcEOxfX8v3V7OWtvKPJH+Wnnpdl0/r0o7ujOjQ9RGF+rDqOHoysxmodci5js=
X-Received: by 2002:a05:6402:1953:b0:6d3:12f:305a with SMTP id 4fb4d7f45d1cf-6d3012f3095mr13901728a12.12.1798704858049;
        Thu, 31 Dec 2026 00:14:18 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:17 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:06 +0100
Subject: [PATCH v3 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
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
Message-Id: <20261231-px8618-v3-8-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=hLclEfgBGChRC5ZlMolWbL5r1rtVaD96ikC/8rXcP/s=;
 b=xu4VXZtNgUlzGusBPi3G1on1L800ecZAyQVhGlgUR2vN7R7UElLEL6CtVkRGK8FMjYV6Sn9SG
 GM7iFTmiMEHBNJCie3My7n9qs3mn3m2leUUDJ/foRYwUFvJyy6k1R64
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.98.0

