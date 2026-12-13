Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198045;
	b=s7JE8fJjNEG/WgEAL26hdLsnrhhL69CHklvSPMxPgBtH6MVaPpzYVaLKsmu7FJmcwTkW
	 KPqNpjp8ZnzlpdOhTL5zMUK5WIEDNWplHvbwAtET8igWjNYRvPiAb1a36YpFDu7yWyT0V
	 yfeYg7E3tCgBnGUi9vtTHliZmomwdjR1AK+vKEoGV0DaMsx6rmdZZLN9ufNHgWX18QFHP
	 CbYKpJ68weA7MtlrAe32Nd232wWtP/9HIGkcFIz6u+J6azcu/A/SVz1MxlO4MXHqS43zJ
	 Ke5Ebzxx5Otw3fT9sS2DseM1nAvjqYZA5llWbndL2lpZTMKuLv6mtZvpZ6OP2d3zegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
	b=gUMlm0+oWOJ1NW5w2ifAywX1+G4v9HHRPjWQvbIArl5Rhxr5nnR7SSBSEcppcHp0nRvF
	 4djGyjP1BPOVCa9Uiz8KBGSioo3uh129dOOYxXd2tNDYdCf4NLszNmHaUPzoQPpp0bVTK
	 3TpCN7Q1i2TeOBa9/Hens6vlsAQ92j6dnAHOMuYhqEmrK5gF37Cxo1Cv7NwIGOZ2jO+V0
	 3Zno5dkAUiHezTgr9c4T6f8vHarN82URuVGvVpyNWys93jWgiAgC+/wSkVKoU7WnumAac
	 AD4mLrTHcY2hoPwQefsmDn97ddadhBMFsad3pI5rzsDi0jRKLBtm2J2l17Ubmgw6zzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icXGHHhS;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70657606A32D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70657606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icXGHHhS
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04bea9a93so24736845ad.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198045; x=1797802845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
        b=icXGHHhS5p7Xu85337WroSfbP/CPWlIHk1W+5+d8qYNkklRnpNIQTb9g5Y1rUFkbgZ
         EfOQ4AHjYj3waZF7n4Q3fK286/S0iwlYKvkA8V3bELou7NhPhJ4Vgmcm7mbACQHCwlAa
         po9m1ILmJfyP8XYrEg8JLxJxbNF1A3A0dydjbDRurnfOOrfw8MLCVKxbvIW0itoDy89L
         7/XxULesNyoblepmiKEqxtAqhH9OYDZTP1VH1mZnEkLRPZrsS3sQ7AffJd3otbyjXWfN
         h08lRyLGMccizLqpuyGAbDGMiIXoiP7VQo3xdEHAfCqndHA0Z7Dcb2TnQ3pVA1rH9MOY
         sjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198045; x=1797802845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
        b=EZCThgLYtSC6595WoK2rosMcJ+X65zCNpI9C0JXEWIi5H15425550FoOQp4TbyL6fp
         zOwbEgw1EsbwjfCcND/YA5OTHR+E550jPnWE4GKeh99/KmUWJWK8dzhqpKPLVQrmDnK3
         KxhTOyUIcCKv8e0dYJKMae9UBUB8xBKnm+90EI9zL4sfb11m8mqKSGqfX8PafpEye9MA
         B4dP8uVNLiJ8mSBARR7vtleSxALOc3In8JIkcb6zN49qexjlvy7hOTFfec5bkRLt6zZJ
         TuhWBv7leCTZNYjlDtv8OCJNouobjYmc0uvMQ5ezxhmGDMa7y5wMn1Q/KCnBglgOvQcl
         2jTw==
X-Forwarded-Encrypted: i=1; AL+hErGm62d2o9kylZ7O8QYqqE9zfaDseqCAMm4FxXN3q3g5iq8LZBKvq0fpBRzuUu5ZJd5/OMxBRuo+YHPmYueK@vger.kernel.org
X-Gm-Message-State: AB4q+uHa44WpGIeDkJF8emIOqBT8mO9XsLOzVRX2F2kWTsZx4hkqzUjf
	S6o5IXlLJgmQ1YgPQ8SseaWOBdkONjkGU22XNtfwImbKc8kSnU26Wf4=
X-Gm-Gg: AZFdTZcXDhhXsl6Ptg2MD2NuFF9ExEjtGq3IXCPBzdgisV+0SYHaw6XERrKQJ3tbtZe
	Kxd1SWH7CF00bpq7xmTSf98Cglcre88hSzm5O7MqRlls/aIUF/HSVXOdcJVvKaby50rsrIbrWhc
	PxPWt4YVpPqjLGIbRmNq2j2ziop2GXsNlBG//viq/OtNjZYRqpCx2GE4U2inBMLi/wff6QTXQ77
	hm5EsvdcxDut3lyifMJA17cV6I2HXkZ7gjhJKW4YryxiRvyCVg1NPHTEWIZN4uF7wt9h5OtKKHD
	9XQyhEaTCgSQ8Ic5WrMH4RXiTQ+gjxRbrpx5KT6qI2zy2uhfMc2Bf0vjeUxVFZUCiLmCVllXzgt
	rh/rRPSPtSv5lVbnyaZ+TVvpEYnRdr7NAHvuLfZarCiMVPXp8XeWmJWGNB1FKMeu0IlNNb5rQFJ
	ekKUq0Bslv3N/ZnHxObcrhQPDw2B3R3aTvZg4vOLvd2vpIqPVrgfObWaZvYqmWY7CRqK3Q4q5XE
	/94e/+3ejirgH2bGHKKsC8KnvCpdkxY2W+aWVqBxgHwoYLB+B3JEaZ6vaa7sYRoy6cIDQ9TFrep
	qX+eT7u2bLpbN/n75uxMR1ldnKF49Vru6qDBKB4CanS1O9wx/bOdn6uBcXuEWzjtRZbS
X-Received: by 2002:a17:902:d510:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f4a973bd5amr33368455ad.41.1797198044728;
        Sun, 13 Dec 2026 13:40:44 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm23245255ad.25.2026.12.13.13.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:43 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Nabige Aala <nabige.aala@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/msm/dpu: handle SSPPs handed over within one commit
Date: Sun, 13 Dec 2026 13:40:33 -0800
Message-ID: <20261213214033.1491655-3-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213214033.1491655-1-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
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

An atomic commit that updates two CRTCs can move an SSPP from one to the
other. The CRTCs are checked in index order. Each one releases all its
SSPPs and reserves them again, and dpu_rm_try_sspp() takes the first free
one, which can be one that an earlier CRTC has just given up. The commit
then programs it for the new CRTC and flushes both, while the old one
scans it out until its next vblank, so that both use it at once. There is
no earlier commit to wait for here.

Userspace does not have to move a plane for this, and could not: the core
rejects a plane that switches CRTCs directly. It is enough that the first
CRTC needs fewer SSPPs than before.

Avoid an SSPP that the old state assigns to another CRTC if there is
another free one of the same type. Do not go on to the next type for it.
That could use up the VIG SSPPs and fail the check for a plane that needs
one. SSPPs of one type only differ in features that the allocation does
not look at, so a commit that passed the check still does. The avoided
SSPP is now released by this commit, and later commits wait for that.

If only such SSPPs are left, order the flushes: let the old CRTC latch
its new configuration before flushing the new one. An SSPP only ever goes
to a CRTC with a higher index, and the CRTCs are flushed in index order,
so no CRTC waits for one that has not been flushed. The new CRTC gets its
update up to one frame of the old one later. Commits without such a
handover do not wait. A CRTC that is off is not waited for, its SSPPs are
idle by then.

In that last case the SSPP is programmed while the old CRTC still uses
it. That relies on the new settings taking effect with the flush. Those
that do not, like the VBIF limits, change up to one frame early.

Without virtual planes SSPPs are not assigned here and nothing changes.

On an ASUS Zenbook A16 (Glymur, 120 Hz eDP panel on the first CRTC, 60 Hz
DP monitor on the second), a test program turned off a cursor plane on
eDP and turned on another one on DP in one commit, 300 times. With only
the previous patch that gave 26 underruns on eDP. With enough planes in
use that no other DMA SSPP was free, it gave 34 on eDP and 11 on DP. With
this patch there were none in either case.

Link: https://lore.kernel.org/all/sashiko-outbox-243176@kernel.org/
Fixes: 774bcfb73176 ("drm/msm/dpu: add support for virtual planes")
Signed-off-by: Burke Cates <burke.cates@gmail.com>
---

This patch was written, changelog included, with an AI coding assistant
(Claude Code, Claude Opus 5.5).

Tested on v7.4-rc5 with out-of-tree Glymur patches, on one laptop and in
one boot.

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c |  2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h |  3 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c  | 59 +++++++++++++++---------
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c   | 30 ++++++++++--
 4 files changed, 67 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 845b9472917..d5d35495352 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1181,6 +1181,8 @@ static struct drm_crtc_state *dpu_crtc_duplicate_state(struct drm_crtc *crtc)
 	/* duplicate base helper */
 	__drm_atomic_helper_crtc_duplicate_state(crtc, &cstate->base);
 
+	cstate->sspp_donor_mask = 0;
+
 	return &cstate->base;
 }
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
index 6eaba5696e8..6cf6e1792f5 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
@@ -204,6 +204,7 @@ struct dpu_crtc {
  * @hw_ctls       : List of active ctl paths
  * @crc_source    : CRC source
  * @crc_frame_skip_count: Number of frames skipped before getting CRC
+ * @sspp_donor_mask: CRTCs that hand over an SSPP to this one in the same commit
  */
 struct dpu_crtc_state {
 	struct drm_crtc_state base;
@@ -225,6 +226,8 @@ struct dpu_crtc_state {
 
 	enum dpu_crtc_crc_source crc_source;
 	int crc_frame_skip_count;
+
+	u32 sspp_donor_mask;
 };
 
 #define to_dpu_crtc_state(x) \
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index ed22b0a5bd0..1cc33e72039 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -473,7 +473,10 @@ static int dpu_kms_check_mode_changed(struct msm_kms *kms, struct drm_atomic_com
 	return 0;
 }
 
-/* Record which commit releases an SSPP, for dpu_kms_prepare_commit(). */
+/*
+ * Record which commit releases an SSPP, and which CRTC hands one over to another
+ * within this commit.
+ */
 static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_commit *state)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -495,6 +498,7 @@ static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_co
 	for (i = 0; i < ARRAY_SIZE(new_global_state->sspp_to_crtc_id); i++) {
 		u32 old_id = old_global_state->sspp_to_crtc_id[i];
 		u32 new_id = new_global_state->sspp_to_crtc_id[i];
+		u32 donor_mask = 0;
 
 		if (old_id == new_id)
 			continue;
@@ -511,14 +515,17 @@ static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_co
 		/* Async commits signal hw_done too early, before the flush. */
 		state->legacy_cursor_update = false;
 
-		/* Handed over within this commit: no earlier one to wait for. */
-		if (new_id)
-			continue;
-
-		for_each_new_crtc_in_state(state, crtc, crtc_state, j)
-			if (crtc->base.id == old_id)
-				new_global_state->sspp_release_commit[i] =
-					drm_crtc_commit_get(crtc_state->commit);
+		/* CRTCs are checked in order, so the old owner comes first. */
+		for_each_new_crtc_in_state(state, crtc, crtc_state, j) {
+			if (crtc->base.id == old_id) {
+				donor_mask = drm_crtc_mask(crtc);
+				if (!new_id)
+					new_global_state->sspp_release_commit[i] =
+						drm_crtc_commit_get(crtc_state->commit);
+			} else if (crtc->base.id == new_id) {
+				to_dpu_crtc_state(crtc_state)->sspp_donor_mask |= donor_mask;
+			}
+		}
 	}
 
 	return 0;
@@ -571,20 +578,6 @@ static void dpu_kms_prepare_commit(struct msm_kms *kms, struct drm_atomic_commit
 	}
 }
 
-static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
-{
-	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
-	struct drm_crtc *crtc;
-
-	for_each_crtc_mask(dpu_kms->dev, crtc, crtc_mask) {
-		if (!crtc->state->active)
-			continue;
-
-		trace_dpu_kms_commit(DRMID(crtc));
-		dpu_crtc_commit_kickoff(crtc);
-	}
-}
-
 static void dpu_kms_complete_commit(struct msm_kms *kms, unsigned crtc_mask)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -648,6 +641,26 @@ static void dpu_kms_wait_flush(struct msm_kms *kms, unsigned crtc_mask)
 		dpu_kms_wait_for_commit_done(kms, crtc);
 }
 
+static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_crtc *crtc;
+
+	for_each_crtc_mask(dpu_kms->dev, crtc, crtc_mask) {
+		if (!crtc->state->active)
+			continue;
+
+		/*
+		 * Let CRTCs that hand over an SSPP to this one latch first. They
+		 * have a lower index, so they have been flushed already.
+		 */
+		dpu_kms_wait_flush(kms, to_dpu_crtc_state(crtc->state)->sspp_donor_mask);
+
+		trace_dpu_kms_commit(DRMID(crtc));
+		dpu_crtc_commit_kickoff(crtc);
+	}
+}
+
 static const char *dpu_vsync_sources[] = {
 	[DPU_VSYNC_SOURCE_GPIO_0] = "mdp_vsync_p",
 	[DPU_VSYNC_SOURCE_GPIO_1] = "mdp_vsync_s",
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
index 7e77d88f895..07a788b2073 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
@@ -791,9 +791,16 @@ static struct dpu_hw_sspp *dpu_rm_try_sspp(struct dpu_rm *rm,
 					   struct dpu_rm_sspp_requirements *reqs,
 					   unsigned int type)
 {
+	const struct dpu_global_state *old_global_state;
+	struct drm_private_state *old_priv_state;
 	uint32_t crtc_id = crtc->base.id;
 	struct dpu_hw_sspp *hw_sspp;
-	int i;
+	u32 old_crtc_id;
+	int i, found = -1;
+
+	old_priv_state = drm_atomic_get_old_private_obj_state(global_state->base.state,
+							      global_state->base.obj);
+	old_global_state = to_dpu_global_state(old_priv_state);
 
 	for (i = 0; i < ARRAY_SIZE(rm->hw_sspp); i++) {
 		if (!rm->hw_sspp[i])
@@ -820,12 +827,27 @@ static struct dpu_hw_sspp *dpu_rm_try_sspp(struct dpu_rm *rm,
 		if (reqs->rot90 && !(hw_sspp->cap->features & DPU_SSPP_INLINE_ROTATION))
 			continue;
 
-		global_state->sspp_to_crtc_id[i] = crtc_id;
+		/*
+		 * Another CRTC gives this up in the same commit, but still scans
+		 * it out. Take it only if no other SSPP of this type is free.
+		 */
+		old_crtc_id = old_global_state->sspp_to_crtc_id[i];
+		if (old_crtc_id && old_crtc_id != crtc_id) {
+			if (found < 0)
+				found = i;
+			continue;
+		}
 
-		return rm->hw_sspp[i];
+		found = i;
+		break;
 	}
 
-	return NULL;
+	if (found < 0)
+		return NULL;
+
+	global_state->sspp_to_crtc_id[found] = crtc_id;
+
+	return rm->hw_sspp[found];
 }
 
 /**
-- 
2.56.1

