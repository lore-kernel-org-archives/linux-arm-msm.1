Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021842;
	b=sCxOyHSSBi2FuMO5XvRBMkIPm4o/TLKuWLxhcGSxK3o5xcryonReQu3R93EOVCjxw9xB
	 E+7rjzjtzTXqH8RV4XonlpkK5LqaMaRcLGcznNnyYZQyw7Jrj5ipzHvDoqmOnAG0Kc+Zi
	 mK+rjPasO7nmVy6iW/sU5bcdtmRwNN0bjeTyJ/3Ssaa06CCnb3C3o7NvZJACplHIA81Uv
	 hVewtV589EZNdgI0ILQ3Y51NskQWI6nKe2NBqU9AMBQNWafagFVvBqtxgJejNNVPPTA3d
	 tQOz0dw015DxXGlSDtHfjs8njcZwDNgweanyyj4sOBsE4o23sdHGe7EvVkWjHUOyAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
	b=E5C7t/hK64DNGC3bLXVu8fu9tfJYHabAn2n6EHEVXnvvpXhZdfpoirKSOqMJftpofne+
	 P0AKHAUkWMDLcG2f6xVTSiLfDo3jViPp6hHtV2F8NeSrFmWX3pXs7v+SyeCXZ27Z5GxII
	 iFtHALkKQxPGvjFX89RSRoGH6JNTQG4j40m0KyC+uKTA+Spvs/URskCVitgBfOQF+wmlo
	 VqdTEft94hsF6IqLXeloqjt62iLU+1UjNJtMi9tjkaQ/H4Su9uyXfUVK/xDocCFKygePc
	 ndYAnlPBleGYleR25OfdOP8ArsMC/SC7lQohls6S/g8TS5vugPfGjrrDysHQfhFO/9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FZ/ry2Cb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiAqSlbe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B50606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B50606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZ/ry2Cb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiAqSlbe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gbrg1152401
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=; b=FZ/ry2CbHrXgFexG
	kVu2Z7iBEShxTdKa2aAakTQdz2EoBjmUO2YALjq6KSpRMfG2ALYrjPQDBE0QhrQe
	hxGz28q6U9dCJcoea9M7z6Y0d93Pj6LqqoIyMiiYeLnnYT0DsEzvDrMF/MKkBg0w
	pd751lwqQk3jqP9Vwztuc7WeecNRyLefvAk8TJOhXvDDBpKLLUT+sf0Zu55v7EsJ
	hSqDXORESsByuI+EEZ/DQ5zM/4WgGVgQr+Hb56BBbo9lF6lXPimG/rQrL/INj3cO
	TFVOCBcuFiVwH4us/9uX7YH6/+18ukeRPcOiU437igQN2HgCke1Vq+38bbooYBlH
	hWiD2A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqen0u7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b45655b428so9498461a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021840; x=1796626640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
        b=EiAqSlbeuHgXPp3tBsYejRhhJK+fH/b2hJ5aRP9Tx1H31TLLIKxEJgn2HuVH/LcEBU
         q5VY/Qu5FZE18/cByELI4c8GjrD8cSeeZin25373dpaBZezMXCHBAWR9jaZlfvOZWGSO
         WRQShKVPO9huQqsXpJ9ObjA0N3RhdEQcf0NqKFpR4FMWgTE3u7EfZ9f7UPch7M94UMYw
         ZklR2Blm9ecWIxr/U4k7d7X4eLySvx6Q+3n/RBgzCsxxxdKZ4Ggst4yo0fQWhceWBhUH
         A5+K5rt6stEFfKUkaFXR9ahH+UA1C+Dl7nt0wv9WHRnG+T6B4SGDcVlRG/5f/N9e8Nq2
         KwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021840; x=1796626640;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
        b=ODgYg48vB1q8/8cexcN4Sy3PmdBcKrlQv/Kwt3gXaxb+UOOW9mA/XAACkyf94AsFJP
         IgqQisn2qLTXj+BtMcSBaxwmrKCJveWd0nx0/zpeWZ6HyzwCXCcjMSJdkByQcdruOGiu
         TepcZg6lMnqKg/JxZVxewjkdCcRSAo2OaEAV468Ka7i8kL9JjMAVyzBBCr7DaoZ7zAEM
         aDPTtlW2gct4xoTwg7Mh2qsWveFL/1w7MOgIeaEs7TdXnT7VVFhLpe3Y+gmwX/q40VhL
         LUVz6y0R+lMvaupjDgbWE84BzTUKZslqa9fB9g9MrdVdRP1WSTvSb349ZZJTErVI8HTI
         Ed6g==
X-Gm-Message-State: APuU4Z/q1w/A+jR7GpPcNS98NQHOtBSFTlt4T+CfWpfdpAdLqg9KdF+o
	8UmLpe+5Ox6vfNxRX+ZXfH0grw+/B/SrovNc1IEMWvthbwarTMY3t4ZZbLNyX8HWKytoFWK8RdZ
	9LCsQPgJsiIQ8D+h9ye11Qphv00YEwSNxtS2qSIsniVHLWkjxRkzWDiIbVXmEpUqHX1mw
X-Gm-Gg: AZFdTZdQPk2dDD2LHxiGTo2gHhioRDZj9/ljwz/4O0mCJSG0t9ZTajUMu2F0U43xrHY
	GnjgSmSm0pbRGNAIf+i1jg9/SYoO0KtCl6Z5SAXlL95uCVttnQGKrFc9NmJUhCeRKXN20eVp0NT
	MEdCwbBqhdRO6uM6md1CagJFGHLMgVqfXnza5VddDwTdPt08UT7CZTgLNh7420piQjDo8KvDcBi
	jIpR2iL9lTxExC2Va68DJ6aDdHLwELl8v056q81vPXBgLEFMFJ/cWhzL20aqJxehc3NZEql/vwM
	bVAP6kL5zmvNDXqIQDkJLmjDVBEQ4volx5P8e1jtYDPkPLHGZR+mF7nWwbk7Gk+3mKCdLvipOjW
	VPsrH9tvo9Su6+1/fa7SrhM/3Sfp9oRRwCYzzCoa/4KOJ9GFNugD7MWxNhFx+siV79ms1UBvmMB
	fMdaB4Df5XgXknkZ6Pqy8heeF6
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283873a91.28.1796021839848;
        Sun, 29 Nov 2026 22:57:19 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283848a91.28.1796021839355;
        Sun, 29 Nov 2026 22:57:19 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:19 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 5/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Mon, 30 Nov 2026 14:55:08 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-5-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-GUID: D8IScxvA50fnAV1oHD_huU01fdVh7mmj
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d1e50 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: D8IScxvA50fnAV1oHD_huU01fdVh7mmj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXzfbl9kmXynHI
 iJOYbfDSui/mXbno1q9JwzgvHgNOVGR+s0FVFQV/jO80UQxnkfswtdV86zF8FnK7Hy2Q86zZGxk
 ldrbeGRZyr8gbzcXS9rP86kZkx0bc9CJAvczyINGmf6OTueEJ+p1/5zgvU+qtotdhU/GLfswAq/
 pSECxTEZMHgWRHpGbK7QzFpSI6z9isGhtCnMcR+wqqsD07FznyL91TBQLXHmLnXzNFoPbla2OhI
 rKmG83MIQQ70foUj39DFdnnhlOgqeC/gUfXpPZF5nj0QkAoGN8cm2b/yhspHCZw3L25gPvo7cA2
 jnY4JZJfW9YHA8tTtv4KHI2zl5XNI+BRsOZ2sl4xqr6ReG4mx+lP3XpbbWt+CcQ69KHxOkGs1nO
 7LaVmfwYMxpzsYvI+Yz5eMNhDLbXg/k458Hfr/hnC+kSV7qlITF6hZB203TFzOHtTTat/0SEi71
 ux+UnvbbRcM4TspsNOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX1Vch4Lx/JnbE
 lQsmPyA3AYDXvOM97te1Imr2AjolzXH+r8Aopxl4XZx588Emn93LnFr/CXW3h5g79YBF9RoFsWh
 BrNSskk/c8+LRvcs3zCYBeAzE+b5oC0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027

The RPTR shadow BO is allocated with msm_gem_kernel_new(), which keeps
it vmapped, but a6xx_destroy() only unpins its iova before dropping the
last reference. Unlike sqe_bo and aqe_bo, whose vmap is dropped right
after the firmware is copied in, it is freed still vmapped:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Release it with msm_gem_kernel_put(), the counterpart of
msm_gem_kernel_new().

Fixes: d3a569fccfa0 ("drm/msm: a6xx: Use WHERE_AM_I for eligible targets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 57fede45e044..da1202474dee 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2325,10 +2325,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 		drm_gem_object_put(a6xx_gpu->aqe_bo);
 	}
 
-	if (a6xx_gpu->shadow_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->shadow_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->shadow_bo);
-	}
+	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
 	a6xx_llc_slices_destroy(a6xx_gpu);
 

-- 
2.43.0
