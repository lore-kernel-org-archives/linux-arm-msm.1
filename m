Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241172;
	b=U91tI4nVcgv7/m19kk8UyNR5toA73V9SHCtXrQ8b/Qqb/Awj34ft6K/bxRm355hKbrHe
	 hZeJEyvyEjE2PBlnY9ouR5v6JHqBtUgNZgfOE+JQt7+WmIqk/BVx2BYW19aOj1G6FMDtT
	 ImzRE/kvjnVyUQjpjvv03roXo77lC49tj7WczMzmTYNHLZdsGw/w11CfV4RCRg+yFxALO
	 ksoMcTL1hPIr2UgDdT7PAtU6/BiRmaPqpHUE+Au3cWDQtTX9lfncI3pkb/XvjlbUy7Zt0
	 egza0XIjgJVQedafF+szosFhKLSUFPpw3DhvjbOD2DQwjqODLEXm8lw72nAiGra4/sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x1hbszyFBbEmpAUgWiZjBFCaO39AKzl0dyEyU1j8ja0=;
	b=IPn5+8EczJhK8hOqURtSDBqd0egljp3D90fIw/9dVp9TJGHcCab9gfsk2+gfyxV9Zo/B
	 YePDTJ2YYnxsaCh1i6cyIuc/dUs6AU++ag2lXuOvy3rFa7LYH1gdP9PueYhBJMaZpc+hI
	 ruE1mjmfktVoiFKEJJoKc+iwPFEgb8D9U7Gj6S12CeWa8pu2ZUjau945gv6tBnw/09LlW
	 8ICOstisFmVhkdsq6q8KrhXzV92+j+pJvJSf62JKltwAraNV5joS20NGXL67Tg+ond0Tc
	 YKoWvmILgHGann3yWQXjFEklH0yxsh/rPdOxJwf/zRcfuXkSfKddNasjD6i9X3aJwyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otVdz0J3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21FE606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otVdz0J3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797241172;
	b=TFo9EODkAurGOxQGinpZxs3O+9iuY2coY5ObdfPjs0CxJ4Akj1oTjPxqfUPTJmXIcj+B
	 6bpLXDjzfQ6ETEbgxxAYi5l26+wS08x0HrD/WE/Dc8D0m2WCEo9mvvCEKr9Iksv9pAXG9
	 DMo0+FI5FzLMVvGETx13DAAiFag/uzR95/b42RatKp1cLqDLplFKjKrWh7dzWcnr2Jbbv
	 qB0AMNulLXx6/64HDWLsRO1FMSRGFjOSOFBR4s7uit5Z98h7RgZXUfPAy2kuFejHpR4Bz
	 m4yecKYhMRTx7Rk+X5ZXDUyNsiE43PkZH7IAXMY66c6oKeevj4SI4CYGKgLmEM7UPtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797241172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x1hbszyFBbEmpAUgWiZjBFCaO39AKzl0dyEyU1j8ja0=;
	b=dY6PmfTspEkftXH9ZelMENJCOjVhi/C9taBpkhzqTGbckWJFzRAHtMLsknMTyMK7vZep
	 88nk0yioAlKoewLY+dAaV0A4HUkUFbVBVtIe2lWd3SKUhl1Tp/FDFgP14wFhLUy6paczp
	 EKsByyTAgP5am1JxuTCBr7+F9wdVrk7Z/0ZwzWujQuWSN8tFZF0hRw/Pl+O9klLI9MBnb
	 OtsPVHLeozD24TFE3PT0WCsGeqsEGzA8joK1gHFe+Di6aEUQ6UXgcb25Tr+la32RvHe4X
	 wssq5TOfqQpOAKdiJQUR4anLQ1YCGao0CowtJuyM2PFAtW2DepC8+8LdfLc7bx6CIvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC37C1F00936;
	Mon, 14 Dec 2026 09:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241172;
	bh=x1hbszyFBbEmpAUgWiZjBFCaO39AKzl0dyEyU1j8ja0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=otVdz0J3KhaN+oIcqA/6H7kmoXSdDS78G0Z1lTGhtLNzWnNsx+NE/1Nz/WWyUDXRK
	 Sy00e9V2RKJFjcUWfvFAarCMH1GitLgx1Qp8SzFdXrrCtBnJinq9SlQlX/dKT7TZrS
	 EEcBITR4FJzdJT3W0uJisQ1fABxG8baDHDNCY1HurBMxNKtThjdNVkhU+Cko6Hb1dy
	 SBZFIsrQX8Ulf+OfnHcYR3oHzAO7Ual9CmLHnyVzYYdNqskJ2eX2De3AXQdIvpOVIf
	 JawDs4Hy2XazLSsEam9Y2+vT/s3Lb3SQcVk9QjH4dZ/GfbkmaeYYl/72fFX0MQLxAL
	 rV+JPffFg0AKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D52A53A4D;
	Mon, 14 Dec 2026 09:39:31 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 10:39:31 +0100
Subject: [PATCH] drm/msm/mdp5: clear stale CTL layer staging on CRTC enable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-mdp5-ctl-clear-v1-1-d1732790854b@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7Rg6Fkm8imHRTkepwUqmSEwId
 7fV5Xv5/22QRaNkuDQbqKwxx1cqYA4N8OjSXTCGwkAtnQ0Zi97iM8wd8jIhT+IUXXvqQjBsiDy
 U36xyi59f8zr8Ob/9Q3ipobrwLgt6dYnHqtb+aFG5x+ph379Z+98PlQAAAA==
X-Change-ID: 20261214-b4-mdp5-ctl-clear-a035dd1c122b
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797241170; l=2442;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=/ystsr1Nd5dr/HHUFtceriBYARlImzfXo81iL/rH7nE=;
 b=LCDVMbBX4isIzxEC2g1iklGbOqYmXaA988nat0Hi4FFo5NX1RPOFsuFL/UU3uEMbofXuwjd3k
 o5mBC8mv8krD1aqpjExu38eZz9XTFhzt2CKQYmxvMiQD2dwrnAOINjX
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

When waking a video-mode CRTC from DPMS off, mdp5_encoder_enable()
starts the interface timing engine before drm_atomic_helper_commit_planes()
updates the SSPP source address and flushes the new framebuffer. If the
CTL layer staging registers still reference the previous SSPP whose
framebuffer IOVA was unpinned while blanked, Frame 0 triggers a burst of
SMMU context faults followed by an interface underrun (0x04000000).

Reset CTL layer staging to border-out in mdp5_crtc_atomic_enable() and
queue the LM/CTL flush bits so mdp5_encoder_enable() latches a clean
border frame before the timing engine begins scanning out, then let
mdp5_crtc_atomic_flush() re-stage the active planes with valid IOVAs.

Before this change, DPMS wake on motorola-montana (MSM8937, MDP5 v1.14)
produced qcom-iommu-ctx cb=21 faults and 0x04000000 underrun errors; with
this change, repeated DPMS On -> Off -> On cycles complete with zero SMMU
faults and zero underrun errors.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
index 1e1fff373..4d081167f 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
@@ -570,6 +570,23 @@ static void mdp5_crtc_atomic_enable(struct drm_crtc *crtc,
 
 	mdp5_crtc_mode_set_nofb(crtc);
 
+	/*
+	 * Clear stale CTL layer staging before the encoder enables video
+	 * timing so Frame 0 on DPMS wake scans out border color instead of
+	 * fetching from a previously unpinned framebuffer IOVA.
+	 */
+	if (mdp5_cstate->ctl && mdp5_cstate->pipeline.mixer) {
+		u32 flush_mask = mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.mixer->lm);
+
+		if (mdp5_cstate->pipeline.r_mixer)
+			flush_mask |= mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.r_mixer->lm);
+
+		mdp5_ctl_blend(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
+			       NULL, NULL, 0, MDP5_CTL_BLEND_OP_FLAG_BORDER_OUT);
+		mdp5_ctl_commit(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
+				flush_mask, false);
+	}
+
 	mdp_irq_register(&mdp5_kms->base, &mdp5_crtc->err);
 
 	if (mdp5_cstate->cmd_mode)

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261214-b4-mdp5-ctl-clear-a035dd1c122b

Best regards,
--  
Devon Openheim <devopenm@proton.me>


