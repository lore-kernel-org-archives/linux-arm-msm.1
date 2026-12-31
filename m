Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704848;
	b=4uVTg9mzc42NZ/wam0dnkl4R4uFZaY+wSWbt+V2KeaxvY6zD+LRDbHrAfWiQQKUK/lrg
	 aJ7SHX0VEhSdqIhyGxAFVDPUK+E/TZpki+SohFtCRKze8fnUi3zr0D18cRmQDg3e1XZzV
	 PUCAiPpP/VoxdX5vrMbwZkjXC/pu3l0ec9IEmMgsd1HbheJcTOJ2Dq2iDpEW3s4HeO3Lq
	 33ueUjxr5oKaFAAWf4HxdNostzBjyI62PfWc6AmO4SCm65rbvhoE08Cgmb+WF+9K2qU2Z
	 XN9lZWg24SGxz2f0FTy9+NuTgFdo0b45NVetxSi/hyD/9zg7OYa9xSHHep7jwHuU2cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
	b=OMNCSEefMp5qup01zbQdNDnvE4vAb90O/EQ+wYdt+ZANH0052GADCTXb9qWD8kWcFKcL
	 QPt5VjmJnDezZkboBVbDApf33/8b1nb/bBCZ2wNy1UVsVxb87wvxVJI5xWLJEg66EiYjK
	 przqZyO1sE+JxwouxgnV0juTVDJ7ndU97Qfek4ZDA6/7HAlUol2+1dKoE3+lyr5JKKabe
	 HCvCcAZazQSgX9dOKS/MJnVVJtvhM+REQnzOnfua0xBtbWhGZI1QmEfcAd05ZXDFHP4a5
	 loCmFKIr5pyKZlGYqqgRdSO5Uzb8O0ahydYiNP1OLLcGa13t7SX+gGAlZJA7JofFxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=eacA8utP;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70EB606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=eacA8utP
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so12523029a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704846; x=1799309646; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=eacA8utP/zaaxoXetyb0Px5f73x5jhT+uGeHE6bI6wJPOO+RF1PVkJ62C0qfNAK3VA
         ZSdJYS1AeyV1oRnZkRt1Ea2kdql6Y9bHpGnezy2aLBMlvEV7NDf7cBnW+7SyRdfghyty
         ExPQ9nCqAxyvAt/g4hPYLX4J1g3VSaoU4G7F04od2nQ3ZmTaV2oNkns9t4h3smRH+W+4
         R5ZUkA/rCitvUEt5R9l9iGcx6hqmBakysmJB2Y5Ipa/B+nE/+d5MkbEUr9CpbQO5S1OB
         vNeDEOX+I+ZDhiJbU8PKMWGuKz9yHVABTAoECoOD+Q9+Utu6lLuKys4thtWMgYYrO1Sc
         meIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704846; x=1799309646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=eRbbdq90+nDe2bUrjcUeHSTQ8yftk6h5kXimzBR7WW/9d4blHS9BGJy0mUqxtmwDqx
         Ta76d44TaKx2fv+1pX6xfTz1KLRbijovAl2Qldoy/fCQl/SlyLd8lkjt0Ux4zB721Dh/
         TqUXNrTrBaY0yuqgoDoRStKpyWw7VTRY6pyxfxtGJVgpDDe7QWOmOLGWroE56oxT5fEK
         5u32NusCgNtwrJe/auuh3mFGCX6/LNzu4kKZGeFg8ol9XRzl/zOt+gua6KTv1eztYKaO
         ksEUOn1bdQhYSeIkuG8C8CZFnLrEROQsjoUlj08cgGpD8mYVqbMKOo8AlaQQapVF35/B
         MdIw==
X-Forwarded-Encrypted: i=1; AL+hErG1t+3g2XVER7JfGz/K1hCbh5Mh8Rtn3gjhKqkF9+DO6VQkaU7AhHjz8U4UYQ4KzpgSEVTtxDl0btWASkNz@vger.kernel.org
X-Gm-Message-State: AB4q+uFGuH5a3HUDFKy2+Ne/9Ulwv+d20QuiMOrmGgqw00qwp61n8blK
	mvoWjsNzjTra8kPdMzEId8s87fcdqdpuv4wN3wqBgrnu1lfM+tk2RbNc/JoelhK4UxU=
X-Gm-Gg: AZFdTZe1kuPrAs66jyZKir+nao9J2UZgPI6DfJF2Nm9ZxlFvQuWnrjOokbcxQXtRJV/
	wquKcXEj29OPG90Ud5G5JgSfYO5Jyk3fKCItweKvuiqPsxVJbCSM1Sc2dLI/Vyz5U3MaDMhHq4F
	so/Ty7AQ6GcWAmfgNBB5OgLjcsfW9/5bZXku6fSjeYHcayvHJlCoiFTSQJwXgaLUXf0sWWSgaMj
	6rGU7eXQnYxLmPx/pwE9N9dTYX6UnEPt8jNG3LUwg52ikH6Sb2eTxo8ql5q4DOKhYetw4tXHDgG
	eYhAT7hrc8sebLs6wb6Feafl76ECwIGC637U/40fcUiHnt6l765s36HA8xNNZWMiX9Rjy3ausj7
	65JU2u7CPhvSEYAyJPI71xYdWdW7LB2Az6Du34PNGFGWZ8qABJqmsYGlXFRX+OZDoyIaoyq7Sxk
	zdcReUQnVlsQO6E3BWkiuEUVsOFisy2ycZwm4DkNWeux0gFWuh16u6W+KoNqY9Fj1n5vPaDCBL6
	3HwXKXB+Kt25GdDrDMgvUu0pWupHePTd5gLxZggTuiYjM/W5GO+Bg5H6QO06xQz4XhaezyX1NAr
	A/TAOKh+aBj9VKsyHUFdS1cxsZZQUpDPdDXDE06127tXMkdWnnKvzqvHYs4zv68HTyrnIz0TNTY
	TIvqjsScCwnVj88VVUJDi+tEQePliQTis4XIeNNeY3BQQImMEKKDqqOJDMCt9fO2DRCEGUCb6Kf
	6OLAIpzHa1UlvI62gY
X-Received: by 2002:a05:6402:2343:b0:6d0:e305:8582 with SMTP id 4fb4d7f45d1cf-6d2ffabc00fmr13821922a12.12.1798704846122;
        Thu, 31 Dec 2026 00:14:06 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:05 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v3 0/8] Pixelworks PX8618 bridge support
Date: Thu, 31 Dec 2026 09:13:58 +0100
Message-Id: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OyQ6CMBRFf4V0bU0HKcPK/zAuaHlITaTYlgZD+
 HfLEGNYvdzknnPfhBxYDQ6VyYQsBO206WLgpwSptuoegHUdM2KECcpojvsxF/EIWQNRoinIJUO
 x3Fto9LiKbvctu0E+QfmF3hsW3kNc8FsNycoBVub10r5MOhg93lcEWhStdt7Yz/paoCtx/CJQT
 DAokYoCKi6pujaVtn1rOjhH8aoJ7A9l7IeyiKYyJymrScZ5cUTnef4C6qE5hR4BAAA=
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3236;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TVZYQlRvWqbWgFPXnilZXMQ5RCCcdPM2i9dm1CcB+JU=;
 b=0AV8OOl7Wzu8RXAJw5OUxuEnZNQf5nAKVWapFNnblvYTNkRzm2LbBU0ksWibYrmP7yb/eX9lY
 QhRNecGzh6qCwTbQiFa/TPWuuQtglcgenxcpq8AdZzhGFIZw3rk1m3v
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
Changes in v3:
- Use drm_bridge_add() instead of devm_drm_bridge_add() to avoid double
  drm_bridge_remove() (Sashiko)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261222-px8618-v2-0-5b8052d07339@fairphone.com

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
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 229 +++++++++++++++++++++
 10 files changed, 577 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

