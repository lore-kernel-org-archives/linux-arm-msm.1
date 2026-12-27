Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345669;
	b=OgSt6g/vB6EZgD2EbMdJlaLIBnAJGzBijZJIWi2GY2/GDO+4RFOC9mMLTKPB3VyXJWIk
	 oRRFYR+Ldz1uMpuI7Vx5pPU0Ys3tqvvTVRUjj0PB9vOnFvy7tuQspCBwGTdQOjsZ1rkO1
	 ln/ARpwAFnC97jElAa51hPm5sqaf8NXf/L8TuR6t0j03JghAov1bOa7moeNgzPEG0sy82
	 IGLcDe4p4BgAh42qrwxPYc3ywsDxbSQoOfTTkt8LwwkKtSNQl/CW/tJf/+Vw5mmUIWjGG
	 CgJU4kzPzSPHSVRX7aIEShzd9cdfwdQwCzzZA0MMzuzbTafkIg1ZQIUvGgWz/v9a5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iszdOrAPNKFEAnHiXOteoJby6xuBqoYLzoc0VxvT0Fk=;
	b=Ct7TpoAUEG2cMWDMjPqXBPzYeeRud0FWML1O2iwl49Qm2KtrfN6ikdhKTN5/zvxBvgJ3
	 7Mz5+SGkc6VXo37i7jW4JsScX+IiVPJ0eXXQKrDmxns5oA+dRmWGH4ABU0Y995zsc1PRf
	 14jjwGMymyHvdgq2zvJLJBGlCWEtfRwnWUAnA6G5c3IWj/3mEm5WDSTUXNedLLNfKgN3k
	 bKii47kvFcNhBb9Hdv6G6rAc+To7vAvRhBTnxFUWSh6U15GqL/Ms3kVlynSQW89ToN33T
	 GKTtPhEAtN+KVihVQ+ZhrJNE7QiBI8ZsxxETY4dsbk3sRVYpxBcP+McZlU4/zdg4ukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0j/Umrtt";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DE8606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0j/Umrtt
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c649bfeb0so478507385a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798345667; x=1798950467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iszdOrAPNKFEAnHiXOteoJby6xuBqoYLzoc0VxvT0Fk=;
        b=0j/Umrtt1BGLD9ZGaxeWQoqfSdSJgcQ4oHoFz28kJbE6oaGzY/H8WJdn1/8PniB+VF
         MrFeXFsFot1B5XGud6z6aiqulkgP4H5jlOFU9hx+jL0+GIy+LloGKXMDyrwQWxEyKhKx
         Tvaa7l7Aaa3r1Zc4YbLQJdnLpqANfnyjUEYbsfgd3w2G07jArgI8JLJ+BNTYPV+ecA9c
         NGIIUKQ4nD/hDZNmWaF/UBs7+cZ6ieCk057zV2pwhlYg07GSwRUraZ349I983c1jWJe/
         4Cs/Xo3JeQhT1MRn608HpOqGbU40t0ySEXu4ILG+Fflk822WtYv21z6iECwxF3XNCPGQ
         Mqpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798345667; x=1798950467;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iszdOrAPNKFEAnHiXOteoJby6xuBqoYLzoc0VxvT0Fk=;
        b=v5of3HYophDfTb72u02PoQLIUsto5o30mR7ZqH4eomlv9q+0O0a1ZlRSa1q8hhcIWP
         RuoU7Qpj+tyI18++uI5L2b6UyfCP2SxK3y+U/N1DVae+RKBPN7wJMv5z2jdJLBK9YUu4
         l29774uzF9E+1oiu79ANp4UrSG8O7NkKaYsJFYNGcLveccGX/MqUfzlYEXQ2Sx4O4BtM
         MRR0Bn1TSTb6Ba/ZOPQcSZdoKAjEhTOJ1WwdAJamo5+lvpRR3B+rgTyz/KPa0bUhBNtv
         v32Enx/Udbi6McRjtN6OAb11jeeErpo87dXLq7AaQ1I5rFApcqztB2Kq4KK5rYS4KbYr
         ixYQ==
X-Forwarded-Encrypted: i=1; AL+hErH0pp9GTRyPgM7Rk+S7LC60BGjm+0Gm6pqvg19CqZ88PThpqOU2d07SnFvSQu95MjC8S2CQOu5dy4Ao/M0H@vger.kernel.org
X-Gm-Message-State: AB4q+uHz+kkBKZxMHcVDiQMBGzT6/kGKo3kL7mLpg/uyJvhfO5YNr3Og
	0j3x0XzwXRLFn2oddPtr3waOt9/7RXGFeaulLkiPV7+42llin/jevrnV
X-Gm-Gg: AZFdTZcgtQKd9wAxjml+Ghp5N7TZiqy2u7jbHVkgWwP1iiTTm/HviFuykIBtrOAAMWu
	NonqFNZe/+mX/6roRsl1ch6tEs5Z4TXMG/CSCwIWCcCm0Ovvg6GAHmOE58V5OIET7OgU33N+Y0X
	L6kT998IJqLcA5hXAYabKbbNtd5xxuKutL1NsRJCHXKDcBFPRakNeB4yk46zsK+oYyRrcgnUP73
	EmAUKOlUgRJyLRAMTolejP1BXXIvIm0ewbPqR+KYnJkdQiLdtX3tx0KfdpIflcqbT82oWFWQne+
	XclWTqc08UtaTIRVadaQDYZY+EcFSMA1hQncBSzdHp3NCklcXsNz4St2IxcpesvxJh+5mQ38ozI
	l6rPB2MvHXb0heopzOevdw3GQO/Xis9Km8wuKSdqEVKjTGcd4++TIwgW9OuUca4zf5uB8FH2bIS
	jq8B73c+BPQ35kltpGdVKcxU9Kzy6p8g33VoVI0WrU+BhGF2mNeDvIZS9brb+vIwphUE7eNc3vq
	vewZ9K11roPmmyoHx63OIBpx9plo8hvhOsZZoRSHPhNh7nG2AfSnxVeZfFVm1jvR4A33f/LPYJA
	dzcMUy51NLsgJO2HkKZfisJ6RDwsND1fFBR36zKvqUYDDr5W7gNsR7Lh4/cejRkZB+39lwQMh1w
	mj0Ff5kCnOLJxxZMKiDO7VEPJaQQvhjREpFNpkUkcP7ZIUD6Qmer5HbcJScKy6MlW9PWKA7zBK9
	BmU5eQ7o8mu9xd1RE3tZD1fFid3SBv1zlW9MzIqxCZRVJfR84XJ4y0
X-Received: by 2002:a05:620a:17ab:b0:954:16db:36e8 with SMTP id af79cd13be357-9562c9bdda9mr3206498685a.48.1798345667110;
        Sat, 26 Dec 2026 20:27:47 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9527177d31bsm1785937685a.9.2026.12.26.20.27.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 20:27:46 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Date: Sat, 26 Dec 2026 23:27:14 -0500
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
Subject: [PATCH v3] drm/msm/gem: Don't unmap shared buffers from a shared GPU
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
References: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
Content-Language: en-US
In-Reply-To: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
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

A submit or GET_IOVA that races with the last close could create the VMA
again after it was torn down, so refuse that in the shared VM, as if the
handle had been closed first.

Also take the reference for a dma-buf only after the export succeeded, so
that a failed one doesn't leave the VMA behind.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
Please don't use v2, it can deadlock: it waited for the GPU with the
object lock held, which gpu->worker needs to retire a submit. Thanks to
the Sashiko review for finding it.

v2: https://lore.kernel.org/linux-arm-msm/4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com/
v1: https://lore.kernel.org/linux-arm-msm/cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com/

Changes in v3:
- Only wait without locks held.
- Refuse to create or use a VMA in the shared VM once the last handle is
  closed. A submit or GET_IOVA racing with the close could create it again
  after the teardown, and nothing would have freed it.
- Drop the last reference under the object lock, and use share_gen to
  notice that the object was opened and closed again during the wait.
- Take the reference for a dma-buf only after the export has succeeded.

Not changed:
- The release of the last dma-buf can still wait for the GPU, as
  msm_gem_close() already does.
- If the locks can't be taken (-ENOMEM), the VMA stays and warns.
- The lock in the last put isn't new contention for per-process VMs,
  msm_gem_close() takes it there as well.

Tested on an Adreno 330 only (Samsung Galaxy S5, MSM8974 Pro), on 7.3.10
with GPU runtime PM and an A330 power-up fix that isn't in mainline. A
stress program races submits with the last close and with a reopen
through a dma-buf. With v2 it deadlocked in the second run, in less than
a minute, as the review predicted. With v3 it did about 7800 rounds
without a deadlock, fault, lockup or leaked object, and in one of the runs
36 submits were refused after the last close. 92 glmark2 windows under
Hyprland were fine as well.

With PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_LIST, v3 did about 1400
more rounds and 8 windows without a report. The CPU clock driver was left
out there, because it triggers an unrelated lockdep report at boot.

The fallback on a6xx and later is untested. This version, on msm-next, is
build-tested only (arm and arm64, W=1).

 drivers/gpu/drm/msm/msm_gem.c       | 107 ++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/msm_gem.h       |  27 +++++++
 drivers/gpu/drm/msm/msm_gem_prime.c |  11 +--
 drivers/gpu/drm/msm/msm_gpu.c       |   1 +
 4 files changed, 137 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d146..c949dd2b3b 100644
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
@@ -117,6 +121,82 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 #endif
 }
 
+/* Returns a reference to the shared GPU VM if obj has a VMA in it */
+static struct drm_gpuvm *get_shared_vm_locked(struct drm_gem_object *obj)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	msm_gem_assert_locked(obj);
+
+	drm_gem_for_each_gpuvm_bo (vm_bo, obj) {
+		if (to_msm_vm(vm_bo->vm)->shared)
+			return drm_gpuvm_get(vm_bo->vm);
+	}
+
+	return NULL;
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
+	unsigned int gen;
+
+	msm_gem_vma_put(obj);
+
+	/* Fast path, this isn't the last one: */
+	if (atomic_add_unless(&msm_obj->share_ref, -1, 1))
+		return;
+
+	/*
+	 * A submit that had the obj lock before us has added its fence by now,
+	 * and later ones fail in get_user_vma_locked().
+	 */
+	msm_gem_lock(obj);
+	if (!atomic_dec_and_test(&msm_obj->share_ref)) {
+		msm_gem_unlock(obj);
+		return;
+	}
+	gen = ++msm_obj->share_gen;
+	vm = get_shared_vm_locked(obj);
+	msm_gem_unlock(obj);
+
+	if (!vm)
+		return;
+
+	/*
+	 * Don't wait with the obj lock held, retiring a submit needs it.
+	 */
+	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+			      MAX_SCHEDULE_TIMEOUT);
+
+	/*
+	 * If the object was opened again in the meantime, then the VMA may be
+	 * in use again, even if it was closed since then.  The last one to
+	 * close it tears the VMA down.
+	 */
+	if (!msm_gem_lock_vm_and_obj(&exec, obj, vm) &&
+	    !atomic_read(&msm_obj->share_ref) && msm_obj->share_gen == gen)
+		put_iova_spaces(obj, vm, true, "share_put");
+
+	drm_exec_fini(&exec);     /* drop locks */
+	drm_gpuvm_put(vm);
+}
+
 static void update_lru_active(struct drm_gem_object *obj)
 {
 	struct msm_drm_private *priv = obj->dev->dev_private;
@@ -528,10 +608,27 @@ void msm_gem_unpin_active(struct drm_gem_object *obj)
 	update_lru_active(obj);
 }
 
+/*
+ * For objects that userspace looked up by handle.  If the last handle was
+ * closed since then, msm_gem_share_put() may be done already, and nobody
+ * would tear down a VMA that is created in the shared VM now.
+ */
+static struct drm_gpuva *get_user_vma_locked(struct drm_gem_object *obj,
+					     struct drm_gpuvm *vm,
+					     u64 range_start, u64 range_end)
+{
+	msm_gem_assert_locked(obj);
+
+	if (to_msm_vm(vm)->shared && !atomic_read(&to_msm_bo(obj)->share_ref))
+		return ERR_PTR(-EINVAL);
+
+	return get_vma_locked(obj, vm, range_start, range_end);
+}
+
 struct drm_gpuva *msm_gem_get_vma_locked(struct drm_gem_object *obj,
 					 struct drm_gpuvm *vm)
 {
-	return get_vma_locked(obj, vm, 0, U64_MAX);
+	return get_user_vma_locked(obj, vm, 0, U64_MAX);
 }
 
 static int get_and_pin_iova_range_locked(struct drm_gem_object *obj,
@@ -596,7 +693,7 @@ int msm_gem_get_iova(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 	int ret = 0;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, vm);
-	vma = get_vma_locked(obj, vm, 0, U64_MAX);
+	vma = get_user_vma_locked(obj, vm, 0, U64_MAX);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
 	} else {
@@ -639,7 +736,7 @@ int msm_gem_set_iova(struct drm_gem_object *obj,
 		ret = clear_iova(obj, vm);
 	} else {
 		struct drm_gpuva *vma;
-		vma = get_vma_locked(obj, vm, iova, iova + obj->size);
+		vma = get_user_vma_locked(obj, vm, iova, iova + obj->size);
 		if (IS_ERR(vma)) {
 			ret = PTR_ERR(vma);
 		} else if (GEM_WARN_ON(vma->va.addr != iova)) {
diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a..263617d50e 100644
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
@@ -259,11 +267,30 @@ struct msm_gem_object {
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
+
+	/**
+	 * @share_gen: Incremented when share_ref drops to zero.
+	 *
+	 * Tells msm_gem_share_put() if the object was opened and closed again
+	 * while it waited for the GPU.  Protected by the obj lock.
+	 */
+	unsigned int share_gen;
 };
 #define to_msm_bo(x) container_of(x, struct msm_gem_object, base)
 
 void msm_gem_vma_get(struct drm_gem_object *obj);
 void msm_gem_vma_put(struct drm_gem_object *obj);
+void msm_gem_share_get(struct drm_gem_object *obj);
+void msm_gem_share_put(struct drm_gem_object *obj);
 
 int msm_gem_prot(struct drm_gem_object *obj);
 int msm_gem_pin_vma_locked(struct drm_gem_object *obj, struct drm_gpuva *vma);
diff --git a/drivers/gpu/drm/msm/msm_gem_prime.c b/drivers/gpu/drm/msm/msm_gem_prime.c
index e1e74e9b7e..90e750449a 100644
--- a/drivers/gpu/drm/msm/msm_gem_prime.c
+++ b/drivers/gpu/drm/msm/msm_gem_prime.c
@@ -47,7 +47,7 @@ static void msm_gem_dmabuf_release(struct dma_buf *dma_buf)
 {
 	struct drm_gem_object *obj = dma_buf->priv;
 
-	msm_gem_vma_put(obj);
+	msm_gem_share_put(obj);
 	drm_gem_dmabuf_release(dma_buf);
 }
 
@@ -91,9 +91,8 @@ struct dma_buf *msm_gem_prime_export(struct drm_gem_object *obj, int flags)
 	if (to_msm_bo(obj)->flags & MSM_BO_NO_SHARE)
 		return ERR_PTR(-EPERM);
 
-	msm_gem_vma_get(obj);
-
 	struct drm_device *dev = obj->dev;
+	struct dma_buf *dma_buf;
 	struct dma_buf_export_info exp_info = {
 		.exp_name = KBUILD_MODNAME, /* white lie for debug */
 		.owner = dev->driver->fops->owner,
@@ -104,7 +103,11 @@ struct dma_buf *msm_gem_prime_export(struct drm_gem_object *obj, int flags)
 		.resv = obj->resv,
 	};
 
-	return drm_gem_dmabuf_export(dev, &exp_info);
+	dma_buf = drm_gem_dmabuf_export(dev, &exp_info);
+	if (!IS_ERR(dma_buf))
+		msm_gem_share_get(obj);
+
+	return dma_buf;
 }
 
 int msm_gem_prime_pin(struct drm_gem_object *obj)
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

