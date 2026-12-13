Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165126;
	b=RAl1g3DCaXb9KVIf0YO8muV9HIjMtdgWQvGeExVTkfQvc8sXB5rQmuVv4hWZZ5ViS5M1
	 8CqrlAyhHSub5DkYQcY97Azav0tghmdCuJm9EN1m8+z5l5Ca1XVG7aLYrKi+TgiNCmK5y
	 0nBGAEKEDWEBPRErWCO5M9fXVNoDeqiLUiVBoT9pIzykve/rx1/QSWsKV/+wl0GMNchtI
	 b8Ks1DkjPUvw+x3hIZ3HrJj749sjFmzmspmzVApYs7UkkUcs6txZOFRzFrhjq5w3fAyuw
	 oZLppxOWbdHkaLy7fnhqdEPb+iA/UB7dCL2fyJvNgw1Qo4fGFEQWRoZy17bvqg9Vpvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ukbfSPaTTuKuQuQ12A1/gVO0y41xITrxB0b6fChgd/I=;
	b=QZYMqzW2JZfKUmxiEi3IEydCogof4ucYMmMzPC+HWznS1fvm81z/AiJKTRM5Hr8Mon+H
	 R91qZEFRy55q2USZdGHZ6SuIfchrsR6ZZZmnxHFbLoChzZhS6nadwHLdBUcv0NyEIPHuG
	 jpj/H/uU78h92lV8DxFzHN+TTfqbtzPa/xQcb60S2gl7GfrjvM1xpl6cy4uRm4rn9A+Vu
	 kPUeOIk0OQbEqa6KVchmhJGCi7O53quXRoB5MUtkF1VvurLA894kMYyQAzKHJPsCDUQn8
	 3P82Go8BrReWbidiWlYskKDSk+pt24DOZQ29vO7BIn5BifixxOa2FFR+tjcP7QeUrPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lotO4HAa;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81958606A336
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 12:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81958606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lotO4HAa
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e4d5835090so91690b3a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 04:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165126; x=1797769926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukbfSPaTTuKuQuQ12A1/gVO0y41xITrxB0b6fChgd/I=;
        b=lotO4HAagCiV8zYCc4BiUuuiFeUFxrKOE9FxH7ckRucBNtJ/icfwqq24i66AX58u+Q
         ahsgFbBXMBDGdgdiXOOh3VZlWC7gtPpL3HeCZa7jD/XS70kbLRgmtzeB5JShofdo1fYZ
         aI9CuVJ+tQ/jmbDp+VWbp+hiZQBS17dG1yudg9GpOYoHj5z7okPmxX4KqjbRkjGdfPgS
         +4XKBlsEYhMQtKKgkWsqNu7sM4yKHZrIlyEGRdM3kJ21uD9uZGAp7gk0+TCjHZ2XhuGK
         k3IK2LJd2vcZQXjZVNaq/Pw9c1hCh6Nb5LAjc4+acJOC9n+lkdM3iWpDiqnR1jIQBpkn
         65gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165126; x=1797769926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukbfSPaTTuKuQuQ12A1/gVO0y41xITrxB0b6fChgd/I=;
        b=0Y7ZFK2TEQW/tCuDHjlQ+Y6AzQyQTztkvjX+ORvbfZ39dvTpRT/3p8+o3zPuj/o4QR
         A25Jxb8BljhdGV+0rKY8KJfF+aZY+5REnOaAPOM2bZRzTNP58O1WsdfI5TAx71xCZKib
         Oh8bx+0tyyD9sZxERIdRRz9ZGQFMMZFoW2OaXr3TIth8a7uQPYsvwg8QTecw9TP4n6Xz
         mfoXYywnAYovc1BWtVcUPq9hGAf5nP0797AhENbAmfOrueF3hBsNT3gbk8+Zg5E6LPlW
         EhFWr0VPaixl0qYyI0hGrUk6eBdwhs7ySdx0w4mFEDqTiGxNe5pMY3+e5Q+F0Ch5bNK7
         Lo1g==
X-Forwarded-Encrypted: i=1; AL+hErFimhNdg6bZOAb4m7U4KMC8Hm1pxVXCmapCEi5Of+63Zn/fiLzQQfAxfjJAcQ1c6NyJ2s2BR2Bfyc1A23xa@vger.kernel.org
X-Gm-Message-State: AB4q+uEk04EbRSZAXoYXH8zQJfbczaxl+tZJETDdohsEOftw1K+Pe7r5
	gTkr5EyAyAYmCOhlt6+QbmHfv3j7YeBgTdHnS1iXfQ+0/KbIqDTvWYqq
X-Gm-Gg: AZFdTZdi8FwUv2WZt2CWVAXHnnckqd4poS/4kCko6DrREK62FbcxlA+6mcjOqqmC132
	j8XgxQeVm/OHcU4w03I6/HgVLzzP5MyA9dgxorYmukD5BbBs8t0YMtIIBHJLkYOdb9Q9StMFvaV
	o6iiW+rwY9utn05RaZGX7u5XR45njoNwwq7ytoEnhg/0y5kjV3t0Thuu9FBTAGdroM/lSFe2Y2P
	EyMq1+5hK3fWuYdLIFIRyNYfhzX8veoZTT4zWie023uoU0EkAc+v7BoR/+OF525XkGpPTZ2IM2t
	k+aZPYxwZATC6/YfQRDnWxb3Nmg14j9qL7neYjtfSYhhM+V4/TQJQzRWvxW6BjDrt8tOxmATavH
	DGyW97s1MK9KYjRq3c5NKG/XTrt4vfKqs/npcYn/Ic7w+A1JtX2sEmIt6+1qmpiEuNEavbHOLeV
	dYn7XZMyCPXAT8WRoaDhOjsPsQzpPTi/rya5txYgP63QjFIaqG0pDBaT7N33dn/QN2p/q/1Zbql
	4VZPqtc2WkGUZJomyXOj+I9ON0cstHUrEC/viVnGrAzapCYCVkyheHLaxpK6jOubVm4mBpyYM8p
	pja1YJR2MKma2hK/NthJPP9xKgAnKlgn13gpq5p73X/IHhuhOlFXyM6MFxGF5p1Wud/NHBCYEhO
	a+Ri23YGNkFQBwgpwntQxiifV
X-Received: by 2002:aa7:9f1c:0:b0:8e0:916d:c6f2 with SMTP id d2e1a72fcca58-8e93fba38d9mr3934564b3a.3.1797165125827;
        Sun, 13 Dec 2026 04:32:05 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:32:05 -0800 (PST)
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
Subject: [PATCH v9 6/7] drm/msm: Destroy the VM_BIND entities before their scheduler
Date: Sun, 13 Dec 2026 21:31:29 +0900
Message-ID: <20261213123131.1149-7-arpe1618@gmail.com>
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

The entity of a VM_BIND submitqueue is attached to the per-VM scheduler,
and msm_gem_vm_close() calls drm_sched_fini() on that scheduler when the
file is closed, which frees its run queues. The submitqueue, and with it
the entity, is only destroyed on its final put, though, and every
VM_BIND job holds a reference to it, also after userspace has closed
the queue.

msm_gem_vm_close() waits for the fences of VM_BIND jobs first, but when
a job is killed, e.g. on SIGKILL while the process exits, the scheduler
signals the fence of the job before it frees the job. The free can then
drop the last reference to the queue after drm_sched_fini() has run, and
the final put calls drm_sched_entity_destroy(), which reads the freed
run queue in drm_sched_entity_flush().

Keep the VM_BIND queues of a VM on a list until their entity has been
destroyed. Once msm_gem_vm_close() has waited for the VM_BIND jobs, and
before it tears down the scheduler, have it destroy the entities of the
queues that are still on that list, closed or not. The final put of a
queue now only destroys its entity if that has not happened yet, in
which case the scheduler is still alive.

This does not change which VM_BIND jobs are cancelled: after that wait,
the entities have no jobs left, unless merging the fence of a job into
vm->last_fence failed. Closing a queue still neither waits for its jobs
nor cancels them.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 92395af63a99 ("drm/msm: Add VM_BIND submitqueue")
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
Unchanged since v6, where it was reworked after Sashiko's review of v5.
v5 destroyed the entity when userspace closed the queue, which made
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE wait for and, on a fatal signal, cancel
the jobs of the queue. Now closing a queue behaves as in msm-next, and
msm_gem_vm_close() destroys the entities after its wait for the VM_BIND
jobs.

If the reference count of a queue has already dropped to zero when
msm_submitqueue_destroy_vm_bind_entities() finds it, the final put is
waiting for bind_queues_lock. The entity then has no jobs, so it is
destroyed under the lock, and the final put skips it.

Trees older than v7.3 lack ea69d489d3a6 ("drm/msm: Rework queuelock"),
and there ctx->queuelock is a spinning rwlock, which
msm_submitqueue_create() and msm_submitqueue_remove() hold where this
patch takes bind_queues_lock. Those trees need ea69d489d3a6 or an
adapted backport.

 drivers/gpu/drm/msm/msm_gem.h         | 12 ++++++
 drivers/gpu/drm/msm/msm_gem_vma.c     |  8 ++++
 drivers/gpu/drm/msm/msm_gpu.h         |  4 ++
 drivers/gpu/drm/msm/msm_submitqueue.c | 58 ++++++++++++++++++++++++++-
 4 files changed, 80 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a14..6b101307100a 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -78,6 +78,18 @@ struct msm_gem_vm {
 	 */
 	struct drm_gpu_scheduler sched;
 
+	/**
+	 * @bind_queues: The VM_BIND submitqueues whose entity is attached to
+	 * @sched and not destroyed yet, including the ones that userspace has
+	 * closed already but that jobs still hold.
+	 *
+	 * Protected by @bind_queues_lock.
+	 */
+	struct list_head bind_queues;
+
+	/** @bind_queues_lock: Protects @bind_queues */
+	struct mutex bind_queues_lock;
+
 	/**
 	 * @prealloc_throttle: Used to throttle VM_BIND ops if too much pre-
 	 * allocated memory is in flight.
diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 1538aae3bf78..6a8386a0d41a 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1008,6 +1008,8 @@ msm_gem_vm_create(struct drm_device *drm, struct msm_mmu *mmu, const char *name,
 			goto err_free_dummy;
 
 		init_waitqueue_head(&vm->prealloc_throttle.wait);
+		INIT_LIST_HEAD(&vm->bind_queues);
+		mutex_init(&vm->bind_queues_lock);
 	}
 
 	drm_gpuvm_init(&vm->base, name, flags, drm, dummy_gem,
@@ -1072,6 +1074,12 @@ msm_gem_vm_close(struct drm_gpuvm *gpuvm)
 	if (vm->last_fence)
 		dma_fence_wait(vm->last_fence, false);
 
+	/*
+	 * A VM_BIND queue, closed or not, can outlive the file as long as a
+	 * job still holds it, so destroy the entities before the scheduler:
+	 */
+	msm_submitqueue_destroy_vm_bind_entities(vm);
+
 	/* Kill the scheduler now, so we aren't racing with it for cleanup: */
 	drm_sched_stop(&vm->sched, NULL);
 	drm_sched_fini(&vm->sched);
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..d75603dfb6ff 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -612,6 +612,8 @@ static inline int msm_gpu_convert_priority(struct msm_gpu *gpu, int prio,
  * @lock:      submitqueue lock for serializing submits on a queue
  * @ref:       reference count
  * @entity:    the submit job-queue
+ * @vm_bind_node: for a VM_BIND submitqueue, node in the VM's list of them,
+ *             see &msm_gem_vm.bind_queues
  */
 struct msm_gpu_submitqueue {
 	int id;
@@ -626,6 +628,7 @@ struct msm_gpu_submitqueue {
 	struct mutex lock;
 	struct kref ref;
 	struct drm_sched_entity *entity;
+	struct list_head vm_bind_node;
 
 	/** @_vm_bind_entity: used for @entity pointer for VM_BIND queues */
 	struct drm_sched_entity _vm_bind_entity[0];
@@ -741,6 +744,7 @@ int msm_submitqueue_query(struct drm_device *drm, struct msm_context *ctx,
 		struct drm_msm_submitqueue_query *args);
 int msm_submitqueue_remove(struct msm_context *ctx, u32 id);
 void msm_submitqueue_close(struct msm_context *ctx);
+void msm_submitqueue_destroy_vm_bind_entities(struct msm_gem_vm *vm);
 
 void msm_submitqueue_destroy(struct kref *kref);
 
diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index cdfc7a6c6848..cf0c26216744 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -89,8 +89,20 @@ void msm_submitqueue_destroy(struct kref *kref)
 
 	idr_destroy(&queue->fence_idr);
 
-	if (queue->entity == &queue->_vm_bind_entity[0])
-		drm_sched_entity_destroy(queue->entity);
+	if (queue->entity == &queue->_vm_bind_entity[0]) {
+		struct msm_gem_vm *vm = to_msm_vm(queue->ctx->vm);
+
+		/*
+		 * Unless msm_submitqueue_destroy_vm_bind_entities() destroyed
+		 * the entity already, its scheduler is still alive.
+		 */
+		mutex_lock(&vm->bind_queues_lock);
+		if (!list_empty(&queue->vm_bind_node)) {
+			list_del_init(&queue->vm_bind_node);
+			drm_sched_entity_destroy(queue->entity);
+		}
+		mutex_unlock(&vm->bind_queues_lock);
+	}
 
 	msm_context_put(queue->ctx);
 
@@ -117,6 +129,43 @@ struct msm_gpu_submitqueue *msm_submitqueue_get(struct msm_context *ctx,
 	return NULL;
 }
 
+/*
+ * Called by msm_gem_vm_close() when the file is closed, before it tears down
+ * the VM_BIND scheduler.  The VM_BIND queues of the file, including the ones
+ * that userspace closed already, can outlive that as long as a job still holds
+ * them, and their final put would then destroy the entity after the scheduler.
+ */
+void msm_submitqueue_destroy_vm_bind_entities(struct msm_gem_vm *vm)
+{
+	struct msm_gpu_submitqueue *queue;
+
+	mutex_lock(&vm->bind_queues_lock);
+
+	while ((queue = list_first_entry_or_null(&vm->bind_queues,
+						 struct msm_gpu_submitqueue,
+						 vm_bind_node))) {
+		list_del_init(&queue->vm_bind_node);
+
+		/*
+		 * The final put is in progress, and waits for bind_queues_lock
+		 * before it frees the queue.  No job holds the queue anymore,
+		 * so there are no jobs on the entity to wait for.
+		 */
+		if (!kref_get_unless_zero(&queue->ref)) {
+			drm_sched_entity_destroy(queue->entity);
+			continue;
+		}
+
+		/* Destroying the entity can wait for the jobs queued on it: */
+		mutex_unlock(&vm->bind_queues_lock);
+		drm_sched_entity_destroy(queue->entity);
+		msm_submitqueue_put(queue);
+		mutex_lock(&vm->bind_queues_lock);
+	}
+
+	mutex_unlock(&vm->bind_queues_lock);
+}
+
 void msm_submitqueue_close(struct msm_context *ctx)
 {
 	struct msm_gpu_submitqueue *queue, *tmp;
@@ -266,6 +315,11 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
 
 	list_add_tail(&queue->node, &ctx->submitqueues);
 
+	if (vm) {
+		guard(mutex)(&to_msm_vm(vm)->bind_queues_lock);
+		list_add_tail(&queue->vm_bind_node, &to_msm_vm(vm)->bind_queues);
+	}
+
 	return 0;
 }
 
-- 
2.43.0

