Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530413;
	b=mVMpa+sAxZFrLRo8GTA3MANrkh4m7zsX1TlfKHcZ75rjDROFIh0tG8paog5R6dxTmnPh
	 gqfqk8WKx5/75GdWALjW06Y/yF6c3dk07oxjHRse34CJI2qDarkf0cUf/fSZ2jN+MasiM
	 aXR6x4fRs6cokck5M63p7WxCHKZxfk/Edars++1faEKIpQodhTmF7oiH6naWgQb8lVXM9
	 It/yJuk6rLikynW3+dHssKwlSGn9LuEf9aHOY9UU385n9WQoyU7i0Gqa//qIlauNMVfdw
	 Ktb5FV/2KBu1DIRXgoQ7T7ncihOFuJqMWkNblB/6o3fuGI5ZjxyEFDbu0RP/I2qEmFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
	b=zl9XBELsYFF8Uvah8xBZQ2a/siH4389cpvM8U3nhDcO+MCmZFskSIHb3OA/I5T23m83/
	 kZsmjGfdENhM/hMvB5FQcNRg1iFw9qVSlnPhplm89teqQ+/nGA7HOjgr7n0FJwCDJnn3V
	 v8L3TBPITnJ2NoDGE93eKVA2FUIvteSXTbTQZovq60lutTTYezFwt0FNrwotRePQ3Aarv
	 5yUTxA5u8CDNW3uv9BrH4pGe72oyYJivqRpHOLAMkcpdH6VwghUPdq8OeN9hldi5fpfmx
	 +m1R5nsdcS3VOumtKgMCrjqYnkYSjxpHSE6SYNqRNE1QDX1GAvNm8pwzk3LfWixnQ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MrAfN/IP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atao33c+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951C4606A6AF
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951C4606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MrAfN/IP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atao33c+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8mrK674077
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AtygbpRJymQ
	v83FviAA0Jv01GMXi046gLArfNeZE9/E=; b=MrAfN/IPlD2wabFC4ina4GCEQwX
	1TlHIwzwYmMHoGzil/Yi4St443B5Wu3/9R7yQ9Pw7nJwg5s+uHj0zn0lmAflCPpf
	xDjtWS3yB28wCjWA9S5d0FmWY7auhjaO/1p9aBFpOk7mUEfeTBXjjWhZuS74NTq3
	HcDiNl1rvOEyRQQ64csiEL/O9ZcmZcAY7Bhqq0Zb6JdfroENmvbKtqKGtKpT9a/S
	WiQ4iraDekr0+NGgAYfjXkEOOjVq+jJYyE0E63fqjBcDED3/yvLx4ZVzzuSBQIKK
	ulqreh5hC4cT06tidzu3S5MNfeWB9YuiEW/fI+mt4dG1GtfFL9i7ZTylKOw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9yt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:11 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1b324c797so596177a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530410; x=1798135210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=Atao33c+Stwxx4OhxjU1O9phYhnOn9mG4R0XzjMvJeX9olUloH2BDnjJev7H5Bbd8e
         Om5ua44Yt4/FI8v0OHoxpD4lYkJ3VFKYb3uw8Y73GQvNX+Y4PxVZk42M7IAJOobNdAwY
         tSlgHQPSiC463glOCvl6aMUSxczRAJ4XUVntVmrZKetu/obFRirzjc1RHRMGcRxjIcUb
         pI/K3iOEw0ZVimiq6BVlIUc6hufpaAcvAnhBHG7KFRgNtPVvQWJNcg5suqju4d4ytyTl
         Q8IDj6FVNkmB4SUuEWGv6WoIejkI9iACFtuPRQE/l/ZoOX5jggPZ8m46sQibGdMxcA+e
         i6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530410; x=1798135210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=tIQCbmgxNmyVt8sO+9c6biwBl8q2tSyYkkOTxeac31ppa61nSuxE0HHuovgF2a6Pvh
         4pjnrBe8I+alROb+bXRkjHtmYnO55MQOLhDTDD4BucMzd9/bntBMgDXFeaCICqsiSDNM
         u3oWQEZPfzFwDsRIGcMNTWpHyhxDaG/wL3f4kj79WMvYhbjt04a9tHQyRF0DGCBxMZb8
         jcu3AbCjPiWeSOGPqmhP32xwzRGzZuKcCFoREARfExbEzJlBLhqcumJgOxe1iIYUnAqA
         I2ltpG5i6di6/Y28r+qn8F4fM/sEdEjyZIQ1L8JjyMqKZo/8JwGhxd0iI3llw7R5u8sW
         IQhw==
X-Forwarded-Encrypted: i=1; AL+hErEzXCM7+AgUcccKiiiMeM7daE8Psuvh0iSgV1YxcTW1AOyrLvj79Y8U0rARrqSvk37GlCPweRHphpWT7h3K@vger.kernel.org
X-Gm-Message-State: AB4q+uFPsL9zNfnKjR/Tm1obbfUomFWZ1ja9i7XMC2eiPQs7vIHaYJIo
	a7RxJ5LUv+G4Tu0XfBg+6xpRYlZi22MYu5OndMiA3T2OQDvJJr7HD0VCGMIBRhNskT/zBOgaW6e
	wfRxNjTv3i+NswXySbwMEwdjAW4qO8saIl/V1MMbM462mt5aXO+W1sVoTI6SDGXSLkmV2
X-Gm-Gg: AZFdTZdeDcKRKp0hmP9ZCIwXZa1hFJASrpoztv3az1L03zE8peDNP4EPMpZPu3U7NSn
	e6WZBxf1i++jSO9bFQ8h5ZuAi6bFoIrH+/iTRnKaExlxHzTm8kfuYNdPp3b5R/Uwmby1wgj4fdA
	kkd/1pNJ9aTvPI2hMYT1qwDN0lGWc5bQ420QRz8tEE3j4EvY2M+tZWVpWbw7aE8XV6WrTY/P6ym
	FvMqXDP5ShNCLVTv80/jcx69k9sZyq4cPONxknJIAxjnLHaUxaL0SShtfqITEI8oglSFyUQJHvR
	6L0zt0xnmcUG0Sb5r8FWEAJQ1YAa325MuyBOidMTpKGoWx6CpFWh5ztVkrxwf9QQWgBb6Gn5fhb
	srqdxauQiWxaivNGNgr1Kc4sIQDttmC5ZQcR8RD+LCrQHVS8gKmflpwiT/dCn/YoOct2JxkjxXw
	cpf6Tsc9+2gZfNUjYpocWzJ4EGFQGSwJe+7WsrLyI7gGQ4/TGVjzpI0YIgR13+tudyVp03j0c=
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f54927123cmr23359235ad.48.1797530410104;
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f54927123cmr23358745ad.48.1797530409544;
        Thu, 17 Dec 2026 10:00:09 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm76823125ad.45.2026.12.17.10.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:09 -0800 (PST)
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
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v6 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 17 Dec 2026 09:59:52 -0800
Message-ID: <20261217175957.31567-7-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b24232b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: RCCuIe-BU6YlnUJIR9sI2TLltNL_nKTN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXxUoLXvm/GxFO
 J1k+eA2obfLzxOuyXoHg2SEFL/yHUJLWzHxRmev299VM2/ufWD5AibE2WvM1XE7PpZgyAq64XSE
 8VKsf2V03dnwSq7g+EjsXCJwEHT9a40=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX5Hb1uWqbCIIj
 G6eARF/4adNs+eTVWgEEoHPiIqFe6qMv2WSo6wmweHbbfSIDJlwJihmKfSMcG+mgV1JgI2wfdUF
 NOAg2os/f5tozH8fRj2No8wZHzeiQ1ledP2P1SaXsIkdoQupaKbf1lQUFSRTblwLiw0EE9TRRuJ
 FUEPACHY9NJ4IAjDiHpAzb0TNLkT1WHz2yHFHV2CQZfNblMc3LJ0NFTXLjzshZfQElxT9bfYnV4
 04+pyFXi6xXXWzoSIS38/eZXx2GAREsoe6/Q0AeD/tkFX3eH9koy5BohzAfonw9ha/ImGAJ2OQw
 8fa5uytcwb6+dB1hfzphtZVJfdYnbY6DguZLuLtx6jZkjh4y2UhaL4Hq4zo0H0X8zy+A3ggUbTW
 fDeWM682TypqXih65ro9G6lM3lVV2sCFQ9hACy2n97bFurUdPQQCjKF9zFI+GXyDkN+uXDgNtAT
 JZzGVALWdrS4qLY9lHA==
X-Proofpoint-GUID: RCCuIe-BU6YlnUJIR9sI2TLltNL_nKTN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 58 ++++++++++++++-----------------------
 1 file changed, 21 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index c1b7b0621807..260ab3accc54 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,47 +432,37 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
-	int ret = 0;
-	struct dma_buf *dmabuf;
+	int ret;
 
-	mutex_lock(&file_priv->prime.lock);
-	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	guard(mutex)(&file_priv->prime.lock);
+
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(file_priv, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
-	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
+	struct dma_buf *dmabuf __free(dma_buf) =
+		drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
+
 	/* re-export the original imported object */
 	if (obj->import_attach) {
 		dmabuf = obj->import_attach->dmabuf;
 		get_dma_buf(dmabuf);
-		goto out_have_obj;
-	}
-
-	if (obj->dma_buf) {
+	} else if (obj->dma_buf) {
 		get_dma_buf(obj->dma_buf);
 		dmabuf = obj->dma_buf;
-		goto out_have_obj;
-	}
-
-	dmabuf = export_and_register_object(dev, obj, flags);
-	if (IS_ERR(dmabuf)) {
-		/* normally the created dma-buf takes ownership of the ref,
-		 * but if that fails then drop the ref
-		 */
-		mutex_unlock(&dev->object_name_lock);
-		goto out;
+	} else {
+		dmabuf = export_and_register_object(dev, obj, flags);
+		if (IS_ERR(dmabuf))
+			return dmabuf;
 	}
 
-out_have_obj:
 	/*
 	 * If we've exported this buffer then cheat and add it to the import list
 	 * so we get the correct handle back. We must do this under the
@@ -481,16 +471,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	 */
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
-	mutex_unlock(&dev->object_name_lock);
-	if (ret) {
-		dma_buf_put(dmabuf);
-		dmabuf = ERR_PTR(ret);
-	}
-out:
-	drm_gem_object_put(obj);
-out_unlock:
-	mutex_unlock(&file_priv->prime.lock);
-	return dmabuf;
+	if (ret)
+		return ERR_PTR(ret);
+
+	return no_free_ptr(dmabuf);
 }
 EXPORT_SYMBOL(drm_gem_prime_handle_to_dmabuf);
 
-- 
2.56.1

