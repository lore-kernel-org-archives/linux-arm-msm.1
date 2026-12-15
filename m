Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322896;
	b=WX8in9+dpxqT3ItsEQG0B6Qdw+gUeSZnoumSoALoMZLiWlLTbFrak797sLZKWdOoMPB8
	 orbFFt4eaFQk0ABgek+ikL34NCXBS0FEOGI7KE5ShJi3akQJOpQkwxBGqf3tuZAutwS+z
	 cu7lL96GgGDwdYX/2MEALII1a47sE4l/wzaEuj56k9nfMmTSpWrM8VAQr7MKsDPpjWFrQ
	 y/W2iu8/fiIGNFHd5AFOOSK+FcByfSCAgYSR4k6jZ1I+OIHGJb68Wu4AMX4dTLOZpcug+
	 TTM3ca5SW7dt6OGpLA+fkge8diC53jqwQXyzRx4wuYHIc9H8SYcP8wEJJqP6HaKRqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
	b=rgLD0Y+dfyGP4zUbwx3CnOV7oeNHEeB3umayoRn1lmEjRF3YdoDW84pVVH/vCq7sWreE
	 dS0AE/c6gV201Uz3YVOe+LE6RZ6VOGnwAT0pDcjqXfvnqTyWK6/ke1eK3aq50pI2MmFn0
	 Lrkj7T7ZygsEri5pBWuT4cS8t6rzuI0FxGlS455hEYXpOZRd/5W7UQwCgUPjwUEYb7gtn
	 dqkrJ9YNiKAgFVMic5Jw7BxJB4FCJgEfBF2S2uIbPOUFiFGXu1ZfD7qx7ccMtyLOPFHVe
	 FHKUC5dtevzIfr8kSqf6xlWIh8PDwDbeoWD/1jMvc1aSKtPEDaqGbwiVgSWyB4h7NOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm76UIba;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIpCB7R4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AFA606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0AFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm76UIba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIpCB7R4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2Hp2433937
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=; b=Tm76UIba74jpw2bx
	tQ2WQHPNW0q/RykIZVmKYs4Osp8PxdOb0k7YASdPQo1ejwmNF8cz0h0mU8NjnE8x
	hmK9srj6gLcw8oM5T0B/3BVVwDYm937F59zCTMUgZE0bAs4r4bKa/QhOtVmtLJFx
	tDMXBgxZrfrZ81q2w5Eq9BvU8aMj2bu3dIg7/EajeQgXVhVcDLss6pX0rLhifQt+
	NOjErDaY1U895nxLJ561d0mfWKzobZa0985dM8wka6Z9hstH25EWffaTq9EzsGWQ
	MGdbeZ1u1FmP/0lhqJg/A+wxpItNC9YIqy/M9ypP1BQZ14154IBCXPr2ClRAzRIL
	GeNeBQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e06kt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:34 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso577021c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322894; x=1797927694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=KIpCB7R4qGTvyXuC7ICwS/iDNO5lFZqZYHjFtTD9EbHa4/D+rRSLJDuDiyE2RxTp7g
         XdFuHYlrHC2mSN3/XP49N7nhnzKD48KK7+vG0naEGfaQoORc5/BLYpfg2GOhsRJHAZa9
         Qa0vOQRvLGBT3bDOJWbfCZAXfWf6V0TJBjt8XR5TM/T0xy4PrPHHV58UbZYnM7Np6Ijy
         UIeASW9R7arjoodDqUM55ievUvTNvxRvbiIlp2b1IXPk6G9Y33ktogjJcfr7lKYk1zCZ
         GSXJw8oCgRqPK+aSPcZLkFOKUJcKljGfd0UNG5BiE/IthOqjRZSaHmRwlto+JzEcX1iE
         MEMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322894; x=1797927694;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=gbVimXtGa8abmWlmWdIfqiHmZ0ofE8ZZ5KMKtkUhcXhlnjBfDjejHukcGKz6bWIo9b
         3F1JQMPkruD5NHatan4H1QGWU2qjJF9xT3DFCMQNoAYj+vaX2rWc0HuYWYZKIckDBhQ7
         tdQl04RdCRnidUof4ZfeLxrNm68jJZ50vjcXiijUjuFNjFENqBLOxyYFNHqqMceNu2SD
         P7oAJwcVOlM0M2eT6AisbFsDYVlpjZ88I9Wmhl9NenLh8QSrIuP8LCDFz66wJ3VxqNCh
         021LAIS2tv9q6z3yC1SZxHfCYtEcqEVrj7r6+YS2hzoZo+P9W382an3WVpT396loXShG
         hu0A==
X-Gm-Message-State: APuU4Z8srqNC/Ct6QB93pwvkjjz4D5IRV09YW1+K9hiHW25rE/IwyYJk
	0HOhjJ1gxNXunCpXIBmVpNxAl/eSvOXb8006q+KC3xpZYWRRDDeDN3x4xIkT32Dw9LG9zgQ9QNQ
	vZMXiAhZ8PTyfLWUqoxs0IhbI6Anp7a+ILfLPYFB7tJL28oRsJVM3haJxBBfYbdShJhtT
X-Gm-Gg: AZFdTZeN0SR+0JF4+EKgV98KS2oEDGdAJ7AmtZs+lSYgBCSLLqC3Hu7R20jdDwy3Qti
	e1AkvPKIf4WXRFno+J2zeroxuoAaIeF3VGiXOxFW1ifn3bHRgAu/+GKLtUYzJWFAfjbJunk3trk
	kbObDC0xzXLwAFsoE+ddnDmPOjWIhIAq8pagaHGH4zHC2PiWqQDajOPOjNDywKmZe4hiYsvMUPQ
	Nl6Vov6by9MmhRMyzay/XABFR5SmPalkAV7+enUVPMZAJv2nEnESgkD7eT0ilg1Au+AY6kSHj/3
	1y41K1HUgCcH6BhMmuAZ9uI9mbiarWQNJo2eLfieGfB4/KoFBkcrFmgOR43cPK2OG78/T1YsRvV
	CCKJRKZzzqYtdvPxrBnD1omMSn4JIoB0lhB1FcClus156US2AOGBkJ3LK23QsB4H1wO+kSDAuf2
	rIMq50iqoyKqvubi2HcUihX9XK0MKK3lgKeqZQ
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr7354517c88.6.1797322894269;
        Tue, 15 Dec 2026 00:21:34 -0800 (PST)
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr7354473c88.6.1797322893605;
        Tue, 15 Dec 2026 00:21:33 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:33 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 3/6] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Tue, 15 Dec 2026 16:19:13 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-3-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4KqKIYPe2XrF
 qg8nFinIkhA9WuPEywNDOGx1gJXGNM3b7/BvJKdFm519WbJZhLVU7sM0TrAiew/lE/XFNFoD03V
 ZEYb4gw1pyPV2ZxjWzzuShyOq6DssRo=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20f88f cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: vtMuqcjRgMyuWFo68QogEUolFz8-D0z5
X-Proofpoint-GUID: vtMuqcjRgMyuWFo68QogEUolFz8-D0z5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX1xsm1htN21VR
 /1TjcdtdbsGORkmA7mLARPEl7yNJsF2Zs8JTs3+21idaQpo3B9oBaCgtOI9NygMF2xiKnh1z0ls
 HXQcz8OdqvTPRKYVybPzKw8xHGexX4nXlKXXCMguXhP9Jpcz63OubVXsyPPY+V6mjiskOwzRqNo
 eu2EfIYaj7pp3cusupDNGs2faOQfWCjz18gV98NOJy4aHtHUJtlBVUu+y+sxaLMii+Vo4jRxOxM
 wX17TtlJ++t4bpbenWD0u3Ywz4ym10SJCA+1YnjuR5D8ZroriZ/4YNhNulMe/Hw4j3pFP2tE2JE
 L/QmVKyrujz2EfhBijDppBdQVQgNcCiSmv/POqd6BazmeI6xIsjdlpxVaTNeE3udqIs2WaETvdF
 lZwBgz97wwr4v02HMUXj0dUd06xY0NVg95YWy7YiQX5x4vtYdOLXAJoBaqYL0W0dz8WMTCy6Anq
 rctDLfJ0KrjtplZ2yZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index f04bb03ed7d6..32d09626d379 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2374,10 +2374,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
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
