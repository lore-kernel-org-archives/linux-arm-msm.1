Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165110;
	b=VpjytzyHeGz3I0N1cO/vMIcG3NCkNyK6y3BwIT9Pm0Gz6tmoLp4UBAZw9biBoM6thT1C
	 sTeWg9yz7i+j+rvZe/CS9mUPSBOqOn0Rr/04g1nqAPV2gZZdcDkBZv2dNWZcsN4eguma5
	 zKMp1dksnZ///RpT+QCS6S4R+KvJW7Dwq6vx3fKpyocKWqsuKFxKrtjRDZ80W29awF5Yk
	 az5d5ZCeFrJHNweloVF/RxvxekhHo4aCSXdmqwt2uAi9n730ZODXlkEXaWp5xlnGjfC+i
	 h5NWCWPB7eRUYGxtqnpe47lw9EGyym8P9t3o/zjojjMdueJPkoYRux+9QVlV1sjud3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=py1UzRufrmdUx8B/Tj+b6LD6REjYhdWOjf9XAgYcqL8=;
	b=bO7JF3K9S3vwVafw1YRiEL8II5W5jOtDLzlGFnrFP0wUxi+29a2M/ZnFvelf0woOwUIj
	 xXb4gaPvxX+9XUf+qGG5Lp2LKzwn980dT4QRG3JMD1B51wFtUJ8aDD9UloZBOo3jOzX71
	 dkIPue3WZ0DgirqUi57sw6LL3Sn4bXHclMafwg40Mg45dvVfZOtPtsL23L84UOakP9XQ6
	 QNfVWGLuSrCPr6WE3WhYiTvodxMjgEy5W89tV5PUhTEF1Bfy03tvM5Hn6/x1/OhohZiYZ
	 fwi3LOPou/CetUQm2MCR1YoR+0IULLrXT7I01WjWqwTKz3W5FR2f6rnNSL5SkF1epFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6QfPR8S;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD817606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 12:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD817606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6QfPR8S
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0b8a221acso3857185ad.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 04:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165109; x=1797769909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=py1UzRufrmdUx8B/Tj+b6LD6REjYhdWOjf9XAgYcqL8=;
        b=k6QfPR8SZQ67i5GVASPr56J1gbV/rw2f2IgL5nDC0di8StnkIlqTbxbmdG2VLpugjG
         CXuqJ214SR2ZrxegNfwqTvllbzIsEYJ+Aw7DuO4Fw8xoXCOTt+fxWtqLHd41t4nDd5d/
         +kSZU/euzRchtAd8tJs8VK25b+ZQHOPo+vKjyHWuJ4R6IawLoCJPMhoappcXwZGSPZtA
         ohdD/9K++IRozgLruzc4B1HtnK+BdRF2904Odh10Faeh3gs80RDk0So9QBWtwi/C/C7Z
         aX4e20QuyM2v0HPRklljTkRclbR9S1btjDB5E5Fn62Huu0cQty3SO6JtRlC3FxbhuwfJ
         Sp9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165109; x=1797769909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=py1UzRufrmdUx8B/Tj+b6LD6REjYhdWOjf9XAgYcqL8=;
        b=j4b2+r2Uxq1i1OTCy8EQHcdwjSqokfQ4nbIkn8h5wN4LF6H99YNIyGZ6juqHGFSYtw
         ZoyEwAksUpdXUl6/fOoh4LAv+r6/epCgIIcCDn1rr82qZJYVIpt0xbLNE/f4ZaQjbqKy
         broxa+XmbtyHp2sLy6AAAEDssafvWniFOAFVxQUVRwJApjamdZrEasSmRdurq+z/25o0
         UOR95fu2DeXGhxNi2HkaYrR3czAoL97E/mMWi7hqhjRXiCpoCyXDZo6O1lr1TkDwAhNo
         pImu4+fxBEMFcxBw2FP/fFTRTGPwhvnyUPqlhG545GNkKoHWZcZIcX7z73X79cvauMpP
         r//g==
X-Forwarded-Encrypted: i=1; AL+hErHgsd4aevj7KUIhxhmzqHNk8r8fLXTv844aB9w+hTPRaLfaUlnL7cc++wBIseEUPITGtbBkM/YEwaSYgmxi@vger.kernel.org
X-Gm-Message-State: AB4q+uFM/XLyjq6we4iQcMD5xWoe3HhLTcwsUfEGv0UksEgUWEx0I5Ll
	9Xgn+ULoSN99/3+F6HGfCPN4R8xPi9H9vsrWQhFyNYPrd/BgTQNiADHz
X-Gm-Gg: AZFdTZdmM9g5yQmsfhlAeGzt4pifRwEebvrZs0eQ/FPpuqkJiXp0L2CpU9KLuBONoo9
	96SOHEGqvHF7pck/Gd8LUdzfTHo2yVfSL4IwRfDhDA3sWyEOJA/smfny/kaNwS/zdzgOKejX0ds
	SJQF1cYiR50UYSgP2L+c84H+WeVeg1fLTsytPoT26Q4dbvmP2cym56kCejCkguRXyFyrHJWuXHc
	H+YGbz7QMiKOz0FecEKYYcHKkfVJNTwJWamAxf4ggwRcvHVwS0L5ji0m4OBH0bffrls1ob1ccq8
	K6uVaHuuy8tVKnaSzQ/FtALMohGjdJcs2s2uGZyGrLb8reHK62zTey1FRFEEteUB2yew13mMpeZ
	z21JZsS/w5KZ+ZWsXz+zNHMlfW7a1VALJtbgdjNcLZRUfWULVtb3n8gvZjYT22p3cN5Nt8eNwJK
	W5Iu4lEBboWfASAcM3Tu03JywilfGWXYKccZiwc7y/AVABOlVpKFNmPd78wXMxG7wF3EG4jGvYK
	onbuLuxCqS7v76nt+G6atRKsi8RYkQ7G3kGzXZayCSYVuwkwetRsBubMLAuDkvv7nPWdQBIcyby
	A3i2+VMnAZf3eseCVhtdfXLNMd3ZXKWoALtRIjGLz28atj7MTZ20CrupLCsjUohhXpBA0x4G9YC
	dYL0=
X-Received: by 2002:a17:90b:3c09:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8c939a39amr10483782a91.2.1797165108824;
        Sun, 13 Dec 2026 04:31:48 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:48 -0800 (PST)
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
Subject: [PATCH v9 2/7] drm/msm: Release the pins and ops of a killed VM_BIND job
Date: Sun, 13 Dec 2026 21:31:25 +0900
Message-ID: <20261213123131.1149-3-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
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
Unchanged since v7, which no longer called msm_gem_vm_unusable() after
vm_bind_job_apply_ops(job, -ECANCELED), as that already marks the VM
unusable under mmu_lock. So the VM log, if enabled, is no longer dumped
for killed jobs, which are not failed pgtable updates.

At commit 2e6a8a1fe2b2, msm_vma_job_run() still unpinned the BOs under
the object lock, and msm_gem_vm_unusable() did not exist yet, so older
stable trees need an adapted backport.

Julius Bairaktaris' "drm/msm: Keep objects of queued VM_BIND unmaps
busy", now in msm-next, keeps the objects of queued unmaps busy with
the job's fence. For a killed job, the scheduler signals that fence
before it calls free_job(), so these objects are no longer busy for the
short time until this patch applies the unmaps. Patch 5 keeps them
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

