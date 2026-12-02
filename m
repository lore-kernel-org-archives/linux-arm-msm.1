Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255224;
	b=GlE0eJekyujcwSJ0MkoXz4hDTERP0suOsdMeI03NBmlHF5/yyRSr+Ns1LjiTff0IzA7w
	 1N8tU9kSQqsJn7KE7Mz3H2a1gH1NKNJGvPVX8ws8kzHTGp9F4t1RCyZSAod3BrojjnOp7
	 Uj6Nvp9bHQ2z4Z3JJKO6E4x3uggSu+0SxytQBwJL9VA6Om44fdIDHEzkwlUaEQ6R+pn1t
	 iyWvamqIWo/JCgCue3Zq0vpoOGaLmW1GPhA2vB2SVCnYsyY0KNGvyEcW35JXyyg1atSIK
	 s5SV/qFDtsn/et/ikSc+krD5a3MsxNS5dPbRbo1mHSIup4b2i21Iti4eDnqheajU+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ORVH2upX9YrM+jpV/a/pBOfYH5Y/2vihG1GlJdzc73Q=;
	b=4xza5MCt/TyHMID6qASN+4k3O16vwnJziT9Sx2i4VU/K84/7qe0GoZIwynvGy+7p3eb6
	 bhUQg3Pa5cFzCFfvbu1Dv5zh5/1negDnFkJdbYkecm/CCZ3zQCqt4c/tK++hiWqwFbLNM
	 4V/X83eMVj4H83eLBNumRvspqET6rN2UC9t3smqGRXZesOqXa/8VQas8NJuKl/QwOcB3+
	 sZ3Sab3XU4XWEmUa2S39CpsQ5Ub3mo3xBZvQq34oytSBYxYsiGenhii17mWbUnYNgjc1+
	 RD0K59SQozpTIjM2lezHYvkF/d20SJ6RIDOeJbZybJaZRAbFyWGGoc6wMEzlbb49jRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PskaV/wi";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6D3606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6D3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PskaV/wi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11993138f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255222; x=1796860022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORVH2upX9YrM+jpV/a/pBOfYH5Y/2vihG1GlJdzc73Q=;
        b=PskaV/wiRohWj5VAO4h33GDfv80KFw0IS4w6NzkDp9RWIRvQVyyR3QKxpU4/ANhTj9
         n17iEBogs89Otd9sCsqEp4sipcdB+imyyQV+TYC5gehGp8YCG5fNgd9PeICTyDQK7lnQ
         RjtaZ26GztW52oJ4k8cX+XStl04f5HUh5mgZ1fwCgCyVuSDRz23IlncfrwwxXOF/SZHF
         gxIp1YM0ShyYH28NfOkoP4mk+8ECSVFpA8diLzp8xE7m4PBJon+saRgyjvMVMElN8y8J
         9ST1pR79smcbKh/qkjnDX7+tjdoDZTc5M1duLGiyOzRZKQEvSUBx/MKMOBLVOnaE0PeW
         XNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255222; x=1796860022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORVH2upX9YrM+jpV/a/pBOfYH5Y/2vihG1GlJdzc73Q=;
        b=0inF0LKXE5lSPBu/1kvM+PbXnBEMr+3T497Pgv6TcJetK6dDZAEdjj21sLZiFYxyb4
         dod1Q2E0rBNr4Ksi4YoKcWrmXcLJGz5cRIIYIBNZACvdxoLFyKe7kYAVJduIiDBtF5Iy
         OOOkBHa5kjBQ/qe3QI+d9SNF2UQL07F2vnQq9FZ2koKKPH9a5wI/dLMeISlag5uvyEkO
         aGbUBBYhufFaqUmaQHtiT4Tl/irO0s0TFpoP613NU+ZwdbotKdrAsuakam1W5rqTXprV
         uerPKOk/IGnreRxLDQ7bufIRwXilCUsSzg3/K+tmH1xUTZOvI06L09d3S80O/jAU1xrp
         BHWA==
X-Forwarded-Encrypted: i=1; AL+hErFpQ7YsgXTfNGzJNzVjtSYwW+a7I9SrfR/SlIXrocdQ44wEyb3ETPR3MsvLkBEjo/K+wc5tIFthDkThdmYX@vger.kernel.org
X-Gm-Message-State: APuU4Z+hiQQKTIGBAKOfnp15HkHbvdoaqdtJPy8budzK0Otwi7hbEe8J
	+3g4N3wb4VOTQopWpwXsaGN37WnPtCHedCxUZDS5vRf+tgUuHa+bI2Q=
X-Gm-Gg: AZFdTZcbR6UafZIMmmDLoH/EdqTECEsiRtcvigAvdz+BYUMEnRfbmmOkJ4V1ZZaVqYO
	LIp+5tcZ4HC+sj04P0yc3UCE+PLLj3428Eh0X+HbQVTm1q6RsOhn+DEK4Ju8kNvNKcaMOMtGzEq
	mKFC8Whx2rpD18HcIYkmvyiL5OT3KBxUOUVhpvHdEcFiD8Xp0au3LGVta5JKkuHP3+0SnTkydHQ
	BVJerfjAUdvNTCR4u7/RhQaGCbzKQXbg9PNXGtZrKWx6Bd/9KjfNgE08j6aZoDyUoL8LwIXZiEs
	qWbBT+kcXXaCBh8k4XEjKG/G//nzMvBYFnb091JD8TSWnAFNnqosQ0BiHoAa0LM0RF9a05dQiov
	r/AR5xLrkaq3bYdcCrCYEVw5sbJctVGEySUrPoOEYi8xxwszyBOoo6nn1iW2THc6MQebC5XNxrP
	pf2MCE3AafJoPOCJXWuan6I0+wt4JU3sJw1vx6uM7pTPsvuo9XYY2Gv44IFPNJvS6BBBpsxjLtt
	tiBwb3HzsCquHQlEjH73BpUxMgUGMIcJUyb5w8m0ZTmXkt13cc08f9tR3lqqnr2jf79PJIMLVsI
	dpRcHY/kEyUk7F62p3bM5YYqzSp6yqgQ/HFzDhsF+arnve00e4PwL1huxToKQTVEQTea3j6PJPw
	olzha1uw1+dHJB5U=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr937368995e9.10.1796255222318;
        Wed, 02 Dec 2026 15:47:02 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:02 -0800 (PST)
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
Subject: [PATCH v3 06/11] drm/msm/dp: track DP_SINK_COUNT capability and sync prev_sink_count
Date: Thu,  3 Dec 2026 00:46:35 +0100
Message-Id: <20261202234640.9379-7-gianfranco.mariotti94@gmail.com>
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

msm_dp_panel_read_link_caps() only checked DP_SINK_COUNT on branch
devices (without checking count < 0 for AUX errors or updating
panel->link->sink_count when non-zero), while
msm_dp_link_parse_sink_status_field() unconditionally read DP_SINK_COUNT
on every sink.

On non-branch SST sinks that do not implement DP_SINK_COUNT and return 0
at DPCD 0x200, sink_count stayed 0 or flipped between 1 and 0 on
subsequent IRQ_HPD requests, causing msm_dp_display_prepare_link() to
bail out with -ENOTCONN or msm_dp_link_process_ds_port_status_change()
to misclassify link maintenance pulses as DS_PORT_STATUS_CHANGED.

Query drm_dp_read_sink_count_cap() in msm_dp_panel_read_link_caps() and
record it in link->has_sink_count, default sinks without DP_SINK_COUNT
support to sink_count = 1, keep sink_count and prev_sink_count
synchronized via msm_dp_link_set_sink_count(), and clear both on unplug.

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
index 1b179596d796..dfa643380a8e 100644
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
@@ -477,6 +481,9 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	if (dp->link->sink_count == 0)
 		msm_dp_display_host_phy_exit(dp);
 
+	dp->link->has_sink_count = false;
+	msm_dp_link_set_sink_count(dp->link, 0);
+
 	/*
 	 * We don't need separate work for disconnect as
 	 * connect/attention interrupts are disabled
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index 34a91e194a12..b619707b8e3b 100644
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
@@ -1348,3 +1352,15 @@ struct msm_dp_link *msm_dp_link_get(struct device *dev, struct drm_dp_aux *aux)
 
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
index 76125e9c07e9..11be55ade0a8 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -72,6 +72,7 @@ struct msm_dp_link {
 	u32 test_response;
 
 	u8 sink_count;
+	bool has_sink_count;
 	struct msm_dp_link_test_video test_video;
 	struct msm_dp_link_test_audio test_audio;
 	struct msm_dp_link_phy_params phy_params;
@@ -112,6 +113,7 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 }
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
+void msm_dp_link_set_sink_count(struct msm_dp_link *msm_dp_link, u8 sink_count);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
 int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index e633afdf2b47..0f81aaa7e6db 100644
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
2.25.1

