Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165114;
	b=IwJDIBunAl2e4OPhGS7bGsQVZ2lImrGZCJuTL+qiEvEjIkNfg3mLAjvb9YaXJRLHJ6B9
	 FZK9phipziCu5mz8ZcPjQEVOgmi/Y5mN2g+bsGgxl6zvP04YtIQdSf1zh0oFbs5aySSvH
	 ZPyyqVBoSg58IKjZAyKRT6wLDchU2jBHimfn+zeJsnHZAH1lcaUrtbezjGYpE0LSSPM8a
	 YysnuEMWdXpnSixHpKWzawxLlqbG6OdLRoFGB4mQcDj1SwnYMqByGIsHlO0NWGWBCQAi2
	 SA8wwcYhMUys0BfCIM1C3m0yOoXivRGiBfWOpqyn+9kFWKpENvjh6IdmkBGxSuC4l5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
	b=vk6aRVG9qaHjk4khF7oyWzeg7tPTjb0QxMXijwMkMhUrPKoSIxbmJqxQ6YdK0apafjuX
	 y9jFF4OP8WDcbfYVFqO7JvXAhgQFxOe6ycMovOCAm3k3Ov/5AIb9qngJH8wuS8CQKp6IP
	 bA+mUo743Qrj2n0Ok5JL1yqzM7JNvz7KrDdj8w5HhneC5ectWHTNbuosUrvoYQbCqRyi1
	 8gdf634pdnWm2imeA2I1P7otalDsTkPHCFCqGeDF+hszTxY+yHuy0p7c2vZ8PzVmgJK8Y
	 Bov1Bs7x7O8+VoznQ2VCxXgEi2g9owWmQuuZ+1hNfiXz5+Lqtk5+a4FO5CjgJ5C/23A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaMlz7Et;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6564606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 12:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6564606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaMlz7Et
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8bef8d4fb90so160994b3a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 04:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165113; x=1797769913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
        b=QaMlz7EtWUxC1pEb2HnR2qpGuMBNcwlD6Kf+RUkjGgIo+jG+oqZNbd9QWd9C9UDtHI
         XgSS2DKWEA5TVLXOoVPc/p114mwSf2ah7HBE/EjrHQ4B7BlSrle3/oggjuJ7besO2F5i
         GLry9dPlVa0o2qO79J9++sQ9kzn6j2GWa7fSbI7z8sn4Z3JFzPS09xaka0G/+iGdJpde
         5bdJnkH2jqYSqWSSdNSg/rBYubQ6xRpZlQXsUDNFq1To+A5UzaorK4nNhQFiZacZ8LWt
         6GDEdCV5tnRozli1tP7lX3jxsVDH7F1V6HAI2HaCBGKhYQdUa8CGAvkC2C7amfo+8A4c
         xgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165113; x=1797769913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
        b=FrT2OkUWivA++aqmkrA7qUCP0+96b1/1ZXH4Kqb/kempgZ4SZHO9OAma+w57ccWVIH
         PH/O80oMW2GKWFvUy5kjRVR86gfHgpf1YQPJBaJuxnY8DpQiBbGP6A0Lbeuqesv0KETc
         Ta+ayM46czEvbaDAJWgkBGvJPcH927em5aULAeEvJiYAaamdXpuI9+c/KxmqVBwI3soH
         ORxNhC3WX0itxDs/IXJd5iVGnMSjNBRxdpHhOjjp4e31MLSC3zXR+/6R5kGtdPp4RjMD
         sN/pKja33jtEWD28Wfy4tXYEdHiPqNIINNaSh83vaxPxluya1Bs18PDcxXb9e6Ci72Yg
         MOXA==
X-Forwarded-Encrypted: i=1; AL+hErGe4NA4Tt7gQRI220IkeG51kVX6Y8RXHK0SxVUt7DLNylREIvDVpAEMQgIajMGhejjI/Snv4ZyL3wBSr9TH@vger.kernel.org
X-Gm-Message-State: AB4q+uFzx9WV86ecKYhUrVvE/kBLHVyXYNibFYAj9D9bnvzKnJK9v+nW
	cv0TS9vWkycd5QEZJli82w6WM+6yJ1OJRCPwWPqVuVOIgJQNyCd+YPsi
X-Gm-Gg: AZFdTZcAhFBMhO+55Kmx9e23pwNWIvy8W1ePzCASTjZy2JGhtvV541yP4ePpaukSSSn
	jrbccC07IJBxmr3BbRnd7WWh/A8e2EgHlU3KZwanLiDza3gp5OWtk1UQ67ChZuWXlT/xj4G0cDT
	nAdVPB8p7w23gUMmP0uM6N3PYpO+/MQxPNn07VAvB1PHBxR1rBtV0N/2M4Jxza/vpYs1OKRBsol
	A5yHk2OUWljs+l8WhCDeUzuqHNdvzXojMedkkv7aVZLTq5h/qyM4mrgRCzCOw1+QfhOrufB6ano
	KU/oDxlGnUEcar44R1d1Srtb6PoQQ2eMMZJi8j5uh+zY2068rtvSuEdY2XJYNklGMnehVJIYt59
	up7SztvcpsVNyukCgVxdqgce+vaumUInU5I9Eiu3t3qynb0iXJrLmNh4Yh8eMvGane4kpGsAP04
	rHki9yG0JI+yShDtE1Oumisvao5KS93SYTrGk4T5VIPtRxIgu02/BW4100FMy5zFFaSbOYqAUDa
	v/T1CeqccJ0fuyiuph8F0yZIbt8v56HrCKuFBMR1p40X0WGUiJNSW5zo19fdP/yeGkRpaeTzR4z
	B+Ed6253DxSZwofo/l0xldTzvmL+BobdLEpecjLUgN5zPXD0zg721Bx8K6so/iyU8KZ784WXZ/V
	GtyI=
X-Received: by 2002:a05:6a00:6b91:20b0:8a0:4f14:8a4d with SMTP id d2e1a72fcca58-8e89261a650mr6541544b3a.2.1797165113196;
        Sun, 13 Dec 2026 04:31:53 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:52 -0800 (PST)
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
Subject: [PATCH v9 3/7] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
Date: Sun, 13 Dec 2026 21:31:26 +0900
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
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

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v8, for the first issue in Sashiko's review of v7 patch 3.

v9: the error message only gives the index of the op, as op->obj has
overwritten op->handle by then, which Sashiko pointed out in its review
of v8.

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this and the next patch, msm_ioctl_vm_bind() only fails after
vm_bind_job_prepare() has queued unmaps when a memory allocation in
vm_bind_job_prepare() fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked() or vm_op_enqueue().

 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..c1f8a112d479 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

