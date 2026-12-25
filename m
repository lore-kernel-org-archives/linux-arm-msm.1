Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241119;
	b=i+W73nlxU5btAaVjkcolsJIgcB4XFWEdLp19yVOF0YLNR+m+K+1EwPn/is1Z0c1xdXCl
	 RyNxsIMYi+c5QFSbxBToXy+TJYuw1C8PR+xFK6I00ueICh1veVbwFk9pBLJkjkRmL6c7F
	 NXucfeFQNl/yPV/I1RyENnEZ0Ave6yHLqQRwWeIqJnW8SZOLZLpcoLFgdu2ww9AMNUShM
	 JhJXG1pLsEkBUv5IWY9+U3CfS0mtXOFEfVW2UQyFgmpHV3avXMAHG2oqUYfElXiBi2eiU
	 h3h3VepHuOmWxrn6m0ThdYtq25koAg7gfmXiX4K4t7Qse8ecb6PYooLSiJIaTBJ58SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
	b=WTby9PWmTwmCvGN+KEYL+pQZuHYXTab+f76XbPq4vFC2CLXlmo0QIs3owJxZh3ksxVwi
	 WgFEN74vk9l4yiN9rX9b1YLeMRKFNtGKxfl5RN24CpbCt70wgMKFbvUVaSe5DFbBKeeXb
	 kBGE+Q6Fhxj6hp4du0r2F3M1qmZtol1rpoZxyoehCIrHzgsfK8VuD1F5rA/+0ByQfSdTY
	 O5whXKWyi7Qk7sOKkNcwbD3HlfAX1FK4ifTYpdJs0Fa/9xMOhnXcMWEzPOy5x7hao8OiS
	 zshlclqrwmY2Qak6/ME+BNPBkvCC7wda+PLbDLPyO36mpkYCL6+IPpl/G2JFffpdnqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQ+aLyCc;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E81606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQ+aLyCc
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2342009f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241118; x=1798845918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
        b=kQ+aLyCcfwvViZ7T8/BTAxHqiv422upD9k2dcq0wrbGJOpV/VpjkJjbqCgmCtrF/2g
         TiSDBNYxSkoFKON7C/q/EnMGt1EbBPafxTgOkeEHRZ03jfCP+vzKz/0ngaHJOutUUYTi
         SV9WPCKfydlQ6Yk9Nqz+ak0XgHM3CU6sok43yFxl98BTDmNHeUQNRLMjuHzHXyNVMGsR
         QyxY5YW1buNrlSPW2ZfwzkJeIXtGfCVQxJWjp4uvXi060MXRs+kfe4koyD9j78jdePZ4
         i2q3fzMPzKeU2B828bpsSWtvwm4I3bt9cNd4uqePx1f8v/Ch5XBnfO8qXntBr+zlEZEe
         7xOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241118; x=1798845918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
        b=f6a3+h1m5sz5G7aObRxhUTzFl72qea7yRmLuNsKSqIsvt0ktqq/kfExmKGBIQrDdrV
         4EPkChYmUYrXURSTdeWU2Yv6AdZvcpn8G2s9QRvwbnWJ3Ml6TB2Cs5nCtjzpnjj94CcQ
         l74rZ7eSqcHu0+QniJiVhjyGDpQmIcPtZMSDy5FmJCBhkr1n2XXPFRxV/+CNy62fh8Ux
         95Sp6MqSBNQ1qeYlHYax+WrnNnJb2Ln0U34M7M7ViWk1t1kgVGOp/45N9O2zarl1emTY
         Fdr0mYTw6/FouI10S6shGfpnI43krNWF5xanI+gridZuDgt6ywzJicwB4ga+cnpHKfx6
         6YTw==
X-Forwarded-Encrypted: i=1; AL+hErGK3AAHi6+Otv67x8l64e2O0A4HRlvrWNXZWc3LcdAVze7C0PkSki6cVyrmEDgWrAXTdWrQJMZaF212rfuz@vger.kernel.org
X-Gm-Message-State: AB4q+uFP4+phTYKKQD+k0YCtZ+0ogTI1V2tEgImn6EcXnIk2P/NBHDWe
	VG3OKPVbGmT+E/h/QpWZ2VK9He4u69chW7eawmtUpD7HXjUWdYtTxw0=
X-Gm-Gg: AZFdTZd9z0bxN9hgJhe4HniQUPnKNQZA2sLsq2wCXGiE8FHf9U4t2DWvXd1GkYiL5CB
	KMyobUlginjU6rsWaOVWsYxsqrETeGqaS5vDJ75Ek3FQdvmQliR/dl+VOGFOa4AlESrmdjPhWH2
	ZcfmUHrE3qTpyD66Z4QNf0glauBeG/USqkTJ3zV47oRzJWIi2OASkRODg5prSCLo89ypEhFvAHq
	A5yDwe2YF3TLtRza0cvs0/edf1rdHWtrP59ThGk7UDfG5D5sahADupQa4lyJW8s/1YNp0CTK+ql
	bzQgoP9pbbA0F62B7mPBVuqzEOSvGeacpe803iHCb0NbxS4DmwrTqr9jX7IKc8NPUpvTtFwUt+1
	iKA7AFr4u7r3OlfqLQrG0k+cpGUsbSDTqqwAB0cM4QflCWLhBelybFsXbVugI3MiPkJWOjat6YK
	o3QiAfaQn4RHZiuSZhvOGWABAnkk8R6djHl1D8RfYpufpfaav1tNOUo0xGLcV19xLihcHD6QZpc
	EMF69M1CweZCFSUWCAtZplGb22Em5/duVeYX5kSWjjk8gyAZlLJmVQmaZiKEFra0YNox7/zJpJf
	etdLMiNY7GbBMHGpIVqyzaH8jOSPc6+Ls9SgUXYM0u0LlXIJaWMK+4mjZm+nasvT20PSxOLU66b
	+tzuW9AmkRhyuxzoqwD1wixeDA53Vp5pBuynj1pw=
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4effbcca405mr21697842f8f.43.1798241117842;
        Fri, 25 Dec 2026 15:25:17 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:16 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 3/5] drm/msm/dp: keep training pattern active until stream video is ready
Date: Sat, 26 Dec 2026 00:24:43 +0100
Message-ID: <20261225232445.23102-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

1. msm_dp_display_prepare_link() always passed force_link_train = true
   after msm_dp_ctrl_on_link(), causing msm_dp_ctrl_prepare_stream_on()
   to immediately train the link a second time. Drop force_link_train so
   msm_dp_ctrl_prepare_stream_on() only retrains when channel
   equalization is lost. Also check the return value of
   drm_dp_dpcd_read_link_status() in msm_dp_ctrl_channel_eq_ok() and
   unwind the link if msm_dp_ctrl_prepare_stream_on() fails.

2. msm_dp_ctrl_prepare_stream_on() cleared DP_TRAINING_PATTERN_SET
   ~45 ms before msm_dp_ctrl_on_stream() enabled the pixel clock and
   switched REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO. During that
   gap the sink descrambler is re-enabled while the controller still
   transmits unscrambled training symbols, causing SST monitors to lose
   symbol lock.

Track active DPRX training-pattern state in ctrl->dprx_train_active and
clear DP_TRAINING_PATTERN_SET in msm_dp_ctrl_on_stream() right before
switching to DP_STATE_CTRL_SEND_VIDEO on the first active stream, or in
msm_dp_ctrl_off_link() on early teardown.

Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 30 +++++++++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  3 +--
 drivers/gpu/drm/msm/dp/dp_display.c | 11 +++++++----
 3 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c67c174e66a5..dd28a26300b9 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -153,6 +153,7 @@ struct msm_dp_ctrl_private {
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
 	bool mst_mode;
+	bool dprx_train_active;
 };
 
 static inline u32 msm_dp_read_ahb(const struct msm_dp_ctrl_private *ctrl, u32 offset)
@@ -1617,10 +1618,12 @@ static bool msm_dp_ctrl_train_pattern_set(struct msm_dp_ctrl_private *ctrl,
 	if (pattern && pattern != DP_TRAINING_PATTERN_4)
 		buf |= DP_LINK_SCRAMBLING_DISABLE;
 
-	if (dp_phy == DP_PHY_DPRX)
+	if (dp_phy == DP_PHY_DPRX) {
 		reg = DP_TRAINING_PATTERN_SET;
-	else
+		ctrl->dprx_train_active = (pattern != DP_TRAINING_PATTERN_DISABLE);
+	} else {
 		reg = DP_TRAINING_PATTERN_SET_PHY_REPEATER(dp_phy);
+	}
 
 	ret = drm_dp_dpcd_writeb(ctrl->aux, reg, buf);
 	return ret == 1;
@@ -2548,7 +2551,8 @@ static bool msm_dp_ctrl_channel_eq_ok(struct msm_dp_ctrl_private *ctrl)
 	u8 link_status[DP_LINK_STATUS_SIZE];
 	int num_lanes = ctrl->link->link_params.num_lanes;
 
-	drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+	if (drm_dp_dpcd_read_link_status(ctrl->aux, link_status) < 0)
+		return false;
 
 	return drm_dp_channel_eq_ok(link_status, num_lanes);
 }
@@ -2867,8 +2871,7 @@ static void msm_dp_ctrl_mst_stream_setup(struct msm_dp_ctrl_private *ctrl,
 }
 
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
-				  struct msm_dp_panel *panel,
-				  bool force_link_train)
+				  struct msm_dp_panel *panel)
 {
 	int ret = 0;
 	struct msm_dp_ctrl_private *ctrl;
@@ -2893,11 +2896,11 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 		}
 	}
 
-	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
-		msm_dp_ctrl_link_retrain(ctrl, panel);
-
-	/* stop txing train pattern to end link training */
-	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+	if (!msm_dp_ctrl_channel_eq_ok(ctrl)) {
+		ret = msm_dp_ctrl_link_retrain(ctrl, panel);
+		if (ret && ctrl->dprx_train_active)
+			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+	}
 
 	return ret;
 }
@@ -2951,6 +2954,10 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_mst_stream_setup(ctrl, panel, slots);
 
+	/* stop txing train pattern to end link training */
+	if (ctrl->dprx_train_active)
+		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
@@ -2994,6 +3001,9 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 	phy = ctrl->phy;
 
+	if (ctrl->dprx_train_active)
+		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_ctrl_mainlink_disable(ctrl);
 	msm_dp_ctrl_mst_config(ctrl, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 9478f127c6d3..c3d09c18ebfd 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -21,8 +21,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
 			  bool mst_active, const struct msm_dp_mst_slot_info *slots);
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
-				  struct msm_dp_panel *panel,
-				  bool force_link_train);
+				  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_pixel_clk(struct msm_dp_ctrl *msm_dp_ctrl, enum msm_dp_stream_id stream_id);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 503808940aba..c04672e61dbf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -648,7 +648,6 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 {
 	struct msm_dp_display_private *dp;
 	int rc = 0;
-	bool force_link_train = false;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
@@ -669,7 +668,6 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 
 	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
-		force_link_train = true;
 
 		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 		if (rc) {
@@ -679,9 +677,14 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		}
 	}
 
-	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
-	if (rc)
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel);
+	if (rc) {
+		if (!msm_dp_display->active_stream_mask) {
+			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+			msm_dp_ctrl_reinit_phy(dp->ctrl);
+		}
 		goto err_pm_put;
+	}
 
 	msm_dp_display->link_ready = true;
 
-- 
2.50.1

