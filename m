Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279362;
	b=OCmauD12m6+7GEhYtERN3zDG5+j5kyRPh9O6Ybi2JeMrSaoGIVuxx/ALEgXDB0kWTYmL
	 jfjdxNqrgLfnvTyJQch3ZByw532dXIFrPOHOSpH/FJj6MRRpLNmWg9JWYZUW9w44A1K4v
	 miqz8L1qpzJbvQqZSvsqx02yhub99w/lfvJ6bA7QxrGrvL7vup4WdXtd7jYDPjRghZPJT
	 oAvauERBA/TBfWOJ+i2V+JS+Iy7iYINK/6snpWgevCfgZ6A8oaHHfPGZ9oBOGma4s8IYj
	 45eqba04aFrCxCUnS++s2KOj5X50O9G9puUuKhQX5RsDrt9Vkzwn5g1bO5sML6Wa9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
	b=IY++9t3mbU/RbJbgdhtmYrgl29uMdq+wVsA6BXz+dqB4ishsNykYENiCIxOn62rY5rQ4
	 nmW6Sxta5MKAgTqmIrmimAmjMq6YC0b/J0/v9OkzdHJ5c110vq/woqrt3z98M5aCw5mBg
	 Dn0KzfWXSxREzUSteCRJak92qby/c9CSZMrsDDQEapM8UyTveJl22zrcOSmyfJCLHkVrc
	 ZLjPkNCF7l1HmnN3JP7NUnMAuzTSI0rcDbKcsNd6vLjaBOJfg5KkIiyYpKQMms7PQd5Fu
	 Gd6KS+el8wnokBA5jY3PP/Srr2aK+ZpF0HcZ7/uLpw/bvtFImbQEw8jT+FlzQ+hWLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q22YqObX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANlNBvUL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A597606A321
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A597606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q22YqObX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANlNBvUL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9Jh23194110
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
	8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=Q22YqObXYYCHeST+W4Kk0CXI/zb
	t+XVRUzP4cUIZ9y+/gjA2xVRneJZDzuG2gJEHWSDe8vhJkIvJgJ7s3zxZ3GOrSWE
	5w5EeVQRkfIsgtAy99e5kOuXJKirRMGSnlmgCNYDB/kcqSbXzL8U1z8MANj0G+QR
	GA7Zg7c3zX5AUWP1EJKiiP3KTyyXyZP0jKvCVQkJmwTLFTcuzaA59gtt4myYhYSo
	Veza8j4/+gI886YWX/dX+9BiZZCfjlghLPQfBuMdws/XVgnP0SqHfnXMnG/+Dqeo
	2F5lfE4Ozr28DJGGXauhs36rlahcjilfV9c8wMBNNnfZL/IiabimbfWTKqg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw2xuh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso749364a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279361; x=1797884161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=ANlNBvULkPtI46iVluYDAPRTCCq3zjaUwvx3in1CC/K2wP8WE2zeWmr5LR5VKtwCdo
         a8KT5cxrXj2lls9q/loXGEYF5WQHde1JBi8045x7qiPtMz6V1kwJLyfOIYnxhvyf7jPT
         Zw8ceuUsXzyRdH6n4cVPFHa2dwBraJ5B1tJZ4XaoUZQJsYDDRC+Th5anYCC6cxL5qjlI
         WoyJ0xTJEKlF2zo2NK5umxGeJHtwZ5i1P/9uU+2ZxoX73OaxBnad+VP3A3zYyFpZblVm
         RDFnv2oB3eo3lpr+3slltYA9RNq/k/h7iNMkP+7AJMXQYqKtsF3pMGUwiSVmf7NYkfMq
         MQVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279361; x=1797884161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=PqrWJJR6ocgYlS0tZcg10SQaMGYlb5xDTdOVGase7CTBf++A2pYSqRqo/a/lS3Jtsb
         i1frUzPaRYxLZ5WEFU2vaxPd7YypqsTH+V9/Z7cnDPVEabfaOeHsMk9U46kFIkndtpPh
         cCYVyljT6OUg3ybYOqfjgrWRMS/VvjK/gmdHwNQLGNoIKQRypGxKTU+BaE84tQVXL5ur
         Crn63qeaaS1k8P1SBOl+zTnjSI+NK9ydbTztNzFbC8hOutmhkSnowN+C4dUetMLwiW9j
         +13cMKvZB/P8LXR5a1dFgbPYeFjBrcGG2kBqrzQ+Nz2HfjhPSQxJTFtixJPv0y4EvJ6J
         ajjw==
X-Forwarded-Encrypted: i=1; AL+hErEcr1ISwuxFZ4BBo1tr2Djihaf/p9BHpMi6JbdKyDqcHwYrY+I8klbNi0y8srnrbMwB8dTuUDXftDu2W4+f@vger.kernel.org
X-Gm-Message-State: AB4q+uGLimF08y3MDK62Rybw9giRKBjUdUBs4nKLbMJj0un3Z3+5ZkAA
	vBVNb0IOKMEhlR9l/mfH1r/bHDXpCtCsfoWG0FkFpBlwc6nXprV3sTKiMFMc90LYt+kna4H6RS5
	9vfnDhLyyuLRPGtxAuhTeQHPc5RIKdPoKFM5xxydRgpWCs1LUzuDeqOZus1+V3R8HI7Cl
X-Gm-Gg: AZFdTZctFw8KD63mkQ8cumyy50HIejDLCH1ya5Mp1ECi6paLHz+g6TtjGXtGH3qEvx0
	/7rHCMPkcdelPB5x26lHoEthA4BDG/mss1vsZSeLNnYeQas3MB20xStWj6FJaaUBQWSVlTmj2M7
	rhrtUTWBnkt1OsqXrG4ylBmNCrWFNJUpRkJXBOUWs6oKqZlpq5Gp9tF8XxJmj42vwOY5pd8K58c
	KsErJdxOyUjN42dtArWG6R7aydqafFLyDw43taeNYJz5fYPzRCSsLZ3+Xv3nlk8v00NNgA+TnEZ
	CE3XKbmIIUG/2groNOU6hNEuhJ2S/iU8jzBG/uJHIPNeXcWI0HugYRJDevHfB//7Nbc+gJ+3dvK
	zm5OqAZ7eXm0KbGWTkFZ0ZsBXAPRtzw28RKArZRKnzm5tGOSpzfO4SmTJ9PeOGt9kisFfBVrNgb
	OFWP5uBq88c5tNhLevtxAveVMLy5SN+owE6Cf5IbaQNH5W1sfxqNmZpGddMNnX1A==
X-Received: by 2002:a17:90b:3f44:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b931b14ef2mr45001a91.29.1797279361014;
        Mon, 14 Dec 2026 12:16:01 -0800 (PST)
X-Received: by 2002:a17:90b:3f44:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b931b14ef2mr44978a91.29.1797279360524;
        Mon, 14 Dec 2026 12:16:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5582a5sm1442335a91.2.2026.12.14.12.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:16:00 -0800 (PST)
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
Subject: [PATCH v4 4/7] drm/client: Use cleanup helpers
Date: Mon, 14 Dec 2026 12:15:39 -0800
Message-ID: <20261214201546.1569466-5-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: l33BY-44YxPjB6PEJWFBaTp_95dcXoUZ
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b204e81 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: l33BY-44YxPjB6PEJWFBaTp_95dcXoUZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX6HjkC0sRvgwG
 Do+PMcFwo76NdQpxa7tOa26DDqluYFO+3vQFsxoGgLAUyhrd+3uVMff0HALGPL7rGBcRUOd5m3T
 83m9iulRmD+Kyc98EkrZBdjtAApxf61dJHQ8J0YP7gDvZLxQEfjKJs/2m3GX6QIgt/uuJK1bs/d
 APn1+wHXMmn9JsYG08vmWug0+pR0s0ycH1AHajZl6uUng54f+nu3Ifey+oZCSeqYSKUYZQHyclg
 2HrP97qvR99R2QcSJLKoZ9h7ub+Otqqw40NvZ/cO7QFhhsKnNE58gunX+IsM0UW+eKOqy+1pE7/
 g2IiddZQD+TF9FR1qz1SrB9rbAk/GOqCJlm6oo1NKTd1JdEMRWD/UoX3wPRNSY9Tf0Swd7gLChS
 +VoTqQJVD64omzJ3gLeQXnjLuw+EQjH9ogXe7bX8LBgPPoaSYmSTvw7oC7XCYV8FtLo4ufNKmGD
 78eBUFw4RNy+pebCBjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXzU30gouuC/0N
 3rILYPLMK+r37Ic7XqxWOh0+mrTwU1SFeciAHVYnB2K8PQBE/g6IlOLdxOB2rCef0k+Y5jnPnNh
 TxBVbM7XQopH7j+WIwVCYDigaWpH3Ds=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

Use cleanup helpers to simplify the error paths in
drm_client_buffer_create()

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_client.c | 31 ++++++++++---------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/drm_client.c b/drivers/gpu/drm/drm_client.c
index 46c465bce98c..8309de0b5182 100644
--- a/drivers/gpu/drm/drm_client.c
+++ b/drivers/gpu/drm/drm_client.c
@@ -220,31 +220,28 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 		},
 	};
 	struct drm_device *dev = client->dev;
-	struct drm_client_buffer *buffer;
-	struct drm_gem_object *obj;
 	struct drm_framebuffer *fb;
 	int ret;
 
-	buffer = kzalloc_obj(*buffer);
+	struct drm_client_buffer *buffer __free(kfree) = kzalloc_obj(*buffer);
 	if (!buffer)
 		return ERR_PTR(-ENOMEM);
 
 	buffer->client = client;
 
-	obj = drm_gem_object_lookup(client->file, handle);
-	if (!obj)  {
-		ret = -ENOENT;
-		goto err_delete;
-	}
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(client->file, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	ret = drm_mode_addfb2(dev, &fb_req, client->file);
 	if (ret)
-		goto err_drm_gem_object_put;
+		return ERR_PTR(ret);
 
 	fb = drm_framebuffer_lookup(dev, client->file, fb_req.fb_id);
 	if (drm_WARN_ON(dev, !fb)) {
-		ret = -ENOENT;
-		goto err_drm_mode_rmfb;
+		drm_mode_rmfb(dev, fb_req.fb_id, client->file);
+		return ERR_PTR(-ENOENT);
 	}
 
 	/* drop the reference we picked up in framebuffer lookup */
@@ -252,18 +249,10 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 
 	strscpy(fb->comm, client->name, TASK_COMM_LEN);
 
-	buffer->gem = obj;
+	buffer->gem = no_free_ptr(obj);
 	buffer->fb = fb;
 
-	return buffer;
-
-err_drm_mode_rmfb:
-	drm_mode_rmfb(dev, fb_req.fb_id, client->file);
-err_drm_gem_object_put:
-	drm_gem_object_put(obj);
-err_delete:
-	kfree(buffer);
-	return ERR_PTR(ret);
+	return no_free_ptr(buffer);
 }
 EXPORT_SYMBOL(drm_client_buffer_create);
 
-- 
2.56.1

