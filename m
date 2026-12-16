Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458846;
	b=VQGduhQSXDrIChzCPBCZKs6MmcXbtLBruIw7DvX+hX0DTZxr0tW8u4NZ1HKOpDuGoZL9
	 RuEiqEY3HMYN6QoSpLb0dFu7IAFteCrlUGlirx+2y4/0tIFavF20KRZmpycyDYGlAu195
	 IIvIejXscU0gIztg/Ymh+DbpqslJPIS+JW1r+rYQmArcCGjLaIqnmHMZhPVVBuMDf5OQX
	 u2v8W3b75BRbGOSkKJQ8pbs7MXS+XYGEKwJ5Y1FzA8IGYJpvw9vqgHqm97AK4o1ij6l/5
	 T0IJXJVrVbii6m78EXm2dBB6f4JrVy7e5pZZM1ABvA1mEK9Q5jVVBCRVtWBa3SQ7tFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
	b=bLfPkrpylTQDZ3nLviV0/LLi/HpsI56mVuwXxWz45QqN45fikfJUDd/YxDUCuRRKAc9+
	 dCRXSC31COKWyPgiOGY4B8L63J5TwV9PIdi2Dd8M0BEgbuYroc+vK2OIIiJMUfL2724Zc
	 0/GjBtLIk84YefmGE6kd0hRBb2noT+NDfp4oPk/4D0MIadZvTK9IpzlNDu/qHmFeWN/BR
	 cRpdHYa/OyPXrOG6DDysJEOTks5/56XCFJV5V1RSvsuvFxN6eUBljqaH3sixWxUPcb63+
	 vowSkci3pWzQsUaXe4h5Ilu2tswqtbgD0dkaEcdQhJq3XY5+Ol0pIggfLSbokoKg7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jruor2pT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=en9QvC+4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A436606A33D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A436606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jruor2pT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=en9QvC+4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6dEE1242345
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AtygbpRJymQ
	v83FviAA0Jv01GMXi046gLArfNeZE9/E=; b=Jruor2pTRt3A5jYIqrfHFJ6EeKz
	+R/yEEASSpfs7J3fyl7dVTOCRRbTaPfCstSJaMeiCLdIxhtx8rla+a25gTk/ijge
	iiy99OA7Dhwh5Udn74Z4/XQ133EtaYGQ+XyyvLWJyl9Dr6O1CXCljMMjgRnNfCkt
	bKg0udg5mBwo0IsZ+jsAQ9jOj2/Vri+flcnQOY25aKFKLsbLfg+LGwdQjFXrhi58
	RYVxUXJS2wzcgFthIB/yEureypDjSxZ3G+v72Jkqa3xWErQCk9cx3FZbYtQjxFpG
	fJ74SrTgTc9fZZ+MrHivGu1y8GlMKsKLojixDU1umz51kcR3OpJ5OaSHg1g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstrm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso14465a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458845; x=1798063645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=en9QvC+4mpfZ98lfbWYYYg/Kh0WmYp8s0NJEqz5tizRbyiJq2r/xMv90VaoOEPoxYT
         gOV3ueB3S3rSwvExq8p/B8oGNds/bWbsu2J1TduokLQGvTCtOkGsTTvGK5xUIDVtiiUy
         8h+wcKVJYOXONOdYH4/SFEsG5HB0R8cfn44eSvF5imz4fFd26Eb2UWoLaHnrfphCzSua
         5jJMULluw1a8HP9q90uK0rFY7EEHK04T8lRea83iEPn1AfuFYg/ZZFj2+KK/SWyh+gy8
         b2zjNtMvKoRbTn1WcqxzZPTrAssreknNX/EqSVp6BGfIRgp/sHn5MDFwHJqzzkK3XmFp
         uWVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458845; x=1798063645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=BBNJZ93wdZ86otG5IjszU0hRTYrFxkJZTA1oSdAwh5YG9Mn+FbI4RddYvQGi0qA+eb
         f9nc3ap8TAVLs8bBBBzxvQ8r8q4TIS4h3t3xDw9oWeh/ugNDb4Dnfg6zYup8Lu07eyzn
         Jqi5OsEf/GK2pqE4ORCFVPiWYIyKJisDy0y1TDh+2vJV3bBwfKhzrbeWoNMMJSMFMQTm
         KcsO0dm3USdK2x8+WfXZxPdc97+RCDlHVaXuKtkD1AcedXKXrB95+VMJzVmGpgi3tSHe
         tExCiYiCrFqJH4KYzYPqzLaBFxFhglmH4v/fUbx7nFKVsfeVK24Sc7Qlo8PVZDHHjLdM
         Tjrg==
X-Forwarded-Encrypted: i=1; AL+hErGMkW3S1dRVByUvwLB8GO0DZiZaxEea9+E0nAstcOoqkZknDEVKuTZyEI41EMp6BYar0Cs0iQ0U8j7CgECj@vger.kernel.org
X-Gm-Message-State: AB4q+uHEowmVK2o/sQBXp9OUvi8F6ux4m60VvCaEIp2hIp5QEdPO08zQ
	VfMNDSwd7b0/+iU9oWKrJ0C5cq816C0tqr4ySfCmrT+XpbPxuOdiumByhkduDuShQz2kLNjWO7I
	CV9P3FSK1ZVEECJwPrWOqVFpxioh/C9BUo4js1tlg4X2FnS5yhEesX0vZAMzMoJhREEKs
X-Gm-Gg: AZFdTZdraD/58cfUuRgbvjLFsaP3PaWSuXjlBzYD1dXe7hmteVx5Ni2aoQimxjDuVaH
	DGzcG+MrUfiXcqhFpqymnkJgi4u6GSP/w5wJVXMXnOF4npW6iVgG98Hy5aRLGXK4MGxTIpmhM9D
	s/hQPZz6xtj01Tb6hQVdctLMb5gLk5a2AMmmRlnTpzBavnS7b37ON3U4XWwkHD3RjhMY5ChY195
	jDJupqJqf9LbUNgcE+XB4JPT8J6AsL0Fpnd0Ozu7R2EGHtdbyvu+7E+s1d2UukQ+fk0ej4xE5kP
	F68hAFodzXh2jvzO60bIaCjyQJtLlOH/b81Kc8ObLJcxuhY4ydVUD245T6c+j5bLItl+hZQzhJY
	TQyo3gvKNPZ3/COf0sUCwzSrOkNkDyudYb/uKlNKl/lYeibIDpBC8Ii6/lctY6rrl6ppXZ8y5UV
	0k17q3a6VA1LmL6yunK8Tejx7fb+vIYyMllZNbBShlmJeGb4wkkrK/NGSgJ8MI8iKVid5PdBQ=
X-Received: by 2002:a17:90b:2552:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b946047394mr3640430a91.49.1797458845131;
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
X-Received: by 2002:a17:90b:2552:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b946047394mr3640406a91.49.1797458844569;
        Wed, 16 Dec 2026 14:07:24 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm12389234a91.8.2026.12.16.14.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:23 -0800 (PST)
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
Subject: [PATCH v5 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Wed, 16 Dec 2026 14:06:56 -0800
Message-ID: <20261216220702.836602-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b230b9d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: mtJsGfqpA8I0aI9vz6HHhhvcTlR_7Jka
X-Proofpoint-ORIG-GUID: mtJsGfqpA8I0aI9vz6HHhhvcTlR_7Jka
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXywH9SPSZ7vch
 pXfQtlgaP/BKpAripz6SIsI6aBHoyL+Hb0w5eeF7ZMMI3bkpsuypESi1V/96XvnyHEo0sVPbADa
 XRw4eet/3caDYY7iFFEP9/8YfXZIDfRzFN1zicTGI7lb8cLZ6qV5AeGR2OCiTSfDOnCymS5X2UB
 PP+r24eta4nBEnJ47w1ZHRgE1/HKIX1/BEl50oLhFfO7t8tZwhNdw75zKehQMlK8RG8sj5RD8BX
 f/FFIINTNsaNPLqvp30Zgrw3+i0JS+MPVmpUMigut0JnuIOZhD4k6hMKBc/oSd2/+z31Nyhadck
 UUW9P1PBQJbGcTW29W87PgN3BzJse/gpb9NUFa+ZKNslc5ni2uepY6oMxDKjkxN8EdDTkGDWiO8
 g7aCJ1o/48Wa9BzgaIbmpRcurZ8IM1q84htoFpUcfwR7sl/2d3trYUWQ4P+keLOlS//p13tRs3b
 fAJnH8FTptmPWbGjd2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXz8jg5JXM2DGk
 vl8E1cQDgpZqD4kM3XYd9i9b0k5vkrwJlwTaJxm+44MYMybQ5zhbuporA0lNpjA3GkBmxDTpjUJ
 a1fzh7R7/o988XrUyoRQFRWtJ7tjsn0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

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

