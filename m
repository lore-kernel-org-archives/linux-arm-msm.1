Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241393;
	b=FJRYKuxjbTW+rqSFFA+kqmVMVzgIWrfsxoXXyylzwk+So3siA4Q0ClRA2a3jCoxaoKMK
	 U7lcbagS8nPWlFgXll+1X75Z7IDDMyLUCQUYHGqgxzoG0FGhdoR6X673zXceaA+9bBVDg
	 7AHvX/1jlQCr6Ikx0VzG1eGOpmKsVg/MkOOfNQEgvz8BoOo/fl9wPZQR6xaQ6UXZgIv6d
	 POb2ez11yXkp5Q+EmIN2yE7EOGJ+9a6g/fxwkv1tIiT5kqFoTnX3jTwFkIAepbi5uXmDa
	 AUx9POE6R8PU3sg1oMZr0qoket3VoH8ZZxi9pBCfy3sPyOzy5ZwkDpRIOS6IuvI0o9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LoLoS/v9NzKUZ/urzP/YB4Yp5P17LVZrnG+q4kIuEH8=;
	b=1wlwkSGB6yfxPoETSkmk95GKuAX7uioZDYmlRIe0oi8igAN33FGtvQdGTYT2P0YwRqsA
	 N0hNZDeKplvGJipr7CPnd619iB9nt1UcDOAoXqJDygm24EBw7aneB5kbpsMHQqUder04L
	 rTOIisodb3at5RwxxiitYNIjeZel3IKt9aFqWok6y/5WGDmbxAHYrrqM4UIbWaXZHmiCF
	 O2v/wn1k5RyJGiySEOZklNlJqk3VzVlsvYfrFwWc3230UADIjJTPI1qvY21x3/SrrPx7+
	 b+WcrC6n2TCiShnh6D7pHQOgIO6Z3ege9HChLrk6keA6tEO1ifkS4767JnkAJiP9YOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTEjhcuJ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619A4606A323
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619A4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTEjhcuJ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso26221125e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241392; x=1798846192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LoLoS/v9NzKUZ/urzP/YB4Yp5P17LVZrnG+q4kIuEH8=;
        b=aTEjhcuJks4wElcUezGcJgXnQuOBNYMA9PqBGQ+m1Sgh619VSEaJslaV1wD46/vfJh
         ckFCAoNJIzdbCpKW3klGjswSdrR3Gez7QUkA91IYMLdwvvJHXRJX0JeY4o4f2YvnTt6Q
         duq6neNng/J3hnUGEonbrIIv+WerjjlZxoh9n53hUxjireHglc7NHeR5/mVCpOgGIXcr
         mM7F0BhYilRI4cXYXZcx+lBuq/cXqq+qVqmwdd3DdlEHSuroV5GWGGYCpplL4PEIlz6n
         zQ7U+B4ZvXL+H5Cs4XwAocMDZROFsoFwEB5Forli2vp9VdvmAg5EXPwROhm/oGZVMH1+
         Ffvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241392; x=1798846192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LoLoS/v9NzKUZ/urzP/YB4Yp5P17LVZrnG+q4kIuEH8=;
        b=KqN3sA6fvQvoHPXVPd62h2naBvtEW6tXuKwH6IRBaExfE4oe56/rcB6YwN9Cf8tbIf
         uWecrbt6Q1wP8hkhH2o48ZoTwb6JSgyLOD3zeXZU7ZBkI38wG+Hzkvzap+JQ+AWJLT7+
         o/9mMBuP0inW65RTMWrJaqysuLTQWNyI2Eecadu9Y1fKVlq7K4K7+/sZ3ApCFVBPN+o0
         6j5MNwHX6Ykgno+6uEEytu9VZpE6XPyvVSXo6I4rdRXsRdnNSMHOzx0gZ9wi022+Tn/T
         4702a0U+3Y6Icefz60e+7rYnCi5YrWXwijKzs+k3zO1ZBwYV+S142J/ZOvAQ+s/UINSe
         mZIQ==
X-Forwarded-Encrypted: i=1; AL+hErFOyQqvwpoDCIlcwGGbWhNl4JjbmLbhYkxAjUVpCs99jBlc/++rEr+Im2+1q4J1/bFZer00d7/kscmY2kVH@vger.kernel.org
X-Gm-Message-State: AB4q+uEvnOfl1eLmCPY7ozUe10OE5D+sUMdvKMHMPT6G4AxkvIw1h8ed
	rGpTsSUg1nst/BYgG5Kw5kVapmh114XVct/i4z8GXX9tavjB2R/CccM=
X-Gm-Gg: AZFdTZfXWPbCxcHUwQrEzf6t65RDkN/YjY4J7bvBC6j+OFUMPWiC5D/+MpMFO96qRqx
	k+ol7MtSkl88+gPMFUrVGnLIkjDP2/tmQQsggcG2QJTdw24WWX3Lw5olak7vJKcGdnWL0K98FDd
	OQ1IVppiGovWGiXKe7hg6Wp1x3OfSKfPdpXCOaLC/8z4LxDpFtvQAFbLvs56sr+kIg7lykxiD3K
	tYPnhiTV4IDaZq4oDFhrlgIkd11mTRIL2LQNoXVMQbohKapL83j678hLIs3dO1I+pkIhnI3R0n0
	sHO0XETZSOqQKgRXw+2n8IrjvJizhhkKVipvWxT9KT3eOqNf0GvLeqo48K4+D41LYuNZi+S+pmT
	6o9ruKVKs6gsIdoxlZ90tiEikAWrzh9V8xwCWOMDZljTiIEoFdweV48okiMEnZXnNkvjSJQVDsO
	lkJo5Em/lrTkh0IkODesq8fg8CdupOH9bxK6F45jA1gZpqO9n/navM0xEQpSUDNtDyLcddqVlF0
	zQiSSZwxQd1JvChfI7iaWhe0Ov5CBZRJPvuZ/NZG46UDONEOD5+3mn8jsDr7/oaZlAbtKYD6NaC
	lv/dgrp1f6Xhh03tHWajNIN+M6paYrkjiIBt/ID/qlJyTlnJbM12fRzbnLrFDbvHQCL6wKrOj53
	Z3CKKPcWtGifaGBJacg==
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr163527395e9.4.1798241391651;
        Fri, 25 Dec 2026 15:29:51 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:51 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 3/6] drm/msm/dp: keep PHY initialized while plugged across link unprepare
Date: Sat, 26 Dec 2026 00:29:33 +0100
Message-ID: <20261225232936.23323-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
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

When a DisplayPort output is disabled while the monitor stays plugged in
(such as DPMS off), msm_dp_display_unprepare() calls
msm_dp_display_host_phy_exit() whenever sink_count != 0. That leaves the
PHY uninitialized while dp->plugged and AUX transfers remain enabled, so
subsequent AUX reads from IRQ_HPD or connector detection time out. On
the sink_count == 0 path, msm_dp_ctrl_reinit_phy() and
msm_dp_ctrl_deinitialize_mainlink() also skipped msm_dp_ctrl_phy_reset(),
causing spurious DP_INTR_PLL_UNLOCKED interrupts.

Coordinate PHY lifecycle with link_ready under dp->plugged_lock:
- In msm_dp_display_unprepare() and on stream-prepare failure, replace
  the sink_count split and msm_dp_ctrl_reinit_phy() with a full
  host_phy_exit() + host_phy_init() cycle whenever dp->plugged or is_edp
  is set, and pulse msm_dp_ctrl_phy_exit()/init() in
  msm_dp_ctrl_deinitialize_mainlink().
- In msm_dp_hpd_unplug_handle(), only exit the PHY when !link_ready and
  !is_edp, and keep PHY init/exit balanced across runtime PM suspend and
  resume.
- Unwind phy_power_on() (and re-init the PHY so AUX stays powered) if
  enabling mainlink clocks fails, and gate mainlink teardown on
  ctrl->link_clks_on.

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 69 ++++++++++++++---------------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 55 ++++++++++++-----------
 3 files changed, 64 insertions(+), 61 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 03e256a99e88..a9010ffa41ad 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2078,15 +2078,28 @@ static int msm_dp_ctrl_enable_mainlink_clocks(struct msm_dp_ctrl_private *ctrl,
 	ctrl->phy_opts.dp.ssc = drm_dp_max_downspread(dpcd);
 
 	phy_configure(phy, &ctrl->phy_opts);
-	phy_power_on(phy);
+	ret = phy_power_on(phy);
+	if (ret) {
+		DRM_ERROR("Unable to power on phy. ret=%d\n", ret);
+		goto err_reinit_phy;
+	}
 
 	dev_pm_opp_set_rate(ctrl->dev, ctrl->link->link_params.rate * 1000);
 	ret = msm_dp_ctrl_link_clk_enable(&ctrl->msm_dp_ctrl);
-	if (ret)
+	if (ret) {
 		DRM_ERROR("Unable to start link clocks. ret=%d\n", ret);
+		phy_power_off(phy);
+		goto err_reinit_phy;
+	}
 
 	drm_dbg_dp(ctrl->drm_dev, "link rate=%d\n", ctrl->link->link_params.rate);
 
+	return 0;
+
+err_reinit_phy:
+	/* phy_power_off() powers down the AUX block; reinit PHY */
+	msm_dp_ctrl_phy_exit(&ctrl->msm_dp_ctrl);
+	msm_dp_ctrl_phy_init(&ctrl->msm_dp_ctrl);
 	return ret;
 }
 
@@ -2260,17 +2273,16 @@ static int msm_dp_ctrl_deinitialize_mainlink(struct msm_dp_ctrl_private *ctrl,
 
 	phy = ctrl->phy;
 
-	msm_dp_ctrl_mainlink_disable(ctrl);
-
-	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
-
-	msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
-
-	phy_power_off(phy);
+	if (ctrl->link_clks_on) {
+		msm_dp_ctrl_mainlink_disable(ctrl);
+		msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
+		msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
+		phy_power_off(phy);
+	}
 
 	/* aux channel down, reinit phy */
-	phy_exit(phy);
-	phy_init(phy);
+	msm_dp_ctrl_phy_exit(&ctrl->msm_dp_ctrl);
+	msm_dp_ctrl_phy_init(&ctrl->msm_dp_ctrl);
 
 	return 0;
 }
@@ -3045,19 +3057,6 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	return ret;
 }
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
-{
-	struct msm_dp_ctrl_private *ctrl;
-	struct phy *phy;
-
-	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
-	phy = ctrl->phy;
-
-	/* aux channel down, reinit phy */
-	phy_exit(phy);
-	phy_init(phy);
-}
-
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel)
 {
@@ -3067,19 +3066,19 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 	phy = ctrl->phy;
 
-	if (ctrl->dprx_train_active)
-		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
-
-	msm_dp_ctrl_mainlink_disable(ctrl);
-	msm_dp_ctrl_mst_config(ctrl, false);
-
-	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
+	if (ctrl->link_clks_on) {
+		if (ctrl->dprx_train_active)
+			msm_dp_ctrl_clear_training_pattern(ctrl, panel,
+							   DP_PHY_DPRX);
+		msm_dp_ctrl_mainlink_disable(ctrl);
+		msm_dp_ctrl_mst_config(ctrl, false);
+		msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
+		msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
+		phy_power_off(phy);
+	}
 
+	ctrl->dprx_train_active = false;
 	ctrl->mst_mode = false;
-
-	msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
-
-	phy_power_off(phy);
 }
 
 void msm_dp_ctrl_mst_timeslot_setup(struct msm_dp_ctrl *msm_dp_ctrl,
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index c3d09c18ebfd..29205291c5b3 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -57,7 +57,6 @@ void msm_dp_ctrl_core_clk_disable(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_enable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
 int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ed271d52f20d..fdaf91bcfbc9 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -523,8 +523,7 @@ static int msm_dp_hpd_unplug_handle_locked(struct msm_dp_display_private *dp)
 
 	msm_dp_aux_enable_xfers(dp->aux, false);
 
-	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (!dp->msm_dp_display.link_ready && !dp->msm_dp_display.is_edp)
 		msm_dp_display_host_phy_exit(dp);
 
 	dp->link->has_sink_count = false;
@@ -724,7 +723,9 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	if (rc) {
 		if (!msm_dp_display->active_stream_mask) {
 			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
-			msm_dp_ctrl_reinit_phy(dp->ctrl);
+			msm_dp_display_host_phy_exit(dp);
+			if (dp->plugged || msm_dp_display->is_edp)
+				msm_dp_display_host_phy_init(dp);
 		}
 		goto err_pm_put;
 	}
@@ -1450,10 +1451,9 @@ static int msm_dp_pm_runtime_suspend(struct device *dev)
 
 	disable_irq(dp->irq);
 
-	if (dp->msm_dp_display.is_edp) {
-		msm_dp_display_host_phy_exit(dp);
+	msm_dp_display_host_phy_exit(dp);
+	if (dp->msm_dp_display.is_edp)
 		msm_dp_aux_hpd_disable(dp->aux);
-	}
 	msm_dp_display_host_deinit(dp);
 
 	return 0;
@@ -1469,12 +1469,15 @@ static int msm_dp_pm_runtime_resume(struct device *dev)
 	 *
 	 * for DP, only host controller is enabled here.
 	 * HPD block is enabled at msm_dp_bridge_hpd_enable()
-	 * PHY will be enabled at plugin handler later
+	 * PHY will be enabled at plugin handler later, or restored here
+	 * across system suspend if a sink is already plugged in
 	 */
 	msm_dp_display_host_init(dp);
 	if (dp->msm_dp_display.is_edp) {
 		msm_dp_aux_hpd_enable(dp->aux);
 		msm_dp_display_host_phy_init(dp);
+	} else if (dp->plugged) {
+		msm_dp_display_host_phy_init(dp);
 	}
 
 	enable_irq(dp->irq);
@@ -1707,31 +1710,33 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	if (!msm_dp_display->link_ready) {
-		drm_dbg_dp(dp->drm_dev, "Link already disabled, return\n");
-		return;
-	}
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!msm_dp_display->link_ready) {
+			drm_dbg_dp(dp->drm_dev, "Link already disabled, return\n");
+			return;
+		}
 
-	if (msm_dp_display->active_stream_mask) {
-		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
-		return;
-	}
+		if (msm_dp_display->active_stream_mask) {
+			drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
+			return;
+		}
 
-	/* dongle is still connected but sinks are disconnected */
-	if (dp->link->sink_count == 0)
-		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
+		/* dongle is still connected but sinks are disconnected */
+		if (dp->link->sink_count == 0 && dp->plugged)
+			msm_dp_link_psm_config(dp->link, &dp->panel->link_info,
+					       true);
 
-	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+		msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
-	if (dp->link->sink_count == 0)
-		/* re-init the PHY so that we can listen to Dongle disconnect */
-		msm_dp_ctrl_reinit_phy(dp->ctrl);
-	else
+		/* Keep PHY initialized while a sink remains plugged or on eDP */
 		msm_dp_display_host_phy_exit(dp);
+		if (dp->plugged || msm_dp_display->is_edp)
+			msm_dp_display_host_phy_init(dp);
 
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+		msm_dp_display->link_ready = false;
+	}
 
-	msm_dp_display->link_ready = false;
+	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 }
 
 void msm_dp_display_atomic_post_disable_helper(struct msm_dp *dp, struct msm_dp_panel *msm_dp_panel)
-- 
2.50.1

