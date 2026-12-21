Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844492;
	b=D+ROFnYt5KWR4zOtNrLSAwcPIzZBIa0zwrAyxAigtuIqmKpmV3p2+KdI1JmoVFtx/O9U
	 0tElrSjnPTCh9946QpSSKEFViftwZimG4Jh0seKsRstG0GvjNIcawMex4tPTlyOA/LUtJ
	 0l3M3VzKWkMk4EI2hDO08oxI8qx2IQn7tAUQgMLOxWt0Em9WsjyfsWQe3FIr0Jc6Shd2+
	 JLYhtE6SDereEN7xpWwoZcWY95ic0oU4Z7FS/0OUxg9lXPbStvjggt13V9TmDnfhQ6MWf
	 hL0lwOaScw6lHXtBNNTfkjr9zFt1nlRjF+RrSsqvwsFX2FVqAN7DZI5f9h2h2B21xFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
	b=FoJge/RTNf3B74++xb4MUxT7K71dNiDEcc9D2SgUgBfl0RstBn4r8TtrqNjncpuZrE4f
	 H8g3dTSMhQb2aoMAm9XRK92rAY7I8aUy8gjCNhb67/Sk7RWcAkSDoTio2pp/o28nr64W1
	 T9ddwlL1pSBkUbaamWbxHwzpoXRZJqc2yGMfTAovNXJwidI0YFjCbnZPl7xkh4CAfH+I8
	 64vihbdM8OWoNpOysgEKiUBpowLKixGbz7a1W0gPgIUe6UsoDfhBXwBJW434taFYQ09Eh
	 YkNt8hoyDS3QCzdsS1+sgtXpvRsvVyETMVSTITeLxnru3RwioMay8JO4LNUXFIjBa8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FlWsPsv8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1YNYffG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9111606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9111606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FlWsPsv8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1YNYffG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jnoQ911388
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=; b=FlWsPsv8u4jXmutK
	GaDLSeMzuKANxonK51B7Rhgxb+IBZj2AQxasHpVJ5MMXaBoqAWphODpZDNq/KSqi
	B6nRscnm5k7CPDM6xAvhSRr8bb1wXlDeERL68vMAkqhGlczVXaz2MRTco7fRH6xU
	n5NFVZOjW8Z2jGRD2Zg/aH4f9XK6dYCC7ylH9JhteTZ9azNmoNWKQSqOk+QTOzqH
	hl83SdOc156lSlcdWciZ9GWYWn34PGc7LI6C5kKJsPfQyz44WiirVHvXdR2ceDlf
	l9v9Ij2uUVBs4THZVJK18iOKhiva3WZRM1z7IH6GNRo3LwWUT9rxc1wFeIiKOPT9
	uVsIow==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx83qn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:51 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso2160102b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844491; x=1798449291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
        b=M1YNYffGlkcjLJwDYEoJDJ48f/x+MUPTS4kV2WPzGFgVAhhYsWaMBK1XcPGsnHXYo0
         0BgpOoDn0UJoC8mQM7HTbB+q1ZQSpLyZc35NnzTv/oga/9aN3i/smP0A90E/ztGlb/1Z
         lgdd9tFeoMPGOHsUCMyPg46mCnheBQyJtfVXoVbu7NFBaxWfx/9yxwjm0leG/TVpHmxT
         UcBKg3DVyPKWwL0PyTxNKeIlo2iu4BX1uGnlmf+zxFHe01nt0L0y6JUV3N1c3sLdWOKN
         w+AlBFgFC/Lutsoleuqn/TL69bMSX3pph3251i2l9Khlsb5YMomJZBl2EaHnzrwXrM66
         G1pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844491; x=1798449291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
        b=Yp6B21PfRVSsdlBopWpqH+e8Rev9dJxVGZO5IGpmQaK0XpOQsWePKurtUx5JCUO5g9
         txsznHul/WW16uIZrPHRjSFfpd05jq285QZxCeLVFU3lzodX9NyJk6g+FY38bFqpIDUG
         VaNMROQUH0RpMHcX/2sIqI9HZeS7E5a1E/17QDuRGkBmIZ4ItnM4RUkwJZeUZM8SYzBT
         pp9t+h6j+UtgNjxuezXk7bUnnQjWHbfPf2nZFPHebm1KChdBMxiwtKSxkfwL2cdLaUif
         gaRHlYQ4wh8J3it04F9S2k5aUTPHDvJJei25d3RznurfciFoX4t8xWY+bGlC37DrXYDb
         D8jg==
X-Gm-Message-State: AB4q+uHxbib7ccXDQxx9deD6OBHpDxR2DWDmBisl1vP2VQ3q+xvQZbD1
	yanvV08Slrcc4nCdjAwfT/W7SF4xFjMEVp0U0MTjEyySfIji168X8BH9nWy9DY6dfuIDOXzOQ7f
	mll91ASPJb3Sfp/ZoB4Czm1ne8uLNk91bSwqr/FH9eAw+RtS81/mSEt0bM/hJ7bN5EWlt
X-Gm-Gg: AZFdTZd6a6duE80781pSv968DrtKzPN8CHmkoYZz+bcb4kw0lPhUczkOuqQF4gRWKhO
	p5U57w67AhiPv1RnJNwRKpv+WmoIYsP+0R2KGm5JehARnSyQzVKSGhOkbjAX1VPzpgTM4sWn6Kx
	RDKP/Ju7q49mi9UPphdttJNY4jUWepIYxUWwUMhogyibBWoRoZ4xGWC6I7T5AZQpIUV5UrBj6LW
	Gv2wDoKDXDStnYqs3fiZ0p/Ei6dl7OWRjK8jk46Rsqn/xVc6CbFtj2h4ox03xYVhLjQCD1kAJsB
	tKZvFNzM8eInN/EOhPDQI1Ib5XYg6bntiKtm1GGCB8ZZm30h+N/BdpKbajCxZpcs1q6G+67UEi5
	59Pd1T2sMp62r+OZmIEQAQY41OHUdf9gxBtsZQrkC3UbPCYh6EaQBCU0kioKUlYW2OURexIEqJy
	0CefBqLGGlLzJHyuT6tmQHHEEw5HuJKxytDzo6
X-Received: by 2002:aa7:8893:0:b0:8df:fc99:5018 with SMTP id d2e1a72fcca58-8f245ed11c0mr3398411b3a.1.1797844490591;
        Mon, 21 Dec 2026 01:14:50 -0800 (PST)
X-Received: by 2002:aa7:8893:0:b0:8df:fc99:5018 with SMTP id d2e1a72fcca58-8f245ed11c0mr3398385b3a.1.1797844490094;
        Mon, 21 Dec 2026 01:14:50 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:49 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 7/9] drm/msm/a6xx: free the preemption buffers on destroy
Date: Mon, 21 Dec 2026 17:11:35 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-7-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX5H4EgQ+foAH0
 SSt+SE+DQ7mPHFSYQFrZQAFrcM7tb2s+r4g7SuiohInSr4n0arpePeuEP8sFawfUbGHMLVp5T6U
 y8oFA80m8JhUCnwrAWzXC2Km82ZtFhg=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28ee0b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PaBSGzieb3p4zXbFfIEA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: mF2mJzWruhavW9-gROtceCC7MPhbk_4l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX44oZwARPU6WJ
 0lmkkgxVlYLVXE2SaSC0dsrSbB+8II6LjMQIYKKwPBrhUR5KtNEbDzT251H36e6GTnyoUaYORro
 TrVdDwDLSqkYXQMBdLDjH49XRSq+Qsdcq71/vEc5QCe3+pcOgrwG/E7bC6F3NsUeLeOdhsEzWDc
 QWCuGnwSK0Gj6n8YE5N3SkJ0PsDngtGcatM4pFUuZKCw9SzYmit/ujQ2rHj9dqhSJmXQ4bqgaud
 WvusoF3xbLQYdMmPaLEcYd+lwGRiyDSiFxWh0Gcb42gguMaifxr1RwlNEZTNPAi7d0hRZ7BCcao
 3vxpYMcHVI0DvMIJ15nZE0Dw2Np3UaVYlHpszQ00kejMhEsUYjCPApCn8qfk7JRDKCAjk9Ksw84
 kMmuqNwwI6aCrBY1mOXcaP1AE/xPd90OMvkjd/uvY4VjSvdJO5YQNTlHqk7RO9lMMI4UjGeQhJw
 mPDjqKGMy91m2kWcJxw==
X-Proofpoint-ORIG-GUID: mF2mJzWruhavW9-gROtceCC7MPhbk_4l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
preempt_bo[] anyway. The leaked BOs keep gpu->vm alive, so its SMMU
context bank is never released and the next bind of the GPU fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free preempt_smmu_bo[] and preempt_postamble_bo in a6xx_preempt_fini()
as well, and call it from a6xx_destroy() next to the other BOs. Clear
the pointers so that the call from the a6xx_preempt_init() failure path
followed by the one from destroy does not put the BOs twice.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 2 ++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 9 ++++++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 6dc8a36d7048..386913a6cbab 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2396,6 +2396,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	a6xx_ucode_unload(gpu);
 
+	a6xx_preempt_fini(gpu);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	adreno_gpu_cleanup(adreno_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1ce224a347cc..180a1bef4258 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -368,8 +368,15 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int i;
 
-	for (i = 0; i < gpu->nr_rings; i++)
+	for (i = 0; i < gpu->nr_rings; i++) {
 		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
+		a6xx_gpu->preempt_bo[i] = NULL;
+		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
+		a6xx_gpu->preempt_smmu_bo[i] = NULL;
+	}
+
+	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
+	a6xx_gpu->preempt_postamble_bo = NULL;
 }
 
 void a6xx_preempt_init(struct msm_gpu *gpu)

-- 
2.43.0
