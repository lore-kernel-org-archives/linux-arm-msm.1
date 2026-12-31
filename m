Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693262;
	b=eeZFddxwJClx044b2e0G8t7Iwd1dBDOf68ZOL3ld1nTS0n+CeEhpyUooI2EtWycyy+o7
	 /cFV2aFGUdIQvlelk7FZh5FqpZk05KsumjhNwGGTuaJXoMevS/MNI8GG2s1O3g3qcWQUi
	 hsY80eqgbnsxQfH/4ljlCe9qgvSH+Fuze6P3jWB7mY1lR8MJII/xZT95oC1Q9ekMoloCc
	 8zXf4OUjr7Tj8q2gLTjVswqrouV+ywnUyPwTHM4jO+qtAn88WqNTETKZLnJh6m0xf4O8s
	 8ZqUXGLYm4RLN+QDpp3P72QYfc/9gM1o+gNZYQSCoAbGLoX+qsfO99k+RnsF/+fmewA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iuKvMs+QJFdDxv3W7mkaMN7i5LW3ignHzVrHMKBKyKw=;
	b=ummZ5ixi2GjCd5t5to3M6JN2wjdn3nlLNCTdhwTEuzfsxVamzfyLyA6G0K1dOnRWzPOi
	 cPOKM/zZoTw2Ey3EvI6UId/Jn8KeVr5sqCpHjHY6YRacyl41BgkkBvGrT+Nau7ekNuX6W
	 +8494IXMNvJVekPJUTntQ6kdS3k3r81DmEeHM2ABhk16JZzmz0qwGgh/lUmUgChVx1uDQ
	 FKrZ9b4qvyjx8+OrmKgPiwigXZ9qzqQbB+LxUYRW80ScN1DB4j5NV4ExY/4CBGfMy3Z/u
	 whILzfB1NpnvLGsbFY/2FudnQ2A5bVs5kott1nea1SMh6hchGkxDN/780KrO3INJdvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DTIeSh5I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NEpU5azf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9084606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 05:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9084606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DTIeSh5I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NEpU5azf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26Hji3854495
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 05:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iuKvMs+QJFdDxv3W7mkaMN7i5LW3ignHzVrHMKBKyKw=; b=DTIeSh5IfM7Es8vp
	qV0v9V1GlJ8r7MztL0UOSZv+BDkoV3kmblDZclcjLJ/lrKHYpGiEwnKsR7HY4lIu
	oO0weMw8rnUKl6WD7FbeFpXa22dLEjXBKSd2sSp2WYwAX5phBYO/GB9QwdbdN+l6
	hdzfSRN899b4Z8GEkjAcCfHGjT1POzkHOppPJfQkKR54qV7Cb2B+ZfRRJ6POfbM1
	oD0tQdABEcN04asVaiYTVTu+Z7aP1pBYLEM3zxd1rXZ1tDii1LkIoTOgmJAMJx3M
	MtLliCUwhFuZE2u3EGa+5LlOLpJYNbxWWHGj3qvCyZlbmv7VPdjb/QYb9+xxhzrJ
	H6KEeA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx8vnk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 05:01:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so4751053a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 21:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693259; x=1799298059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iuKvMs+QJFdDxv3W7mkaMN7i5LW3ignHzVrHMKBKyKw=;
        b=NEpU5azfhyT8bD/K3msVmK95njnsGvpDnFP85Zhso/nsZBlJ9cghHAzddfCMOZ4Mox
         MfB5sCmaBHU2134e7/279dxgWWIuKCM+yKy4dpY7jScBNuuoa2RTcqBxDZZ6e0YUnx/Q
         GDXB9aPb2J+Keep1t9Kt5fNK++j1i/p0JIoO5x8S6qQEayExU1rA/25rSg/xyBR6/r54
         QZk0P4yIMljRDgn4Rt6pBwrNBDP6ittK5+rEYJ27GrGVmxl53Eh8ygfUJgUU1FafTVcx
         uFFW3pp7WCaTqog/402kb5ZNi5IpTEJHXTsniLx0bM8elQTSGbFP+F6SpfZWWTvr1BkL
         xlkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693259; x=1799298059;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iuKvMs+QJFdDxv3W7mkaMN7i5LW3ignHzVrHMKBKyKw=;
        b=a6WXGNV1BpoF55cFj4lZO9+ASKHRzfwf8X68rYu/Jjg8hCTwlEJInotRtah63DkkjI
         9JnOM55LJwXtKzl1bRqUFBvS4SGEkLqLRWUv+wrnYVNuVBGqfhC7WA1xRalrsChEoFug
         vW85UoFRi3GKaATXY9k9ttypSAq1ncbta/slbmYuNlyTTDNjTv/lDTvfSTiHViq7WQE/
         Vv0mmgZhKg0gSsTZ4ZlZfQ2jZ41RKMk0w66vBYU05ZSLnFXe9GLEsVX7drSUVNb3gz/L
         rVwpEr8rfZW4cSsden478ahkgjNkwU0KMvt5+KVX1gCor5MusK2NbHNGs4zFL0Uti/Z5
         uavw==
X-Gm-Message-State: AB4q+uG2RFihmfnpr9MjoxcEupr4Xdqbf57GO0hmTVVK+lqvVw0pKcyF
	z7VunB8bSSCGrYXhr7nw9j6OLvh8OolNDJwMvR+vwbmJY3XSdC4B1xvD+yiySjiolK3mblCl35B
	kIzSu78Ppk1Ch7ccy0W6v4vSu/cZiYQ7lEIXTvdAAPV0TqmOc4RKKjGrz0wl6naTCyqmb
X-Gm-Gg: AZFdTZecB1SRBDhrwEkebbDM0a+ruLOnIHSe7kiXRfcShwTWKQzuogjBr+UwjLZmqny
	XX51qzcFD8PdGJneN3YodzrTQi80JKhD1jIUpruzYNO24MdXBylSFVOTw+tOsjTOOepb/bviZCp
	q1PbJKHyadA5GEncfbmYNFzIZdpBWCbVGpE/5JOL3xrUcZES9cgnIw4DG2zxyRQ/baqPA73n2Rt
	cvf47o4sAn/sPHQi4RGD3WLihXLVb71ZN46OxaPIITKNB3Jz604jVwTz3T4u8OtTriuqBxpjdnO
	bXHsLl6vYYyrWrMwUjVafFynI87I8e3mup7lQRZLrknwe9kw09kJTbqkTH9vnJVis/uKW/qL8jG
	ACvQUTDbyoB1DQbDy+LjRuUZbUmELAiyHU1EMac8cND+kZC9aLQq7MTpYqWlHFLv+2WmdFFqM6r
	jYZ7nnQGU=
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3bbbb4a87a5mr21769557a91.42.1798693259137;
        Wed, 30 Dec 2026 21:00:59 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3bbbb4a87a5mr21769519a91.42.1798693258583;
        Wed, 30 Dec 2026 21:00:58 -0800 (PST)
Received: from [192.168.1.7] ([106.222.229.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm15617236a91.3.2026.12.30.21.00.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 21:00:58 -0800 (PST)
Message-ID: <201ca5a9-41ee-44b5-8bf3-7d0cd39ab085@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:30:49 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] drm/msm: Support for secondary GPU (A735) in Nord
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Shivam Rawat <shivrawa@qti.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: U7CbRQdp7ozZkWOA2waGGSPr6KVEq1Me
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXx2r40KypByv8
 8kdb6jV0i+xurDFUyv/z62gnXWV7wXv/h4nqs7Z+ypv+lKFEGjb8UZAjpLxnu+vIPlagV48tICs
 qfZ6/s9w1iPWaeszV30ckq5Ua///HuVTiWSkro2zNEOGfSFKYjUMVd4vpU0MlCOMtKO3ApzedXp
 DdVsWvyXaXIS1cy5HhZpI4ttzo952y8AIaadQ2qL0Ki8RLA3OEj4KQVi1Gyq5/8h0Oc1Xmru/WG
 JNrECmhojD/fHFr6/zsXdoRYg9oEQ4c11CfHnCwzeB1UMYVgVRaZxNh76ucvWMN68nz0RZ5p9vS
 tX/eEim4RqEERMlTXInVcCpUa7/aeJz6q3GuFvY1xOtjdh2OHVzP4S/ozB8YBHRfpIOOyfGHyL1
 vBHRaonwX42YUqX8qwQk/FJCzJQgCJ+uFTeFTy0QYwzzwD4jfjRuQPHyKuDUUZmBhh7VHDtnKtz
 GzBt2hOrRtIovLuWpcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX2kA+d0KsW837
 TXqqB5y/0+39Njoo2r9s4i7qV5VMSPU9WbB+wn00q1KXP80ay4gkZdv3QW06ZlRlHY4RmuP2xh8
 mALZM+3Z1JW4FKg8/NS7zzOh4e1umyU=
X-Proofpoint-ORIG-GUID: U7CbRQdp7ozZkWOA2waGGSPr6KVEq1Me
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b35e18c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Cmjjbik2D8U3HP66gifx1Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=e5mUnYsNAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lzQMcrWMri8b-x75wL4A:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019



On 12/31/2026 10:26 AM, Akhil P Oommen wrote:
> This series adds support for the 2nd GPU present in the Nord Chipset.
> Adreno 735 is very similar to the GPU present in Purwa (X1-45). Some of
> the external resources like GX rail, PAS ID etc are different compared to
> the primary GPU (A753). So, introduce a new ADRENO_QUIRK to detect and use
> the alternate resources for this GPU.
> 
> Initial patches in this series are a few fixes to move static variables to
> per-device GPU states. The remaining patches adds driver and devicetree
> support for the A735 GPU.
> 
> Mesa & linux firmware support will be upstreamed soon.

Both Mesa and linux-firmware support have already been merged:

1. Mesa: https://gitlab.freedesktop.org/mesa/mesa/-/commit/19c877f9b75a65baf736b5ceda7445617a1b019c
2. Linux firmware: https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/qcom?h=main&id=0bee5f744b964755f446bc2b1afe30b598d97325

-Akhil.
> 
> The driver and dt-binding doc patches are for Rob Clark and the
> remaining DT patches are for Bjorn to pick up.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---
> Haritha S K (1):
>       arm64: dts: qcom: nord: Add Adreno a735 GPU cooling
> 
> Shivam Rawat (9):
>       drm/msm/adreno: Track zap shader state per GPU
>       drm/msm/adreno: Add a quirk to identify the secondary GPU
>       drm/msm/adreno: Use a different zap shader PAS ID for the secondary GPU
>       drm/msm/adreno: Use a separate Gx rail for the secondary GPU
>       drm/msm/adreno: Add support for Adreno a735 GPU
>       dt-bindings: display/msm: Document Adreno a735 GPU and GMU
>       arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU nodes
>       arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
>       arm64: dts: qcom: nord-ride-embedded: Enable GPUs
> 
>  .../devicetree/bindings/display/msm/gmu.yaml       |   5 +-
>  .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 103 +++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/nord-ride-embedded.dts    |  24 +++++
>  arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 +++
>  arch/arm64/boot/dts/qcom/nord.dtsi                 |  87 +++++++++++++++--
>  drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |   4 +-
>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  21 +++--
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |  11 +--
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |   1 +
>  drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  95 +++++++++++++++++++
>  drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |   2 -
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c            |  22 +++--
>  drivers/gpu/drm/msm/adreno/adreno_gpu.h            |  15 ++-
>  14 files changed, 367 insertions(+), 36 deletions(-)
> ---
> base-commit: 546307c6c6473bcfb27624f046b71dad4f017313
> change-id: 20261231-nord-gpu-2-a157851c7df9
> prerequisite-message-id: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
> prerequisite-patch-id: 19eae4ebba9eb7c93da0e670d079d6bfe2f7abe5
> prerequisite-patch-id: c5132007b9278401875f21851fb16c96c6b079f1
> prerequisite-patch-id: 01f6f94a2887d2217b5e27b84638f8ee375070ee
> 
> Best regards,

