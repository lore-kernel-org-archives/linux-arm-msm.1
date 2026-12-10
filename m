Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946161;
	b=w6AhzDTpgcPM3PvJTsqxBGNCvUdodjyT6z200By5orfinRq0uk+36hHLnZY5CiOGYGcf
	 ScQXNb7qswd/BLS3svNUztynRLMy6QtgfomlUDafFb+R252HZMxWE5OMpiNcxLb4dJhZe
	 yyfGQsOM1I0ZThouIdfjqpEjqmDsI5Y0nhcbcLaHpjDY6Qjk3FmQ5sjt0DsId8fxMt+9m
	 vYX8VWM/jB0gPjF2YDbOVa+dZoSw/9kUqDkdQp11fiq8LRaKhkzTLQgFb5ak3w1AUMFit
	 +dji2Px5niMyL9zJ4Ce05gqhRDkOZBAWu5HDc401LHsi6hS+zDjP9hk62YijzA8rrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
	b=GCxGdBR868oG9sJKWi1zbuF2XNpH7V2WMga/7WS0ZhpAgmn99eKNqVRqv+vLo/zuiT8Z
	 uGYyHWSUJfVorf5G8aVJHyr4qKMDEknTODIyk+mlWpvhvMclZFLos6+mXPwr4LKJVY0aW
	 vU1dM7bZnbyocNkdqoXQK74yGP5yCMLTbbasbxJr3RY8967dELNW4DP/U1Ra/AF4M3hGg
	 dVKR3zQR2iVL7sspXOc/BW36Q1tElmhCKeKOUsVefoyAdQh/6HbesqMi62Yk+8jXqCj1x
	 bew2WVawd6Vo+mGqd+bqLmqKjneujHHHYzGOO6KCUFnqS19aPR/R0afuBbZ+qHGROJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnrXRCib;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K2R/Gdvs";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BB1606A6B2
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BB1606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnrXRCib;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2R/Gdvs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtbSi1376249
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZI6Mtr4jfPn
	Yj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=; b=lnrXRCibD8aVDgLVFfBr1tyMOfz
	kvT7r1m87l7850nX00RwWnaH0ALrFDam8YJrvi92SBadaXp/yrg7D9zJezBgc6hw
	rWyb+E9YPruVt+FAIkFHM66PhVcdfDzXFiLALfBZEfmEUqJWcBpw1JfWyqjwDeqN
	HOPo07C9b92608QqzTyrrrfzwgYYAoJrtKhueae/fV+MmBmxTgdkJO638l5n2Nl8
	wKGC/ljednizkbqI/ikWvKGX5Trlh3eimNb8/Dq1Z7Uo2brLQohE1b+ua7XiA2kD
	lV2/+f42wUDjL2TUNrq/DiNsd6+/IoVwjq2K7NF7JLPPEY/8ZdtutHrxkew==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0gfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:40 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso206169b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946159; x=1797550959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
        b=K2R/GdvsDOKKQGJNZtEnPDcU11/EAR/nJHoq3LPgQtHhS6Bbuq+TJAvvGqZVjAyaJ5
         qP0kV+cquimAP8GxTz8gFS/A7U298rEbugqdUi4SLjdS6PvkfxWxzzKK+EbbVmw4ykVn
         rQyFIeVy3AalMK8gUu2HkBHrbe3pmid4BTOwq0aaT4tdXexhAxRgvG5JfR4HGRL0K+xP
         kSqsEWb8ZA/xmx/n/FKe8VM0Olc37cRvFL0BPV0/sAUbPeKbBfkDkEhG3Oh987Ro7DaR
         TqwJmIcw+3hBCTiISAHtL+MV1C/gUUO04548QnhngJKfQhh020SQ0MOvpyWMawVixfL4
         CWpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946159; x=1797550959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
        b=CIu5vYwE8qtdzq/yPpqmvIhHXAxq34zL5qKmls4WSsC4qp84uA55lVdNQMFa9lQiPt
         nlEOdY8KPq5MOZrU7aDMesuU7Mu7Neendfjt4AsPTW0a6v2QqiRXyWpVZFGg27UwecJm
         Oehe3rMsS75cbdOZZJecj1o33upnfpr2p+jusN+/yLDes/kHuavJJ/I4Frzw0RNGwFEB
         IA08pFk9HfwTdsXgLDtBiallGrMvDKw3v2HfanTlzPKijYgcphcvONiIFHN9N2wphEPV
         +gQEx4f63gZ0s20UEVUMmeoSPK0uijlurEVm80Zb5QQcCGvaUfVn4WE7o3JwBolN5FGl
         IdvQ==
X-Forwarded-Encrypted: i=1; AL+hErHc7KHUF/MT3nUDzZ4xa7fp3qQQFJYq1HM9Hgar1oGmxZFyQNyFzEwaANTQ/uMbOY/2FsmWXKOSynm36gEG@vger.kernel.org
X-Gm-Message-State: AB4q+uFPJFeJAB4vL04e3G9zi66pBPxFhqOJpQtpJ81Ar4fzvd5ClYIV
	8nbMNUhr4KNW1dnfgoYa2FTmz+UcbiDEXgdXWxkxhSoMJXqICiT3VTmnOsq6JluFbxgXn4jHqbs
	T4Yylrpbq5khpEummo2envzzG4iQbjoSoPyrzWlov02x9PaDj2VuB8466W8ZkFgrXxmn2
X-Gm-Gg: AZFdTZewUj/ADpibVhR6c7YX02qca8KOgmWdx4c9JqAFudORmym8BSpqNmoZ4OLdEV2
	q4/q//LhNoM/Uc00NYfJTUx2U2lZdBo9h8P+N7wNGDANFn0dfpjFAi87odjJY5F4gvcQo6opt6O
	V7EynhyT207SXozhtCg9jp2wDtQtXOxodflDCTThOdJafuYIX29FxMmhinvpO+q8G3BF/dZ7B8l
	n1V+nKIyiHk7pTDTTdPoxYF/Wnxn6ZRueM/z9ad2vAfh2XBO2RmBpznELSTsgX+PufZHYgpjCO/
	oji87elxr4ZkMepmBLy+u5/RQ+vkpPuultCSOJCFnWtF76H1PWaKbjbzg29dxsU0CAPYyPaHg7L
	70j3G6gXzPGSubSmQzrb0PTAJc91SSWcgNgqWyZgBruGexC3WesFMww9RgBC+shru+Xd0K6ihkc
	MDcE0LvRrKrONckJ9h6iEFnfVFnSxyaGAbV5aUIOlmpjFiydebJ+Y3ZorpYNeZ
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b8ba8582c0mr518312a91.51.1796946159278;
        Thu, 10 Dec 2026 15:42:39 -0800 (PST)
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b8ba8582c0mr518291a91.51.1796946158779;
        Thu, 10 Dec 2026 15:42:38 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25501d9sm310940b3a.40.2026.12.10.15.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:38 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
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
Subject: [PATCH v3 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 10 Dec 2026 15:42:13 -0800
Message-ID: <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX00ZjFy9aby+u
 fLlw7Nv9u34Cgwi96FQCBhmCmxH/ukk4hTNsgxe/4tqVGqDIi3SludpPNs7YtVm2PXw5AJvOBBj
 meH7tgkccwKcfJFT1n5/gbF7rbMndvjd9cWNQktoUePb5lflNNofi8rGPm087wUtvNIITMqKew9
 dL9mbWsgx9YwaaBaFbbiEtZ+TSBdPcbBCWIwQ0fCQWeGW0jb2/Z42Az6sn60GFE0whTyt66cuV7
 g80eOSvzJ6+whvYop5putAeBo5Ns93PGNba4dz2jddP5hCFE/apTNLAWremUguLut6w4SMzS6sl
 B0lBIdrbNe+Qdqmg8aEtlRU/bMfFpJHGdFHHIofzTO/A6bZgsmbVIZzcFQPU6OfhQdiYaR23aED
 hqHFiv0Ehtwxv5dSiaM2n360SNAy2eAUlh2AUlMzxILhP2E8x4vv0dqR7fl2yEcuXdE+jtCEW2+
 2yGTEH82Oo17EwZVYpQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b38f0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=matxIgQB8OF0wr1UTGIA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: MriFPNCbYdwNoSxlF3r8nP0zh0oGnhJU
X-Proofpoint-GUID: MriFPNCbYdwNoSxlF3r8nP0zh0oGnhJU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX2/tnZbRgA+gx
 p/F3zL2nmXnGPdQ+BgUiCsKxCjAotHkE+7D7M5WcoIHe4AppHC3f5FGKkpay4CJ6/css2JjZrSn
 N/nDFQLxdJ6S5Fn2udb8QRKjuPvSpeI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 63bd62be3fa1..30b0c7a5f727 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,21 +432,19 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+	struct dma_buf *dmabuf __free(dma_buf) = NULL;
 	int ret = 0;
-	struct dma_buf *dmabuf;
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
 	mutex_lock(&dev->object_name_lock);
@@ -469,7 +467,7 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 		 * but if that fails then drop the ref
 		 */
 		mutex_unlock(&dev->object_name_lock);
-		goto out;
+		return dmabuf;
 	}
 
 out_have_obj:
@@ -482,15 +480,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
 	mutex_unlock(&dev->object_name_lock);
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

