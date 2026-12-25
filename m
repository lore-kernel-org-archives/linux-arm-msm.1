Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241391;
	b=Y1gk8lzsr37nJ8CvqAO7UFJBxM3ltwlUesF+kF+Z+6hxx6Z6aMfNxZbelUVW6De5UWkf
	 mgtylDeuUZJ49iG1uwBRiqiIFHEIrWKrnTqCWJN7yN7mbTvdC9lX7LTAb2P08cfdtl0ED
	 LxObGUB9KjnbZlyztad1icIKHswmeTjcfDPGxbtWQzPwLsuLzudks6hI/uOcJShP/femP
	 jKgZuJnGrh+bRn9r0lY0zZ5uJxag+Eg1Ws+N8D93dKrgenvXGA6v1A6R25yh8xkzA36ML
	 hn8VX+9sXQZ154n306YaM9fRSOjMJ58XuQcVD1Sxl/79AsbCfRvMywAkxsjejIGVzug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
	b=k5JXhAQykNVQ/pRwK2zwIpodIjIAHAOtSozUxcgzuATAq1pi42mZKaO+T5hcZGkt9FkZ
	 0pkwiBTV3lROFYskXsM6yVsAX+RX/I5xdKr+2qr4du5rSpqpPXLrTutepTQ75PRb1H0mk
	 1ogsQ4r7LBCRrIgV/K3AUL1M59+Lsz1uGBMBMJSswfOPiJ4VhhaZsYkOqt+Xi8eQxgVNV
	 AumztoW8qnuMwfzOK3geGh+XcocPfjhSswSSUhwdu+sEly9fdETum1Oyf9Zm7Tb9ew4HK
	 gkprsbiKJGaAMKKSIGOECymle6fcvjs+2pCRekkCvsL5rg9d0CPvgTP4DhoiW+qfmxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8bhBPgN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98448606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98448606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8bhBPgN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so30595085e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241389; x=1798846189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
        b=I8bhBPgNKK1mn2SbNFXP/YFdsHGfYysUOaO35q2QTBp4MIVEwuszjGns6dIlrOFfoA
         jiOvslIUV1nbLSCHVbJI2YpJdbC1qbEEUL1Eemdd4cgboP6FVdNRgwcFM7sjzqoZxFek
         GH9Z/Fx10hKYYq9owAMrtK2wucY1muiaaIAeIAWrmrzQpBPg1miEJKJTo6+QVvVfqz5Y
         fNFT9/b33dUhUY3SX+RHlR911N0YaOY8nXdQNZq22q2pGFayVjiUagAP9LF0seWheSAX
         GN3cyNAw8OCRShEYJVF0OlycVqUC3755HFyLG7goZwIFbDS8ZfnEBpWOnVphsx/ZFA1y
         KWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241389; x=1798846189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
        b=ij4hcIcHDYo/+oM9e01VYS0yBtIheu4UfdYentROopu2P6UupGz2rycV0rpBFyV17M
         8PKyW4U6K5DrvheUE/UlRSuCqDG+IJNtDRDKH0IoyK6u4iproefBATB3N6/ZdFja8f8P
         /Vl7HDWwjYxFD6/WlRImbCBLDffleDADdziupUK536esQsIgZcDCgmvaQ5y6sZ9UUccC
         XfPW4IS9KR2nr8wfCVgddq6WqZOYGysQxi0G6Qzu0nCoihjh2ZkLvqCMSuG9NjaWv7+O
         xjsN6C2Z5uhGgkWQo2W/6A2tK+VsMDdMBv2A55req1HaG1p+l6L8AyO2gNvoeKAGZayZ
         ROfA==
X-Forwarded-Encrypted: i=1; AL+hErGPymE2slOXqDSHMnSken3skG1WpDPGj5i7veZk03q0CG2VvpM5hfQURk3yufQIWtdQzhERS3/dSY5rB7P7@vger.kernel.org
X-Gm-Message-State: AB4q+uEa5giXqVbsT+rM7iGy9t/pwCXUfiWhXql1clK4/1nrBPGBWv7C
	G8NbFfKkv/YNi1HJTzMIL3WyV9wjL6X3lSc8K1ZRE7h8h/ccK92sO9c=
X-Gm-Gg: AZFdTZdQyRUabaSIbpK1aP80TscbsGX3VqvNI7cCOGxQaD82BP1sxFIwUK2yV6E1zKt
	wClDm7bDTz2QtaV7qDs1A2j24GpHWD1ko3M5mRHvDbnpsYX7HBOPSb0dmdqmah1B2G67AAERf+U
	twRM7dNusFqQLN3nhhzYPPlImehp/NLVq0Z3AFNATJqnX46e8X1qjCeF/IogSfleB189xhyafL7
	RVGrRC1yVy188ULGvTP8W5rkw+Tf4yXQGg71gubasR4cgdiDsVmiQzTL87Cm+knlTjFp4uVkHWE
	0uQeOSv6BUVByXCx121vOkfAbKyhCfk2oEAy3eJ5Kg63EgqgwqixZGh8GxGtaFQYNKlTw2LhcFa
	SuRfGEIXKdxTIV07z7NFWbHUS8/CH1kdFul4F2PGxFrzvch+KXJiplcc0Mg0JOJpt1IRt/baYWp
	CaNqKh+J/EH+hjpvEIFJiAGpsBb6qp4X5/b5hSpo7fmAj6uA2gpfJHzjAEeXG4zf5wqH/QTpBWq
	99HU5k9s9az/xZ0DQ9pFe4K7ms+WCLsI8UuVptK3KJC5mwI6KyOXroY6Ns54u0CHO6wwxx7mHMw
	q44gT9FdVA0uwEb3KEyoCrcbcctCpG48Hs/xt+VRyAERrC7tl6fbg+4z6xye77EziuWKSET5S3y
	s+T2jqdb2dZu7wPnAAw==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr214117615e9.19.1798241389025;
        Fri, 25 Dec 2026 15:29:49 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:48 -0800 (PST)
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
Subject: [PATCH v4 2/6] drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking
Date: Sat, 26 Dec 2026 00:29:32 +0100
Message-ID: <20261225232936.23323-3-gianfranco.mariotti94@gmail.com>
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

Several edge cases across plug, unplug, connector detection, and branch
dongle hotplug leave dp->plugged, AUX transfer enablement, or runtime PM
references out of sync:

- In msm_dp_hpd_plug_handle(), re-run msm_dp_display_process_hpd_high()
  when dp->plugged is already set with sink_count == 0 so plugging a
  monitor into an already-attached branch dongle is handled on external
  HPD platforms. Unwind AUX, PHY init, and runtime PM on DPCD errors,
  while keeping dp->plugged set when an empty branch dongle returns
  -ENOTCONN so later downstream hotplugs are not ignored.
- In msm_dp_hpd_unplug_handle(), bail out early when !dp->plugged and
  factor downstream sink state cleanup into
  msm_dp_display_clear_downstream_sink().
- In msm_dp_bridge_detect(), stop writing priv->plugged directly,
  disable AUX transfers on exit when !priv->plugged, and always release
  detect's own runtime PM reference.
- Check dp->plugged and sink_count under dp->plugged_lock before
  preparing the link or enabling a stream, using asynchronous
  pm_runtime_put() on error paths that still hold dp->plugged_lock.
- In msm_dp_bridge_hpd_notify(), hold dp->plugged_lock across the branch
  dongle disconnect check and unplug handling so dp->plugged stays set
  when only the downstream monitor was unplugged from the dongle.

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 167 +++++++++++++++++++---------
 1 file changed, 116 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 9925eae78ebe..ed271d52f20d 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -412,17 +412,28 @@ static int msm_dp_display_handle_irq_hpd(struct msm_dp_display_private *dp)
 
 static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 {
-	int ret;
 	struct platform_device *pdev = dp->msm_dp_display.pdev;
+	bool phy_deinit;
+	int ret;
 
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (dp->plugged)
+	if (dp->plugged) {
+		if (!dp->link->sink_count) {
+			phy_deinit = msm_dp_display_host_phy_init(dp);
+			ret = msm_dp_display_process_hpd_high(dp);
+			if (ret && ret != -ENOTCONN) {
+				if (phy_deinit)
+					msm_dp_display_host_phy_exit(dp);
+				return ret;
+			}
+		}
 		return 0;
+	}
 
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret) {
@@ -432,18 +443,26 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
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
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	dp->plugged = true;
 
-	return ret;
-};
+	return 0;
+}
 
 static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 		bool plugged)
@@ -459,11 +478,9 @@ static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 							plugged);
 }
 
-static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
+static void msm_dp_display_clear_downstream_sink(struct msm_dp_display_private *dp)
 {
-	struct platform_device *pdev = dp->msm_dp_display.pdev;
-
-	guard(mutex)(&dp->plugged_lock);
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
 	dp->panel->video_test = false;
 
@@ -480,18 +497,31 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	dp->link->link_params.num_lanes = 0;
 	dp->link->link_params.rate = 0;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
+	/* Don't forget modes for eDP */
+	if (!msm_dp_display->is_edp) {
+		drm_edid_connector_update(msm_dp_display->connector, NULL);
+		drm_dp_set_subconnector_property(msm_dp_display->connector,
+						 connector_status_disconnected,
+						 dp->panel->dpcd,
+						 dp->panel->downstream_ports);
+	}
+
+	/* signal the disconnect event early to ensure proper teardown */
+	msm_dp_display_handle_plugged_change(msm_dp_display, false);
+}
+
+static int msm_dp_hpd_unplug_handle_locked(struct msm_dp_display_private *dp)
+{
+	struct platform_device *pdev = dp->msm_dp_display.pdev;
 
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	if (!dp->plugged)
 		return 0;
 
-	/* Don't forget modes for eDP */
-	if (!dp->msm_dp_display.is_edp)
-		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
+	msm_dp_aux_enable_xfers(dp->aux, false);
 
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0)
@@ -504,27 +534,25 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	 * We don't need separate work for disconnect as
 	 * connect/attention interrupts are disabled
 	 */
-	if (!dp->msm_dp_display.is_edp)
-		drm_dp_set_subconnector_property(dp->msm_dp_display.connector,
-						 connector_status_disconnected,
-						 dp->panel->dpcd,
-						 dp->panel->downstream_ports);
-
-	/* signal the disconnect event early to ensure proper teardown */
-	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
+	msm_dp_display_clear_downstream_sink(dp);
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
-	if (dp->plugged) {
-		pm_runtime_put_sync(&pdev->dev);
-		dp->plugged = false;
-	}
+	dp->plugged = false;
+	pm_runtime_put_sync(&pdev->dev);
 
 	return 0;
 }
 
+static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
+{
+	guard(mutex)(&dp->plugged_lock);
+
+	return msm_dp_hpd_unplug_handle_locked(dp);
+}
+
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
 	u32 sink_request;
@@ -542,10 +570,13 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	if (!rc) {
 		sink_request = dp->link->sink_request;
 		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
-		if (sink_request & DS_PORT_STATUS_CHANGED)
+		if (sink_request & DS_PORT_STATUS_CHANGED) {
 			rc = msm_dp_display_process_hpd_high(dp);
-		else
+			if (rc == -ENOTCONN)
+				msm_dp_display_clear_downstream_sink(dp);
+		} else {
 			rc = msm_dp_display_handle_irq_hpd(dp);
+		}
 	}
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
@@ -660,11 +691,16 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
-	/* Serialized by modeset lock or mst_lock. */
+	/*
+	 * Serialized by dp->plugged_lock alongside modeset lock or mst_lock
+	 * against concurrent HPD handlers.
+	 */
+	guard(mutex)(&dp->plugged_lock);
+
 	if (msm_dp_display->link_ready)
 		return 0;
 
-	if (dp->link->sink_count == 0)
+	if (!dp->plugged || dp->link->sink_count == 0)
 		return -ENOTCONN;
 
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
@@ -698,7 +734,7 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	return 0;
 
 err_pm_put:
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+	pm_runtime_put(&msm_dp_display->pdev->dev);
 
 	return rc;
 }
@@ -712,7 +748,8 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+	if (!dp->plugged || !dp->link->sink_count ||
+	    !dp->link->link_params.num_lanes || !dp->link->link_params.rate)
 		return -ENOTCONN;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
@@ -736,7 +773,8 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+	if (!dp->plugged || !dp->link->sink_count ||
+	    !dp->link->link_params.num_lanes || !dp->link->link_params.rate)
 		return 0;
 
 	rate = dp->link->link_params.rate;
@@ -1018,26 +1056,22 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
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
@@ -1051,17 +1085,16 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 end:
 	/*
 	 * If we detected the DPRX, leave the controller on so that it doesn't
-	 * lose the state.
+	 * lose the state; always release detect's own runtime PM reference.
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
 
@@ -1764,6 +1797,35 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *bridge)
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 }
 
+static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp)
+{
+	u32 hpd_link_status;
+	bool phy_deinit;
+	int sink_count;
+
+	if (!dp->plugged || !dp->link->has_sink_count)
+		return false;
+
+	hpd_link_status = msm_dp_aux_is_link_connected(dp->aux);
+	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
+		return true;
+
+	phy_deinit = msm_dp_display_host_phy_init(dp);
+	sink_count = drm_dp_read_sink_count(dp->aux);
+	if (sink_count < 0 || (sink_count > 0 && dp->link->sink_count)) {
+		if (phy_deinit)
+			msm_dp_display_host_phy_exit(dp);
+		return false;
+	}
+
+	if (!sink_count && dp->link->sink_count) {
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
@@ -1793,7 +1855,10 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			msm_dp_hpd_plug_handle(dp);
 		}
 	} else {
-		msm_dp_hpd_unplug_handle(dp);
+		guard(mutex)(&dp->plugged_lock);
+
+		if (!msm_dp_display_is_dongle_plugged(dp))
+			msm_dp_hpd_unplug_handle_locked(dp);
 	}
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
-- 
2.50.1

