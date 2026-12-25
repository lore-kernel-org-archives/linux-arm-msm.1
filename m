Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241500;
	b=FuepB76/lsXfa3kzEjhLJvncsZhyIMYWIDgheVa8rs0h0Tqxk+azzkJgsg1LVg/4LFUz
	 zxjzsyOMDepRuRLnuk1nKiU6Fec6JTtIAwr/rs3Zj9LgvxPRS0jnyzm3big9xsyAumP/1
	 d+iGkTQZBJyOxPxKotGtiSedMwrwvOwOpBDOTdERSEVSYoN/NWgDYlhyZDmYz/6ATVWQR
	 TSXkeOWwCYjz4TW7RM1usv8lCUr1W/vusCD22Dt8OXj5579PwrKH5lSqjxErPdbAyV0dd
	 P2SF2Ni1Lr3i8rS7VD3q55L6wcFK2ySFjKdl7tUJAfB7RQr9XJaXNxWWRPHouXSjWBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
	b=SFyuYWNZzmSe+iB3KnWAomEREmPdxXxXYVFaJIXq4rAQ1aGwaQFUDj/a/BJS7WFoIkCV
	 hVigNM416ZBz75rtpcKwvKXY/fbOstsky9BGzvKqiIj/yrN0VD/cmZX+quHG1Qul5uA9D
	 psI0LHb/MEXe4iM29ZlE7RMtRkajX0/TbXuzYsMRRxsVPPnjjHWeuETJJLIf7wXt5qsUa
	 CW6E29LlWWeHpHF/ObSfaDDYmKVpFkcY7ZjlTDqTh3Z+NJXafVCHJxjCI7LZfCmJcpPYM
	 1XI6bog+sRe/KtdBBpfcxNUcuGqS0yHzfPcj2ehRVHbqK66fC2bRmhmbaVS/hCD32YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0kAGbi+;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7110606A321
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7110606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0kAGbi+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so34120085e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241498; x=1798846298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
        b=X0kAGbi+SB+CFv7uXBRqJaDUNntRatMx4kz4F7rWw5BQ9jkkajPuPCusn/nHTMD8MJ
         0mnng+lVO2p/DktaU3UW9gjdh2jQ6p12ZC4qwMEk8Jl73sOG2rlUHOUS/aRS863uHVIA
         f3RnAFKIz9RAidGiSgFcPko0C4O7WTO9ErqRHwUuzfEO/xhaGw5E6aZIQXodQpZ2UDfs
         VxCFKjmoybqXBE8XalBAyJJYWVostUXjjB+vJpijtKTGLlnFYptTdyZ6lluq1AdI+WKH
         MgHRCsGJF1//r/xGz9tigCSpRwC5O7kW4ztkwRE2BYSLoWW3IC+5SLXYzmhQuhFAAbXO
         QOhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241498; x=1798846298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
        b=a++tFwMN8iX4+BebWpdlqbgv+MsxWq/9T5Ex5NwWLYHnse3K9yOzeJjf80EeznJss4
         DlyIclbTgCdgnr1+O195QF+Ct1B/+Dp6T1WLFcmTHuYifcAOXDpTDQ/MyGo6mHderYNA
         0tpZsBXD7gV2binLTBE15uclPdWtoVWtotLAz/N87haLLbetCEgwepPbCQFxcEqB0kJk
         vL/XF7LSOg/nU/uMTeWiB0blDS86ka3RsuJSRgmHBhr4Dx1tRDzj/ONRiQeiID0a0m7h
         p+/PmdRNolEpnPw7WV66ZSjdz6ls6gr/2ZG25RRKuL0t3fkzWjIzWX5yUGOAn3FkZ5Tw
         c55w==
X-Forwarded-Encrypted: i=1; AL+hErGUuC9C2fGGlpXKonNrqDph8zNfnPZq7FA2IJClCJKzhvVdZuu9qWxkTB0uPWcpIbTM0qqRRR79CzLAAtCt@vger.kernel.org
X-Gm-Message-State: AB4q+uH3qm0GY+jItzkfNoRMBzdAJfRdpA0pkgif5oXoWzYId7b4zZA6
	gKVt8QJOa1Jn5+4Tl9ahcQmeER0jNvdqAVfuT07xUogLQjN8MaiD5lA=
X-Gm-Gg: AZFdTZcxxb6k6GopCE/EjMaIpFp2dPbBPOxZYVOGyteXpFOifsxigVvRZxYxi4gsR9p
	Q+i9GdB8JQfIVGZpNnD4v+OJ6wP0SaGEqHrnMgzsP85GTcxm15rHKiGEaIsRD/0yXgSzXL/ebil
	Ke9ebR8jtwEOpGwExK2sW26jT80XUQOFVB5b7cxJSOiXp6IiI0pOPHn2fdh0jdxrF0Oah3DbNrH
	ljJRqcScRaAhOCALKhRNkPse1STW6LRRmp2DnLFGmfVB3LUWY4XkQBZO8oEj+/9JMvm/cbLxNVv
	SLsU6+Eu8kEBEAmol1/k13tdolaDoQ+tWSgRYNX56KVCIllGwpsC4mQ5I6pN1+0kTYzBDj9DvAp
	HPhNyU2k0Cqhl1goCLNOVpkNipFEJmddKdT4cMgEdXD2EBh0WX6rFLVtAAp4mGcS5iXIetWvqFB
	lG0zVfyQxmsTYzkY1JehpVh71m5UOIlhLvYFrZgvOOCjCYQl1glXlua/JRJT9ocy8VGQ4mzcJOj
	T0AEmJJ8W0CLxtnhidQtFyk2k5pofn6Xy6BtVGkB8JUV21OI2zOUs7BAGdroTEC2INa1WHRuOdm
	9spajWmqrEL96TkVRDZdHC7LwI3wyLIDbLe5rKPs+puVINTxBk7R1qXVSMR7e7L/OpCILyrws3s
	moHxSZatPrpP2A9UeG5JrYo9oDzMcS3eMPsejfC8=
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdcf895cacmr213496855e9.9.1798241497993;
        Fri, 25 Dec 2026 15:31:37 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:31:37 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] drm/msm/dp: skip DDC EDID read in HPD path for eDP
Date: Sat, 26 Dec 2026 00:31:26 +0100
Message-ID: <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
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

For eDP outputs (is_edp == true), msm_dp_bridge does not set
DRM_BRIDGE_OP_EDID or DRM_BRIDGE_OP_MODES; panel modes and
connector->display_info (bpc, bus formats, and panel quirks) come from
the downstream panel or bridge driver.

Since commit 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid"),
msm_dp_display_process_hpd_high() unconditionally calls
drm_edid_read_ddc() and drm_edid_connector_update(). On eDP-to-LVDS
bridges without an EDID ROM (or with a generic fallback ROM) this
clobbers connector->display_info right before msm_dp_display_set_mode()
reads display_info.bpc, and on aux-bus eDP panels it performs a
redundant AUX EDID read on every modeset.

Skip the HPD DDC EDID read, connector update, and EDID-based sink
request handling when is_edp is set.

Fixes: 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 503808940aba..0fa1bdfc6c59 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -286,14 +286,16 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (rc)
 		goto end;
 
-	drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
-	drm_edid_connector_update(connector, drm_edid);
-
-	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
-		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+	if (!dp->msm_dp_display.is_edp) {
+		drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
+
+		if (!drm_edid) {
+			DRM_ERROR("panel edid read failed\n");
+			/* check edid read fail is due to unplug */
+			if (!msm_dp_aux_is_link_connected(dp->aux))
+				return -ETIMEDOUT;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -307,7 +309,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	dp->msm_dp_display.psr_supported = dp->panel->psr_cap.version && psr_enabled;
 
 	dp->audio_supported = info->has_audio;
-	msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
+	if (!dp->msm_dp_display.is_edp)
+		msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
 
 	/*
 	 * set sink to normal operation mode -- D0
-- 
2.50.1

