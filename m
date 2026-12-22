Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=PKoatXNt4GjcFQDjBMZSnz7Kr9gUsVk3PNfa5Tqj6/v1W5BbLVoOsmoRyj0dA7dcShnV
	 eiEKw7ZeojJFApbeuNA7lkHk/avxBEje9e6RVrl7oNnka/EpyTf6szu3DD7fr89SeAuA3
	 1aGq1ewoxlGeEQnmrDp4pT4N85tLfR+4fntPqMveTvFU2r3CSTjLu6S1iCKLpVW0+6ubL
	 Q6mga/3pSqvhwO7e5nZc2IuP1gjYSCKsZNVg1meOZ7xS3quAQDLlUZsctz3/b6l6U3HBD
	 hu/CRWAUkmL4DIZjPWz5OVSqvoBTv/2+Et4NGvJj42GtoqeIpo8x6PkhcpzwOGEI0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
	b=Va4k8ytLNVxvE2ZB1hNKILRV14LEbWMOi07pBA7LXRXYoN7nLyuWmhHzpWKMMSJEPAao
	 FgTvlzmLvzsNradL1pUipcjNT/aD7X0BQUsW+zMnEjjDxjSgui/6uxncNLGIiw8p/wZM3
	 +IHXI1+PvMzo7nKkAntToT6Aju7duLmZIKYj7xEQFmucdKMri8HckBSYnaBqexKXmBF1F
	 mr4bTbJJGK9lhnvzjFlcTy9FELvxn86dpWAWTqt2Fm9uwPrVRME3/dFvtuPuR71iPiBA4
	 jq2km4NmLiYUj0kncueFhU3fcZ+nCkCoFCFfSQBsfTmuH0IEUZM+Jt9ppP0n+3ocWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=5ddINsHe;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535EF606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=5ddINsHe
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c59f8a10782so1318466b.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=5ddINsHeoZgJBwt7VkYIjr3xrmedEiImxcHN5C240EbJmNzis2hPzlIK4nyDmrNHoO
         g5btFxGKU7aRbMjCNaqTXK4SR4DsxL3gVAQKambE/8o9UDVIoo10sQxU7HQjds65g2UD
         u6A3fhecDZNoHMdraPo5OmAeMSoc+ZzxyRl/Be7SUOCnNLoMYCBtg/NwrJjZYdwgk6ca
         R27GRkIWCJAuK6iFHgPTAp8BUF9vY9NQ0bbYbEbQsKzg7fAtZSgP2x/gdAGT2XL5kVpO
         UyCuk8vtFlSoB9ZpXTiWgHo57UPlKoPgSaHEz8G5XCcJVprRESEulonEm44nJ1PRsIP2
         YrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=NYgf9mImAz/zJN8IwJ7AGa3DLbNOqDyaMUH8wLP+j9v/sN+TNqg0SWJtwd9fXnxQWl
         OhK1pHvA//LQ6KFsVLxbDsx5ZR2xYQ2b1cb0oqTatOBaM0lcH/uAyXfk6O8/szoUW0rX
         QbinYwWLfmb64ZOW4m6Adr8jYYxaGkwR52Oq1PNE2xoCj1sqi6QrHqwHoAIiKixujTCd
         xJrc1+SrFJbk3MdKQpFWjW/MWfyqNszRP3gIvLLf7bfG+4fydnpZWBwRkVZ5tETFjQ5G
         qLEasV6+O+uc70W9hnFPdOBZT73VULmiGlZK7wh/W6TdbADihup00elasN3tknfa1s0u
         Hp8A==
X-Forwarded-Encrypted: i=1; AL+hErGB7L/tNiP+irkiZHY5stQrVGvzgznniq29zFNGbSg/bfxxqogHy6OY4gFzoHrjfo+zIky3Gr8urj4OsZsK@vger.kernel.org
X-Gm-Message-State: AB4q+uE0aFUl/MmhCPXLIqFb9uAaiFxwd7oMW+LbYCRrJ26NPR5tj+XK
	oQ4H7iEdkDi7mVBZSQfLskhsPEwOmyQEdmELuX/wk6/zHxOGDP9cUkt+mct5ZHK7ThM=
X-Gm-Gg: AZFdTZejoapSLpluvPV3DvJ/epZEwmMOFY8HzLX2HLkS/P0hGW7cafwgodwY9IsqKKi
	GJI0EFcHkkuOJT+J50+kp8rH5ECGWuLg1zM2oEIEGn+pAQZUYGd1wVbLSOtTRt+8uHc40k6dYZt
	cCGEnhN7/0cL/oAaUr1I/CETlwGiU5v2zq+8MQJ2czsM6miQ6r0YdE5iwQN7M56gJ9SGAQXDM5Q
	Y4FkWvLVAMSIsANUuFdJpYhoiRXpEaT/6We0g3qu/BKR965QHdPgL8j0fVy3Ie67f/F87xyVVAs
	Q3xEp5LP+MwTnpX6pvbR7PxS5KlXvCYU0vN6z/pEDMZxU0p03LyOqBkZrEFyZfMdBx8jKZ++MoO
	R3ysqPoropmpWr4CJoGYt+xdLiIssneO+pTnSJ7TiraboavzYNla6agHp8TUnmzPjZB5XTPlNib
	aWFF2jpUoxa7k3vu2CBdvYJuKQLw0fkyKeBK/gXFGta1Q02T3+S9K3/v4aN3bFbYo0zaGcLe7+H
	JfSlecQrYudMOvOgoZfpNp8jUqMAO/6JT6EU+/T+GHJbYooKIgliNonX5CTvFdCVwJei0UyOzSh
	+iSzWSR/PosQllX4aSWjl2Qxt8XYHtnbH9NH97+NqM8yczAArpYfEHxySC6BnN8qqM7jJdcNUF1
	w+oThhhsX0g29ZbFegiaHX/coTmCW
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id a640c23a62f3a-c59ea7c064dmr169980866b.8.1797949942682;
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/8] Pixelworks PX8618 bridge support
Date: Tue, 22 Dec 2026 15:32:15 +0100
Message-Id: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OSw6DIBRFt2LeuDRAW6qOuo/GAeCz0kSwgMbGu
 PfiZ9TRzUnub4aA3mCAMpvB42iCcTYBP2WgW2lfSEydGDjlgnGWk37KRRKhaqRaNAW93iGZe4+
 NmbaiZ7VzGNQbdVzTh8PjZ0gLcbeBkgGJdl1nYplZnCI5VgSsFa0J0fnvdm1kW+L/xcgIJajFT
 RQoL4rpRyON71tn8ZyKoVqW5QfIV11H4wAAAA==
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3009;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=yzfPphWQzfA7XrudnysHHhOZFk69M5zrRrcUtfnMy80=;
 b=xHd7RFYGW+kXW9KAWlBgJT0/D+bh2sNnymHmM5OT0jdxScS/7UHJs2vKMF5RKe4HA+kgNnFR7
 1URlgOPqVzUDuFQME/EupxezxLbEdc4WKIMecM9eKkOssEN5s9k0sT2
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
Changes in v2:
- Move clkdiv clock-names to dts (caused dtb validation fail for boards
  where clkdiv stayed disabled) (sashiko)
- Remove | from description field in dt-bindings (Krzysztof)
- Track enabled state in driver, handle failures in pre_enable (sashiko)
- Handle readx_poll_timeout errors better (sashiko)
- Add bridge-supply handles to simple-framebuffer so framebuffer stays
  alive (sashiko)
- Plenty drm_bridge_enter/drm_bridge_exit/devm_*_action resource
  handling, following Luca Ceresoli's ti-sn65dsi83 changes (sashiko)
- Also enable SPMI_PMIC_CLKDIV in defconfig (sashiko)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com

---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge and SPMI CLKDIV

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  12 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 +++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 227 +++++++++++++++++++++
 10 files changed, 575 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

