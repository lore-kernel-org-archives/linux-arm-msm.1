Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605512;
	b=Jt1PpnQjw/3RDAG5c+V/1c20LXmkH3d/jNkYunNmoGPBkGYgC+jvG581aw3IUzWPjMU/
	 RG95Etx76bFDX2tihbXnLq5E+05M4lgUm9XVfA38R5VKAHtw1s87IXBxTQGkPOUX1Hsvg
	 RPz4Dd3fR4MzschTA+wMiqn6Reiqsj6Jo6Lz1r1l87EPK6coXTt/ofhkpyLFSXk4NmGH8
	 v2/rF+63IgHz7tQ8Cxs/KDaspC3pAvuglifJPeAduUmMA1xf117wN2bW4qV1Yn0UEwAOf
	 o8V65VCi2v0ksx3OkoJBJDmE9WJEYjnQI2GV0tWJ4M7Ix13Lunsk6e7HJx23q3J9hrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
	b=N2UkvkJH2ZuejwRAGNWXEmvk1V0ERb0jH641YQmRgkKJTdlX+IqTS/XTIS9bimk+xZLf
	 dy8odCL4Thc88vWBn/vOAWsfGAyc5k/lvQTPEFFU9R7zhlbRzLKVOJ6CB8Oemz57pQ+bX
	 gNk7yfHAOIVoIbW1kv7o+ut2yUZ+mcsEGc3XAAbG6ZvA21V1XjyJjFi4dpF7qzYZlL3QR
	 jek0adx2UWvq1VNbYURTsaq0uGiMlCEXd9rzZB+h6d7dx5bWbV+fnlLYWaFVpvYHSrxGG
	 lY1nHrU2WihsFxn4J7TQXcM2fuqBHSaJ1U3TMnBmo2wJPW4y7RGQLYRYqjzyE+ijLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=mt7ffCuy;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2CA606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2CA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=mt7ffCuy
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a192844so304749566b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605510; x=1798210310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
        b=mt7ffCuyGPNr0W3Agp8RVreq3EA+Op/J9m2/fKdxpM84w2MRukCEwaHGfCtUhR5MH3
         FmPbWZgCH1ZApR4kw00XI/AjG/jj8dwHdaxN+hUeCOIo1YOPHVj4foQk2wvcxbzokdPr
         L9QvKz0J4x6Ig34udQ++ld3IFOuLNKPxnCno+fsYQN2ivfYiiT52gyS105PSi4n7MzLB
         E4swe8+YlLXc9XkTdA+OYP9JvJ5fAeU/boRPCu8CTF9fGM6NJhLgej57IKLQB6S9Ur+B
         Iv/DJ7lc1WFCTSRtnWMo09MWF3ho+D0hhTX0CgjD7khXazfopSn47yXGtYynLu0XwwKe
         p2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605510; x=1798210310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
        b=JVX7emGb1WDHialcM2I/AFSp6hCPowyW5AVjcJJL9JhhzYYubkZ1JWFx7BnwjntQGV
         JFAWUdXWBnZVSIO+1U5iBw6gVxn28jgvWgLSNTH4GNMtVP5GZYZDVu09RYhYIw79O9W1
         JKbedsCY49j4ecNSOnpEhUg67MO5MhhnT1DgJVCQsK+ZZMtP2/XmWIIIhVQy9QTOFbtY
         X/zSn45CiKD5ZqI1KWAqwXIryKAnrqqjMQ0t4xp++toaQpGDhjMqC+CGORmtRvyH8mZF
         uGS9zwQv43v7XKRqPZ9gEvG34TfZZEnmL4aUQuuChlOJS2jeBRMpCM4JpNPfO5Yz/AL9
         n3+Q==
X-Forwarded-Encrypted: i=1; AL+hErFWD7xVOJUPPze4iuqE2pyNYIdvb0nIlE9Vuk2/ZN8JxO4ZLiSW0doqLVw7dYW02h/s1BOg4WoxtMTqY8iB@vger.kernel.org
X-Gm-Message-State: AB4q+uEEuLs5oQvmskq0dQ6V4gPCYvczzPv3si9rMLFWgwGaUghyd+Vb
	LMbUuZFHw7hGFHiNb5sVc+OKYLlh7YweZvw9jf6ADhxq8x6Eto4oo19J4lKnC48Nj6416x8eKre
	n42w6r86/0w==
X-Gm-Gg: AZFdTZf+QStdL3r8y8oLoAS0xgXg/HU/qpxg9eHPaVT8YbQ2h/4qq3Lu9jIyLhfEEBL
	OT2LXYtrl3ImoNXgSWXpr4epBrYPiWYRXV3SRihJDmmnLdq9OtC3oisSc+FJ4RU5P17dX6WGU0p
	bWSEvzyJgGNcrBmrVPm3p1ZzgHCs8N/hsF+c6F6ZSL4mDM6uOIdzXoSoTT2cTuA5zV82zFL19TM
	dDjWZ6JsE+BslqANcQSNi2RIvXy3aZVoTVlBflRFyBjL5HR1+xJPwjiavvEHPvIG4CSyoBds+im
	TGKK4UUZulCPyPh50Ezy8miGaCHowYejmFSRwYxW6/77rkMUQzHnRXplk37rw4gWbBA67hIvV+j
	ROrufMwP9VTgyyj8BL5g1lHURXmvI5MQTSUo3bpWf0Cd0nKUO4lPxxbqnrSuqDxn4wXCj66tlee
	0D3xwfk+XV7nuswbti6pX/fk1xAaxn/ZLfUNbsb8D6aDwQ+c6ImuzNx1AQO73N4G1VAmmtM7At5
	CsduOGsnp73+Bn+dLeRS9LEzK53G1ub273kxTQBrJBJ2JTBQy4T3nKHsNf0Wj/X88Q24gMc/4hk
	Pn1nw2hHM26txHLGhOFES3C/f/6ulu3iAYiqqMhEfmYopMuHhoXL4kOGet1hHC2c1mfxnGfr29T
	5y+ufr15XaT3EeCUeES1Qmd1LFuW5
X-Received: by 2002:a17:907:d301:b0:c56:9574:13f8 with SMTP id a640c23a62f3a-c56bfc787bcmr206433366b.47.1797605510447;
        Fri, 18 Dec 2026 06:51:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:49 +0100
Subject: [PATCH 3/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1 against
 clock driver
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
Message-Id: <20261218-10nm-phy-fixes-v1-3-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=4958;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=uHFZP7XieAZtvf5sSBO6jkFd5Ko9apK9+t2wcKwSYwE=;
 b=PjAK+TKZrIjhOJC/iZLT/j3ddu1vlNoiDt3IWBp0SSJw+rKwRLFOsUEizNkJ64qDe4TG8Mcyt
 7ieN3FZqlH/CNmPiGyHCN+qZpGCHTIxgOrwEAhkdo6GCyd4K1gdyA1x
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

PHY_CMN_CLK_CFG1 register is updated by the PHY driver and by a mux
clock from Common Clock Framework:
devm_clk_hw_register_mux_parent_hws().  There could be a path leading to
concurrent and conflicting updates between PHY driver and clock
framework, e.g. changing the mux and enabling PLL clocks.

Add dedicated spinlock to be sure all PHY_CMN_CLK_CFG1 updates are
synchronized.

While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c         | 35 ++++++++++++++--------
 .../gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  4 ++-
 2 files changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fa6e8ec90810..fee2ea345e99 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -77,6 +77,9 @@ struct dsi_pll_10nm {
 	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG0 register */
 	spinlock_t postdiv_lock;
 
+	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG1 register */
+	spinlock_t pclk_mux_lock;
+
 	struct pll_10nm_cached_state cached_state;
 
 	struct dsi_pll_10nm *slave;
@@ -325,20 +328,31 @@ static void dsi_pll_cmn_clk_cfg0_write(struct dsi_pll_10nm *pll, u32 val)
 	spin_unlock_irqrestore(&pll->postdiv_lock, flags);
 }
 
-static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
+static void dsi_pll_cmn_clk_cfg1_update(struct dsi_pll_10nm *pll, u32 mask,
+					u32 val)
 {
+	unsigned long flags;
 	u32 data;
 
+	spin_lock_irqsave(&pll->pclk_mux_lock, flags);
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	writel(data & ~BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	data &= ~mask;
+	data |= val & mask;
+
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	spin_unlock_irqrestore(&pll->pclk_mux_lock, flags);
+}
+
+static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
+{
+	dsi_pll_cmn_clk_cfg1_update(pll, DSI_10nm_PHY_CMN_CLK_CFG1_CLK_EN, 0);
 }
 
 static void dsi_pll_enable_global_clk(struct dsi_pll_10nm *pll)
 {
-	u32 data;
+	u32 cfg_1 = DSI_10nm_PHY_CMN_CLK_CFG1_CLK_EN;
 
-	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	writel(data | BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll, cfg_1, cfg_1);
 }
 
 static int dsi_pll_10nm_vco_prepare(struct clk_hw *hw)
@@ -503,7 +517,6 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 {
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(phy->vco_hw);
 	struct pll_10nm_cached_state *cached = &pll_10nm->cached_state;
-	void __iomem *phy_base = pll_10nm->phy->base;
 	u32 val;
 	int ret;
 
@@ -515,11 +528,7 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
-
-	val = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	val &= ~0x3;
-	val |= cached->pll_mux;
-	writel(val, phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, 0x3, cached->pll_mux);
 
 	ret = dsi_pll_10nm_vco_set_rate(phy->vco_hw,
 			pll_10nm->vco_current_rate,
@@ -657,7 +666,8 @@ static int pll_10nm_register(struct dsi_pll_10nm *pll_10nm, struct clk_hw **prov
 				pll_out_div,
 				pll_post_out_div,
 			}), 4, 0, pll_10nm->phy->base +
-				REG_DSI_10nm_PHY_CMN_CLK_CFG1, 0, 2, 0, NULL);
+				REG_DSI_10nm_PHY_CMN_CLK_CFG1,
+				0, 2, 0, &pll_10nm->pclk_mux_lock);
 	if (IS_ERR(pclk_mux)) {
 		ret = PTR_ERR(pclk_mux);
 		goto fail;
@@ -698,6 +708,7 @@ static int dsi_pll_10nm_init(struct msm_dsi_phy *phy)
 	pll_10nm_list[phy->id] = pll_10nm;
 
 	spin_lock_init(&pll_10nm->postdiv_lock);
+	spin_lock_init(&pll_10nm->pclk_mux_lock);
 
 	pll_10nm->phy = phy;
 
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index e13c2bf07a20..82b2cc267a53 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -13,7 +13,9 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 		<bitfield name="DIV_CTRL_3_0" low="0" high="3" type="uint"/>
 		<bitfield name="DIV_CTRL_7_4" low="4" high="7" type="uint"/>
 	</reg32>
-	<reg32 offset="0x00014" name="CLK_CFG1"/>
+	<reg32 offset="0x00014" name="CLK_CFG1">
+		<bitfield name="CLK_EN" pos="5" type="boolean"/>
+	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>
 	<reg32 offset="0x00020" name="VREG_CTRL"/>

-- 
2.56.1

