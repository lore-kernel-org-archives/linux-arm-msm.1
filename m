Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241388;
	b=d4RoXJ/DqW19CqmRH5Lz49LBfP4Wr3te+VGbZ+pyWAyIgOP8XOrDhxKkp39eFU6rqKG+
	 B6lmZSKBB+7HeOpV0UC2CkPve2rXQi12LU+iF1snzO39fKK+shdP6/6xShQmuOnnV+tbb
	 gHatP7Oj8u+16nig/Id/sspYT93HkpT3d+qU6z3E8qnLkiuN6Qxp94yw3txx5ALKvcP1O
	 uu1LNPxNCe0Q7X3MbPC6dyV1V4vkn9dg31NMJ1f6OZuDiKc6ajV1RINl32RyLGcN3/5tu
	 KgdxMGwmvvRDIzhKDrEPP1X6JJXquZ/xdQeW8JBN9pVDpt+DCmVBXA80D5jYYjb/EBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UrAUxACZCkE2k0ZDTGYTQrYYeCqgBb/6Dplvl7oWGps=;
	b=HL3haGnxD5mtizBYT6N68rjrwFhS3Nh6iO6qbZcoqoJ2gBkkVYTpmJVO7r+L86Y2Vk6F
	 oyl2oHApWeNnW6ikzfsznFPOHlt4QjLZFcMFwaTrb6AQsIELSG4feROl/za4bPVs3f8JL
	 HReIydfKzmvX7ZqAQK2WVxdhgbwjO7q61pGiQinkDGimqUcb7q7Wr6Nc4n/2frI9HzWWs
	 vpGcOBjCRoa/G/cc01MgRiFjpnnAA39AedXRCFXa2/T11u71uFKYmBYDHYCuvuOxI4I1r
	 Ls9WsxT/mBpA0zcE4t3g0iGuK/Kd56L35vvp03lBOjEsQJ76cQW7yCJX5uVOlk9M4xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSF9VAbQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95888606A326
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95888606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSF9VAbQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso26170225e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241387; x=1798846187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrAUxACZCkE2k0ZDTGYTQrYYeCqgBb/6Dplvl7oWGps=;
        b=cSF9VAbQfXkJU5p2cFAYfiJa1weDZUikDiQInSzfm1KyacAXuzf+ithptaa7JZkzMM
         10Ed/CAFK66m+W8f3UbYgcdNyAGOVIrXdW0MyXgYfcaF2mfJqxpg/7QfEG7aW0dFIx4E
         VLnYE8ebZ0X8qB7LZJzFOXZ9yTqVl8eSPPqxFH4Eivr0wVKbl807Ob6LFN2jEkpAzVtl
         VTnq9v/hsc87bZQ030vh7PAAFG04rm3tAIR7O4UmO1ny4uMI2eUmEOOHiv2GbtQLihyK
         MmG28jasGugyiUF+Whh0IEhp5CcZLW7j2SM6y1/ZUba+zr/Y/aaQiZYmwuwljyRKbQdN
         G92Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241387; x=1798846187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrAUxACZCkE2k0ZDTGYTQrYYeCqgBb/6Dplvl7oWGps=;
        b=dT+SynVs8etHXk60O+yTewylQolXB1qYu+UJ2+U0fTHyoniRQU0hFSCkKlyAZq7JZa
         QYAfRM+QqYVE+2DbSse+DOjuE50b3c+kjB8VFuDfVZtPTH5hCyNsy7wYEFkEnFMEqtAh
         F++2nnUrfxYA2W0jDIJ/AeU0dLcGNVb8e++UDGkTq9L9O9HOTVkDCKxPhixXta96qu19
         F273LnYqVNJ5VcFnAMVT2H9bhj9nL2gloCB8dj6yKFSwjoMSO5UbU3JWJcGlQUmeaS28
         qx1w3BiGV13aGlobm9xg0j3ydWm/xzyDrX8Og36nX+8THA6iReIkh0rTrZuNvIou0GHm
         x+CQ==
X-Forwarded-Encrypted: i=1; AL+hErFjU14K1kjkKKjS88rXZF/uMBUzIkaR24/qPzrL0P1WBSu4Q+XSuuEeqb/dCpx8wixZcJFQ77mQTbHXWOXv@vger.kernel.org
X-Gm-Message-State: AB4q+uGv+r5w5doUmhacN2kUnZ3EZAQfufbJ5ivckERrPwqhi2klnuPR
	b0ooo4SBv5QHX7OESOAiCOxz1BAsAXJHaj8YjYGhJ/MPtqfZR/bSUSg=
X-Gm-Gg: AZFdTZctCAV1iXcJlSrkq9fzM/gYkgBCuK1ma9rnc6mwfo4kxgfn0O1mKjQTlMB3m6x
	+HFPiUucHVMXQgrMV3Ks5vuUZ8GJ43P+GIOVhtkUPHsvoD1qyQhlnA36jtrkZPDBCAgSWTgwtF/
	hLEq73boFPyeW/P8i9xhQXUsBVXcx0wOTO54THCgu1TKzN8GjdR0xNWPY0jdkRg04DwIVRh/o5q
	qzT7gJ8bpqoKTiHiB0k010mFogaOnXvAVDHaQ3v/VqeaR4YWyOsncj/sy9rOGiq8L86gRPb68/g
	1ndQ8QzKntqKYsWrJShEeWgdbNP9bTU9ylcjlWduqSzEdwC7rfEwH/RRkSfO63NYrScNPzFqV7N
	20nOeTMKVeuOH/R9Pr75vZ2FL5yKHJWg0LQMdyfFCc7KtFAoq6IQMneQy7mjLnm4rRFv6u8iO3n
	vqf3FDwvhSH7EZQsGWfQWl/8tZ6pPFi2ZzX9mN8Z/zNxmgHGCfTtzjFcQ3fYj2zYQSP0+zEbBLe
	T4xZtVkq2UudEq33ou25ln8lFyPHqNNlO9UcdGPXSDJ0NmOWxY4haWW6Yj8y33IpFc2e3NvdhQt
	zcMBnBbs8XxpHfmLK45TSASYGqhP2FvK3p/HgB6WzCaj2Ez8OiKsLY/4DmtH3SBNWbz9ghj4LYp
	xWRDD/mbWK8tLwLknDw==
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr229136915e9.26.1798241386889;
        Fri, 25 Dec 2026 15:29:46 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:45 -0800 (PST)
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
Subject: [PATCH v4 1/6] drm/msm/dp: track DP_SINK_COUNT capability and sync prev_sink_count
Date: Sat, 26 Dec 2026 00:29:31 +0100
Message-ID: <20261225232936.23323-2-gianfranco.mariotti94@gmail.com>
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

msm_dp_panel_read_link_caps() only reads DP_SINK_COUNT on branch devices
and ignores AUX errors or non-zero sink counts, while
msm_dp_link_parse_sink_status_field() unconditionally reads
DP_SINK_COUNT on every sink.

On SST monitors that do not implement DP_SINK_COUNT and return 0 at
DPCD 0x200, sink_count stays 0 on plug or flips between 1 and 0 on
subsequent IRQ_HPD events. That causes msm_dp_display_prepare_link() to
fail with -ENOTCONN and msm_dp_link_process_ds_port_status_change() to
mistake link-maintenance pulses for downstream port status changes.

Record drm_dp_read_sink_count_cap() in link->has_sink_count during
msm_dp_panel_read_link_caps(), default sinks without DP_SINK_COUNT
support to sink_count = 1, keep sink_count and prev_sink_count in sync
via msm_dp_link_set_sink_count(), and reset both on unplug or failed
plug bring-up.

Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets")
Fixes: b7ba5db9c863 ("drm/msm/dp: Use drm_dp_read_sink_count() helper")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 11 +++++++++--
 drivers/gpu/drm/msm/dp/dp_link.c    | 26 +++++++++++++++++++++-----
 drivers/gpu/drm/msm/dp/dp_link.h    |  2 ++
 drivers/gpu/drm/msm/dp/dp_panel.c   | 19 +++++++++++++++----
 4 files changed, 47 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index f0b8170bf17b..9925eae78ebe 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -292,8 +292,10 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (!drm_edid) {
 		DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+		if (!msm_dp_aux_is_link_connected(dp->aux)) {
+			rc = -ETIMEDOUT;
+			goto end;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -318,6 +320,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	msm_dp_link_reset_phy_params_vx_px(dp->link);
 
 end:
+	if (rc)
+		msm_dp_link_set_sink_count(dp->link, 0);
 	drm_edid_free(drm_edid);
 	return rc;
 }
@@ -493,6 +497,9 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	if (dp->link->sink_count == 0)
 		msm_dp_display_host_phy_exit(dp);
 
+	dp->link->has_sink_count = false;
+	msm_dp_link_set_sink_count(dp->link, 0);
+
 	/*
 	 * We don't need separate work for disconnect as
 	 * connect/attention interrupts are disabled
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index d5b3d6c526e6..e4054931e8fa 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.c
+++ b/drivers/gpu/drm/msm/dp/dp_link.c
@@ -720,12 +720,16 @@ static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link)
 	int ret;
 
 	link->prev_sink_count = link->msm_dp_link.sink_count;
-	ret = drm_dp_read_sink_count(link->aux);
-	if (ret < 0) {
-		DRM_ERROR("DP parse sink count failed\n");
-		return ret;
+	if (link->msm_dp_link.has_sink_count) {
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
@@ -1358,3 +1362,15 @@ struct msm_dp_link *msm_dp_link_get(struct device *dev, struct drm_dp_aux *aux)
 
 	return msm_dp_link;
 }
+
+void msm_dp_link_set_sink_count(struct msm_dp_link *msm_dp_link, u8 sink_count)
+{
+	struct msm_dp_link_private *link;
+
+	if (!msm_dp_link)
+		return;
+
+	link = container_of(msm_dp_link, struct msm_dp_link_private, msm_dp_link);
+	msm_dp_link->sink_count = sink_count;
+	link->prev_sink_count = sink_count;
+}
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 8fcd47e39baf..06c846923ab2 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -72,6 +72,7 @@ struct msm_dp_link {
 	u32 test_response;
 
 	u8 sink_count;
+	bool has_sink_count;
 	struct msm_dp_link_test_video test_video;
 	struct msm_dp_link_test_audio test_audio;
 	struct msm_dp_link_phy_params phy_params;
@@ -113,6 +114,7 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
 void msm_dp_link_apply_test_link_params(struct msm_dp_link *msm_dp_link);
+void msm_dp_link_set_sink_count(struct msm_dp_link *msm_dp_link, u8 sink_count);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
 int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index fb494efa7c7f..981635a583da 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -332,6 +332,7 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 {
 	int rc, bw_code;
 	int count;
+	struct drm_dp_desc desc;
 	struct msm_dp_panel_private *panel;
 
 	if (!msm_dp_panel || !connector) {
@@ -356,12 +357,22 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return -EINVAL;
 	}
 
-	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
+	rc = drm_dp_read_desc(panel->aux, &desc, drm_dp_is_branch(msm_dp_panel->dpcd));
+	if (rc)
+		return rc;
+
+	panel->link->has_sink_count =
+		drm_dp_read_sink_count_cap(connector, msm_dp_panel->dpcd, &desc);
+
+	if (panel->link->has_sink_count) {
 		count = drm_dp_read_sink_count(panel->aux);
-		if (!count) {
-			panel->link->sink_count = 0;
-			return -ENOTCONN;
+		if (count <= 0) {
+			msm_dp_link_set_sink_count(panel->link, 0);
+			return count < 0 ? count : -ENOTCONN;
 		}
+		msm_dp_link_set_sink_count(panel->link, count);
+	} else {
+		msm_dp_link_set_sink_count(panel->link, 1);
 	}
 
 	rc = drm_dp_read_downstream_info(panel->aux, msm_dp_panel->dpcd,
-- 
2.50.1

