Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661440;
	b=iDBTCmVBvpYf37K1Vd1DwcfNRH9aDuuKfJD8PWZbamKVG641s2NpARdl07r4DUOvkhyu
	 0wSGx/Ps0V6LjIEF3pvqRBMGQxCQgCkzfFttSl654Nhd17eI/Pe1qe7nZiCpwNK5YuFyo
	 i3C744hEVBpCyY/QMG+p8wEqwYSytSdQbXYTZW1FkHPYe0usaZNE9Z/DhJkq4B9nH7ouh
	 eQJUNulLbF/qm3BNAUaBiTHxThyMwSLrdtUD9uPjE/H3PqlTjO9x5ZFTA0yplV+44F3xQ
	 Wyv9SHGarkaUNzac7JENPmOG0VMINRLqYJIXTgTNNAAOdiyd96Y+jL/nc+yJUPPSF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661440;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Z4DlQ7PX5NZmaFqV+Mc5PL5vW/DlO1YaI/LMJfHet7w=;
	b=NrOliPiAQ8a8eMyMTank7kNbjbgnvtAOX113jS4Uu1xrcIrPTr9F6q3ZVPtO2Nwx9hVb
	 o2vYybAbyGyMGhUzJ/7jpb5KmiLT4fKVZTdJQoiSPzG8+o5FMk9VlW19hKkD53u7a6kC8
	 qLEChjq81rQhM7X1MGqR9N4csSab70syYcLwKehVdBP/XZlQN06519UkFvT8dNCoeyzXX
	 CAhpMJYFxFfUS8Y4N9Y6u6WswNzSz3WSt1YAnKFb/TWDofqSotHzYGIDbk3AY1PNPtoKy
	 QMzRAcvdTJXX/zwmHo/NKNJvNkrEw0nzLfE1eFtaeKVQFxb0nC0Onaw/HsZZAEclkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrzV6hEP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87144606A324
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrzV6hEP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65541F00A11;
	Mon,  7 Dec 2026 16:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661440;
	bh=Z4DlQ7PX5NZmaFqV+Mc5PL5vW/DlO1YaI/LMJfHet7w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BrzV6hEPm8/AySUA5s6T/WWJUreEdYA7Tws29E49XkO7vX9j1Xm8p7xElMZBnkAS2
	 nG7MNFjewa8njToNvQSbbViWQvcdi0M00YCvJZwPyjnLgTBfzG8dvmQy6NhJENt+wm
	 MqAHM7Z1VIuCFto5YIuB4FO2g0eAz2GFDj6qO1e74AqAfh4aiA2bs2GdEh+gngu9uj
	 oW5gt4lP/KK6R+ML6dtDUXrrMLImtJf1S5yd8ITSnoBAGWnU4tCPFPIuns5z9/fUWx
	 Z2MqmDJ5HIMJuHbkQpQXwLdSQvaygLVohDV4POCFpF5cCOatVpXoFl8aq1R2qfmJtE
	 JvLPPi8YX261A==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:37:08 +0100
Subject: [PATCH 1/2] drm/msm/dp: clear flush mode before setting it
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
Message-Id: <20261207-topic-psr-v1-1-e6381af51d34@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661430; l=2228;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=OUpRuQ7LbwrS2uz5Dgwj1kuNuIUAWiec7k6htKuGqRk=;
 b=mpVLzzQqUq/B80c32iqCA6LEEgPJ5OBsR5Ms26+MevTYPmjpfEAMtOiDXp8vYSEn0vTzuWiFy
 pDz0HltTGtFCt9btf8zgWOVxrt+axSGNTmkBUzdOdlf1IeencmAiw3k
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

msm_dp_setup_peripheral_flush() ORs the selected flush mode into
REG_DP_MAINLINK_CTRL without clearing the FLUSH_MODE field first.

Clear the field before programming it, so each call sets exactly the
selected mode.

Fixes: 21497a463347 ("drm/msm/dp: enable SDP and SDE periph flush update")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 6 ++++--
 drivers/gpu/drm/msm/dp/dp_reg.h  | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 47647fdec9de..8f2cfc5b8b66 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -389,14 +389,16 @@ static void msm_dp_ctrl_mainlink_disable(struct msm_dp_ctrl_private *ctrl)
 static void msm_dp_setup_peripheral_flush(struct msm_dp_ctrl_private *ctrl)
 {
 	u32 mainlink_ctrl;
+	u32 val;
 
 	mainlink_ctrl = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
 
 	if (ctrl->hw_revision >= DP_HW_VERSION_1_2)
-		mainlink_ctrl |= DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE;
+		val = DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE;
 	else
-		mainlink_ctrl |= DP_MAINLINK_FLUSH_MODE_UPDATE_SDP;
+		val = DP_MAINLINK_FLUSH_MODE_UPDATE_SDP;
 
+	FIELD_MODIFY(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, &mainlink_ctrl, val);
 	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
 }
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 265da58e064c..bd26d5586dbb 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -125,8 +125,8 @@
 #define DP_MAINLINK_CTRL_RESET			(0x00000002)
 #define DP_MAINLINK_CTRL_SW_BYPASS_SCRAMBLER	(0x00000010)
 #define DP_MAINLINK_CTRL_FLUSH_MODE_MASK	GENMASK(24, 23)
-#define DP_MAINLINK_FLUSH_MODE_UPDATE_SDP	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 1)
-#define DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 3)
+#define DP_MAINLINK_FLUSH_MODE_UPDATE_SDP	(0x00000001)
+#define DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE	(0x00000003)
 #define DP_MAINLINK_FB_BOUNDARY_SEL		(0x02000000)
 
 #define REG_DP_STATE_CTRL			(0x00000004)

-- 
2.56.1

