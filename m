Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463161;
	b=38V4sbpGsCcFRx8Yx3AL7Z+05EbRCXs+2SbQIxFgIZyixf9G7D2byVZKI2+oS81+wKYd
	 v7DBXNz8mUZvxmk8qprAUFuXvn2vCfCXBDeWc/sh15Rv5uNcwAq3JtOplRuefrCLeI6tK
	 tM51j13skut7cCisbS4zUElKl7vUMR2VcnqTkYzjdxrAr81enIgXBRq95tUx55xi2zhUf
	 h+6ICeT3Krw4BFjmIe+IgUJgAp5lSUb7X0a/vLBWQ/gMsNnIMv5mzyBhZqEsxKL+wTbIp
	 tODngFUe/ctIsuLQbwsLaQpS4tLk4OpDROGWhhF2flaSnE5ompanag7l3fINAe9FJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
	b=VJmDvklNgh+Md8aYU2FLxwgU+gVz5Y9BpBqXOqaIKzHZRFF6X6P59xAcHxeh4WGFYcNj
	 HR3VF5D0PgpqgitypG8WAdYgrm8caGVyiH7SucRWPhzTXA/S8e2ZT7vRkdK8iOAyyWCe8
	 Lls4zsjT0TtPyeP64Aaxsdes22p0ID57RXgqfsXi8Jla7ZBzq766+aqp465JLvyGYHzC+
	 VIKQz0Yl5ftCsYZzxbScyKTACrHJa2JNgcxNf683DO+ckc/+z+Jk8JGgBkIP8EBj1ilod
	 vPHM/k+yn3/SIEgvC+v+RoiQ1EXK/xz0G4EZfi9o8L1l0q5xA1gjcjFtDueLeneoX5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZRTToxo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt0uKJJx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D103606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D103606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZRTToxo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt0uKJJx
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6kgW4079044
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3iX9WKoPHND
	I8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=; b=VZRTToxoW5dQrGnYdz/742VDi1q
	3Mm4wczOlNSCB45WQcAqOQYYCD3KSxLZxTMGk9ciLcJUxnZ89zaD6d/4qsvU8ly0
	kdm6rvOQj+Sp71D6Atm0QGAbz5sYHliOeDfUPlBkJ4J4WDS4UkatdF0HgE3q6/O8
	ZfpawmmabCIrmQYkaBJLA9VgFRMmProOoDnTNvi4uRVx8BfJPUtbpCW0gK9bgbGK
	5UzncaQ6JgWaELWqWo1yiXfzojG8zH1c3ZCTkEU4GZfCC6MeCEOpGIDohOqQR+mf
	H+X47wFI2bnWDkwZwE3Kg3DtLfeWJxnr0KShCvbq873ZxI8a4kh97lerZrQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46kean-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:20 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso78274b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463159; x=1798067959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=Xt0uKJJxaNYYdwbOTCqLMBgkCDdgUv3mL1OvoFrF0s6py8SArG4sNx3C/lN/FFJkjn
         trPpaxKVXMtqZiA8cYA03xy5ZDMLsvXCHX6mPj+bMZew6UiDgDVqYnBicqKAFWPJYp54
         odRuN2f/foRPLH9EMPohZhxbay4vPftg2EgG5T0rgpCzNT29ATCUbUInatkPjtpwjJ17
         /JovfSMUeISwyxb3xqxpaHRCUJ27lR0AkBl0ySiMsFAl+HC3U7BKlQj1Ymu+ScMwfLWY
         yJCqc+KP7rx/IFlp8xRhfzv1KENOE0Wcefdvs7UvkqbkRe6FjFzQope5JCADsMaZyRbK
         cAPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463159; x=1798067959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=HCUn5rCCTmkxh4JCy3szNQ1jcFR88NpI0e3wMtKyHa691ldSYSxj1ZrfS68sfpdGSu
         8wsFx1PfdzwZCSC1Q1lmT4w/rQ37N2SjWZ8wHyzCoI1Bz3iGId0kzLFjP0/dWH/YyybV
         jSmyT7H5a1ElCBeYuvaSb0GOm7zF0pZ9/P7J3L+OLkDqwLCxw648HTOeDezOOfXr+WsJ
         5RxnTglnc4EjK33XWnf8NuzCDM4FJuX/ncqZs5Ktf72IE4m8Kd+1ZP5OI2I62rs6JRLA
         is2u2FfP/O3541KjyAZZXJy/HtB9hZszqqHNx7IVu4tCnX7MM62Bna+S69k4y/lUFKB9
         cskg==
X-Forwarded-Encrypted: i=1; AL+hErFVym60mcupAptE+kk7BiLyRzvGm+WL86YAh3OXkakIaMeipmrb8wYscjRUMMMrKXY1VYTghVRqsZg/H47M@vger.kernel.org
X-Gm-Message-State: AB4q+uHU/fsm/9MJhDX1m63sBahrXBamZQ3uAzBnOILHL62lGzVAnN0e
	Tg9RnBgtJeJ7AdZLmD7RlThiATKRzomvmSbI/LoXrgy3jfNiRsYXvhiWX15g0VDNzpq2QWyW2Jr
	7Vwz6IIFYmBagFuKLe+RNyG54FH8dvnVjnxFlC57J8EFXrmi7JVMkMO9Xy3tbItUxkjlb
X-Gm-Gg: AZFdTZeKENvgp1o+MIs9/gYW3l2WTWIR1r4r6vpk0X4nsn435ATrG+B0RAiO1TeX9xQ
	o0UBezVz5RATSTBt4nwHRDAAZzvxRAAVKwW1vONxznDOBsy5KA2LM3R8bCiQbFPBMjJHm9qQ1az
	FcPodR1C+cuoIp5uk0S4D3tEszhadDYjf3W8JX0W0rMPP/2PH/C9k5tAKmMlGRjA0dk8pcnYnHo
	bzUaM5h9VYRzYoIsEiE+sN6Ximj9FmNB4s5kUrE9djTBJjWRCmlV0Wfn6wuAhbkeUCSTFRas2Ke
	WVpbW6ae8cuphIXu2EUQrqJ4jAX6I4CU2W8N2ZqyGB8ig0YBEL1iHtRuB223GXpacq/vMgif976
	LTlinKCppcZOhGUy9saeapOinozt4MtvioUXHaSON2+c8zpLXZ03SFPZaY/5EjXI4WMhcPZTSkr
	JNfZB1tfgIwnZsx0gLVNUS7jIQ4IufaVvUjRGQB/U2NXtdGNmObiAm21RiajqvbghmBytQftqK
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b94c9e408cmr3294198a91.57.1797463159172;
        Wed, 16 Dec 2026 15:19:19 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b94c9e408cmr3294177a91.57.1797463158714;
        Wed, 16 Dec 2026 15:19:18 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm3892424a91.4.2026.12.16.15.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:18 -0800 (PST)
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
Subject: [PATCH v2 6/7] drm/msm/gem: Move unusable status under the VM's lock
Date: Wed, 16 Dec 2026 15:18:51 -0800
Message-ID: <20261216231856.42175-7-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b231c78 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=dZ3gFDjn4unBlKfT2pUA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: i1SBkX5kOryF2XOXNecDLGkAB1-uY8pn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2FN06K6sJD0v
 7LbsAVH5+PUubm5fIHK+79pF7GS3Sn6bj7Mkh/u4fBjmuccYX79dUzv8bnrROvuwaSq7KjQitok
 2ZXJSjp7IReoYtPFjw7Dn05rQrhgmLE=
X-Proofpoint-ORIG-GUID: i1SBkX5kOryF2XOXNecDLGkAB1-uY8pn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyGSg9jfYUxUF
 2Sg07oih/n2+ftF9Hpyzen1bb5Uo3bLuZx0GwU+lCw4EwkkmWoPv0WuRwGwItitJplm1OXGwJjg
 bIAjEtQKGFCPlx2ftI0tX1a3Gfycta4HSEwaeyWwl+0yCu1jdvrQ9aG0iitm1wkSAkRrBu77uR5
 CsfCqzLtFL7LnxEgoiPWZYM1LjNqDrrbOu67AjD4WvB1K7Z2z/Rt/xipn4bB4i1nwk6eGBbtH9a
 gVstbdfb97QyiiLUU2Sr3+6jLGba3QeYIlDsW5T+qQUUL3vMXnpAbuDHzFqZkARxeLft8i0ngsi
 hk4IPX72MEgsmbtg4SCbzcmM+LM02ftEyVCRq7r9EM/6HydhR1fVRwkAXD680aHLLNiA06zvTJW
 RUUsOUYmgg7eDxqK70KsEQoBHO8eSCvrWmtFg+UH6lerFcVZQbZ65xBWh1RA/9rW9Sek/UGAYP5
 5Uk3JvlTWb/TE1d2CZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

This avoid dropping and re-aquiring the lock.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 34 +++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 585556442577..563eb36735ba 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -170,27 +170,22 @@ msm_gem_vm_free(struct drm_gpuvm *gpuvm)
 	kfree_rcu(vm, rcu);
 }
 
-/**
- * msm_gem_vm_unusable() - Mark a VM as unusable
- * @gpuvm: the VM to mark unusable
- */
-void
-msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
+static void
+msm_gem_vm_unusable_locked(struct msm_gem_vm *vm)
 {
-	struct msm_gem_vm *vm = to_msm_vm(gpuvm);
 	uint32_t vm_log_len = (1 << vm->log_shift);
 	uint32_t vm_log_mask = vm_log_len - 1;
 	uint32_t nr_vm_logs;
 	int first;
 
+	lockdep_assert_held(&vm->mmu_lock);
+
 	vm->unusable = true;
 
 	/* Bail if no log, or empty log: */
 	if (!vm->log || !vm->log[0].op)
 		return;
 
-	mutex_lock(&vm->mmu_lock);
-
 	/*
 	 * log_idx is the next entry to overwrite, meaning it is the oldest, or
 	 * first, entry (other than the special case handled below where the
@@ -218,8 +213,18 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 		       e->op, e->queue_id, e->iova,
 		       e->iova + e->range);
 	}
+}
 
-	mutex_unlock(&vm->mmu_lock);
+/**
+ * msm_gem_vm_unusable() - Mark a VM as unusable
+ * @gpuvm: the VM to mark unusable
+ */
+void
+msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
+{
+	struct msm_gem_vm *vm = to_msm_vm(gpuvm);
+	guard(mutex)(&vm->mmu_lock);
+	msm_gem_vm_unusable_locked(vm);
 }
 
 static void
@@ -716,13 +721,15 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
-	int ret = vm->unusable ? -EINVAL : 0;
+	int ret;
 
 	vm_dbg("");
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
 
+	ret = vm->unusable ? -EINVAL : 0;
+
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
@@ -745,14 +752,15 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	}
 
 	vm->mmu->prealloc = NULL;
-	mutex_unlock(&vm->mmu_lock);
 
 	/*
 	 * We failed to perform at least _some_ of the pgtable updates, so
 	 * now the VM is in an undefined state.  Game over!
 	 */
 	if (ret)
-		msm_gem_vm_unusable(job->vm);
+		msm_gem_vm_unusable_locked(vm);
+
+	mutex_unlock(&vm->mmu_lock);
 
 	mutex_lock(&dev->gem_lru_mutex);
 
-- 
2.56.1

