Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605513;
	b=fQScAEK4Hk/QsJ84nyAT+nz3VF7GlnWGmbrirIG8w7oBcbrOpO8kbnhvivBWAo3/f24x
	 +8607tunk9SzfdkxMUeY+tfY63Ef2dEsjV4qPME4xSFA739DoSmV+XP26WDIbihwkl/3D
	 0/oIbPnwgGXG1dLfSTcOR9D5WoTVvC1ZUnRnzqLE5ahDwzGlyLK+NowHkDdVdNUY3ZAV+
	 DLxy0X421jilzAvDkXSjZW3L1NPk05/kDHGV0E6ttQU1sRfwdVnfm3Zn6VgXTC0K/tt7T
	 rxjEKiz98Kmv2zcfbgukiIE5SwcNXub0cAnmUmSx0T6YtOpgjpjXQta5ogsA5n76/9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
	b=HupVcW7qAentc7oUs6mLdh7+HzfNp08ndK3+SD5K9KIJO6fk0T6hzcVP/kKcWnUAe3z+
	 G0TquX1Rp2xs2HgfKst7rj+CVB+QpZkoIsGcJMx4Yd8lUPWI78kJKiSQRJHZUddL3xtFi
	 /EYvgECr16giV/SJ3dKkZ0yIqisawGV3FfyTyFq/wKOjSN43MgMyg+LE5Vkerxj7dwWZq
	 wqnR+89UtQ9XKje/O9uoA3J+np2KVX+MbPrvfSiGyS20F4ezNO9XXeChJo1lFLzUgbjiU
	 f1Aekry8a/vpJObBg20w0OpxH76cKKucW2MRv+QN3xIuYbe17ryc656WEnTW5GwRrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YlwI5Avk;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B253B606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B253B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YlwI5Avk
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566eb60272so347630866b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605511; x=1798210311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
        b=YlwI5Avk/VcHKFOGA3baErebjsIk5Hvh81vcjLl7JEoIGEIeAkB3x6O6oaNsUB0+3o
         TLi2pQHT+tAeuVFtkjh1RPpCyCur5IqIv30e5sbEjzLCHpMmxz2eUiVcCpbxytMfLpZs
         H8V/tGCujUk8uRb27CeBtdTgra+55M3reDT+ES+Xv4EfzTY7nNmsh6+1Z4tCHUf5k+sM
         Ddux/VFP6LXOc0aRcZOU75Nz6o7wdXlu4i6BKRHFVZYXBIsUm9H/4uuRsul3Act3GQHM
         yr+/BiZgtqY6jBfJq7F2Arq2dmq8M+L+f2pnERxD23MJ4QoKVZjySrG7AzJFrSeiJaVl
         z4/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605511; x=1798210311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
        b=aOj8blNjVpCP2DluNWzS2I6pgJCPuCJ4/36+C9KnzF727AW0+Un2Skw7ZlscMfXVoH
         4u8ayk4fsUBMGTc7POWM57aZJyyMpHTDdQDH+b/8F6XU5uGuUglonLIgxSkXFPowuN7N
         L0KUFUke3VAah4Ig5qYCLcLwSL2Rzo7hJAAT9bs+1VMQsMTOC76ykl0R3yi16Lhj2V5Y
         E34pUS8Ib+5uLUraBSV7/8SrY+5ppfLcfmIufPuGv259+95M3obOZBBYP+m7Cxvm0gMT
         yPPd0Uj8cG4sUA3+mLQpQpp3kSMqy4TbPNPXpcWybCO9iRFX5k05LlmAy0hhe4mXuVoU
         Y4sA==
X-Forwarded-Encrypted: i=1; AL+hErGnexVg9khFM4QKoRUkeUhePRdflH2Bqftnv+jV4DeFOLLYDllP8qMJsHpS1B4+uBhN0+zMOBAfo3myETTB@vger.kernel.org
X-Gm-Message-State: AB4q+uGi/DK7Z64FhMbtka/7QmjD/G5fCRj894hp7u8ZjYDd0T67awjh
	KjdjLRBBTpxHp/RKWerppOUoP9J0iZXa9i+yl4hiDvC3PXxFudrg8ZEDyfauTbRS4iY=
X-Gm-Gg: AZFdTZdvqKRToopYX21D83dA4r985mB0rITgFT/2NJKIj2YOaR8InSBlzQjlqdzezSz
	vaH2Z8DSYcAWcn6snJRkNncjiUCGzEL+P8bIeCoNU2dw9c33Q6UvCGotpiMBTK0nQ9lo4JaXUz/
	3MCyEyLsho2J1otLuh4hbuyxP/J0H6MHsVR2sAQyN+n0c63piSdGbzFwdwTOiwWo/pdq29ZoE3X
	UsY5eAFmovYTpQsA4YA5lWPZ++g5085YTgHhZknhIYNxKoPg7RjPHN7w1taau3zDtPiVuXQSvb1
	/2ulXdbG5fV8+vKq377UkxFRyDjbaXL+2xQSlgBRsjQHGqTp5HnMj4jHv/A58BdodY1kZ1uabQ2
	QuMLIvhuJlu4st2NkJGLUwMssykrq5YDDU3aQPtbfK01FcSLPcg9HOLDVJ1vhh13b48UyxkwtXB
	2kFbQjuOUUAj5laZ2f7BCUXMOSYBqOnxwNFd1vBe9oMvNRz3RKlR9DQ8EdPvShhv6ZdmIRag0o0
	1cUvE6ydbd8qLrrbdqEefAg+LmHvwHYneFylMZNBWJSB3VYA1xgyQzCrJJb1BQ2rR5bNyDQLNTP
	3dAdxF2C0/fdwYoTwWSgmhiGiAfJ+cf3eJ+JlUcLD8fN2ry6Tyn5bxgW00hx5ptx0zeRQZSfoD3
	8dmNb64f62z/aN74SPVJNkrIyIJaVgA==
X-Received: by 2002:a17:907:3e0b:b0:c55:699d:1b19 with SMTP id a640c23a62f3a-c56a35bd0c5mr441333066b.21.1797605511224;
        Fri, 18 Dec 2026 06:51:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:50 +0100
Subject: [PATCH 4/8] drm/msm/dsi_phy_10nm: Do not overwrite
 PHY_CMN_CLK_CFG1 when choosing bitclk source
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
Message-Id: <20261218-10nm-phy-fixes-v1-4-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2358;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=zgXYRRlQmpHoNx6We8Mv9nTxHBTtGnPq71D725raGTE=;
 b=IJdCYyhy5qIEGs2J+zrRV5193KjiBsEoP9dYFiC8l9C8sJgYzY3/gvgWOF5REfWsCP89zqqaB
 7mWDDshEjK0AsKTKXgNvPlHGE6jfz//4F6Nx33PKA9Li0hj2cH5uEXj
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

PHY_CMN_CLK_CFG1 register has three fields being used in the driver: DSI
clock divider, source of bitclk and one for enabling the DSI PHY PLL
clock.

dsi_10nm_set_usecase() sets only the source of bitclk, so should leave
all other bits untouched.  Use newly introduced
dsi_pll_cmn_clk_cfg1_update() to update respective bits without
overwriting the rest.

While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 4 ++--
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fee2ea345e99..fad6a6e679b2 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -547,7 +547,6 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 static int dsi_10nm_set_usecase(struct msm_dsi_phy *phy)
 {
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(phy->vco_hw);
-	void __iomem *base = phy->base;
 	u32 data = 0x0;	/* internal PLL */
 
 	DBG("DSI PLL%d", pll_10nm->phy->id);
@@ -566,7 +565,8 @@ static int dsi_10nm_set_usecase(struct msm_dsi_phy *phy)
 	}
 
 	/* set PLL src */
-	writel(data << 2, base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, DSI_10nm_PHY_CMN_CLK_CFG1_BITCLK_SEL__MASK,
+				    DSI_10nm_PHY_CMN_CLK_CFG1_BITCLK_SEL(data));
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 82b2cc267a53..884172590ce3 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -15,6 +15,7 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	</reg32>
 	<reg32 offset="0x00014" name="CLK_CFG1">
 		<bitfield name="CLK_EN" pos="5" type="boolean"/>
+		<bitfield name="BITCLK_SEL" low="2" high="3" type="uint"/>
 	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

