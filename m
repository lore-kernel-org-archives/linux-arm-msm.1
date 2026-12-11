Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004023;
	b=w9+ekQ4aSfVjQvmjMzv0enXq74LvQdpM5UmoTtUQpTIGph5ebGnCNdh6Po80xMtvfQ++
	 hpxDnFiM9rI9PVGw9khyi2vlUz9KEm/JgQhPteyceQTSJas1AayYUUARIvj2WYUJH1Sc+
	 67zThwWT8/4fJU5n72cAj7u3KpXOI4zqVq4U30vkqZlXk9RT8HRhoQVixZlAYC9SXiNVC
	 w7YSksWCOPhWeDWd3LK74lFYjwAhqRLK/c5aMXbJOaJSvd0Ona9d3LEg+aSfT9Cv1XR0E
	 7XZDQLqWMGk/7/R/TQdMaJLtmL3MMntrUCAUNtO1YVdEJDUL5YxAo/2aIyg0Asl/yqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
	b=HD1mZiMRCVfl6gy5PEpjFsZgoTJzHh+SCt5d6elBa0/zLBtxHrjucdMooy6ygtuCuDSz
	 vOKp0e1di0DQn69pPJNlYgDGAcP7v6tfFDEPpoQkq5oyNX+PNhUWffPbo58vLg8ChOoYu
	 uRO7dQ9aoxFgIJI3UQcA2O+qI06jS6EjSjN2Du28Og0iMUTPca8twtN2AASaz98oXWz1v
	 IuG6C5xCdBrw4Vk5UGKEsiEgBqfflsP6Y9uvmdoMnTDG2rrc+yeSp7vfoU50wJaPIzDN2
	 QCIHr59ExJfsH13QxY+T8TLfiPqFEv3wX0XNidTn/1t+eWP292Xt7pWNCWz7LhQ/cNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTOHukXH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2CE606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTOHukXH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386b921f2a5so87982eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004022; x=1797608822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=DTOHukXHwim9j6zGwbPFdarAGah25UcxypYoNXO+pIa9eV3hwVRYYP5FLPqfY89yWX
         XGtv9Xv98muUnclCxLk5jHMPkWBGT1li8trOoXagB5U1Ua1JTsBUDVxWIyo5nh0AAN/4
         A64OhtSIYRX7vPaCPbGKAxURQJepAhcjb3C3uA1SnYJI19kBJBD7iC/GKOEhd2VF+MxW
         zk/CgI08n+pfEMWp5GcC729awBL3Ho6iBHos5H5B8cgFrE3s6KjkdrBHNpPxD7eL8g0F
         Xyl+Fn7KV7kJmWmvm95ku8LOc4GLlbzJmMlGbXQrILUiuuTPRYZl8ItwH71dHIJMPj9v
         G5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004022; x=1797608822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=A2neuIhwruR9zaaFwZryWzQSrlDKRifdfbi3/2zJz9gATKjWOE8YTQiEq09ShLZv52
         RZY+8hDzgU+RYgziPq2n74MrIjJCZSuU2iCbc1YoGxvySpxQonh/cJX+8HGjR9mG6w1+
         AxnWN+gLQ9sVbXyuXqNhJEpAV9sMpqkY2wPck36cIcoHJaXwIrH0wXRrDkeklDC95s4p
         5JRhOLNJXE0E+N7+Dii5yhSi2hAirWTSgIyNzUExaPw2pCbreIel7nuHLDoubwNjgGO6
         vcFRkcV3mgiA2El1C5S1KApnL6K0ud3LNAaKsRwNoRUw8UNC9vs18SWrAN82bDVh+FmM
         drig==
X-Forwarded-Encrypted: i=1; AL+hErG7DXG9xDdQ35/1CzFN7b7s+5otUW/DGGvH/+bgVwryP0TD/CgXXn871PkTovHsd190BIptT848/IgScbbO@vger.kernel.org
X-Gm-Message-State: APuU4Z9wyqhQKOima0i9oDklRjAAPPZFdZ2AWwCpoBc9NhYia/MiGaJs
	IKkzu19vbAMqhU4/Sn7GDl4Y+Nh/uq9RdvZX8ZvVjs4VG/2nQygGXuA0
X-Gm-Gg: AZFdTZfqvM4d9pmFgv9bNo087QCdlymzIruFYKg6E/24ZvrmMb3R58IlXjEeuJrN0m6
	ewuqP0aa7gakIajJUd/sENc0ax4875dabGowlDO2gF6fW4YXh0al44ivySizXZa/oav2gbdTdkv
	6tE7PJ0RhW5vL6Ni5txY4IKxEtMND6ZMaXAVE3H+C3JT5Q2ELem3jjcMiMtQTmrfZDYntEjBLAF
	rgHBCdFATQDsXBfamwZRYTrsPnxJHNSQOWYP/A4GoS+0w4Zpsyc1adXKpYgInp38gdHK9NESI33
	gCyHNG8jJdZTvhllU9h5yt93Ruw/+s1mW0a7ndHA+4d03Oa7dsXHth4g/zUE+1bSUFKGt5+ZYMJ
	SkqhCxTMCisW4FNb1zIY075RzIfREWzg2eO+Xp6Oy7ACmL/mG4E+dOrazuAu9kWrM8JzC4h2s3c
	BqRBU/KOI1BtjRIM5N1bxyFfbEdarZxBLjyIS7TgXL40IPFTNkYJ9sLkKjX8eeSvV0lfJL9JouX
	QFcq2lCxHn3gPyAu+cvuE5nHuyJUGERDAl+DDc2MKmhLIgk5vriPah2CSo130Fw8Ao5OKN4geT3
	t3lKRKBfOp/vWNProUtcFDKGqBn9+0HT8m6YygJ2GD/lCTtJngGSPIuxBwVTsDdl7RzC9xLhc94
	vVkdMbWi4CXXlErprx3Oox4AL
X-Received: by 2002:a05:701a:cc1a:10b0:1b6:1c8e:b092 with SMTP id a92af1059eb24-1b61c8eb24amr1224475c88.1.1797004021868;
        Fri, 11 Dec 2026 07:47:01 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:47:01 -0800 (PST)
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
Subject: [PATCH v6 1/4] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Sat, 12 Dec 2026 00:46:46 +0900
Message-ID: <20261211154649.1780-2-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211154649.1780-1-arpe1618@gmail.com>
References: <20261211154649.1780-1-arpe1618@gmail.com>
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
Unchanged since v5, where it was reworked as Rob suggested. The
tracking of whether the map that an unmap undoes has been applied is
gone. v4 also marked the VM unusable when msm_ioctl_vm_bind() failed
after queuing pgtable updates, which that tracking required; that is
left out as well, so the ioctl error path is as in msm-next. The cover
letter lists what remains open.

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

