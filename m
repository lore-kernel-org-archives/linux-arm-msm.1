Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844474;
	b=IqtZLyk3lAYduOLzdUUz+c636FcrMiuePDLySxtK0gEhgOeVnZIU8L+RnwLIJm2Qn7+m
	 sg7KDq03TMImfpd/X3P7HiRg7i/ozMcoOjXGgXrJM4lhNRf4ij+9J29ous/pko5a3Vp0c
	 NkZPQoDxOdnlkZOqCzCT/HZKSiMPPkdP/pV1wZxT2A6YKMA8Z2JUl3ZZ9ILP8mBw1wBwF
	 D93MKGSkThDpccG0eImp3Nbql6sfxwuHuaYv7IyuMvKhOqi6yTCXwW28ccJ1wLRMFx/ZI
	 SbhsAnr0TJ3YLOBvi0BcsV1OXjxJIMuTwUXn3qyyZggH2La69ujlfXtGzggiJA5W7Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
	b=CO0dVEVNKl8NQTIzTrObCe8UgXu08JAoqYcvPD6ZP6WhINq1sHHN7Znj9kw3kgonFm/X
	 HwU2Y6LN7pjaGCdwQs9bJxCInYw+ucJgUd3/P1v6ySh3lCF29ayhttsAyma1F7OPS+Xsq
	 vUXuArz3ZDAyflBzXyzsktVd5k/LXv2OM8gTJqkwxC2wUpJD3Q3keQiCR02qz3YLgLaZB
	 p2D3jiekYosy2pMYMi/3eq2dNsqawE/QjCEp+KCaQQ6dQXqLdf3PvnBpQOS2F4k1jJnGL
	 pSdecsM4zQJkjWOQl0HQZgHqDxmPt9ZvkphwH4XNfqQqmNpj5slZkzsA2Ymh++z263g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGcofDO+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNHTjpYL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574FB606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGcofDO+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNHTjpYL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p7jB3784765
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=; b=OGcofDO+x4QCMUd3
	NjrbSBi9H1giJXl4QWvhkUCeFhzsYTYodetXwvVMnEIJTXWinJQJc04NXy6CpeW+
	bkHVXp1If7PntosIxkZ/4mBJJwCi7oro9cCJ/vkfLCfcEC5U9pS4HPjF4ZBR98kL
	6h58GztBUwXY4+d08gxuqxP62gAldVWXR7U4fl5hnqDaqo42uoGIF5jWE3NFmS4d
	seHlpqhSYzW2i3pcuNE3PEDMYgi/NayvkNCcetAj059bAFQl9PqegUbXtbiMcGft
	atO1vMMLDX1pIQojbaExjsAsRNDndQcCNd3KudBU4LmO8j/l1alDjvWFHBKMeH3w
	Jg6PEg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aghtg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so2987812b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844472; x=1798449272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=WNHTjpYLUL9FMx10Nvz8cKM8FErHWatsqolD4KmS24neQbwDC8tdVDWC19n4ifZOnS
         vTIhfhWByGerNB9jYQZU9d2dWY5TcCyrL8Gtn7PD6TuZYb8mGmoB4wJA5wfBk6zohsxw
         E+jgEotMS7NTSsc9yP402NHE1POuZ2wDIBZh2DL1pgOkrfNqoFqbIhq5aVvSxOroiayI
         IHRC7OHI7AlKGUXw4g4XXn/Y8qjFpEAg9LgXP65dbrBwE+vyYU4HrLksx/UsDy4qI7AJ
         MBDf7fo90bE4MzkesrhRRasjcIy15hJTiyDhg/YdsuglAFeHUFA9sk4xKID4GswHr6fC
         faCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844472; x=1798449272;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=uw5DP7KwNc5GBHlsOyiDZtaal+uSEwDWTe5xxHY7GTlKhCCMGfBX26MEILFB90g+Fo
         dcXvdESbWAjEILIcnVdchiw6nVHhLabJObBmtIsUCEoZ+Dk7fbRKt8bYihdJBsPhDbHw
         gpe5DsAsXw8HwitMKfAVJkblLCVG06fdat9jua2aI4ZbUgDl32VH4gT6E2L8Fwmezaaz
         diF+trKaQ30tXfa1MzvpCHvLiOfFYUTbqLZhk21ktzmR9+osnOPx5F/b3AusIDBQQXnb
         sEsMdDK3D0wRLXc9BJSDqGflMnq583cogdpNLfthVoKNNL88KtwsF0qb5KchzzVWJvws
         xEKQ==
X-Gm-Message-State: AB4q+uFVMlj9uMcIdsgRhV3+qPpX9+XwV/HHyTP7mP6LZWI0H9CQwtau
	9rwn8G2rWTnWxtEHeSLlIZmcEtHR/5wAWmRl1p2Z8nJDDJjIbE1+ha2GWsURkKdn1IRVrbmKa5r
	csQTYReu6vXOfKpgKTjGtOsmtkfMIjFz/ASDCZI2pQS6vMTFU7ukRNonKFcc72RHGtPhx
X-Gm-Gg: AZFdTZfl80mDsBgmbIW7abrLGGgaWY+rrAIXovEozwZAixOytyLlZz3NCuHCKypsTjr
	GQGH0J07zQAxrkOeqhs7sYA8kF5RUNIoAJ8UXspb0nyJZ0kB2AK17QztObgXJnBiO5E8g9kl643
	NKZim5Q10Fp9p91f35XNe5ps97XaUH5ZesF0J8OJf+Lj8X4mHFMTOcntyQto3hjxymAJw78Yslt
	i8VUof0/MKfU3IhVoocthOegEGjGFb1j0iO6MMAdI1kIYKwfmCSyxI6E9Ci2ocA33hh6UYhRFfy
	55zs2gsHSelD6nmoxYucBNgIkDggozXD1erx94y2+PSyxQ5upnxdGxnJry5u+NgbNvBeLiyFcGl
	jcHviXjmsqIBn+JFzWpY2R03ktnPnWehvP1rvCwgJUArUrg/HUhOR2CbGEfqDW0mCvGI/i+bJDH
	NK6WXkDHo1ea3/AF/5SSmfCSa9rPgW8kyUlW/p
X-Received: by 2002:a05:6a00:148d:b0:8f0:77d2:1bc3 with SMTP id d2e1a72fcca58-8f2460b0036mr4754176b3a.16.1797844471932;
        Mon, 21 Dec 2026 01:14:31 -0800 (PST)
X-Received: by 2002:a05:6a00:148d:b0:8f0:77d2:1bc3 with SMTP id d2e1a72fcca58-8f2460b0036mr4754139b3a.16.1797844471463;
        Mon, 21 Dec 2026 01:14:31 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:31 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 4/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Mon, 21 Dec 2026 17:11:32 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-4-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3eVwLaQoyDmx
 iUPzpE0T0mXSBm9LxPcsGdHFk9w+2+rzUW358dxRVR9ItCdp0CB+JQgGY7UrB1VZu9UK5R6PxH4
 gQEa3MyPmHNpFFT81mSSM8nVEWo1K+0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX91CFKFMSA2ue
 ueUInG9iij78lVuMKs2M2JLj6uRwf6eaN+jGVrkpLR3wXS9ZNeqhde/TCSjx7TtZCzrun7SUWem
 kQ0SuF0/Fa2/JmxRKb1a1+0wdAFvazLX3CCGIa4MMSNFs0nkN/LFfQlbEZyX/sbJmdTIzA7cpiM
 BOnJY7kj1w/262Xe+N8cl5GxJiJDFedqBBbOGUTYOgLLTq5ZQEhL/u6gk1bybvo3wX3LDxh6ISc
 qC9LIcj+wTGwfIl10Rv46arknrsci3EJ8k3YhKU31jhqns4MpCr2vdPZ7aq6AFH3MMipMuZfK/A
 anJ+66s6a3dDLVEze45u2G7I2PUXlFduLqeT6FmyicDxmAnX8l37WrRxboN64y7VgYEyIFA3mN0
 dqu2prLmsLduUdv+J8AoXkBRtvggRvK7FOqZHFCojS5CkFOwlCdensWzjWKfs0HHpzaXggo94ym
 JDudwtD1w4CuAVwzvLw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28edf9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: np2EiNq6rAcghO9vqfaDhTq1Bh0U6b_l
X-Proofpoint-ORIG-GUID: np2EiNq6rAcghO9vqfaDhTq1Bh0U6b_l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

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
