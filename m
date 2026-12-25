Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241395;
	b=CuFE+MWj1soyehhhWMJYYlfhLRN005hoYp52KSe6Ji/SMWfirMykHf+vsZ35kj2GWF+F
	 s/XSjEo6ShfEep306MKrt/TF8nAWi8zmdSCsFSuwFMKY2CzmOqUOD95iip6unwMj0hWvB
	 53qgoiHq0jx8x+GnwMzUGUwJ3KU5qlSx5dr3cg+AOFEqFcwJujVJ2ito8ch5pAzOxr9bg
	 8sS0LlJdYc6g/ug+6sKgDXiMnWBm3/JgcwjVC5k39PCkplZn2ZITksoLllOQ2d3ryZDoZ
	 YotUGYW2OaJYx7YB34nmWjLby6SU73wETaVtVGtjXa+o0QR3epQV48Gr9e+9IGFxRsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
	b=1yobR8urvxw1bClR+Od0ojWccFt3m19J/22UB0LGkilbRIaq6PCGTOr6sRq6R6JBeztr
	 7Z4Duj6S0JaQAZDk05jx/DnLxLuetWlPtUhuIxeBpYXAgGETpMTqQ38yeebHxD+YB5VQ8
	 gpf3Gcfu91RvFZyhMmnOxlKndCpeLvfSfmtIq2NOu/06x6mvgIzjMLnaNLnAHqC+FV3mU
	 Z/+L12xE5JuAh7dVfC5nQFNly7KVaRn10k/rIBWE6JCb7lAY1ZhBm7HKaBuUPsoeeX3G+
	 yUGozNsvvY3midx1hzf33L4B5ssj0zDGMWeXdSg5INGA7uk18xNJJXvT/YTUhoTFZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkYPQdma;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5671D606A32A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5671D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkYPQdma
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso26221235e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241394; x=1798846194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
        b=BkYPQdmacvEJzruAi5SYZWzrR5kv/YPcqX0tKo3BD8Tv4gyopnHT385LseYApWi6I6
         0YUNoNuK324+Z175YQ4kzVYBa0IByqJIM3ERs1znELc8r/DJ9ivTGF05BSqpiDH9qAKM
         DOWNwansyRW7jiRP1ze9DjDrCVOld8VAoVTHHOt6js20oUaL6W9A3Ma6/iFXCX5CPPVm
         ynXkdGSbfDSmpAiNXdwTZ160qRJdc43HfN/+e7wHqagEyfpBfumZ7boJ1O8Kojh+b2yF
         ziVeosoOswBI/b3v5MH4JxEskr6iymzbgXGXkzxqku/SVgHa2cPm0ZLx2oDlWcceSskC
         mzjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241394; x=1798846194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
        b=ZkoLLR5rZr1U51O5q5KFHWxnPUVxiKax2r0wyWY1R92Ko9v+VuzIRTqMRtrhFzzq6d
         gD9FRnOW22TCv/CqTE5GptZE0/5wy76WaSRDNKPyRQynT6yXdigfmLa3LKWxoAkWdJgt
         Yyv2mWzT7CR/v6QhUNe1+AzCmZzKuGHPfGE/kWvNWV1eUzqmOxt1OgRgp+btzRAxtuK9
         h0q9pVBbLez1fnFin0gwOhk8oQ9j1MyHsk8fgU9/7vpMWstgtk3sLs1RMSn6VwNmyCvf
         zfRutlI62kHhlopxja6qCmErJ781ct+BgoyNO6Jh9A6yqg8hSWTJF2Lms7C6D43pUAv+
         1ZPw==
X-Forwarded-Encrypted: i=1; AL+hErFMRtho/2F2RpFRAVbKtqq5tR9OnBX1P1mYwl9yK6OFUxHd8uCyNv5qjV8CvKhFNSr9GoQWkO3h9Bv/vtzm@vger.kernel.org
X-Gm-Message-State: AB4q+uHwEURhoo8QUjhGfBE+dEG4vJiMyUrrJbv7S+bb2Iu+tm5Iamb1
	XHKNFyjRnZA8GZFB6g9H8BbWUlPrrYFLDOMl3uJW9lSEQi+nzyd8zCk=
X-Gm-Gg: AZFdTZdK72jTz10D0EfXwYGXhDRapVYzC0iC9ir4NuTHfxhwVmi+qVyD7jWUNd2gGmD
	ifyyKWU3+kaltRdXvnh4OK7UdUw2ftKaqirx47vjwEYholZMpUK0wgAbje79zahUVTvXSAe7lGF
	AOvzigtIC/Vb+6Uq1kXssnTcPBBR3CfJTy/lOAK08ll1WBev0t4qchiCWNnTyULXHngZJ/6+QdX
	YBgSmH7b/Jii2ENJGRqJ25zaIt9qhuo63w4fX7+bmvJ28j6XQxBOUV7W/Dp2wGmvv44Kv0G/ZzM
	UsgnroaQ54ytMSQt5mZISa9ZNMQ/BdBjPbjOQCgSCXp9ieu2yPEu8EhDiSodm4osV6NzXbh6B+W
	Ekoc9so/m1WPqVvAtxkCCOYYfmNfjlzuFyvq5oPhO84+KWH0Hfcl0Nv0Sn8NOI9kWZlR8yKOvRk
	OU+ohPhPwi7Ofq6W/mNHcRpkl3w/s6rR2bCmJbpS8JkKl64hfOByhoHxxjYB+TEGXi8I3RGt/CK
	hDObcjkh0dI8TG5araqOaC9eMJykDjskj9K1Ais5mcOj0zZc4v/sm6Th4vAAlILIjAzP5LaTRHY
	IGpVewDATWJTrkLOr6TQnlpLXf0V5v8MhiD8R5QX/fvC1uyidUyn8UR1Q+Q+15i0/rxSTyu9hWv
	FKjdWbS6sN5O+z7sZzw==
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr215874105e9.12.1798241393679;
        Fri, 25 Dec 2026 15:29:53 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:53 -0800 (PST)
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
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 4/6] drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
Date: Sat, 26 Dec 2026 00:29:34 +0100
Message-ID: <20261225232936.23323-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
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

When a DisplayPort connector is forced off (DRM_FORCE_OFF),
drm_helper_probe_single_connector_modes() clears
connector->edid_blob_ptr, and drm_edid_read_ddc() returns NULL if HPD
plug runs while the connector is forced off.

Since commit db6f98b9515f ("drm/msm/dp: remove cached drm_edid from
panel"), msm_dp_display_get_modes() only calls
drm_edid_connector_add_modes() on the existing edid_blob_ptr, so
re-enabling detection without physically replugging the cable falls back
to 640x480.

Re-read EDID via drm_edid_read_ddc() in msm_dp_display_get_modes() when
a sink is plugged in with a NULL edid_blob_ptr, and suppress the false
"panel edid read failed" error log when connector->force is
DRM_FORCE_OFF.

Fixes: db6f98b9515f ("drm/msm/dp: remove cached drm_edid from panel")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index fdaf91bcfbc9..3f8fca1bb274 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,7 +290,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
+		if (connector->force != DRM_FORCE_OFF)
+			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
 		if (!msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
@@ -929,6 +930,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 int msm_dp_display_get_modes(struct msm_dp *dp)
 {
 	struct msm_dp_display_private *msm_dp_display;
+	struct drm_connector *connector;
 
 	if (!dp) {
 		DRM_ERROR("invalid params\n");
@@ -936,8 +938,21 @@ int msm_dp_display_get_modes(struct msm_dp *dp)
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	connector = msm_dp_display->panel->connector;
 
-	return drm_edid_connector_add_modes(msm_dp_display->panel->connector);
+	guard(mutex)(&msm_dp_display->plugged_lock);
+
+	if (msm_dp_display->plugged && msm_dp_display->link->sink_count &&
+	    !connector->edid_blob_ptr) {
+		const struct drm_edid *drm_edid;
+
+		drm_edid = drm_edid_read_ddc(connector, &msm_dp_display->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
+		msm_dp_display->audio_supported = connector->display_info.has_audio;
+		drm_edid_free(drm_edid);
+	}
+
+	return drm_edid_connector_add_modes(connector);
 }
 
 bool msm_dp_display_check_video_test(struct msm_dp *dp)
-- 
2.50.1

