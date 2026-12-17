Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530407;
	b=CavOdbWdp/XDBljoDciYNfjhBpUhovFBYSv/xP47JF7MM2Z5BXiz3C952LauxPB/ftFa
	 DFZHrYhvwZJaBvGcQtIdYyIIwas+uJWHtBO9o3MiK27IAuO3C653kDO08GUoe5nBPzjVl
	 x4EXcVorGjhhjZQQZKvtDLHTMUl4DPCV6Pgk676PYW2+49uJ+dvfwnwOW6MPdlUhu6NPl
	 wZqdThkvr+XQ73NZzbsQ9uOvijMKXvYfe8W1kXXYTmczQ5i/u0Wqdexd3eGPSk8wdcyay
	 U8Borvpf3Oi9KRuf/QbOM0aoHFg5zIgjZtYHiA3Cs52HuEHykf1z+arexMqBHb+QMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
	b=bR8NEsrlK+e/3vFiUuQCGQO6O6KUmAkpOCTmMRjIXOvyzpOsr9lVtCRksFAw5LeEW5nN
	 PzfK18AXrENXEr5+dXpHDCXXmtcee30+gE6vaWXGbEcKx8gkCfoHLdMKdreKYNvKDH8cb
	 Wqr3Ymro3AUKSjRumBFTVPueRqk0/AwQkrJBGG3rGIDhmy/1VIpiEHyAe7McokOdo3yfF
	 1KMxxKXPEcGdGJk0Ciy5CcBJ5KMGCLzJsqN+tdzIriu1gKKIyPNstqRESijo1B/HHtTVL
	 pGpyDbyJmFJandX5WpDX5gNFkPiyMYF7qw/e6xaVDxkUj/MTiiIeoGFZaPeqoPHuI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLO4JB8F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FC4rk9Jf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA5B606A682
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA5B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLO4JB8F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FC4rk9Jf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMEgX1264193
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
	R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=CLO4JB8F0jHc0+zCOv5Ej04RopH
	YudrN6xD3u1wsuSvW/748coHOeWFbuSr5GMyit65I7tC2xD4D2kDW2Yhqwd2zT69
	f2wfaK3yz7PZyAeyTsyxSsiYxb/TXgfj79KV/S8ZA0VXOCeQ2SYkpJGgx8IPJwK5
	0QA18SiTDa9xFlGD/3pYDrV63H3FkcpzcVJKX8yPSWszC2htEMSvz6sGsL77/SmK
	ApNhpMOG9ghHQVrEer+K9tgPLw7JVzEjkQSoal8zOhFkPuwiL0QTF13Y8SCGa5OB
	elCokIuLIEgRk99uEHeoxUoaMwMiK6SK5EAilNuh93yWSg/QyJXWSINF0+g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3104p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so809631a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530405; x=1798135205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=FC4rk9JfMSIJ2uN1vAJ3gDTagmumLvKDtsZHtfyS6S7hWNQdwzV74YKHufHr5hJS83
         /1ni8R8MwSxfJYOzPipE7VMGmD4+xgjyeXjaJvm1kK8rF/mIw3fMUgCRc06ifKWvIadE
         8RHi/hgupdHZTPk94p43xOdmC+sCaVCHVJ3lC1AVY+xN3ZRG6AC7D6QufBLSF4Mp/7DP
         2p3gjiedWHrDqXFfgpC97/bctjoXEr6tdQY9ymx7/SzhMrPYWfWtJklQ1WvSyqRMmrJC
         KIk7dUMNBBfxMPuVY3pOWCuBSQu7N12qC1YfeL0hqD+u/a/McxrXznCOoyTbHT/KjYC3
         ZM0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530405; x=1798135205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=JZvYA27TCBfwTxzQxrILSA5dPbszOUmZ+TxONFyX+0PH6ZUWvX95xYnlLJP1f8Gto1
         XYYknGJCBm8BNpjagNnOZFd0lhQrkZzJs4AJ+8rfcvh853ANnf5So0rMCqhg18LQa4Uc
         f488VdapuUbEZeO1Y7VIz7Fhn6FOoxNJ7KhVAB/C6NWP+B5Cp60Qop3lsYdNQ+iuHXAz
         JhVmKkwMBfeA1E1fuWOU7PJ3TfvtGWnkykC3Q9N0KDW1MxrFurXTB8WycjVg3Xn+vZax
         EXA97jPk23jwobcmt51/gvawoatN0vxbHBLfwGZygt+ofE5MlX/tQy5TE6P6MrFSFM7N
         3dzA==
X-Forwarded-Encrypted: i=1; AL+hErG6PS0qLvEhoUEDxva7ZyknwCRuMiieKp/+vnK7gZVVLfXznDRnJDKjJLrXrJRZvmyUrmEqe+srskx9yBHC@vger.kernel.org
X-Gm-Message-State: AB4q+uGbKGGV7HoNiL7Zz9ZKw32Nl0sG4JQvBe0kvNUNsbEocu3/pM8/
	bTcS4vA6Cy8cVq7IkdtGpafPs26IeMLgKDqepiWd0KflbA9BPN4WOj8G7G7eEraZ2rt+FWTdssA
	/ZWZE5tn89J6boNDEHBnkpyOtoPzy/8XKI/fMubhS6fonLhHGQqnkFdgKx862RpOa55Sb
X-Gm-Gg: AZFdTZfxDj+iQ5EEpGCTxysIdc7vCRF8Imke5A+w5f4QxAphofsW1RLcPeaYJo9xyhS
	7kekeXA9UnriUHjTFRCAvvsU5Tvfk+J4E8WYoU7M3CpVYQoEPzoSCUqP3RpIDGJ/Uwvj3qvN+BG
	VvfK1XGLxCD4tuHU67Jm9SLOa+7XgayYQSd/U2mI1E0tQ1IoR/+a4UZftRT4DW1iDcErM9aXDi5
	aeBKA0234ayVDQCjjyivwXMhNEtzy47c33rDXcZyE3hXbvPwUuQpZajm0yWtHK2DE1r9JyrMd11
	YmEhlPcCh5s14H/PBDxhglpKqGWnD0oR0D8AIFqy/nZLvysJ++XyUcSIalWbEBevUt1bxVkLHnN
	/6+KGNK+VaEkL5rfqGb7dBh93k9DHR1ReyGJFzjmHa32L5thtuOCkt1RiCjfkfVqwpFisaHW39l
	qqKokzSCBBO+0t9Ud7q9kzPCJgdPhBnXVC6R7KAASaOeT78lJKXkLO6LaPR6nQ3AnoWMHoleC5
X-Received: by 2002:a17:90b:4a47:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3b9701712ccmr2172027a91.32.1797530405315;
        Thu, 17 Dec 2026 10:00:05 -0800 (PST)
X-Received: by 2002:a17:90b:4a47:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3b9701712ccmr2171993a91.32.1797530404763;
        Thu, 17 Dec 2026 10:00:04 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm18259760a91.11.2026.12.17.10.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:04 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v6 3/7] drm/gem: Use cleanup helpers
Date: Thu, 17 Dec 2026 09:59:49 -0800
Message-ID: <20261217175957.31567-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX2+kbtjFSDtsF
 l9SlLmAXbW8w7stqquSoy28GmlsgB5ziVV41AsPUSvlGm8wxTbjPP+FIMWNruK0+l1cxsri89Jz
 RsdRZQEeyVhKGqMP+uE6yjKzrTGQuEc=
X-Proofpoint-GUID: FnDCK_1e5jl_JnQyIH2alTyz6wlmL3L-
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242326 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX7mZQ5BCNE0jq
 KHAQ2yGTxmYjtgDA0mTZoGf3IT8pgBHbh2fn20sXZV+fHFbp4LScelikk5C5Y3eJpgoymDBbhG1
 Kd+yjG6U+DyQpL1t0leaV6NEY4CrGOngXJigM50TQEc9VoZ451glUR6Zq1XNhmlGRXUOYneHm9P
 82+MSOP9bWBaJjjg0ryHuERK0G+Fj26L47V+lvHxCMy6txsMtnMzcpnGmlHbe+nod0Fhfaw+gnN
 UzDGZqlvekwv/MpDwQH0v9U2UtJLp2J8FzeDvi0kP8N1lqchyMUKRo9DcLBZd2NvQ20chddYqf5
 g8gRCVM4R1+qkju8j2qqOp+iQRTludQIFA84MS2kuiioT6r0YJ+UVA/jd/d77QlJAKCNi660EZS
 9JtDTk4A+N1LFPGAmd7JqQS9n3OaJGRtPaJdH9TTxLIfFjxKHQqVG8E8Vt80umSmyAgPCLt7YGx
 ztXfEqmKCLh+um8tVzw==
X-Proofpoint-ORIG-GUID: FnDCK_1e5jl_JnQyIH2alTyz6wlmL3L-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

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

