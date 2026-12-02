Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255228;
	b=TrynmIVdp4y7kKy3D9IP4YGjdwZQLKeM1W4ABeg/4+lDme0vrjmT3yIfOv531vnDwPN8
	 22n/TTWuZ4xdaqV/Jfb6e68aid69a9XQ+NiLNBK+wzdIddggOeRj40E2grHMf8PqmH9pB
	 FUFNsP/9teyXbj3k539mqCnhJcGPmAaZm5X7s2dLv+KUxI/l9eO03zQadgBbF5MsEPjUz
	 9OzKSlykmPA6AnaIBaXHeUotWo5uoKoY3T8V7ufhqWB0sWwqHu956hR+SSF4Cnff6FK78
	 VOmJW23cENc15gXmh5AmV4kayZ1c9RqpbhGcc572iMUZwJ++JRYwVMv84LYPF64a6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OSb2KU4tNiwr1e0MkGBtTWct7PIycPnXzmEqcM98fv8=;
	b=RKygLdgsgicMPA0daoFHRMFs2t1iENnYZKLwdySFkGuETb7J8vAhiUYsFGCIRm/cqlMS
	 4LRixG420Uu1dgZLy8K09Wy0gtL1oTq4/NElU3ZbM4/LAXNuDq3sOZ6u3Mo0dkZ+Wogt5
	 1YFVDFCqMr8yhmvi4B4ikxHbEIVySVeTjD755OzXYYeaPh7qULbTUOVxW59gpNrC2gSW7
	 4zrLZ0CLRM08fY16GN6PDBYU7gfbwHKa+2NJS5q8qyJQNXRH2YCkyfRb1Z+z4s6K7Xt/Z
	 h1QcIuNwxZTeXm+uszc02EJ8kNlePKs5OgbJOMV4MRG8GsxUWD/qEOvGEg8f/oSwU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RswsbxQF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6797606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6797606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RswsbxQF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so9183652f8f.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255226; x=1796860026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OSb2KU4tNiwr1e0MkGBtTWct7PIycPnXzmEqcM98fv8=;
        b=RswsbxQFySBFlxWIOMdDaff8FBjPlirTyzkNeCW+JSb49L5SyzTXmvNlhisOaxKrVr
         gFA91aJo97TrZ0Bmll951p7h/Ht1aNkGOvOl1qlKUQj8VjYvD2kNw6VHZt7GDfHGn1NR
         IucrqsCpUrTiCUq7kQNRKhbZqPXujUH+x+6C8btFDCALxHQ9KcegsFxiQ1ACxKBGlhGD
         MCQC3WXnq5NDVdpBAiEb2pqYCj54tVGtHS/bVpA4YuQrFvwFMNcvEg/1w8Gdt59j0Ecr
         Qx8rkZG10Ae6omNbDfPCiahUiHbyJMKwsCysjQGNtx2IHVP0wMr2NAeg0XzXy4ofVqoI
         Cf7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255226; x=1796860026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OSb2KU4tNiwr1e0MkGBtTWct7PIycPnXzmEqcM98fv8=;
        b=oSQCixBmfbOUStOw4ja2V+rdqZUo6poEHkdvjKaVJN6n6O9oAG8v5IyjE8qQZBYwse
         WNAzQNbI1Q6Bmklxekv48DZEkfp/Wiu4IYABqlrBLSv97C//BErd78v8DvFHF2ioCsTF
         ZZFIYRfMyBVPpme0LF942gTkXp7OQ7dT+tk7PYtVEg7ZCN5jLu4lA/RSXnhiPW+E6VuB
         4Q/nudVnry+tbp7VrTNl485X5LfMu7+ipzzX1T6b0WdDuC/ZIT1KpRHAHrP+mBxmI9GF
         NgfGZjN8OpXLCU/bxWAGU9xtrOEAwX6X77g+GbfUHhnYd0gcPaAWrOwsyjrmSydduZUl
         ving==
X-Forwarded-Encrypted: i=1; AL+hErHL3cmjXna69FethQeL451TahpkCWvYLh81zMOtub6lV2bIieTUmgfeq+K7t80gRFHJWB9zYEMDWt29BYQg@vger.kernel.org
X-Gm-Message-State: APuU4Z/8DN43kRD+XOSlyN6PTVybKze0DDim2IoQMAa7oGwgxcrXVgPG
	pfbc+QZV2WF/hGL6+BYc+YIve/+jEbd1Q3SbGK2OYdd4adwyx5BZDuA=
X-Gm-Gg: AZFdTZc1NJ556nG+IlbQLm2Xt1XGbI1Z4nYDM+xmh8A0KO45zcVIYJcKXZ2TWhXqDeK
	PCgJvLhbaPnZZxYCOOvz57/PpNZmlxeoN0gSrIRdl6X4qECMLtkUUxVNb6OpJYQRzCArWN9ixGT
	77FHCkXR3x0feQ+mCJhxkad//RrhAs6//TdPiBmgqCYxxhrMYlOoTY9lk2sbYVGIBRwdBOREdNv
	Y/tlBt4ay3j4uV41Frxtovdc/ieMGZoMwa5+mRG2R8JcoNNuT9th0gfiNH4p40/9JAWdmVNP++z
	+F78cPxPxMVJxek4Ipfcy4X/K+Hk7ClcPGXL+t4uEhaXiYU5F0cCd450KhR3xr3ebeeuXRdLGY/
	24Pxug+NljI5jmsoC5fNTUSTlafxSEZMs3RepBUn5aFMhJDoCgnZpIN2e/+JbX6EOeDw25/KM9a
	pvZgGQ9IMv/SVYfO4P2aHg1buBPKBwj+gNXWSexQ862XeyGLFg3pzh8nO5NCZ/EnIKjg4TSjSz2
	qYeaMb/kKWfGw0YjsgxxRSIEZH+ZVW0rTbAnjcsvl30Evl7u+CeO9Cir1vXUwrhIKAGnsZ3NSGg
	8isR9S0PGg3YvD2nwL40Zf3FbYl58IWwf6mI+sj59TKVjhrPNbgyDsEvvyK6herqASLEzgNdXeK
	fc+hvWludNp+tUPQ=
X-Received: by 2002:a05:6000:29d8:b0:4ce:4963:cbd8 with SMTP id ffacd0b85a97d-4ce4963cdc2mr2210331f8f.1.1796255225958;
        Wed, 02 Dec 2026 15:47:05 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:04 -0800 (PST)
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
Subject: [PATCH v3 07/11] drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking
Date: Thu,  3 Dec 2026 00:46:36 +0100
Message-Id: <20261202234640.9379-8-gianfranco.mariotti94@gmail.com>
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

Keep dp->plugged, AUX transfer enablement, and runtime PM reference
counts balanced across hotplug, detection, and link preparation:

- In msm_dp_hpd_plug_handle(), return early when dp->plugged is already
  set (re-running msm_dp_display_process_hpd_high() if sink_count == 0
  so a downstream sink plugged into an already-attached branch dongle is
  detected on external HPD platforms), unwind AUX transfers, PHY init
  (if initialized by this call), and runtime PM on DPCD/AUX failures,
  and keep dp->plugged = true when an empty branch device returns
  -ENOTCONN so downstream hotplug events remain observable.
- In msm_dp_hpd_unplug_handle(), avoid clearing video_test or disabling
  AUX transfers when !dp->plugged.
- In msm_dp_bridge_detect(), stop mutating priv->plugged (leaving
  ownership with the HPD plug/unplug handlers), disable AUX transfers on
  exit whenever !priv->plugged, and unconditionally drop detect's own
  runtime PM reference.
- Serialize msm_dp_display_prepare_link() under dp->plugged_lock and
  check dp->plugged and sink_count before acquiring a runtime PM
  reference or bringing up the link.
- Preserve dp->plugged in msm_dp_bridge_hpd_notify() when detect or
  external HPD reports connector_status_disconnected for an attached
  branch dongle whose downstream sink was unplugged, updating
  sink_count and clearing downstream sink state in place.

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 113 +++++++++++++++++++++-------
 1 file changed, 85 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index dfa643380a8e..d1925594da87 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -412,8 +412,9 @@ static int msm_dp_display_handle_irq_hpd(struct msm_dp_display_private *dp)
 
 static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 {
-	int ret;
 	struct platform_device *pdev = dp->msm_dp_display.pdev;
+	bool phy_deinit;
+	int ret;
 
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
@@ -421,6 +422,15 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
+	if (dp->plugged) {
+		if (!dp->link->sink_count) {
+			ret = msm_dp_display_process_hpd_high(dp);
+			if (ret && ret != -ENOTCONN)
+				return ret;
+		}
+		return 0;
+	}
+
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
@@ -429,9 +439,17 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	msm_dp_aux_enable_xfers(dp->aux, true);
 
-	msm_dp_display_host_phy_init(dp);
+	phy_deinit = msm_dp_display_host_phy_init(dp);
 
 	ret = msm_dp_display_process_hpd_high(dp);
+	if (ret && ret != -ENOTCONN) {
+		dp->link->has_sink_count = false;
+		msm_dp_aux_enable_xfers(dp->aux, false);
+		if (phy_deinit)
+			msm_dp_display_host_phy_exit(dp);
+		pm_runtime_put(&pdev->dev);
+		return ret;
+	}
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
@@ -439,8 +457,8 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	dp->plugged = true;
 
-	return ret;
-};
+	return 0;
+}
 
 static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 		bool plugged)
@@ -456,16 +474,27 @@ static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 							plugged);
 }
 
+static void msm_dp_display_clear_downstream_sink(struct msm_dp_display_private *dp)
+{
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
+
+	dp->panel->video_test = false;
+	if (!msm_dp_display->is_edp) {
+		drm_edid_connector_update(msm_dp_display->connector, NULL);
+		drm_dp_set_subconnector_property(msm_dp_display->connector,
+						 connector_status_disconnected,
+						 dp->panel->dpcd,
+						 dp->panel->downstream_ports);
+	}
+	msm_dp_display_handle_plugged_change(msm_dp_display, false);
+}
+
 static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 {
 	struct platform_device *pdev = dp->msm_dp_display.pdev;
 
 	guard(mutex)(&dp->plugged_lock);
 
-	dp->panel->video_test = false;
-
-	msm_dp_aux_enable_xfers(dp->aux, false);
-
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
@@ -473,6 +502,9 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	if (!dp->plugged)
 		return 0;
 
+	dp->panel->video_test = false;
+	msm_dp_aux_enable_xfers(dp->aux, false);
+
 	/* Don't forget modes for eDP */
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
@@ -501,10 +533,8 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
-	if (dp->plugged) {
-		pm_runtime_put(&pdev->dev);
-		dp->plugged = false;
-	}
+	dp->plugged = false;
+	pm_runtime_put(&pdev->dev);
 
 	return 0;
 }
@@ -645,15 +675,17 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 	if (msm_dp_display->is_edp)
 		msm_dp_hpd_plug_handle(dp);
 
+	guard(mutex)(&dp->plugged_lock);
+
+	if (!dp->plugged || dp->link->sink_count == 0)
+		return -ENOTCONN;
+
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
 	if (rc) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
 		return rc;
 	}
 
-	if (dp->link->sink_count == 0)
-		return -ENOTCONN;
-
 	if (!msm_dp_display->power_on) {
 		msm_dp_display_host_phy_init(dp);
 
@@ -676,6 +708,9 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 
 	guard(mutex)(&dp->plugged_lock);
 
+	if (!dp->plugged)
+		return -ENOTCONN;
+
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 	if (msm_dp_display->power_on) {
 		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
@@ -934,26 +969,22 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	DRM_DEBUG_DP("aux link status: %x\n", ret);
 	if (!priv->plugged && !ret) {
 		DRM_DEBUG_DP("aux not connected\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_dpcd_caps(priv->aux, dpcd);
 	if (ret) {
 		DRM_DEBUG_DP("failed to read caps\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_desc(priv->aux, &desc, drm_dp_is_branch(dpcd));
 	if (ret) {
 		DRM_DEBUG_DP("failed to read desc\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	status = connector_status_connected;
-	priv->plugged = true;
 
 	if (drm_dp_read_sink_count_cap(connector, dpcd, &desc)) {
 		int sink_count = drm_dp_read_sink_count(priv->aux);
@@ -966,18 +997,17 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 
 end:
 	/*
-	 * If we detected the DPRX, leave the controller on so that it doesn't
-	 * lose the state.
+	 * Leave AUX and PHY enabled when the HPD plug handler already owns a
+	 * plugged sink; always release detect's own runtime PM reference.
 	 */
 	if (!priv->plugged) {
-		if (phy_deinit) {
-			msm_dp_aux_enable_xfers(priv->aux, false);
+		msm_dp_aux_enable_xfers(priv->aux, false);
+		if (phy_deinit)
 			msm_dp_display_host_phy_exit(priv);
-		}
-
-		pm_runtime_put_sync(&dp->pdev->dev);
 	}
 
+	pm_runtime_put(&dp->pdev->dev);
+
 	return status;
 }
 
@@ -1497,8 +1527,10 @@ void msm_dp_display_atomic_enable(struct msm_dp *msm_dp_display,
 	}
 
 	rc = msm_dp_display_enable(dp, dp->panel);
-	if (rc)
+	if (rc) {
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+		return;
+	}
 
 	rc = msm_dp_display_post_enable(msm_dp_display);
 	if (rc) {
@@ -1608,6 +1640,31 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *bridge)
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 }
 
+static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp,
+					     u32 hpd_link_status)
+{
+	int sink_count;
+
+	guard(mutex)(&dp->plugged_lock);
+
+	if (!dp->plugged || !dp->link->has_sink_count)
+		return false;
+
+	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
+		return true;
+
+	sink_count = drm_dp_read_sink_count(dp->aux);
+	if (sink_count != 0)
+		return false;
+
+	if (dp->link->sink_count) {
+		msm_dp_link_set_sink_count(dp->link, 0);
+		msm_dp_display_clear_downstream_sink(dp);
+	}
+
+	return true;
+}
+
 void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			      struct drm_connector *connector,
 			      enum drm_connector_status status)
@@ -1636,7 +1693,7 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		} else {
 			msm_dp_hpd_plug_handle(dp);
 		}
-	} else {
+	} else if (!msm_dp_display_is_dongle_plugged(dp, hpd_link_status)) {
 		msm_dp_hpd_unplug_handle(dp);
 	}
 
-- 
2.25.1

