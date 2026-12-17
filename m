Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545736;
	b=lozTvpPPqAXaGB1i2ekEfy4rVwd7BZz8NnCrPvozlxZ93bJuwF4x9Ejm2pIDqmQApbfB
	 uQfG6T0/fiLAWrhaOv/zTRfXcxdMGklH2sT42HWY8iE2SP83UbGuov1eyVNcFHCj2oJm1
	 u/B64lx/mMUZ51KlfRPRKC5Tp077Y7JPaRghy57kqV63gXvm0puEQEOM9t2ngjGG2Oy0R
	 La4b9ISz5sjoFKVK4zkTMadLjUh+DuVFjvCO4D9Kb/rf/6oNXT/szVNu3mm+nYdWEnVf6
	 YzhOQQxd3jgco8W5Uyl4ydF/GRX9t/Lxdg9Q0cfYAbDPJT9ftpKqArVNWXU0qjQPz2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
	b=IiHIfPNr+hRoob/MAH1hXJ7FF78uRw3s4dRPTNzx0dN6HJgCl7zlQC4annjCuVxEBFqu
	 cLmpr3KDNOlX+YuWo6z488pgnYr+55oe2uO1nKSLNGMGFOwTDUli97Jt8qfDNCc9+jOGa
	 JaymykFivZY1GqxVcMHgnuy0nF5Ixf85YoqByanGCOUx5SeJLaEFWm9+hJ3SAwIS07HRq
	 ARX2HBJ49EcH6PVsV0ulFhe40HOIhihFnxiQx1sAXwPWocmW25svgdqmHq2pYzWhYOAQC
	 fRIA/7+hXBfZ1JV2x/onJ5cmXWqFJzQ2hgRrjRug5WK41PZbEnwnlHjr3Mq8w0LECnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI+blaU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45226606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45226606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI+blaU0
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso1110805a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545736; cv=none;
        d=google.com; s=arc-20260327;
        b=UuI1LiFwskoS2zf5mxJXUybS8Sjkas3galndIRjU28W5/iNFVyDcVJ4ePtTJJvZdsy
         gvMLIZFC8OP1ajF3ONAy56lheYWlF8nmzKOKt14CaBaHTJxKQpHxJhJS/cJjSMGHdNzD
         9zAAdSpTq1wTid9OYyDnn/M0OiWRlv4NXT1maar4Bl55MyfdSlJvQoAufbQ5Cx/IFhTJ
         DtcX2nKce/EWTXZUUHJiMrgNOmov21dpfOD1jpKpVfXupZnzYd9hpucLF/EPVIoPXXWs
         0cXfiNdr3lvwzt/PWsm+YCtnpm2hVC7xCyTSHwtvC4vlikf8aCJIIaC2JnQ5F0AC3W0z
         5LBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
        fh=UgqufJ5vOJ5W4DRku8+T+rN7GER2AuzBwWPCgfCuwIg=;
        b=DJYGpv89yXcBWxZjGXalycL/8SA6BA7QcNK+vKTbbMaCPrnmy+wMA8WmqjARdAYqUO
         4EUlm5wMNlgRF8P/Dg0pO/DI+bQ6Y972/MRlkWP2+PJFoBU0TlFsVCukf1eaQ4aDXP9k
         Gl5XRPa1aIG46KBakbqRfzwcMQHEyEpU4VzxJQ1kaZlwWK9ubjvJMe9FwXmhGIIohd+x
         f9Nixb0BluhosIrlMTwGgra6tqMkGblFsrn525443Pk2+HBhd3N+IX16IhsQ2jO2iOnZ
         l0Pifiv/rfAxADM7RCQ3iNwov7z0XGa+XfnLcs9KZHbxlBkvP/yHCXk7ImQf4L+Qx6bm
         YcBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545736; x=1798150536; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
        b=zI+blaU0RpsA6mgZGttS6auRhR6RYgg89ljRureXPH6iCOQKVaPCn2Ft4/94qZcKKs
         ai4qhlYxNeoxx0Peydhy6KNoTt11d2D+usfjW1elSiwEvRGJyBD4K1LlY7ePTZSyY0Gl
         xgULjGckeNAY1lY2TQ0HylJ9/4VOEFGP0Xs4+vxmHau34sc+eYs+V9YLBDIqnQNd5Kq5
         wrw99oU/yUf/T+C9Ascwdb95nkQpSINCzszkzNP22YvT4r1UZJst2DSN8lW4OAlpfRi5
         wJRAp4XUcI36SdEuDZKUCAyjtREMy1xENJC7tqq5NaHL0BhdGbx7U4ugmLWy2yLOi+jp
         4Ggw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545736; x=1798150536;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
        b=FRBIag7ymLeu73hSp0u+1i8MMOnmNd5NpreasLChh+RAVtjSYCLpr+mI6P0gn2IjIC
         79Sh070Qp3d+qp/q6uvYQWq5iTBkbrZt8vLJ4CPn6AHiFVUzCvkDC26IQVqcTSgd2eYi
         ZKikwZBOdvonoNQBFPmZU0x1uDWNW7tClubLgANqtZ1fZkVnTYOJVm14uijLJoyBQpaD
         q72gvu9aoSuCVih90HUzCF1JvFpjaRvTIFC46Ov5t2zfqRNS0AjkQdMTkjvrEoPFRGD/
         J4Im9oB+W6F0ZG3j3XcOiDZeHzkCKSlYB1RImqXPnrFaspuehz1dXPzgWoQR0wyH594h
         iWVg==
X-Forwarded-Encrypted: i=1; AL+hErFEfP13zcGvP0DTK+WrwsDu7xu6dM89oaGUZ0MlCvcvkPMWILaJIllMSsrIpXabL4WvTKWtTUwbeu0vaQS7@vger.kernel.org
X-Gm-Message-State: AB4q+uHI5AWyuxAurUyhZWZq7YHGxooncdI4O51T7tnozPK06dIxy7Pk
	BCib6kM5XeXTUbZvRJ8R5rkCEfZhOrHJg6xm7JG+XhPMy/yjwltLv189wdZBLMm0IiO0/aWIuEe
	w012VtmkZaufa0Ady7p+ijgjxX6+e1LQ=
X-Gm-Gg: AZFdTZen52jVEND6ypnZPRRLB1hKvsSn6fzB2pTYVnyLEfmv3cNFfjHYE4H2IDv8b+A
	pu1/x5hHYtoYQtbpZVItWRqW5MZQ6a/7a99ukVZ8jPYkuTTo92vz34gqR22ZQDnY2j0pgK252uD
	lsIKpW1zjJSFnVfOudy8fx9YAAjloF3lKs3D4GRddxJn2yTPJC6IULU4SB73HPDhPoxaPshzytu
	0INA6tT30j8ZDNX6CMJ7OXOK7VNIiXxh+TTnHU+VFkZL1gHNKG2Yt2SbR8atID8RiRfQBswun32
	uvEkerN5biN9FsKqRbTjyHXJsFSUy2bHg7+p2MNLZJzx9wBKgLJjyJha/SJZE+xnmv0unRoTa1c
	O3Qq8c1g0P/YMbCtG1Tj9Xg/lvezDdl9xoUVoHsAUtHQyZtmQwfS48VQ1MsqOk3MY3A==
X-Received: by 2002:a05:6a21:8a89:b0:423:9742:e3e6 with SMTP id
 adf61e73a8af0-42b422096aemr96180637.5.1797545735526; Thu, 17 Dec 2026
 14:15:35 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:34 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:34 -0800
X-Gm-Features: Aa3M54ptY7DCB9NgnCQ-WU_IWj3WaPwae9owtk_gh05QnJNCPleq7au-UMVJAcQ
Message-ID: <CAJ5MVFLFw3Y9HjYqU0MTK=OcmchEyrKJdYCQmFxO8Axs8_oYpw@mail.gmail.com>
Subject: [PATCH 1/2] misc: fastrpc: allocate reserved DMA pool before SCM assign
To: Srinivas Kandagatla <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), fastrpc assigns the reserved-memory
region to the DSP at probe time without allocating it from the device's
DMA pool.  For a reusable shared-dma-pool region, the pages remain free
in the buddy allocator as MIGRATE_CMA while ownership has already been
transferred to the DSP.  The HLOS can then allocate, migrate or map
those pages through CMA, dma-heap or page migration and touch
XPU-protected memory, which hangs the CPU.

If the device has a CMA or coherent DMA pool, allocate the entire
region with dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
calling qcom_scm_assign_mem(), and verify that the returned DMA address
matches the reserved-memory range.  Release the region back to the
HLOS and then free it to the DMA pool on remove and on probe error.
Regions not backed by a DMA pool (no-map reserved memory) are never in
the buddy allocator, so keep their previous handling.

The DMA pool fields in struct device depend on CONFIG_DMA_CMA and
CONFIG_DMA_DECLARE_COHERENT, so guard their accesses with the matching
ifdefs to keep randconfig builds working.

Also set the DMA mask before devm_of_reserved_mem_device_init() so a
coherent pool is validated against the real mask, and initialize the
channel lock before the reserved memory is set up so the release path
can use it.  Keep the devres-managed reserved-memory lifetime instead
of calling of_reserved_mem_device_release() manually.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/misc/fastrpc.c | 156 ++++++++++++++++++++++++++++++++---------
 1 file changed, 124 insertions(+), 32 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ca5af64f3..a0249f101 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -324,6 +324,8 @@ struct fastrpc_channel_ctx {
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
+	void *remote_heap_cookie;
+	bool remote_heap_assigned;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -2625,6 +2627,72 @@ static const struct of_device_id
fastrpc_poll_supported_machines[] __maybe_unuse
 	{},
 };

+static bool fastrpc_has_dma_pool(struct device *dev)
+{
+#ifdef CONFIG_DMA_CMA
+	if (dev->cma_area)
+		return true;
+#endif
+#ifdef CONFIG_DMA_DECLARE_COHERENT
+	if (dev->dma_mem)
+		return true;
+#endif
+	return false;
+}
+
+static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
+					 struct device *rdev)
+{
+	unsigned long flags;
+	void *cookie;
+	phys_addr_t addr;
+	u64 size;
+	bool assigned;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	addr = cctx->remote_heap_addr;
+	size = cctx->remote_heap_size;
+	cookie = cctx->remote_heap_cookie;
+	assigned = cctx->remote_heap_assigned;
+	cctx->remote_heap_addr = 0;
+	cctx->remote_heap_size = 0;
+	cctx->remote_heap_cookie = NULL;
+	cctx->remote_heap_assigned = false;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (!addr && !size && !cookie && !assigned)
+		return;
+
+	if (assigned && cctx->vmcount) {
+		u64 src_perms = 0;
+		struct qcom_scm_vmperm dst_perms;
+		int err, i;
+
+		for (i = 0; i < cctx->vmcount; i++)
+			src_perms |= BIT(cctx->vmperms[i].vmid);
+
+		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
+		dst_perms.perm = QCOM_SCM_PERM_RWX;
+
+		err = qcom_scm_assign_mem(addr, size, &src_perms,
+					  &dst_perms, 1);
+		if (err) {
+			/*
+			 * Leave the allocation unreleased: returning pages the
+			 * DSP still owns to the buddy allocator can hang the CPU.
+			 */
+			dev_err(rdev,
+				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+				&addr, size, err);
+			return;
+		}
+	}
+
+	if (cookie)
+		dma_free_attrs(rdev, size, cookie, addr,
+			       DMA_ATTR_NO_KERNEL_MAPPING);
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2647,21 +2715,57 @@ static int fastrpc_init_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 	}

 	/*
-	 * Audio PD (ADSP) is a static PD: cache the region so its lifetime
-	 * is tied to the rpmsg channel instead of being controlled by
-	 * userspace.
+	 * If the region is backed by a DMA pool, allocate it before assigning
+	 * it to remote processors. Reusable CMA pages are still in the buddy
+	 * allocator as MIGRATE_CMA until allocated, so assigning them to
+	 * another VMID while they remain allocatable lets the HLOS touch
+	 * memory owned by the DSP and hangs the CPU.
 	 */
-	if (domain_id == ADSP_DOMAIN_ID) {
-		cctx->remote_heap_addr = res.start;
-		cctx->remote_heap_size = resource_size(&res);
+	if (fastrpc_has_dma_pool(rdev)) {
+		dma_addr_t dma_addr;
+		void *cookie;
+
+		cookie = dma_alloc_attrs(rdev, resource_size(&res), &dma_addr,
+					 GFP_KERNEL,
+					 DMA_ATTR_NO_KERNEL_MAPPING);
+		if (!cookie) {
+			dev_err(rdev, "failed to allocate reserved heap %pR\n",
+				&res);
+			return -ENOMEM;
+		}
+
+		if (dma_addr != res.start) {
+			dev_err(rdev,
+				"reserved heap allocated at %pad, expected %pa\n",
+				&dma_addr, &res.start);
+			dma_free_attrs(rdev, resource_size(&res), cookie,
+				       dma_addr, DMA_ATTR_NO_KERNEL_MAPPING);
+			return -ENOMEM;
+		}
+
+		cctx->remote_heap_cookie = cookie;
 	}

+	/*
+	 * Cache the region so its lifetime is tied to the rpmsg channel
+	 * instead of being controlled by userspace.  Both ADSP and SDSP
+	 * regions are cached for teardown.
+	 */
+	cctx->remote_heap_addr = res.start;
+	cctx->remote_heap_size = resource_size(&res);
+
 	if (!cctx->vmcount)
 		return 0;

 	src_perms = BIT(QCOM_SCM_VMID_HLOS);
-	return qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
+	err = qcom_scm_assign_mem(cctx->remote_heap_addr,
+				  cctx->remote_heap_size, &src_perms,
 				  cctx->vmperms, cctx->vmcount);
+	if (err)
+		return err;
+
+	cctx->remote_heap_assigned = true;
+	return 0;
 }

 static void fastrpc_notify_users(struct fastrpc_user *user)
@@ -2713,9 +2817,6 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		return -EINVAL;
 	}

-	if (devm_of_reserved_mem_device_init(rdev))
-		dev_dbg(rdev, "no reserved DMA memory for FASTRPC\n");
-
 	vmcount = of_property_read_variable_u32_array(rdev->of_node,
 				"qcom,vmids", &vmids[0], 0, FASTRPC_MAX_VMIDS);
 	if (vmcount < 0)
@@ -2727,6 +2828,13 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 	if (!data)
 		return -ENOMEM;

+	rdev->dma_mask = &data->dma_mask;
+	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
+	spin_lock_init(&data->lock);
+
+	if (devm_of_reserved_mem_device_init(rdev))
+		dev_dbg(rdev, "no reserved DMA memory for FASTRPC\n");
+
 	if (vmcount) {
 		data->vmcount = vmcount;
 		for (i = 0; i < data->vmcount; i++) {
@@ -2748,10 +2856,7 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 	kref_init(&data->refcount);
 	atomic_set(&data->ctx_seq, 0);

-	rdev->dma_mask = &data->dma_mask;
-	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
-	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
@@ -2809,10 +2914,15 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);

 	of_platform_depopulate(rdev);
+	fastrpc_release_reserved_mem(data, rdev);
+	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;

 err_free_data:
+	fastrpc_release_reserved_mem(data, rdev);
+	rdev->dma_mask = NULL;
+	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
 	return err;
 }
@@ -2836,25 +2946,7 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);

-	if (cctx->remote_heap_size && cctx->vmcount) {
-		u64 src_perms = 0;
-		int err, i;
-		struct qcom_scm_vmperm dst_perms;
-
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
-
-		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
-		dst_perms.perm = QCOM_SCM_PERM_RWX;
-
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
-		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
-	}
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev);

 	of_platform_depopulate(&rpdev->dev);

-- 
2.56.1
