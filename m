Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972219;
	b=kGdJpnGxv1ugf/B1dCF+EHMLayUBRcVeUXKQ5Y50YgT6N30ujaxALAWgbo6z25PYkQJ2
	 XijH5JVP1ACzF0nNn/7s9TyZM0NT/+Q7A9V7dWy/6U6j959hHVeAid4/UHzCL/xIKNPvz
	 KGNqvI43YqqBNvkJgHs4hac9HDfQNuV186Y0hnWfaODoVZSocTmOgKL1igFaacg+L4Y3V
	 abunDA9ulV9kNVl419IHlEqhuKkcM2KKpORgxkxZKY8sLyWF4VyO8ONo2NEW47CmuiKX3
	 nn9FjEatdRsQ0vJNa7pKToaDjjcFrFQ0Ac2+foq5+xsvbm5HEQlDoxcfDYqxy2oY3mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972219;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dD5ndxPq50bRmllA0eZqUdA7rHDRIQfjEe2c2VdiHLM=;
	b=POJW7ZInu6V+LoYH2GFyFQVLfNB1jr779LKP9YmtFFE0QUmA0pHoLgnMC2ZzShwXjE7e
	 Mf0haYOJrVuslqKVeTgyuSiYa5Z9XWxtLRKlB9l69NEcw/hWTf6Qvx5jmSvgw5Jbc1odl
	 wc7C10IGFwuj6n9GMumWXCXDRnueRkLqGymiTyMSmLkUnDqDh3Ztu/+TmrOBYF5PQ5N/b
	 zD4ZLHtb/Sop19zbiKRd7tUwOuakVgZkZsq9Mv5GzTd2bvKLqnSz4+K5vZY4YuNbEKGUO
	 GPHkzbhE9tpBBsKZqjXWZSoT+bIHMy1D90itKJePdeInmpvRPhL46sn5GNgMsoKpkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=ih0Ynti2;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF95D606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF95D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=ih0Ynti2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1796972217; x=1797231417;
	bh=dD5ndxPq50bRmllA0eZqUdA7rHDRIQfjEe2c2VdiHLM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ih0Ynti2LdMmpyNyK5fj03HXXoiHlEOHLFS2IVeC9MdXbaDgSAIIs2hSvXd3MiOjn
	 Y0+1zDjg6Ng5rkA1hCQk4huv2/K5esy+FB7TWYUJGd/tal64LS+hs+GFEHjEbQSRL4
	 q767ibnWmhbaBG00tjjWEOv3yPT6Ses8/tYFASlXOC8Uwdh/SR7knuQRod1K9CdbpE
	 zIdHjv7qzuuGObk4U43+KbYFzrTU4iMRaTQHKouudMTx4TgcviXlbd5jDvhWJI7hD1
	 mJKKANeoMiaHK0v70d/737lLyp0oF1cfHLu78tuwbTdQLucxnkjwIms+sJZdhwEAFN
	 ANexQ8n9OMebA==
X-Pm-Submission-Id: 4jm0jy4L3nz1DDqv
From: "Beat M. Liechti" <beat@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	"Beat M. Liechti" <beat@softbase.tech>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 2/2] drm/msm: drop the CTM modeset hack from msm_atomic_check()
Date: Fri, 11 Dec 2026 07:56:32 +0100
Message-ID: <20261211065643.14520-3-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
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

msm_atomic_check() forces a modeset, and sets allow_modeset on behalf
of userspace, whenever the CTM property of a CRTC is set or cleared.
This was added so that DPU could reserve DSPP blocks for the CTM.

DPU is the only msm display driver that exposes color management, and
dpu_crtc_check_mode_changed() now requires a modeset whenever DSPPs
become necessary, for both CTM and GAMMA_LUT. The generic check is
therefore redundant. It also forces needless modesets when the CTM is
cleared, or toggled while a GAMMA_LUT keeps the DSPPs reserved, and it
overrides the userspace decision about modesets.

Remove it, as the FIXME suggested. Commits that set the CTM on a CRTC
without CTM or GAMMA_LUT and without DRM_MODE_ATOMIC_ALLOW_MODESET now
fail with -EINVAL instead of silently becoming a modeset.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DP
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/msm_atomic.c | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index a8babf1db..7b480981b 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -185,22 +185,7 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 {
 	struct msm_drm_private *priv = dev->dev_private;
 	struct msm_kms *kms = priv->kms;
-	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
-	struct drm_crtc *crtc;
-	int i, ret = 0;
-
-	/*
-	 * FIXME: stop setting allow_modeset and move this check to the DPU
-	 * driver.
-	 */
-	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state,
-				      new_crtc_state, i) {
-		if ((old_crtc_state->ctm && !new_crtc_state->ctm) ||
-		    (!old_crtc_state->ctm && new_crtc_state->ctm)) {
-			new_crtc_state->mode_changed = true;
-			state->allow_modeset = true;
-		}
-	}
+	int ret = 0;
 
 	if (kms && kms->funcs && kms->funcs->check_mode_changed)
 		ret = kms->funcs->check_mode_changed(kms, state);
-- 
2.53.0

