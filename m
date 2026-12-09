Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818949;
	b=L3GXtojgYvQkSSoIl3zEg8qJLOvYjnCtJTwBP9brNrjZutYJ9QhqItj07EWrKdutdo80
	 GB7oFLnRqHNI7ObJmVMdZrLPB3VoS3bdX0jOFKIK2tsf/BcZIY6/ULZjFoQkWSTWg3ULV
	 JSFdjcCx5qYz8e0G6WbSkGSO1QS1SsqVrSwUcu8rBUZfM3tGJTUcQd97SWi7oK5o2vPl8
	 g7Gp45Od5JT+8S1q9v/RYKJmrtfaxBAAIxF++N1zFhsX5xHB70l7jR6c78C2Upidh2kYU
	 OdgrhzEgE8kaBkzrfV3APkE+roO2V8+BOCBovrUzu37xKeSlRM3mfHo2H9s83l0KJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
	b=TGnE2hN2uLVSQBkhAhWJhEGtsH9hNJHl1p4M+dgFE9FyV219em3Fi9wG9eK0OobCMuZL
	 Ip0qxKRi1m2dfuj+UfpmKWD38IIbd0CgwmlD4eu7OTnTzMvQmI8jBG6hNw9g/KwDnt4cw
	 cnnqx2bKrW5Za9SSitWqG52Kij84hAtL6LOXpnlfYFj8bKwosVuX7FO5XeZg69pzgKkkF
	 ySmQC+lNe1PVkHhi5A32n138O3v0owhpxoEh/XZ4+XIgHfSfpO0foPdtDz2ukMMe9G3TL
	 rzK5NW4lVdi0n/2tX5OXNgqcAOSuYzD1FckJ57lHCVRcGWVTluElttD5PhAsVFyC+Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KEYJuHT/";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17356606A33E
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17356606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEYJuHT/
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94961d90b79so66881385a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818948; x=1797423748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
        b=KEYJuHT/SrxfU8k77PQZNwEQUvAcc7AgmzjvE/7jYyflU4NKMmoJl6yq1nueksPd8t
         vHKdl0G3qUfhNQgsqvsUwuMvXJ6JgG7VmbzQBvmLUR/u5HYAj2BGPdanwUw6rb3d4CUo
         i6HQ3EBEglv6RiTKuEsOC/alMS3ey7krNukoJ0vBnzKq0wEd13/IFgFow0I/p/IPBKoq
         7WS1ZBgS2Tiit78OfVN0xPcM6lnIfCL5LpU/5XX8lKRESvxRUbxVDZJpVKLh1mAxoqRQ
         Xvs3imSh3KwFmj1CV/05NhImf+ZUdWdSdeYj2vskEk5gPvaeDWmS1Ahe/jNA9cTQFCT1
         S1MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818948; x=1797423748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
        b=1L1V99qNZCnjoAeXmzn24FupLkgHKoKqWvmsw3JEz/dvVUmV7RqqN3TpI0f+QKNfj9
         XiiZgFNCyK9agPo+Rhpmzqz3RMGVW9TdXnnptafxVDqYYBIxjeLNmu/2clUmbvJbwaOR
         kTUFaKlRq5f6+TYh3LYbKThiheb79crNxddRvEEKPbjG+m7Dad+kYDiGN/iZ2TOWW1t3
         GvUlq/R/oL7JHpRBKUAzHjbMGK9f5sqtoqWY1W3XyAEglGQJOY8Tl+tcJSILhHyuaplp
         /zVLtBO+LDW0Ww0VDOaHzuEU1nkrGBpOpfrQ2RiOmpFLxCSlgnD++IQDaIBYc0dT2OKq
         7Pgg==
X-Forwarded-Encrypted: i=1; AL+hErG4ur5tdVJ/cmyoDKQet+EsJqMi/g509K7ZzOSZp5aICq/ZpvyHbQ2RU7hgQcWaMcWnch5ikGpGh9eivJD7@vger.kernel.org
X-Gm-Message-State: APuU4Z8bwTpM5y9GL/2WuA0qbumWlODGLsPUHwNiL9LOvj42YpM3pxLr
	nHp/wOQYyTTshSL2YGcK84NwI3dTkHGb2qvtXx985jwJuFnkkb+udTcu
X-Gm-Gg: AZFdTZfCdTLdqQJWP2BDYLCKxea2x5F4/1mUBcv/sKSVVKjtSRUZqwKzK2pZMI7f8u7
	VAxvO8ZecDO4z3PWXuvmnU4LHPutwsFRHxkRPlc7Qe2p6hIwqtwQnir2wSX/e1ynSoIx/BIkc3V
	5XiLmsRhZZj+1FPADkEqUPOJyYqAau1ES3hw3yYU5d98EXnp8G+NNXDReHg8h+vB3ErDJBTuIjI
	CuzukLBoeq8zT7xyyX6lxVL8DHdhKEFJyvO+iODeEDeNi/I7EVW+3CqHo35ErY3VJWog/HzZkRu
	nVa8SRKXbO5ebUtwnx4rtEHVTikLQI0EBwdXRe0A3pAeXqnK66d0hMD2dyiPha2OYVT9p/2Zn3C
	0Y4lhxlSv4Wx8SmZSNyWTE0yBJUMnAoactq5mGXEGTDhr0+lHImFr5It/amExn8p0bFHiPMrgS+
	qKmp5YOVXV+wKV2YEwDECtccM+es11PP1QM91Rhv00C3L7wJpxFHj0bLeL8mWitVBpVOu8AfzrN
	el9aBWG6fj/1uk/g23tODNn3W+7lhcPp9H/OinFv/NTlHlYS/VcRJavXf3ufYAkqJP+0e5r7nit
	uz2qwRkmecAizGHVz1Cb7kgzfZTPGMjf03kRGLgJ1sGzxsJKAAXdQmSe23mwoAeCnhqi4B1wqPe
	zjT1/UffBFa4+DsjsMbpvf7bKU9Y2vSnbGDLXUamkPQ9FrQd9JnXb7g8cBIARAVWUeXXaNG5hJZ
	D62aHZrQgpLZcEnGL3UxOPqbk45+w/B/Lgxdm+PfPsjS0xrQPzwC6G6RjkEmMkzQyWgEQjQBQJE
	X0KskPHd5u9KCPObYoxKgakrmTYrBvyrYG3ekAw3S8DOA==
X-Received: by 2002:a05:620a:1a1f:b0:949:7fc8:c71a with SMTP id af79cd13be357-94ac2ccbe65mr419924985a.3.1796818947880;
        Wed, 09 Dec 2026 04:22:27 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:75fe:a534:bbc2:8c07])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442d3f5sm166606285a.21.2026.12.09.04.22.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:22:27 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/msm/dp: retry eDP link training when no fallback can carry the mode
Date: Wed,  9 Dec 2026 07:22:26 -0500
Message-ID: <20261209122226.85817-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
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

When link training fails, msm_dp_ctrl_on_link() lowers the link rate or
lane count and trains again, without checking that the reduced link can
still carry the current mode.

On the ASUS Zenbook A16, channel equalization at 4 lanes x HBR2 fails on
some DPMS wakes. The 2-lane retry trains but can't carry the 2880x1800
mode (17.03 Gbps needed, 8.64 Gbps available), so the panel stays dark
while userspace sees the output as on.

For eDP, check the reduced link against the current mode and its bpp,
with the formula from msm_dp_display_mode_valid(). Lower rates at this
lane count only lose bandwidth, and dropping lanes restores the maximum
rate, so if neither the reduced link nor half its lanes at the maximum
rate can carry the mode, no later fallback can. Then retry at the
previous parameters, if they can carry the mode, as i915 does for eDP.
Other fallbacks, and external DisplayPort, are unchanged.

Tested with 100 DPMS off/on cycles. Without this patch, channel
equalization failed on 6-7% of wakes and each failure left the panel
dark. With it, 13 of 107 link bring-ups needed a retry; all came up at
4 lanes x HBR2, 10 after one retry and 3 after two.

Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
Changes in v2:
- Spell the 8 as BITS_PER_BYTE and note the units (Konrad)
- Reword the comment, which wrongly said an eDP panel has one mode
  (Konrad)
- Retry the previous link only when it can carry the mode and no later
  fallback can, so eDP still falls back to fewer lanes when that fits
- New subject: v2 retries rather than refusing every short fallback
- Drop the panel->connector NULL check; msm_dp_modeset_init() sets it
- Debug message: report the parameters being kept
- Retested on a v7.3.6-based tree: 100 DPMS cycles, no dark wakes
- Link to v1: https://lore.kernel.org/all/20261115000021.78869-1-jesse.casco@gmail.com/

 drivers/gpu/drm/msm/dp/dp_ctrl.c | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index abd3dcd..f285e7a 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1587,6 +1587,16 @@ static int msm_dp_ctrl_link_rate_down_shift(struct msm_dp_ctrl_private *ctrl)
 	return ret;
 }
 
+static bool msm_dp_ctrl_link_fits_mode(struct msm_dp_panel *panel,
+				       unsigned long pixel_rate,
+				       unsigned int rate,
+				       unsigned int num_lanes)
+{
+	/* After 8b/10b, rate * num_lanes is the payload rate in kB/s */
+	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
+	       (u64)num_lanes * rate * BITS_PER_BYTE;
+}
+
 static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
 					    struct msm_dp_panel *panel)
 {
@@ -2383,6 +2393,10 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	struct msm_dp_ctrl_private *ctrl;
 	u32 rate;
 	int link_train_max_retries = 5;
+	bool is_edp = panel->connector->connector_type ==
+		      DRM_MODE_CONNECTOR_eDP;
+	struct msm_dp_link_info *params;
+	struct msm_dp_link_info prev_params;
 	u32 const phy_cts_pixel_clk_khz = 148500;
 	u8 link_status[DP_LINK_STATUS_SIZE];
 	unsigned int training_step;
@@ -2392,6 +2406,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 		return -EINVAL;
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+	params = &ctrl->link->link_params;
 
 	rate = panel->link_info.rate;
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
@@ -2420,6 +2435,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 		return rc;
 
 	while (--link_train_max_retries) {
+		prev_params = *params;
 		training_step = DP_TRAINING_NONE;
 		rc = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
 		if (rc == 0) {
@@ -2472,6 +2488,27 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
 		}
 
+		/*
+		 * A reduced link that can't carry the mode may still train, but
+		 * it leaves an eDP panel dark. Lower rates at this lane count
+		 * only lose bandwidth, and dropping lanes restores the maximum
+		 * rate, so if neither can carry the mode, retry the previous
+		 * link when it can.
+		 */
+		if (is_edp &&
+		    msm_dp_ctrl_link_fits_mode(panel, pixel_rate, prev_params.rate,
+					       prev_params.num_lanes) &&
+		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate, params->rate,
+						params->num_lanes) &&
+		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate,
+						panel->link_info.rate,
+						params->num_lanes / 2)) {
+			*params = prev_params;
+			drm_dbg_dp(ctrl->drm_dev,
+				   "no fallback can carry the mode, keeping rate=%u num_lanes=%u\n",
+				   params->rate, params->num_lanes);
+		}
+
 		rc = msm_dp_ctrl_reinitialize_mainlink(ctrl, panel);
 		if (rc) {
 			DRM_ERROR("Failed to reinitialize mainlink. rc=%d\n", rc);

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.56.0

