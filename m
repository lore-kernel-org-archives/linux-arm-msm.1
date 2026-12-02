Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255234;
	b=LR1fUSwq8mrE8OcDL2RilCHuUhReBYOiPUQKtAft5NjOznfbmpTbnynz0AP+k4oX6enx
	 EUOWZemBIfVh7zqGqLeHTsbEjNvZ9SxW+KvuN/NIu4UfqvnmSQ51M5p4SvEK1xQTs/Rlp
	 a1RLpDnTFMX1K3bv52GqU6soX0eZNh7R+MvgD7fec3d3Z00lzCl+SEaFdd7l6C6CJD9bI
	 43IOQ6jfbBJHzKR03H8Jvk5utRVP9u6y7xMZypxMH1IL9UUhueMlkF0DfXaWrNd0/rCv9
	 FJE89rFPbdMpF2z19PJ0bdyhPRumqjq/scg0RR3FTjlyg1XsAkhqV4ZhYvpqywneceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
	b=2fFsKjW33S0m+eQpWEf+ryBwWH3IzAc92Y9O/jmOLoAIqsmjz79z+d6d2FAVMz2Hrgms
	 fllqLRFk/yb/73gytjl1BnBD0IQFOWRVNY5NnmusVLXS1W/EmDyPdWkxm5GuhZo2O7xkz
	 SAY0iJdVri2Oply0fTlYSqHkN09tIkw1YXb5SaBbULlTtHkKXWOVTDTcTNmrFaOG/jsxe
	 V2rsTZZ4mEqi7WH12xyFfghYkMTaq6zIYrZCVkqLcAxAqxm4mt1v45hZ9pexqppioaeMt
	 FruJmZULwJy8ibZ3l8hdsLO/Cy3uB/jDz1ZnmnuuZ9bSmGT9M50sbOTzDJPFUU0cGLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLGbkRxT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0D6606A683
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLGbkRxT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso106750885e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255232; x=1796860032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
        b=LLGbkRxT6UuSonyVoyMQ8HUcS/S9jiwpS4U9rtA4J23Mrk3n3BeF8wqPVn8jhUaYth
         sDJmKGCxqgXnsbzSzeeC14Aa6HAKYkmvHNUVkcLD8Wxg6isyR3SujDEAdENsrjuywlrc
         /Whfj8TJd3hr36RJ56qi7uqHp8CdLUGD5DFFfMkyeJbzgOqZnUCwvcLdrTudR4L28tdo
         cY3VcORd30BWBJRyixoM3oCWytFEDaz7/Q0ghS6cy+a4EtuGiWhXH9JAXVJMqjYv5hl3
         ZR3EhciGccPakBEPSUrpB9AC1yqp34mGplNOarbyPMUtcAiuJgN1/UgCn9Vl0lS1buro
         LGSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255232; x=1796860032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
        b=dsYaQwnMNsjrg01/uZWaue3Ph/lvKr0nm5V8k8MASgIGX67hl5xd+RHqX/ruu41yJM
         1HhGgRIqLpQdwB+qNGBsfDmk4mMldeIaV1k2O5jEUeQGFUK8/kl6i/6std68b5k0BmCc
         xzYDqiqFvCZ7hxrUJ2SknINO0QxrMoNOxV7g4cEdyOFGFQoMz8yIN0cHbZ7unuyo3AcB
         ftl74wqgB6/mDmGoDLszRGuODq1EyeZkQZbQDIECfhkfgM782aFNjY8pCBn5zxU8Mdh6
         O+DriISeIEtsu3llZ42N3FqDCLlLkQ52f45VgUtb50Hvx2w4/umnl+0JWgoOzMgPC3PP
         AX7g==
X-Forwarded-Encrypted: i=1; AL+hErEmQrEYSFF21Xu5KTnSvSFMiF+T9IvGa1HrbHhNHmYax1cxD+UaKxjk0e8vwNO2bwbK14EWCGDN7pMEgWRn@vger.kernel.org
X-Gm-Message-State: APuU4Z/zlhpxBxmBcwr9BHY8NXwTr1YLLem3f7DUoEzd9CGNcbTI1bSo
	PqwlOKKjvVflFUShyXwzsnu/VhbWw8I0xF1YUpxach++2fprVCHOfwk=
X-Gm-Gg: AZFdTZdy0tQwMBGAa3iVf87g7XpAcDge/w4bdiNwS8Lj5OSwoyLJIFt/HlaTDDzTPMf
	ZHV3JJ6mnXqhLeY3h/9+LioPMEmkjToLN1dbhtsNCht+VnmQ9x7Eeu+cTg9GxoZquCVtdasw9/c
	6GIHnwD4OJFQef7Qjw6M2Ui4jz5JQfR7/q+dElr1CgPb9/Koz2VDB7whFaOA3Zmb9nPW9BX7ml/
	9n5TCYSxY0cPm8PVIOPLWdmlE0rb71E635rMT78IBAVIjahx/8X77JUqD4KREc+iQgEyF/ku7Et
	UAbSfuwN5a/8y0JNhCL+W61i4zDZ9hCiTJa6A8BQYd1jPQBabfXbOPNLjXdFeKx0azWZhyzAQzM
	v8qWZ7g898XN2FCXuJbbsrALMxZGtohVsRrttymS+xOlW36j0QrEYv8oymLODLL4wa2tgtThVuz
	+RsClUMCmu8SWRJZJw48/mZuJfF8y1YZrNvo4DofqmyzfRvhdyXO5MEsuTWr2ISULye476Dixro
	PXo3LnSPR/k8flFVvajDTdE408BjFGiJtqUhjo5bjVi5ld8LdXHy2e+qMgQMIFiKmioOFrAKECR
	+VmFDXAF3ES+EPDqV5fYxzTT9OSWXcPyF+m39wtMzbWcy1OePxY9AKmADizayjlnAKlXEX85r7E
	4auUOke/+Lku7DEM=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr945816635e9.29.1796255232131;
        Wed, 02 Dec 2026 15:47:12 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:11 -0800 (PST)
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
Subject: [PATCH v3 09/11] drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
Date: Thu,  3 Dec 2026 00:46:38 +0100
Message-Id: <20261202234640.9379-10-gianfranco.mariotti94@gmail.com>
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
index 9e3d81ffbe03..b83de4c3d234 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -291,7 +291,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
+		if (connector->force != DRM_FORCE_OFF)
+			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
 		if (!msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
@@ -864,6 +865,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 int msm_dp_display_get_modes(struct msm_dp *dp)
 {
 	struct msm_dp_display_private *msm_dp_display;
+	struct drm_connector *connector;
 
 	if (!dp) {
 		DRM_ERROR("invalid params\n");
@@ -871,8 +873,21 @@ int msm_dp_display_get_modes(struct msm_dp *dp)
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
2.25.1

