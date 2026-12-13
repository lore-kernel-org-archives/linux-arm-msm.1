Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189350;
	b=y8l/M/VqW2ejMvBUrAOGvka++I1otU1zIo81k1LRp5EajdhYCtI1WJ7xm0mWi/QgwgV/
	 kLn3zqhDIg13aLG+UoNuJ31qoLutiUbEIZRpXOAvNvOKcQqKEq63noLV4cxPbeokdI1e6
	 kseb8Uo0pI93QuFXr4js74UGov/naSWTRcWboOj+bOYj7kEPSBQnDJ8BiKZZZ2sTl71fx
	 OFuHo/yji9zxG5oqke3+PxiAOtavYU9ZI3u2mc5viAA3huh6mTcB5lZ+ih1WlvlbdvBiL
	 Zz+e5n8Rl6ASCvTjAcnAsmeKrZ8YCCzxlhhP8/jOhHuadAJ/tSavB9l/JXUfjk0WoTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189350;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=j+VJq5Ui/KptDlJAD7/Ee+96UpOdcVQ8UMVLUlBBvy4=;
	b=lQrgrYX65ywtbpoKM9GaYX8pW4ZQuaFj2j0MyvNJzp3ZZeATr961sZJVYV76jRiUDc9C
	 7nA+QCj10Jy1lYMkPGdcV0iXYx5Xn0+oKjwf1NCe5EutiokeRCR1PwLeD2RO29wRY3PlZ
	 AZrFqhoVr6drCDlGVccVt2ZARRFfJh4DMpDbPB9uRPKqNgpDITR6s1DC17uLhxbI3zYfR
	 d0Hn76wCgidTeKW75IHSrHIw1T5I84SMfQ3uCjYNco9u8fvOP1kiot31Hch9Xj/WbqKK/
	 RciIWr5MuDEGXm+Di1pIARQehjlGu7/xlxzwThlOaDTuG3zgKN9ICYrG72Y5qhNqXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UG+sX0QC;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FA4606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 19:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UG+sX0QC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=j+
	VJq5Ui/KptDlJAD7/Ee+96UpOdcVQ8UMVLUlBBvy4=; b=UG+sX0QCpDUEuFpgMu
	fbmdOSw7fuVKX5DlbT8l4hVOsf4+Ea+C+7rU8nCue31m9cL5KoNmnXAr/40jEzxS
	awwSvdx56UpNQJe9AW6x2VuOaIdqhmBZ42vCxb3KjgDnUC7WNdwKQiE8eb3oHrSU
	NJPtLclG3tjZWomZsFve+UWJU=
Received: from localhost (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgC3LoS37h5rqv2kLg--.40688S2;
	Mon, 14 Dec 2026 03:15:04 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] drm/msm/dsi: reparent the DISPCC link clocks at runtime
Date: Mon, 14 Dec 2026 03:15:02 +0800
Message-ID: <20261213191502.29168-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgC3LoS37h5rqv2kLg--.40688S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Kw1UAw48uryrtr1kZw45GFg_yoWkCFWkpr
	W5tF45tr48Aw429wsxJF4DA3WSqF1ftay8G348Gw1fCwnxtw1UXF4Dua42kFy5ta4kWw45
	ua1qk34UXFyrtrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piGXdbUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RhMUWse7rjqewAA3e

The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
PLLs while the PLLs are running.  The device tree assigns the parents at
probe time, when the PHY is still off, so the mux update cannot
complete and the RCG keeps its previous parent.  Rate changes then fail
with:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Move the reparenting to dsi_link_clk_set_rate_6g(), which runs after the
PHY has been enabled.  The clocks are fetched optionally, so platforms
that still use assigned-clock-parents are not affected.

A bonded DSI slave is clocked by the PLLs of the clock master, so the
link clock master is recorded while the components are set up and the
slave reparents its clocks to the master's PLLs.

Tested on the Xiaomi Pad 6S Pro (sm8550), which uses bonded DSI: the
display comes up and the RCG update messages are gone.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi.h         |   4 +-
 drivers/gpu/drm/msm/dsi/dsi_cfg.c     |  15 +---
 drivers/gpu/drm/msm/dsi/dsi_host.c    | 103 +++++++++++++++-----------
 drivers/gpu/drm/msm/dsi/dsi_manager.c |  10 +++
 4 files changed, 73 insertions(+), 59 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..be227e28b 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -85,6 +85,8 @@ int msm_dsi_host_register(struct mipi_dsi_host *host);
 void msm_dsi_host_unregister(struct mipi_dsi_host *host);
 void msm_dsi_host_set_phy_mode(struct mipi_dsi_host *host,
 			struct msm_dsi_phy *src_phy);
+void msm_dsi_host_set_clock_master(struct mipi_dsi_host *host,
+				   struct mipi_dsi_host *master);
 int msm_dsi_host_set_src_pll(struct mipi_dsi_host *host,
 			struct msm_dsi_phy *src_phy);
 void msm_dsi_host_reset_phy(struct mipi_dsi_host *host);
@@ -98,7 +100,6 @@ int msm_dsi_host_init(struct msm_dsi *msm_dsi);
 int msm_dsi_runtime_suspend(struct device *dev);
 int msm_dsi_runtime_resume(struct device *dev);
 int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host);
-int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host);
 int dsi_link_clk_set_rate_v2(struct msm_dsi_host *msm_host);
 int dsi_link_clk_enable_6g(struct msm_dsi_host *msm_host);
 int dsi_link_clk_enable_v2(struct msm_dsi_host *msm_host);
@@ -116,7 +117,6 @@ int dsi_dma_base_get_6g(struct msm_dsi_host *msm_host, uint64_t *iova);
 int dsi_dma_base_get_v2(struct msm_dsi_host *msm_host, uint64_t *iova);
 int dsi_clk_init_v2(struct msm_dsi_host *msm_host);
 int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host);
-int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_host);
 int dsi_calc_clk_rate_v2(struct msm_dsi_host *msm_host, bool is_bonded_dsi);
 int dsi_calc_clk_rate_6g(struct msm_dsi_host *msm_host, bool is_bonded_dsi);
 void msm_dsi_host_snapshot(struct msm_disp_state *disp_state, struct mipi_dsi_host *host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi_cfg.c b/drivers/gpu/drm/msm/dsi/dsi_cfg.c
index da3fe6824..d46cca57a 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_cfg.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_cfg.c
@@ -284,17 +284,6 @@ static const struct msm_dsi_host_cfg_ops msm_dsi_6g_v2_host_ops = {
 	.calc_clk_rate = dsi_calc_clk_rate_6g,
 };
 
-static const struct msm_dsi_host_cfg_ops msm_dsi_6g_v2_9_host_ops = {
-	.link_clk_set_rate = dsi_link_clk_set_rate_6g_v2_9,
-	.link_clk_enable = dsi_link_clk_enable_6g,
-	.link_clk_disable = dsi_link_clk_disable_6g,
-	.clk_init_ver = dsi_clk_init_6g_v2_9,
-	.tx_buf_alloc = dsi_tx_buf_alloc_6g,
-	.tx_buf_get = dsi_tx_buf_get_6g,
-	.tx_buf_put = dsi_tx_buf_put_6g,
-	.dma_base_get = dsi_dma_base_get_6g,
-	.calc_clk_rate = dsi_calc_clk_rate_6g,
-};
 
 static const struct msm_dsi_cfg_handler dsi_cfg_handlers[] = {
 	{MSM_DSI_VER_MAJOR_V2, MSM_DSI_V2_VER_MINOR_8064,
@@ -342,9 +331,9 @@ static const struct msm_dsi_cfg_handler dsi_cfg_handlers[] = {
 	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_8_0,
 		&sm8650_dsi_cfg, &msm_dsi_6g_v2_host_ops},
 	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_9_0,
-		&sm8650_dsi_cfg, &msm_dsi_6g_v2_9_host_ops},
+		&sm8650_dsi_cfg, &msm_dsi_6g_v2_host_ops},
 	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_10_0,
-		&kaanapali_dsi_cfg, &msm_dsi_6g_v2_9_host_ops},
+		&kaanapali_dsi_cfg, &msm_dsi_6g_v2_host_ops},
 };
 
 const struct msm_dsi_cfg_handler *msm_dsi_cfg_get(u32 major, u32 minor)
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 78f0fd259..41e8a05a5 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -128,6 +128,9 @@ struct msm_dsi_host {
 	struct clk *dsi_pll_byte_clk;
 	struct clk *dsi_pll_pixel_clk;
 
+	/* For bonded DSI, the host whose PHY PLLs clock this link */
+	struct msm_dsi_host *clock_master;
+
 	unsigned long byte_clk_rate;
 	bool byte_intf_clk_div_2;
 	unsigned long pixel_clk_rate;
@@ -267,6 +270,7 @@ int dsi_clk_init_v2(struct msm_dsi_host *msm_host)
 int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
 {
 	struct platform_device *pdev = msm_host->pdev;
+	struct device *dev = &pdev->dev;
 	int ret = 0;
 
 	msm_host->byte_intf_clk = msm_clk_get(pdev, "byte_intf");
@@ -276,39 +280,33 @@ int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
 			__func__, ret);
 	}
 
-	return ret;
-}
-
-int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_host)
-{
-	struct device *dev = &msm_host->pdev->dev;
-	int ret;
-
-	ret = dsi_clk_init_6g_v2(msm_host);
-	if (ret)
-		return ret;
-
-	msm_host->byte_src_clk = devm_clk_get(dev, "byte_src");
+	/*
+	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
+	 * PLLs while the PLLs run, so platforms that reparent them at runtime
+	 * provide these clocks explicitly.  Older platforms rely on
+	 * assigned-clock-parents and do not have them.
+	 */
+	msm_host->byte_src_clk = devm_clk_get_optional(dev, "byte_src");
 	if (IS_ERR(msm_host->byte_src_clk))
 		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
-				     "can't get byte_src clock\n");
-
-	msm_host->dsi_pll_byte_clk = devm_clk_get(dev, "dsi_pll_byte");
-	if (IS_ERR(msm_host->dsi_pll_byte_clk))
-		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
-				     "can't get dsi_pll_byte clock\n");
+				     "failed to get byte_src clock\n");
 
-	msm_host->pixel_src_clk = devm_clk_get(dev, "pixel_src");
+	msm_host->pixel_src_clk = devm_clk_get_optional(dev, "pixel_src");
 	if (IS_ERR(msm_host->pixel_src_clk))
 		return dev_err_probe(dev, PTR_ERR(msm_host->pixel_src_clk),
-				     "can't get pixel_src clock\n");
+				     "failed to get pixel_src clock\n");
+
+	msm_host->dsi_pll_byte_clk = devm_clk_get_optional(dev, "dsi_pll_byte");
+	if (IS_ERR(msm_host->dsi_pll_byte_clk))
+		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
+				     "failed to get dsi_pll_byte clock\n");
 
-	msm_host->dsi_pll_pixel_clk = devm_clk_get(dev, "dsi_pll_pixel");
+	msm_host->dsi_pll_pixel_clk = devm_clk_get_optional(dev, "dsi_pll_pixel");
 	if (IS_ERR(msm_host->dsi_pll_pixel_clk))
 		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_pixel_clk),
-				     "can't get dsi_pll_pixel clock\n");
+				     "failed to get dsi_pll_pixel clock\n");
 
-	return 0;
+	return ret;
 }
 
 static int dsi_clk_init(struct msm_dsi_host *msm_host)
@@ -382,10 +380,39 @@ int msm_dsi_runtime_resume(struct device *dev)
 
 int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 {
+	struct msm_dsi_host *clk_master = msm_host->clock_master;
 	unsigned long byte_intf_clk_rate;
 	long rounded_byte_clk_rate;
 	int ret;
 
+	if (!clk_master)
+		clk_master = msm_host;
+
+	/*
+	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
+	 * PLLs while the PLLs run, so this cannot be done through
+	 * assigned-clock-parents at probe time.  Do it here, where the PHY has
+	 * already been enabled.  A bonded DSI slave is clocked by the PLLs of
+	 * the clock master.
+	 */
+	if (msm_host->byte_src_clk && clk_master->dsi_pll_byte_clk) {
+		ret = clk_set_parent(msm_host->byte_src_clk,
+				     clk_master->dsi_pll_byte_clk);
+		if (ret)
+			dev_err(&msm_host->pdev->dev,
+				"Failed to parent byte_src -> dsi_pll_byte: %d\n",
+				ret);
+	}
+
+	if (msm_host->pixel_src_clk && clk_master->dsi_pll_pixel_clk) {
+		ret = clk_set_parent(msm_host->pixel_src_clk,
+				     clk_master->dsi_pll_pixel_clk);
+		if (ret)
+			dev_err(&msm_host->pdev->dev,
+				"Failed to parent pixel_src -> dsi_pll_pixel: %d\n",
+				ret);
+	}
+
 	rounded_byte_clk_rate = clk_round_rate(msm_host->byte_clk,
 					       msm_host->byte_clk_rate);
 	if (rounded_byte_clk_rate < 0) {
@@ -428,26 +455,6 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 	return 0;
 }
 
-int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host)
-{
-	struct device *dev = &msm_host->pdev->dev;
-	int ret;
-
-	/*
-	 * DSI PHY PLLs have to be enabled to allow reparenting to them, so
-	 * cannot use assigned-clock-parents.
-	 */
-	ret = clk_set_parent(msm_host->byte_src_clk, msm_host->dsi_pll_byte_clk);
-	if (ret)
-		dev_err(dev, "Failed to parent byte_src -> dsi_pll_byte: %d\n", ret);
-
-	ret = clk_set_parent(msm_host->pixel_src_clk, msm_host->dsi_pll_pixel_clk);
-	if (ret)
-		dev_err(dev, "Failed to parent pixel_src -> dsi_pll_pixel: %d\n", ret);
-
-	return dsi_link_clk_set_rate_6g(msm_host);
-}
-
 int dsi_link_clk_enable_6g(struct msm_dsi_host *msm_host)
 {
 	int ret;
@@ -2384,6 +2391,14 @@ void msm_dsi_host_set_phy_mode(struct mipi_dsi_host *host,
 	msm_host->cphy_mode = src_phy->cphy_mode;
 }
 
+void msm_dsi_host_set_clock_master(struct mipi_dsi_host *host,
+				   struct mipi_dsi_host *master)
+{
+	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
+
+	msm_host->clock_master = master ? to_msm_dsi_host(master) : msm_host;
+}
+
 void msm_dsi_host_reset_phy(struct mipi_dsi_host *host)
 {
 	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/dsi/dsi_manager.c
index 531d4ff78..289ea8c56 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c
@@ -80,6 +80,7 @@ static int dsi_mgr_setup_components(int id)
 		 */
 		msm_dsi_phy_set_usecase(msm_dsi->phy, MSM_DSI_PHY_STANDALONE);
 		msm_dsi_host_set_phy_mode(msm_dsi->host, msm_dsi->phy);
+		msm_dsi_host_set_clock_master(msm_dsi->host, msm_dsi->host);
 
 		ret = msm_dsi_host_register(msm_dsi->host);
 		if (ret)
@@ -103,6 +104,15 @@ static int dsi_mgr_setup_components(int id)
 		msm_dsi_host_set_phy_mode(msm_dsi->host, msm_dsi->phy);
 		msm_dsi_host_set_phy_mode(other_dsi->host, other_dsi->phy);
 
+		/*
+		 * A bonded DSI slave is clocked by the PHY PLLs of the clock
+		 * master, so both hosts have to reparent to it.
+		 */
+		msm_dsi_host_set_clock_master(master_link_dsi->host,
+					      clk_master_dsi->host);
+		msm_dsi_host_set_clock_master(slave_link_dsi->host,
+					      clk_master_dsi->host);
+
 		/* Register slave host first, so that slave DSI device
 		 * has a chance to probe, and do not block the master
 		 * DSI device's probe.
-- 
2.56.1

