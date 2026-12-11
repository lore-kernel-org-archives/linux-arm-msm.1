Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004031;
	b=I2rCBKAKJwQ0yhQdwv7F22g1MJ+w2rjqo7nU64/Pt3roW74ILKmZOUOXz7mPglMlRHrK
	 XxdtbHXpWuPgdXgucjcIqn7QcHjUwop/RtHr7zzGe9mSy7OaLdoau11oapTCoNLbGZrWC
	 R+xiSxShujJbgT+n2vXGkeoyh37eyQsiAznHEkW6JKkuHsDkTkEKIW1bQ6ywWxHnUt4eO
	 x0x2gJ23L32iYI5hqdrxlzcW71t5q73kphOIof+n1+qf+IOAhjKZkpZpbNMpNmPbOf6If
	 nhSVzAFBFJaXMUZ6/mT9TMP7kBAbbc/Fd4oGwVz8I2yD06wRn3JFXK37BLpFAQKF8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQlY6mmZnqs+bOZ6dwNScHIeqnptHiHljlHDz6UpCZo=;
	b=mrfQjRCWMpM+SxQBdRyfE6Hzj5uRO/0kgT6o9Q5NCZ9XUm1uyiq0MYL7tkmd/PygZtS/
	 aUQUFmjhv/XtLAQiOqQRGydQo8Ie8JYBMypwTN1dmqO4vLFXuYEd1T1rMbk8sa7Rk+nHX
	 VD4d9tcQx2hROF8EhJGyNdkpz7nyu+41qhdrNZpQf6SsHzbGcUribBzEYWScDvV9ecN1z
	 jYSffaiOD+WL15NvlRvCO4J6Y5CLas0E3WFNJWMfX3hvKH/+dgOPMVT+y9j8XBlrOk32E
	 4sjawQjJA9W3zyzIs/lTGP83w4IBhkNjLykJvYdBGQ8RloUPpZGUscf6tVEG0BmGllg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8kVMaZS;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFCA606A6AB
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFCA606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8kVMaZS
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f4672dso48805c88.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004030; x=1797608830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQlY6mmZnqs+bOZ6dwNScHIeqnptHiHljlHDz6UpCZo=;
        b=R8kVMaZS8Je8fbRdPjDoPHVs7DcrptYiOm8cWU2PVILtzTIGHVUrjD8jluqGr/EBN6
         ucvmDHHUaRDs7u+kd4g0O5/dOP6gGiQmCmuFEs93Ini70wflRdOxurKKzwkPQb9xnv2t
         RcZnWnb2dJBJgNhv8Ofm3v4RnGVlWXGF+rHrt3nupgXNS0x7udohL4g5R7++o2GEZD3j
         ozqpkrXqT/JRlDma4roive2Gx06XLWoA/KMs0pjSrBrUgwhEAWx2C6K3U54WgcEQKs1b
         DnuKuGmHlzdi5UIQyHuo27DCU6mqODcp5sPyYyRDRL2WcpECvX6BUxXs+relJPVgSXtz
         ZRiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004030; x=1797608830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQlY6mmZnqs+bOZ6dwNScHIeqnptHiHljlHDz6UpCZo=;
        b=VBP2UMS/01iE+k1s6BU69xJJsiHt3Fr39CwABEwp3bPY13WV0iBz8wKz1+f9vrMSTP
         rO6xgVkAWoZQ3Xabl7TVFt91ROXuNpUZOj9h0kGSXq1MlcrvksI+utOwGAnRdrPcBEf/
         LG2Q7BMJJXvJwpQk1SE24w5qZJ1vUP6IVpE0nsLOKYLxa3P1aQBmKKqJMzHJ5WkMMElF
         lVYkb7EkbIWwvJn8yOvkJRD4Kf4xCcqnvKxq/khqLf1y5ssF1Y1wTnBbeKnwfPR0Q4B1
         IvbVvcq/gNpLisZ+w50PXYaFpvyevwI+Chql4IE6U2+hsAKtyjItw3uHq+zEJR9L0s2o
         PJ+g==
X-Forwarded-Encrypted: i=1; AL+hErHYltf8xYvC+2SduG3YRE0LWOpYfONEIxqEYITdIEiRNoCcc6HpuPiNBi3pPcQ3v4p5y4JEIF/MZovjTXRp@vger.kernel.org
X-Gm-Message-State: APuU4Z++Cne76tov9bJDdqHchwOCFhOhdeO9lRHgNMN248mBlCHjTSOm
	/fMQiI4WxU6hYWRDATWDxfRPKUhx3daRaHdTWRLMOrInJrzumxuwOODR
X-Gm-Gg: AZFdTZfIzsImduz641X5iYLmWrtDU245lUxbx3Faq5JxDOCdqE6K5/wjvkmmIIO+7Fx
	cuN3y+A6RQ38RZ5o74PH6YrziJdDCpbwgNLuYeiswjaaDOIKdAmVs7kmnlH4jftTGcRY8/xv8mj
	9aAHVvwXKJDgIRIix9WMPJUkbUM8STTMN7Pj2U6A0y5qnl694AOzIVrRyG368hWmmY0zgBj+Bd6
	mxVFDGNRfoujbBX3JShJKOyCG46+Wa7VtUQiUcHy9Wuje96v3FJ3H2PGAVwO9aTgzY9eVJmv3zh
	tHqVEq7aFfnb1Ow/XgiKMEMgfzn3s9y+adPBlAf/dheLG67WfjAdBqeTMnhdXtnfBDBQLmDqEnG
	rk8QlIlj7iLbRjyEwmps8jKrlx6naPyzPgyXKrz4z0rY7NMoQ2YqRelIddV0YHEvcTGPo3I+X2T
	hDF7zDAlXvmsuFTSQrPPpfuTDrCvFY0YYFAUQxxZNtRtCvK7BNnG0ymr4JJDv/eTTEj+jENhgtT
	HjNNDaLDAt/LdD5gnWbpTh3LurR2Q/6o2l4+91RzR17Bj3Zk/BHT5eMvatoOvRGFiKxZfmr3Qb5
	lLCEaYFg1z8DjSTMkpnKRhcgADSPvgU1pKy7IbleU0/QSH5IL1ErGjW0FSkKuPAC/Q2RgA/KS/T
	L9/q0
X-Received: by 2002:a05:701a:ccc6:10b0:1b5:9c14:80ac with SMTP id a92af1059eb24-1b614d83777mr4387410c88.2.1797004029893;
        Fri, 11 Dec 2026 07:47:09 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:47:09 -0800 (PST)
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
Subject: [PATCH v6 3/4] drm/msm: Keep the objects of queued VM_BIND unmaps pinned
Date: Sat, 12 Dec 2026 00:46:48 +0900
Message-ID: <20261211154649.1780-4-arpe1618@gmail.com>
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

When vm_bind_job_prepare() queues an unmap, it closes the VMA right
away, so the shrinker no longer sees that mapping when it purges or
evicts the object, and only the job removes those pages from the
pgtables. Commit dca2f1b25860 ("drm/msm: Keep objects of queued VM_BIND
unmaps busy") adds the job's fence to the object to keep the shrinker
away until then. When the entity of the job is killed, though, e.g. on
SIGKILL while the process exits, the scheduler signals that fence
before it frees the job, and msm_vma_job_free() applies the unmaps only
then, since the previous patch. In between, the object is neither busy
nor pinned, so the shrinker can purge or evict it while its pages are
still mapped.

Pin the object when its unmap is queued, and unpin it once the unmap
has been applied: in msm_vma_job_run() along with the BOs of the job,
and for a killed job in msm_vma_job_free(), taking the object lock as
vm_bind_job_free() does for the BOs. vm_bind_job_apply_ops() hands the
ops of the unmapped objects back for this, as it runs under mmu_lock.
When the ioctl fails after queuing unmaps, it frees the job without
applying them, and leaves their object references in place, as their
pages may still be mapped. The objects now stay pinned as well, so that
the shrinker cannot free those pages either.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v6.

vm_op_enqueue() runs with the objects of the unmapped VMAs locked, as
vm_bind_job_lock_objects() locks them through
drm_gpuvm_sm_{map,unmap}_exec_lock(), and the fence slot reserved there
already relies on that. An unmap is only queued for a VMA that is
marked mapped, and the shrinker clears that mark when it unmaps a VMA
before dropping the pages, so a pinned object is resident.

For a job that runs, the pin overlaps with the fence of dca2f1b25860
("drm/msm: Keep objects of queued VM_BIND unmaps busy"), which is in
msm-next with a stable tag, and this applies on top of it.

 drivers/gpu/drm/msm/msm_gem_vma.c | 79 +++++++++++++++++++++++++++----
 1 file changed, 69 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 46f91a426882..5849e19741d4 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -496,6 +496,22 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 	if (op->obj)
 		drm_gem_object_get(op->obj);
 
+	/*
+	 * The VMA of an unmapped object is closed right after this, so the
+	 * shrinker can no longer remove these pages from the pgtables.  The
+	 * job's fence keeps the object busy until the job runs, but the
+	 * scheduler signals the fence of a killed job before the job is freed
+	 * and its unmaps are applied.  So keep the object pinned until its
+	 * unmap is applied, see vm_bind_job_apply_ops().
+	 */
+	if (op->op == MSM_VM_OP_UNMAP && op->obj) {
+		struct drm_device *dev = arg->job->vm->drm;
+
+		mutex_lock(&dev->gem_lru_mutex);
+		msm_gem_pin_obj_locked(op->obj);
+		mutex_unlock(&dev->gem_lru_mutex);
+	}
+
 	return 0;
 }
 
@@ -717,10 +733,13 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
  * Apply the pgtable updates queued for a job, and drop the references that
  * the ops hold.  If ret is an error, or one occurs, the remaining maps are
  * skipped, but the unmaps are still applied, as the pages they unmap must
- * not be freed while they are still mapped.
+ * not be freed while they are still mapped.  The ops that unmapped objects
+ * are moved to @unmapped instead, for the caller to unpin those objects once
+ * mmu_lock is dropped, and then to free the ops with vm_bind_ops_free().
  */
 static int
-vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret,
+		      struct list_head *unmapped)
 {
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	int err;
@@ -762,6 +781,12 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 			err = vm_unmap_op(vm, &op->unmap);
 			if (err && !ret)
 				ret = err;
+
+			/* The object is pinned, see vm_op_enqueue(): */
+			if (op->obj) {
+				list_move_tail(&op->node, unmapped);
+				continue;
+			}
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -784,17 +809,32 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 	return ret;
 }
 
+/* Drop the object references of the ops, and free them: */
+static void
+vm_bind_ops_free(struct list_head *ops)
+{
+	struct msm_vm_op *op, *tmp;
+
+	list_for_each_entry_safe(op, tmp, ops, node) {
+		drm_gem_object_put(op->obj);
+		list_del(&op->node);
+		kfree(op);
+	}
+}
+
 static struct dma_fence *
 msm_vma_job_run(struct drm_sched_job *_job)
 {
 	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct drm_device *dev = job->vm->drm;
 	struct drm_gem_object *obj;
+	struct msm_vm_op *op;
+	LIST_HEAD(unmapped);
 	int ret;
 
 	vm_dbg("");
 
-	ret = vm_bind_job_apply_ops(job, 0);
+	ret = vm_bind_job_apply_ops(job, 0, &unmapped);
 
 	/* This also dumps the VM log: */
 	if (ret)
@@ -806,19 +846,25 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	/* The job's fence also keeps the unmapped objects busy: */
+	list_for_each_entry(op, &unmapped, node)
+		msm_gem_unpin_active(op->obj);
+
 	job->bos_pinned = false;
 
 	mutex_unlock(&dev->gem_lru_mutex);
 
+	vm_bind_ops_free(&unmapped);
+
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
 /*
  * Free a job, whether it ran or not.  Ops that are still queued are freed
- * without being applied.  Their object references are not dropped, as the
- * pages of their unmaps may still be mapped, but note that this does not
- * keep the shrinker from purging or evicting those objects.
+ * without being applied.  Their object references, and the pins of the
+ * objects that they unmap, are not dropped, as the pages of their unmaps may
+ * still be mapped.
  */
 static void
 vm_bind_job_free(struct msm_vm_bind_job *job)
@@ -880,9 +926,10 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	 * already applied to the VM's address space, but not to its pgtables.
 	 * The scheduler has waited for the job's dependencies, and for the job
 	 * before it on the entity to run or be killed, so apply its unmaps now,
-	 * before the references to the unmapped objects are dropped, and give
-	 * up on the VM, as its maps are skipped.  Killed jobs only unmap, so
-	 * the order in which they are freed does not matter.
+	 * before the unmapped objects are unpinned and their references are
+	 * dropped, and give up on the VM, as its maps are skipped.  Killed
+	 * jobs only unmap, so the order in which they are freed does not
+	 * matter.
 	 *
 	 * The scheduler signals the fence of a killed job before it frees the
 	 * job, so a job that waits for it can apply its updates first.  A map
@@ -890,8 +937,20 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	 * the VM unusable.
 	 */
 	if (!list_empty(&job->vm_ops)) {
-		vm_bind_job_apply_ops(job, -ECANCELED);
+		struct msm_vm_op *op;
+		LIST_HEAD(unmapped);
+
+		vm_bind_job_apply_ops(job, -ECANCELED, &unmapped);
 		msm_gem_vm_unusable(job->vm);
+
+		/* As for the BOs in vm_bind_job_free(): */
+		list_for_each_entry(op, &unmapped, node) {
+			msm_gem_lock(op->obj);
+			msm_gem_unpin_locked(op->obj);
+			msm_gem_unlock(op->obj);
+		}
+
+		vm_bind_ops_free(&unmapped);
 	}
 
 	vm_bind_job_free(job);
-- 
2.43.0

