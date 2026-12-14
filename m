Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279368;
	b=p/Ce0o5TigwL9wuee7b3S7nogLm+g8N8c/buOgrLpqouVGGIp2yJJYQDRcyXRFei4EQN
	 zJe6wklSRxcawyJfqhclJPecX47j3s09Fdn3S30LB3V7qNvM2U53snXbHKcMhY/cg0iq8
	 DlhusQKKk9bSbfgyFeKaq1xBV3C7RiRvh7q9cOcdY8Y/QdbeYNDiQegE2WwRmQe+7fiFJ
	 d8xqe8dT4Zs3YU5roSHTPPheaJyPSQV8zZJTiLHa0l1jteGeLXEVotKsFAnaaIgS+CN2I
	 RfwDA6KZt/lZACc8mxJwmUFK+W9i6kCotMQK9yjP3u/Szw8samcEvUkwA+Zt0P/QppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279368;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
	b=HmakRrBJGzg/kGuEQ4yonvkRlDu0zBLNl+M+4mRq61xP53PL+QSwX5X46573YeXe3NFE
	 SOlFR8491M+ORL8S+9JRC8P7d/cjF5cVryh381wPapUuXhc4MmF8DkZl9xKaj+KUd6X3l
	 3wKYb8K5WQkiHRqZT2Yl2E9UzVA9WfgMKO/FfvV687Sm//mN7pYqwgG/RjbALbVInm3Vz
	 3ILYNwDFkCFQCHX7JkU1Y5MZbklC3HFRcCfYua6c8uafCRo11vCGsnCc3CZtXQTubdYdm
	 6oPOXcHhKf9eIKoLQI6lJEIRRX3QB4d8NDtSHDjfHnU5nCqPy/b7NKsbCICKy7Oc1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbaNG3jN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9Wr0ujg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79379606A324
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79379606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbaNG3jN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9Wr0ujg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK923p349142
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZI3SSpL2ztN
	UvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=; b=UbaNG3jNYf73JwSRMZu6PGxkAic
	+03isvMAOPLg/KNHctzAWDmRheUWQwNtHyRyNLHZttKy8ErXAudDttQen23EE1Ny
	tua/+zlKOhcfNCYpotTJI7atrF811SM4qUEL6OhNT1Tor0Il30ZyViJVu3O5aAoG
	EJttYEPl0oJof3mDxaSuO8GV3IDf2zqk3lEKucJM9iBT4QPh5TiFnLTLd4SIeSeZ
	eQdXALQcKpWzTXAxiOY++NpPunRIrXSmt5AyAIpjQPk+73v6eyy38DTmx/qQXMKy
	NZFQ/2m4KW+PFRUwEIQFTM7Jo6n3Jr+WPS7BT+XcRmQVCoKRoPJt7qMz0VQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kt9us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:06 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so2326319a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279365; x=1797884165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
        b=Q9Wr0ujgIIOh+fppnWimm2djXP8jVaQhDeESHeigJ2ET089SjfnkuxJOVucSMymrdl
         8haKX2sWoaiHlT3Y98Agqu08ra4wMYMHl6ZmQvmMI+LCGETznhtgOUbAkR3tF37yYgYm
         2VrDYfmQcdux0x0i80mv4gB8QDhtoDt27Yh/MM/v+r4aHKT6xlqv0qvnHdKPWkrDaN5p
         IaCXkqDS0kBbuFPcLbef0T0RHHmDpOpeM5rkIsU/xByfEkneCgXZNc28ScS38T4Kl1k6
         11Xrugi7atFoFIyI0i/9QT5XfUVOjwPWtgalWPga0IwuLTP00KCLMCoiwm8zW2XCGlxr
         FJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279365; x=1797884165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
        b=QKTL7ugTodcDD/Pu6rYwGqpGz6wkjcaNDq/8EzrCe54YLlSs7cY6ezink1tzQRXyO7
         K4X4xGgVwlgL6GdxQxeK161ljyzlm0uHNOg7qiIRGRgvV7IlDZNzm42hdWlpO8RqMoFw
         pBkoCbBRfQ8g8yvlCgNFip8AIaCY5x8VF6MWfBdm18Hkn7LAPoaIK8KYiMq2+76QcOVH
         LM7EwVBAr+ZCOP6VtjmwGPObd3JY6tRmwhPPP+Jfk/iqcu5HrhPMYZExDwicfnKym1VW
         w8Ucd0O5FqN5eE6zkrYYRxig7LbPA8w4UA7uoGfD2S0OMa4CKASSWscQCXgZoypQnWg6
         rBaQ==
X-Forwarded-Encrypted: i=1; AL+hErFdjzyW1q1ChSB4gYeHWXiDEhA4+q8q9a8vRFI/L32nSwmjMrQhzkgB8Ox++MFxOjm62MXSYlKj8AGZh6eD@vger.kernel.org
X-Gm-Message-State: APuU4Z9tmYxYZWE84UENzFDaCmuhZ7WprtGBKBocAm+rmbJD40pm4EQm
	7kEr6PDZvf/y3c0zwffttpaGVHbGNqy9LVlgiFIx0V31/jia9ENr9FCcAO0heyQXtshT+CGUQnD
	D+8MiXJTzAIbxpVc0beoI7h3jp9xDSJPK9sUXe/0JheeQYrMTRH4OkXA/sllzDZ3dIVOf
X-Gm-Gg: AZFdTZcKLi3maTt7bdsjdX6xZOJSHPL2o6EH4FBtyyeKe0buA4+6UFQlrHbr06jPiH5
	oKgwYXgPPxBc9T4TIuL7DA390SyhIFAfIE6J86OjcyMMo8Vfd3PHg9EU+qJbw2PmHW4X/ox2tRL
	UsvwNoVoYwWUXZU8JgmeRbtjkabMDFBBOTnDsYRIHYFNo10Sh5vfz3VN7nqdptQuyP4LjzmTQq7
	EpD1uDXF9f0dc+3EFqlbpQ8sWB2H2qtrUH5tWQCkaRu6ou9eSWCMg8F3WyfFhXkvppLi1/2qwdc
	Ws8b6f1P6+GmPFl9NXYTBI4o7EP3ctCD5wftHjVtUDUWIdEh1gae4wG0Ycfxs3iCbcmpMs5+nYc
	0dKShONDgS9u1x5P4scpGvdS01U9RWStrSXpUyndfJGY0gwMML1Amyq8CYkOr2MO9KSJb5qV9jT
	4J7bVCAyojitcnAIUac1BNF4awgOoKc8oTExa0Bjpb+Rk2AlX69V+gqdsWkG44sA==
X-Received: by 2002:a05:6a20:94c8:b0:423:25d:dc3e with SMTP id adf61e73a8af0-423428fbdd8mr6340146637.71.1797279365271;
        Mon, 14 Dec 2026 12:16:05 -0800 (PST)
X-Received: by 2002:a05:6a20:94c8:b0:423:25d:dc3e with SMTP id adf61e73a8af0-423428fbdd8mr6340122637.71.1797279364639;
        Mon, 14 Dec 2026 12:16:04 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcda97sm4519604a12.10.2026.12.14.12.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:16:04 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Mon, 14 Dec 2026 12:15:42 -0800
Message-ID: <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX7NmY6b+PhZZ3
 sFOU60l657WKAf4f5RWvzfqgNkCsx/pOAwxN+Bn8Hna8v0uEKaVpn6cDonVp4vgRFivnCHf8dQX
 0iWbmQCeDLvq3ocTNYelj3USkM/NHiox7aFnrpM+EbAmEtbEBtQjij0iZ8IJZrefwsAN+Fm7qe4
 335p9Sv/9ZPNcst4LZK8dJUe30aSh+YMeNil7yzJN0KFMxQUyZ/MBnB8kqXKe7oXbP981Sy/nw0
 Wv7rxjCjK3S1bQU8pcxj2AAUJXeskIcULh+/co56jNGmJ/QoQFx8peWx6kWJr5IYBV/cvETEAcB
 sBl8mbgtqPmoSeGElCBZlDyEAg3kzO3Wf36n5HvRPBoGeZBiKZ7cYJPLxosz/dIqaZd4ae0xiTF
 8oxQcDhUryE/8EcMqAyumoETwX4gbMZQ3YpJJdsOZLdccwNEbLbB51pwTPNDwWXQ01T2OCuccb5
 dtKo/J4kkdj/7aYZ51Q==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b204e86 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=KtM-uv2R25YzZJn933kA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: rCTy7vmHhPam3GOEzoqGZkwMpfaefcF2
X-Proofpoint-ORIG-GUID: rCTy7vmHhPam3GOEzoqGZkwMpfaefcF2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX2l8g2bj/JP+w
 LEZJXnjaZ9eqxL8hAKSHN+TGOK1+R0giSs82O/MS6YQBLubMgURQA5cTa1Ced8ovC0cP1N/SMfB
 PCEp6JHAvcuRbb46u0GX3dDawT78Ahw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
of the function is split out into a helper called under scoped_guard of
the prime.lock to keep things tidy.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 95 +++++++++++++++++--------------------
 1 file changed, 44 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index aee587c78ce2..2ef041129337 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_buf)
 }
 EXPORT_SYMBOL(drm_gem_dmabuf_release);
 
+static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_file *file_priv,
+				   struct dma_buf *dma_buf, uint32_t *handle)
+{
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+
+	WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
+
+	mutex_lock(&dev->object_name_lock);
+	if (dev->driver->gem_prime_import)
+		obj = dev->driver->gem_prime_import(dev, dma_buf);
+	else
+		obj = drm_gem_prime_import(dev, dma_buf);
+	if (IS_ERR(obj)) {
+		mutex_unlock(&dev->object_name_lock);
+		return PTR_ERR(obj);
+	}
+
+	if (obj->dma_buf) {
+		WARN_ON(obj->dma_buf != dma_buf);
+	} else {
+		obj->dma_buf = dma_buf;
+		get_dma_buf(dma_buf);
+	}
+
+	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+	return drm_gem_handle_create_tail(file_priv, obj, handle);
+}
+
 /**
  * drm_gem_prime_fd_to_handle - PRIME import function for GEM drivers
  * @dev: drm_device to import into
@@ -293,68 +321,33 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
 	int ret;
 
-	dma_buf = dma_buf_get(prime_fd);
+	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
+		/* never seen this one, need to import */
+		ret = dmabuf_to_handle_locked(dev, file_priv, dma_buf, handle);
+		if (ret)
+			return ret;
 
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
 	}
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
 	}
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
-
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
-
-	dma_buf_put(dma_buf);
-
-	return 0;
-
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
-
-out_unlock:
-	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

