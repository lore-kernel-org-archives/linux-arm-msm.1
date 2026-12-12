Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035683;
	b=F3DJ/rZagawSH8Cb3cEjfTxtyzTl2pRC9E5pbj/oG9Lxn0BYnSmuGfc3ggil/NwoJf1E
	 M1c7a7FLva8UrV7msrZAGClGuRsMd+IyuTINnGTuxLNGOZ2PfMv7xzLCn7e4IAntjrAKr
	 zY7NSkOJmJNjCUZk/nUv0Gc7cldC+pEChqHQrieiB7Ta5okM+PiozEE2gzlHLfLDWrm/k
	 JfMctjAnihXl2UPB4ktu08SbiCYrTbhQsqpmWw4/r116rTteYoiIxiSlyOIkjHyk/O6gN
	 hPiPWBDnxdX2L+ZnD9TBhs2CK4y8z7IXG92nio0kxQe+LEj6I6UpilOnxiryd/V1agw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/GIP3as2hBBseqFd0lyeIJs2+on5sKoQ90TC71AZ0N8=;
	b=Rwwn5P0QG/gdV8H1WkZluIocREAiIY+M7wJsIJhlrz8SBP2ThCQudvLCRb9b1aACzg60
	 o9zShD/TE2ITU7ex0hpkncGAw7RXsAP9Bm0FqHPxmTZ0WxGJRW6w55UzqcL3VMdplCJnE
	 HNl6gDFg83XfFu5dTF8kS74FrZ0eogbisXZwig7K+JhVPYurC/ky6xR9TNnOqiHude+A9
	 ppmy0l5JP9qqsBvj6HKlQTSQ27/ltTbMBaoqpk0sGUZPqkn68WkA6n9Q/VuiQUnxXrl8O
	 6NO7b/UhxefGmHb3gKIIa1COiOIDzE4KWvqiLHhTAMhk3F1fuzjeBei5bNPTuZ1ZW5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XESmf1xK;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B77E606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 00:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B77E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XESmf1xK
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso133727a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797035682; x=1797640482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/GIP3as2hBBseqFd0lyeIJs2+on5sKoQ90TC71AZ0N8=;
        b=XESmf1xKdiB+Hqk+cqU9LYMoaY9xtignKbRnoWxKElXJ3w6kuxiB0BYGb2ArD1mA31
         RwDBNrKQTrfkBH5SjxIlRVuq83Dy5xFvd6iEfhRaqC2WsgZwuL/NRfcV2rF5QJLmUt00
         TaFWwYe6H/KBXVZc2nguqEbVlB3FxD3YHgCAyuvAw+uvT0JN+WM8FxmVe4a+5uQ3cvUQ
         +PdP/ILXK5S+01s6x9bQYEqA3C+w7gZdxeAVknZU7kZq24bfWpNPbA4XxLXjhLQV7Vnp
         2Iw8Rh7wfgbvWhEhYCguPsWCqLReoN1YdVtiS8oB3E/6pHnrfzvCsXTTeY8e6KC6tWo5
         ZXzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035682; x=1797640482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/GIP3as2hBBseqFd0lyeIJs2+on5sKoQ90TC71AZ0N8=;
        b=nabekYIu+/eJ+OH1UJdhN3qSdwlzy9XP0U/ipXRLwWY33WSp76BgaaThWhKiGLK8CL
         LZf9OIgucNa8RbNfPcOEx+EZn5kMazAieo3sqpoyKwpsiDc8XcnUsuj1LzxGE+UYcmIH
         Kg98kTAg42sotpkX9sji4thd8dH4WSnd/qYZAnVCNfj7WE7oJiC5XJ9de9a6cbUluocI
         00qeiBIca4+PMo5qUPvVvE5Z4CnjCwHV5otI3h0a/pEu14DNlEwjCQp0U8g0MBzZz57l
         HYWw1herjzo5LIZ7WPKJ/Hzz32hb+/AlC2H/U+6zhNqXZYnvk0w1j1O9PnsMf3PRRi5u
         FhbA==
X-Forwarded-Encrypted: i=1; AL+hErEMrNDRXEbOoTz+VdB4mfJpvLHnxYmWL00w92qp3+i+bTKeYPIrrPp3hgI8/ByoeVHi1GBgZIV/3ih59S6Z@vger.kernel.org
X-Gm-Message-State: AB4q+uGbJANunEeUnbi3jSxfUifdnHTbMMbalvsSiPwZ2KUzRucg7ST/
	moqC6qrDxWoas6m43MPM77uMmp3eFUwDYNBddq3S3IIGgSXSxFevJ2/E
X-Gm-Gg: AZFdTZe5yxA1vElVyFnxInISe8bmGeCwL0A2nq0Qv8K0T81dAvKtTzvOPMFfYlhlCfu
	hinRzDaVsa8coEAbk52XyXG5/VYk16RB07q06EGz8LdSpzH/upILYv+hCALMCcwijirDQYJ1b6P
	ftHn4wksLD+7OVx36O75U236e4+typsXubK0A0p+xJ1uhWUz8pdQgjLHYnnT/O2mZZj3dF0Wqna
	WyNCl6L/2nCMmf54oCRw6CR1XVYVMNrHhix6Wh0a0bp8cDjA/WnkGIJcrjwISmaCLCcbBFN8c3d
	A53Eywwrzx2EWT/XrQf4xbUMudI1KV5ielex9paZYuqngc4szx5P5EJS1pzyFuP3YwBqL6qM6a1
	JZjMOX0VxvmJP0AWr/eiz+sz3tnA/8Ly6DVCRb2P372ZVm3Ol33E6snqjz/KKlJUk/NwuhPOLZG
	xuShz3pg7HVt3K04rvh615uhHNuNWtZPt+OiKuNIpqKZM5RMkZptEUq+9zlMkbjsVgYDRFkrlnU
	LSraZimCeWOfIyL3A3Xc9cnWCZAL8++2SzBdwuepY6QCDNALOvO9L7m6knrvdXNYpHDcAcDXuBh
	VoADT4hmw5cdtXlEkBj5Tj2MGAbdu8O/V0ADxu9XogI3XX+Q99n5kPj3PrsLkFAN4WGESyS5xI5
	ECYo=
X-Received: by 2002:a17:90b:388c:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b8dcd9382dmr883081a91.1.1797035681810;
        Fri, 11 Dec 2026 16:34:41 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a3606dsm2714396b3a.54.2026.12.11.16.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:34:41 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v7 2/4] drm/msm: Release the pins and ops of a killed VM_BIND job
Date: Sat, 12 Dec 2026 09:34:21 +0900
Message-ID: <20261212003423.999-3-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212003423.999-1-arpe1618@gmail.com>
References: <20261212003423.999-1-arpe1618@gmail.com>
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

msm_vma_job_run() applies the pgtable updates that vm_bind_job_prepare()
queued for a VM_BIND job, drops the GEM object references that
vm_op_enqueue() took for them, and unpins the BOs of the job. When the
entity of a job is killed, e.g. on SIGKILL while the process exits, the
scheduler frees the job without running it. msm_vma_job_free() then
frees the queued ops without applying them and without dropping their
references, and leaves the BOs pinned. Besides the leaks, the VM no
longer matches its pgtables: for example, the pages of a VMA that was
unmapped from the VM are still mapped.

The scheduler only frees a killed job once its dependencies have
signalled and the job queued before it on the same entity has run or
been killed, so the jobs that it depends on, and those queued before it
on its entity, have run and applied their updates by then, unless they
were killed themselves. In msm_vma_job_free(), apply the queued updates
the way msm_vma_job_run() does on error: skip the maps, but apply the
unmaps, so that the references that the ops hold are only dropped once
their pages are unmapped, and mark the VM unusable. Killed jobs can be
freed concurrently, but as they only unmap, their order does not
matter. If one of the unmaps comes before the map it undoes, which a
job of another queue has not applied yet, that map is skipped, as the
killed job marks the VM unusable under mmu_lock before it drops the
lock. Move that part of msm_vma_job_run() into a helper for this. Also
clear bos_pinned once msm_vma_job_run() has unpinned the BOs, as
msm_job_run() does for submits, and unpin the BOs of a job that still
has them pinned, taking the object lock, as the job's fence does not
keep them busy anymore.

The scheduler signals the fence of a killed job before it frees the
job, so a job that waits for it can apply its updates first. A map into
a range that the killed job still has to unmap then fails, as the pages
are still mapped, and marks the VM unusable.

msm_ioctl_vm_bind() frees the job when the ioctl fails, without waiting
for its dependencies or the previous jobs of its queue, so the queued
updates of such a job must not be applied. Move the freeing itself
into vm_bind_job_free(), and call that directly from there.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214234@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
v7: no longer calls msm_gem_vm_unusable() after
vm_bind_job_apply_ops(job, -ECANCELED), which already marks the VM
unusable under mmu_lock. So the VM log, if enabled, is no longer dumped
for killed jobs, which are not failed pgtable updates. Otherwise
unchanged since v5.

At commit 2e6a8a1fe2b2, msm_vma_job_run() still unpinned the BOs under
the object lock, and msm_gem_vm_unusable() did not exist yet, so older
stable trees need an adapted backport.

Julius Bairaktaris' "drm/msm: Keep objects of queued VM_BIND unmaps
busy", now in msm-next, keeps the objects of queued unmaps busy with
the job's fence. For a killed job, the scheduler signals that fence
before it calls free_job(), so these objects are no longer busy for the
short time until this patch applies the unmaps. Patch 3 keeps them
pinned until then. Without this patch, the unmaps of a killed job are
never applied.

Not addressed here, as before this patch:
- The error path of msm_ioctl_vm_bind() still frees the queued ops of a
  failed job without applying them or dropping their references. Their
  unmaps could only be applied after the job's dependencies and the
  previous jobs of its queue, i.e. by queuing the job anyway.
- The issues in the error handling of vm_bind_job_prepare() that
  Sashiko listed for v2: a VMA left in the VM when vm_op_enqueue()
  fails, which a later remap of a MAP_NULL area turns into a NULL
  dereference, and the vm_bo reference in msm_gem_vm_sm_step_remap().

 drivers/gpu/drm/msm/msm_gem_vma.c | 94 ++++++++++++++++++++++++++-----
 1 file changed, 81 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 9b641fae5f1e..27aaabf8bb83 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -713,16 +713,17 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
 	.sm_step_unmap = msm_gem_vm_sm_step_unmap,
 };
 
-static struct dma_fence *
-msm_vma_job_run(struct drm_sched_job *_job)
+/*
+ * Apply the pgtable updates queued for a job, and drop the references that
+ * the ops hold.  If ret is an error, or one occurs, the remaining maps are
+ * skipped, but the unmaps are still applied, as the pages they unmap must
+ * not be freed while they are still mapped.
+ */
+static int
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
-	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
-	struct drm_gem_object *obj;
-	int ret, err;
-
-	vm_dbg("");
+	int err;
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
@@ -732,7 +733,8 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	 * pgtable updates of the VM, so that once it is set, the maps of every
 	 * job that runs later are skipped.
 	 */
-	ret = vm->unusable ? -EINVAL : 0;
+	if (vm->unusable && !ret)
+		ret = -EINVAL;
 
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
@@ -779,6 +781,21 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	vm->mmu->prealloc = NULL;
 	mutex_unlock(&vm->mmu_lock);
 
+	return ret;
+}
+
+static struct dma_fence *
+msm_vma_job_run(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+	struct drm_device *dev = job->vm->drm;
+	struct drm_gem_object *obj;
+	int ret;
+
+	vm_dbg("");
+
+	ret = vm_bind_job_apply_ops(job, 0);
+
 	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
@@ -789,16 +806,23 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	job->bos_pinned = false;
+
 	mutex_unlock(&dev->gem_lru_mutex);
 
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
+/*
+ * Free a job, whether it ran or not.  Ops that are still queued are freed
+ * without being applied.  Their object references are not dropped, as the
+ * pages of their unmaps may still be mapped, but note that this does not
+ * keep the shrinker from purging or evicting those objects.
+ */
 static void
-msm_vma_job_free(struct drm_sched_job *_job)
+vm_bind_job_free(struct msm_vm_bind_job *job)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
 
@@ -806,7 +830,20 @@ msm_vma_job_free(struct drm_sched_job *_job)
 
 	atomic_sub(job->prealloc.count, &vm->prealloc_throttle.in_flight);
 
-	drm_sched_job_cleanup(_job);
+	drm_sched_job_cleanup(&job->base);
+
+	/*
+	 * A job that was killed before it ran still has its BOs pinned.  The
+	 * job's fence does not keep them busy anymore, so take the object lock
+	 * to unpin them.
+	 */
+	if (job->bos_pinned) {
+		job_foreach_bo(obj, job) {
+			msm_gem_lock(obj);
+			msm_gem_unpin_locked(obj);
+			msm_gem_unlock(obj);
+		}
+	}
 
 	job_foreach_bo (obj, job)
 		drm_gem_object_put(obj);
@@ -832,6 +869,32 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	kfree(job);
 }
 
+static void
+msm_vma_job_free(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+
+	/*
+	 * A job that the scheduler frees without having run it was killed,
+	 * e.g. because its entity was destroyed.  Its queued updates were
+	 * already applied to the VM's address space, but not to its pgtables.
+	 * The scheduler has waited for the job's dependencies, and for the job
+	 * before it on the entity to run or be killed, so apply its unmaps now,
+	 * before the references to the unmapped objects are dropped.  This
+	 * also gives up on the VM, as its maps are skipped.  Killed jobs only
+	 * unmap, so the order in which they are freed does not matter.
+	 *
+	 * The scheduler signals the fence of a killed job before it frees the
+	 * job, so a job that waits for it can apply its updates first.  A map
+	 * into a range that this job still has to unmap then fails, and marks
+	 * the VM unusable.
+	 */
+	if (!list_empty(&job->vm_ops))
+		vm_bind_job_apply_ops(job, -ECANCELED);
+
+	vm_bind_job_free(job);
+}
+
 static const struct drm_sched_backend_ops msm_vm_bind_ops = {
 	.run_job = msm_vma_job_run,
 	.free_job = msm_vma_job_free
@@ -1672,8 +1735,13 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	}
 
 	if (!IS_ERR_OR_NULL(job)) {
+		/*
+		 * Not msm_vma_job_free(): the job's dependencies and the
+		 * previous jobs of the queue may not have completed, so its
+		 * queued updates must not be applied here.
+		 */
 		if (ret)
-			msm_vma_job_free(&job->base);
+			vm_bind_job_free(job);
 	} else {
 		/*
 		 * If the submit hasn't yet taken ownership of the queue
-- 
2.43.0

