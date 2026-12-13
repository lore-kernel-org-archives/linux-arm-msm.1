Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165131;
	b=476I/+c3AJSZKU6iBvV2IrAfkUWCcHXA/0oyErNyu6xV4ipONkLqOUrO3lmiSAD4DQQP
	 FbLGF0epXTZg/SUPweMlDlw5Kx1OxQ011FS0U1SY/fyjp3nUsXluGHD7usVITrD3ON2nY
	 OoxD6JERwTc0XV3rAlgicUqSXP/Zdr9KSW+T63wZnZ1mS0/s5pAmGWK1/ylfzQTCbAIke
	 7qi8NgQH5CyYND5wEmpcjXju6HuGFUTe0xRd4JOQkSxef36PzZVd4TxEPnVpUYPnzAecC
	 exOePQnyOkU2rbnPZedVblo7gbt5KIuCCuxOegYsnCeJaaf1btyRv6toM2do1q2H9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
	b=ncnWGNWTiQs+WOPMB2otE68yVgWcXX3TYdE4LZlHg0jwccvw3SmKku+Up6JSjkO9DiUV
	 XEGeECSFoX3RZ0K3k30yV3PIN7po97yv4d34LNWCcB58mqN0XYLBDdlPF21yKE1cDvqh9
	 k05hcIK8C5/l9eRUVF08Ub4lxv1153Tp9VXDEEg8dpzfKxuDhLFNFlcuR/9Z9mVtf2svb
	 1FKQrHHb6HGrj18owyXaTB4++oXAUHn6SbSpn96NbHBShVw2e1TqKF8r0OHxXuM/SJbPK
	 RHfJ3r8OqzDF62g5cuRTzVjaEz0w+2n3p6Zr/Lf+RIynEBHr2RqFPjPkao8VFNtSFJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om9+VL7B;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC93606A336
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 12:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC93606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om9+VL7B
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e4d5835090so91695b3a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 04:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165130; x=1797769930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
        b=om9+VL7BqjKNxy6xTWkYwskaQqN7eLBNMeRl8v+RxPf6B1M8lYcAVYKamBETxpNBu1
         i2EnMx9hpgqJgkmYmHVbBx8e5vhzGs/98iVANtao3dwE4oBZj2yoNP8JbRUIEAnyto4P
         VMNM1S1FQ3j9O6nz0Mi5yCCUy/Erf9AeCJHMbc3jqheSjWURljD75qWwE6NZumdA9Mw3
         4naj8RgJHnEqPvI+W4ZhDIiAb2emf086SFgJkVGcG3C7IunG+1NaX8rbBJykYVN7hvOO
         YNCfZRFVpV63qBBwFnZFZhhHk+B+Xh1y3kgtIQgj0hAGhtwGpWvfhpczpGJEJQYBvVLL
         rMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165130; x=1797769930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
        b=CUVSrycsNBOcrOBSW+Gs1IMxamjr01zvH60+xnbXYkmZDUB1UgamSwLe3YUVSCnZhC
         rKnn54VqcE8QGiqZgp7tW+w6OLuojWPFA57igGSOTM5v7y2x4aEyGlqA+TyocsqHGiCe
         MFbucDjLfR0pHCkmRfUjaP9ISYzopubj6qdunLBqLz4tj3/64L+k680jp733ssbYm4o/
         54WBbj/2ZESsF8nUKyUfSPfmn61bpiEd9GKnDm5nGy1Vmpy4lUVlR8Cg82CAMj8lw+sQ
         fPNGDzt7tG6aGZFSwa0KD+IbGADV3duySJnTYD556s4pnNAyT2MrCmWiCrpz4b/FpHAp
         xVwA==
X-Forwarded-Encrypted: i=1; AL+hErEMi0fkNmt4AB+kIEihCAQAPVXev1tilmmMg2eGpSbPJI1zEph5yuFobQ/2fIyjBNO/kYUQLcRBxthfe7QS@vger.kernel.org
X-Gm-Message-State: AB4q+uH72xDdZr7n61TfHAUTdHYCjVytAvPiKmnlmA3oDa8q0L8+e1tt
	cWa199/87hm70esXe9XdYWfKn5ywSSCyzIZaYaQS8Sh7Dm+mmDsjrCfA
X-Gm-Gg: AZFdTZdGCeO8ONhx8hUI5EJZxDlXZZZJlmylv80GvVZFBCNDEtDEpeqyehli5vGhHY2
	LHI8bri3cohsTPCFL4wz4YyXZrI31P0mWk5086HntKa+EciDMhnu5By/MrDLMgK7L72jx2WCS42
	eShh40aXPW3yAravZboqVbwaew1puDD2yeH2f45e4bz44MLippoRltfHEIIG1nCHR/qUFB6N8KL
	hvt5rBeqybu91ZC3DZMbCwp7UBQwL59jui/HEIQ4qK8CTmCkktEFGo5s5gHRd1Qu26powT+RwHM
	QI9O60bKcn4fO2ZfOtO5FPI/vBxaBwMm0GBVnuWbnEk/F4qqTOsPc65JiX7/APHZ2Ni1ldGSQ+c
	Jkb27RPzrKB5kC+qhPJOvVKHD96ncrvQMbVfZVv4C4s9AnOo1Z9eIY3lWskWDvW/gt/DsQfK1mk
	1njxQfod7aQoWXQKijrMeQg3ay9sxVGO50E7ofZVNnliMFqg26CWbACs0x9+l6R7M+TyKe8mRX0
	oAUCSHV6apDWYorKrwjwGxQsSYDcKqkhimvDUGVyJJu8Apjy1IY0t5CRPeJIW5xsetB9rXyleV+
	JDSzbe5P8f3DMLYYRm5Bby8iw8xfyjGZO+fEF4yzTAO3RdLaMQZEEHvSyKzgaEZLWb/0xbh1J8O
	SkGI=
X-Received: by 2002:a05:6a00:b00f:b0:8e0:75d3:12b5 with SMTP id d2e1a72fcca58-8e93bb02047mr3861345b3a.1.1797165130289;
        Sun, 13 Dec 2026 04:32:10 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:32:09 -0800 (PST)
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
Subject: [PATCH v9 7/7] drm/msm: Hold the VM_BIND queue until the end of the ioctl
Date: Sun, 13 Dec 2026 21:31:30 +0900
Message-ID: <20261213123131.1149-8-arpe1618@gmail.com>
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

msm_ioctl_vm_bind() takes a reference to the submitqueue, and hands it
over to the VM_BIND job that it creates. Once the job is pushed, the
scheduler can run and free it, which drops that reference, but the
ioctl unlocks queue->lock only afterwards. If userspace closes the
queue with DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE in the meantime, the put by
the job can be the final one, and the ioctl then unlocks the mutex of a
freed queue.

Have the job take a reference of its own, and the ioctl always drop its
own reference at the end, once it no longer uses the queue. The submit
ioctl does not have this problem, as it holds a reference to the submit,
and with it to the queue, until then.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v9. msm_ioctl_vm_bind() has unlocked queue->lock after the push
since 2e6a8a1fe2b2. The update of vm->last_fence from a2c546e13376, and
the creation of the fence fd that patch 4 moves after the push, made the
window longer.

When the put in the ioctl is the final one, msm_submitqueue_destroy()
runs in the ioctl. A job that has not been freed yet holds a reference
of its own, so the entity has no jobs left then, and destroying it does
not wait.

 drivers/gpu/drm/msm/msm_gem_vma.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 6a8386a0d41a..f3136e531415 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1137,6 +1137,7 @@ vm_bind_job_create(struct drm_device *dev, struct drm_file *file, struct drm_gpu
 
 	job->vm = vm;
 	job->queue = queue;
+	kref_get(&queue->ref);
 	INIT_LIST_HEAD(&job->vm_ops);
 
 	return job;
@@ -1842,14 +1843,15 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		 */
 		if (ret && !pushed)
 			vm_bind_job_free(job);
-	} else {
-		/*
-		 * If the submit hasn't yet taken ownership of the queue
-		 * then we need to drop the reference ourself:
-		 */
-		msm_submitqueue_put(queue);
 	}
 
+	/*
+	 * The job holds a reference of its own, and once pushed, it may have
+	 * been freed already, so drop ours only now that the queue is no
+	 * longer used.
+	 */
+	msm_submitqueue_put(queue);
+
 	if (!IS_ERR_OR_NULL(post_deps)) {
 		for (i = 0; i < args->nr_out_syncobjs; ++i) {
 			kfree(post_deps[i].chain);
-- 
2.43.0

