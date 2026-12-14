Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279362;
	b=E7x7TIvG5HW18q9+I+ptB5DPSMzhvfSEnQdb9uxyw32vgZWbIYrmBYdr7TzIo00Fmhbi
	 7rKwnCDCS8XLyLPUomK/rkBq7CB/rm72l61fVgaFfG0Z2X3PAC7+PEIRG4UP1GEWVZ6D0
	 i34QauKZ510AMFHm2htvl07LLxW/Nh2K2n5HpCCkPNq3/H+cDxsKSsUkuslHnj0nMNG+k
	 s9UKIJpbHUIBZYfidjL0E4LQ3i+aEgb7Or7LIO/iXWmzNnDOLdVNfZlEPt+qquKpj0f/o
	 ljIW4NC0HeXKFNzBElPuFefOxZUMIcIWDBnPsS/h/pHCrCHTZwLY456UXGkzIN7hAKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
	b=kvGdk8C1fa7JEe9e/AMDIN8Kejw/Rt4KedL2H9vJeDoLoHFWwKgi0VwvLQNDlMpNusFG
	 O4U5fnRJl0izvXrZUr7v1Z9RMRUOoI6Tr596U8lMSQ6KxYeTRI2O15ur14PXZ/vpR+khp
	 KsVebH2EcNk4VvJBI7ZX9Z9ZOjbuxlHvwy11TpJucO6XYZcgS2x2HZkYMrxMlmgdzVPBM
	 jgMPoEqndkyccR2pLxHdxytgZKHtW8pSJ5YayjvZeyOOLnl94OMm/aRLohR0FT62U6co9
	 JWpD/MrkKZRQoMKo6NJE4hDnKvHVFVoV504xHtR/iWl3JeZwA0iXr71Uc/AwL9cVbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZmyNWuZ3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwQheL+a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F89606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F89606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZmyNWuZ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwQheL+a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9KsK1239189
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
	R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=ZmyNWuZ3e9EV6Qvm5j2RSuKV1tg
	6gebGkCvtYjQy5ar+oldrTuuzuzZYLNV7SwYsSYrY0cn3cNs9G9W1lAMqoLIBxBA
	wfQHu6p5ZxW+mAeWP9G32Ol1AKaTH/lTBT+cf5FgQP/kPv0Vb8xjNcmduj9Mh+e7
	Gw5vmX0lo9aYlQQt17Q+CLw4h7gfd+tiEHvuyMPhHHDNDKyUlpN1F3J+0ILkGO1j
	HAWBNt9WEluwrcJXATGjYeemBh5CtO8e/0/Q1EE9IhvnCJHIXOcBt/8aFYys5Rdb
	jx5rvF39hBP5Cvn26mZPHZJHLB5qfoPyzyoDI2LYvfUxvrYHGDHgmCPYChg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2jswa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:00 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f9631cso472485ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279360; x=1797884160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=gwQheL+amIdUZg7m1igbzSDSNKqxMkj/F+ZC5hDbrekF7y8hRMCi8vFs8LcliZ+OQG
         Nr58NUJd25prbQ4kwHQJ3osFEHzIGsVxZ3E8Q9favdmUzBBlSnl0KplNSfWLBDhuTW+N
         1YdqWoj5MYZLDNQeYcRIAllm8SVViwP0K27T+30AwMiWCLEa0NA2E+6vNLY6ohMUwGxe
         I1EUN/j4EJr5iHswq/YJuojXDBQIw2LH3McrPkSPw1ZrOySEhFkeZeW5Fpsz+JDNXYaY
         pTK+HmX3vsWrPu9Jw8rjNZxnnY3BFW0PS2bGGHMTdEgBcSGDyzrq5+PMd64D7nQKQX5M
         V64g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279360; x=1797884160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=f6MMwBJq5Sa0mANeOsUbMZRk5pLmduqbkeYVHPYdqAQoEJk/UEgOO7YXehr9Q0611l
         RsfZLnRZigdQikUwAi64UyNZ/VAj838meabvfmwkTqqV6pplz+6LuHISvguDFDTyhNCH
         zFdGNpRhbKOoCIq7xULUqKOs9LiCHa6oQ5pEw1WoHPwF5z0ee35OpOB07Ca2AgpqcUJD
         bTKY34tUMrEllKJVJhfk66zk3p6We952WC2FaQyNNavv5kWiA0pifboo6IMRWuSs69VD
         RNRrjvIcvwo3IQzd08JoibuJq+idFRuK5OCRkU1hSt6DBdbGajVK+wKanmp/7nqyZQ4z
         n0gA==
X-Forwarded-Encrypted: i=1; AL+hErHkc/XE6GcqR5tFqiOcRVhEqR4dyggLWRdhvTcuRalttjCLFMt0dOV8Q2iv+cTy711tFdH5SONSum+MC6zc@vger.kernel.org
X-Gm-Message-State: AB4q+uE2JYy+U7WTKHHGQxo3OcVy1ZzTd1nfhB7gwUS8vmPo4n0IeLAN
	4N/x8FqoZSq9lhLp7SIMYny/9uMrAqMfdFL6kCVs6z43QZHpkSF+ZZPazTN7pnXRzHRDLHmhY7n
	ptiRSX8xdBQlRuHE7QdZRRarQjbgxLl3Fbtev7U++Fo/c8aaJbt57E0oS5mBHs3GUHZ4v
X-Gm-Gg: AZFdTZdRfOv/9kZjRKzfSPF1g05+yaszb4eAkwMk9sVHYOy7VfAzUSoKo/LITUQs9Av
	AwcLjIul0W2OAKUwRdTDpCvH42NWVwZlqY8YzAGaangQLUnMmhQkR8vvre9sQ2mfiENx6agaawv
	A0bRwfounvyi2CNYy2kPesF+rL9zGx2gbVayP+6SMf6XRCZyFWSftzcNMOm9LP/3eMMYgvtGWwL
	YAxNjRKO5WF8NQZ/WLyGFgEcWYZk4xpCEulJRKXMR1QQlYMlN3p1HHjX88J1L4IzfmwkhQvHs6+
	HiuVb7a61qz4wQ8r+XUautfb46jBIQ0hGOZZPRvtIhErPgDCTZJ8KW4z44XRtesOWfA/8q8jlJ2
	NMiy4o5fZPR3uQ7rmd6X0fewEVJUsfLMI+zaioZP92ucCQ+nSXLbmIhJ8G0EQowYs5/xgl4/oAO
	jMVwTqKHl+LjoATOts1rCjlm/u2/05oEmr7Aj70qTTlAT0gUU104hhlwEfBltA
X-Received: by 2002:a17:902:fd8d:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f4a93e8da4mr61861585ad.10.1797279359532;
        Mon, 14 Dec 2026 12:15:59 -0800 (PST)
X-Received: by 2002:a17:902:fd8d:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f4a93e8da4mr61861225ad.10.1797279358877;
        Mon, 14 Dec 2026 12:15:58 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c058sm50876975ad.63.2026.12.14.12.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:57 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 3/7] drm/gem: Use cleanup helpers
Date: Mon, 14 Dec 2026 12:15:38 -0800
Message-ID: <20261214201546.1569466-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b204e80 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: r-IIZplUos6Ve7r0IXrXDKZD_87mowgm
X-Proofpoint-GUID: r-IIZplUos6Ve7r0IXrXDKZD_87mowgm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX8tu6DYn/Lds9
 ViDHcVzedLfYlav5sBhJpsup/vJtRMlGcILc4hFp/qpZGH+Pv4X9oEbaVInaozPDN7L4N7BpDhr
 kH3geeWo4Hn7tbmL+PFzHP7taepBxe5ShPbpWXQCQHmHVF1IJ4nu45AcuA8PbPC6UsENBUvuh8u
 rZSBFcB9VrgLYXA/+kfIkWzKM+TNiYUifxw//qmsPIo+hSclVol4LeqNMRVKqIrJggBVENP09Bt
 Mx9eJ/EZWcXfZCeqL+OGitDexbdUHeAlVgO/VssSlW2bDwxb2kCEliQj3ymQ4ANp5U94/l0ZKZ1
 Mhl57Bvr1lCObcLW4fw4i5KpbLwiu7J2wSskhiMaOuEFiB2X9LkSFhLL+1Bb18f7msLpv+3lvyG
 cQ+wYF/JzoDHuk6OS1dFM7dh0VpBWVZRX22GZtZyISL9ExuuUG8WrlXUi+pnSwkIkJlE6jjF80F
 ncurmacBXFXdojIVewA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX1kfuZ+epkNCu
 NDCFzAJF8c3lca+qMIfB4svcJ66TwjEKZpxzgBpBZlnryC2CzB0SR97sCNXwy5h47YchlMUVNL+
 k7NZova1eVvCNIC4wbeHkmgrFF0D91M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080

Use gem and other existing cleanup helpers to simplify the core
gem code.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_gem.c | 122 +++++++++++++-------------------------
 1 file changed, 40 insertions(+), 82 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
index 3ce38df7b8b8..67037143b4be 100644
--- a/drivers/gpu/drm/drm_gem.c
+++ b/drivers/gpu/drm/drm_gem.c
@@ -376,11 +376,8 @@ drm_gem_object_release_handle(int id, void *ptr, void *data)
 	if (obj->funcs->close)
 		obj->funcs->close(obj, file_priv);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	drm_prime_remove_buf_handle(&file_priv->prime, id);
-
-	mutex_unlock(&file_priv->prime.lock);
+	scoped_guard(mutex, &file_priv->prime.lock)
+		drm_prime_remove_buf_handle(&file_priv->prime, id);
 
 	drm_vma_node_revoke(&obj->vma_node, file_priv);
 
@@ -403,11 +400,9 @@ drm_gem_handle_delete(struct drm_file *filp, u32 handle)
 {
 	struct drm_gem_object *obj;
 
-	spin_lock(&filp->table_lock);
-
 	/* Check if we currently have a reference on the object */
-	obj = idr_replace(&filp->object_idr, NULL, handle);
-	spin_unlock(&filp->table_lock);
+	scoped_guard(spinlock, &filp->table_lock)
+		obj = idr_replace(&filp->object_idr, NULL, handle);
 	if (IS_ERR_OR_NULL(obj))
 		return -EINVAL;
 
@@ -415,9 +410,8 @@ drm_gem_handle_delete(struct drm_file *filp, u32 handle)
 	drm_gem_object_release_handle(handle, obj, filp);
 
 	/* And finally make the handle available for future allocations. */
-	spin_lock(&filp->table_lock);
-	idr_remove(&filp->object_idr, handle);
-	spin_unlock(&filp->table_lock);
+	scoped_guard(spinlock, &filp->table_lock)
+		idr_remove(&filp->object_idr, handle);
 
 	return 0;
 }
@@ -439,26 +433,22 @@ EXPORT_SYMBOL(drm_gem_handle_delete);
 int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *dev,
 			    u32 handle, u64 *offset)
 {
-	struct drm_gem_object *obj;
 	int ret;
 
-	obj = drm_gem_object_lookup(file, handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(file, handle);
 	if (!obj)
 		return -ENOENT;
 
 	/* Don't allow imported objects to be mapped */
-	if (drm_gem_is_imported(obj)) {
-		ret = -EINVAL;
-		goto out;
-	}
+	if (drm_gem_is_imported(obj))
+		return -EINVAL;
 
 	ret = drm_gem_create_mmap_offset(obj);
 	if (ret)
-		goto out;
+		return ret;
 
 	*offset = drm_vma_node_offset_addr(&obj->vma_node);
-out:
-	drm_gem_object_put(obj);
 
 	return ret;
 }
@@ -835,8 +825,6 @@ static int objects_lookup(struct drm_file *filp, u32 *handle, int count,
 int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 			   int count, struct drm_gem_object ***objs_out)
 {
-	struct drm_gem_object **objs;
-	u32 *handles;
 	int ret;
 
 	*objs_out = NULL;
@@ -844,29 +832,20 @@ int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 	if (!count)
 		return 0;
 
-	objs = kvmalloc_objs(*objs, count);
+	struct drm_gem_object **objs __free(kvfree) = kvmalloc_objs(*objs, count);
 	if (!objs)
 		return -ENOMEM;
 
-	handles = vmemdup_array_user(bo_handles, count, sizeof(u32));
-	if (IS_ERR(handles)) {
-		ret = PTR_ERR(handles);
-		goto err_free_objs;
-	}
+	u32 *handles __free(kvfree) = vmemdup_array_user(bo_handles, count, sizeof(u32));
+	if (IS_ERR(handles))
+		return PTR_ERR(handles);
 
 	ret = objects_lookup(filp, handles, count, objs);
 	if (ret)
-		goto err_free_handles;
+		return ret;
 
-	kvfree(handles);
-	*objs_out = objs;
+	*objs_out = no_free_ptr(objs);
 	return 0;
-
-err_free_handles:
-	kvfree(handles);
-err_free_objs:
-	kvfree(objs);
-	return ret;
 }
 EXPORT_SYMBOL(drm_gem_objects_lookup);
 
@@ -907,10 +886,10 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 				    bool wait_all, unsigned long timeout)
 {
 	struct drm_device *dev = filep->minor->dev;
-	struct drm_gem_object *obj;
 	long ret;
 
-	obj = drm_gem_object_lookup(filep, handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(filep, handle);
 	if (!obj) {
 		drm_dbg_core(dev, "Failed to look up GEM BO %d\n", handle);
 		return -EINVAL;
@@ -923,8 +902,6 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 	else if (ret > 0)
 		ret = 0;
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_dma_resv_wait);
@@ -949,38 +926,32 @@ drm_gem_flink_ioctl(struct drm_device *dev, void *data,
 		    struct drm_file *file_priv)
 {
 	struct drm_gem_flink *args = data;
-	struct drm_gem_object *obj;
 	int ret;
 
 	if (!drm_core_check_feature(dev, DRIVER_GEM))
 		return -EOPNOTSUPP;
 
-	obj = drm_gem_object_lookup(file_priv, args->handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(file_priv, args->handle);
 	if (obj == NULL)
 		return -ENOENT;
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
 	/* prevent races with concurrent gem_close. */
-	if (obj->handle_count == 0) {
-		ret = -ENOENT;
-		goto err;
-	}
+	if (obj->handle_count == 0)
+		return -ENOENT;
 
 	if (!obj->name) {
 		ret = idr_alloc(&dev->object_name_idr, obj, 1, 0, GFP_KERNEL);
 		if (ret < 0)
-			goto err;
+			return ret;
 
 		obj->name = ret;
 	}
 
 	args->name = (uint64_t) obj->name;
-	ret = 0;
 
-err:
-	mutex_unlock(&dev->object_name_lock);
-	drm_gem_object_put(obj);
-	return ret;
+	return 0;
 }
 
 int
@@ -988,7 +959,6 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		   struct drm_file *file_priv)
 {
 	struct drm_gem_open *args = data;
-	struct drm_gem_object *obj;
 	int ret;
 	u32 handle;
 
@@ -996,7 +966,8 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		return -EOPNOTSUPP;
 
 	mutex_lock(&dev->object_name_lock);
-	obj = idr_find(&dev->object_name_idr, (int) args->name);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		idr_find(&dev->object_name_idr, (int) args->name);
 	if (obj) {
 		drm_gem_object_get(obj);
 	} else {
@@ -1007,14 +978,12 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 	/* drm_gem_handle_create_tail unlocks dev->object_name_lock. */
 	ret = drm_gem_handle_create_tail(file_priv, obj, &handle);
 	if (ret)
-		goto err;
+		return ret;
 
 	args->handle = handle;
 	args->size = obj->size;
 
-err:
-	drm_gem_object_put(obj);
-	return ret;
+	return 0;
 }
 
 /*
@@ -1278,7 +1247,7 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 {
 	struct drm_file *priv = filp->private_data;
 	struct drm_device *dev = priv->minor->dev;
-	struct drm_gem_object *obj = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_vma_offset_node *node;
 
 	if (drm_dev_is_unplugged(dev))
@@ -1307,12 +1276,10 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 	if (!obj)
 		return ERR_PTR(-EINVAL);
 
-	if (!drm_vma_node_is_allowed(node, priv)) {
-		drm_gem_object_put(obj);
+	if (!drm_vma_node_is_allowed(node, priv))
 		return ERR_PTR(-EACCES);
-	}
 
-	return obj;
+	return no_free_ptr(obj);
 }
 
 #ifdef CONFIG_MMU
@@ -1342,10 +1309,10 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 					unsigned long len, unsigned long pgoff,
 					unsigned long flags)
 {
-	struct drm_gem_object *obj;
 	unsigned long ret;
 
-	obj = drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
 	if (IS_ERR(obj))
 		obj = NULL;
 
@@ -1354,8 +1321,6 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 	else
 		ret = obj->filp->f_op->get_unmapped_area(obj->filp, uaddr, len, 0, flags);
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
@@ -1378,21 +1343,14 @@ EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
  */
 int drm_gem_mmap(struct file *filp, struct vm_area_struct *vma)
 {
-	struct drm_gem_object *obj;
-	int ret;
-
-	obj = drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff,
-					      vma_pages(vma));
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff, vma_pages(vma));
 	if (IS_ERR(obj))
 		return PTR_ERR(obj);
 
-	ret = drm_gem_mmap_obj(obj,
-			       drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
-			       vma);
-
-	drm_gem_object_put(obj);
-
-	return ret;
+	return drm_gem_mmap_obj(obj,
+				drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
+				vma);
 }
 EXPORT_SYMBOL(drm_gem_mmap);
 
-- 
2.56.1

