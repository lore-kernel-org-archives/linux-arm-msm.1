Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053279;
	b=B4VIVfrk1IJCRJeo09Y5sq/d3ZKMJ2wLSb+R9E7wWkBnASRHl9uJ1x9WM+k8W3HXqAF9
	 cdJolazaP/pQEEnLbsLDsT9KGc2/DcAgQVerUbd/NFBmjGZYF48POjhHOIUyrpyJc85/J
	 0D6+85F7svAHl+9XAXODDCgfHxgrtebnSNLDq1fcEDATong2sZF4Z/VolP/yo/loKkm5p
	 nIxc0YyShnt96cNoQHs0eRR9PHGTsp8me0PuQ4CBgMahqx6av/iuqhRwddyKEZHNSsMXe
	 icZs+wKCyS6e/bInHeekAg3SsAds2J1UJxkJle8mL138lFS5OwF7v5GsvIU9162dK5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pOaf4IJVY/+aavTOnVXFZ6T9b7IcgqwIByDkGUfW34E=;
	b=Bj7vIobACzYDT0loVv3+Z+Hg1QXAG+DxEI68POS4ktJuT6dAPOdhR1Da2sPCPOVKD4sg
	 sLq1ZY2uxVgEl/CBZTW4ivPIjay7UJapnc/uG+BcFIRpSS7N8XtKkFuMf6i7p/zIDdHef
	 KjpKemf27zwvgP4+usMkMjldbYI8eceAzHuRUZFtT5LZPFJtluvNhbAb62nGDSDMYEoXt
	 OarF/YfYnTXVYiC8RVMSKZSaGLIdJD/zN5QBUbkFrCKJjaspIcEil/i8Y6JUIVrLGVU2I
	 +V9f9wsPniCB8k9Lh+nadReFKraMxpvXUPRl9q9ARrd7BV2DKAawr+A+obKtD2MkoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoucsKI6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87EE606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoucsKI6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1036162f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798053277; x=1798658077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOaf4IJVY/+aavTOnVXFZ6T9b7IcgqwIByDkGUfW34E=;
        b=UoucsKI6hBpSBlda09eYiW3ALV0QvMNYGz+CyKOEfnmJ4IDM4aJaAz12Hk1g9TqV8T
         ZUh0ch3O6rbOyjlpvjcKjn5OVvLwJ0XucDm04jJNyB62qTkCCbD3hGh5ocFmAcjfNlsf
         rgBFb9J2iugC16FRdo1+gVjVOAd62lWfA8FbAzmJzr+HLXhFVWy8H9vAfMKC5EhDxaIL
         bmbmisyHmiff9VgjbkEd0VMzkWLQHO6OZ7nRtZbBA4r4jENPxFk82iUMzerxJbZhIGFW
         ttRq8IBOx8ZxLidnT8V18ceCHP9kZU8GDErUTcEd66A3rO++Z70PKiIX4QoTt3tMmCzX
         BcsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053277; x=1798658077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOaf4IJVY/+aavTOnVXFZ6T9b7IcgqwIByDkGUfW34E=;
        b=tjuQSGyia3OMhRG7SOLUiNjUantWGT167annSdWTOmm715nN9HFDmET4rYJuCuX7P+
         sjTai8ukZ7kzgx6lo6wbFE0QHKrDpj0RpKWadJVybao0N/R9Vix3ZHg497oDl7EAgyb8
         b5Xtg5ip/rFikBB7joHeDoMDU/+M/3cwkJ5BInQHQbZrpIAWoZafz0iYBrLinRvQWx9A
         5VpcQyt8KGbPcFeLJBI4BhpnnlLz/tGN668at6ZBUPF4W/YhhYqrijYJFrvXrkWWm35z
         fT9YseByCIJ2LWPnOO0lUhm+7aZ0I8HdM0dcPTKDnGbkoP63VOpHt0xR4IxM/XTtik4X
         IJnA==
X-Forwarded-Encrypted: i=1; AL+hErFWwtVgJ8tUFgoLJtC2+RR2uLiAusYlUZAKSrtkYU+rOWtLYWpih8L7+CTBJnX3iNmp7fo3nUZJFOCzX/2H@vger.kernel.org
X-Gm-Message-State: AB4q+uH/JsR8ufxtBBO7I+so/2vnPzY89sR6WZ1TUzPVc88xj4b321CJ
	t1msnXvrSp1mXYWzNsfQP4ncM/hJgVRUhQwWZUudI79tUET+bqJRTKtH
X-Gm-Gg: AZFdTZct5EA0at02pZs8OorYIOzKuH2r3oe84Qf+Cp4dj77tM898lDTFDluo2pk8dH4
	KrJs9oWqO7ndhmcbN6r7qklCkx69NOX5YrVbcMTONzP9Pb2H47ijzSCuZtJvNkm429yF6jpPQgF
	HLG6eDA/9g/q08JwPv1GEYJhCluAfOBGLqFnVrwsnrILGiicXI8VkgGyCKJ2LWAA0647x8YMRaZ
	1BTs/14UOM5+EBDdLA++YjtrAwtCm3cZ9HjOxGvfb1Jv6DJFh6k1u/S/ZOlS1l8t1Cp/EKNPU20
	vHGQZewzPP8oJBygNwb9T3WNYdJ2PIXS/AF/e9m6Z7TPWBj2tCkUe9Umi1yCLKaeSvjCeoSktMc
	avsnn/6q89CyYIy8JaKchRsdmEpqPcsJQcJ2/6dxYSYCFM0Zra0AQ8bEt+5Q9Xi1A09KH1utUnn
	aPE1gYTVfCVrZDt5ykJ+981WWPltkQvHHrlrabDFAoPR+jv+7f4iwhlipRcD8Z4rJGO7Z6cJNp3
	oATVqOE0eiX0jeCjuoGQZD6GORVX8MVC67Ae0fYGNzI7uGJXEzKXkr+37NOGDMwgceRd6IzJz+S
	wDXcRunCjxN5pg+udb4O3ecIc/21fFgq/vv5c5UZrD0z8ZCzURmPskxtmIignejCcNyI3CbyJ0Y
	LGq7znAdwNJwRuLasu19NB7LTOprVADaHmH/Bl9uso63AkVJDgFu6JJk=
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id ffacd0b85a97d-4effbcc8530mr11191278f8f.28.1798053277297;
        Wed, 23 Dec 2026 11:14:37 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at. [217.149.162.234])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm6921514f8f.22.2026.12.23.11.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:14:36 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] drm/msm: drop redundant dumb_map_offset assignments
Date: Wed, 23 Dec 2026 20:14:32 +0100
Message-ID: <20261223191432.102729-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The DRM core defaults to drm_gem_dumb_map_offset() when

drm_driver.dumb_map_offset is not set. Drop the redundant

assignments in msm_driver and msm_kms_driver.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 3675df277f..526f74a9b9 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -922,7 +922,6 @@ static const struct drm_driver msm_driver = {
 	.open               = msm_open,
 	.postclose          = msm_postclose,
 	.dumb_create        = msm_gem_dumb_create,
-	.dumb_map_offset    = drm_gem_dumb_map_offset,
 	.gem_prime_import   = msm_gem_prime_import,
 	.gem_prime_import_sg_table = msm_gem_prime_import_sg_table,
 #ifdef CONFIG_DEBUG_FS
@@ -945,7 +944,6 @@ static const struct drm_driver msm_kms_driver = {
 	.open               = msm_open,
 	.postclose          = msm_postclose,
 	.dumb_create        = msm_gem_dumb_create,
-	.dumb_map_offset    = drm_gem_dumb_map_offset,
 	.gem_prime_import_sg_table = msm_gem_prime_import_sg_table,
 #ifdef CONFIG_DEBUG_FS
 	.debugfs_init       = msm_debugfs_init,
-- 
2.53.0

