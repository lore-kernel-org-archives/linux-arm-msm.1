Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605514;
	b=KnRRRwDabFNmsNdzDknf7vvGxX4AYqUYHzAPEALIiJap9vTzv5NXwrZBF/K7j35CGn/n
	 L3Q7YU5D5l9xL+c+O+S0dVjxdbPqANs4cg1rTKK96We5jqeFfYnwwy+VLgY/eAAxQoKca
	 0I4o/rnxdF/tjBHMwjpsS3yuaDM5gleopRBHkMoese629KRddoRTcy3F3IBVYqzj7Kr8p
	 dp2Rgg6oBsoLrMrpnQWJELbKdeE4r9v+wZJdZAEQdRhfiaEWQ6ugBu4B7ayD/dEhg9TsV
	 HzC1hEizVcQqY3XV/z+4Pdy2GsRISgu1QIUYqDYJKPlOOhFXj9p0T+ERnwBtL2qi62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
	b=rogyOpQPX20R9XCYFD8tNVJzw9t3zLp4MR4kLAcN0aa9dcjWO8wUKGXgJoJHuVg6awnu
	 M6mLkqNZFa3QJ4sQ95gV+NPav9ep00iLD72zjseMjC34e9nH5CZ5ditJ7XqFyHMe4kcA2
	 TuYZ9hQNvF0wPRVLiRgNOn959pfS8Q8AwjI386Zam8hT2o9UQI/fhdj5Hs0jkhusSlkkP
	 VBEHhUzCpv5wIfNagRXNFh/1CVfalbLr+b2b2lNg6yG7u90G7g+koXlU3ostfIGGi8DcU
	 BiXODr1tgCWTGarlD1xVWwpWapbZu4ILGFYUrTF0Qhix6QgOYIac7iAVVGwL8uYmxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=GQucnjtY;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057A6606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057A6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=GQucnjtY
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so134381966b.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605512; x=1798210312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
        b=GQucnjtYZSACiYwlAMBqssu9nDZ0lZRqMckipExUkSp3Vup3AI3/PszOPQb9Ukulup
         GKAWnFntfRdLA5sUNZLqk6Ag7k0suk2ihxtuOCRXf4fEfu3ICqEv+WAVDErUMSXCJgsk
         ac0oopm4g28tM8HuzzFRVJ8r/KZF0hvL06+CE6a+T8o3aaWbfrB9bapxI0vfgwz4T+m4
         I+pdvQ78XOWBpQA+ceXj1I28ZrCQ4aJi5nPFYOnVxPCeH1ADUquMTawCVFBuAhbbkfYa
         Vz2sQ0riViAdqWWId2prnuQCz7cJhB8mDl/fZgXSTwkVK5fGY8IAjxLn/8Q6O0q8M09A
         YeDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605512; x=1798210312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
        b=w2fVWpNrYsi3dT9Tlzmecu8BdBOv1nmqo2F7jbsuz/QxljYvj7EPPUmkoR5NocrzNd
         B8zp7ci1exOVvO0h/p/5i5OGNbWkAMSh2HIVfvXnReZ6WTELfypMvzVan91bwlxCFH1I
         vXhR91p5WFdpzIFPSZs7zWccTmVBn1YbVzquGg4+MBMDn2U2we6DYF4EEWHy3nUhcQie
         HSGJLe3zX4lE+BrqtV1PO+eMiESmaNjhThL4w+vmYhNCl1Ct+VHQPVN8YudtT8ZqLU58
         ErVGmRt45o8Bk0mQf4ndaGOXE2cf/CaGvObyb1coTOxzqHhGFETfKzBkH0AV0kNFmwnh
         yOqA==
X-Forwarded-Encrypted: i=1; AL+hErG0kQGHBkC5X5vr5k+LhLsYLGRKmUqAwbWPkugD3x3tfBkryZerE6SVhIOzz0e2MQ+SbkyFPiLsQp+qz16m@vger.kernel.org
X-Gm-Message-State: AB4q+uE3lE7lGcll+bXF2EOHnVNXTkUTlUVr8FxGiZhcCWNBYAChGfDd
	xxU40mWZYDhovZZ2B2vGcZoiNV060E09r2yrwIZj4hQ7ZiWCsKZtlPKvyBVrOsXpHpo=
X-Gm-Gg: AZFdTZdoRYNLOpLnztTKQgNF8BNXCHLCDucuuVGMuYg9RvJ59THfAKfTMAEbWtyyFSE
	TzlybjuTRZlFQx61v05s7Yon2anJNDK2zrSuWoI/6hEYCG+xH6teJSXmNHpFCg9+TpN2qQtagcM
	TuCpdG4henQOfbbJdMEPIgh14cNU9TNJK6yrSSG9gmJ46W0wdkE1m5Kr3Y9xx0y7jvq2e92NfyE
	jSKgGSR5JPt88S+GXFaKsVonim49YZoR7iD3c91RKSvlp365tqjAf5kgVxL4yumfr345rq7EzDP
	tquShmS6DRy3i8+y57SOXutLvjRvVKIcPK7GmijCP7H45LbUDc84OQojtKLMrJdfD9bvH1KcynE
	ia32tBfAdBFL4675JgXoRmOfr4p+5KGbzZ6+1CxI34ItmI1/JwDuD37HG3ZQGbw7izChm9UP4Ko
	fAN+fFC25m4XILRlCnP+FnVwm8XyRFSzokcqSbE0poUiIehmMPwUDjBffgidcndL6HePB/kkfCE
	/ORBjbOG2jxwiN4wOb/DmCSDL0zMzl+qvBAGc5SibVNIvUkZ13mzl9eh0qVEnJBkaSb1G7afunE
	uJ4fZE7heCP3PCyu5pgKK/klvua+5WiqdUydEWqoE6REqytjoMXlr0ie+HK38KuvSXgyA/HaYMA
	/YR5Dvrsw8qfj2rKtbYDiS7E86XCfSZYBGpRxUDnp4viZjX9org==
X-Received: by 2002:a17:907:d7c9:b0:c56:10ea:6db7 with SMTP id a640c23a62f3a-c599117fdfbmr8365066b.15.1797605512523;
        Fri, 18 Dec 2026 06:51:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:52 +0100
Subject: [PATCH 6/8] drm/msm/dsi_phy_10nm: Define PHY_CMN_CTRL_0 bitfields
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
Message-Id: <20261218-10nm-phy-fixes-v1-6-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=3322;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=659NsSKv8d0PZrVVToVzGLCbwgEHMIOpvj3xHCsd/BI=;
 b=bfJRJfPcxvAyLzFHfXJhev75oDh3uc6Y4BXPDI0oOCAToFHPjnKDiQrD8q0CjHxNK0wC95h+x
 gqy1jJKzQR+CVT8Rdr90oOCjOCDlfMOBXhPt4olsOCBe4a9xtzcDXBL
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add bitfields for PHY_CMN_CTRL_0 registers to avoid hard-coding bit
masks and shifts and make the code a bit more readable.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 17 ++++++++++++-----
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml | 10 +++++++++-
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index a274a90fa2f6..d82da58bb644 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -304,18 +304,24 @@ static int dsi_pll_10nm_lock_status(struct dsi_pll_10nm *pll)
 
 static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 {
-	u32 data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	u32 data;
+
+	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
-	writel(data & ~BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	ndelay(250);
 }
 
 static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 {
-	u32 data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	u32 data;
+
+	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
-	writel(data | BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	ndelay(250);
 }
@@ -843,7 +849,8 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 	}
 
 	/* de-assert digital and pll power down */
-	data = BIT(6) | BIT(5);
+	data = DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+	       DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	/* Assert PLL core reset */
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 079a980dfa27..bd5cd769ab5e 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -21,7 +21,15 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>
 	<reg32 offset="0x00020" name="VREG_CTRL"/>
-	<reg32 offset="0x00024" name="CTRL_0"/>
+	<reg32 offset="0x00024" name="CTRL_0">
+		<bitfield name="DIGTOP_PWRDN_B" pos="6" type="boolean"/>
+		<bitfield name="PLL_SHUTDOWNB" pos="5" type="boolean"/>
+		<bitfield name="DLN3_SHUTDOWNB" pos="4" type="boolean"/>
+		<bitfield name="DLN2_SHUTDOWNB" pos="3" type="boolean"/>
+		<bitfield name="CLK_SHUTDOWNB" pos="2" type="boolean"/>
+		<bitfield name="DLN1_SHUTDOWNB" pos="1" type="boolean"/>
+		<bitfield name="DLN0_SHUTDOWNB" pos="0" type="boolean"/>
+	</reg32>
 	<reg32 offset="0x00028" name="CTRL_1"/>
 	<reg32 offset="0x0002c" name="CTRL_2"/>
 	<reg32 offset="0x00030" name="LANE_CFG0"/>

-- 
2.56.1

