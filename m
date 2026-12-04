Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425864;
	b=KjC64E5DCUKjfo4WDzbfB/gx6qC2eypeYhENs6bDgoH0WwRSdnR44XmcWL6ligVXrLOI
	 J/EreY67yZDb3N0n6IMuLvVMJEZlalaYRZYpT5aiKRFdIUJtosNI96ahFMcyr6w02yCnK
	 8SlnEwmHpNRIEOFSroJ0nn+tGKGFLSGVsw0AAyk9uaKiuuTbB36yv8/KeBDB9Wja24qGZ
	 llsYIB1E8Dlsdv2iDyKjlU+ukGPMQebVHxxcjgRc8hUe5qFxJw9tbGYIhRLLYGMN2tuUh
	 rwK+Szs/1XbCH1+2GY0GkrxkEKlI6tPsgM2blFBzIR+mAQWWFU1cmxYeWSRBrVjuL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
	b=VhOTNohY+5U130hfMBCCvemznwMDCzOpaaShf3GpJIWfFwLAmhzDO2+USG5d/xgS7tc8
	 fhdSmBxWtEDFrdAi5sTEVTG2f1d9bLXbsw2X3j0i5wVD4DLRXDDdop88DIcPMeWbg6FTR
	 iyFzvJ6eMAOWQ6mc7FdzzIkhhhm7Pl5n175LZEDlQZhifTrI0o9gR3469Z1dldK7zDdv4
	 eHqR3/nV4fkBRel2lJIuWETgd66M6/Lmh/8GHM3IN4lVZaweNdIuDy6qL0u+IX/Zb3QWJ
	 atRN7YKoWi4yjMUHPBIclt8qgTu2CGSXoOmbQD0vHPecBdb/evHii7Y1iyPz3E5Gu2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAVGWFdR;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B839606A338
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B839606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAVGWFdR
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1152921f8f.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425862; x=1797030662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
        b=jAVGWFdRRqYNZvA3EI3/3PCji+8CNydXCM++YCzrluol+ww9GgOvBHAblQ8G3YUZJM
         HQuVin12KYlnObUHn6Tb1a8NelHvLrGAKiTStf8QzuoipdKDjfFaF83k2LYxQtBUCUc9
         xRXWUXLTkY6Fn8nVD5tUCW3xryBaSoMnYi+RmQIoriwmQNZNOKMnEND4lLas/rcta9GJ
         bqFvSXldnvrG6RKQQLWbWLXcpu4I/CrLICvwBmdflWabeWGNrCdymFXLPUs0DzCgiVa1
         CDjBoDuZ+tCFY95TwVIZjx9rY7Gs1SZ2MLHqM/+uK/66Q9RR0wMLqSdKGMiA6oF5mzjJ
         oItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425862; x=1797030662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
        b=CryXHEfOPxq8Ln95sngjOkv0XyqG3xbcTFeHwV9BkwlD13I28yJZ0J6HGIyFdypPvD
         zO0993aHWHLu/z4gCiRPlcgX8RENZWYREjikLE/vB2GF5yDRp9cRT3gPwBisC//DN6ZX
         kPCw6qAoEX/EUUgXs9eDEc3nZm85Pijyex2SUSqGNIVAzrWiSMjSoyeq+o/pMUku8r7C
         cy7ujaCZJjXGJn10yHcHKq2AmaeUyYfjQCP8fJx1w1lZeBNUKWNbrLIP+equRzOrDfrx
         XFCW//2PmkHBmiS9qc9VrF3j19c1c5FF3Pwx84igJIU31hCwFZ/I7v+jstOqC5v5HV/y
         jDMQ==
X-Forwarded-Encrypted: i=1; AL+hErEoRvP8sb9HJmEX8dj/2gFqfLMjChL7OZMkWBhL5Jg+TWM3wzQ5qv8JykQYKPJ986diiOGQgUZPDmCderpB@vger.kernel.org
X-Gm-Message-State: AB4q+uGGUb76bU7VMbRH2d7bD9HqGBThzzZRROYm+3t65CYT+iFIIUft
	QlJA9SNBtLNf6mvLA/B6MYS9Oq+GtCm5kv5FX/j8eCaSQUZfJVrwjGgr
X-Gm-Gg: AZFdTZfNaOYKrOXqDhngli1IJg5cBHPyXtZoaYjDG9TOBbADFigJDV1DCUhyP/3aXPj
	urzx9CzSkPJ0saK/lG/9HxnhqvLWfHQaE+R7NnBMxrh0f+Yq/IP0Ucx3uOXlhfC+CICUhjN+mJE
	YdKR4LH4OesiRQqdyxYIvhyc0274EEbaQXCi8KHNd/ajztI7LZNXTAtnwBrDMl12H94uQlN1Eze
	TwpZwNXCCRHU0ncsmN8ZzDrtuqYPksFacuHsAp2ziteBEhWC7omPLXnjSzuTld4gxnc5iH6a4S9
	MrFTuJbZe/kJDS3Vuxza+juB1V4eQPVekMu0RdCiDy2sTupQMpFZRV3IbWobAqVAbyhgbk+OpQu
	0q6uh/Y0yYqT+k4BJvwiH348+FBefWijYB2qWXw+YYDg8fw9TBX3priAMw77GFvHvNMlCPJ9kIY
	bbZc/FI5gbemu1OarCmyhGXxuymyZXsrfkrnsI4rfGVzkhfCvjUgT2YRia0f1JFTaLycuBycaDE
	mXJ5izRJsTzsHNKEaoDvhpyHUGY9cBnfGpHp2B9norsro4YwVP+CdXoeYvX7AR4t836UNmF/lqd
	ElVpoUVGMWaYFpCvL/h0oeZ/gE+KkkOAZWTNHcq/fHYkBvBTgWkpLRxayHqm0exMgvEZ2V1m06I
	+
X-Received: by 2002:a5d:5888:0:b0:4ad:d65:aaf9 with SMTP id ffacd0b85a97d-4d1ecde3293mr6458783f8f.56.1796425862407;
        Fri, 04 Dec 2026 15:11:02 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:11:01 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sat,  5 Dec 2026 02:10:56 +0300
Message-ID: <20261204231058.699120-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On GPUs without per-process pagetables (a2xx-a5xx), all contexts share
priv->gpu->vm, so tearing down the GPU VMA in msm_gem_close() breaks
other users of a shared/imported buffer.

Patch 1 defers the shared priv->gpu->vm teardown to msm_gem_vma_put()
using explicit msm_gem_lock()/msm_gem_unlock() so it backports cleanly
to stable kernels.  Patch 2 converts has_vma() to guard(gem_lock) on
msm-next.

Changes in v4 (addressing Rob Clark's review):
- Patch 1: use drm_gpuvm_bo_find()/drm_gpuvm_bo_put() in has_vma()
  instead of open-coding the drm_gem_for_each_gpuvm_bo() loop.
- Patch 2: add follow-up patch converting has_vma() to guard(gem_lock)
  so Patch 1 stays easy to backport to stable trees.

Changes in v3:
- Use msm_gem_lock()/msm_gem_unlock() in has_vma() instead of
  guard(gem_lock) so the fix builds on v7.4/stable trees as well.
- Fix the commit subject in the Fixes: trailer.

Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and
  priv->kms->vm.
- Re-check dma_resv_test_signaled() under the lock and loop on an ABA
  vma_get/submit/vma_put cycle.

Link: https://lore.kernel.org/linux-arm-msm/20261129090012.183245-1-vlwwwwww@gmail.com/ [v3]

Vladimir Bely (2):
  drm/msm/gem: defer shared GPU VM teardown until last VMA user
  drm/msm/gem: use guard(gem_lock) in has_vma()

 drivers/gpu/drm/msm/msm_gem.c | 58 ++++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)


base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

