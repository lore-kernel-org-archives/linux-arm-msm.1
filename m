Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810567;
	b=3qf2BSHXKL/Bp6Qhl7LJecQvklUf7JibN5UePsWH/2W9g0EzoMDQEoA6T7GuI+RGvgGL
	 Fu/dCaoGlb/s1VoUS+bI4WwZg3he4K/LpjjsImKMPe66e3cMOVW8tcWqjeEeISNItX7Er
	 39HwPx8sxPFuUkVUYbNsv+IyWYzlqiF94Eq/2LAEpeTBl+iGfqb7QvFuUjWI9h9XOO+is
	 W+I2oqE5Kn7ifcHBdyQUkg+N+vtWHE3l3u2QlaAQQNmFtNeBEooV1d3wWPmnNAitGJIvI
	 Ya5DJM7b2yU8tLjh6S1d/NfDdXoyoMOZ1n7+SYrmjC0K9y7uBLV+lUeQef143BiurzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gN+k0iukB8SgYAp417IoVAnzCrVbM8HCnG8oW+SBOOE=;
	b=ZtiFxESpdqDRgJm0ptWwfImyx8ui9K83AkVbR6n9OolFyvcKfwF+XHwAI/uwvgU6exrQ
	 Z0Nvv2Ac0TjZ+vx83/OfHXYH+vQzbqTf3PdRDXsI64MLs0QtkC3d9rnGz0T7DIx27vPW2
	 yd/3VW9yERlpdRWpgeiN4X7hXwZys6gptxy0iuDPvVPR+L2qXfKdVz1ObLmKFwOWEk/Pu
	 fM3B6UCr7toZYeOb7M6k5JsBedYBmK8Om2WBwcHTiXiBMh16UgYiZ0MFM1X77HZYhJQBE
	 1jeGtjRwKsK2YAGk9w/FFU2xzkh9Jr09sWiSYav/m1yCEeMEPkqEyywdD1qnh8X+a2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldFax3UW;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B874606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B874606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldFax3UW
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525b413cceso104254266b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810565; x=1797415365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gN+k0iukB8SgYAp417IoVAnzCrVbM8HCnG8oW+SBOOE=;
        b=ldFax3UWlo46UwKGaEWzNeWED6fn+92SB1XOO+rj/ywDr17edWqfylzlck2oD28KgT
         AD9QHDiOIvbnofnWbzb/3wtIlhoV/lGBPQrMzsO4b2lfYr7MOAm2erSz4QQ++B12/xTO
         N5W/uAdrWobtPVjmphbc5R6yBzJTns8gJ/CIrlglsNyx4p81ZDTyBWGT2C8HPUrNhRrd
         doZplmsuQH4aSAXl5l0ydvxr6LYAbxVzn+YQ5dZ2H/x457j2gIVacrMRrTDU0Kce7gGR
         YSJzro52ZAyEiod4BVW70kzIVY1TVCjjQ2r+abn09KBjHCcriXZeOM0+Dt4E79WKPJkx
         VbnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810565; x=1797415365;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gN+k0iukB8SgYAp417IoVAnzCrVbM8HCnG8oW+SBOOE=;
        b=IqXM19BQhCaB419EYN3ZN5X8UHlurP6Gmvbm5Ygvo4JqNuQ/t2l8T/kjhMUJngl/Fw
         T3d0cOZkH/vJKJkQiZwU2m4HSIKowV1GeVI8tHCVPtevxELzM5//Qj6DeiDETvTf43Pe
         nL2Io0t2PIySrE06IMm7UlkJ3xK9gD7S1U697jhYcgcsAUIJWkP4WHOYo6H+S4Yhncwi
         R+Zd1nj2l0xPHYgsvFfukQeP8wCRPx2iLjJUnD9Jk8pwwnNpwX+TYjKkg70+5zSUjPmE
         A4C+YZ6XIl6/ZioTmK0dk9JmARj3Gw7y1pS3MtZZn3pcXJMk/kn3zSqAEZo3EaTrHdaG
         +J5A==
X-Forwarded-Encrypted: i=1; AL+hErG4XfUFb5WNMso9eLmgycNObD7AzdQPp163MEGXuW9iuLQoL6QwW8lzlEehfDKBJ72P+mq+2sXKhkzGPH9p@vger.kernel.org
X-Gm-Message-State: APuU4Z/rto1dEvLtBjgTvVakf3df/Slnus7eDmlD3SWFuu837RNqCVBA
	EJ4XtEhKJTUIknSIpO5XN4XM9pWcqt2vcxliABVnZzMXC9yWQp75+Qt4
X-Gm-Gg: AZFdTZeRc/KiKuJBKC1l7PyUdE5sbAEg9jErVovlZ6TRfR45FYp4ZNFlrUaU+2N9EK6
	oYLdbYtRckhurhGEerAR672AaS6aV7mWB2on+WhXT7CIZGNPQ5MhqTPCLr88BFrJnBFHnK7cmY9
	+WUyYEDk1fjPwEHYBm1A4moXX04FbjKsA6kEQQJX3H5kqlOaTTqzguC4jMLd5ejSsq4lXWGG8yp
	VZoxFKeOre9GKAjtG2T0U4YyQhvF/x152Wm3N8d2dAIcRq6zgJ+aQ4+LQf5DOsequf/ooNkqn1G
	q+ncA8kVaBKQnqBXS6torjO7j40ae1jbNuJSrgxj+ZmIJXkTS2A3mcwQcmpEy4q1WqVsLtRJtaz
	7GMhmpAhaCq6Ilio6WvkZ0n9Vf2VPtGdYH5dDThaOImwR1nnI3biR4QGogaAOY0xn3ZMRHsFpA6
	MfVzOkhHkmxzimTahEEnfLISIPtQAAhdBmpmkau1OW3RYD/UHpN/FYxvSqnuSrcMrvXOfJctbnt
	VGC00wypeT5ojNu8FqWrd7ct5gyJJ9leLBDuqocB7ClsEGBXXl6u0qBq6yPtsqNYDCPofqIPjen
	BI56i0mXWKedxe88epZveqbOE3Or1g6PyVitgFcS28wTSYwnZQ++Irti1zI=
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id a640c23a62f3a-c55965bbc23mr114259066b.30.1796810564373;
        Wed, 09 Dec 2026 02:02:44 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597d79774sm63972866b.31.2026.12.09.02.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:02:43 -0800 (PST)
Message-ID: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Wed, 9 Dec 2026 15:02:14 +0500
Subject: [PATCH v2] misc: fastrpc: claim a reusable remote heap before
 assigning it to the DSP
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Jianping Li <jianping.li@oss.qualcomm.com>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), rpmsg probe hands the whole Audio PD
memory-region to the DSP VMs with qcom_scm_assign_mem() using the
region's physical range directly. The binding describes that region as
a remote heap CMA pool, and sm8250, kodiak, sm8750, glymur, agatti and
talos all declare it reusable, with only LPASS and ADSP_HEAP in
qcom,vmids. Pages of a reusable pool stay with the page allocator until
someone allocates them, so after the assignment Linux keeps handing
them out for movable allocations although HLOS has lost access to them.

The first CPU access to such a page stalls the core for good: no
interrupts, not even pseudo-NMI, nothing logged, then RCU stalls and
"SMP: failed to stop secondary CPUs". On a Xiaomi Pad 6 (sm8250) this
reproduced within 1-3 minutes with a few browser windows open.

For a reusable region, allocate the whole pool from the device first
(the region is already attached to the rpmsg device as its DMA pool),
without a kernel mapping, and assign that allocation. Release it only
once it is back with HLOS: on remove, on a later probe error, or right
away if the assignment fails. If the hypervisor refuses to give the
pages back, keep them allocated. no-map regions keep the current
behaviour, except that a probe error now also returns them to HLOS.
The DMA mask has to be set before the allocation, so move it up.

The SDSP pool on sdm845 is not affected: its qcom,vmids include HLOS.

Tested on Xiaomi Pad 6 (sm8250) with the stock sm8250.dtsi: about four
hours of desktop use plus a one hour stress-ng --vm run at 85% of RAM
that drained the CMA area, with no hangs.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
Changes in v2:
- Fix the driver instead of marking the sm8250 region no-map, which
  broke the DT ABI and kernels without 9e47ad9c562e (Sashiko review).
- Correct the Fixes: tag.
- Covers every SoC with a reusable remote heap, not only sm8250.

v1: https://lore.kernel.org/all/6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com/

 drivers/misc/fastrpc.c | 112 +++++++++++++++++++++++++++++++----------
 1 file changed, 86 insertions(+), 26 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627..4b112c1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -317,6 +317,8 @@ struct fastrpc_channel_ctx {
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
+	/* DMA cookie of a remote heap claimed from a reusable (CMA) pool */
+	void *remote_heap_cookie;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -2530,16 +2532,88 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 	 * userspace.
 	 */
 	if (domain_id == ADSP_DOMAIN_ID) {
-		cctx->remote_heap_addr = res.start;
+		struct device_node *np;
+		bool reusable;
+
+		np = of_parse_phandle(rdev->of_node, "memory-region", 0);
+		reusable = of_property_read_bool(np, "reusable");
+		of_node_put(np);
+
 		cctx->remote_heap_size = resource_size(&res);
+		cctx->remote_heap_addr = res.start;
+
+		/*
+		 * A reusable region is a CMA pool: its pages stay with the page
+		 * allocator until they are allocated. Claim the whole pool before
+		 * handing it to the DSP, or HLOS keeps getting pages it can no
+		 * longer access once the hypervisor has reassigned them.
+		 */
+		if (reusable) {
+			dma_addr_t dma;
+
+			cctx->remote_heap_cookie =
+				dma_alloc_attrs(rdev, cctx->remote_heap_size,
+						&dma, GFP_KERNEL,
+						DMA_ATTR_NO_KERNEL_MAPPING);
+			if (!cctx->remote_heap_cookie)
+				return -ENOMEM;
+			cctx->remote_heap_addr = dma;
+		}
+
+		res.start = cctx->remote_heap_addr;
 	}
 
 	if (!cctx->vmcount)
 		return 0;
 
 	src_perms = BIT(QCOM_SCM_VMID_HLOS);
-	return qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
+	err = qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
 				  cctx->vmperms, cctx->vmcount);
+	if (err && cctx->remote_heap_cookie) {
+		/* Still owned by HLOS, safe to give back */
+		dma_free_attrs(rdev, cctx->remote_heap_size,
+			       cctx->remote_heap_cookie, cctx->remote_heap_addr,
+			       DMA_ATTR_NO_KERNEL_MAPPING);
+		cctx->remote_heap_cookie = NULL;
+	}
+
+	return err;
+}
+
+/*
+ * Give the Audio PD remote heap back to HLOS and release it. If the
+ * hypervisor refuses, the pages still belong to the DSP VMs: leak them
+ * rather than return pages HLOS cannot access to the allocator.
+ */
+static void fastrpc_free_remote_heap(struct fastrpc_channel_ctx *cctx,
+				     struct device *dev)
+{
+	if (cctx->remote_heap_size && cctx->vmcount) {
+		u64 src_perms = 0;
+		int err, i;
+		struct qcom_scm_vmperm dst_perms;
+
+		for (i = 0; i < cctx->vmcount; i++)
+			src_perms |= BIT(cctx->vmperms[i].vmid);
+
+		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
+		dst_perms.perm = QCOM_SCM_PERM_RWX;
+
+		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
+					  cctx->remote_heap_size, &src_perms,
+					  &dst_perms, 1);
+		if (err) {
+			dev_err(dev,
+				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
+			return;
+		}
+	}
+
+	if (cctx->remote_heap_cookie)
+		dma_free_attrs(dev, cctx->remote_heap_size,
+			       cctx->remote_heap_cookie, cctx->remote_heap_addr,
+			       DMA_ATTR_NO_KERNEL_MAPPING);
 }
 
 static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -2589,6 +2663,9 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		}
 	}
 
+	rdev->dma_mask = &data->dma_mask;
+	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
+
 	err = fastrpc_init_reserved_mem(data, rdev, domain_id);
 	if (err)
 		goto err_free_data;
@@ -2607,7 +2684,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		data->unsigned_support = false;
 		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
 		if (err)
-			goto err_free_data;
+			goto err_free_heap;
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
@@ -2615,7 +2692,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, data, true, domain);
 		if (err)
-			goto err_free_data;
+			goto err_free_heap;
 
 		err = fastrpc_device_register(rdev, data, false, domain);
 		if (err)
@@ -2623,14 +2700,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		break;
 	default:
 		err = -EINVAL;
-		goto err_free_data;
+		goto err_free_heap;
 	}
 
 	kref_init(&data->refcount);
 	atomic_set(&data->ctx_seq, 0);
 
-	rdev->dma_mask = &data->dma_mask;
-	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
 	INIT_LIST_HEAD(&data->invoke_interrupted_mmaps);
 	spin_lock_init(&data->lock);
@@ -2651,6 +2726,9 @@ err_deregister_fdev:
 	if (data->secure_fdevice)
 		misc_deregister(&data->secure_fdevice->miscdev);
 
+err_free_heap:
+	fastrpc_free_remote_heap(data, rdev);
+
 err_free_data:
 	kfree(data);
 	return err;
@@ -2691,25 +2769,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	list_for_each_entry_safe(buf, b, &cctx->invoke_interrupted_mmaps, node)
 		list_del(&buf->node);
 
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
+	fastrpc_free_remote_heap(cctx, &rpdev->dev);
 
 	of_platform_depopulate(&rpdev->dev);
 
