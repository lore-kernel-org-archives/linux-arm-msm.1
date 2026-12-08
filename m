Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711406;
	b=kF0B4TeggDQUu09VogXoK8oWr2X6KU7NoORppg1IrbWCzukGiwTUBmRQE/XmEgXt2p/I
	 Gmjsu6T/5POrkFEsICNL3bWkegbzcEJkudPjFErKVBZTXwywhBy0fgXmTj/ZH9x1uBZcy
	 bNAA8IoUTURabTyX7YmlzuLLGdbG/RK1EVplPx3ocDATR8F0q/L8RmLJz7j9iFA5vBnDs
	 ymNIOQhknqgMDt8q4or/IPtqn+5XPHsTyz8Hwvn/ta/EffRz2WGo7DS+5NFoo0db/DuTN
	 S1lFXKJfpmSgh1d68MHnA8dMADiH9gGSUSb25USCuMqNINP45+3tNMapj5aPj8Q7nRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=82gLJfieZLf8QZsb6+igkQLm5DzbEdENo5DWAWhDEOg=;
	b=dVO/w4GeK0ceYfHxaYkNRpRCP3ygrJXFYvGNo1sGtn2pC/2YudFbkR+azvRHcGw7NxPM
	 xIRDDPwRNtAewcVu8APROAzrgfYZ+3nWe3Tx3DwtI8rX99ner0/0trvv67a0iKLU/r4OT
	 EeaOsIn26EA9fFqpNY1k8fzPgBnnt7B/3tijrwaRWSTTHEeQsyj4/CerWVH36XvLQ1+t3
	 +UdzPBxKxzeSRzIqFSnW4Y9fiO5WT9p5peRshWe2gyz0nm3itU3mAcYjLNtWH7qL/h1qm
	 yxuujo31AHlcftx1/uF8B3cvIIi3J09xdgWdDbQGeqHnH0FI1hdGSIcDVxglnliWWDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8F3JR5P;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A52D606A339
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 06:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A52D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8F3JR5P
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so5124586eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 22:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711404; x=1797316204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82gLJfieZLf8QZsb6+igkQLm5DzbEdENo5DWAWhDEOg=;
        b=F8F3JR5PlVxdcGLTUeeDmUrAfkXOXyx6f9PUx4XNz0OqA1XjMEt3xTYXDpbCjccHPV
         XOqFt2bS5FuF0Um2FX+DPPFzj9DG20qPN210Mql92nN6JQB6G+nibTE6L3oiQZrd5+UL
         wlxRcD5Cs7RSFmvEvlYthz10XptbJsCESVAzJpo4XYyF55WDon9OQ1iO9bYRRYBBf0A5
         s8G45+SIocnoVUba6ZFaaGRVMfuvPFEOrsYEwnaQFTfFgX/sk+ZfNnyPuEp29icCIkPk
         d3f4yo2bh6MXDa+aSEmkvwkQ7z5Ziyu5j69E06rSJmOFLnDcS83kGPfUEhgAG7lkWtTc
         qgYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711404; x=1797316204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82gLJfieZLf8QZsb6+igkQLm5DzbEdENo5DWAWhDEOg=;
        b=KTX9z0c33eB3MeoRutL9B2N6R3/V0vLtYfJjuyk/is27pXrvxPb5uJsqKi4fe88+bV
         9vXthd/y6MMRDMeU5qiCKdhjT7lbVmeNz4pTejoyJj9oQCU4QQH8MzX6LNZSV3vuNjmZ
         A8RKn+0gc0BehuMORjss9YKejVxZBDwiZerrZvl/uxFGSTOqjeX0V0pw0Nz4BdGnZpKk
         ldedRnE2xdTINHAaSeQ2MdtTK/dIQ9JdyXG/WBb1Mpxyj67cCSFm1cHpi4Soy8VyAmUL
         SswY1vcCfSlrDJzQtrFP1UN4WpqX95iEYi2u+eQCm3PGCDITbhHRdIGZfEzIx4F04XTV
         GXwA==
X-Forwarded-Encrypted: i=1; AL+hErFijPtujDqDasIW0GrqusyRJMEdhWI96In9Gs9xkR5smwmfdgE+82YRNv6jljnqJfz4hoB+x0zjcH1iGp3x@vger.kernel.org
X-Gm-Message-State: AB4q+uGFswlHF44JP6eCy4OXGVuuMk1EfQHjJWg9ds1w5ACfvygThil8
	SpRwSEbBt6OKs7xZDW+vpi9BysPyPqRcXQKqFfzc+CjTc0htTXPvV1HyaZJ+vxtO1vk=
X-Gm-Gg: AZFdTZcayqjXcedp1io3fxZY/AmmRxUElOeYyhjkBrU4Mm/GdX4FcRUSp4IL94/oGuf
	HGaqc/BD8O+hCYRlml24iMonpgLaRPhUs3RQj1ZHyybxkT6APcJtbudsG/+Sd5S/KPUAh6pzujE
	p7lPPg5wCi8oBdVsivx3gdsooZVi4rvH6Z8IX2aMd6fCjLkO2y83SeHKtPLY2ZlVpPL7KZjWi1i
	LhkiyJh4OFgjCg0MM9XGutm3Cis9cGfnXVB2ZjPohYpQTjMDcVCmYChoJO4nXI010ZQrQRSancJ
	12wQiJcaLSqxlEyFOexBoMWcw2KzMWygcyE07+8GuLV5n1nbPiq/0sRr10fniccZmC6VH5fIomm
	Il/taQlGoNviOYwHyTJS5weLhf8XrWkKqjJGs8dqXMPGrR7r5Kl8RV/m9niiLCDlromkVgQFZYX
	77+08+tOuhV13ICGmGSuUfJ6ZBstT32tKSBbYhuYjstDt5PGllO36Boc9JsxLiCUXBhw2Jx75kB
	TxmoGn55qPtyrugV6u0G3WCStVlABOoEyBQz5/McbZET8z5Mf7j+oGEByOTiuLml8ygBSMkXQAA
	e47ALyNhjyMzTVVPEaUEbqjoj/GEbqc+Yy/yqdSBak6uWOdkpT19V3Cn/tPyx+B04tLdf46cyKf
	RmxTneSnA4RsMAeMHEFM555YVxFZH3dKh2GD9NdVFLsQAAVZ8i/ivEOEtf7imW9oIzUZbhW/H
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-38752199bd4mr12066009eec.36.1796711404117;
        Mon, 07 Dec 2026 22:30:04 -0800 (PST)
Received: from flyingfox.tail3d542a.ts.net ([2402:a00:163:2ce9:6c87:7904:21fa:8675])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm46859347eec.9.2026.12.07.22.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:30:03 -0800 (PST)
From: Vivek Kumar <vk092kumar@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vivek Kumar <vk092kumar@gmail.com>
Subject: [PATCH v6] drm/msm/dp: allow eDP sinks without DP_SINK_COUNT
Date: Tue,  8 Dec 2026 11:59:28 +0530
Message-ID: <20261208062928.1311991-1-vk092kumar@gmail.com>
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

Some eDP sinks, especially fixed-format eDP-to-HDMI bridge chips with
no downstream AUX-capable panel behind them, do not report a non-zero
DP_SINK_COUNT even though they participate normally in DPCD capability
exchange and link training.

Treating sink_count == 0 as a permanent disconnect is valid for external
DisplayPort, but it breaks eDP probe/enable paths in
msm_dp_display_prepare_link().

Use drm_dp_read_sink_count_cap() in msm_dp_link_parse_sink_status_field()
and set link->sink_count to 1 when the capability is not available.

dp_panel.c has the same DP_SINK_COUNT read and is gated with
drm_dp_read_sink_count_cap().

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Vivek Kumar <vk092kumar@gmail.com>
---
Changes in v6:
- Add Fixes: tag for the sink_count regression(5043357e75ba) as
  suggested by Shashiko-bot

 drivers/gpu/drm/msm/dp/dp_display.c | 18 +++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_link.c    | 30 +++++++++++++++++++++--------
 drivers/gpu/drm/msm/dp/dp_link.h    |  5 ++++-
 drivers/gpu/drm/msm/dp/dp_panel.c   | 13 ++++++++++++-
 drivers/gpu/drm/msm/dp/dp_panel.h   |  1 +
 5 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 4dcbd9b99d06..4468dcd125f3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,7 +290,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 			return -ETIMEDOUT;
 	}
 
-	msm_dp_link_process_request(dp->link);
+	msm_dp_link_process_request(dp->link, connector, dp->panel->dpcd,
+				    &dp->panel->desc);
 
 	if (!dp->msm_dp_display.is_edp)
 		drm_dp_set_subconnector_property(connector,
@@ -497,6 +498,8 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
+	struct drm_dp_desc desc;
+	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u32 sink_request;
 	int rc = 0;
 
@@ -505,8 +508,19 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
+	rc = drm_dp_read_dpcd_caps(dp->aux, dpcd);
+	if (rc) {
+		drm_dbg_dp(dp->drm_dev, "failed to read DPCD caps: %d\n", rc);
+		return rc;
+	}
+
+	rc = drm_dp_read_desc(dp->aux, &desc, drm_dp_is_branch(dpcd));
+	if (rc)
+		memset(&desc, 0, sizeof(desc));
+
 	/* check for any test request issued by sink */
-	rc = msm_dp_link_process_request(dp->link);
+	rc = msm_dp_link_process_request(dp->link, dp->msm_dp_display.connector,
+					 dpcd, &desc);
 	if (!rc) {
 		sink_request = dp->link->sink_request;
 		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index 34a91e194a12..1b609a8f705d 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.c
+++ b/drivers/gpu/drm/msm/dp/dp_link.c
@@ -715,17 +715,25 @@ static int msm_dp_link_parse_request(struct msm_dp_link_private *link)
 	return ret;
 }
 
-static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link)
+static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link,
+					       struct drm_connector *connector,
+					       const u8 *dpcd,
+					       const struct drm_dp_desc *desc)
 {
 	int ret;
 
 	link->prev_sink_count = link->msm_dp_link.sink_count;
-	ret = drm_dp_read_sink_count(link->aux);
-	if (ret < 0) {
-		DRM_ERROR("DP parse sink count failed\n");
-		return ret;
+
+	if (drm_dp_read_sink_count_cap(connector, dpcd, desc)) {
+		ret = drm_dp_read_sink_count(link->aux);
+		if (ret < 0) {
+			DRM_ERROR("DP parse sink count failed\n");
+			return ret;
+		}
+		link->msm_dp_link.sink_count = ret;
+	} else {
+		link->msm_dp_link.sink_count = 1;
 	}
-	link->msm_dp_link.sink_count = ret;
 
 	ret = drm_dp_dpcd_read_link_status(link->aux,
 					   link->link_status);
@@ -1025,12 +1033,18 @@ static void msm_dp_link_reset_data(struct msm_dp_link_private *link)
 /**
  * msm_dp_link_process_request() - handle HPD IRQ transition to HIGH
  * @msm_dp_link: pointer to link module data
+ * @connector: connector the sink is attached to
+ * @dpcd: receiver capability DPCD of the sink
+ * @desc: DP descriptor of the sink
  *
  * This function will handle the HPD IRQ state transitions from LOW to HIGH
  * (including cases when there are back to back HPD IRQ HIGH) indicating
  * the start of a new link training request or sink status update.
  */
-int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link)
+int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link,
+				struct drm_connector *connector,
+				const u8 *dpcd,
+				const struct drm_dp_desc *desc)
 {
 	int ret = 0;
 	struct msm_dp_link_private *link;
@@ -1044,7 +1058,7 @@ int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link)
 
 	msm_dp_link_reset_data(link);
 
-	ret = msm_dp_link_parse_sink_status_field(link);
+	ret = msm_dp_link_parse_sink_status_field(link, connector, dpcd, desc);
 	if (ret)
 		return ret;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 76125e9c07e9..8ca79577f821 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -113,7 +113,10 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
-int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
+int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link,
+				struct drm_connector *connector,
+				const u8 *dpcd,
+				const struct drm_dp_desc *desc);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_adjust_levels(struct msm_dp_link *msm_dp_link, u8 *link_status);
 bool msm_dp_link_send_test_response(struct msm_dp_link *msm_dp_link);
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index e76dad0f6663..72c861091dfa 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -252,6 +252,11 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return rc;
 	}
 
+	rc = drm_dp_read_desc(panel->aux, &msm_dp_panel->desc,
+			      drm_dp_is_branch(msm_dp_panel->dpcd));
+	if (rc)
+		memset(&msm_dp_panel->desc, 0, sizeof(msm_dp_panel->desc));
+
 	bw_code = drm_dp_link_rate_to_bw_code(msm_dp_panel->link_info.rate);
 	if (!is_link_rate_valid(bw_code) ||
 			!is_lane_count_valid(msm_dp_panel->link_info.num_lanes) ||
@@ -261,8 +266,14 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return -EINVAL;
 	}
 
-	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
+	if (drm_dp_read_sink_count_cap(connector, msm_dp_panel->dpcd,
+				       &msm_dp_panel->desc)) {
 		count = drm_dp_read_sink_count(panel->aux);
+		if (count < 0) {
+			DRM_ERROR("failed to read sink count: %d\n", count);
+			return count;
+		}
+
 		if (!count) {
 			panel->link->sink_count = 0;
 			return -ENOTCONN;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 4519ac374220..e52847474f16 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -31,6 +31,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	struct drm_dp_desc desc;
 
 	struct msm_dp_link_info link_info;
 	struct drm_connector *connector;
-- 
2.56.1

