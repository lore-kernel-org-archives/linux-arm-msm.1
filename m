Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605511;
	b=M4Q/hmVW92vGvJNoMGEJ4D3+aE4kNXc49PWydGWYk6WgV0/Mmb8WQg2AFQoFUiT318/h
	 I9xgx0ZlugZZf5RcnqHjCSTrbQKicTaVp/oZHZr3vuLX/2OuQRr8Ro4pVs5621JW0AszE
	 9AifKaGoeqonXGOcR8lbJp7qLuNOiyubchje9ILzjP8RCigO4BY7pQqveW/FC8cuAo2fn
	 5sSC7rPIQk7tYUNItQRSgqNZ7BUpj6NKgVKbm59yNIi3VBOJZcvYif5SCCl0oW0PcrUDw
	 yRUG468oDNUAFpvEuPsHFWPpwBfE8f3z/UTWUo7xEuq+eAgIVl5uqsz1GRsQW8+awLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
	b=1gFl6Rp5uX/Lq8Tv+I4auOWtjEIwMRxgmbQ1NYRhk7tk1J4GTJhdjhyMazrusOZEkOsI
	 E3ok8eKhxjoKrzdIOQ/MDv39mj/eEf/j9cS4TodvVhQqs7SrCWjicYVkMBcuDE5phZQun
	 X3AiQNOgF1nYFkHZVYDTA1dCGQjLd2P5l/pgo3yUobHEVKL08S/lwA5RiVqIfGGQXSzfl
	 yl4nJhW86TG3vEhmUM+kBKfV28nAvQP38Q9DEm7omBzW3Ii0/4pIV6Hk72pE/qcEh82Nw
	 NBkzBQRLN3kMhoocx7rwZT8VxRMZPDw4YIC5sThxKp03e3AVzIUvosV2Ky+EAp0yY7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=jygcvcbr;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DA5606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DA5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=jygcvcbr
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559e9bf774so284783566b.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605508; x=1798210308; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
        b=jygcvcbrZfO0mQIF9Cv4rQ1+GKoqLMZi9WViQTUyOAzPe0G79WclE2WoOUlFM+BMJh
         CqScv1sX0zS730Fjf1mP06nPv6gx6cJZ0q2qeIChlOiBW2K8cc9+sDvULiwZ6frhpqMW
         vtAaA1NmjBpgMmqjRCmh68d9+Rjqah5if4ToKjtd/W3LPl5dhAYe4LwecC7XQSsp/PTX
         O9jhM07+3NWqQujRWodzUFu9ttVEdtPMlZtDHEP9ko8t+l+yjwJNe4ustH9CRkrmh6Ni
         j0GEgnXVqYZPOR1lIgZ7hv+nzBMumPCevzCuxmoREZ1jBtq55SD9ZEUU1gaGv8LOY8Dc
         VWuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605508; x=1798210308;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
        b=Q1mR7gUcbL3+pONY9r9Xs84BL+NJVeS6Em24FiWUPE6OjxXENgwNjYEPGkd0D3xC0a
         Q17ryiD9ehotc03e2KzmFBmgLkZ70ltaVx0ZJUgoT+YdBMH1+QmHKROpezO3I+/BdQqw
         gKRsYDXyaOa9gHeurzJAcnPm9zfh5GQt8O3IH7gUnUX8LhBfUiQP6wLlpx4Ek4qtEhIF
         Vg7y9NGfFvt03ML6j9EySAJ2swyp7fN4jaNYDSAOnmNV2squEhwu7yqXQ9z8gC5Cabur
         71eNUz/HY92LYReoI0BNkRYQIdqLCrLLuGnj+4LE+tE/Lfk8ycgy8/ldSTeNFletLuU+
         cYmA==
X-Forwarded-Encrypted: i=1; AL+hErFfYkBhmk+qMyiYeBt9thnJUI3B4rMz2kztNEommIMM4xiri6YU6SM/EWqkkbuRZjLrh67uJf1hiotHB1OA@vger.kernel.org
X-Gm-Message-State: AB4q+uGjLFlnkkRBY1tfjSVKDMC6jokqqjtqRcvB/QwWYO035ul2Akbo
	QY8xGU1WTki/+u8a5QLBq2Lpr/st44VmJfYY9Gvh+ivUGCvKOgK42kESIUaJgD2Hvng=
X-Gm-Gg: AZFdTZc625XZdbLwJwRU7Tfm++VZbR54heP33wdXHHWrTF3AEgJQskeGSHAxr+MQho8
	uZjcVEjppIAsiJ9lVcrsQZA2yMsb/XTR3co6aJfq2rCuEbhT8cdXrgw/AvmEBSNwMAqwbI4Mfx0
	38dzlDi+w4ThuViwcDLJaMzG+GutG1OWBEwDQwOdH8VxFQN4K+g4uHD/kxIqDqvJoXhwIHC72uG
	rh6w6LAchsqnIqi9C49hOOA7wRtNa3qgxaaCkrlWoHxKOn4lQ360TX1+0f0s3Y84EukYQkwFFMt
	9S2MPj7S8VSzv5Suww5cVhYm4SXu290rCjkAQgSkW9tLzYrTk0/J4zOxYEMVnU5EVUwidPmcSKR
	WnRTWHyqyTfi9HoI0UEy1FEbdPD8ILvLdSAbLMDjYI7tN+IpNvcLPjbjLmqIgQyTQI2NagWgoYg
	RcFfTGAurnTmVvGn81C50ac1Yuqc189kRRS/CLvfvAM3pDABa9qHG/V3FhzrOM8oTo5xp73IaM/
	u09ezkgt8Au7shY+PPO3HBZEJcRJvJLjST+1qH0DBPRaEc/gG93UuwfTajaQU3m+OBaUF6su9U3
	73iyJlONT8cSxaztaC3pCuB8pEHclk2JDCk+jRUeepu1/NoshVvSJjODncDMm1LIn6Ize7syYen
	WchRMlDQTTBFT09bqCMTE3DDWaPE1
X-Received: by 2002:a17:907:969f:b0:c56:9482:717a with SMTP id a640c23a62f3a-c56a375c9dfmr450300866b.40.1797605508445;
        Fri, 18 Dec 2026 06:51:48 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:48 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Fix pll_init() missing a runtime PM reference and 10nm
 patch porting
Date: Fri, 18 Dec 2026 15:51:46 +0100
Message-Id: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6CMBBEf4Xs2U1oEyrwK4ZDqausSQt2C8EQ/
 t0qHF9m3swGQpFJoC02iLSw8BgyqEsBbrDhScj3zKBLbZRWNaoyeJyGDz54JUGrquraEDW10ZC
 lKdI/yM6tO1jm/kUu/VbORqT3nJ/SUYPeCqEbvefUFoHWhOebgW7fv/Pa5lujAAAA
X-Change-ID: 20261218-10nm-phy-fixes-a15579ee9862
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2288;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=sgcRImrnnpIYZ216O2ea+fapb/EfleDN96VErQFRS6o=;
 b=3RVfi71YeyhClVqDZQLRsaa6l9f6TiCkOvXFTYYmvQwj1ugcrzuZ9XAfUrUnJ/O+QiaCnlGzA
 tt79zn2I8rtDH3b8IPv1SIVodKcIhfm+r0PAnNiU7MC2BVadtd7NR4x
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Plenty of fixes have made their way into the 7nm PHY driver, but barely
any reached the 10nm PHY driver, which is very similar.

While the display on the Fairphone 4 (SM6350/SM7225) has been working,
there's always been some errors during probe, e.g.

[    0.667282] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* DSI PLL(0) lock failed, status=0x00000000
[    0.667626] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* PLL(0) lock failed
[    0.667842] ------------[ cut here ]------------
[    0.667848] dsi0_phy_pll_out_dsiclk already disabled

[    0.943303] ------------[ cut here ]------------
[    0.943315] dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set

Port the various patches from the 7nm driver to 10nm, and as the last
piece (first patch), hold runtime PM reference during pll_init().

With all these patches in place, the dmesg is clean during boot, DSI PLL
lock succeeds immediately, no zero divisor warnings, and the screen is
working properly.

See also the following for a bit more context:
https://lore.kernel.org/linux-arm-msm/DLNL4OAG2D1L.2EI2N80LMZV8N@fairphone.com/

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      drm/msm/dsi/phy: Hold runtime PM reference during pll_init()
      drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0 updated from driver side
      drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1 against clock driver
      drm/msm/dsi_phy_10nm: Do not overwrite PHY_CMN_CLK_CFG1 when choosing bitclk source
      drm/msm/dsi_phy_10nm: Define PHY_CMN_CLK_CFG[01] bitfields and simplify saving
      drm/msm/dsi_phy_10nm: Define PHY_CMN_CTRL_0 bitfields
      drm/msm/dsi_phy_10nm: Fix reading zero as PLL rates when unprepared
      drm/msm/dsi_phy_10nm: power up the digital top before starting the PLL

 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c              |   5 +
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c         | 138 +++++++++++++++++----
 .../gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  21 +++-
 3 files changed, 135 insertions(+), 29 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-10nm-phy-fixes-a15579ee9862

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

