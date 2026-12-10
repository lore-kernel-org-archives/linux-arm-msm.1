Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946162;
	b=BwT9ZTlxacr/bfObRMs0pNY7DWWVTO7J9uLh02ncE8MkdJzpW7Rs7Dp8G+xQj6afQVUV
	 tySoK5fdQUMkC6FDMDAmscrVAmKxTNKLi0RRzuDYkiZ6JTnkeWswKYc3a8azXPyMLfNVS
	 JJZf+huLyO3OXxV72KCx52jfG1FV2A77G/bABayITIUI0YacZtr6ddlOFqg74MiFS8ZEy
	 31IhQuNy70vX+HJYlt9QWZfDTS1GN5sEo0wWOcBaByYq+bzjUEL/1qz4EVCzk2hneoN5t
	 mfD7Y3EmV3fHMmxanBJK1DLo8NMQmNqZ8tnBaEsZ51zD0y3gqzV8h5pAj/hbKJn03Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
	b=PgiZSjccv8galuitHWW9iSA2Djz1WYO8O5UBGHO7sfSlCCD/z+uyGabDbepcjoYEs5fT
	 KeNoWudaFhF7fXDJ2y2YZeTrAw9DJQw4e3Uo0h9xvhs1TlZsAdhAgSxRhPn5as5S6WROv
	 cFdoTQMTPiD/Rklq5PR9OckOJqVNgjXhH8r4s5fJ1Z+02No44HckMsOz0T9mGZT212dOP
	 FnRupmJ6ncBdTJKuLlW+m1rPW9jjRI9sK0KxCgA2NFesyB45rDMb46XQerxm/zFjsCGk/
	 NvhmIPNDU6aP9pCptvJOE2hKFiyiz0N5G/1kmepvZHBBSmxnVCSZ9nPv8UGi9HLcjiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEAIV2S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHZWMsFV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFFC606A6B8
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFFC606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEAIV2S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHZWMsFV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BANcW5t2175053
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bVqptRToFR2
	iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=; b=MGEAIV2S9oYefFb1wG5WBcCT0Oa
	Xmkhl1zoRPZwvrdBeJJpcfF8G9hG6U2FBkuJueotnmyIv54dYNt54euLZFSMrgmG
	HBLR3ncLr57Rh9NAGxy+bjAAWujyUxrezXJ7XrOTHkdU6hNPEFAs8F9dy0mbbHf1
	fM+ZFQUE2X/v8uuuzprfRGcYuQZHiwPeEHMfZssIkVKjbuk0rjaO55f18+BP6YFF
	hkEHbHCQo7ZE54zMtHSsUALdemT04pegBgtw5/vE0qnfhssH4n5LjIlIh0IbVG5T
	LtiNLyaWOAZluGQVNge2Og6TRpr/SBybujl6t5uYpbA13gS/PTS0/m7z29Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb80eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso51557b3a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946160; x=1797550960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
        b=GHZWMsFVAC7JLUjfNC+5pmxtMWHIbbpwUZJbGE9oHHd1DgI3BvQeO95FQAJ5EDktkS
         WRBny7pYtpKiT6Tk61JazChcL154kZlEuE2TerKgf574yNqEgKgsR133K1Qu9b3uEnzA
         0uJpgrA6nXZRrp6eBmMqkf9Oxu4ROFj+nRLC9aOBELs5UVhx7cMAbsv+w47Wbz8T9612
         glegSCjq2WbwkN6sEeldv9gtlK+GYZa+1pMfgdjHuU+fH83XWxKg2zV35NGH7KghdSZr
         9cytRpUDXxVIkBNKPL8cpA7SKShJr7ruoQQJv5qUUcwMLoFOJItBpzqmcbUIHA7tniS4
         McLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946160; x=1797550960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
        b=WTpP9Fn83G7Oocv97mak9uIwso69r17uJOhqm2JiztkzyObyTghi++roEI+x0Ol9WX
         hgjwmORLqGHbXJlwtENED0b1rg8YOdG0DlcXOCr6lR0pwbU+UD6g/lUC+uRDpsdL+AaJ
         EhANoDO6hxFRM6daOLwrH7l/kDCNQd3QvB5Emg6p+PgdQ7g7Un7dp8PN+dKc6moUnPnl
         BhAsafhEp9Cq16BCFTJ1JhMa4GxvB2jQpFgT6afEyGlaHBctgk00AF45NBZu8F4KHBv9
         Q0vOFsumEDSYGVEpNwLmDVtFMmqE6nHLqliTwCizRRIPfJo9ke1RmEbVjlLIlq5XDlsW
         x1fw==
X-Forwarded-Encrypted: i=1; AL+hErHb64kyMyHBIdOIrcr6C6q82mJBDnswXNIYu3EOCLHB/hXSaDGALU/Vkmhd6TmFRWk+DXW9aR7xPGBx/LwG@vger.kernel.org
X-Gm-Message-State: AB4q+uHdGF/AR7KJOpy1h6RBX1FFq7RMRKcmTgxVRzh9gLx7MtzZ3a/E
	d08U3fFpDuMYeDTsQkmCWYoQRBhrdjQAgdycqdLzs7HjEpIJ71t2h2e8Zbi+AyFtTNTSs3OTYRF
	9BK/EVBHPdryg39bp30TT18inUTgkEVBW81vLmieVqpA6JpuxoHqYgVRAPvf2jAXl1QWP
X-Gm-Gg: AZFdTZeoCwDQjG+yRt7181DzQT67G8TU7+D0oaM/7FgI3Kd+yUw8Lo04GUdZ7ToHvxW
	am4zDhXt6NGSYf35iUsa6U3ovtUWgkng79iAwEl5HTX/rN8E3Bv6ZGcJFK4kJhG6AsRx3d2An8n
	kVIDclzj9JQFYCCiiIf+83Pym5x4DAnZMUY9O5VG/H7Xy3YS3457po2rg44NMA+MPfFjT3OjM/m
	iyhd48eevmTOFjskrdqLt146/goVFK903C6zM0QJhp4J3Qp38pFAJm0vuJg+QPviSo5OaO/bfE9
	VE3wuGAQXIiNrkg3QBiLzWjhH5+3Ztdb2UcdIsZhjh9+FMOFG7CyW8xJextIkFR1THL/oCZEua0
	lfTFW/k6DfR3g7TXSgZ4MpvXgrvNwNbfONTUlNyzzarVnHCdOXXuJWBCL94C4AQLZIO0iuSIPup
	bjBmsy3vgGjlCq+ByEBmI0iD/+qfWsFTtuPgUr5mLXbJvhhwznvNsVId1ALUtibg==
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f47bc4d9a3mr7619125ad.48.1796946160551;
        Thu, 10 Dec 2026 15:42:40 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f47bc4d9a3mr7618985ad.48.1796946160147;
        Thu, 10 Dec 2026 15:42:40 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm2923205ad.48.2026.12.10.15.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:39 -0800 (PST)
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
Subject: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 10 Dec 2026 15:42:14 -0800
Message-ID: <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: OeXwyhteQKJlHLzITOTW_FLWu2bEknB4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX9Vcs9zu4tvDp
 dTIORXDrT7fIrkqj9MbxF1bKln5TU/5n1FLgkDSHh8PTIoWH6ByCLzgZWUMlwU2f53Wk55kHo8w
 l5ZEs4E5TZKX1gv7a8Z4hKiFOoOz5ClqB8TJO4LjgBr6SZFn44GIS0Z1zyp3kE7DhvjDvHw6QYG
 knYhNijZoYDNh6sK1eXnXxsMf7q02d81OKbmQo9yaWu0OXD/JgLgeCbmxoGcNDAhrNtHqJrHAbB
 qU/uEFj4svNhoWYVVPunKVxtyirHtOXLsmBc6BcesEv656KfThjTeY1YAvPNIqg5BU0vUrTb91i
 I1zmR9UT49/yvKxiikdH3Gv5hEtYd2Y8Vfb8QDGhBxQydN1XsGNiKV9AWMxVKhpC+E/EOZeXUHe
 FrXHhlRkTuI4SfBdwXUE+mIYUCpVYDbOuiauCYM7+4iV7bi0gkIb5GhY9wZAmi0zced5SVTQ6RU
 /B/ECFZR44fbT74Mf6A==
X-Proofpoint-GUID: OeXwyhteQKJlHLzITOTW_FLWu2bEknB4
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b38f1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=vSLPd4ArTQFHxS6BfacA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX4OQUE3yg0eDD
 G+3HA6ztYu+h+QdhXJiAJgx1ZQijBvQMmR9HBkOg3QGPvq4u6TsuGPpwD9yPbEfmYjsxoiN21uz
 DzzSOUAC1OtaHCfwHvbwlLNbPLM17mk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Note that this changes slighly the scope of prime.lock, ie. in the fail
path it would still be held when drm_gem_handle_delete() is called.  But
that seems ok.

Otherwise, drm_gem_handle_create_tail() dropping object_name_lock is a
bit awkward (here and for other callers).  Which is maybe a sign that
this should be sliced differently.  But that is a bit more of a
refactor.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 30b0c7a5f727..aed0b3cfdb63 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,20 +293,20 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
+	struct dma_buf *dma_buf __free(dma_buf) = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	dma_buf = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 
 	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
 			dma_buf, handle);
 	if (ret == 0)
-		goto out_put;
+		return ret;
 
 	/* never seen this one, need to import */
 	mutex_lock(&dev->object_name_lock);
@@ -328,18 +328,14 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 
 	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
 	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
 	if (ret)
-		goto out_put;
+		return ret;
 
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
 	if (ret)
 		goto fail;
 
-	dma_buf_put(dma_buf);
-
 	return 0;
 
 fail:
@@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 	 * to detach.. which seems ok..
 	 */
 	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
 	return ret;
 
 out_unlock:
 	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

