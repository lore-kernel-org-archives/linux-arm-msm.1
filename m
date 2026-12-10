Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946158;
	b=VTJtf0gggkVNDNr7/MqgY2ALqY9NjxZgaV+xVl0VhWPX6vKEV80C7ggjyYhw69yp4pcR
	 6YEPIBijzyoPTwUH/MrrKH7qwgezTfxGjuInW6oRMATGSzy94mP4WbGruOLcPFCpiEMCK
	 DlC2caAgSFOxayX+IZ9RiCeWDq8DCVUx0kddwWugV3bFgHhHQj4jI+pyDtIu7rpub6NT+
	 mleRHXVMYAIpc+O9EvnyoQ3MkqPwWNgoUzEyTKK2pe+R+ZhcKfl5kbv7p0N5czRaY7Gng
	 YLxMYlq379A40c0DZ3u1mDdThIQgSsT0FkAWKcR0yZLUAajF9Vs0E5HpUOZLkwL8+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DeCCw0xc/oN8Xv9UlGgtM3q+gErt+Sqsn861Sll8zjs=;
	b=dpSOuL3NkIsu3xixnB5tHCF0ZGc5BN7FP1lpaEkdpNslqV8fmLjKYTeLdE40GxpCuiwO
	 q6aWHNMlOATA7UGxNzBwsYQfFo4/Gj58bx+Ny/eFCcyqIMdTdseRq1SmldnpVQD9zbkM0
	 1PUvcZpNdTkKxndyfvdegMl+6udIUiRJfMjKrEmyfXcWadyJxZ+ZuC9oI4zxEBKoCgv0G
	 y3OzQKACI0waRQDSGNNbmrI45wL6NtP3H9KRI4qcLT8W6JeVIw0EjsEhRw1uiA1C2e5EO
	 +NPQPWswoeUNVODn7oldeUlY9gyM0hgk1x5pSvUqmB5OFv1AQoqXgEVUEHDRfiR4OZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwnHdHI2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GO3bg9tm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F26606A699
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F26606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwnHdHI2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GO3bg9tm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtCxG1528990
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DeCCw0xc/oN
	8Xv9UlGgtM3q+gErt+Sqsn861Sll8zjs=; b=TwnHdHI2l8cKi34oFIvG6LmzKsl
	2FxI3I9DHo0riXC2jX/M+bec0b5XIeiRhHuo/HPNiwZU5iJPGOCsZZAvopN10USw
	3fOkSWyFGAQN5vV1b63F6/O18pnhHpA5U6ZLKTUy+s8dkbwRDnhU4cjwJC8KRSvz
	Ff5oFhyH3qFO93m9CnP/scqOEKrf6EjPlgWaPxedeJco/WbFa3vJN9Q5IR1zKKRW
	MHE62OHWgKpujAIdo1v5zhWaq+6osM3vGQEwLwnM4+8hT17wrNqeTPbliN6Q+M7h
	tDq4rP6FfUdL2kduYIZIWWSufkwkymbgDo1t2VHUDXW6gM4TWeIGUjVmBmg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htgg5s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:36 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so41284b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946155; x=1797550955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeCCw0xc/oN8Xv9UlGgtM3q+gErt+Sqsn861Sll8zjs=;
        b=GO3bg9tmcaNs1gmID+pnLxtcc4UFyNc4I8cijlzsexxJ4jYQg6RbsXUKz5+dpSYLO0
         21qyYsbzuTS7YfPtL2OYJhhoeEn/aYGHMBFggroXYkL9vmq32mFxHA5gtuz87CaEXXAG
         mGbpriaoJleCTVw7qc1i83Jene3FBQHjlIxtIEfBYMHhtdt7vJJSkKU4mkZ9QGhkVdoe
         6bfqKpGx/xc4AUDPAr/KG/5LiWOG+jBaxGuqa++FyVcWRzFjVhDkkwFWUbC4xxwxxwXA
         KnKwEsu5+7/M5RoKmINf3sDu3bmHcajrMrgcxB85fcRAc2q3ibV5YqJvPmwvFMG3lHvf
         PDlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946155; x=1797550955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeCCw0xc/oN8Xv9UlGgtM3q+gErt+Sqsn861Sll8zjs=;
        b=beyAbz6pWxnt/bGOBHa04sVVVdfiCFWowjOr1XSFe0S7Y2ghJ9l8/fuD48ndFKjKwa
         DWbhulQDZ3w1Glyh8N3+C0Hw83iAapL5NUI9NQorFx+wjskBbfAFCan5sEMFc/wXPNSh
         ROVTKg+CI6W9t1dClFQzb4vdF6Ckr5gWbwQkQlYkeQFpq53q7UP+8nLEZ6F1UKNZDMcG
         ws9nz7US1mgUXz1p2d9DOv2zs52nV6s9wYM9CYjlpHICbtnOYb3bnmMU374O5hvIUQit
         njC1xmoYzzOSX/09XuIhpCBdFjyzqIwLxPYRUXLrLYAFNNjl7XTkvtCrTdBX4pNYn9TK
         FTtA==
X-Forwarded-Encrypted: i=1; AL+hErGgaMqBu5MwbMprnfMraQVwXIl3ENnbpatwuNceZGMhF7nEqO1oX8cH/kl0juI9cCifpLGEtjsBbCYkkxBB@vger.kernel.org
X-Gm-Message-State: AB4q+uEcperNwUECc9MFc74iljOyfJUccnrQa0GnYusfrdXIIeo2YLPX
	gjFSNNZzFY4ZQHg4JC6UMDdazhHjxBV9Wrm/BrUu920xGgUPG7i+jiwc7c29zcXNbk8yZQH1hIB
	iEHkMtfjvShLuzl+5pZWMftz6fseNFkc9Oq/mrX9x4UwE8i89BeySttooRMwQ29wF4pBYRH2nfW
	yF
X-Gm-Gg: AZFdTZcJO11EZ7ra4rlwBYOZo+pIhn3LuhN1DSHHghmio7VTlYbz4ThV3wnCIZEYzft
	7FGB0dRSi+43yxyRz/4xHLE2jok4edI/d6hVa9G7oitJOt86mmtRXDWd01fgez5ZhftkfdEH3PX
	6bTWdFFTQRKMxpTFpGws1P819Gj5KXkv3ZpV700iOLUyGdIuvgqW9JjKl6henpU4E3GMMf8sLQl
	gteU863STTH85b+GJ2Tc1/k73T1PKrejaBrPBHU3L/g2cS416hR/X/JdHMhnSm17pKh8hxXVrKn
	j1J1RhgbL4PNoGYhG+rJbzyMEwkkppd/IQICmcvO/y+W0ouakG9c/HYXjPEJHwBiaSxiXeN8Gd0
	pdA5B6cp5ID6JGC2kx4mMX+mbL6TxoZG/gXFS/F4sFrOmOlv1KxjaWHuWa+F3zx7HKw1oNbRsop
	u6+nqdCnu5iHVBNPA23k775lkV6Juvyi6aT2aIlUxxW4RHwbG/8RGlh6rL+o0H
X-Received: by 2002:a17:90b:5785:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b8ba6d538dmr488460a91.10.1796946155184;
        Thu, 10 Dec 2026 15:42:35 -0800 (PST)
X-Received: by 2002:a17:90b:5785:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b8ba6d538dmr488445a91.10.1796946154706;
        Thu, 10 Dec 2026 15:42:34 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm266940a91.9.2026.12.10.15.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:34 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 3/7] drm/gem: Use cleanup helpers
Date: Thu, 10 Dec 2026 15:42:10 -0800
Message-ID: <20261210234218.19900-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXx8mC/YUDtEyh
 RxEhojYsrcqnnS1eBxQpCNZdIGkjZFitdXj9m8f4h6ln1JyGF/rdKk1kEsxvPMwYxzW19EsaVjj
 ZztLFV2iK/Wr+E5KUYmv6VZaQZPSVVM5iyewmp3joWq9v8jXl3w9Xvp9aevJYDycUYLFtfRLv46
 Zw5XXQjFkvPxcj7TzPuWyJUoyp3mXO4sgwxsbjSeAz8ccr7444ln0PG6CXljJbwuj0DBsfxzSUn
 cbQdPAOjwVi12EanWVTuAksJZPsrrb6QpSOt5wxartO0p63z+MzCLKj6b3RgQtRcJECrqJ2Tm6N
 BkKaI7I9CGLtgZje5tXWCg7EpjDMCVpERFkZxXJKknR33cVR+8QPHu3eTMcdENGz4lHw4hcHAEO
 rQ1x4IJdXECynwmZiTp8t4WhOJvjUOb2uAQzKXGWjg8B9kALCwVN+sTnhfHxA1M69srI9sla02H
 sLIlCCbayJbFCoTBVeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXxawXwKDKagGw
 NrXLj6IKZ7bR0VJDDbmPzxtoVizTGkTO4k+RCD8L+utwXbkNR7JkB0D8Kwcenyr8HdSNN6PVEl0
 elLmgkqM+cNDVzb82gGGSRhKsdiGSOo=
X-Proofpoint-ORIG-GUID: 9Lv5xi6PoyGBYAnZ12lsMcQnhMfoZnDd
X-Proofpoint-GUID: 9Lv5xi6PoyGBYAnZ12lsMcQnhMfoZnDd
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b38ec cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Y2SWkXgjVipSC68vCqoA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use gem and other existing cleanup helpers to simplify the core
gem code.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_gem.c | 102 ++++++++++++--------------------------
 1 file changed, 33 insertions(+), 69 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
index 3ce38df7b8b8..892cfc5eae0c 100644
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
@@ -439,7 +433,7 @@ EXPORT_SYMBOL(drm_gem_handle_delete);
 int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *dev,
 			    u32 handle, u64 *offset)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	obj = drm_gem_object_lookup(file, handle);
@@ -447,18 +441,14 @@ int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *dev,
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
@@ -835,8 +825,8 @@ static int objects_lookup(struct drm_file *filp, u32 *handle, int count,
 int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 			   int count, struct drm_gem_object ***objs_out)
 {
-	struct drm_gem_object **objs;
-	u32 *handles;
+	struct drm_gem_object **objs __free(kvfree) = NULL;
+	u32 *handles __free(kvfree) = NULL;
 	int ret;
 
 	*objs_out = NULL;
@@ -849,24 +839,15 @@ int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 		return -ENOMEM;
 
 	handles = vmemdup_array_user(bo_handles, count, sizeof(u32));
-	if (IS_ERR(handles)) {
-		ret = PTR_ERR(handles);
-		goto err_free_objs;
-	}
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
 
@@ -907,7 +888,7 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 				    bool wait_all, unsigned long timeout)
 {
 	struct drm_device *dev = filep->minor->dev;
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	long ret;
 
 	obj = drm_gem_object_lookup(filep, handle);
@@ -923,8 +904,6 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 	else if (ret > 0)
 		ret = 0;
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_dma_resv_wait);
@@ -949,7 +928,7 @@ drm_gem_flink_ioctl(struct drm_device *dev, void *data,
 		    struct drm_file *file_priv)
 {
 	struct drm_gem_flink *args = data;
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	if (!drm_core_check_feature(dev, DRIVER_GEM))
@@ -959,28 +938,22 @@ drm_gem_flink_ioctl(struct drm_device *dev, void *data,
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
@@ -988,7 +961,7 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		   struct drm_file *file_priv)
 {
 	struct drm_gem_open *args = data;
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 	u32 handle;
 
@@ -1007,14 +980,12 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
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
@@ -1278,7 +1249,7 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 {
 	struct drm_file *priv = filp->private_data;
 	struct drm_device *dev = priv->minor->dev;
-	struct drm_gem_object *obj = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_vma_offset_node *node;
 
 	if (drm_dev_is_unplugged(dev))
@@ -1308,11 +1279,10 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 		return ERR_PTR(-EINVAL);
 
 	if (!drm_vma_node_is_allowed(node, priv)) {
-		drm_gem_object_put(obj);
 		return ERR_PTR(-EACCES);
 	}
 
-	return obj;
+	return no_free_ptr(obj);
 }
 
 #ifdef CONFIG_MMU
@@ -1342,7 +1312,7 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 					unsigned long len, unsigned long pgoff,
 					unsigned long flags)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	unsigned long ret;
 
 	obj = drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
@@ -1354,8 +1324,6 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 	else
 		ret = obj->filp->f_op->get_unmapped_area(obj->filp, uaddr, len, 0, flags);
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
@@ -1378,21 +1346,17 @@ EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
  */
 int drm_gem_mmap(struct file *filp, struct vm_area_struct *vma)
 {
-	struct drm_gem_object *obj;
-	int ret;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 
 	obj = drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff,
 					      vma_pages(vma));
 	if (IS_ERR(obj))
 		return PTR_ERR(obj);
 
-	ret = drm_gem_mmap_obj(obj,
-			       drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
-			       vma);
+	return drm_gem_mmap_obj(obj,
+				drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
+				vma);
 
-	drm_gem_object_put(obj);
-
-	return ret;
 }
 EXPORT_SYMBOL(drm_gem_mmap);
 
-- 
2.56.1

