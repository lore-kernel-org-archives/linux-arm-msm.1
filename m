Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255237;
	b=evZHRkA7T3u3eHFROvWRYL9pe8U0ZzAeKwaqE47+NmSOJQNXjzoeuhnknFf5P2WYXGMc
	 fL86cB7/kcBhuBY/wpB7uYI6ptk++Z9oLaPG2ElCMmPUpNfNVmhzKi/6A+7M6I3Q5Pv0S
	 ipZ4/aPkBgxtLcihu0Le86m2Tp/BLdTsX0tGPSS/gIAkL2bP/iqRhoTE8AXKmMRCC/2ov
	 ZPlYY6MZSAdW8gC5DjzxPwrmaGFvNnaZqPWJsxEcgvgZh84ojZjqvS5UhjyH/7qBbhwR6
	 JfHP6xIFO9/HBioiUhvJUNJybtKTZfDAa7eOBLsVdAMI7qkekx3PzWxXiXZvINBbtew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
	b=saV3Gg+7jFhZx3CVhJwfKEkJCx2xye+vkbFdjze0whA+zYFuFmspMpY6BqEudCkx9EC9
	 nFBXtjn7HUvlvs2CUI0I7mz1A+WHWIKsjq21wQZJQWVTSfzRZs+3jdLJ53rjb4krIetGR
	 8eJgEnlGXMTCBMj5Ex59DyVDE4K4qUuLgd+8uCvxtkfWcHz1+2BQVwH3z6BFU/zCdl6Fp
	 zd3dgL9hN7dNpkPSuYzgpTtTeQYyBxr8cT+OjLSrpauN/8gdv83jKwjfnU7xE7svU+S3j
	 TQHfIh1tXVD/BJNuGVsZleGoOOmbr98dPkjYgw9BQxIeOC/xFsB/kmbUhWmewSdUggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fu8CEOQN;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972C3606A681
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972C3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fu8CEOQN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so112855345e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255235; x=1796860035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
        b=Fu8CEOQNllErTwg3ql9SiJfGsDLXtn5Be76gPl9t6X8XKKXVbx/cwpqmObOQX0D2jd
         SeAIaRuNhfdtXjxAxZiMR/gbLBgfp6F/Tzb9DWoW0C3Xd51wOrchDjCXvvoUAiCt/Yae
         OIR+05FUZdR3R6UFHynUaxpkSgBwxhVHJZ1aoZN/VJhoxT1Nubqr2u/zC+q/EVwTstRa
         +wL+C9AG/nv0wo5bA0CfFqk1nmhNYjaP4MPG3h2rwL8XhoaSATV/IUUjEV7ivxGOinPP
         aCL8qMSUbO4RW1JhJB2fI5O5TG4hH9M7QlF79A4ZsYlkbxSrSBMrjZCR+YLSTMu9E123
         d4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255235; x=1796860035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
        b=0xP1mCf46R1TWBVHurhaRd//Zn6MD9PehvinrhHH0Wg2NvDce3MtIn70h/YWaOnCKG
         S33M4A5ENZljfPAb9aj0thkuQBholrL9dd3HssOWAm+9jHEu1oMSer7Wxt2NMxknfULm
         5KqBsgj7cwiC4BoUc8b2jYPby31/eNblbeqGVeMzvCXULUVNJDmhYGFV2khzTT0Ih/p+
         bQdoe4p44FBLuvolpaQX13+5xcUVZNk1t/Nf/ceQv0lv8w96BNMoE7DfzF2777NHi17Y
         8p+eW6T2HEcmcFr4pMlKKazLfpPno/8ZwCOJn398nheq+91dlnCC+Q2p8MQ7V9bSzAKG
         RZSw==
X-Forwarded-Encrypted: i=1; AL+hErEqH2g/XOQNZjPwuI7dGpLhMWnFQMPKKuk7r19fgMcQEIM4mdD0qS6UlBVQrJXBuG41FXMpfMg86Q3ryxRZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8VqEOO0KFDHzHMO8ZPkZfBC16ppd7r7xWro8GGBJLwncS057V4
	HFbJzKZAqdsmadurMnaHRhndg8DI0uhNCj2tNpXgCwH+eJX3xf5nTNA=
X-Gm-Gg: AZFdTZf5R6bDk2dazZIdpR8D0FHKOfxSwApvId4+0LonDognsB/OFqnhSiBwO9dOa2j
	z0w9CiUyE0HO1uOeFifDi3L9g1/FkWzm9tf4j4lXLancLEPv7y13n5AyhBrdDWWbBUjxJJS3WEm
	QHTFIZyj83+nYj8HrIHhWSErNlwPqeM1J1YKIGNRTXZ7IbFPS6VAgmKiRDVbJSn4EA4OhPtJTbi
	I2AIQ2g46dkkK+SNLentzymZYcYIPJ4fT3SDgJWTbeQHnDOB2hw1aZOtZM5ebTCXUkOYFPWM8J3
	k+mAByx009w1rzTSueVS3mFeqy44t0n+M3dwpHzYi76Cb/Rxbv6ysuOB6Ob45Ws1WwCAjIEPSEw
	0Mb/upo/w5ToS7zhdu/j94HAKaT341RteaNx2viSgRyWGSOEeIpIqr5nm0OMtkY2oscvn0Lhmft
	T6oVWIJSjbd8LlQLNn3q0zQvFTFpXdr+evk/AgFX/L+f+urIg6GecZIDDSgE4h/j9B5NrL+7GaR
	c4uT96bg4NgRHZeDbG4JpIoAHGBMr4lGCj6iOcHmDSb1p1wzOokMaRdli857zUqISdaHbgK7nB2
	JzeKci2aVg3VTms6nkEIGh5OwqUXa91MWAldgke7gsfY4jGmoNZe75AUl2oKCQUaKprsn/gZeT4
	IcKX8UXAdV9rDkMo=
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr881165925e9.12.1796255235018;
        Wed, 02 Dec 2026 15:47:15 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:14 -0800 (PST)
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
Subject: [PATCH v3 10/11] drm/msm/dp: guard internal HPD state checks when external HPD is used
Date: Thu,  3 Dec 2026 00:46:39 +0100
Message-Id: <20261202234640.9379-11-gianfranco.mariotti94@gmail.com>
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

When DisplayPort HPD is handled by a downstream bridge (such as USB
Type-C AltMode or display-connector with hpd-gpios, including behind a
QMP combo PHY drm_aux_bridge), msm_dp_bridge_hpd_enable() is never
called and REG_DP_DP_HPD_CTRL remains disabled. As a result,
msm_dp_aux_is_link_connected() unconditionally reads 0
(ISR_DISCONNECTED) even while a sink is physically connected:

- In msm_dp_ctrl_on_link(), failing DP_TRAINING_1 or DP_TRAINING_2
  immediately breaks out of the training loop instead of downshifting
  the link rate or lane count; in addition, the return value of
  drm_dp_dpcd_read_link_status() was unchecked, leaving link_status
  uninitialized on AUX errors.
- In msm_dp_display_process_hpd_high(), a failed EDID read falsely
  treats the link as unplugged and aborts with -ETIMEDOUT.
- In msm_dp_aux_transfer(), AUX timeouts skip msm_dp_aux_reset().

Track whether the controller's internal HPD block is enabled via
msm_dp_aux_is_hpd_enabled(), gate those internal HPD state checks on it
(also returning false immediately in msm_dp_display_is_dongle_plugged()
when internal HPD is enabled and reports ISR_DISCONNECTED), and check
drm_dp_dpcd_read_link_status() <= 0 in msm_dp_ctrl_on_link(). Keep the
!priv->plugged && !ret guard in msm_dp_bridge_detect() unconditional so
USB Type-C connectors using drm_aux_hpd_bridge stay disconnected until
AltMode mux and orientation setup notify HPD.

Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts at hpd_enable/disable")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 13 ++++++++++++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 14 ++++++++++----
 drivers/gpu/drm/msm/dp/dp_display.c |  7 ++++++-
 4 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 3825a2fb48e2..74a90d8de167 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -40,6 +40,7 @@ struct msm_dp_aux_private {
 	bool initted;
 	bool is_edp;
 	bool enable_xfers;
+	bool hpd_enabled;
 	u32 offset;
 	u32 segment;
 
@@ -412,7 +413,7 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 				phy_calibrate(aux->phy);
 		}
 		/* reset aux if link is in connected state */
-		if (msm_dp_aux_is_link_connected(msm_dp_aux))
+		if (!aux->hpd_enabled || msm_dp_aux_is_link_connected(msm_dp_aux))
 			msm_dp_aux_reset(aux);
 	} else {
 		aux->retry_cnt = 0;
@@ -606,6 +607,7 @@ void msm_dp_aux_hpd_enable(struct drm_dp_aux *msm_dp_aux)
 
 	/* Enable HPD */
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, DP_DP_HPD_CTRL_HPD_EN);
+	aux->hpd_enabled = true;
 }
 
 void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
@@ -614,6 +616,7 @@ void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
 	u32 reg;
 
+	aux->hpd_enabled = false;
 	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
 	reg &= ~DP_DP_HPD_REFTIMER_ENABLE;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
@@ -679,6 +682,14 @@ u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux)
 	return status;
 }
 
+bool msm_dp_aux_is_hpd_enabled(struct drm_dp_aux *msm_dp_aux)
+{
+	struct msm_dp_aux_private *aux =
+		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
+
+	return aux->hpd_enabled;
+}
+
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..d3cf281f159a 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -22,6 +22,7 @@ void msm_dp_aux_hpd_intr_enable(struct drm_dp_aux *msm_dp_aux);
 void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux);
+bool msm_dp_aux_is_hpd_enabled(struct drm_dp_aux *msm_dp_aux);
 
 struct phy;
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index ceff9a99147f..36fc9c6bd9f4 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2435,10 +2435,13 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			break;
 		} else if (training_step == DP_TRAINING_1) {
 			/* link train_1 failed */
-			if (!msm_dp_aux_is_link_connected(ctrl->aux))
+			if (msm_dp_aux_is_hpd_enabled(ctrl->aux) &&
+			    !msm_dp_aux_is_link_connected(ctrl->aux))
 				break;
 
-			drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+			if (drm_dp_dpcd_read_link_status(ctrl->aux,
+							 link_status) <= 0)
+				break;
 
 			rc = msm_dp_ctrl_link_rate_down_shift(ctrl);
 			if (rc < 0) { /* already in RBR = 1.6G */
@@ -2460,10 +2463,13 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			}
 		} else if (training_step == DP_TRAINING_2) {
 			/* link train_2 failed */
-			if (!msm_dp_aux_is_link_connected(ctrl->aux))
+			if (msm_dp_aux_is_hpd_enabled(ctrl->aux) &&
+			    !msm_dp_aux_is_link_connected(ctrl->aux))
 				break;
 
-			drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+			if (drm_dp_dpcd_read_link_status(ctrl->aux,
+							 link_status) <= 0)
+				break;
 
 			if (!drm_dp_clock_recovery_ok(link_status,
 					ctrl->link->link_params.num_lanes))
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index b83de4c3d234..b4ea61a88d68 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -294,7 +294,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 		if (connector->force != DRM_FORCE_OFF)
 			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux)) {
+		if (msm_dp_aux_is_hpd_enabled(dp->aux) &&
+		    !msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
 			goto end;
 		}
@@ -1693,6 +1694,10 @@ static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp,
 	if (!dp->plugged || !dp->link->has_sink_count)
 		return false;
 
+	if (msm_dp_aux_is_hpd_enabled(dp->aux) &&
+	    hpd_link_status == ISR_DISCONNECTED)
+		return false;
+
 	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
 		return true;
 
-- 
2.25.1

