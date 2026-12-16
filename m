Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458845;
	b=11xiO1rF6L/XKOTPxdqLOilbFoR2G8m4wRPzNvwBD9xADiGq8CzTio9A3sWRTACVEUJN
	 HWj8HDNH6IXtfHItIhRRJ3xBk6tnqtCfIK7Lac0rhWyP9HA7aof77+5LQuvSzvBGjjM4K
	 xXr/x4Kic2mbqlz8wEVT7Cv2r4Vvx1zYcZBlqH66YLFIT/UhLHA5gW1fotYWOzYy+vTxt
	 9q9e1GAFizetChqkbTAGSQQlNKjzQEElDlOUc7E+MaFcYQm+fu+UZeKysdl2lBc/TKTwR
	 zUJhmKZmVlF3wXPIQb7pUmDzJH6RrXjAVw1IKozAS7PaeqJJfgeln3ZDq18cddGWjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
	b=1bky7TRyyQOO+lkXgTjBhGjmkkssRBv7BdcoqiXRsYvT6MTfRFp3prPAL2pNsmbfkqti
	 Z5d6TW1YhazeIVXde8+uaTWmkxeivtlPk2NrQ8pKIPs9dGWoblXWdchCNK3BVs/fQUGSP
	 U9q7yuPHuybL/NpF24b1hn+Ws7SyXoW3IW0ROTXMmvcwZpUy/0xwSmgC9NxjGxGtgMZH8
	 KI691s5DAdl/yDYGMwd++VwkCHzAVxLUV2a+IEDWPvXCMjPHp0GD9p3Dn29JkkXBOhtJh
	 RoQIFvv3C/ssPyrpJPtedNRw5INTQM2ZHqN5e74E2nuWyQehT1ghjm9AY+0yPRbGlCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+dnGKP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C2Y8f6+5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D2260A3811
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D2260A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+dnGKP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C2Y8f6+5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6mR13166697
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
	NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=b+dnGKP8/x9m6EBvghFpPj5oP+z
	Wo9bD0pRRm4+/bq2oHHwy+1emBpzZbFpDOSJ0ZqaTJJLtb0ggKWYlADfHfoeAkGh
	qaVnBlPdPSTD54ikiQXEy7UrIVScsMH4YNk68sY6EYXDCiliZGrFCDRF5W1bJJ6z
	s4COrisOiJFQR8oeXSunF8G5PQwybJrzjTFGU1g/HyCd8MGM9rn8N2p2rl+SSjg/
	2QAo4J73UxShh59z4eL72bfbRzViYTtflUHxir2fJ3DPSlQzcttBy3UDdlnwMvLD
	NgdOp/8qmGAS0ABJq4e6/EJ9Hg2RcCflQsYVs8WNogqKlymF1222vwpLlTg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0kve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:24 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20dc236b7so677885ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458843; x=1798063643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=C2Y8f6+5dpCI/Ys2vta3Em+Zp+EEZp754HeRtspwUtjB2za3eq5qVqCxImrmyCC0R2
         rou0UQbhs7TLw7Kru65STo0/KTw8P+TlhmSALygeRguY2o8zCBt00ELxNQWLyreJ07iu
         a3Qd4Dt1nWH/67SzGgCHDcEpGqY2NsYTIATx5am1GRWxZNAkpJ0mduWShZXrLwVjHlkm
         gkS8VXrei4lSLAb7ZqiuWwC3JH2R4HKK6U1kwJ8XPKHBEkFoByPLBZXT34+Oqni3YrSi
         7dlzRqpkxqDPIgJeOFNKbrwa8p3LaeO2DM3LtNtoJQ/XOAhI4JoQPUb2lls31VXUABNM
         m1Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458843; x=1798063643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=yUo0Y86/YlKOY3XprZyY3MAeG3Jp/o549PySABW0s0lxaYX89uk2QOEKo+rAjAFpZX
         xuhgu4uDiSgws4x91MNbsITOrlkCktI1V2KhlVYp5kmbTRd0IAABRjGuJVwy/S42+x47
         xmh9s67a/ESzJYtJ+PKSqGTtcuZ4yltvrOa94TDzTZOsTQhjVP/dILLbB1WpdCJYqlcF
         PUe6G/ENAiwRFhhVpiVKkeyYpmY3aWdeJKn9pzTEAxyHvZb6MB5NHMxXEdJVi6r/Izgw
         RxXJgh+wgEUIzo4c3M4oZSWxtanJGOuN9HDJ3GFiBYQmAsLLO3CU8raCt4G+fFZy/Yzb
         84EQ==
X-Forwarded-Encrypted: i=1; AL+hErExOANgjC4TflW9zGTYNiisg2jNWu7xsdFGMj+LmTX5aitRiCfjUIXljhsZwj0KNoiMOenqVOVNhTEbnJUI@vger.kernel.org
X-Gm-Message-State: AB4q+uHWyK6xnwjpAXfucRhjx+hfBOKRMFvND7jpjR4QqjoUoUrIYATD
	T4yAbuQ1YgRp5O7rmL1KdDIQkF9/FCubN2k7kd4eYzgfRpXnpZ+csi6CZWT9VwlXz4AUVuMMWME
	DaFXnSSvLDpmUYIAODUOE+UGXr3+bRJafQ9HU24DHHx1tbHfi2PEzz41ZVsHQqHnAVkl6
X-Gm-Gg: AZFdTZcrT8wfFo4fvZ20F1/iy2YwOfpSoBMW0JXMarAUIfjbxteQHV28sWM74L8V4xu
	WzK7m9SVdfY5R7w302khzo7QYs6VnyKrOcXFJ8fLCEnCLG7RrfH/OTqqwa9F1+J7VEAYzALVomQ
	D7AEoz+t1hl5uH2dRv1BoWvAENvth2LG2i3vaXBQXQiCA6ft/Z2mO6NIWLE6CSmpbXIQElrG+sk
	imVSEkRewCLMMfGdzqZXkQi6xspHHFlt5F++6LWgash3sidt4c3NQYPeC+JM/q6lgXw2Y2OhD4+
	mgiyULRjcnekZqW83O/NadzKuZwv/m+5XxA8QUfk3oh9Ll8gyoX/Vv4yH37yiP3HdgqNJBWZ7si
	r9l+2nWmuJPWAzMLt3X1mj5cJHPCpy7YvMsoAYyRyHzxMXqsRgU4MNomzt+q5MCjct2zgKlrW/8
	kswgapKAEgLM+BqV1xPAk6CJGWhPK9CEuIb5PNRw3lV0cX28nKtyrT9/RwT/MJ6t4kUm4cHDs=
X-Received: by 2002:a17:902:e951:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f5212ed4b0mr37192805ad.24.1797458843370;
        Wed, 16 Dec 2026 14:07:23 -0800 (PST)
X-Received: by 2002:a17:902:e951:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f5212ed4b0mr37192605ad.24.1797458842873;
        Wed, 16 Dec 2026 14:07:22 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d8b6sm26305755ad.22.2026.12.16.14.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:21 -0800 (PST)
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
Subject: [PATCH v5 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Wed, 16 Dec 2026 14:06:55 -0800
Message-ID: <20261216220702.836602-6-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: b0Sxx0Kjx8rwZllXhxO-MZldRImZj4rR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX5F8b8RDdqoI3
 x+5BRrS/7zUlEDKAIeLCzFqYFl4Sjjy4x8f2FPoG/MsM3HDb1ZYmfMl7W0ihuPKdCwV5LC9PkTl
 qvqyuj039m/uIY4KIYX4/d/Mb9z01RLlQsfdX55mk/QgpofuXxKM219rnTxw2QAoMAr/0+vQ0wk
 mWSDPpDR/zCaIrdt74W6oGPxnaZ+feuBYas+GSBPWb9+/krHMvMz+YwHnsqTSrGUADsclnoCYTh
 tSJRSWLvVTGJxxhLbkYG5XjIuWCUOdvTNHF2XPcj7WMXoETMc1shc0FjT3m3NUuLsKlXCIVW5P1
 pC9gGqQlN2mHHYqQecDPTSVPixk31/mzdvGL7z97+vQdtJw4w0K2pXSh9ipdkXe3QROJeNk1rEY
 fgdcBmkKtZzVR1CBBs2A0OtJqN9Lo4yUG5ScpPWEmWVJg3LoniCic6i7ExRfYQHKecUmTver+ud
 MsAKLC+M8XKzc5At6PA==
X-Proofpoint-GUID: b0Sxx0Kjx8rwZllXhxO-MZldRImZj4rR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXwwONB0jSdene
 rMzFBPWeevzTb9wO+ohbL1Gz2/gH3xSceLhjdlGh5av9ad9BRexbDv4Xze1pXcsXF7YPaJ0BEQR
 nfkST4RSvsd7udY63nyADFrSu7Q2jao=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b230b9c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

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

