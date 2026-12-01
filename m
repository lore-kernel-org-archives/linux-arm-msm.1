Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146952;
	b=ZpEKs2auKfXAPDV6/grTt6RkEPKRj3VnxArvbCDVtxRZEgSOVzqWEi/40ye5OxDKIYi7
	 gkqm8jDP6OncK3jeJH5Wj+8tuUp2eKQ+MmomL693UwNU77CCPW5jhmhGZUvQ7pnUPycKj
	 UDprdiAlh1h8eFIFxebSlvRU4MZ02TY5q8Z/wLaeZwpo/d1vsC96D0BNmhrdvmNvkrdFH
	 L7xmfW84c7A/Z4YQemnWZ0fyAnY7kVRB04whjGQ2FH9MzFqOFTWK27xthf06EXllKgK3G
	 FH/dyEeH9lH5eM+6792J1A+cz1fUJ4hK5hTQQvazTex4JygMejNdLVHIR8nzGs71IQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
	b=34XyzVRxpyKK2IHdPSDOTOwSjoYccUYEWLmGhAV/ldg6UTkP6OLnRB9zCNZatNO5hAqQ
	 FrqPmwsJU85+ktWd+W94a0J/3oIIyId91FLmIYW+ZzQ3ZeoIH113pEqeT2QY7HDXtKc7B
	 G+gIYNYct3gINK71I3E184BD0Gi7bEBy4zGpwklv+9vhKbTTZOPYiT29ipWD5GSImZ+KP
	 l78vxvgazVNeRni8ZqjYj6gJZpV8N9xXZOAATNPX9dRMgTxjgzldwZHhrWh6Ki07QrEwW
	 0C2gh53IVQ81asMySreWGGKLrBm1dZvzso1CiRYNa8OplHiB7Ux0BXcZznsiJDyAZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISnivxH1;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9058B606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9058B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISnivxH1
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so12368715eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146952; x=1796751752; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
        b=ISnivxH1ESy1pN/A0S0bPN//SES1zGJ+DUVBy1Ddy11qq6fSDg6qc4hlWw8P4xEEZL
         aqCXx5jRsEaXszbJ84Jz3miPJgeaDufyV+lnwXvqnfB3otikz1K1ZcTnzLE13RYinID7
         /f5DhM1nZRPhWgAeQxCOVj6cndY2HRhMR1CbeNiFAWQl9lCu+du9sH2D2MyldMp349/V
         NUPheXDk/oJH1Vz9sP4ZyV4EHoCmuWUJE9jTqv8rwnyCGop4uYZJpHS++ZG2L/cKixVx
         zWupoItUfowjwrpE16iox5GeqPMPVcJKrgpPEf7TsqADLqvQX4zEkx5fW44q8Ln4C3XM
         hZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146952; x=1796751752;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
        b=terA7JFvIfUJGSTrcJ8CdFKywyjg+l31VMmwE8KH34J3M63aXB5xa9ykxwUxHGUxim
         c5D7AVbe8SYknFmaRRRs8zwzNzGWckzhbaK4qYziDJNNpQrHto6wKz/OlG1szRQCooqR
         LQcd08XlMW1vbAmtaJVWboQgEdQyYlzT8+h2si0j1M3onaJVH8K2H84A+4g4MvHwWgEl
         0v2sd70QnYFxrMjhGuITNSgT1ospuvhq78OEFtkoMAcXaNVziEoYymd/2qeirQfs4dQB
         EdbkpDKbWYPmMEjdXcTGDwTu8CekMmg8JD8DCaDBuSE7hpFZG3seQxsT0p13nRLs1JGC
         lXtA==
X-Forwarded-Encrypted: i=1; AL+hErED4jm3UIXInHRW9fywF3r5M4SqNUQxufvQhs+6BcX1Rw+uUDfjv2A+xxWsdtMaWkuO8NaC4BjyS755UI1+@vger.kernel.org
X-Gm-Message-State: APuU4Z+6IiyojtEJjxz1VxKpquWz3suNDAYPSTJ1mRu8VS0Sc1418oqH
	8aX3BiiPHm6+Dzl0OLUITHLdNFdO5JxSHW+lD1eCSvrhk5QuDoyuRk0L65ySp1id5aRiEc3eQrM
	1JxEBnkXE9g==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6018:b0:381:9593:9984
 with SMTP id 5a478bee46e88-3857151d6abmr34216667eec.37.1796146951228; Tue, 01
 Dec 2026 09:42:31 -0800 (PST)
Date: Tue,  1 Dec 2026 09:42:06 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201174206.1431879-1-irogers@google.com>
Subject: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead
 eDP check
From: Ian Rogers <irogers@google.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
parameter check for !dp || !mode_pclk_khz || !dp->connector.

Today neither check can trigger because drm_mode_validate_basic()
rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
dp->connector are initialized before mode validation. Keep the guard in
the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
instead of -EINVAL, and drop the unreachable check from the static
msm_edp_bridge_mode_valid() callback.

Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
helped analyze the callers and prepare the patch and commit message.
Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
DP/eDP hardware is not available.

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Return MODE_ERROR instead of MODE_BAD in msm_dp_display_mode_valid()
        to match the "invalid params" error (Guodong Xu).
      - Drop the dead if (!dp || !mode_pclk_khz || !dp->connector) check in
        the static msm_edp_bridge_mode_valid() callback and drop Fixes tags
        since the checks are currently unreachable (Guodong Xu).
    
    v1: https://lore.kernel.org/r/20261119171046.1536673-1-irogers@google.com

 drivers/gpu/drm/msm/dp/dp_display.c | 2 +-
 drivers/gpu/drm/msm/dp/dp_drm.c     | 5 -----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..e01a43b17ca3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -759,7 +759,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 
 	if (!dp || !mode_pclk_khz || !dp->connector) {
 		DRM_ERROR("invalid params\n");
-		return -EINVAL;
+		return MODE_ERROR;
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index c1e4147bfef1..c21e2bf4f22c 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -249,11 +249,6 @@ static enum drm_mode_status msm_edp_bridge_mode_valid(struct drm_bridge *bridge,
 
 	dp = to_dp_bridge(bridge)->msm_dp_display;
 
-	if (!dp || !mode_pclk_khz || !dp->connector) {
-		DRM_ERROR("invalid params\n");
-		return -EINVAL;
-	}
-
 	if (msm_dp_wide_bus_available(dp))
 		mode_pclk_khz /= 2;
 
-- 
2.56.1.839.g22a8290db9-goog

