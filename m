Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374282;
	b=O8uosFlqS9ndiXxr6MM8pGq3P4g3XAQU9EmYM1/+luZoP0tfRHIz/gyU57bmRhXxkRwJ
	 PZJtmcwimXs/td9tlTenFem6Xd2UjiBz3Y4eOPVeQBRCdYQfgC8myFsNH/UfLFjrVpUV/
	 7VTZNMG/dYczHysGI1WAuMoOPozFnqfxeGFBtm661aDf8UemJCPJFmld2QlOAWTwW09S0
	 oj9X+4dvz9l092OZVkbrRtA8lcuPksKBYsqXSM3LpvIOkIm4F3EAW+IPEv/eBabaTOROX
	 XlS7FaYZqegMOlPaDBN4flF8xyMz4cJjDS0TPyyQMkO3leWBvhoFTfxafLP8LIiE71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
	b=2FWTN4sA8B5BcvkqrPT+tXf72MA4RCpCoESv3lzgwyG/Dhj1lH48j2jajRmu/OHUXFUP
	 a+hA0SAv7tfrNmfdd6jp1jkuAhIt5jVF8HabGNvaCZ4lZ9k/1AYK9pD2LCottHBiCDE5p
	 uGSSlplyRoSZ0Y5TvPviQLIqqr0vW3QtWA08jTyCuv3Gzye8cSuzBPMp+JNU5dm1SYVRN
	 eM6UPJwYpgytqaVgIx+/ZCrtkOZka5liqAKUV8fl7QWmpdXpIBXnYtwDOPlZFA+F8SBXL
	 yOPRwGunfoiZXsto/WzRTwfPPTpI694s8ONtwP+vAxUNyZtS0F8QpNZtJfOL4A6KXcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dx7yQr2H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WPjNT7KV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F74606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F74606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dx7yQr2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WPjNT7KV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGgkv1982882
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:38:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3iX9WKoPHND
	I8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=; b=Dx7yQr2H387mCFTXEXdPODokYES
	+lI9iE4cX+2dTGQVcvXQChirVp2426vXm+J95DrM2lHqT4g3et9AEhjsghZ90bOH
	Y21YFpSIjFXDIJLE1IvY2TzsyRKr33T18vQqOy5o9UAlrVkWLTZcPSKAvXRGT3lU
	PGZQqvuqdoP1RtM5LU9r5VkkNsu20+xZ/Phxb6Pqv2KOMnN9A7RlwCYskc10CpNN
	kIMvPTh9iBHyavy85VQ60QT6TqIjB6XbFHUcfSukgc4Jubx+ns/O96BbWoPAZoT8
	yGVp+8f/qIqIo0+4f+fZiy19qC1M0o+uRouT9B4EPXzKpPBu6pABLEvxmBA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0c64m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:38:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1151887a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374281; x=1797979081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=WPjNT7KVoNJcTdAV5eOBpUWaRpzzoSWlb52HajIIR1nTCECnbjv5+bQW+R/QIOFY87
         3liz7SQq9eDJ0hqSw41mDym/Uk7jdrVsGS+KCLXQuWW3vll4dn/xaxeowwDdE9azpDsD
         tSvDthYO6eEfZoehjquiShpMopIL4xOC0Zj65TSnUpkdwApXRJvP1oGBsxDKnQSY5cM2
         y9mOLYi3Wc5mRXuofby6n8ghwf5g7BebwNAixeoZpQv5ON+MXO7O7YaSOZI78AcfBgNq
         dUZzzRFwJ9+GIdJU0p7Jts7H6X1Ht8sQx6Dk4Jwo3N/K3ZMzSu+mbJQ4+ClwoldjqN29
         ERJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374281; x=1797979081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=n6uxG461U5ponG3379Mt44QnB2iUlZPDyPlzWAwhYu8l8YNde9U/64F+fDEB7U53S+
         g/1B5zkIU8MS0493dpnuBx/rymuRDvqExt/Q7WdXP7don67/yGXBUSfc5RRXSkm7qTzp
         w5hd10hX3XILxGwZFHUmxMcmjJk7O1GCONfFJtwChk87i+GyTwZj14OAC50LlWKknnev
         oo3VJj64aTrwhQ1FK3OuQ4tZHGFp6irmF9mOXqMBz4On8rQ8etDaBtfcs54Co7k45nS2
         ZUbV0qk4+UdDYqoSSfPIgK5eCygBj7ZpcnyNWlP/JkHHf9GHCJ1AUz5DClTSWN29Bwqn
         qu/w==
X-Gm-Message-State: AB4q+uHNF1nrgRQ4AcjIaeoQM/5J/KZk682D38znSqHBfgxmxxX3uHzC
	Sdr7EUhUD9zyUjoBC1gJ6Yy809E8aXgx93WYgjeH1DWQ5sGo5EmnY411TQDrGQzU52yYuhDPebM
	M6KswOQiTaBLlZqN6Gof5eiJ5xpkWDJSXNfQWnS0ShKewbugo47hMjJKElji5mtjhiNXs2RjIBN
	dP
X-Gm-Gg: AZFdTZccYbnmtJ8+5J3HRmGVNUVkZyeHGq5b51EskYfO/JaVRb7x+L6mHZBllWeXUgj
	j7ZcpiyAfFpFl/rNaKIJz3e/LJTaqKQv4zClnkhz80PpS1KiwabUR/Gfeqc6haqakhXpYkM8ISa
	A7MqWI8+g0pWwLllcpk+MukGxrucdxRUvOToi099Ma05nk5FRLrwv8EMqBTuncioy4+k60+eZB4
	NJWNebqQNXlGiRTt0kuzbuZktC9z+gQI7dWeWpVJ0RbFdvQh7ZjL7Y6dXFZrtygWYFmpJVz+E4R
	1xaTDEtKTI9GvlNchtgbPoLYZX2g2RizUfx4FeH1iWsaWX49dkVDS1TP9pPZkN+HEU2vHBGprq5
	XTNqW9ATJpLhA5DNgrvrC5mZBrDdveNJgu5trirIFegcqAjxg6ePmYLB55NuugL7Jccp3eS9H6o
	JXMFxyuBfM9tDk9l4c1PAcaZr2mTabzVbKfabroSxA9poY5IDADLTC0EW1Ln8BFQ==
X-Received: by 2002:a17:90b:3c8b:b0:3b4:ca86:8bc4 with SMTP id 98e67ed59e1d1-3b94c973cfbmr58921a91.46.1797374280933;
        Tue, 15 Dec 2026 14:38:00 -0800 (PST)
X-Received: by 2002:a17:90b:3c8b:b0:3b4:ca86:8bc4 with SMTP id 98e67ed59e1d1-3b94c973cfbmr58898a91.46.1797374280420;
        Tue, 15 Dec 2026 14:38:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm3252454b3a.56.2026.12.15.14.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:59 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 6/7] drm/msm/gem: Move unusable status under the VM's lock
Date: Tue, 15 Dec 2026 14:37:37 -0800
Message-ID: <20261215223743.233144-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX7vlOx4LIAlYP
 Qle5wCO01xO1Q9OSp3akiraXtPZwgQ+DnuF76653A5lo7k9Da5lEwgdDhhSNpl/iCrNfed+S6jH
 xHK9Zq2JTJrv962posKEASL0dKX4CJcSN6o5mEukTsi4mnUQskpzI+6drTVFXUMB9F6VPxVVBd9
 KwSU5S9Q2AYr1Cw/MAVh4izsi/fBwnvjB3wuIoYlHYpdBWosdb1+OY7kVoag0pPdh/I/QeS0TPO
 5qqAASroMIMEySHWn0r4D85//4k/Xc0yibhshc7dUVSBCLGkN5nADORNlunuPCZbZ4XGcc/gOGS
 stB/erH/A13Vd49R8zn7LSbSyOIdBAvAuz3R3VT2XyuchOrEKjKW3zL/AdgDEB8g6mGAEoAJpRd
 SzFdMbHK9wwpG5p303Ase0wlP6OLJ+mCYvOEf70zs8wkaWoIH3dQN6nly3hEHXctkZpTnzZ9F9J
 d/FgSy0k1dKZ6ert9AA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21c149 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=dZ3gFDjn4unBlKfT2pUA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxMhxsXP0dH9g
 JPLuV3aeuN/tf7622DR6NBUk2RWgxTw1f4pGZpsLD8ifBEit6hN/WbDIGkkXTsC57DVPQ7Wpd9Y
 E5SERXn8Hebi+DRKV0fOfqGfV+4Gjv4=
X-Proofpoint-ORIG-GUID: VZaLkoG95otaPG-RgENfFNwQldQcLL0t
X-Proofpoint-GUID: VZaLkoG95otaPG-RgENfFNwQldQcLL0t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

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

