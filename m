Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661444;
	b=cNyPlF3d6vWtShP0v0FMQ9rob+OgThynOxMo4WmZOQvBG2tRavPmXNOm7zrj+UGfIRAa
	 fXcsflEhMV37DhzYQtzlDoX7UwXYaLNomkgAk7EGbIGKDxax/Ixbw9pewz8uPLCt9nBSo
	 sf7e1ujVGvHd6YobfVgRicNwjmoPTkk/zAKyWdYoRgFrOV58yY88e5BCFC45tcV/aAjU0
	 rjfU2gtlte2gmbRJokr+gA5gKmFsj9zXnwgpYQcAlL2cVVottnr8N6gLwXJw+3b7HwbVZ
	 9USvtNR4DBZ2p05vyRbgHf21Ka1qhCq0CYsgowq3kOsZ5DIgkA9YpBieFu8tGtl+q0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661444;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UclJPwORYhLez+3Jz3XihzErSGb5gcv/1KSPxg66sBI=;
	b=KnChIV8w8Muku+480HaI0TRr2pUgN5nt8eLJuG14rCzkJPswGGW1yh3qXNoTQk7KDeXf
	 bf5J+V+4PQZaDtKGEFQGDAyjCMZXhCvFyUHYFalot9kDTgnE52KfCmAstv4EPJ9CjV/RU
	 lTvWGBE+7t+Lo7JJJo/M3ULVpKrH288uYU9lwnPMJHn5TnQT9wUVXuc8FDC8xsD8brKEP
	 WuqJQy3djshWUhvXnNJUEY5uRC4I61G192lw3p6RcHOJrrFl9nn8IRfWykLZf6EnFGvKs
	 RU75muvqVdLZubWYNc2sJAlivr4bizPtsIV+/c2KsiYvFU5Hh9xlRhdbBr7fWTxfugA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9iWdu7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C31B606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9iWdu7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F4C1F00A07;
	Mon,  7 Dec 2026 16:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661444;
	bh=UclJPwORYhLez+3Jz3XihzErSGb5gcv/1KSPxg66sBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g9iWdu7w9K+jc+xTKrlIBgggUaKq9QZIpgJ0ZpPTBILPWbQwxPMqSwNToDaWVMzfV
	 HpzCKTjMAYJ8sU+llCVWUF7k7xUV6ryJgg3IuDnaZx5QXJa3zGkKeJ9f54II+6kV+4
	 cQioakFZsZU977MwX0DIXMj3jUeImTOLkqLjxdK0JftsHMd7ngjjhY6tGIZ0PORfOL
	 O9+cVku9wqZo+Va5QrQJXWfQ/Yt5ojeWBhW1g0SRzfyaJec29yQuEnwesbyO1qzSwB
	 NecaO+TgyOEBk729WfdKhN1QzbX+h1wdjSeQmtptfGWPfvBJJju3Ykl1fOHFTZ9BRd
	 9FT2EQSm/yBXg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:37:09 +0100
Subject: [PATCH HACK 2/2] drm/msm/dp: use UPDATE_SDP flush mode when PSR is
 enabled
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-psr-v1-2-e6381af51d34@oss.qualcomm.com>
References: <20261207-topic-psr-v1-0-e6381af51d34@oss.qualcomm.com>
In-Reply-To: <20261207-topic-psr-v1-0-e6381af51d34@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Paloma Arellano <quic_parellan@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661430; l=1649;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=O7btDgAqk0SOG8McSTu8XG6hb9U4C8VOPTz9OGYZExI=;
 b=VnmJj413+0qV5r3Z0Dp1tWIDUSCw1ZEtXxc6FClUr2LjYgC8mFZtrMjVjQc7lH4NWRQJfyOpk
 NDeNgrxFhchAzse50KXsgF7WRFA3cwds6U3+rjwiBW8RZ5NlebX3txQ
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Commit 21497a463347 ("drm/msm/dp: enable SDP and SDE periph flush update")
switched DP >= v1.2 controllers to SDE peripheral flush mode. However, PSR
SDPs are still triggered via MMSS_DP_SDP_CFG3 (UPDATE_SDP), and no DPU
frame kickoff or peripheral flush runs during self-refresh entry. As a
result, the sink never sees the PSR enter SDP and stays in
DP_PSR_SINK_INACTIVE (0x0), leaving the panel black when the DPU stops.

Switch REG_DP_MAINLINK_CTRL back to DP_MAINLINK_FLUSH_MODE_UPDATE_SDP in
msm_dp_ctrl_config_psr() so PSR SDPs flush as expected.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
This makes PSR work on the SC8280XP X13s again
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8f2cfc5b8b66..df336d745de0 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1945,6 +1945,15 @@ void msm_dp_ctrl_config_psr(struct msm_dp_ctrl *msm_dp_ctrl,
 	cfg |= PSR1_SUPPORTED;
 	msm_dp_write_link(ctrl, REG_PSR_CONFIG, cfg);
 
+	/*
+	 * PSR SDPs are triggered via MMSS_DP_SDP_CFG3 (UPDATE_SDP) without a
+	 * DPU frame kickoff during self-refresh entry, so SDE peripheral flush
+	 * mode would leave them unflushed on DP >= v1.2.
+	 */
+	cfg = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	FIELD_MODIFY(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, &cfg, DP_MAINLINK_FLUSH_MODE_UPDATE_SDP);
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, cfg);
+
 	msm_dp_ctrl_config_psr_interrupt(ctrl);
 	msm_dp_ctrl_enable_sdp(ctrl);
 

-- 
2.56.1

