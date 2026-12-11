Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981394;
	b=FrzC2K6BOnAeCu7Hp9IgU/lzmI53fwBU7a0ZdQxxDLqgv3IU4yHH7y4d/Y44mpH72l5y
	 ShhTvp2vr5RO4vTeAOsIq0IjLJCsw0/iokVlgVT+RI6lGXdJ8jCqEWJ3TK9pCQtxgRJCJ
	 3F88SRFOVuRrr9kLxadIngTXoKW9FIc4SU9TrO/wqgLxowDjHPS3QcwSpkUPhUSA2uBmi
	 vlMKO3uBVRVzDHcxao+XJv5WA8BM0FRFafs8epq5p9czXkTBBdTGCStMQ16GXkZMRuPiL
	 6hzQDGmJWVmmpLmk5zLcI4BzRSJ2IfsLBZmFLFvdOVkOSW9Re2YqBhkcfaYP+Dxr6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KfErKoBEJei1rfs8ey5YcvRmUBC5Xxldu0Sk1j/0QeM=;
	b=Zw0W4olw4llbkwsbkPpUGcbUEtsku2O1Dd0NPRf7EhmOdkvqKMDLXozCZOp7/ndenlsj
	 lxxJR3QIN2DRukFD6MEoCUdyiwZ1lw5Ha5VFCyDNC96VAUi3FHB7b7LiDP3gnb3sNzjNu
	 WTIb4jKJq+LLCvSsoGAZE6wnTM13L5VxQ2qxNy6VloW/uxGbNZzgt5XW5ATxwu7+LKE06
	 SibAPA5RZLqaF5h5b7NHuPX/WQcAFSuAqZBRR7bvRyG3xBjNS1/tLcZFbnR/CGJgLhwio
	 2VfBZ4g89hh19eF9NsGX3b6wNemewWOUNP5Cvbw+RMgRF5VvJTYGoeqJ0KScIBgN2oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKG4ihDT;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31B3606A339
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31B3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKG4ihDT
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b3ae17c535so42260c88.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981393; x=1797586193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KfErKoBEJei1rfs8ey5YcvRmUBC5Xxldu0Sk1j/0QeM=;
        b=mKG4ihDTsezupmuH9F5qLxmDH5hZ88wjg/xzfOrihzqxNBiq0N7X+ehYnEqZVc7F3J
         APF81HKwMLYuqYZkpEZAnwTQraG7BLZZ6+4Fgq4i5ZfP8MRgHfJGHfdt98LRw5aNDgrL
         DetJLYl/EQCRhFxp41kgL3TmId2APbygEMr3izs3yDSp7mYbOeoeFOhP4bY6yxDSQZpu
         XxoF9XUFMSmenuZAHw65EEZ3hLZJA+CMbK/2cW/eDsX6/RvOt15NtU0NvoZGnbuO1oVs
         yV5aEITfyjL3fu6m/LLJY+zx6Ttxn3tktXtiY2VC+GDx2JIcm48b4iuk4cHyT7eu75Bq
         bB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981393; x=1797586193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KfErKoBEJei1rfs8ey5YcvRmUBC5Xxldu0Sk1j/0QeM=;
        b=iwV/GHh4QbcXhXnQi7RkiYKP6jLMfYtY2QCus86esr5iOA/mNNhbDnuV6k/9RKcNTK
         Gm2xA/tu4cwq3WeFNNT0orzA50Rcks62g8FeBQbY4K63Fn1yG6RcMorV0fh1GdivI570
         ri/IBW3Cgm7W0bz7p1g7Qtu1aD6Cu3DoluD4cFpkeJkDGA3uwIa4q/djCzX0hHlwVBZw
         nNnDVUdXOSTAiqJTrt7m3pCTVtgQXgWiV33Xi3XKQkl9xY2Doxe9d356Ra7k4q31MBuo
         tK7v284/PIaxmGi4P1gek+polwZM91dQuKRVMmyT7GXJntc0Op1tOVSBxFVA3eOPnYHf
         mu3g==
X-Forwarded-Encrypted: i=1; AL+hErHMRU3PSoeb3K1Tt33o1lG7cbZ13uv5HJWaq3OAXpuII8vkj4apbozR+0l9O5An+61zG/GWNenVgBmkz8Hk@vger.kernel.org
X-Gm-Message-State: APuU4Z877f1KMTgzh1YJww5eT6WGGyQmWPrfxDPQ6zRf1qjWhn+dYH+7
	KiMk+qi/wAG6OeMUScBL1Ow4vcQObSPSAqweg6B56yS+0v3P/LD5bREH
X-Gm-Gg: AZFdTZdmmYUsRscmYA93cm3pq5cD30vA+EgtlUO24iKeWlY5huVnYQ8pBmGPDtLD0XS
	6g++QwprCZgej+ugC+0JHu1OfdHXOPbq4b83pOTou8gRHU9Nq0JxVo5eM4nO63nAZe6gzqMf6OF
	UO2Zx/EHDHgV8EKaKToB5fEbm1S8rx2yQixN517Q5UyZnIgt175p6yEoSXZ9BHkrBUUAM8d5rVX
	frdyXLhO80c5vm9BTtde3o8+DqpfAw4TnekMdel3wRij8f7NhD5okMbWfS4Ydp/saHseMHYJqGG
	ewpx3ur0AIz6DeG6SKULghRWEmDkGItOQ5130eTIH88wLpWD9l6DJje8dCIlQxmrHXDp+QjsTeE
	Lpn15Y7UNIF9yJR57S0+1PeMiImdkuuHq3B+ZW7DDG73lIAPa/91rIh6DUxwOXtZIyPV+9qaiHY
	1QFeIgNU7H7XbjiE7/53X2J+LgxZDjdan46rEkezoO+72y7B8W3YbbZAA3tYqygkDs8kkJewNLf
	iOIraRqiE+D82f8+3uo8IRR861brsOZBZwUsDf5FPs2hi4OkG3zLJuPwBMTEZMqxZmyUEWjjZ4+
	vS9+ES4EKdJ8wW7EjR2xC9NEsAa3VKkvBUYlOpI0+WBIlxGw+YzvjCpGPPMIFihFjvzjjRnsI8Z
	hhAGG
X-Received: by 2002:a05:7301:6195:20b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-389e33650a5mr2514330eec.0.1796981392694;
        Fri, 11 Dec 2026 01:29:52 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:29:52 -0800 (PST)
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
Subject: [PATCH v5 1/3] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Fri, 11 Dec 2026 18:29:37 +0900
Message-ID: <20261211092939.789-2-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211092939.789-1-arpe1618@gmail.com>
References: <20261211092939.789-1-arpe1618@gmail.com>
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

msm_ioctl_vm_bind() updates the VMAs of the VM right away, and queues
the matching pgtable updates on the job, but the VM_BIND jobs of
different queues are not ordered against each other. If userspace does
not order them, a job can unmap a range before the job of another queue
that maps it has run. If nothing is mapped in the range at that point,
the unmap finds nothing mapped, and the map that runs after it leaves
pages mapped that no VMA tracks and that nothing keeps alive.

msm_iommu already returns an error when part of the range to unmap is
not mapped, but vm_unmap_op() ignores it. Return the error, and handle
it in msm_vma_job_run() like a failed map: skip the remaining maps of
the job and mark the VM unusable, after which SUBMIT and VM_BIND fail
with -EPIPE. Check and set vm->unusable under mmu_lock, which
serializes the pgtable updates of the VM, so that the maps of every job
that runs later are skipped, including a map that was queued before
the unmap but runs after it. msm_gem_vm_unusable() is also called
outside of the jobs, so set it under mmu_lock there as well.

This does not catch an unmap that runs while the range still holds the
pages of an older mapping, e.g. one whose own unmap is queued on a
third queue: that unmap succeeds, and so does the map that runs after
it.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214650@kernel.org
Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
Link: https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
v5: reworked as Rob suggested. The tracking of whether the map that an
unmap undoes has been applied is gone. v4 also marked the VM unusable
when msm_ioctl_vm_bind() failed after queuing pgtable updates, which
that tracking required; that is left out as well, so the ioctl error
path is as in msm-next. The cover letter lists what remains open.

VMAs that the shrinker unmapped are no longer marked mapped, so no unmap
is queued for them, and a VMA whose map has been applied is fully
mapped, as VM_BIND pgtables only use single-page granules. So the new
error should not trigger for userspace that orders its VM_BIND jobs.

 drivers/gpu/drm/msm/msm_gem_vma.c | 49 +++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index b31b0e4bb84b..9b641fae5f1e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -183,14 +183,18 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 	uint32_t nr_vm_logs;
 	int first;
 
+	guard(mutex)(&vm->mmu_lock);
+
+	/*
+	 * Set under mmu_lock, as msm_vma_job_run() checks it under mmu_lock
+	 * before it applies the maps of a job.
+	 */
 	vm->unusable = true;
 
 	/* Bail if no log, or empty log: */
 	if (!vm->log || !vm->log[0].op)
 		return;
 
-	mutex_lock(&vm->mmu_lock);
-
 	/*
 	 * log_idx is the next entry to overwrite, meaning it is the oldest, or
 	 * first, entry (other than the special case handled below where the
@@ -218,8 +222,6 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 		       e->op, e->queue_id, e->iova,
 		       e->iova + e->range);
 	}
-
-	mutex_unlock(&vm->mmu_lock);
 }
 
 static void
@@ -243,7 +245,7 @@ vm_log(struct msm_gem_vm *vm, const char *op, uint64_t iova, uint64_t range, int
 	vm->log_idx = (vm->log_idx + 1) & ((1 << vm->log_shift) - 1);
 }
 
-static void
+static int
 vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 {
 	const char *reason = op->reason;
@@ -253,7 +255,7 @@ vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 
 	vm_log(vm, reason, op->iova, op->range, op->queue_id);
 
-	vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
+	return vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
 }
 
 static int
@@ -718,13 +720,20 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
-	int ret = vm->unusable ? -EINVAL : 0;
+	int ret, err;
 
 	vm_dbg("");
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
 
+	/*
+	 * vm->unusable is checked and set under mmu_lock, which serializes the
+	 * pgtable updates of the VM, so that once it is set, the maps of every
+	 * job that runs later are skipped.
+	 */
+	ret = vm->unusable ? -EINVAL : 0;
+
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
@@ -740,7 +749,17 @@ msm_vma_job_run(struct drm_sched_job *_job)
 				ret = vm_map_op(vm, &op->map);
 			break;
 		case MSM_VM_OP_UNMAP:
-			vm_unmap_op(vm, &op->unmap);
+			/*
+			 * An unmap that finds part of its range not mapped
+			 * means that the pgtables no longer match the VM, e.g.
+			 * because it runs before the map that it undoes, which
+			 * userspace queued on another VM_BIND queue without
+			 * ordering the two.  Handle it like a failed map, so
+			 * that such a map is skipped when it runs.
+			 */
+			err = vm_unmap_op(vm, &op->unmap);
+			if (err && !ret)
+				ret = err;
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -748,13 +767,19 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		kfree(op);
 	}
 
-	vm->mmu->prealloc = NULL;
-	mutex_unlock(&vm->mmu_lock);
-
 	/*
 	 * We failed to perform at least _some_ of the pgtable updates, so
-	 * now the VM is in an undefined state.  Game over!
+	 * now the VM is in an undefined state.  Game over!  Mark it unusable
+	 * before dropping mmu_lock, so that the maps of the jobs that run
+	 * after this one are skipped.
 	 */
+	if (ret)
+		vm->unusable = true;
+
+	vm->mmu->prealloc = NULL;
+	mutex_unlock(&vm->mmu_lock);
+
+	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
 
-- 
2.43.0

