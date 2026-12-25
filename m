Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241116;
	b=BjbFBDgfXoSWtj/Wmo60aYBxK4YeGDlCyCfRij0hYJ2+fFHzeODreQ+NH530/ocS7F7Y
	 O5BRbAwZur4ww+w6yOV2qFb6u7JUV/w0fmYZYY2etunDQ9KBnYvo1xLC1eW4Ut4ij+5tZ
	 VzQjFwDAj9D+j0sJ3gSvT8okNwRYbNN8aVqhMXfA39iEfMJbINvQdMPPFaU8qjg7ulQ2W
	 CLYyT5IXsOHZSczzEXXD3QXihyzx2Hl9yWDiQbonR1dnQX2IaDS5W+OYWOxztOrXppvUw
	 JLgO+FgIHxCfMxlC9/VhehbQUaErZq/8/mOADyLPOVw2efYaScoGUbMh1O2Z4nX3N1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
	b=xsiGPV/e8DtVbsuaorwmlb1bJFVmZe0y2QJqm8k36agDaLwk6ZG8FAnYjG7aLN5rNZIy
	 Qo7bPPO6R6V7ZPFlDEzSCHUO8nKec304jy6TSq8JOg117EwQBNCwIn6j6pOiwWV8EjUlI
	 3YXohKqM5Clv7fgjlrhbF2/0R3Wmzyaul9a27mlIOQu6V8aXJMu5F4OiEB8YLgwd6H3rw
	 n6Any/TETGsLHqYKvohvqqCpaO8nCeZSGgihTtt4jtXrun9THBaygjuq3f7zPH2KLx0u+
	 AZYe/5eaz5gBdduITica+fkdM8rJSI+0WO7aKnA1xUlRxzrGoRUDKCEa/wC9CR96XnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaIqS4gH;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D62D606A33B
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D62D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaIqS4gH
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2550382f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241114; x=1798845914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
        b=kaIqS4gHq+Wiu2ET1wFRBTOuYLUbZxn2Bdq5s7tYjTrJ8JbtgKZiEa2gTF4ZeBLJRI
         bTrRpNqaIDTwuvVEftJiKw2EYQpaZpKfue/ULlVoA/YBsNbwazSNqopdfIJCX/VXkDMm
         fDkx4GeYt9f2PFmi2DuevZ6y1aPeMfTL6z7pWg4x4ow2t+ekKEzPjEGb0Q/T9oLLwkKC
         0A4SGWQAcpujmwc3p2d996AqVGi2o1iFbwZZO1qcvD63e5/Hir8aj5oZWkp+YHfQVKIT
         uAS5cziBjMdeB+W4pvDtpjxxwgu6XHdNk9sVB5Gkk8X8eEHgBC8RWEdR+3osvuh2i36S
         7diA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241114; x=1798845914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
        b=Rs34kFGVeOP5rNDtvVzYWn1ro3lfKh0tFmMYxa6VSPkmIOFuhBLWPLLhcCojMFD0Nf
         eTZdPx4jnLn+T5gmeQO2C27sPVSeFs9svC1qi/+cgxvAvoFMVQemwfJ4omIFA6Z7w+7S
         c39DgmddZPxx31g1xjt24TvTgEanEUoyYIbaO/vz4xmWw8kG2/XMxnf2b5YNZPUkaMsc
         NV2rvHG5LXJE5Rl4wpNGqTQ8Fa7boQfWTfjUuIDS6pbsSkHjvNd/2VZC/yl5cbNA0wbW
         rNLy9cL0RoiXilDCkBZMQ9vlJWRgdseiL9JRFp6a0opiSNl+aAunLLNtgU3aNn671yZV
         Xvlw==
X-Forwarded-Encrypted: i=1; AL+hErH/tL4w8TCQ57zCYiDpx5d4a1Sc7z9iueuU79HyU/q2KFVrDxgatK3Y8Hya6lQTvMhQZQKYmt22LfUzxrP4@vger.kernel.org
X-Gm-Message-State: AB4q+uEhg4Fe00QJLL4MfroyyYPikIjYeEjpH1+UbH/BEoAyoKeaseiz
	F4eEn4BwYhTQJS6nvuD7SSSl9iiA57o0Xcpy3+eVJdD53sSuajOD50I=
X-Gm-Gg: AZFdTZf3YI/fpEpDTNSX+4pX6gGHpHfIR3v6CylQ9iWL+VM+2kv7jt5b42k8+XxHNr+
	ps8Krdd9ZAq2lVqm/NaID/YYeo4r+urMjBSbvUTFHDeK3lb+JtPUAbbJ8kt77m4P2DvRvU3feeW
	O1izDLMBhVbRUibpwqNbWBJlsMa7872oLw2L/D/RtKB6kdDziGSPm/Yvtx8DDt9dBewW7MK9q0m
	wZJ6zBaWpwiyDGk+CpCxHA5/nrIqJJdqOprXCAvY7bx0nwOIvV+1hr2F76BwnaY6icOKfubiq8R
	dzDGWdbULuooH5r6IRPoXfAXwz/VkEDYgYx5bSqLl7eoK2fiJ6xsp9LQ4F4yugQuDtswSpUU1RI
	0wgKEUa04rB5t9B+AWs+XmJafyMibq9yidZG3l7b9H3ePpg/RhaQi+ZAVrHZ2twhq8sHFE5OsN7
	EFOFqHinAh3CYmWApGSXyFDk2TSmytZvsp+pnstvCqos5siU5a6uHIjSFq3zYEyf7cy2HLJOHpZ
	QXnNe/N/h+1uW3M6QbVavt4hMzJ1ODt09eZsydOladvPoYoHPz/w6tuaDOqSrA78YdYjQCZSDGX
	cHdf25MzR7D1GGd0gbbWsYdR6wtkvPH1Nr4kZ61lA2wvqFA7K6qZPpgYE6TQG10VaZtkj94APyQ
	ujgBUNGpf4x6Zn3F93A==
X-Received: by 2002:a05:6000:98b:b0:4f1:4496:b25d with SMTP id ffacd0b85a97d-4f14496b334mr15075242f8f.2.1798241114449;
        Fri, 25 Dec 2026 15:25:14 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:14 -0800 (PST)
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
Subject: [PATCH v4 2/5] drm/msm/dp: reset cached link_info before reading DPCD capabilities
Date: Sat, 26 Dec 2026 00:24:42 +0100
Message-ID: <20261225232445.23102-3-gianfranco.mariotti94@gmail.com>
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

Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
rates table") guarded the drm_dp_max_link_rate() fallback in
msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
SUPPORTED_LINK_RATES entries take precedence when present.

However, link_info is not cleared across hotplug cycles. Once a monitor
has been connected and link_info->rate is non-zero, unplugging it and
connecting a different DisplayPort sink skips the fallback and reuses
stale rate, use_rate_set, and capability flags from the previous sink.

Zero out link_info before parsing DPCD capabilities.

Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index bc7bad5ca3b1..fb494efa7c7f 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	msm_dp_panel->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
 	link_info = &msm_dp_panel->link_info;
+	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
 	major = (link_info->revision >> 4) & 0x0f;
 	minor = link_info->revision & 0x0f;
-- 
2.50.1

