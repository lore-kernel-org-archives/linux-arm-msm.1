Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255216;
	b=iJNZBudQlwlR+owIpMOj1cs0U7Tw2zhZj4UAVwQ1/4HN8EdCVA2wZsJDz/aOc1x9hF0P
	 kDPXmcXjTa0pAKBpHr9GmTWWOSXmLjwZzrkp6RhcpgRrgoG6InxxnBNsc+dpAoqop3vc/
	 SC5aX78Hrs5DUwhEw6B381zxy0eMfD6U9n5nPPdGABwc4oFj9K9lGGWw+9kQVqiKdttX6
	 U7YjMmU5fnoM1+IcZr9ap0dxVZN930x4rnEspQdBO2Dy4DkxJBVjToNh7P7D5c5PLt4Un
	 d1zz3uqC0jV5G2BMYVvVayyl6TiKtw3UxbNdHjoC0ssQRBhFT7O/PXbGVjzDK1qhE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
	b=yMmxTKHPPRiPUA3b7NqkfTXCLOYA373fcbC+9FWui4WE7106tlWdpOAV442ihUVBot1W
	 9HSw9vhx347d7uCIw37k6DttX08BXA5NSxs5iUA8VwsqWuWT2D7RWfkcbsCQGHrOpb0ZE
	 HNW1ow7bL/GO1VqbGL5k1bNbN6cryR1Xsl1kVsdcSDamx/CJVHFyp2W/Uj6v3Jpx0lD0U
	 h7me7XMVdiNkIDc+Pnt0g+fAGoMNHsUButbzwZO60skk3yMbA++5FMorwQi40BvQjU4To
	 Y9BK0lbNmH2FL22kGGFskKfijYSB9zftzwpaI9enxTXh+7c06Qhd5GqbmMxSkkDt2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHCxs8o5;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0601F606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0601F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHCxs8o5
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso82743f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255214; x=1796860014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
        b=tHCxs8o5SmjjuEzszIN0lZFmQ5QCxDTDStyd5aXMW3fRGmljaxoROmIyHH9PFpuWaa
         DNXOYBo8xU/SefPC89eiXGIEvgxmBVnx7WnRY1sFKOuShYPZrdxB1NJivVwK9GdwnDtk
         BJps8T6+ztlPzjk8F7mAMk5f51sPrGPPNraiNd4zFPueQcV9315Ghv3SGW9Jl3vjPwS7
         9u38Rjr09yAsO3ilW6/dJPH9+jjMHpK7ZN21DSywi5PSUP8CKkedJ3lVHY3eOmAV/+QO
         cobthWX1ZXjmQpZVaH8NgtFQC8MBJdMaOD3ZEDXOrwxb2CpR50hUTqJHOaBflU6nKgsQ
         n9AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255214; x=1796860014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
        b=QNMdKHdriSgA3CCc1tAuVXdOE8XTauAMKJdMzK9mbiHSKZL93x09QqcxQiZVPT+vZi
         EujI41PLq7ZowPf6MN4pVdkBzhdxl8KH6RJb7ORs/OmmPFWI2JtDpZIZka7cH5jHXx6+
         zjh/VTxKNciY1N2iwAsAE/TulHnuYiCrfpP/IDFaByDmOe/IY2XX3HPAjYStZA6wcb3c
         mF0k/VnF2jGfJ0zeIdxvq16g32yWZgxkwlh1CMb+PrcG8DLs6fF0RPR80LoY2ay3FdYY
         to3FkhPNUJn1sv7d1WIer1dDq++7jzyaVAeG823re1LO5xgIJDjMXBOIROC2SW+v+RU8
         tJuA==
X-Forwarded-Encrypted: i=1; AL+hErFluz8QdFTrkDaiwBouHfFmb5Ip/QiwGCDmnuYRz8H8fj9jURA/ydDh7yhTnvkWW8d8m1PWTt5VS654mAF3@vger.kernel.org
X-Gm-Message-State: APuU4Z/c/HBTSjzuUTuVouTvgH1FU7d7oklWu5Hc9FHpRQ75D8VDk+3b
	K69vQsV22qCFmblgf2AQBxJdVQU+JQpTjQUe0ZAgsL+6MtbL9DcCQIA=
X-Gm-Gg: AZFdTZclTeiT2f+a2lI5tOLEW+uppUBXTVTYWx2pHsWxFNEVZy+S3mojZV++WZuK+r6
	E+pIDcbW/3oR7yUtAih3ouGLHw+Gz1c14/h4u3YyfGiTV6KNfJdyU41589NTHkbwtAYs4OT6enT
	hb8pzmrVv+6f4rvbnl/BbZoKTjk9uLnVn4gcMq4vKzzZvlqFQgqHG1leHl1TCyZ3nsWidMAeEp+
	liMBaVFB/6C52zS5X/HrZEvtqrK6waaTUCh0JVttdXmlz45eQyDGyrmngvg6R0RXIfiaJNtAlQX
	LQA+28EgKYDh5XlHzNOLwI5LzUWBAXv7lrk8lsmYe4il1PeKYQbx3v4Xez7vHTe2S3bvyyJVjHF
	d4N/zZPydf+8GG0HNdakjquH17fmH5rVcc8gVWJv8zVVMJFAsfqIJKtKAFOHLmnxVOM7fu65eL1
	40vbUGLtWLphp3kzg9yCmz1aP/aokbuMCawZHgTe+1BUdBh3axeKwouTzn8DdS+AbeZuPWxf5fX
	Tre7hABtxDDXzp07yy4Ve2W81F0jJwjnAXZbHW2byTbZWcHcPRjLW63xc1OEaVId/uMLeLf+w3Y
	dQW/Vhw33gnKMOiHCqNl0k5yY/RCkJlINynB0HoHKfWH9/MNppS4DerqipqxZYacX4DxoqWpzc+
	+51ALvJP2Gb29fcE=
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id ffacd0b85a97d-4aba58de987mr84546771f8f.0.1796255214501;
        Wed, 02 Dec 2026 15:46:54 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:54 -0800 (PST)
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
Subject: [PATCH v3 03/11] drm/msm/dp: keep training pattern active until stream video is ready
Date: Thu,  3 Dec 2026 00:46:32 +0100
Message-Id: <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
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

Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
parts") introduced two regressions on DisplayPort re-plug:

1. msm_dp_display_prepare_link() called msm_dp_ctrl_on_link() on every
   prepare (even when power_on was already true) and unconditionally set
   force_link_train = true when !power_on, causing
   msm_dp_ctrl_prepare_stream_on() to immediately re-run link training a
   second time right after msm_dp_ctrl_on_link() succeeded. Only call
   msm_dp_ctrl_on_link() when !power_on, and pass force_link_train =
   false to msm_dp_ctrl_prepare_stream_on() so it only retrains if
   channel equalization was lost.

2. Splitting msm_dp_ctrl_on_stream() left
   msm_dp_ctrl_clear_training_pattern() in
   msm_dp_ctrl_prepare_stream_on(), clearing DP_TRAINING_PATTERN_SET
   (DPCD 0x102 = 0x00, which re-enables the sink descrambler) ~45 ms
   before msm_dp_ctrl_on_stream() enables the pixel clock, programs the
   TU, and switches REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO.
   During that window the DPTX remains in MR_LINK_TRAINING2 transmitting
   unscrambled TPS symbols, causing SST monitors to lose symbol lock.

Move msm_dp_ctrl_clear_training_pattern() back into
msm_dp_ctrl_on_stream() immediately before DP_STATE_CTRL_SEND_VIDEO.

Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  6 +++---
 drivers/gpu/drm/msm/dp/dp_display.c | 16 +++++++---------
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index b896196cf244..779f743f9418 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2616,9 +2616,6 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
 		msm_dp_ctrl_link_retrain(ctrl, panel);
 
-	/* stop txing train pattern to end link training */
-	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
-
 	return ret;
 }
 
@@ -2663,6 +2660,9 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_setup_tr_unit(ctrl, panel);
 
+	/* stop txing train pattern to end link training */
+	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bce641d7d893..b8373740275b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -632,7 +632,6 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 	int rc = 0;
-	bool force_link_train = false;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
@@ -650,17 +649,16 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	if (!msm_dp_display->power_on) {
 		msm_dp_display_host_phy_init(dp);
-		force_link_train = true;
-	}
 
-	rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
-	if (rc) {
-		DRM_ERROR("Failed link training (rc=%d)\n", rc);
-		// TODO: schedule drm_connector_set_link_status_property()
-		return rc;
+		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
+		if (rc) {
+			DRM_ERROR("Failed link training (rc=%d)\n", rc);
+			/* TODO: schedule drm_connector_set_link_status_property() */
+			return rc;
+		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
-- 
2.25.1

