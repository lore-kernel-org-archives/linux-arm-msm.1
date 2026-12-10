Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946160;
	b=VOFUBuwtscYP37tJatXxAGPU2i+mVKuH3qn1d7Gc9Zap7RhRtIuSTYE0AvQEJcftSCuw
	 MhnNVgKuWsydWd74csxvF314H/00iOF4pwFlcBNtSXORbaEi4/32U3e2uWCPl/ht+qJf5
	 sdYwy8OftfEqD/xoj5t1wgBO11DgQ7hBLZ8j68Y7ta9gDNViXKvG3WU8qjreOxkQ1XrHP
	 dn73Gql0mgaOYWsp4xqJyYSq1mbWX9sKoPcE928FULN51398MOfrbh3pkyXdCcBJUiaDe
	 a8O7jjuUzkN8jYc6ThR8aYbyJZB6XD1EHltmD3jEKWSDXfNv/8l2yib8VXkDYOvWfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
	b=1kpvMe7eN0Ju9UTfC/rKFfve3CRbfIwXEyx8pBjdfUSv/YS+z/vlN0P9t8M9sC2pzR4y
	 6UOCxjBBtmMEU492bpO9l4eRJJJzhL9QEUvJ3Y5XhpNTRTCJDgDtWsxMq/tCd0Fki90qe
	 2f+IECffJMbKzrxr4atgIxuBZg3W5j3XBj79EnLU3JJWOgg8pQoYeKM/FhqiamPtoEQTd
	 39PoV+Nh4bEinjbwhpX8TD1S607ZD2rXl0gbquCxkaTeBArnK/boDJn7VsU1uGryvKDzc
	 JyBdALGJ9ATA+6BNQnyR3BHTE7p3uxuK20JnJl0DK3+K0pKLl3xKRY3HnhqNTuFsuHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1MJbic5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hrl2/BUZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2B6606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2B6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1MJbic5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hrl2/BUZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIhR831715471
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=U2csJc+Me8v
	DoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=; b=K1MJbic5J/zguSzHv3cI9+nJ/C4
	NTNw7bL8zzZKmLBJf3XN1Y6F8V/38hOKq7rNx32/mEsPVxTDfqLfcdywfo/bE+aN
	H4hwE7eSWIp5ZwGAoATgBCDRcQe41WMSKW8B7jrLdLb4yNifSjRcsb4GAZeVIfcu
	rPlrxfxIeEk7ljmaUAn+B1JeYmpfFa7K33H8ZLKdANFBoc+JsTA0CBcuOh8vxNzb
	gwuq//HAj/bO8m6VyVeeM/cSetDqgtVbWTQEKEfP9q0+O3+w1VgalhL3k1y3OenZ
	IlOVgWyHUGeN875OfxadqMN02yJM093eeuda50bqCk2479vabMkkfJkkQwA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdarh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:38 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso65309b3a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946158; x=1797550958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
        b=Hrl2/BUZELK1SxJCcf1GCXcRkZLgdcl3hOV6BsiEM7iey88lyoZMejuVEKZfogMEhA
         u9bH5NvqH+4yB3o0DL0EiBZGqrycFzKkrFYlSBpH0tXvAdI8+sg0WD66WZ9FkCKbzvbB
         LJJ6aOWsQOcvsXSGkcNkHLb5ytvqw68x9dIBSerubd08isyMzE4JUerIe960IQAAZ5uH
         52WLkosJadURkYm2mzOD5wWaVKW1UcFuSGYy4hYyzGNDLuHFzRyKo84F4p8ktf9NYHxh
         K5yK+Paly5OuO5N4IYi63oD5efJjeEsWq97ywjRQXH+MFjMh2wOIug1/R5X2W4nc2D/Z
         5Xnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946158; x=1797550958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
        b=MZ6ITy088VUQuXUYedqAAWVZoX4w9/wnbFaPS9ktpco9FU2WukfAYotoo+qMBL0ga/
         yT31zXwAQjSBiW+3QWiQQqKrlSBoffhXaSwkGOM0/kHUa4PTLctEdKmRdT7MWL+klrxj
         MMX/lroOiyiKZ7R80EwMQypmWTXs0cB7FKWmuPWfqGcoSZi2EDzwVw9zukulDMhOGbrD
         6Tm3A8Pk5OIfOOW3FUSPVUpRdoI7Oh+QlHGnIwhQVKo5ejUFlvqJ5x1FrVDbijh4EFCq
         qQtjzVrqFV/oGwZcJBOQP6mlA51lt91he9cXzfPBrm7uDzETspTxXyaMtErUQfz/EJTd
         S2vg==
X-Forwarded-Encrypted: i=1; AL+hErH2Jp6T1bWihA1qbynEeuERPDkEihuskvf9JZl5gDWw2vdwsSQnwz4kq9tk73Ts4NnMtjpiephMx3QHmgv2@vger.kernel.org
X-Gm-Message-State: AB4q+uFsI3cV5rZ5E9YtbvksE+PPV1KJHcyDJCbnEux3qk83oUDC+STL
	aeqK4bcjC1dokG3mWDf0sX68LNXVP0epDsv9pCGeeRZ0Gk9Ua/kXvWbtVRoE53tNJqhC/s0tRBN
	/8Jrd/dZ+2z25vrkP1vZClLnuoC2CfN1FJzW1xDQBKzVCd8TfxTtCDIdETapfnqYjhaTBy/ni0S
	xU
X-Gm-Gg: AZFdTZcSgft+GA70uJPl54r4jD8VwwI8dRLgnwiubvvLIKJPY50XaE45owIIA+yLTMf
	l9TOnk8j2X7Bd+1kjJhDW/Rc7mjA1HuQJPbvYzc11Y+EHfiAZAIStH/T5Cznmdm0r1ByE7yXjI/
	mopqMpQKy0wN4e/1fyXw/VdJ9vQKSKLmJMEh5EK5IWPfyLe7Fo2QyFuxlW9XQQx5+U3e0vRzAOT
	vfnzH3tfgLSJ+1XDyn4aa7Unwj8OgSjo8ehkvBR1W/7GUIAD2mYaeXjvkptJc1MDAXwWCZ3biRz
	e2c/qNG5UMILSv529Zxh/eCNNRqzPAGigEHs0n6tfSGOfH7Jk1MQRsfDlNvnK3ViRfydTTRaoY1
	u6SFsbGZhQI22RaD9cIQ03g4JIsNFkJzCkiECEUzgsLVFBLqo2uKPUn7Zoo2ZxCo7+kk10kBnUQ
	k5WkHRRZ4Wrl6aVjmGPCMGuHRhV4nKGnFrjD2+ECzOWdk1o3XxN2S7n6cEYWhG
X-Received: by 2002:a17:90a:ec8d:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b8be92e6b5mr162807a91.8.1796946157887;
        Thu, 10 Dec 2026 15:42:37 -0800 (PST)
X-Received: by 2002:a17:90a:ec8d:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b8be92e6b5mr162795a91.8.1796946157451;
        Thu, 10 Dec 2026 15:42:37 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm255319a91.4.2026.12.10.15.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:36 -0800 (PST)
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
Subject: [PATCH v3 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Thu, 10 Dec 2026 15:42:12 -0800
Message-ID: <20261210234218.19900-6-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: uRqrdEvQtYhFQ6fXA-6iAqK-_DKVw-jy
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b38ee cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=S922ePblsMLlYkmjfDUA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX+tbSB27ya6GI
 J5I9R6eVh7CDA/H3J7KlvL+zq662iEr9O745Zln9jVahNNOHjW1e6KJNOyX5Wxn26zCjWUIvUTs
 eGPDrbE+uhLNme4MTuIMWasFLiPZ3lg=
X-Proofpoint-ORIG-GUID: uRqrdEvQtYhFQ6fXA-6iAqK-_DKVw-jy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX5/PUYA/0ctqp
 OwyoVP0dKRAOo4aQQO3L/G+7I0RU3jLBb52ZNqPY03XjLuOhw89sEI5MMbCXXe81gzCpKbmZOfr
 JdNNc9FOPDgJFv9brFm9Npab4RZ3y803d6AHXe/y8j7YiFWsg/kmUKAk/JF5LkUOImBAJcKKkDy
 lhgTrjNXSt+fzFemJoRdoyvEUiBh7JcvnOejCf0tiQH7UsCPxDPVCsh47NmpfFMJdyksF5Zbxfh
 72bRa6KQ4soGFQMW2vWR2xeY/pEsiDElOtWwnG5f3gR0a8haJwIYoEsrZxF9eCXTsvt2NeFjCL0
 Z0GjhbeZsW0E3uPxdPt2d41D4hSpuYiCKRB6i0oJGX67Ov6ofw0wSuumqixPJ0jYJg7jT2wccXe
 YtfvWp1qgEbb3P2PWTsCMvYsL3guhwYCySOgynv8FNPwy4vqHDClbxQFPa+xuBIuQjNXNhEuguX
 pbEcPtL5zpDWoy5kWRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..63bd62be3fa1 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,8 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
+	struct drm_file *priv __free(kfree) = NULL;
+	struct file *fil __free(kfree) = NULL;
 	int ret;
 
 	/* Add the fake offset */
@@ -782,10 +782,8 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	priv = kzalloc_obj(*priv);
 	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +791,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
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

