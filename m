Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530409;
	b=lEmxPsqJUTM6lpuxDqdY9NBrXjzvL/vZVET9XJaAoEUdKm76r1S5/51/az+1pF85DN2/
	 xfsL7yAtCwD3rC8m3ocE+w1VLiZWRaPB3//NHLViOwYVhR3n2sSIVDwAzWOT1N5DX9Gri
	 GALp4S+2/qIVl5mEGxtzjYyHitkk9aZ/e5fBLO/2Kk6A4gKa9xgBbjYVXPwRc3e7khSCG
	 Y1GOJBl5rznI0bj9Vp+oxkYT/23yzNqQsBn95KOfdeEhH+HhHH/LjIEeRF0BZ+7Q4l61b
	 8OoJoMbarAo4fcRqBke9xm3gcuwcf+2RSc7GXwWyO+qzS4+0uLwAlqcQGRBCMbnZsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
	b=l9/NW6bRIiRvf1CHeCuuxkAQMAKD2Lh9zfxBqogoSq18oBK3fU7rg+gPfUlwEGArVSnn
	 khwIfMDVUNTrU/APnly5fL/mJR7/vTWFykLjOtGZY6H75G5HCHp4Ulc18WeNtfKfew0eV
	 d0Q0OizTA3JEYV5xE2A7ZOX9fwJsoYXPEhQlGcfUFyRAA+gfAnHsz9jCBFPLQhKwRgE2c
	 YYHtZo/b2rfycQua4O96gl/kZLFevZdvRY7NcWxMS1xrsn7NJg4LkWBz2gtkuAT2gHpFu
	 nW3s0FUn8JR849Uef95i3yduGWfxIv1MguHooHbA2uRGP3jZ60Vh3b//Wv/wBEJ0vog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvF5Ds1a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMinDVL7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D8F606A6A5
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D8F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvF5Ds1a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMinDVL7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8c6D2714000
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
	8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=QvF5Ds1aD2FKRz+1996pCKfmS+4
	W8MT0eQJ1etXOB2UHUhHFz4DNS9WTg4rzrUTEC/O2hklr6x/rIw5gtIajsecrNlM
	1tDCqwblK57+RxOl90lNkP+/u5ZooarcUarCtjMZy88yBPNPGQuEer4cB2mQ7KAO
	XzWM9XBemBp8ixz2rW5Wh5EG9P9Cw4dV+pw7pC8fhwisDMaCmYpOfDCiap9Ureyb
	24bZ463zB/85b9f0yzJVh0Fi/xHFLv0c5JNk01lJCHku1gTd021ZiKbTT/J9QsR8
	/vTNylczwpZfY9wqBQupE+/B+o8NlUxR57N+jMxMy9fTtx0cG+ixqPGrZ2g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtxy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:07 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8eab13d75efso612116b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530407; x=1798135207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=CMinDVL7WqVlmJqITs6wgNSUOdPF68kzhw5KwCZkl0hhI+DVONMh6ng06s7hdqBa79
         Ti/mObcf5waEHk1/xqrTQRUpaiA40MxRfzdUXONItYdwxGSKyHM89y+K3IQ9y/Ly3b6p
         ed9Ax5YjzW7KaZXDSCbPmDs91pgSmGNx5cQKnNGg42aKMhhMm1IYS18VhAheFDo5dLbZ
         bHa0SaUDpSM7Qhv78aZrqJ9MFxIYi+36gq443O2D9WhrqbH2f7qu1wPaoGDWd9TLkmTA
         1qOlb9uSfXlLp9c064E4Pu0irI2zbE5F0Jm6qJ3S29U27/xyBJpDfl8fYHGIdNN4AcCG
         qo+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530407; x=1798135207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=bzF1mLtH7Q0zG16Qh3Y6O1yjCtG+TQ5UYiqG+uEF3VOLp2aKjRf5VDZtZsYG6u5TH9
         QAqXUKL6sTiWpkIOcrlmXfij4bTnkenW8X7T3mkEH9DZFQ5CHOohhmf7/hS86lJOm8iP
         5gy8xoUn42IczFErBDVlN2lsR+GF0UxR/C8j5JuSg8VRfkZnFusL7+LQHWwy3aYbMMJk
         VnPp5PQrldYyNyfgPG/slQ8V8wHF803dFQSJW0pGozIEnDFHtuGbwILJcimh0I+/+TyY
         UIhezteeHxuWd/LZ1T3QJ3AytkRDJs344ZZve28ti5IHYgoum3YCBL4DkukDIOc4YAcV
         DNOA==
X-Forwarded-Encrypted: i=1; AL+hErGt8mNQJ6tYQTkF2VQVNeEmJyES/ryRvVwsw8tITIHXJbyPYYL9yhy/cbSGXaxEGHahbX+ONd0PHLbLTk6x@vger.kernel.org
X-Gm-Message-State: AB4q+uE3d8Y7rKMwWpAp1CJW6GgKXOLHy6hhVKnV6H5AajOqR1ckrHKv
	X/iFE+PwreiD8oi/8kuvmYzQ/COgWefWKCl8dsE15anu8tvC8PXn9KKLHrSKOyl0NcCI0TXQiKy
	OrgteYKqm74zOmH8cw9jElD0Ak4VX9YNq3o2xlQ7JKK+Dg/RpJ+ADXcAOpJSZ1gVoZluc
X-Gm-Gg: AZFdTZcFaW354rmQe0fGkzsUE4GgohO9BvVzLzu9lZj1b/ysxuEUTaUd46SHaOlDJjI
	nMYgowgIXy0ZGx+r6xWnPJ6guVOoCqKhvysS/jOuz1kJGrE0zFFudkOdhKeATJDqt1uUdT322wp
	Hv9Dbz+fFQKm59mZbZx7TKt3tA1hgOdO789q9Z5H1MkMeEM4n6O26vx659IUDuIJUnZfsJjccyi
	pdyoc8VZyO8v4rzJBFTFN1hKS9UCNvri6OSy2duNQxUm8ORN5EHTIvnnXXjLaC9ZMLy8ggtINCS
	73cGG8T5BcOnumWktD6xMbGziMeaIdQvxbovrC89uX7eJsbuwP5uMIREzlz4JGu3zc5Wrv/563h
	2nZDhK2nuWLtrwHSb3JtHL28qK6Uycf06VkAkCUwSbol8gCDUORkd7xWiAWmb6M4dghr0n9mvaa
	vXme1eRwsmcT/D5aX3v0LaJwmXMYAeHIoVSJmYOpVNQXl9RjYEyiDdqu+sBJISq+fn//246kqU
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b96fe5ea41mr2300774a91.12.1797530406858;
        Thu, 17 Dec 2026 10:00:06 -0800 (PST)
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b96fe5ea41mr2300721a91.12.1797530406157;
        Thu, 17 Dec 2026 10:00:06 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm8691149b3a.34.2026.12.17.10.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:05 -0800 (PST)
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
Subject: [PATCH v6 4/7] drm/client: Use cleanup helpers
Date: Thu, 17 Dec 2026 09:59:50 -0800
Message-ID: <20261217175957.31567-5-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242327 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: xjbLVHYI-JmTFLO-zxoGb6Bnx0xc-XyE
X-Proofpoint-GUID: xjbLVHYI-JmTFLO-zxoGb6Bnx0xc-XyE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX9y0ofIiN/H9f
 rQnUIkULCEc5yMykkE497TV1n4dTt79WyHYNJYmXseyHMI1Ds+XAGF3j1iqjorYjF/lKn+louqP
 6gkFs1i/h19h6RD1IDgBqBusS789eiGCbropsBUYrXNKB7PZZpMUovPcNLTQrjHlUuXjYyeGmKZ
 7xCtZDn7nFQaZcigh5e4xK0rScys932eoXURfPyjt2dRGLlaUQ+dDLyBShleJI9qxxYqVP++RLN
 hJsTxRlFTrmtv8B9uldP3qj3F0TYpr7zeDLxUx+mzITRnaOKbWo9c5Abw3U4uTzmV8JwXpoKA0b
 b5OTL3VIq/Lql3yJmoWbyHlEs36QHetYBPNVW/d91+sPcypR4RDlja8uLusthgj1eLCZHeSqY9w
 7DyVDoARnfEjulALeDakE5wNzs7ONsHvsQ7ddDuTkvbKrX6HsuJ6bEJ12RkHM5wijWrSggvN6Yf
 DJZPzKRQ596bMZ6ZY/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX/n+Qi4Y3x2KN
 4+u+gbleJ8lxSb2E6kHE6NAcgepdGDNr0UWwmUkx97fs2Bf48xIZv23pRShCrt69dbmb21Ys2Of
 kmnnYMFODyouADgAH1lVpYhUeBm0yHQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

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

