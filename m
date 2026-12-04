Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425867;
	b=Uer7TKtwzIZgLpKng5fBTinMxthA4ANo4umSrRk9D6UVTR/zrWLwohQaHf5+bfou4W2f
	 rPGn3jtY4rD7cE+BtpZrPDZnrt+NgCzbGTiFR051zYOocTUPUrjdbHwLPNbbEEoI+CzzA
	 jQsVXIm8wpwVv3vO8QrRUzXTkFQBaR9G+ZDTKa0T2FkuJ38pa5PTA/IfsrFOJYdnOqJ1m
	 Num6r14wkxexCWK7YPrklTp3Zy7D3jVGfoiZUsM1e1ebRF3ODtP8O8y6ma39AHl8GAaca
	 DlSLZoCSWybzO4Af3erVk+xw0NLgFSuBfaW1XLfigp9rkWAjJZ+QY4Wtm0HW4lfZWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
	b=mE7g7piLuqLT+CyK38N1EPtpCeY3x0DmnKZSbuUJ/2Syn2D7vZMDRFCi9Wf7fN+Evdbk
	 nUefdX3AF831M3XZhm4k+N5q6Bvz7hMz0g0M1EMof/TTibASuG/l+ly8VT+izD4pi2Jv/
	 YzFvkintgueSvrRkvTc5CG3+j69Sa46b/Y7RdnInZRHDThG5KmyuAvD0yoHbbSqtfDGG7
	 06myD1Ewv1bzNiPkHhVOHUoZ/Ft1FqMns3vfTcvcIFFjAxiy3gUozKMRctE1mvVUbC0vB
	 cpiTGUOMNQdY6Mzz0huGqqrpyhGbzUSJnbTEg+71rX96boondAgdWU3KND3oa14YtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixfnJeZ1;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06527606A335
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06527606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixfnJeZ1
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so893732f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425865; x=1797030665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
        b=ixfnJeZ1pZafhZOsGuxagPNmzjFM/i8XpB/M9uDpOUvBEIGn1cJqNMWHmuZgZb3v5b
         OoXnrreHu9LC2keQ28oRpLwt5kyn2sOpCq388QDTFjFidTMDQBWoryJbW0kkoE0Y0yeg
         AWAKNdP351DZXvseYuIVUS0GdDCJqsiZ5RCZve0FwCKT4aMZdThF0UuMVd9f5V6s8D+9
         lxtsCbFsRVrIYBjDTTJhbOS6LBp8uVKlZNJ/T0yRcK4eaNRzmd89fDlowJnWzruZw5+p
         b9HS90l4rAyZ3lDNjt/q5Y6WFmbpss1h9JDXo7I00NMWRbn4lYhF8uDGsARIjz4+BUUt
         W+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425865; x=1797030665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
        b=ouHC2QkELBWYUUdLksD3cfSnTerr2pR+k6S/WwFJPkW+/oHStScSmM4Oz+DCDMTc/g
         qWboOC7GpFPuiKFUPrZjH6Dc8xZa9wIF40SVK+PiskGhZJlfYuyxipLJ3aGLDBWEpCJV
         moQ/83E+o0X9o7EGSY87cHkg17qK9lG/akRCsuyY7JFIhTpNsV6r/CJmGX3ETn5prESu
         v5PLXypmMnypt+wQaV0UHpGV2WOFsMxk/T67IBQLThOVn/8G4FCUHJTWtCkPRm/JqKMz
         U/dm+FVxHMUHsXF1PPJz2E7Cxstm1MtXQ4cBCn2yDIr2q+ViP6a9fVCsOdJNAigvLY32
         nlvA==
X-Forwarded-Encrypted: i=1; AL+hErEZYkRsokI0K/R/TQMd4bz586odVBEp5O9yxSKBWrqknuuFFjI8uyoJ/Ca7csSjYD2os6zskwwbBzML0y0Y@vger.kernel.org
X-Gm-Message-State: AB4q+uEOZN+4TvFnZ/VNvjgJHh/3Wtres/z7gpYjOKWtRIr0RLi84NOC
	beYZbAkwOnuGLuH2qIrV4blRGjJzQ0T9o9f4Ekz8HylJzpeErqq7IrBmBQmj7hvu7IQ=
X-Gm-Gg: AZFdTZejs5uDFYdh52SGjcSsFhyfXAqXMmw/iihJyy+6c0Eso/4ttL1qZt6E0g8k6rU
	WWeHxwxnIYX0K0DZQGmn9vScFGV+8WCpaRN/Ogj+0bCEqQDbfsryQ175eilkqvuDzlI57wG1N8f
	a6sD22RE3kACTKbuVySoVhqSszkiK8JpYFx8DZZUhdA4/VSgx3+mFmxyTGjuFjCzibscSk/Wukz
	8nfg/Nin4AUQj2IG/3Yhpdk48fxtjCXwK+iwf2oYiTCyDw3Q88c+nYtJ3dA+wU/8ZHamqUtpH62
	0mIPvL+QtxyZGqX23NOLz2DSa4eNRYnztFY1bD1cee7h/gZ6F5+gwtuhc6p36+HV7MRpbdkinb9
	3uc3TEeSDTXYdTWWoxJJqN0YsuAArBfWqaN14eqXo3U6UDZHcm+Tsdx21YozZnO+HWyYMHG86Vs
	bA2Trv6HjFqOOc3d9YKbtYYCxxqbroGaEhwzBZS4r95fmnpFiaHr+u30/IbWlFHxSMF9hwRiJ6y
	jh1jRTexy1DJkgZ8+G9bx+DUOop8VR2FX06Aga0dOexn/CzoUODyaJJGCsYTphmU5CYTukzxoFi
	n0JUdRCyla5cIDF3OIAUYISRvsYPUuuA6jcxmGD9Bks3cGqaErWvLqah12ansvRw/wZYnzPCAbG
	VkInV2p9uBV1pAhdMGrYF
X-Received: by 2002:a5d:594a:0:b0:4a3:d77e:4659 with SMTP id ffacd0b85a97d-4d1e2b0795amr4536410f8f.6.1796425865408;
        Fri, 04 Dec 2026 15:11:05 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:11:04 -0800 (PST)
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
Subject: [PATCH v4 1/2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sat,  5 Dec 2026 02:10:57 +0300
Message-ID: <20261204231058.699120-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204231058.699120-1-vlwwwwww@gmail.com>
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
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

On GPUs without per-process pagetables (a2xx-a5xx), every context shares
priv->gpu->vm.  When a buffer is shared between two processes (for example,
an app and a compositor via dma-buf), closing the handle in one process
calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
down the single shared GPU VMA while the other process is still rendering
with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
faults and display corruption.

Skip the per-handle teardown in msm_gem_close() when ctx->vm is the shared
priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() once
vma_ref drops to zero -- matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 58 ++++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..aac5926fb 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,21 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	msm_gem_lock(obj);
+	vm_bo = drm_gpuvm_bo_find(vm, obj);
+	drm_gpuvm_bo_put(vm_bo);
+	msm_gem_unlock(obj);
+
+	return !!vm_bo;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +82,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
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
@@ -105,6 +127,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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
 
@@ -112,7 +167,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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

