Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337672;
	b=W4VYKOMKT5ycqtYukSaBdQnITzOPFu8y38EB9/eTvxcHTkj+no/tX4uL6yZuBZvQbkg6
	 M7M0ecmry4Lnv+F5fVuxHiHENkK4ydqYMaENh8V01cYRsAsqO8nEKVbG9dKpV6GNmUKdW
	 Gc9DBx9lvgK34cOvIufjYUgopHfGA7VDUkemjqX+83mEHfVnQM2ntk0klqoX3R08v3md2
	 l3rcJzUHXQvrwDDDdVfDfv86V9v7BZ5zKrhxhWxuexGRF/7H4xJBujjZi1E7VGXU7R0+6
	 ZJxTX4Cq0EXMRKXJDBscLm0xUBcFtXJVzqFrlwOZZS2ibum73WlQjsUF7tVWfEsW8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zd5uMvFtyYA5ddervsDqXalvD7rqtVuzPzhW8sKcL2E=;
	b=3PSz7pDmxESYjldJ47WlqPl2H8r0EAtOSSqo6oa2VVFErXYtvC19+agVJhCZgwltmt5+
	 6r7xU2ukk+iGuDDX8S/C1Ux0i5+Wfc//9LWlD0Lfsz2rjqJOLPC9uUuGfJyDY9C5KBWw8
	 Tgvb1kfEuHtP21IfIJabtQm0STpoWwiwtWay8cq6o3rZCkLYEhkNN0j45DztinxXVALqe
	 E/sN+TmJgDFhjUkJLrL9KGKdzVWrJGR1gTyPizUp6W8HIWj5ZYDGP+3nK44QMPT58O2S7
	 Z+D9tMSmmw84zi+AnrN7iE39yCkmfJV5UUwTFTkCn4y90r6n+1z30wmnu0nDPQulqbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cm5ROswd;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E05A606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 02:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E05A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cm5ROswd
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9247e3ea98cso39598516d6.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 18:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798337671; x=1798942471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zd5uMvFtyYA5ddervsDqXalvD7rqtVuzPzhW8sKcL2E=;
        b=cm5ROswdREpoMM1+n4gLlmO84o9zRb8/5MQeV2+UzeAMo+vEBaehMxvS6TR0xMcM9z
         llB3SQqe/dol+8f1A2NgvchiCWVnpUd4LqQfuHWVUctjh6QIqIuizLlLPTi77mUXtZTL
         jBhlsoj4BiJO6eJEzlXx6anhFtysdfrRjteBVmxwYgYNU/n2GIZ2yWlc6dt0zSb7nKbb
         uiyBrHPyIGwe+T2eTZEwGRN4uN8uOb4dOHslUDY7VwMlLoVhgJS3GSvv/5IShoV/jb+Y
         JeBMqkYwiCmgFuOfEpr3aHugL5TT5K/f8ZqpgjauLF5DbyVdX324zUiyrdVDWeTiUs6Q
         79Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337671; x=1798942471;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zd5uMvFtyYA5ddervsDqXalvD7rqtVuzPzhW8sKcL2E=;
        b=URQVIC5I1vCnkKkwc8NkqAmy0P2rbh/UMbYaOtq/5koIuXtn6VWX39mnMzWH8p3mkm
         zLDWcUG276rZL4fP7X/zgnu0bs56d7jhrhmkWyTNkRyMQRLJaO1KNlT+T1H2qXhLZdHc
         eqLSXvaYHGfTareIIPu0egSDJS++QXzj7vYXkrmGmb/zxIhWzrqdgYY6eVm66yybBrXp
         +SS5qPp6BXGWRMNQu+/bXwJ6C9y3Zzo9DVB2HEMakVkhW8drd/tflyLlFYPy4WF0bLkO
         dLrS4KSKc10sSSvozZiiJyMByyd+c6kvTDmoX9ueeSfYVBeHvfHMZvpNp/js8cfUgJ70
         AJ2Q==
X-Forwarded-Encrypted: i=1; AL+hErG2nlMKcPEVyQ4sKYcYqQgq4u+ch5RCThPcE7c5t7yBa2wvM+Snso5c1Nwqc99DPeuZj0++LpwvnfEXD4Y8@vger.kernel.org
X-Gm-Message-State: AB4q+uELc7EHL9Hs1m60Y2xuOpDR3m6Rl/yKk8PzlBPMrqOzbF/I8Iem
	vSAAxJHr3UtEbTYXs9siQa+rdyuunBqAI5m2X316GTDQUJG3dF+g0+tYWQ8gdD9w
X-Gm-Gg: AZFdTZfkdVx88XeJJqhPLG+hozpqbu5qBfsGgamx5HiBO/puN8KCMAu62/n3Unqn7eX
	Pk3WxDwRSHuk0y47hnGEphFTEvC7Ej7wRoodZc21ToQ/G40JnvRMo+CxvJqtle7l+4Lm9H2tlkx
	iCwaGTbsW4AhtYgCsDjdwKRlmmEembuIsfyykvloxXMbx532yivKqpqfYcMA6K67XWuPprOYmtt
	yGufQ7kuLPBlCf4PMKM0JNbVIoUF0IrZGucoWvtiSk+w/S/rUy0k7mWHwzet+zH/aFpHJA/iPSc
	ARSy4413Se/6hg4TZv8TuKpF39oAmnopwO9ekAHEAttP7M6eCkGhVXrgDXYxNv2F114Kfiv+Xr2
	dCXRk1QoMDpSMbLMMu3Xd58wTHPOudaySkzqoxpHMBxM/wuKH7I7ZxJfs5VcV3WNkNsAql1dihC
	0EOfxh2udQDJULBHYqu+VVoRE9PCR7mJ4GfTnrpI2RKK6Z+mKtYl4yG13jPyj01q0EbkGxyL3sQ
	PHWx9yQBAANbs1c/jeybe3hLsPNJu6Hmxq7d0/8WIIdKSlM9fRZuJS4/lFFs5KE0KP3QnBJe1dq
	no+uUn5bAIvINSrRGii2LN1UCc+U4AjwPVwKsMeM56fAuFhhjmWiOnSGHRjIiwJGkve4rD7rocF
	v7TTEo+w7mr1xQVCRmXpZWg4P+/p0NBWZcutwX9MDK/JsMfwTQEW+Xoy1aJKRplXAoBF5DIFcdr
	ct4GGifXD8aZzJbSiZ8LNisqSmPPzC7/bgRO9noJnyK2f3bbwn6T6F
X-Received: by 2002:a05:6214:1c44:b0:926:5309:7c97 with SMTP id 6a1803df08f44-92653097e40mr206972516d6.20.1798337670986;
        Sat, 26 Dec 2026 18:14:30 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248fb96536sm161019866d6.4.2026.12.26.18.14.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 18:14:29 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
Date: Sat, 26 Dec 2026 21:13:58 -0500
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH v2] drm/msm/gem: Don't unmap shared buffers from a shared GPU
 VM on close
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
Content-Language: en-US
In-Reply-To: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

GPUs without per-process address spaces (a2xx to a5xx) use one VM,
gpu->vm, for every context. msm_gem_close() tears down the buffer's VMA
in ctx->vm, so when one process closes its handle, the mapping also
disappears for every other process that still uses the buffer. Userspace
caches the iova, so the other process keeps submitting jobs with an
address that is no longer mapped.

With a Wayland compositor this happens whenever a client exits while its
last buffer is still on screen. On a Samsung Galaxy S5 (Adreno 330),
starting and closing glmark2 windows under Hyprland gives a burst of

  *** fault: iova=         6ed87c0, flags=0

at addresses spread over the size of the closed window's buffer, then
"hangcheck detected gpu lockup", from which the GPU does not recover.

Newer GPUs are affected as well if creating the per-process VM fails,
because the context then falls back to gpu->vm.

Mark gpu->vm as shared, leave its VMAs alone in msm_gem_close(), and tear
them down when the last handle or dma-buf is gone. This can't be left to
msm_gem_free_object(), because the VMA holds a reference to the object.

Count handles and dma-bufs separately from vma_ref, which framebuffers
hold as well. They only need the VMA in kms->vm, and their cleanup should
not have to wait for the GPU.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
v1: https://lore.kernel.org/linux-arm-msm/cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com/

Changes in v2, after the Sashiko review of v1 and a comment from Derek
Ross:
- Mark gpu->vm as shared instead of looking at create_private_vm, so that
  the fallback on a6xx and later is covered. priv->gpu isn't used any more.
- Count handles and dma-bufs separately from vma_ref, so that framebuffer
  cleanup doesn't wait for the GPU.
- Check the count again under the locks, in case the object was opened
  again, and wait once more there for a submit that was in progress.
- Do nothing if the locks can't be taken, or if the object has no VMA in
  the shared VM.

The release of the last dma-buf can still wait for the GPU, as
msm_gem_close() already does.

Tested on an Adreno 330 only (Samsung Galaxy S5, MSM8974 Pro), on 7.3.10
with GPU runtime PM and an A330 power-up fix that isn't in mainline: 331
glmark2 windows opened and closed under Hyprland without a fault or
lockup, and the number of GEM objects stayed level. With PROVE_LOCKING, 19
more windows and no report. The fallback on a6xx and later is untested.
This version, on msm-next, is build-tested only (arm and arm64, W=1).

 drivers/gpu/drm/msm/msm_gem.c       | 76 ++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/msm_gem.h       | 19 ++++++++
 drivers/gpu/drm/msm/msm_gem_prime.c |  4 +-
 drivers/gpu/drm/msm/msm_gpu.c       |  1 +
 4 files changed, 96 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d146..eb41eecc36 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -45,7 +45,7 @@ static void update_ctx_mem(struct drm_file *file, ssize_t size)
 
 static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 {
-	msm_gem_vma_get(obj);
+	msm_gem_share_get(obj);
 	update_ctx_mem(file, obj->size);
 	return 0;
 }
@@ -59,7 +59,7 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	struct drm_exec exec;
 
 	update_ctx_mem(file, -obj->size);
-	msm_gem_vma_put(obj);
+	msm_gem_share_put(obj);
 
 	/*
 	 * If VM isn't created yet, nothing to cleanup.  And in fact calling
@@ -77,6 +77,10 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (msm_context_is_vmbind(ctx))
 		return;
 
+	/* Other contexts may still use the VMA, see msm_gem_share_put() */
+	if (to_msm_vm(ctx->vm)->shared)
+		return;
+
 	/*
 	 * TODO we might need to kick this to a queue to avoid blocking
 	 * in CLOSE ioctl
@@ -117,6 +121,74 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 #endif
 }
 
+/* Returns a reference to the shared GPU VM if obj has a VMA in it */
+static struct drm_gpuvm *get_shared_vm(struct drm_gem_object *obj)
+{
+	struct drm_gpuvm *vm = NULL;
+	struct drm_gpuvm_bo *vm_bo;
+
+	msm_gem_lock(obj);
+	drm_gem_for_each_gpuvm_bo (vm_bo, obj) {
+		if (to_msm_vm(vm_bo->vm)->shared) {
+			vm = drm_gpuvm_get(vm_bo->vm);
+			break;
+		}
+	}
+	msm_gem_unlock(obj);
+
+	return vm;
+}
+
+/*
+ * Get/put for the VMA in the shared GPU VM
+ *
+ * Userspace of any context may have cached the iova, so the VMA has to stay
+ * until the last handle and dma_buf are gone.
+ */
+
+void msm_gem_share_get(struct drm_gem_object *obj)
+{
+	atomic_inc(&to_msm_bo(obj)->share_ref);
+	msm_gem_vma_get(obj);
+}
+
+void msm_gem_share_put(struct drm_gem_object *obj)
+{
+	struct msm_gem_object *msm_obj = to_msm_bo(obj);
+	struct drm_gpuvm *vm;
+	struct drm_exec exec;
+
+	msm_gem_vma_put(obj);
+
+	if (atomic_dec_return(&msm_obj->share_ref))
+		return;
+
+	vm = get_shared_vm(obj);
+	if (!vm)
+		return;
+
+	/* Do most of the waiting without blocking other users of the VM */
+	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+			      MAX_SCHEDULE_TIMEOUT);
+
+	if (msm_gem_lock_vm_and_obj(&exec, obj, vm))
+		goto out_unlock;
+
+	/* The object may have been opened again before we got the locks */
+	if (atomic_read(&msm_obj->share_ref))
+		goto out_unlock;
+
+	/* Catch a submit that was still in progress when we waited */
+	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+			      MAX_SCHEDULE_TIMEOUT);
+
+	put_iova_spaces(obj, vm, true, "share_put");
+
+out_unlock:
+	drm_exec_fini(&exec);     /* drop locks */
+	drm_gpuvm_put(vm);
+}
+
 static void update_lru_active(struct drm_gem_object *obj)
 {
 	struct msm_drm_private *priv = obj->dev->dev_private;
diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a..74fb6edb63 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -137,6 +137,14 @@ struct msm_gem_vm {
 	/** @managed: is this a kernel managed VM? */
 	bool managed;
 
+	/**
+	 * @shared: is this gpu->vm?
+	 *
+	 * Every context uses it on GPUs without per-process address spaces,
+	 * and any context can fall back to it on the others.
+	 */
+	bool shared;
+
 	/**
 	 * @unusable: True if the VM has turned unusable because something
 	 * bad happened during an asynchronous request.
@@ -259,11 +267,22 @@ struct msm_gem_object {
 	 * torn down.
 	 */
 	atomic_t vma_ref;
+
+	/**
+	 * @share_ref: Number of open userspace handles and dma_buf exports.
+	 *
+	 * Like @vma_ref, but without the framebuffers, which don't use the
+	 * GPU.  When it drops to zero, the VMA in the shared GPU VM will be
+	 * torn down.
+	 */
+	atomic_t share_ref;
 };
 #define to_msm_bo(x) container_of(x, struct msm_gem_object, base)
 
 void msm_gem_vma_get(struct drm_gem_object *obj);
 void msm_gem_vma_put(struct drm_gem_object *obj);
+void msm_gem_share_get(struct drm_gem_object *obj);
+void msm_gem_share_put(struct drm_gem_object *obj);
 
 int msm_gem_prot(struct drm_gem_object *obj);
 int msm_gem_pin_vma_locked(struct drm_gem_object *obj, struct drm_gpuva *vma);
diff --git a/drivers/gpu/drm/msm/msm_gem_prime.c b/drivers/gpu/drm/msm/msm_gem_prime.c
index e1e74e9b7e..0df410d70d 100644
--- a/drivers/gpu/drm/msm/msm_gem_prime.c
+++ b/drivers/gpu/drm/msm/msm_gem_prime.c
@@ -47,7 +47,7 @@ static void msm_gem_dmabuf_release(struct dma_buf *dma_buf)
 {
 	struct drm_gem_object *obj = dma_buf->priv;
 
-	msm_gem_vma_put(obj);
+	msm_gem_share_put(obj);
 	drm_gem_dmabuf_release(dma_buf);
 }
 
@@ -91,7 +91,7 @@ struct dma_buf *msm_gem_prime_export(struct drm_gem_object *obj, int flags)
 	if (to_msm_bo(obj)->flags & MSM_BO_NO_SHARE)
 		return ERR_PTR(-EPERM);
 
-	msm_gem_vma_get(obj);
+	msm_gem_share_get(obj);
 
 	struct drm_device *dev = obj->dev;
 	struct dma_buf_export_info exp_info = {
diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 9c4b07ed4c..1de279a436 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -1016,6 +1016,7 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 		ret = PTR_ERR(gpu->vm);
 		goto fail;
 	}
+	to_msm_vm(gpu->vm)->shared = true;
 
 	memptrs = msm_gem_kernel_new(drm,
 		sizeof(struct msm_rbmemptrs) * nr_rings,

base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.98.0

