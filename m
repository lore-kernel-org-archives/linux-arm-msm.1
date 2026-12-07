Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676446;
	b=KiFh+X/7AQYTCLMVF4HnnkgRghopLT9veR1CLBo9xKXi7WXEe7xHjZzHRNef/nXJa7ui
	 SO0WJacwIddoVx37YXTzYSJB8IHn4wGmAYTVpnppIGyBi+vcrBqUiwXZD2BIM/eqP0dpN
	 1ugjnt7x+GIKzTvi7d5Ed4hwR79m3Kcs1UyXdys8SFlwDeI+dJj/FLydh04dkWVo23a7M
	 xhYlLMmIAszM+nQetoA0l6Plip4jQJzaBFazEZZtlqB0O7rP8eNsjY0qz3e+Mplz28tdr
	 Jf1CqPFLYraszrj3k5v/C9sYiavFjpK7JCM+AdpYjvxA5TeZ+Ebc1zvUAZM4P9IWF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
	b=jcI8D6Lp0Xk0oZTyRxsfPXdEAhqEzAcFLiIJ+f/mFDqZ8e6SWQBEhBy8dWAvE05gOnWn
	 pn7gDuAIrWvpMtFF33sngMnnIF/jFwnN6gGCgNRcJnopuvY6/iW60ubNa3uW6Bo8brpfb
	 zrfrS0mvchB9R/ck0Ghvnd2OUh9MLMKymSF9YdLgDoEZEsq2jflHH86vJtaqHxDuXF3C1
	 8fd2/staE1AGJgj8P8Rqe4S94UhMZt4BAhd6neenTerDSYubsFG7GJzZWe7ev/ILrzXby
	 2L1Ai05oMosOm01kygp3UJba200DD5t0BfqDFjzGf2ny2fsFqiMvgxenHhp3ISxCuBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tJ6/8SPU";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBDF606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 20:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ6/8SPU
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4214642c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676445; x=1797281245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
        b=tJ6/8SPUOwyXVLATb1GiQo4OZPOcfUwhQmbINA4pQGnV8EgHYMrgIizxYGMVi3q1NC
         YOHw1veCn9qaSVM9Z/+hK39Kv6Tl+3CW9JfwyfgLgmrS9OBvW9cfjzSwU/fLVIl/rR8o
         /aCNdnHzo5pmTYQ1fJfsz9/hMmSySRHEGX2yCvoTAaHu32r+K0omJTqMZP7ZbBzehJ2v
         9ikjbC3Up0/Mf+tix45i/xPSOcftIpAs26qETMdqzuU+kRBZ1URPpVQ03BRKetxzcq69
         Ss9PBwGu22YNW4sTzN40et2TuVhiMfKC0pvLrZeR18PJw7Wqn8z6T7//JYmeNm+VzK4B
         2uPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676445; x=1797281245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
        b=LnECHvKmianhyodWxS1QEqp8BO4STNgnHsET/xBFpV72zQmt4C95Wi2lDE7Tyaqi2l
         PP3dth2kN9l7ozLWI4txVq4x3ZJNgreMX/JwPQ7/WUnmSTAUkn2ODHa29xosiOtyGXpc
         MJfwv17u74gnJ/MYzZe9US5997sVeiJCouNJwLAVaAgjgvkmrEblJta+y1+8fRwWb6Z7
         8rvsx1EoDWmsPtkto+j6ErDOcnwSNYDUoZCG6GzNXgFj9B+DoIPUNcQ3vsXUk9MdIsDx
         cThyWpEUlh6JxdugxflT6N7vgcsxB0rbgBmhvVVtCMJnZVPcHiCQ0cBbkThLzSP0WkZi
         qXCA==
X-Forwarded-Encrypted: i=1; AL+hErFjWEauBiqyeAM3XfHIH4WfTCI3Q02LnTYuFh7Nf1xhjhwy59Uq7KmfEe7p1+TpSrymaZu2F4tGIgWiYtiO@vger.kernel.org
X-Gm-Message-State: APuU4Z88wTHZlXESu5ZRQIsQFRv7ZymfIkhAI1TD1FnpBZ2VWIdJ8dTz
	nhLgJxBBYNNjafqHUOkaq8W3JO/M55Gf85kUiroBytzgYzMr72u+qAhZ
X-Gm-Gg: AZFdTZcytzE5bbvKemET6v0BSKS4W9AGrpNEcfZ0PslxUL3gRP+losvdW0LAyf98k4A
	bjM64bRjxMKEGBuGrtnKJ1oa9iC6nZUHAi6WypaF31VlrDeJmdAqxC39l7J4TnNxuf1D4K5xyox
	OZ4TPpc1gPkN0NPHiM4YZaZVgAj/ws6dqQvXNdNemxNi37dMZht3SIwH3gaLGOS7R1KV+Oe9use
	9wPMpejD3Fd8/HfvjiZaDMUJwpBjOn++Ffwjj4hP93eRbr1ZCaU8yA35yY/maju4dYJ15yiaiOB
	7V5/iMhFky7GKIJyDGKyAIFYAbZHI943cE9IDd06mCCO3aEdBHGY8a8hskN+qOPgpeyqiqyj0u5
	hdb/ZOMDCFUqjmP9CbaeATw3z+eCzVBhZ/AaSvQn5hBnXSMNgufNUYlVRgoNZZCMSCm8fpesYW/
	wUD8Uk/e0gNOpY05KAVW4nkTVXkL+6YYQlM86mi748cjmCFDAYK8DhrcPiFEi95zS7mukecz6Vt
	+Iy1I/lKmAnR9/1bOagjUpXmsOL3nAOzmZxsNV9pCACb66hcglFo3OKnWcDlX2IQw7W9/LXRZZN
	BjXQoHBn5uMJOv8ZU6Mt9rq+S+yITLjSK19hV1DoUAFJoN3Zt2MhM/6k4iVmf7Bkjl/3mnWiZsG
	2kmirLozk/7yVgzsijMUOqkVvJNLSpI1NDDuqJs2ATx6zk80Bja2tROXeqe4NmRCQDX3Vz9F8Ft
	0mryf9yZDa4hBi1pY=
X-Received: by 2002:a05:701b:2507:b0:1b2:43ac:d3a3 with SMTP id a92af1059eb24-1b5d70f7034mr9986638c88.24.1796676444829;
        Mon, 07 Dec 2026 12:47:24 -0800 (PST)
Received: from flyingfox.tail3d542a.ts.net ([152.58.60.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38330932c88.1.2026.12.07.12.47.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:47:24 -0800 (PST)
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
Subject: [PATCH v5] drm/msm/dp: allow eDP sinks without DP_SINK_COUNT
Date: Tue,  8 Dec 2026 02:17:10 +0530
Message-ID: <20261207204710.1137745-1-vk092kumar@gmail.com>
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

Signed-off-by: Vivek Kumar <vk092kumar@gmail.com>
---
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

