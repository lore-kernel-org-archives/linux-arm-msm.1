Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530411;
	b=fNOTs/+1+mitZM1pliyzfomC/9XXrUjjAQw+nJetnMeoZI4ztwFvVG52bP9Ar2NiWjYH
	 QfOb+nmuwOEBkXo0hZYZb5gIu7GRiVIZNmg4Z3ABp8nquie1x07KcFBK/b27kv/OGY7Qa
	 +ew3JKoBzGIbbyd9MH+qX/EIOfqDYZyqtkBbkh+FIpse11BDffjdm8r19QGXackZNrXz3
	 wY2bUMijMdE7ZpO5KK/Cp1EQYlb3wVqoRz9W9q9qzJ7aWRkiDSs0xt6Mn+fWr5O5DvDcu
	 zZW5vzyipHqQvvqSN7DAPY+Sv0GFx+ezazkWqV9lXAKMETCkFkWUFUld/e350qb7IGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530411;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
	b=Gi9CjTqfU/3GyGv3r4909i7tBEt0je4PoeMcuNqjvfqURwvYoCtE3XbguF8AUjFGxQPa
	 ZHRnWx2+IVWyYdNME2OJBtrFCi16mRIHx++SXKEkcmtlmQxUn7y+9HrG4W+FVT6r2D2sA
	 H4arGqWdvEzRUe1nH8uAaz4sgOvQZR9SfKKSbqQ46ew+ctKVWCKP1/zartY+l+L8RPf35
	 pCtsOeQSyPxOcx0VBnXa5W0URBVgQ3Xa5jcUvnaZNLvv1bWysXppsaIchOoPJUbnYT8b0
	 q9rbgOzX1UrMKXOsKGojVO/Sc8tXGeAluEEt6zmPmF/Ywy/l6aCYD69mVcdHi+lj2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/drUADK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Acgsl3ir;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14FD606A699
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14FD606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/drUADK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Acgsl3ir
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8cTQ045712
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
	NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=n/drUADKWWv3CRNNohUSmUMT6dg
	xB3DucggDfEqIA5XDJzbkd//6WBAv3oXraT4lGgHXqMVvpcdjsz3C8SF8onZq1/S
	ZLxAnFmGnwLWfSI3Kw1z+DpW96PgWlh/7MXUHsGRP8cg59n9R2sUR03x35AI+Bil
	MTj84ueeZ61MSbN19KQEZMiQN5u4i3h2/Jn2x8lCD95GjpbWYZZIEwrSd+uX/k8I
	etbVwDcE5iuZwJGp0qSpJEP0gMVL8X5IAdZVSMxQTKitPDyQ5kOwbDyHZnGZvrLX
	GPpOCox48tz3zGkmcK+4cvuWR4dixDCC8r9jbulWePNEyw/tRUEDTTlXAgw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgke5u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b966ac19f5so939744a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530409; x=1798135209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=Acgsl3iry5YtWqw/MUAzRCLoyGls964TBACZRyliiz+/IexRwPV/2zE0H9oFXUsoT/
         LVpADc9jyf876XjX5XSTMJvd4ch6EzsVaCanGuzaGRruM6uyOy0JeuyD239CV4p5Ep9M
         B2LJ7IjpnhuTB1MLViV4EaMvRkqSK3nT9zrk2vP/FCM0Jw80GhgYgUKfchmCJMq7DcYF
         WnVnjDq+S7gVCZkbcWnFkZKFnp3t4qJh11T8lmXXyhMgS0I5K3uOC6VGac4NtzxpUXWe
         hnAsAQ8Hs/CtzJNqW+itpAaVcRNVqStRDe+OtFA3AtJ/cL0vQnS5LoJpwYHKKxhBjgWc
         N0tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530409; x=1798135209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=eX/KlSEk5lAFuidzYe1ZPfGTnqfA4wH7T/F8acumhLGShj18xgH+fhpOiSKeHRUzIZ
         R02CUtXo41Fj/pyB4QSTS7MziZeQybNoNjQr3wGq/+jB0zc0JtrDWQK+Qds2pCejfxLp
         nG547aJD++bLLM+x7V6E4q7nkEUxXq1Yo3zNQEN60mu5lX7F1jlNjw9mG/qbwjRkQABP
         /yrnFKtDG56kkEbSeISPTb8vkQ76ca8RyjfC7s3nu+8Z+QpIRmnNWEtUWhCDrwfAmLNb
         ShwV2JBaJ0NS8ATSWo2DLIbDtN44qEvtDOPPhtfPEIvKs3iwiSpfTZRwbACbmTsSMDot
         zUSw==
X-Forwarded-Encrypted: i=1; AL+hErEvHncbFsbiydiSHgdkCT9z7i9BH4Qc3TUgkURIZPw6bobyj98Nlb9plPcLU+hHQJtAmPPxnJUW9ncxFI34@vger.kernel.org
X-Gm-Message-State: AB4q+uGIKJRK/2ghc89I+B1cXpaSdIF2YNaKsJ5Bl8muuQ0PwkRkBZuO
	pDFgrNhrJutgmB4IHzWPldjy5M+ZwOxnjhjoViELsHsfIn7F6ltq9XEhOucrs2cE1cpivY+zTHf
	17jaYkqOk5of+y0cC3RFYUMPC797hPcTT/nFhysGOq0Sa5hugAR8Yfq2CDX3MQ379NCet
X-Gm-Gg: AZFdTZf45XSUGHeaKS54P5/O0PuuWyMEzpVMgzeWnMMvBHanuJih3O0J14s5KqHveHS
	YAn2g/fpH2NgoOJcgXZtHW9hGupOy/KEM+/g8ZeQxpf1oSbd6kcHFADXNtIUS42ykirDBxovWaz
	P8yShPNeMhVTKJI+2Sm4rBvl7H63uiBBJtQoojYdM4V7PgXtZXFr10VU2LjI+tb2K9X/YjbeLDv
	amFzDAoHO69WSbrsvTC0n1b4Z5tdOw2T28rA0eEh1LoOL66gXwDZX+3XKid+QqaAW81SNdhEY5P
	xAlwgBM81ev/XDATibQyGRhF4lggboIEcSsH7drqHyXeJwKZVob28Vwp8VQlgDL4tpVyVDTy+E0
	exuru+54aujg8sCsoiaHqP7Jhl2Wa7qUq5mGPxv8t3eZswPhfIbkcFqSNysnpIYCAq96uEm/oNx
	7Cs6q0+0+SMP5hOfgyNtSuORRadjfgmfW6MaZjRzsGAHri0AAIYsaLUwyeFlxgp72l9zzfhJ+j
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr1422280a91.28.1797530408577;
        Thu, 17 Dec 2026 10:00:08 -0800 (PST)
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr1422244a91.28.1797530407861;
        Thu, 17 Dec 2026 10:00:07 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96ac2119fsm6026431a91.7.2026.12.17.10.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:07 -0800 (PST)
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
Subject: [PATCH v6 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Thu, 17 Dec 2026 09:59:51 -0800
Message-ID: <20261217175957.31567-6-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: bZL3QCSqtTYGASGlY-lugcSnMI2p_dGn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX6tXqOnCmKBGU
 zOy9K+RLzQNmJysRrbkG7uKmfURkbxkvLlYuibAIrwPQUSbbjdj6wqm+EZuKLIhNa7ikIwCw4Yt
 yX9hGkb5Ihlo7vH0OEic/p63LqeYVV2Jsfl3OdY/rQKB3f68yd4j1z5TJ7q09IBKvIB55TY6T35
 ks8smIq2WitLYFfAU27izRogtCErx+hmDR63uL6b8th215IociBwmaquB4cvYqYbAUqKuKi4R7M
 p4wo5xyGM8sMFJBgTgMh9tZ+oxuZ9DPvC5qB8BgCGLI0Cm3ZtRW+Hen55Jw/6stVLGGldGI6r5Q
 gC4jdPIfsw3VdKmZN4lyaWf+Vi52AcTYPbAponHKbBVUIewLSPx/CLpzGtK/Cj0JvnBTeGXidfz
 PluonZu/DruUqOrkuA9p7OpyPwn9nkVyLy+BXOUf8+gU4IcFXIlaxS8plTnhXORF6uC6kxnZTPv
 Pdeouxv4aYTNrc7RXvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXzQlx0wL3ydhm
 xREgGPdVAzsjenFMDTVmP/7Iv1fG2HEA0TiTYNS5A/fCtMG2aypWwBNfCMYRkj8LqX6BsOdXSM5
 Ea86jmQY1KRQ/hv764O8VUVfF4f/zqM=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242329 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: bZL3QCSqtTYGASGlY-lugcSnMI2p_dGn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..c1b7b0621807 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,6 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
 	int ret;
 
 	/* Add the fake offset */
@@ -780,12 +778,10 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 		return 0;
 	}
 
-	priv = kzalloc_obj(*priv);
-	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	struct drm_file *priv __free(kfree) = kzalloc_obj(*priv);
+	struct file *fil __free(kfree) = kzalloc_obj(*fil);
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +789,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	ret = drm_vma_node_allow(&obj->vma_node, priv);
 	if (ret)
-		goto out;
+		return ret;
 
 	ret = obj->dev->driver->fops->mmap(fil, vma);
 
 	drm_vma_node_revoke(&obj->vma_node, priv);
-out:
-	kfree(priv);
-	kfree(fil);
 
 	return ret;
 }
-- 
2.56.1

