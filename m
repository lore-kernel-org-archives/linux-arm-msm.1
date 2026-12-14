Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279364;
	b=FO1OiMDDF4WdV/JBgSjBrT5mrG6yCpCklcVfkNt01NDCQ2xFAzys6XWLwTS6ptcuOMOe
	 4+iyx18xYWp263KuzfkGP6QKnBUGbJnFNVo239IdYHp4nFp709SPsEOkaMkIFbgfcRVKo
	 pt+z8ZeQh3F2dLOhkFveBGuaJibTDgTL0284I+f2Ua9e69SwTM4SzTE9RX3+wMxGSZRBw
	 VG1/f6CVfYuX0lPru6moaiBgienuAt5k/Iddv6jjAYQUGLDwkDJEKXyUzh3FKE1gyBRvy
	 /ZRxtXFdW/LLtun6dlDkY7HgnvcMGgiusvLcXN0h2xU8fWK6QXPN8hztSkDPjUs8Uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
	b=DFb3Fhx7d67Yo5weohTjWdwqZJxrfQf9zhhM59ZNzyN0/dfMfCck9c2YEuKNsRnRGEgd
	 6DJXG4cUomllNtpotlhD0GjkHaGz32hbctX+24SZNror//MQJLkd+P0+r+dDr9PyFijNn
	 v3NC6dIUDLJuluE7GpLFms8t8WYzMqj5iwF/haJgLidFZSX00ea3yg6IUIH+hR4v5XxXR
	 TPbHY/jV87PCS8J/nhb5awJTVbyHtrm5u8SiHrRTciyGUvUe/BS0Xb8EpqFkghkfGSnKo
	 7Wo9tiBGyCVRJ3JK6bpH2VKVtYg0BHzZ9fK4FLru8vGLGsWW1hPcWa4d6ZPx6kLPMgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzSXaRLn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=joy1YBFT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59B7606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59B7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzSXaRLn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=joy1YBFT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9N8m314245
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
	NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=KzSXaRLnq3AEUMNMLKluYWinNXE
	3AlXLS137/2WonwSpC/XKMsrq9bFBXO9INXVLSxQlUxrqZsY7f6qJH43+w2oBvZk
	aH4XPSkvwEMerFxlMlrFb5hjynKp2a6iW1ARdjnAMEVmoThIEdUI0aMeSkJstUEQ
	QwR8dgFOw9xHrNEozbDZc/RaFIdwAe+cv8MMv/o33hpeJMcif79EKArDVy8V/Ezq
	/kmjNY1+0O7/lwEBTtqqaZCU6vhHI1wY0525DuwEM/8LeQLa1n6mwbQD8fjAtdT+
	+7Kfm0vtwO6AByLALT1zB40XJ/DFmVqFRq6D/etNekOBoBBaaDxBr3BsMvQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9ards-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:03 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3324624a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279362; x=1797884162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=joy1YBFTo1DGzwlKShFIns/zeK2gAg4Oyi3vK5U4o0m6ysmmmL0XtGr9M8Etgr6wlz
         yhr5p4KU5uh6WNeQuOYZHdvz9tnsLNGfHtqsWuq3FyBKhYiJiI6Hlfpod0g9cKcTldg2
         D7P+qB/jy8T8T+yUfbRaMyM91myDmNex4ClXycjvwvXCKs7Z5VcuaPPx1fefz5UuaADU
         /sP62cJJ+1vumChb2+opX4IWRamjG+qGdy6y56S1sj1qHTcAmdMnIgt76slL18vBrh0C
         rZCFXqbQvhjLFQ6nQZps7vpw1MOSHw+Z9gqUZkUyt8V7IY3ZW/iAqdD7gYlgtUeMZex/
         9fGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279362; x=1797884162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=vxBrHp1fp74Dk5gD9zilOWJjSmbVmE+3h072A5vQJmtcXk4j/c7sLXO57kvs304tq5
         HHRlUKrwFpNdMwQgirld6ZFOJsJIfwVNgD88vSU9cjUHPMZuW9tlop8EgCyk9nZYhBSl
         Sfm1jb5fze0epPLbbLzTnIdk3eHqsozhEEM2cuaE4WrvQC0Z5TZedMOqSHHDkCpg81RK
         LcbDwOwMrJjuXbt9Ag4PcCSXyn3lwKZzZL+O61EizwSEjPmZhVV8dXgJc8hnsFhI0ERN
         tu+ntddQHNaL+QHvWuBpXq7lrkZZk8pxv0ZJxJUulxByy+iffLII0RSWfBzdP2LnXQZX
         WVRA==
X-Forwarded-Encrypted: i=1; AL+hErERZ5YXaq2mR52pBIi1IqY2QOxItSiJ01iettMczx1JuvOeDRIkK2RGmgZjYHqxrkI7SsliqQLhQiyDtQcs@vger.kernel.org
X-Gm-Message-State: AB4q+uFMAzGcgD8nUs2KMh76cJoKjQYyNsWyelE/NoXvOBU0HKc8V2/j
	cpYWZFy2ujM7ecHJhyfVlx3SHzAKcqveZV3WYD/zPTzZOwH7xoFfGNAEHE5u4cBTJvs/drcRbh+
	KAJCbmDN2WorzarKpRqCnYGyvoUVQkxau2+GfP0lX5vJaNRfUftLj2GTwYdbqS/D0V5E+
X-Gm-Gg: AZFdTZeZfgh943j8H/qmoeTuoaGSDK5N0uuuXqtkaJl25G4dZH8Yj1hlJ+nhsxCzfMo
	nRxawhpxPzbJvhI7VC/pTUBIhWgJDmSbZXJdeVweaRJC3TL4urPg3vUJ+51XoRiVA5DgcP1qFvp
	ERcE0xSCcXzVv4gAXjdTcg4KnHzUtE3dUrPtsUKDKvWa8yoAD3bYKmey9t59fJeaIR7dMCWPhlf
	7AEIqfcOP9rS20NRzW4g2Hu8e13X9KeaEkLTvY33ZHorbN2U64+s7caKVempIdM6cd5ntRGd//H
	+EhNFjOFttxHnPWYoHy52k99hp+MozYcrZ3UeId4g4gDzKIevbhnOjjb7qR3MACQf5auvSXUfwM
	D3la7c6HRMP3myZ61jOvAP7KIZeXv3wYwkGouWarq6cd3v+Tf+f1EdDVbb2i4Xowx7udDtUSyUu
	PV+LVyK31c9vLUn1udTJ04YDLFC+GzHvNK+rjN3GQ2y/Qe11ONibwBJEgvy38pXA==
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr6309637a91.4.1797279362406;
        Mon, 14 Dec 2026 12:16:02 -0800 (PST)
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr6309625a91.4.1797279361937;
        Mon, 14 Dec 2026 12:16:01 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b58cf60sm1528096a91.14.2026.12.14.12.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:16:01 -0800 (PST)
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
Subject: [PATCH v4 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Mon, 14 Dec 2026 12:15:40 -0800
Message-ID: <20261214201546.1569466-6-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b204e83 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: LCdS2f24JljjArBURgdTZslz8unEyyR5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX+2VNY3O0Kype
 BQC1Ns1/tVIUZPTqhmi/HWPyI3v5Kaes3Bvv5uO71HqsWIEo2Lk9ljp+oFdxiZZXraHujZysk2d
 yaDbDHfFzTUs4hcS0itBpDL+nKenZTg/CEBqNkXhCPIz16UDvvOM42U2rai1mFTTFq7+KPswLK+
 coWK3qclXZDrQTIVNRP/vNPxm5Oa2LGfQuSCj2lfX6mF9mxC1m7o49gZ/0PSDh/RE/uzqJNfEdN
 FgECOQYClEVpDti6D6xg6NrXQWRQar8pOHOyAgXFUHoQ7Agva+wGcNUIP/9TBvAKMgULb9xmoi8
 sHy50XosZIzZv/8eINviNlsAhoHmdPqEqc08jilby7qlWbb8dCgS/tHF//KxVvf2Zdgz2UajL1G
 lbB6J6z9Oa3eW4+3BtrAKwuPCAquo3DFNeHVx6mW3Rva9Ak9quQYTzkaqYcJCUEmTmqp1zTmO+8
 mmVMAG02LTRGlhzCpwQ==
X-Proofpoint-ORIG-GUID: LCdS2f24JljjArBURgdTZslz8unEyyR5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXybc7WEkBetQs
 iSi8GtkDngtJ14aoqeYGqGro8y+mvwTjQdtIZc4M76ONejMYis9aqRZkGVaMoP7XLDkNWKwXulE
 fNiPOuqbHbLVIrzKWl4f6oQCUs3TmQA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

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

