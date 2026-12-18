Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=vDksmToKH9OKU0VMv+YpvrMWgdlKl2H/wUpl2QuOY8yTgf7a+28lZUnCJys8nNWGtBji
	 p5BxiUf4SRoB0TmV2Vnt0lYw9tJJWOZz1AHy1wJsyubLKjZqFvKFWC6R27h6f9xK5RrpT
	 nnvdxFPs4rBN9epw1CBE8s6JxEHarslecWgmQ90r8pcFtg2M8ZlU6se5utYwe3sSCQpvo
	 NwOSLRuffnCOFbTzDKggfQ5CccyNGA6vRUHvKBxwgnlq4nShuyZVVNNJ7hQcxK0/83A05
	 67UZ5M3gX2DHH8xhvviPQP5yhdtiJ3N8B/1RMWHtPZWxGkGWrCKRsEYdfGNRU9tYcBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
	b=IyOE8wtkIBX4gg96QyErhgGXoddV3xj3BCNPxb7sl9nUyBXuJDAihnXJigWkc5ZaRy2J
	 XpP7phO475Y6Wefa2uap8oA7b9kZ5zS9Kvfc1obetfWsB5+aPAHFY9urXvm/QXRAdBGp0
	 ToMCDsL2zdCftIQ5DgPsI2+gcxYf7DdjdB2GiwFrHLxpH6GEOMiByxOY1pW4QZYuizcQf
	 58mgapYQksFNU0t4t+eE5PSenVTK9u/P2YlNClQU1cbWDu23/xZVW56FykqMFs8CkHNXG
	 Usk9zTi5Ce2F0P3hDp/G1ItFxlK/7mT3vbR10fS7W3iwX2A1eIiN32vDszqU+/By5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z6oR4tBO;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080C7606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z6oR4tBO
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5588e01920so155248266b.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611990; x=1798216790; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=z6oR4tBOmflmaojHauj1hI+eOKs3XdsVvwXLBppIxhaeaT722R0A3qnq4Zo26ct6lh
         HKdMwhGww4mDEFPYD10RsWjQKlg/JJYuAQa31lqAKPrG//7CZET630Qox3PpUx+U1XNR
         RFx9iKw1T46TIjQmZiQrfCc7ouE+VAqn7uZ7RSP928vzf6XzFGtDol1EWT2l5R8rKOrf
         xMID6RFiPPcy9nWsNykN2H34S055PV/NnGAWCWOhfL1MN0hGAseXK4wW9P53UzpOlZ7g
         8HuRhf12mfUPrCp12/+Msj3qGhgnVafWQuygMiYWuAR2UTKsdtAgVYBgy3mPRd+yRd5Y
         SxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611990; x=1798216790;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=LpgV3UWs6MlWynadXV3+gbmBgGP48GT3cloPA9JnQ9UPvcP7pUVdVgSuyUGbBy3Ibt
         xGqRXFFuBy+0ddFk9fSjRKdUIfbLhs+0dgVTyJ2F9E0aDSqnZpXo8kp2yvSv588T5R5p
         8+gbP4TO9X86dIOjFeRbHGo6ZOs8OZP3WX2S0oLotRFWiLxrVYyEuXULd6jCHNzQJK37
         fbu8A4wFzGQCiBvoYQMtMNXTTRbbr5wrZq8bbL9OXCEIWabKLS4MLNqRE23stVq0q83l
         rUYcpk2JSQjHct7z2Wknw9nMc1nSqljevlPREIkLc96T94xZAwSekf8tf2zJA/ldXFyE
         71Lw==
X-Forwarded-Encrypted: i=1; AL+hErGBfBAO1uyV580iwazaFmBP7/x51BfkBGvkTgirjqtkeJq5P3OKTV0INyWUhlEkQ7HO+XmP8dg2u1xAMeiA@vger.kernel.org
X-Gm-Message-State: AB4q+uHXY81OcxUl4Awi/JJudOFewOv04W5p7cpq6PFvg8Gkap6wkaBH
	9Q7+53cESCNNRjUhz8pU7sHcSxZebICS/R4qveWMAtDKlekttHRWsXVHKQLIyY+4odg=
X-Gm-Gg: AZFdTZc1xSkyhEEnF9LpyrKDmUPNKGTKFC5cPAfzQ2zAETPwi91OMJQLb1i4aWYYtsw
	d1eWYBFjPA3R6cyGxQl2BIVm7JD9zz5AGI7+YxV5h7wyVxDfumjulmQd+8Q1S4nxJQoZCetv7ij
	K39HITwKW6fVY8UwJVo1sZOHGO6HUv8YtJKuf7ifRWXZ53vcxhJl180J6CrJrRVQr1kmtvIrr1r
	TAE4moxqohRY5b6syo3KnBy4dUyuQE+QXwjOt0W/1OASaZwrxG+QRR8MOMNHqXI5pwPlDJV/chh
	W7JDqxWX5EAoXmXvMG4gFUuHWPWsKcZbLCjOmw2EoTqfgrp2+MikJHwGHv+BiHmGo9kMQQXBJmi
	OtDGYQJHGG4FhR4WqD8QdoM2CGXoPKiufIAGmLw5wNOO5k8RAz1NUi7TIN/CcmSDcR1iFZxqA02
	wnnxZwkDN9k4Z7ieb1zSdxDGZWGRhwkd0j0QuuSFI4p8+33BKPEzNEEFumz85JqsQnZ15blYigd
	IQPYl8cesTAehPo4cm9yo3ZmeVcTH3oAersTe1FV7N/7uBu9dJFJR00TEqEc+j3vbZeU5ndOQBk
	nvto/2M2jK0psI5L+5RVj8kT77FJrgyQ9cr7QlR5t07v1NC+Uxbin/9ZGrPr3aXc4BuGwwWXMpV
	rz8MyRP7kkp3Rr8t8LuuQq6PCdYhWVvoPOcRP196VGiuI0+wLwg==
X-Received: by 2002:a17:907:d2a:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c599146fe93mr40043066b.17.1797611990483;
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Pixelworks PX8618 bridge support
Date: Fri, 18 Dec 2026 17:39:38 +0100
Message-Id: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEfyXscwNJKKn1V4oPJq7tFow2GyUg/
 nvj5Wk4cGZmBcZIyFCLFSIuxDSGAvomwH/a8EZJXWEwylhtdCWnXNkS1nWovO2f6v6AIk8Re8r
 H0Ks5mWf3RZ/29mVE/M3lIZ0auJZR+nEYKNUiYE7yerHQbNsf/kFmVpsAAAA=
X-Change-ID: 20261218-px8618-6bde0c6f9047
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=2289;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vqnFWe8rEtYn56oRK2W82PIneWf8jDAbdA7djRA7uEs=;
 b=Cy1u6s3psKEV6R5KssR70PvooPNpuEDNw/Sbgso+7s9J4lOF+zcEUonFO/M86J6tUJvBg/3JY
 Vb0RnLZS+jECLjeltR9tmjCYvriNQBXGdn1ZuKwKcccGwZhptA67WDU
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The Pixelworks PX8618 IC sits between the SoC and the display panel. It
can support lots of functionality for various kinds of 'display
enhancements' and can be controlled via a one-wire protocol (via the
'wakeup' GPIO) and via I2C for different functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Worth mentioning, the bindings rightfully define it as a i2c device, but
the current driver doesn't use any of the i2c functionality and is
of type i2c_driver. Comments around this are welcome what I should do!

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  10 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 102 ++++++++++++-
 arch/arm64/configs/defconfig                       |   1 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 163 +++++++++++++++++++++
 10 files changed, 504 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

