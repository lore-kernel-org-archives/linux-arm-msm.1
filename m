Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255211;
	b=rw2B4ZK8WPxIsUgnHsR42dgR0/2K7xhF6vnquvRR3If0fYaNVo+DnYHRHCR89QGftzZI
	 FQ79zmRFQ4P0TH67pwSA2qVxHl0DEOBn3O4JwTayvpqXgKovt5ONqK6b2Jr+adGqlcefU
	 BpNvfh+Mfa+f1xo3vay7OdNXVthri3NKiGQtj4a95SBbR5sMD9SqcTPsIL89tXvebbPcR
	 9FHSQqRNWnd3c4Ly0VZq7gaiExO+JeflYmv++uYUttFJLJOaiggF5IhTqOC591zN77KNM
	 JHRWJzWrJHMlV3oPtJhSacMYxfQFBIHLSXznHXZWFiCQrmJcu1Mc6yBq1OlZn1sprzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
	b=yaGbdQKhheLxkdIm8i1I91OogHLmWvBeoUNdVyjPiRmjjt0qMwNgRF9u2ESqsDOiAdct
	 Q2gzZdb+TsaXT3a8h6bMxKJVrL0kA97Z2gu/eHHlqKseLxe+ObAqtDUQKgDLIO0E8kuzT
	 Gtm6FoVL9xUbY2Kea6cMY3lWUWrYE/bh0eXLEdgAElJLtzcPg110JsNTDVUpoc821ZyMo
	 1vW9JjBGZtX9YCXlyD7U+2yoDEXhWKcCNJLzdZ2ISODs45xn2IIc08/+mVPJernx8l0IN
	 9RcUN+KOGIxCX8iMqclaHgMsmmOcYy2SCvXlUD49I4TBjz4qKFvrtzpNWauupFSlHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5NrQdX+;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C5D606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C5D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5NrQdX+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12225068f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255209; x=1796860009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
        b=l5NrQdX+eXo8xEJ58zl2opJ3gP2tKA0pcfdfS1IKhr6GhKK1fuVGEAYDTM7hTIqtom
         nMUgJpodgX/uqJjsJq8ECRl+5riqEhUJwbBSHAe+Viy4d5mN7Js8s0bTGI13AM72T82k
         9UJvO3C1dmKO4IzRkiMEBdivOeWo2IAXofoCox5W2fQLoTQm9sia3h6w4UE66V3l4TEv
         oAshyudSRRFkq/slgrLA+X6M/kbwypzQpECkqXhojO5BVZ8RStwyLG7ybFB/6OOVxLmj
         piQBoBjI6e6Utc7f+DCV1uJ89p9CMJ1Cy61RapCP7skxCDtnUDOdxFsd72Z+p/g0f298
         AXQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255209; x=1796860009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
        b=qfUwD58HcSz8hLzpnIguspLen9LgHYC0Sx2AtiaRoi6JQsQ0ipb8J98EvtWeDa4cB/
         qKQxah8g3yavfix3iB5p0OIFy8WjPLWZqqoaqWSRg7Iyou+V59+7rHJF8Y3pl38IjzUZ
         5cGHNh/BMLyuRQKo1xym6xC0lWSTH0AMYTy9a9ZVqndQxUprPzsT2o6+8Tq+Z/CJnAGq
         Snn8IkWOoezeU58YCs1GydsGkifQkuXiFyDBwu8F1q9iaOvF41A3aruYR4NNQ+9MD2Hr
         DyCeFhGB683nq5I7mlD1EJPtzJogT/MIH69oHIMpIKj0n5szf8DRQkg+iUCwGh2XO9xJ
         UDIA==
X-Forwarded-Encrypted: i=1; AL+hErEUbwEIor6w7JXdvf2vU7bBrf2DLGxndl2h/rX6ICkNVbzgkJDo/r+5H5aFyjsIIjN7pxRSAPS46hn5WsPC@vger.kernel.org
X-Gm-Message-State: APuU4Z8RubrlHEY8xQUwOs/uO6KZY9+17HA1U7+zIplVRoY9JGVaPPYX
	oNBUq/D4YNzKFlV580qTpFhxQza9z5iiSPRhs7btSss1Ti9HTauefwE=
X-Gm-Gg: AZFdTZdK9GKXYjyjDelOop+mdYRBYHT2++gklvA1PQkX4nG3kGfs0Y+tnNun8pmHP5G
	rm8IdAtI3JHdWwRXFpbnOHvMZb3vDjQr+jFuBdLkmHp/XDRkl2V/dlFq5QKx6sPPbGr0/+ZxBMG
	bGd9FYKTTADIqT9v44aT+32LoeDBSbbhXC4AezF/k7FsRmIvX9yQc9vCExzqxzTMNzc5Ur8Dn4K
	tq6DtWzFKkJIUNp4m24LQMX8JXekRSS6GI7S3LSjKPsT35faY92XWqLksYfbTtplpY1+xE0/fHo
	pioOfYC5dGqtlR7DkQI2a9XPhpunbWdouDlq/Qz6I+WF9bXWUuxdzg5yagyjEGx9grcwGf0VqaJ
	2AfxBqWGkPK3Ldof10aQ8hYxaVdsw0goDRJyVh2XpYeK9zzp7OY5iE1VGLL15CTgqqPOBTaxdgu
	L+KUXFPtMkn0yYYcGq34lHoA4WsuTutGJqeuLm+CAgYM4J9e2Mi/hB+i/zt+rZnNVD3vzJv39Vi
	tBpGgCrEHNkDkg7BHRwd2ZdjES8t/Bi248u9/cDxUg7kbioKHugMiVrIetCzWaXm+UB5r9OqEnZ
	fM2WGHPcWzLmY0dx0CThnD7gAiLB4ZuRNloiMsiehm5nfSI5o2D3vpIs+yadQu+8V3exEhnUcUU
	g3uCmG3HhDbIU6qA=
X-Received: by 2002:a05:6000:4705:b0:48f:c4fb:6bb6 with SMTP id ffacd0b85a97d-4abb400bb83mr79936222f8f.12.1796255209357;
        Wed, 02 Dec 2026 15:46:49 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:49 -0800 (PST)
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
Subject: [PATCH v3 01/11] drm/msm/dp: configure voltage swing and pre-emphasis for all active lanes
Date: Thu,  3 Dec 2026 00:46:30 +0100
Message-Id: <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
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

msm_dp_ctrl_set_vx_px() only populated voltage[0] and pre[0] in struct
phy_configure_opts_dp and relied on phy_opts->dp.lanes and
phy_opts->dp.link_rate remaining unchanged since
msm_dp_ctrl_enable_mainlink_clocks(), which leaves them stale if link
parameters change during link maintenance (e.g. DP_TEST_LINK_TRAINING).

Populate phy_opts->dp.lanes and phy_opts->dp.link_rate from the active
link parameters and program voltage swing and pre-emphasis across all
active lanes to match the generic PHY DP configuration contract.

Fixes: 937f941ca06f ("drm/msm/dp: Use qmp phy for DP PLL and PHY")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index abd3dcdad03c..b896196cf244 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1374,13 +1374,18 @@ static int msm_dp_ctrl_wait4video_ready(struct msm_dp_ctrl_private *ctrl)
 }
 
 static int msm_dp_ctrl_set_vx_px(struct msm_dp_ctrl_private *ctrl,
-			     u8 v_level, u8 p_level)
+				 u8 v_level, u8 p_level)
 {
 	union phy_configure_opts *phy_opts = &ctrl->phy_opts;
+	int i;
+
+	phy_opts->dp.lanes = ctrl->link->link_params.num_lanes;
+	phy_opts->dp.link_rate = ctrl->link->link_params.rate / 100;
 
-	/* TODO: Update for all lanes instead of just first one */
-	phy_opts->dp.voltage[0] = v_level;
-	phy_opts->dp.pre[0] = p_level;
+	for (i = 0; i < phy_opts->dp.lanes; i++) {
+		phy_opts->dp.voltage[i] = v_level;
+		phy_opts->dp.pre[i] = p_level;
+	}
 	phy_opts->dp.set_voltages = 1;
 	phy_configure(ctrl->phy, phy_opts);
 	phy_opts->dp.set_voltages = 0;
-- 
2.25.1

