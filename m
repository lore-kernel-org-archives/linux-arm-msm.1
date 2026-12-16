Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463159;
	b=vUvTIhsMwpM3YO+YERd4qCSP+5wMRfG+CrbuTwcnB3dchnROlRSpCSMxHGCN1idO7xMw
	 tVGViOUSbKWRk/dnkQBMOUSBZwG7Aok2qHOEGS7k337ip4mXfYvksZ1YvfLa1NmyQtTtQ
	 f41cSAPPlZIjzir6UzAUBIc/NcJKsz8rFqD3eQCyzWe1UO95mXoKOOuR+ZGgxjZFrxT+O
	 yW+tLDd2zpfTYR/Mhi6tco+9cgw7vy1PkmWLxx23048MrdqhstIz+5tZ2giyvCEXhoHIv
	 h22dGJP71abZMI0auX2bdA5YzzjMbt0iGkSnqyiGj0EeGPoJuwskZhel4zNM3Thfm/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
	b=ZonAVkzhPMdMB9f6sFjk+hTwaI+mhbdV8fliyAj6YlrXIZF1+yUROgXoHHiYQTqWhsgX
	 xTIJOJKEoM96mHc7WRu1KUcA5sfEI9nkNC6L99I2rbJhgn3qn2ZFRUMYvOZw57wUcoXNH
	 oYajDi4rQqMNvZ61t4qHoOUzJaW+Ziiw75YssxgaEnOezjhMYcqcvrUQBNuDA/L/Wt1Hy
	 tUBoZ5IfyZn3IE7XtViv9/SQDiYsb9H/TpagOb//a9I7/nlhAmVhvmbaj3mBkFz3IlBgI
	 IIgBDQqafQuY0/5KSmgda84OAUaPKdZZz52OGzAGLW52JAhLE2WnNZxRtCZUjDQFi3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QL/kn9gl";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=htiIIh16;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50F1606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50F1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QL/kn9gl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=htiIIh16
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6XAN3467129
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gijrLjBheCA
	UbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=; b=QL/kn9glWg877WG171w6ntKURQH
	ky+n1A0l0LocrZUtkTDBuY7oINN5n7c+QLAkug7flAIYBNCFPsaxOvNx1Go1Ulyx
	OVLIBfN/X0KhpGsZzUDOBC5G7xWfY9qpdzbZEduWYBf8Dn5B0sG73oNPFyvupXjl
	yifmqCsDfDLQX2reLOK0zvvU3v5yOtsjoQimh17UrdX5EyqgRHsQ2nPfxkC6mo0b
	urf2oW4yN3onOuYBZj9J+TjbAsDXl+EgXKfB+VyNABU1kGU9h9fcCeDlp8OxvuNo
	EFe23Uh21YrmklBqqfWrX/k8eG277HlNRQrn+5pkSkGnoS65Lv1m+1yF9+w==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct6h5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:18 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0558afebeso135559b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463157; x=1798067957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
        b=htiIIh161ADeatqwWHj35wCQEHODAwEi1Ks541ZrVMcA1Tr/OOizU8F52a+4ssjVek
         SNsG299LtZujtCuYv1lCA1MjN204yDsqnbVqABIgFeUfIRA4ba2+M5RMUZ26KveoJ2bJ
         jg7saajWVb+pkDiEPIsdh9NGBZr+spfA/qX1ebv0mhJgMyAtwrMorOqSQeff8jk4TZD2
         htOKZFhXv33n2MumNE4FQZ59O29CytB9mJXSW+VJVm77fRoSRxdaeatMDvgtCClOQ13I
         b/Ng9q3vydUUY3kVxfIODOjFAASQJheUovpQdRYHHoIlzCzvj3/bQOGZ4FGs5GO90v6s
         oKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463157; x=1798067957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
        b=Zmp/iT9mSxQCvF8YZZqldmzLTKYfNKUCP/O49oNEJx9HynhlTF3RNZq/WVbBhF2mIF
         I7vppEtaCtxxw18HRaWE9Kiwm0FVWRKIszsfIm5y1t7N0QyAlEfZm6truQDyPt41jUWm
         iLGcwpkKQQdw+hXjlHpzYYGM7k1h36jrzaJBj918lcjjaXJAEGeIXXNr97bQTGO473o/
         zPE+Our38gycgNRGSnCj7ZsRdoDOy2kAil6RVHvRGVKA3ffmW+/s9uOApOchRAIN1opu
         m8rao/A51cwArgGJqHdPO3qcoPcdS9Wj1Bt6WBEDoSjkBhYgNrQv1iK3SI1Bu+7dVt5e
         w5AQ==
X-Forwarded-Encrypted: i=1; AL+hErFe/Y1jmKS8BwXZBpBj3B5MwoftBv6jtS2CRPwifYeUDUKVxf6xtay7ZncUlIL2aMyFC0ZJzVFp5FLrgACZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEnSiKX5S4HptcgWJ3zW0LWUs0XMKWc/NgA7fK8NL9QaxCXqmn8
	j7vzVgbe0FuZRHSD29FyN/PakqOgTJ9h4uVgnCvY7P63gukuaHbtUvbZ32VfuU3DnK0oVK1yqvK
	jECzdZGT1MA1W6n45jailGQORsZLIT9zDBBEYLtKIeqCWFlqs3ufndBjW0MEG+79RjWoQ
X-Gm-Gg: AZFdTZcPJkM8U91KYpHtasPH1WB+Y8ruF1++4o0wIpJGQdwtOT8nbgQIWAX7CVpmAbp
	hDPrCh0tD6UITw+NmFJWi2i5P5hPIGBT5Kb/k0EjZUH7CRJ76CVycXC0IPciWBjqdYsZriwJlWk
	N6tVFS/CBwhU3SsXuOpUCduB6BwHH2yKaG641qBVf5VDuLRa1gbhgkxILtw/6ikwh4gHzgRnwJ+
	ZCq3NPDJYA+vrwPKNSJ3VRJ89/80+hnyt7erQZow6kpK1smS5zv8s4KDmzd4XL+JG7BX8npU3js
	ZAglK8BrsrqTOXZikXBsBixkLUHrp7H02nrhGflLWX67EREKWIAxPIVTqYEr10ozMm88M8Tt6PX
	TB/m2X6QNEN9wzOHdl4B+TVxIpRq3oO75UYYMfD8y7dA4eQjA0QNzAwXEJS5gygURUjdi78XmgX
	ZCdqyyxumHPClMOsmN/2ki81Pb5WHxOWn61hxuddxpG1OTU2u9f28+nCUNBfndQlXsIFsA5rBb
X-Received: by 2002:a05:6a00:438a:b0:8c9:1024:457b with SMTP id d2e1a72fcca58-8f0a3902500mr3581109b3a.57.1797463157426;
        Wed, 16 Dec 2026 15:19:17 -0800 (PST)
X-Received: by 2002:a05:6a00:438a:b0:8c9:1024:457b with SMTP id d2e1a72fcca58-8f0a3902500mr3581084b3a.57.1797463156987;
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm6467396b3a.21.2026.12.16.15.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 5/7] drm/msm/gem: Fix leaked obj in error path cleanup
Date: Wed, 16 Dec 2026 15:18:50 -0800
Message-ID: <20261216231856.42175-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231c76 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=7sR3_NN6DYzHs1Jt7EUA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyVdjuMoGbzv4
 oHLljGHWtQZGA+4rMcG/HlpLJa8l5+7Z2nkAuJVBWwTpea50fvvuYBXCkjyULxTbSklzSVocy7k
 VRn5s5gE1zIwiIasxMi4CtD/tMQn7RQ=
X-Proofpoint-ORIG-GUID: PkZZJnA-ecED7r-sHbWu1fI22zqw5CsE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9yYG0iMS89ku
 De2wUEnoxn2EwXWxg+IFVRZfOaBvGrTLqybcrp1vFnBNta6msj03H3dhHih1/00lmCtpXuPtQ4S
 v3Gnc9S8nKK/gO3vIBrKdHT1I0wt7kYH3ejdSwoivphUOcxTRETD42h+9RXrOrmTFjZV4R14t/c
 KRMYhmb+vkaYstLvg6TgWQu6dsBbPq0EE9xzWlc1bI7sCIlHC9/EMcCgjfZHbym/44Pnj62BAtg
 c3q5tyLU2cH1xN5xfiz9TjigqEraFS8mOuLZn0cu8+n0JEVkQr5497VIgPDNlqBfUXm9DHnh7ue
 1SqJcg30KgM4E5JL7BiF4HEUUz8tHximbqL7s3sXiJ79KR/9uby9BbwBXtNX8OeoITv7wJ/w+mL
 4CtOqf4hBjVMhTwEX71GL+5JSBH2EKIep++BXnw1W7y8AUhMLNqn3yb3hN8mzP9cQhmeM/x6RX3
 Q9QQENPXGtl/fAgtJtg==
X-Proofpoint-GUID: PkZZJnA-ecED7r-sHbWu1fI22zqw5CsE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

In case the job ops are freed in an error path, rather than in
msm_vma_job_run(), we missed dropping the obj ref taken in
vm_op_enqueue().

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 7f937b37635e..585556442577 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -487,6 +487,14 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 	return 0;
 }
 
+static void
+vm_op_free(struct msm_vm_op *op)
+{
+	drm_gem_object_put(op->obj);
+	list_del(&op->node);
+	kfree(op);
+}
+
 static struct drm_gpuva *
 vma_from_op(struct op_arg *arg, struct drm_gpuva_op_map *op)
 {
@@ -733,9 +741,7 @@ msm_vma_job_run(struct drm_sched_job *_job)
 			vm_unmap_op(vm, &op->unmap);
 			break;
 		}
-		drm_gem_object_put(op->obj);
-		list_del(&op->node);
-		kfree(op);
+		vm_op_free(op);
 	}
 
 	vm->mmu->prealloc = NULL;
@@ -778,12 +784,24 @@ msm_vma_job_free(struct drm_sched_job *_job)
 
 	dma_fence_put(job->fence);
 
+	/*
+	 * If we've already created vm_ops, the state of the VM has already
+	 * changed.  We'll handle any pending UNMAPS directly, but the state
+	 * of the VM is now out of sync with userspace's wishes:
+	 */
+	if (!list_empty(&job->vm_ops))
+		msm_gem_vm_unusable(job->vm);
+
 	/* In error paths, we could have unexecuted ops: */
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
-		list_del(&op->node);
-		kfree(op);
+		/* Handle unmaps synchronously before dropping obj ref: */
+		if (op->op == MSM_VM_OP_UNMAP) {
+			guard(mutex)(&vm->mmu_lock);
+			vm_unmap_op(vm, &op->unmap);
+		}
+		vm_op_free(op);
 	}
 
 	wake_up(&vm->prealloc_throttle.wait);
-- 
2.56.1

