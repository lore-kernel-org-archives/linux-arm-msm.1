Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910990;
	b=T2Gk71e/0TsGqtbxysvPzUki93IMGTtULVhVFV+zKY1q73/s0umqNCwpYmv7j2EoCFPt
	 /JpfmuE4rXsopz4fchxDRRVdhBbD4XgvKKwNlAQ3TvBVoDOD4KAKcM7qzSlTsn5UBqi+s
	 EHo0QeWWhUefU0YL6zvoKErNDZUvzeXAQDPQqhl1+v5RWt4HT1HKUnQvdJGDYLuxG24i2
	 EJByKTmm2asR/sC4hVC/AbkpSlRRjVqBxFCWFbgo2o5eYWZY6V3JShid8IVyDnVOj1/1A
	 FN6E6ny3KcpIDMcgR5dSwvLnQYVyYdA8l4FE0nOKn/DCiGMT9dAg9Jjd2N3F79pVuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
	b=LCoSN2CQh8ClRKX1QoH/wCBVA+kW1mS5eaLyUJCU1MPR4BQSijWCXrAxQnyTX3el7iO8
	 gncc7TYGe+PztAF6L/Hs0YHjVkmRY6G68HKV8Sv2znxHhxcZ1vHhdOUCYEn/b2ZliEzIZ
	 FWvdAR+nl8wjnGAgPzgrkE54B6hp+MaiiEDI08Uisomf8e8Pg/HvNf9Ym7DPRsRbkXcQX
	 UxuI4lpF/1hB45Tu0h2LGDRWBRDc+JI8c2Z4jHz2JEn4yLrAPXyABqZ7zahi+L8b6gJ0s
	 FckWhtn50mjc93gFJIksuYJZgOmU46rTAUzaXrzfTAlvvGOh/bvNgFdhUvsH24bdhkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhpdHpIJ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183FE606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183FE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhpdHpIJ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so5623087f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910988; x=1796515788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
        b=lhpdHpIJkQ7UDlv439C8s48fQHZXYQBT0PeG9FIjYaXb1mzJuLRgo0KWfn7EgsILKB
         wi1tkQNKjFBqCTz3RdCozzk/WOTSGQ73jlsGDxxsj2WfURbEZopBsUzYsjiATqkKf1E2
         RGjdWarh2sKcZ3iuQ1TDkq6NoL25YE/KeCo9ViQHxkAdPU33eGvuRuuE6A/gkMPHqv7S
         aL8IdIpSG2ICyJCcpIRG2EBs/l6sU/LsaxYT8xjsrgdTgPxjx5bZmixDj6nYBHIsU9Lj
         /W9gyB2pbunLqL0iv1Tt2Dguq+pwmFQJIJlAipILLJQAVHOm9qlR/3NBVzkUVghH6bqZ
         Y+zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910988; x=1796515788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
        b=dWxC6JHTsA0TGXm7+FvXjhmaK2sT8Ie5XCFA2fyBsPjCCHTdpa/yO9b7hmGhMWbDU5
         +hELC27ANq7WRHVaOcpn4pJ00K5jPJo76F48W1A7pXnjMDS8nN/S+4Arn5sqXw1JyHwC
         84IWn0Uj77exeh4hZJ7DR6EvcR5DZUmwxkiled3odGnV7NoYZLoT/sJJenVqeCHUVcAY
         cgSTA0MQY0DaNAR0yC4jQcIgGDSLIqCAXyPvlS/YN8Khp80uyFDp40nROzz2EKOAsvAd
         bfczvtsboKTlOpjtnfyXi7dO1ZCbjIBQyt8fv0VeIPczXHz7/YzndcP6cGTOC51jPf+7
         Ubug==
X-Forwarded-Encrypted: i=1; AL+hErFGW2LMl+3iIwCbBgXiq3BH/MsYFD227r5kz3a41b6X2S0ejPnqSHJPOgOVHT6XxYJcft5ZW99/doiYEsA2@vger.kernel.org
X-Gm-Message-State: APuU4Z8G61OH2l/iYTmlxbLbS4Aut5XUQ6dEagOTsewlwYM1bJlS2fHp
	ePcotGSf1d3C2xlLbc0Bscy5bO6Zj1lXlvi53w+Sh5qp6aw9rXib/Na6
X-Gm-Gg: AZFdTZetyogRAYxSodcUq35F38IM+M1OE77nFmieCcbqk3MX9SXhBX7kLR5eBu0nm3u
	IxcucTYPO+9z5mCjPYbottmIYsemsFB0wuB0ktDL1XmTzTWebdj6bC+bAWK10Zd6z5vRkc1q4AH
	tdh2D4YUu/4qEmo2bpvsWxY+uxdfS7HoU3f43S/jWTXVVrxK3SA2D/TLnHVELQG/3R7UBDdAllc
	KCzEEX3QL8x2BMhYyuOEHCGlqoZaL3nY8MblLBENHrHmOdA64pUWd+s4AJKPFCd3CsPwlsx6hte
	F9f6/ZiS4z47lfd34hYytH5iR6bL9imGv2M6pvrNvO7qlNRjA926FYXSV0hj/RAjbUbQupZTITE
	yTV/86Qg2M0YZ9rE7X3lYC4P5Lxmw9cjMzfbdQDQvr2bCNiaxWVyLtGB+7QF3wStr8hiDFC8iTe
	ejtAB4SASNxO9RmId37JhY/z1xzA6oggPep6IuCkpIEKKpjtMPNZBZ/f3mUhPr3lh6lQWNrZVVt
	TZaLk4hCfE6oBuzt3Kh0KHZc2e3xICvyOeLUNt2YRIn9FGn6y1BKDP6RR87RvxxaTHoAlIOmUnQ
	2lLbqm4E2vHjV3kukuRcMnOmlCkruuk8pLt5WTJFOZD+BtT+SBCc9GvEi+HjqIU2wEH1OgXgcjk
	=
X-Received: by 2002:a5d:5c05:0:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4b7760c729emr33823961f8f.24.1795910988389;
        Sat, 28 Nov 2026 16:09:48 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm40677127f8f.19.2026.11.28.16.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:09:47 -0800 (PST)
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
Subject: [PATCH] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 03:09:44 +0300
Message-ID: <20261129000944.986285-1-vlwwwwww@gmail.com>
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

After the conversion to drm_gpuvm, msm_gem_close() tears down the
object's VMAs in ctx->vm whenever a userspace GEM handle is closed.

On GPUs without per-process pagetables (a2xx..a5xx, or when private VM
creation falls back to the global GPU VM), every context shares
priv->gpu->vm. When a buffer is shared between processes (e.g. an
application and a compositor via dma-buf), closing the handle in one
process unmaps the buffer from the shared GPU VM while the other process
is still using it, causing continuous GPU IOMMU faults and display
corruption.

Skip tearing down ctx->vm in msm_gem_close() when ctx->vm ==
priv->gpu->vm, and instead tear down the global GPU VM mapping in
msm_gem_vma_put() once vma_ref drops to zero (the same mechanism already
used for the shared kms->vm). Otherwise the drm_gpuvm_bo keeps a
reference on the GEM object and every GPU-mapped buffer leaks.

Check has_vma() under the object's reservation lock first so GPUs with
per-process pagetables (where user objects are not mapped in
priv->gpu->vm) avoid waiting on fences or taking the global GPU VM lock.

Tested on MSM8916 / Adreno 306 (Samsung Galaxy A3, SM-A300F): eliminates
GPU IOMMU faults without leaking GEM objects.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 45 ++++++++++++++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..88a46ec3c 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -56,6 +56,7 @@ static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
 	struct msm_context *ctx = file->driver_priv;
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct drm_exec exec;
 
 	update_ctx_mem(file, -obj->size);
@@ -77,6 +78,17 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (msm_context_is_vmbind(ctx))
 		return;
 
+	/*
+	 * GPUs without per-process pagetables (a2xx..a5xx, or when private VM
+	 * creation falls back to the global GPU VM) hand every context
+	 * priv->gpu->vm.  Tearing down VMAs there on handle close unmaps
+	 * buffers that other processes still use (e.g. a dma-buf shared with
+	 * the compositor), which then fault on their stale iova.
+	 * msm_gem_vma_put() above tears them down after the last user.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * TODO we might need to kick this to a queue to avoid blocking
 	 * in CLOSE ioctl
@@ -89,8 +101,22 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	drm_exec_fini(&exec);     /* drop locks */
 }
 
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
 /*
- * Get/put for kms->vm VMA
+ * Get/put for shared (kms->vm and global gpu->vm) VMAs
  */
 
 void msm_gem_vma_get(struct drm_gem_object *obj)
@@ -105,6 +131,23 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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
+		dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+				      MAX_SCHEDULE_TIMEOUT);
+		msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+		put_iova_spaces(obj, priv->gpu->vm, true, "vma_put");
+		drm_exec_fini(&exec);     /* drop locks */
+	}
+
 	if (!priv->kms)
 		return;
 

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

