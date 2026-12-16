Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458844;
	b=YmBRnXpTy5x9Uk/QUVLu3aGMiD+KovlrH0awzROLc+8QsnXMbTN37cgqUfShKD6OEghb
	 dtNt78tx3irHfH3RwYocoiRw5YI6VAXVQN0TAAVDxMmzuP9rMsrgQ/HWobKNjVhWDc9BT
	 AvWz+MEha8bWYZIJHi7xnq0XdWdTFNWTbw/gwN9gVGavRCycuFD7alL/+Ewq2p7SMY01l
	 6pip1Rqb+Utn1o3XXRd9RDFPQpw4xw1kTb25LGolgjdunomTgxtDkaIi46mPBYkMTRnHv
	 idh9KFJhG/iH90ubXt5ukY/o3ZM4DDlL/mpgdWUNNgjmu/hGpcdQEU57soV69viovnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
	b=5MroGJ36RKEMCPNvoDNJH9AqXdVuX2+SctpXr+mSxH7JcBUA7iEgXxwY1pebS/1khJ2b
	 6Pz1tFEjBL1nqMa4zLjLFe0pgg2gnFNUN/Cexve2bYZBcjgL/lpzD2J8TMH0K+kCBoZLI
	 THR+6f5qW1LZ2XntsAOe2N9F0ei4SRJ1o6EEG5BSGCKkTRNXWgf180lQLMMX2zW6Hp3s0
	 zLU9rPkHR+1FAZcNuyyAx64VG36eH1sJk+1nqF+Zcxlf93M25Hvkop49cmz7K3NxeJxSO
	 P/djGqD9DYd7VYa+np9h6sG/o0DnF6kfU1OvVY6iVuKTlfPAbdMNSA+4kQi0FGZTbYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXSHQ7AA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWyfz5Vc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA9760A262C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA9760A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXSHQ7AA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWyfz5Vc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK70xa2040120
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
	8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=CXSHQ7AA5KG4ssNIYBQ9Jssb0cE
	ronjSJwpfjdwcJjbLerz4sZWYH7kTkNuSFuUNf0Tm2DM8028AkwKo5C7tam7VWeH
	Vrltk0E+GaDUGRqzKyPK40SyenHU0eukUmAIoQpyWUBDUx4eGseOXsLJP2teVL87
	3q3NEDCPI4hy/CF/g6K5dooFxAvzz5V8J6bCULh7K4aYFQLzs0WOeQ33URBh+NcK
	ocFXHz1onSkTFJ9virhtnSd9f2swOVEa3xdbo77MpwigNkSsQUtJ7Krw3JhnQjU/
	vW4WuO9YNOS+7ot0VgY8X5XbVgf1m7gw+MUsTDhWnUPGlaPTki+O4qEMEvg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c8u8d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:22 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so1343745ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458841; x=1798063641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=JWyfz5Vc36rJk6V7IyM3Wo6s14DBcNgTS2nsh7iuKzCqmunVfl/qdUuB+N6d0dvZxw
         kkgLfSAqT9i+4ym/zI0/0RNE7SOgdHXdgKfSufcS6ZcYvFBbW2zkH0Jk6TLlE+5uKxrU
         0VUvRh8le8bdvgMiNWiQ8dZVSNGHZqCEhpBJ59rA7cQGN4/FFrOqKY+XaoqTgqN0kP2q
         8s+D4AYRSwYvqh3XZdQr7ElaB4ryr15DPAkgejNMRFtTrgj6t0fD+eGwzKQWo+glYxpl
         fLsf2YqwD0a+65/BETJhl5C1VGiVUVdUzC0YTJgOMB4T7UtnKH3xUNbVyBEBOYU4u2eR
         4XSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458841; x=1798063641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=BzFnwS9ZqvuJhYv/CR31nDEQbqao1R7RUDHhCGksQXaBnUDvOu8CnwUU5Vk7tBpIlU
         CUxUhob4t0I9dSJasXFQ61mP5ncfSVcaG1m8ImYAK88f1ROdA/wMUuUKPKXd7xQjY2nK
         qqloFB2+Na041lv8DSaXf0rzcqPjstcl/bkPizqGsthFQABplYlxUinQaCqhNIURNn4A
         j2we/eLJKrGF9wNS4ElV/7qMas7tjsQGV8gT5UvD3usr3mCpb5DYpcVr3tdyiW1iIRbt
         +vM4kpXuBfLw/pxfEegBMA8tYPS/WRGdE2Se8hmY27s9VQRq+OLHbqfi7jp7gvW3za2r
         0LOw==
X-Forwarded-Encrypted: i=1; AL+hErFhSLNByJYB57G0KXIe4Vrned+ybnqHlR7pwnsMGQUO+ltrt18AmuYY3mEdFb81ke+26zRCfY9ZxJI6maju@vger.kernel.org
X-Gm-Message-State: AB4q+uGDbOOmOs/1ArjptJEZzBHmq1y/3oksmZYOeGW6cWZKd3i6yRdN
	Y2/vaztAI+N3QLUzRnVbYUqijM/uYbXIHSaAQWUmJznw/wW7Eb1KT86ipGI9sv0cx4IIKaktrJ0
	CIIZE91H5IX1gi0GoT5s/OsOibDBUY2yNPWufXXo49IbkrfH6tAwaQG4ILNYRDZ84U6SU
X-Gm-Gg: AZFdTZd0R07LLc2pMEUY7S8kq/6bqvUoXtxc4SJLLMtD73DN8vObVJD1DuyIzxBMQCn
	Tx6OEPOZNTYivmiGzrRl46rsp3ZU9mtVTcsC/r58T4LJun3OW+9rAFHoNHGHMCH+wLh45dqZ6ys
	wc+lnsFCHgE0oZPDvPFRgP+UB2SDcusouynipbeh12mQMo5xvbEx/gWNcb3Soi9G4iq3NfFI6MY
	bzcn5qDbGUGUx9XTAHDO9EP+AkfgOmv0jDz9MdrARdnSvhuyPNJjdFp5WkbStw7zvsh9r1MgFUW
	H/OiYPjfKscEnafQv0nQaN9pEHVuDhgXhD3LTed6xWaPTSvgu0zv6p/5xJh2qhXdJcPxOB5I9LM
	hsqUXpuMjgnQMschNaJ2eXffvGaycUkPQS58yZg2L84n214c3j205Q/ySI6fMYhCjtEwbTFYvQg
	h1VTguW+HCRs+ezAOcSwnPl2PPExSgOQskIxBibT/4hcVhtoBmFSHKy5Z4TA9stJu37R8JnfM=
X-Received: by 2002:a17:903:1905:b0:2f4:98f6:1e69 with SMTP id d9443c01a7336-2f521263cdcmr38070405ad.37.1797458841277;
        Wed, 16 Dec 2026 14:07:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f4:98f6:1e69 with SMTP id d9443c01a7336-2f521263cdcmr38070175ad.37.1797458840801;
        Wed, 16 Dec 2026 14:07:20 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm18909555ad.25.2026.12.16.14.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:20 -0800 (PST)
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
Subject: [PATCH v5 4/7] drm/client: Use cleanup helpers
Date: Wed, 16 Dec 2026 14:06:54 -0800
Message-ID: <20261216220702.836602-5-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: n2GRE11UKkD6X58gljDzjxeAx5Ds1n07
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b230b9a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXxescMwNtUTz7
 4PSllReKLB7164rxkVcepJiN57JuyOcUMjP/MLQ2QZHQM4cA7Gi9r5Gh34KbwnWls0An6sK8ADy
 qswCh41kiSt9OoJDnFLRm3InBR9lA44=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXyXp/PYHjoa6+
 VHlR97D8g375rNaP7Kozw50GSsgiht9IdxPV6xFmE5/xUxBmZwqjpgDXq9yc/By8Lk4XZPHLWFS
 fMXiLL2JuaEYbUGhMePwuWKo/cH7FIskMdpnZO6V+mmZLQ+BWD1E16Sx7e1cQAOgWWQZ7jzxtfH
 yYUsBxs98dF758rtxzZPGYiIL/Ze++ye3ffcPR415pHREUrXs5RnSoMby/Ln1xy634lHm5qQRBF
 SSIbB+VfNYiWcYRN9ig+1uz/saKnPKH84gDTsRg6QRKDYlSP8SeDIb19mh5kKA5LXLVatI0Xcg3
 dRYf8SLhUF0QTChyICVa4cDYU8iSblNMeuTyVp99nSParvoGkbgREx2Yc7ZCC2UHIWTFq+BFmdQ
 Y345OBe1sMKcsX4Bbrwr/3RMnw8hc2NSX8KlvNViX4s6t2G1DbhKwNyCx4ZMzydQ2WUXfiU3oUZ
 7KeHbHPYqvgUkXBwBPQ==
X-Proofpoint-ORIG-GUID: n2GRE11UKkD6X58gljDzjxeAx5Ds1n07
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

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

