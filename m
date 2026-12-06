Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526999;
	b=E1E9mSVZ9D+ocNhTHCihjdvFOKwHBFshHAtId0uQ6J16EfLDyTchBER6wHK9jINUu8D9
	 mIGwkFG8olc76t/LctS+m/y23dzPHkuRCFK2fzNdN+U76cLFbcfLBpyQrt8MTNPufbt/6
	 4Fv4wXGV83eNZoB7p3+F6YB/Mvp7hOihzaqpel4IV+eHJnS0Ok6eRiBaekkz4gcILnWFn
	 kGdZLDVce0P4pKdPlzKC1Oq31sAvYoyvkEvEA30m6rTWxYdTMhCRkKzFB5IPDsdytVTZd
	 nSEFyfnhsiKDQ9LL5KTXLN93MOAB15eOshJ+Zocmk9Rt/UFIXzWFrFsUNEEKB6WorJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
	b=RwjKrNFdgalFiZuIPxcViGWaVpeHxMz4Kl+cNddmnjfYPcExwaOQqR2BIeuGtGnY2d4C
	 l4OeyNPOXFE5khuieLyxa4NjoGqNoqbZuTnFdl0UfMHXkqPwAu31k0ndtpQ3GfieCoG44
	 Q0zPnz++U8+F/v9OXroMe7GelulDdwPmlRskQIIPnFrjnF1pxNiFGwnHQU7sgUZE6eZNk
	 Isur61ATltnp7fTDJPqhrLXCIv5BXT5Xg6y3VSbcibzNdDtnDhznJCLaXgYWgXoR5a4V/
	 J77xqHmA7YNXrgwEq4sKAfZdOM66HukOyK1OJCzQapJOBax0nfagFtpSrGC9qiS1jUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKf1Af8n;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7316F606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 03:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7316F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKf1Af8n
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b557590835so431718a91.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 19:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796526998; x=1797131798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
        b=fKf1Af8nJIzyuu5YQz5PqghCd9Wq1VGUNPJ2iZdWq5wuS1JlP318YLY6vwmIdQVlHq
         1WAeKCxlLYxhMAHxTm0LVC57AEIcPRheC+uoxDvG+Rzev2u2xeaZM9/FdfLHaqLG+gU7
         kvJBh4NeoJKzPu+A+YKx9amiWviUH2iUxSlLz6SG8BN32M+cDMjBBdmugXHFupiqlbm5
         NQMCeN8cKfSKrWLQcY3XWQTES2KqHwb2Wnz/ycsk6Np3jrhXf4ZE7g9Pu/itgdgVhoVP
         ZGd7xHzziiyDOJYjIua4T8hbO6mEgBurAcGNHwetMvk53hIOXofF+vxhosqJFTkIkvQq
         OpkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526998; x=1797131798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
        b=iTPpfozqXmwlq4MDfSib684E+OUPwNYzm284/03fRVYPiREXTPt3LyiRzCuSn22ukA
         f4ZxUFDuiKVTxDWmEEpwBZUYTnaAhXum1VIb9KZlrWRdJD0ItFlZBb9pr2Ok87sLdv7l
         NZCyodKii/ZMWUpq/ASQ1enHKDJ98x66Sm/V/0BJlLUa/lmeC1qLM5tUriJqlCFoA0Q5
         v3OWNsFKcXy0E9YAd7EQTC9Uu/7SArZR8rc2R9WE34INDWdbCO0AfHIQ/mOnd4Iyh2i7
         6EkkUcmmMOFpOQqLwLYa+N2wbpfMH+SBFId+gLWPflJjnYvIy7wplCzj+SfHwIU8JPh2
         S1Mw==
X-Forwarded-Encrypted: i=1; AL+hErG3Wg1LE1ixaaaCi9KxcDbbwXqsmvmCmqEBaqXuMvr+7nuLiDZ9VkbWBEOFoIUVPa8xtliB+OSdfhBnn4oV@vger.kernel.org
X-Gm-Message-State: AB4q+uF6ktR9lsCJOx/ruUdY4ARGpGFkZu2scv4WZHZ4WUaVI/gI7v+g
	1p9SJCMWirPzzsa+Pqg7f18o+PAGhZgZ4ktnzt7EPbBZtzDVoCGF+HVQp3qP6lDcW0g=
X-Gm-Gg: AZFdTZduvHKS+vNljxy5LmfhqAy5kR3Z9C3MzipF5WvW/AjBDrUVWl7Xm5AFd9YI7UT
	XSwfdn7gmnC4kav3N6K7wpV0KJNC/FMN4uJK3ZN/I0HDxIc5GCeQRioRUJ8DH5HWJx4Qh+49Na0
	pFcZwLvcjWliWAubhAdof3cjViZ0iC7UxUGUnp6k+w67W+qZX5AJ43h1r+XiFsJrZTSb8BJ2UVV
	uomn+0xEJ/+73lGaWYSSJRRWHrLOxpMh2wv7zlWVuICygXe1YTVd1ltJ1B1X4AGgv0RzmuOm9tA
	k4psfwgaqhIs6bOJfjVzMVSQL0oPX7S0Vlh/AYVClKSkZTEUbVvsyy4kiE9pMskFr0TQNHHhTlu
	7lXOFAvv3Vzfb7PGECFtBx4E/CuIiQeXm1BCFg3T0dhTyEGMNSscmDT6m/HZCy0hxfEOYgvt1d8
	t9r+p4Ag8y/vevUIxaTlPncBFy9KqNIgZJTKnpxzlXKRktxdmAP7qwoDpGA6AJRXy7EuNyLpwTN
	CiC8ARUUSR0Mx8VGdzXTR/eiCnSgsJ71tQkkUO70Ysy9C6Z64S3LelU1yGebCG4xUB0HoEf62WC
	Qk9jZ8xvV9nOruzr/qaAAuo1mA==
X-Received: by 2002:a17:90b:1cc5:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b60e055076mr7160397a91.2.1796526997771;
        Sat, 05 Dec 2026 19:16:37 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122ea4d8sm3983913b3a.14.2026.12.05.19.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:16:36 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: jeff.hugo@oss.qualcomm.com,
	carl.vanderlip@oss.qualcomm.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH drm-misc-fixes] accel/qaic: Use dma_buf_{map,unmap}_attachment_unlocked()
Date: Sun,  6 Dec 2026 11:16:32 +0800
Message-ID: <20261206031632.531961-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

qaic_prepare_import_bo() and qaic_unprepare_import_bo() call
dma_buf_map_attachment() and dma_buf_unmap_attachment() without holding
the dma_buf reservation lock. Since commit 47e982d5195d ("dma-buf: Move
dma_buf_map_attachment() to dynamic locking specification"), both helpers
assert dma_resv_assert_held(attach->dmabuf->resv). Calling them unlocked
triggers lockdep warnings and risks racing with dynamic dma-buf exporters
during buffer migration or teardown.

All callers (qaic_attach_slice_bo_ioctl(), qaic_detach_slice_bo_ioctl(),
and release_dbc()) execute in sleepable context without holding spinlocks
or the dma_buf reservation lock. Switch both call sites to
dma_buf_map_attachment_unlocked() and dma_buf_unmap_attachment_unlocked().

Compile-tested only (no QAIC hardware available).

Fixes: ff13be830333 ("accel/qaic: Add datapath")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Note: commit 77e0b2d2f4f3 in drm-misc-next renamed these helpers to
dma_buf_{map,unmap}_sgt_unlocked(); please adjust accordingly when
merging drm-misc-fixes into drm-misc-next.

 drivers/accel/qaic/qaic_data.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index be3ceb8c5..988b8464e 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -895,7 +895,7 @@ static int qaic_prepare_import_bo(struct qaic_bo *bo, struct qaic_attach_slice_h
 	struct sg_table *sgt;
 	int ret;
 
-	sgt = dma_buf_map_attachment(obj->import_attach, hdr->dir);
+	sgt = dma_buf_map_attachment_unlocked(obj->import_attach, hdr->dir);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
 		return ret;
@@ -936,7 +936,7 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 
 static void qaic_unprepare_import_bo(struct qaic_bo *bo)
 {
-	dma_buf_unmap_attachment(bo->base.import_attach, bo->sgt, bo->dir);
+	dma_buf_unmap_attachment_unlocked(bo->base.import_attach, bo->sgt, bo->dir);
 	bo->sgt = NULL;
 }
 
-- 
2.56.1

