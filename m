Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915084;
	b=mO/wONIIJhaq1wAUldqBAbymQihsDFy8PrJbpj6V8fgdIPMupZzlKroptR4/fV3ARmr8
	 KlICZWgrXEfMGJm2GFyvUS9BvOMoiur8JhpErQoEx7FUdyY3rACKDwOM+4/guyun0d5sZ
	 BWxzWjHJZTpRXwvuPSgUB6v7Bn9fwkL7MgGF+g0Q2DqIZI2fO2LsC+AZv8OgtmCTcWr9G
	 ZH++BWHpwppEtvChh6SxSsqRVMV6beeW+ZFGpqUQIwqlqnaKBEcVoTwA3ABQ3OpOFwhGQ
	 ZLS8VT/RCH3wNhLYwAs8c32oJNzq0vsjGxck8O1upmVPk2SDHV2SbgaNGwoBfDOZcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
	b=ZAJwf5UHoHnhFih/K1secy/LicbdF/VlEWZttHg7omYADNTYENaWU/oBCEBoA2I6vC/K
	 OldtWKhZgv7SasBBvrqySUbeWikl+FkGBWc8x8OFfzLODwg6N5xm5Gm+/vUHLvD2wrIc3
	 z3W43tZtGew4Igw70wYEMB8kSfUHBZvmdHG9Mw/KQeH/dAkrZm/UpDtiQhOkmFPaict17
	 GA82xy0krI5jS5FHhAEgZ8YJwzsMnE+0QTukh+tJ5Bh7h1CH3Q3pEpP1bbIuois4oMvyg
	 e+xv9Zp6umiAUpD1TM0ikrJO9+UyI7TbUurmOYYEn58WTTiOeve8+nO3FoJtM3HqWfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhWbmxw5;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9987606A324
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9987606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhWbmxw5
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b467581b98so87651165e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 17:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915082; x=1796519882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
        b=NhWbmxw5iyHTJAQ9BwePbHyBLWawr3hneYR97PJCL1gEZnhSlwFZpLHs27HWCHtbvc
         xeoLkqG7m/ZxZEsXDgWvdyXe8QnQhM/XnY+aes5stsj9Kxl7tQFEdg3siqQlZsKiII8s
         c9zyjNnkr7t4bQZUjMTxWIdzHAfMBeo1n072hsXqHErVQrNjM9wl/vMbXkLE3CV3Ep2f
         ztZDLqLitXt/kBhHkq8E4rynjSkLML87QeuHBGbvA3e1+SgW67D9dzUbjI/ceiO2u8IH
         vRflaL/MZnTZcsO2TzaeugxB+kRgM0XzrZfuDlvwsnsW72U5qqnz6nB/GRnxk4wO8QZE
         vkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915082; x=1796519882;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
        b=HR429ib3Ji9Af2pgnSn2nbwyrEu13xLXqbvZlftbTNWYVErwG6sdiC186PRjEvdkTO
         sJIopREiUVe1jNElhU18DuGvO1z7Dknsp5OD7hNetgMS8Jzw+Gwnc7NsWaG5B1jeGWXC
         jPkuX1Ki5/yPw/uc5lNABkxaupvnxQVO95L7TpeVEf5rB9BhxeN1ca7QvBz/wVsACNxD
         hN0oJzkbi2O86AEWvG7B2pzv9nG+gj8wNS/EVD2WqrLdE9FNLk6L3fB97kmLMvKhdNNw
         8hejUKQNnykTrilyp4zPg0alROvY/l/nG1LtYZBOGcNwbEOxH5q9Bs6CzQPxeTEZOxwm
         DxVw==
X-Forwarded-Encrypted: i=1; AL+hErGKNYgzJlZXdDALcXGzIkJexwJ/47cWQqYpL7+XHnBFuU5Bmh2zl946bjQnwhifa1n8it64P9JloccJ6Iaq@vger.kernel.org
X-Gm-Message-State: APuU4Z+vQEtP5Hl+5wejJq+Ml8LDFRGYGwzh8z9NPbQzFsifL0UtwvI6
	UuK4DdHZBNQRan1frC6XH7qI/dJ+C+4tEvlz5/WxYA79MNN2IXaQOzK0
X-Gm-Gg: AZFdTZcggCn4gvQhCH+wNDsuxz6h5OqllFKNvcE6tnDkBR7tjCUZidpEKbtEQelDqUR
	B8nZWtfcn3tCjecgM2Z+4Byb1zY3iQWSOUxPTjK1pmN2K7alBLaxkk1WmH/27BKV0w1nZhysM9b
	ARqIk61V/TdGohdpcZad7u//uijfooZylzr7sn88i4t/uQX4l2DMZ12mi4PkpWyN4xOfu0OyQiu
	rwKUzrYCbMLtAtlWliuWErLXS8Dq5l19239yOHuREGfPY08PDE7bezo4Gp7bIXL4GcmDC4LDQ1i
	hqL0QM8f9JRgbFiVihQGmwdxLtRLt9SA3bBgXz13xPVJEK4txCITIQQvLo3KHObyQrQg4jHe63G
	P8p9F8TJ+RJA9lclqjDONAg7sZ2/1EHsBBVCT9YWAuUFzhrt1fCeINMxiau8uWTUCfDdOC49yfu
	R42Z1pFetTw/+laaKHuLYhJmvgZrprSEy5GplILDqgXN5b8flLKBGcQ+5MUw3vlcDx1dlwVTqmS
	BpsNBWmDu+i6N5oMGBeuuM6zDppIewu8onTPmW+v1wQ0FMIRCqTuDHWSJQ20/OM+GdW7oPqnaLp
	J1d9Wv35uazCjtWZsAZ3kyX6kjuyuiVI/WOeLq+9A/GGe1DSnlLmk1zVn+qtDuwDfKKMezlSNZJ
	G
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr572834705e9.35.1795915081911;
        Sat, 28 Nov 2026 17:18:01 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1125159865e9.11.2026.11.28.17.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:00 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 04:17:58 +0300
Message-ID: <20261129011759.1025516-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129000944.986285-1-vlwwwwww@gmail.com>
References: <20261129000944.986285-1-vlwwwwww@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On GPUs without per-process pagetables (a2xx-a5xx), every context shares
priv->gpu->vm.  When a buffer is shared between two processes (for example,
an app and a compositor via dma-buf), closing the handle in one process
calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
down the single shared GPU VMA while the other process is still rendering
with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
faults and display corruption.

Skip the per-handle teardown in msm_gem_close() when ctx->vm is the shared
priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() once
vma_ref drops to zero — matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: Add drm_gpuvm support")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->vm
  to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
  Sashiko AI review).
- Re-check dma_resv_test_signaled() under the lock and loop if a new fence
  was added during an ABA vma_get/submit/vma_put cycle.

 drivers/gpu/drm/msm/msm_gem.c | 60 ++++++++++++++++++++++++++++++++++-
 1 file changed, 59 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..191089304 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,23 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	guard(gem_lock)(obj);
+
+	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
+		if (vm_bo->vm == vm)
+			return true;
+	}
+
+	return false;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +84,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (!ctx->vm)
 		return;
 
+	/*
+	 * Without per-process pagetables, all contexts share priv->gpu->vm,
+	 * so tearing down the VMA on handle close would break other users of
+	 * an imported/shared buffer.  Leave it to msm_gem_vma_put() once the
+	 * last user is gone.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * VM_BIND does not depend on implicit teardown of VMAs on handle
 	 * close, but instead on implicit teardown of the VM when the device
@@ -105,6 +129,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	/*
+	 * Without per-process pagetables, every context maps the object in
+	 * the shared global GPU VM, see msm_gem_close().  Drop that mapping,
+	 * and the reference it holds on the object, once the last user is
+	 * gone.  Check has_vma() first so GPUs with per-process pagetables
+	 * don't wait on fences or lock the global GPU VM.
+	 */
+	if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
+		struct drm_exec exec;
+
+		for (;;) {
+			dma_resv_wait_timeout(obj->resv,
+					      DMA_RESV_USAGE_BOOKKEEP, false,
+					      MAX_SCHEDULE_TIMEOUT);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref))
+				return;
+
+			msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
+				drm_exec_fini(&exec);
+				return;
+			}
+			if (dma_resv_test_signaled(obj->resv,
+						   DMA_RESV_USAGE_BOOKKEEP)) {
+				put_iova_spaces(obj, priv->gpu->vm, true,
+						"vma_put");
+				drm_exec_fini(&exec);
+				break;
+			}
+			drm_exec_fini(&exec);
+		}
+	}
+
 	if (!priv->kms)
 		return;
 
@@ -112,7 +169,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }
-- 
2.43.0

