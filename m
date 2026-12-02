Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255219;
	b=2e1zNvJtuKBxykODZk3I1JNwnQnVbu3toBkHv7XSCZHKXUNJTmMiEWuhZUiZ7ifbFNaz
	 KCNMC8JTOZLacpmT4nKo1ZkBdINYAg5Tx8lUqyCOKj95wWwjmGv/2BS9TORfm7QoCjyDm
	 FFVuWJg6LvhcTp+pdHoLJ2K5+qJgvKkb0jZfaEjSEdQKfAmFhceJ0LYHfGSjrRMOZSWTy
	 bOzMSfdEEA4J1iA+3bIADSEXrp3KEpS7i5FVF0p7zefv9G6CsMfLHxb+GrKiCflu0IK8r
	 QY/BCWR9/bTpPc+/lSNxKis6iTU7fVhHQfic1jQ9sjg4+NVdbEXKWlbYZIGS+g1DBgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
	b=WS1h07vT+ThKD1J10m+dM/80KqoLpxzEDARQoRzl3Q1RH3xtTTlm7XJVlzbDSTnklwAX
	 qSedH3/TdaxwrfrYs3csTXP/ykHxhp0eyUwPG+ymYrCI3OJYebBS4hgrsSM+vXPYZVL71
	 0NlWLsC0Z7+aS3WKidcSzDOeLJfO5Uz2uJ4fPX49oEzFnUitvRvXjvtNjRfWcXvHgIBFu
	 ScI7R8ZfPEkGCWkAO/1MMXqW2TWeV4/ylMakr99EDu1FWkkf1pZtVsLj0ioAMT1U45MRt
	 qLxayN03zqmRepH9zAlssoUHQltmn5abA7eNma1l1G79wewqyneg7bhgqWDoIqLcMVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdsjgIpt;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C97606A332
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C97606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdsjgIpt
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so7320601f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255217; x=1796860017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
        b=OdsjgIpt+dF9dnSkcmfcUIf+WIlogZ0URGf7zh/mWuISiHRCnrGdEzCb/u1xfu/BOs
         Wf3dgrY1rMTM0BUsA95uofnYyi+AmM45sVPpmIyRVdkKWzOyo2kIU0C8sivoB/kcXxvf
         YHTlJJ0oh57xZf/JJFFe9k60s/pyGSuPPYWofndVZNSF0JWdjtabCZN9csokQBDlLM6A
         Enw2aultFInAlzorn+n/EpEsaSc/R43UyM6rSu1QBdV1n6fJfFsCklFgbz5MLXvs0SK0
         RAyiJE0Dw9GR+zU2X+2/sODHW9uBpB303ZgBa536WWKO1AJrsIiHHUJWPzDMx/EyCA5D
         VFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255217; x=1796860017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
        b=mFk6IDA3zFOB7Qi5xEQG+oG7TQfE6W+qr+ZOQe7Jh5AJGtK3U0qQHqZNes0ig04Zgi
         SSF2oC2MI+31gEnIIBYYtHXVe/xU2YLdRwU6itnu7bQ7PE5gyYSW3ttUrbh4YWwQ7oQZ
         EG4BtjgWFBxbHM4i4kFPW8LaC+NibzK/2NJeXVPJpf4BIAjnV4Mh53kqnDIowsJid/nD
         LS9zhZx9EAuKlE0QrewdnJAjMVwxbvdcs0+Spvqyk5Hf2C5QakhF2nid+QVVbVIayQ1p
         F+2cCemSPiKcFNjYdf5kW9fgvdKrxKCtTrzSoaKnXryApXFwZbHMehVWQ7aZzmemzQnk
         Wawg==
X-Forwarded-Encrypted: i=1; AL+hErGSc/rhYuv5tl0vYJqhXGupCfnRvQfVzIrmkqTEM5Zn/aNt9epHBxEu6bHi+7uLcfVGCpuNOlZgOZqIngvN@vger.kernel.org
X-Gm-Message-State: APuU4Z+bT7/CC41mqUPkwNCfN4Z9Ve0DhLny3wFKW16L7xcMDwzknwGD
	ZF6MELzUZ4m1Xa4+xbKw7QHE9FFk+o4n1b3uzDjb6FVt/6G9njSe5xg=
X-Gm-Gg: AZFdTZf6M6LC3Nv02PAR1auP2mNlt05sN66lJiqePFr+jnJbXirsJVT69n7UN6Eryy1
	sDc1Ek6vZAJxiVF8jaEWjWgKd9HgB9i+MB40erzz9HIGOyRgLrrC1zwlm7nAywTNwiLGLXJ2bio
	vg/PlTxotf20z+h4diFocoaJm2N27zFT/di5uzekDKjz4ChDTK08SU4928hwUAFsswH8TYzML+v
	wSGeZy4OlPhO76VRlaJbD0h6cw7Q0P+hPICzsAsW/4S6l84xU3jQ1jTWq92wesOBsDA57GwIgmH
	jVwh1AEUskz9VuYXIgMsQI1ZNKWpyXpuyqWt1u8asv5KeSSpkiRO95WuIEtxay+Vuz5/fEXyMIU
	5MALEGaIF694JnvodWy9fUgXzxiJzdypkdy1d+xBImXK+S4d4nuXpuKmUw/vQDSiaOKRi3ttJrl
	VQGJkti0iu+hUB/o2+iKslBNybapJ9r3z5M6LfdsUWriseAOXGoAAt7tWGQ1Hw4r4vy25W7qcdK
	UP13POjm9tTdtflEOSsrGhA4j6/hVePTR3CJfsGA7wE8xCK5vp7v7IllCom6YdHUDdkPGAySXAE
	BWgnp2yr5GSo9PHyBAY2igtX3AbKXNhcm2GCHhVGiQs+op3vuq3fSmWc2PDZ4yXYwtDyPm7DQoW
	I3rC9Qb1Di1iWGpw=
X-Received: by 2002:a05:6000:184f:b0:4bf:4439:a67c with SMTP id ffacd0b85a97d-4bf4439a6b1mr36222900f8f.15.1796255217309;
        Wed, 02 Dec 2026 15:46:57 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:56 -0800 (PST)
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
Subject: [PATCH v3 04/11] drm/msm/dp: reinit video_comp and guard stream state on link maintenance
Date: Thu,  3 Dec 2026 00:46:33 +0100
Message-Id: <20261202234640.9379-5-gianfranco.mariotti94@gmail.com>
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

msm_dp_ctrl_link_maintenance() waits on ctrl->video_comp without
reinitializing it first, causing msm_dp_ctrl_wait4video_ready() to
consume a stale completion left over from initial stream bring-up.

In addition, if link maintenance runs while no video stream pixel clock
is active (for example in the window between msm_dp_display_prepare_link()
and msm_dp_ctrl_on_stream()):
- Driving DP_STATE_CTRL_PUSH_IDLE via msm_dp_ctrl_push_idle() without an
  active stream times out waiting for idle_comp.
- Clearing DP_TRAINING_PATTERN_SET while REG_DP_STATE_CTRL has not yet
  transitioned to DP_STATE_CTRL_SEND_VIDEO re-enables the sink
  descrambler against unscrambled TPS symbols, and waiting for video
  ready cannot succeed.

Guard msm_dp_ctrl_push_idle() on ctrl->stream_clks_on, reinitialize
ctrl->video_comp before retraining, and return early after
msm_dp_ctrl_setup_main_link() when the stream pixel clock is off so the
training pattern stays active until msm_dp_ctrl_on_stream() enables
video. Also disable the stream pixel clock in msm_dp_ctrl_on_stream()
if msm_dp_ctrl_wait4video_ready() fails so ctrl->stream_clks_on is not
left enabled while power_on remains false, and serialize
msm_dp_display_enable(), msm_dp_display_disable(), and
msm_dp_display_atomic_disable() under dp->plugged_lock so stream
bring-up and teardown cannot race concurrently with
msm_dp_ctrl_link_maintenance().

Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 11 ++++++++---
 drivers/gpu/drm/msm/dp/dp_display.c |  6 ++++++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 779f743f9418..12a889a563d7 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2089,13 +2089,16 @@ static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 	int ret = 0;
 	int training_step = DP_TRAINING_NONE;
 
-	msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+	if (ctrl->stream_clks_on[panel->stream_id])
+		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
 
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
 
+	reinit_completion(&ctrl->video_comp);
+
 	ret = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
-	if (ret)
+	if (ret || !ctrl->stream_clks_on[panel->stream_id])
 		goto end;
 
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
@@ -2666,8 +2669,10 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
-	if (ret)
+	if (ret) {
+		msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
 		return ret;
+	}
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index b8373740275b..d522b7d254b4 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -667,6 +667,8 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 	int rc = 0;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 	if (msm_dp_display->power_on) {
 		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
@@ -724,6 +726,8 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	if (!msm_dp_display->power_on)
 		return 0;
 
@@ -1504,6 +1508,8 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
+	guard(mutex)(&msm_dp_display->plugged_lock);
+
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
 	 * case - the mainlink was never brought up and ->power_on stayed false.
-- 
2.25.1

