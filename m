Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255231;
	b=kaaIug7IQ5/CAU3bcLPfaDtPrkj9Ypb/nfImuBozsOfSzLRc2SQKmSqfBwQ+oR12EaBe
	 7TBSyZpa589HaROuMccF0f9ZJKgWQE90C8IoSGV82n6gRs60CLTO47iq0F5oHrTfvrZC8
	 nabsV8W3Dp//kYbrI+8KQNNhsjij7IH/5tVA+JGQslmYnpZ/QFocvQSLpU/eNAj29Lewj
	 bsvwaGjJ3wWRLYO+yQUK8HtOrQv9zR3fb1sX7eoR21JaqJ2P3eVLbWU1AykxVfQJC2iqm
	 D2paHrxbWvqz+tDOUy+LCuYv6E8Wv8h1Brboi9kCVCq++MCywSYpDxzR+8wHn63Sl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
	b=OidgS27PE9L5gmi4U5zA37+r/whGDFWiSe1PSi4DYjA5RxgiVeBJIaQIQcyLT/mwIpSU
	 Rc+pNXUh2n4xyRpU/2436H6r8lK/HN+tRdfVmArlniVMhc35qSmP9rKkjuS7fAUf51pS4
	 wwh9z0qIikZpNmhkohADLWuWwKNJf9aRhwLN/KQDRZT/JBiKr+KTIA1SZgpDAd8fXwPkO
	 FHDODkp1mJzFcZ1wPW64QhxuJ1MvqoRx5TcA+TgCXU+6N97Zp4zm8aCtgGGU+7jKcgRbH
	 qwbOQB7ppvw1+zaAPj3tmeg5uIGIzzdPTbbTGIcMPDqxkV4miGDOzVPPfUM6JAfIkdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fy+tl0Du;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6057606A33E
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6057606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fy+tl0Du
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so7320637f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255229; x=1796860029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
        b=fy+tl0DupRlpNf8FRZY3BRsKN2oSnSgbbLqyvowEcdQMVUj9vObkha0rO2n9332zaA
         QNnOoibZBaewhRO4DW/yTg5g7RnJMSICtr0O2ILvV6tNulw1CdXlY9UhKPovBxgaG+tC
         Td+I4yj6Gkm8QEqq3SkJtxL0IJ5f2Frpa/zcEoNgo+hhrXBO1xt3DpcWRIhl0vbaOeyC
         U3UKpifdQeVplXIFvUhwCPhIHpkTsuS3VpZmxDJrCtRQ0O9on+XGOzwYZQvc57hWuOkJ
         U1qBvWUQ8y58X7FuvLFW71Aej+CQTbHK1W8+0Iii80tjIHs/EYiS5yXVun2Tjl0+MlXr
         POYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255229; x=1796860029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
        b=rKw7XzyVazqNb0rF+O3pdxty49+AIqw0XH5rHf+IS3RQr3O/DJLN8Hjyjc5sw5jX+G
         8jY/ol48E4iNkisgU+DP+OU2pmZzjZSDJMnZ4P8Rw8VA4ltEqh9q811S4y+56uVp11l4
         uZy1DuFg4g39c8EE66pgbvM3je+gQlRmoIDgMi9IX3FPz0DCW1+LsNnLqYj+G5nK6Bcy
         yuifuhMaCZOnIu0uY43G6cpQ2NyU7w5OzdVIMjs3KJ/kVpkyVKBY3loNbK+5XRn/7GnH
         lL758pOnzpxlBuJwqJvHMwP5WBYag1C7l5jvLaogQlGyPQxqztpa2bduYLt4ATQoj2YZ
         x5Ug==
X-Forwarded-Encrypted: i=1; AL+hErGU4O2ScgvQuz4UKudhMVm7tvc2luWyyZHwK5VcMtBwIAdudvP0MF+NuuOqqruwcyCyZoP/BQIm5tJ5Wr/4@vger.kernel.org
X-Gm-Message-State: APuU4Z8kh2ApsP+TA7d0P2GuGaIT3/8+rHtAnTZyk36YuoxzVC2AQ8EH
	fypk4xmjD8Uv0sz88/ehUoT5NCxr98aZBs1XJpfwMRkeN0jDeDw3vLI=
X-Gm-Gg: AZFdTZeL0XyO4Te4JlAaP7i75iqyvzF9Ql4pZ5KhoONa8/F0GKaswLVmBjPRh9zzqGd
	8HLLiwRecGZdCC/Ao0RDz0gCXj5X/VTEeJxjPaqc9Iabgp5nd0D6KnFuqWGSiWGGF6E1ri2zX9u
	k9R9P+5qeA0Ipo9jfAw61i6+7wgOKiEo/n3MUfbJJDlEmCZbR+x7ckNOGVDUTc6tcmUe8OQgQ3f
	WeZGUFVD1j+Hweokdht8CvAzzmD9sjtZwb6j7c74eep18eRVov6r9xtQyL/pQLuQ0Gu03BQcWSF
	cdXoJ/VrLZHboYFjzWgsm3+ldqVfDRpxNzT/ihNGTrIQpPa2+PSOinMZwpHMef99tcuKKO3C/SY
	SXCye6Jz7cUFnDNoXu1jy9aXAGZ5/76akU+Dn36tC2M1TqWp9QlFpLK19Ll6yPns/nPT3VZctwL
	Zo/qiz8mXWAUJItrpj9N7wWw9uSjH3LNGPrSSRDDjgCrmhrygXuzLm2EiVf1/33C1rh1uUy/Fk+
	nzjAQQoK21qWQ40Ujwel4KRvB/fGy7xIh9i0ZXSH7Jn17Cl318lApPFv1STk3I7Qzxdzs5JT1Bn
	Pr12aAqlapGGNBwHhLNsWFwwCLvWRsgSSDVI7V+n6x3IeBbL4bU9nfwpa13GhKs4weeGc5RcuTj
	wnfGt5gQXc1wjnUc=
X-Received: by 2002:a05:6000:2997:10b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4abb47b2244mr61278894f8f.23.1796255229061;
        Wed, 02 Dec 2026 15:47:09 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:08 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 08/11] drm/msm/dp: keep PHY initialized while plugged across link unprepare
Date: Thu,  3 Dec 2026 00:46:37 +0100
Message-Id: <20261202234640.9379-9-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

When a DisplayPort output is disabled while a sink remains physically
plugged in (e.g. DPMS off or connector force-off),
msm_dp_display_unprepare() calls msm_dp_display_host_phy_exit() whenever
sink_count != 0, leaving the PHY uninitialized while dp->plugged and AUX
transfers remain enabled. Subsequent AUX transactions (from IRQ_HPD or
connector re-detection) then stall and time out with -ETIMEDOUT. For the
sink_count == 0 case, msm_dp_ctrl_reinit_phy() bypassed
msm_dp_ctrl_phy_reset(), triggering spurious DP_INTR_PLL_UNLOCKED AUX
interrupts.

In addition, if msm_dp_display_prepare_link() fails before bringing up
the main link (or if msm_dp_display_enable() fails after link bring-up),
power_on does not reflect whether link clocks and PHY power are active:
unplugging before unprepare could call phy_exit() while the PHY is still
powered on, while msm_dp_display_unprepare() unconditionally called
msm_dp_ctrl_off_link() even when the link was never prepared.

Track link preparation explicitly via dp->prepared under
dp->plugged_lock:
- Set dp->prepared in msm_dp_display_prepare_link() once link training
  and stream preparation succeed, unwinding runtime PM (and link power if
  enabled) on failure.
- Skip msm_dp_display_unprepare() when !dp->prepared; otherwise tear down
  the link, replace the sink_count split and now-unused
  msm_dp_ctrl_reinit_phy() with msm_dp_display_host_phy_exit() followed
  by msm_dp_display_host_phy_init() whenever dp->plugged is true, and
  drop prepare's runtime PM reference.
- Exit the PHY in msm_dp_hpd_unplug_handle() only when !dp->prepared, and
  balance PHY exit/init across system sleep in
  msm_dp_pm_runtime_suspend()/resume().

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 13 -------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 60 +++++++++++++++++++++--------
 3 files changed, 44 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 12a889a563d7..ceff9a99147f 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2681,19 +2681,6 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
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
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 80d9258501b4..ea3a42e9b624 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -56,7 +56,6 @@ void msm_dp_ctrl_core_clk_disable(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_enable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
 #endif /* _DP_CTRL_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index d1925594da87..9e3d81ffbe03 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -55,6 +55,7 @@ struct msm_dp_display_private {
 
 	struct mutex plugged_lock;
 	bool plugged;
+	bool prepared;
 
 	struct drm_device *drm_dev;
 
@@ -509,8 +510,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
-	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (!dp->prepared)
 		msm_dp_display_host_phy_exit(dp);
 
 	dp->link->has_sink_count = false;
@@ -677,6 +677,11 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
+	if (dp->prepared) {
+		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
+		return 0;
+	}
+
 	if (!dp->plugged || dp->link->sink_count == 0)
 		return -ENOTCONN;
 
@@ -693,11 +698,26 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
 			/* TODO: schedule drm_connector_set_link_status_property() */
+			pm_runtime_put(&msm_dp_display->pdev->dev);
 			return rc;
 		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
+	if (rc) {
+		if (!msm_dp_display->power_on) {
+			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+			msm_dp_display_host_phy_exit(dp);
+			if (dp->plugged)
+				msm_dp_display_host_phy_init(dp);
+		}
+		pm_runtime_put(&msm_dp_display->pdev->dev);
+		return rc;
+	}
+
+	dp->prepared = true;
+
+	return 0;
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
@@ -1363,10 +1383,9 @@ static int msm_dp_pm_runtime_suspend(struct device *dev)
 
 	disable_irq(dp->irq);
 
-	if (dp->msm_dp_display.is_edp) {
-		msm_dp_display_host_phy_exit(dp);
+	msm_dp_display_host_phy_exit(dp);
+	if (dp->msm_dp_display.is_edp)
 		msm_dp_aux_hpd_disable(dp->aux);
-	}
 	msm_dp_display_host_deinit(dp);
 
 	return 0;
@@ -1382,12 +1401,15 @@ static int msm_dp_pm_runtime_resume(struct device *dev)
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
@@ -1570,19 +1592,25 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
-	/* dongle is still connected but sinks are disconnected */
-	if (dp->link->sink_count == 0)
-		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!dp->prepared)
+			return;
 
-	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+		/* dongle is still connected but sinks are disconnected */
+		if (dp->link->sink_count == 0 && dp->plugged)
+			msm_dp_link_psm_config(dp->link, &dp->panel->link_info,
+					       true);
 
-	if (dp->link->sink_count == 0)
-		/* re-init the PHY so that we can listen to Dongle disconnect */
-		msm_dp_ctrl_reinit_phy(dp->ctrl);
-	else
+		msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+
+		/* Keep PHY initialized for AUX and IRQ_HPD while a sink remains plugged */
 		msm_dp_display_host_phy_exit(dp);
+		if (dp->plugged)
+			msm_dp_display_host_phy_init(dp);
 
-	msm_dp_display->power_on = false;
+		msm_dp_display->power_on = false;
+		dp->prepared = false;
+	}
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 
-- 
2.25.1

