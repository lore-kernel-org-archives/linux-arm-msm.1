Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981402;
	b=wWkwdNXQVbxurzh05e40q6cKgIKZv46Lj3nPg1hyX6fgknv3amPT7KHAz4DybE+tbMO0
	 8BxAB5lW7OU/FCuMh9oCf4XPjcroGiLOZ4dD9gunx1PSSqUplnxTjGdPFzZkrAId4ZuRm
	 zoSU/dwkMAd3uYozI6avvCTGdxEOddHjUVEPqw6z6Ht9at3DjnbhXN/wNWMHm4AhaaHoq
	 APOX32wnkr55cLaHsn9es6NVWlzs8BOCQvLbjhxF19ePzzSvlCXp+GGp1r9a1r5Om0EWl
	 SNNVMD9XlB2PTf6vc/dmsm/KX4KgjtVyGiQyQfSOCRwa0/7mEegcGHGdsxn0OTPlhyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
	b=elHveljbAt6+ZvzbD1fjCYAItZDHFSGbLaJZmDOIOBm5dWqICt0ejSPzsli6r061rwxq
	 QlkUqmFohQHlG0mTJS2twvwzaCQRd8ijema9cFSo3sXWvWKuQCB/c2UQ+IOJx7jxCOeTu
	 YKSAndIMo3VjAFWl/bMk6RB+OKs7/ZelpZIzgy6bE4KUsCtdpiBmSybsQGgc82MOU8O3Y
	 xdlJJtLUhakGZEG3O9fRmdzk3dVl2KxW+2hOzBFQ5ZJjyg9g1pFPVhEfdmbKuB7gEZBhW
	 VDwt/WxPy6xgQuDJ+MkHx0+qJxY0UL7lo5lQbvFghRre5RNqU9L0RmitzyXxtX+G5kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUBhDw+D;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650ED606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUBhDw+D
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f4672dso21604c88.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981402; x=1797586202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
        b=FUBhDw+D1MWndsDqI5xS+ciM4jNrdlfzXANVvN41GEiay6E1bydTuA4ktLqS+9jTGV
         71TpLdH6UOg0i+en9zWFodloCwkTzHDmydir1UDJpfzIGWCiLP4x3xsjPdQbLP9yldjp
         HYHJmnqG0CneH6njNjAJuvr1T+ZfGyFZuPkG/X2uyjl4fnLX278RU9OcFUTqMtbLs22R
         jslJLOSIKWBTw2U2LWjCb3DWI14QogIvTUMEO5oZRq3RRue6B+tHgMdtc3ryuR+MEm7C
         Sh/aJDchX8MuZLrjyN6lFloG4LukQjuYBDXOu+iJKgt0oTECK0cbM8h1wFt6fh5B1uEj
         0e/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981402; x=1797586202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
        b=0oNSO27NFqtMSwobpH3e69Ei17+OxjGZhFMhv06/gPg2PFqrfm1xdXW0mswth+Itk8
         JMiq8VIxs5Sd+mCbITxrdpc3DtvvzUicCEupz9IJxxPSHLt+8v8jKgULXeedr2WdJeBd
         t9otFdWWIx7LvOq+fs8g/+0phvZ7OAwecUNgmrya/kV3o8I7YqiavzsB3BU4yCgUU7Ed
         fM1Z1fHzgvEbZNDNgEWrn6HEmUEFelpuXTW/DcuS42ROk4vDt5MnKZ1sIceAF5GpxPwz
         5ic9iIrCuFcWHEV5ePjY95cq8WkXA8q/uCkrNrFAPYnlFZ/iD/pvK9uJzfxdDfhZqTIh
         WmzQ==
X-Forwarded-Encrypted: i=1; AL+hErHJQGCDhmUVTeo2WL1SJHOlNuaR9uKK6PRn61ZyYmVN3OqR57lhJ/CMxB+ZXk/7//Bo6K3DR3vx/NeBTcil@vger.kernel.org
X-Gm-Message-State: AB4q+uF0I47E9UmcTKPZT0YrFcxXmXOGF52H0bEPD0ckjvLSv637P6pS
	iwvOOcicnnvWzBwxwf7itA4v18ptFTQSb0kqxqcxZ27B56T+MO+v4XFP
X-Gm-Gg: AZFdTZcH/y9FJUFSUiTrN3IhpXM2Dt+T75x7/Hcf0lMTjPl9IlOU/n9QDDUwu+CbA93
	4OZ7jXR2x5y1m/1LXsese1QyU4TkTI5FzwxEZAbO/HxiOue+mLIpQKsU2cFs7MMU5PM7Tq8VmXE
	JkNXHidQ5UN1M/ta6IvbVzgEm/8W/YgUTkWdFFioo3mVLdc5sOrUKRwsrH7X32slOzUOttW+YVz
	cRt+10vX3i80y+znDyD++TTWud78lgZeuCznf2oAIEv18NKD3x0MIqtjccJR3j1uK4k8JU8BQZf
	q/cjZ/vSAykznUUteJla/XGYSInDgzqC2nxVGbswYtUVZDe6yMb616XgXdYY370vcXmauUcvGPx
	Guyz0mWTqTuc+VywlMUoe0TJWGjGP1zr1QsV+6lTn7LTrIGG2+FC3r8JxZmEtgq02w8I0NTFjN9
	C5UjKkeRbPW9q5YCjCh3knaQjEoCtFNQbBeLDaqkH0STP+S/hWCPDsjiuFknyG0VaCSeR+NYKue
	6NuTdYdXqPQqWX9jTJCP/NIoYUczJVUvQlCNSujLIkGrkc3kik8G7y8s4DjvN90tQTQ9/2CdbrM
	Cwvyi6I7llau5U+Pcqu8GD7mSx2Dp1QbPa3jh9VM5YCoKe26EGpGTUNactl8y1VSihYu6ZWbbDF
	YpkU=
X-Received: by 2002:a05:7300:c7cb:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389e36008e0mr2517628eec.2.1796981401507;
        Fri, 11 Dec 2026 01:30:01 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:30:01 -0800 (PST)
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
Subject: [PATCH v5 3/3] drm/msm: Destroy the VM_BIND entity when its queue is closed
Date: Fri, 11 Dec 2026 18:29:39 +0900
Message-ID: <20261211092939.789-4-arpe1618@gmail.com>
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

The entity of a VM_BIND submitqueue is attached to the per-VM scheduler,
and msm_gem_vm_close() calls drm_sched_fini() on that scheduler when the
file is closed, which frees its run queues. The submitqueue, and with it
the entity, is only destroyed on its final put, though, and every
VM_BIND job holds a reference to it.

msm_gem_vm_close() waits for the fences of VM_BIND jobs first, but when
a job is killed, e.g. on SIGKILL while the process exits, the scheduler
signals the fence of the job before it frees the job. The free can then
drop the last reference to the queue after drm_sched_fini() has run, and
the final put calls drm_sched_entity_destroy(), which reads the freed
run queue in drm_sched_entity_flush().

Destroy the VM_BIND entity when userspace closes the queue, on file
close or with DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE, instead of on the final
put, and refuse new VM_BIND jobs on a closed queue. In the
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE path, do it after dropping ctxlock, as
destroying the entity waits for the jobs queued on it.

As a result, DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE on a VM_BIND queue now
waits (killably) for the jobs already queued on it, and a fatal signal
during that wait cancels the remaining ones, where they used to still
run. On file close, the jobs still queued when the wait gives up are now
always cancelled, as they already were when the exiting process had
been killed by SIGKILL, instead of being left on the entity. Cancelled
jobs apply their unmaps, release their pins and references, and mark
the VM unusable.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 92395af63a99 ("drm/msm: Add VM_BIND submitqueue")
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
The scoped_guard() in msm_submitqueue_remove() relies on commit
ea69d489d3a6 ("drm/msm: Rework queuelock"), so trees older than v7.3
need a manual backport.

If DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE should rather not block, the destroy
of closed VM_BIND queues could instead be deferred to file close, e.g.
with a per-context list of them. That would also keep the ioctl out of
a killable wait for the queued jobs, which the freezer cannot interrupt.

 drivers/gpu/drm/msm/msm_gem_vma.c     |  5 +++
 drivers/gpu/drm/msm/msm_gpu.h         |  6 ++++
 drivers/gpu/drm/msm/msm_submitqueue.c | 50 +++++++++++++++++++--------
 3 files changed, 47 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 46f91a426882..5b0b5be87cdc 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1618,6 +1618,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	if (ret)
 		goto out_post_unlock;
 
+	if (queue->vm_bind_closed) {
+		ret = -ENOENT;
+		goto out_unlock;
+	}
+
 	if (args->flags & MSM_VM_BIND_FENCE_FD_IN) {
 		struct dma_fence *in_fence;
 
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..3162bffc7a86 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -627,6 +627,12 @@ struct msm_gpu_submitqueue {
 	struct kref ref;
 	struct drm_sched_entity *entity;
 
+	/**
+	 * @vm_bind_closed: the queue was closed by userspace, and its VM_BIND
+	 * entity is being or has been destroyed.  Protected by @lock.
+	 */
+	bool vm_bind_closed;
+
 	/** @_vm_bind_entity: used for @entity pointer for VM_BIND queues */
 	struct drm_sched_entity _vm_bind_entity[0];
 };
diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index cdfc7a6c6848..83c76c7732b5 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -89,9 +89,6 @@ void msm_submitqueue_destroy(struct kref *kref)
 
 	idr_destroy(&queue->fence_idr);
 
-	if (queue->entity == &queue->_vm_bind_entity[0])
-		drm_sched_entity_destroy(queue->entity);
-
 	msm_context_put(queue->ctx);
 
 	kfree(queue);
@@ -117,6 +114,25 @@ struct msm_gpu_submitqueue *msm_submitqueue_get(struct msm_context *ctx,
 	return NULL;
 }
 
+/*
+ * The VM_BIND scheduler is torn down by msm_gem_vm_close() when the file is
+ * closed, but a VM_BIND queue can outlive that, as long as a job still holds
+ * a reference to it.  So destroy the VM_BIND entity here, when userspace
+ * closes the queue, rather than on the final put.  Both ways a queue is taken
+ * off ctx->submitqueues come through here.
+ */
+static void msm_submitqueue_close_vm_bind(struct msm_gpu_submitqueue *queue)
+{
+	if (queue->entity != &queue->_vm_bind_entity[0])
+		return;
+
+	mutex_lock(&queue->lock);
+	queue->vm_bind_closed = true;
+	mutex_unlock(&queue->lock);
+
+	drm_sched_entity_destroy(queue->entity);
+}
+
 void msm_submitqueue_close(struct msm_context *ctx)
 {
 	struct msm_gpu_submitqueue *queue, *tmp;
@@ -129,8 +145,7 @@ void msm_submitqueue_close(struct msm_context *ctx)
 	 * be any more user ioctls coming our way
 	 */
 	list_for_each_entry_safe(queue, tmp, &ctx->submitqueues, node) {
-		if (queue->entity == &queue->_vm_bind_entity[0])
-			drm_sched_entity_flush(queue->entity, MAX_WAIT_SCHED_ENTITY_Q_EMPTY);
+		msm_submitqueue_close_vm_bind(queue);
 		list_del(&queue->node);
 		msm_submitqueue_put(queue);
 	}
@@ -336,7 +351,7 @@ int msm_submitqueue_query(struct drm_device *drm, struct msm_context *ctx,
 
 int msm_submitqueue_remove(struct msm_context *ctx, u32 id)
 {
-	struct msm_gpu_submitqueue *entry;
+	struct msm_gpu_submitqueue *entry, *queue = NULL;
 
 	if (!ctx)
 		return 0;
@@ -348,16 +363,23 @@ int msm_submitqueue_remove(struct msm_context *ctx, u32 id)
 	if (!id)
 		return -ENOENT;
 
-	guard(rwsem_write)(&ctx->ctxlock);
-
-	list_for_each_entry(entry, &ctx->submitqueues, node) {
-		if (entry->id == id) {
-			list_del(&entry->node);
-			msm_submitqueue_put(entry);
-			return 0;
+	scoped_guard(rwsem_write, &ctx->ctxlock) {
+		list_for_each_entry(entry, &ctx->submitqueues, node) {
+			if (entry->id == id) {
+				list_del(&entry->node);
+				queue = entry;
+				break;
+			}
 		}
 	}
 
-	return -ENOENT;
+	if (!queue)
+		return -ENOENT;
+
+	/* Not under ctxlock: destroying the entity can wait for its jobs */
+	msm_submitqueue_close_vm_bind(queue);
+	msm_submitqueue_put(queue);
+
+	return 0;
 }
 
-- 
2.43.0

