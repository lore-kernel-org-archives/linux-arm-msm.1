Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630325;
	b=HqvJCyYN2ejCz4j66AwMGQLgjGop8YRGhQsY0650py0e1z9/FSuPS9odg3VO0+2aB4gd
	 7ZZ4VYBRsxO04DbKXXonr+ZTEg+SScxdSQ/nl7MEA+Ec+az0yz/B/oZEdMGeZtWGp48y8
	 rDceTAyM6MPNA4YwzFD88TJ8++8jpnUFGrTZZgfp3B56WkmtCN9senA51m3tZs7tBpWPR
	 A5Pk/lWE4S1+yTBFLChG9FKZihQF5xvor3D37pPjsSZKoUTWyOm9Eys4RCad21odsdHQk
	 MKGEinUoRVVPKRhVmDaD7SgHbNj1AaVl+zqfxRV8tJQgUXEFKz8rfr4TYdoyk8wd13A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=de5mlGD3sqdc/cYrSJ+nmo5yyr/jGY4QjqxOa8jvYOA=;
	b=BcJPRSV4xCXTpjzbfZHgeSlnf0Fy1QFIegrtInRPVELJOnpG8X05qE5Pa7DM4uNB4cxc
	 Gd68elbg/JV/G5ROTmNaenxunXfrNEOa6r1o2i1JAe9zYFZr7fQj5bR5aaxOeDv0vMRgf
	 c06goSilxg8eM+Zu2E7uItRbvX7oLMYJjhzj2nQW3/fe6JNPAg8VSHtkpSfJvsvobJqFo
	 6k89jWC4FzNX8JsIF3aXBNJAaL7NZEsonVRvCKLn1B+Mfo8rfZvdgwaVbIPYEk1eSSsUI
	 Ftlbjp4RfLbJpbnHx2nY42NTBqs/uThpl1bsOwi0OlMul8USlIHjaftp3u85CB3AA7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XPytWp/f";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPMU0U0P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92023606A326
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 07:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92023606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPytWp/f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPMU0U0P
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kQMg333808
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 07:58:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	de5mlGD3sqdc/cYrSJ+nmo5yyr/jGY4QjqxOa8jvYOA=; b=XPytWp/fDfWni5K7
	5+tZdNCCsn5b78yFCTG/nzBI6lQSuZsUVc29nzsjuWNLq5OSdn9719xDQw50zajX
	3i24A4cTQe+wyfgO5OJVz5q7uNJuH/RW9q+M0ALpUEfY/tg9x2ybBaB7SJhr3CmN
	zDIipsFyKNd1krKkNUzPkgWlCLlYOucgloqpCrut4FTBAEOBzgKBbh8wbNMFfDhl
	7fHCUm7yWru2utnskKaXtG9ibtaJriwdaW7KDulB6oCOAHtwwua0ierPfAgbRBBY
	TtIvOo9ydBokAtPCSzc26vih/msmqX+pbZxnkLrd+091SyV5OaTAwfYTzyQJnmW2
	fOQ8TA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gep3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:58:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so2659591a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 23:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630322; x=1797235122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=de5mlGD3sqdc/cYrSJ+nmo5yyr/jGY4QjqxOa8jvYOA=;
        b=YPMU0U0Pq2eYiODkdvF+iwEUDibCH0+N0+3L+TXgK30k7V3MTlpIdTfWKKmdtfkQRQ
         58RdkkbFu7SSU9hcvGrmxTI/Sl5jIlHfEKecwajUpcCS7zjO/7ZEF2ffidBDRYr8di98
         PaWkdyiGO/mdjwkaOIjyth+mTHpbl+RU6eP7KiMPDoq2ROFxREgaj6KyIJ4nCDTr6nNJ
         601en1oIezUx4GvNl2Cag+Hljer0+i53uMtBxAba7yiQajdlc8Ic+rIUgg3bB+Lp3wt5
         h6I99HquMQYV8qgMj/mwfT3CY/9PgsuqE5Wxn2BK3fwZRfZaIdIeYTOpSGswN6iadD1J
         yBVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630322; x=1797235122;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=de5mlGD3sqdc/cYrSJ+nmo5yyr/jGY4QjqxOa8jvYOA=;
        b=JxFTLl8paO4Fqtj2UFhUTL8khd7hYUi5ePsZvMMX93MbsNak8s4+BM6dfD4nrv/0Pg
         lNpNVrdUpve/dQNFa3pXnwWMOsBg3aTJjZvQWNrPIHmbRUMDXzx9qnnAePl5ZTqDR/n2
         S8CbvsGXZF80ezl6QL/efOQdGgQ3Koa06cIDrusqoSFVi9RbgspwukOElrjSfsCnL4x+
         fOG16qPkXJy3L6/JAbTHP5ZF4dc/gTDtHCACgh/IlSGB6S3YSoNzKO1RVVDmT2d+eqrf
         ppLSgmKDsUejA7yVmHyovB9V6TBv3tHFtN/dtYmdgVjXz49eR0W0qtDmr0X63ZlNvVsf
         Z/hg==
X-Forwarded-Encrypted: i=1; AL+hErHG2gCgHARlpfyQFvNg9lD7gtbvr9OtiCf9fFRW1RDwQ6m5dztYl5p1Lfg8WVnPs5zcxT1te+oFu3bKkhQN@vger.kernel.org
X-Gm-Message-State: AB4q+uEdJVjkqHtw6th5PB8XP4tsFv7wZT/zdTUhi1lcTnVrGK+XX2jQ
	6mLwMuimtvXu8eYYvXu90W7NPIOKIbkh7NUq4aIbROHmSQlOukGyMhleV10RncoZZ3zS2Wzm5j1
	njMmP7afBlK5kioMnD7LO5huTgKV3gapmLG15aRj6+ispF8HNJ7dL0VGkyUL9juXCnENX
X-Gm-Gg: AZFdTZfZArtOIe9Ohrq9ohZOkKXnR9PF4oaDunFXq5Jd1lRtE77GUvAeaVJheq4bY8t
	pYK2KPpM09OITr0JfwSBZ6ecixnQkG30nTs0rSMRyPMnYlnnrUxGc/FrCjLgNviiZJE56LsgVEs
	yg4zX4GZd8S4WqjNyjjRto7ROS7YOSvUJ6ylv0gd0ywLqSKX710VP/TswVGv1eL1DKC24//Awib
	D1/Aw7vxihVbgQnQSDhy0ak4V5Fw/6l46ONxblbnsHsLVvyED83Drv+MDYboYncbnqJ5Ww2Q5SM
	Z9m5I6qrVQzYl/we5F2Ic//MwKfLRFKJJTUCM+sMGw3iGd630iRYA+Q9JEII+dBkN/Y2KJft0IS
	qyK++XFf4Hb/QexV79LU5XJf8BXbFDWomYL4TufkiIv6fNpwNi4Xlo1DWxkZMx+kEsLsHQPHjbz
	0UEcY=
X-Received: by 2002:a17:90b:1c8b:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b5e06a7755mr9112910a91.58.1796630322044;
        Sun, 06 Dec 2026 23:58:42 -0800 (PST)
X-Received: by 2002:a17:90b:1c8b:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b5e06a7755mr9112900a91.58.1796630321543;
        Sun, 06 Dec 2026 23:58:41 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc55a47sm15853690a91.13.2026.12.06.23.58.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:58:41 -0800 (PST)
Message-ID: <5e48a530-788b-4996-984f-a953bc433da6@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:28:36 +0530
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
Subject: Re: [PATCH v2 02/13] media: iris: translate Gen1 profile/level to HFI
 enumerants
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-2-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-2-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX4usWpzquY7dQ
 knGalIx9s0L3w/oHhwp4AC/LXTBqEumcJXKdd6W26p7xVL6t7RJplANCQJOndAs7uPRaoiOkDp1
 Nbxn2at/d+UImbL6p6p4to7410LHrS9e1VPUuKJAoXsGChQHa7gK7Z5fvUvDmuPqrLMzFND/VqF
 Ag0vMeil9uz1Iqva3tpkLSfmX5LKwACQpOnFKNR2GLDFJo37r0is/2CkrgwscU8dBmwT+HfDV1L
 fbmeKRfg0ReD7gG5R1aP6HaPqwMeF/GuKfq/lWI08wpBwmX7VXRRpqMcdr3lRKC59IuPZzT+m1W
 P4ks5OzOp2HZwqgqmeBrF0NhOZHrjaYDodfZ2RICtZVqbYPq3FMlA9YzaaQBZAaGbwV07Uau2Fb
 MrS7RfYAqctOO2jTLnAZzF+L8pqoGJslTlUm9sFxu4dhBB/rnaGfPDPxzOwq+8c3bhFM7FxOaGo
 FGAo52Xpits80k2ip3w==
X-Proofpoint-ORIG-GUID: Mg8hiizvGxun4rvD5E7B8IbBRkU3W9wp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXz6/Pf1/3rr/W
 ih5aD0v+TO0Jvq5+QJ4kasQW2ukX2NO2nkxN/pahns09ossphoEteZykQIG2gTQKXFl1Xt8arW6
 1eC30EAyEst5ip08HYk+rHX8nO3ue8g=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b166733 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Ckep6ZkpY1ZN3z8WTuwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: Mg8hiizvGxun4rvD5E7B8IbBRkU3W9wp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The Gen1 firmware expects the profile and level in the
> HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT property as HFI-specific
> enumerants (a one-hot bitmask), but the iris driver passed the raw V4L2
> profile and level values straight through. Only the V4L2 H264 high
> profile happened to match its HFI value (both 0x4); every other profile
> and all levels were programmed with a wrong value.
> 
> Translate the V4L2 profile and level to the HFI enumerants per codec
> before building the property, mirroring the mapping the venus driver
> performs for the same firmware interface.
> 
> Fixes: d22037f3fd33 ("media: iris: Set platform capabilities to firmware for encoder video device")
> Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     | 109 +++++++++++++++++++--
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  44 +++++++++
>  2 files changed, 144 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index 47e9147a9b6d..ba0be31efa00 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> @@ -479,6 +479,105 @@ static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
>  	return -EINVAL;
>  }
>  
> +struct iris_hfi_gen1_id_mapping {
> +	u32 hfi_id;
> +	u32 v4l2_id;
> +};
> +
> +static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_h264_profiles[] = {
> +	{ HFI_H264_PROFILE_BASELINE, V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE },
> +	{ HFI_H264_PROFILE_MAIN, V4L2_MPEG_VIDEO_H264_PROFILE_MAIN },
> +	{ HFI_H264_PROFILE_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_HIGH },
> +	{ HFI_H264_PROFILE_STEREO_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_STEREO_HIGH },
> +	{ HFI_H264_PROFILE_MULTIVIEW_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_MULTIVIEW_HIGH },
> +	{ HFI_H264_PROFILE_CONSTRAINED_BASE, V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE },
> +	{ HFI_H264_PROFILE_CONSTRAINED_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH },
> +};
> +
> +static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_h264_levels[] = {
> +	{ HFI_H264_LEVEL_1, V4L2_MPEG_VIDEO_H264_LEVEL_1_0 },
> +	{ HFI_H264_LEVEL_1b, V4L2_MPEG_VIDEO_H264_LEVEL_1B },
> +	{ HFI_H264_LEVEL_11, V4L2_MPEG_VIDEO_H264_LEVEL_1_1 },
> +	{ HFI_H264_LEVEL_12, V4L2_MPEG_VIDEO_H264_LEVEL_1_2 },
> +	{ HFI_H264_LEVEL_13, V4L2_MPEG_VIDEO_H264_LEVEL_1_3 },
> +	{ HFI_H264_LEVEL_2, V4L2_MPEG_VIDEO_H264_LEVEL_2_0 },
> +	{ HFI_H264_LEVEL_21, V4L2_MPEG_VIDEO_H264_LEVEL_2_1 },
> +	{ HFI_H264_LEVEL_22, V4L2_MPEG_VIDEO_H264_LEVEL_2_2 },
> +	{ HFI_H264_LEVEL_3, V4L2_MPEG_VIDEO_H264_LEVEL_3_0 },
> +	{ HFI_H264_LEVEL_31, V4L2_MPEG_VIDEO_H264_LEVEL_3_1 },
> +	{ HFI_H264_LEVEL_32, V4L2_MPEG_VIDEO_H264_LEVEL_3_2 },
> +	{ HFI_H264_LEVEL_4, V4L2_MPEG_VIDEO_H264_LEVEL_4_0 },
> +	{ HFI_H264_LEVEL_41, V4L2_MPEG_VIDEO_H264_LEVEL_4_1 },
> +	{ HFI_H264_LEVEL_42, V4L2_MPEG_VIDEO_H264_LEVEL_4_2 },
> +	{ HFI_H264_LEVEL_5, V4L2_MPEG_VIDEO_H264_LEVEL_5_0 },
> +	{ HFI_H264_LEVEL_51, V4L2_MPEG_VIDEO_H264_LEVEL_5_1 },
> +	{ HFI_H264_LEVEL_52, V4L2_MPEG_VIDEO_H264_LEVEL_5_2 },
> +};
> +
> +static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_hevc_profiles[] = {
> +	{ HFI_HEVC_PROFILE_MAIN, V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN },
> +	{ HFI_HEVC_PROFILE_MAIN_STILL_PIC, V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE },
> +	{ HFI_HEVC_PROFILE_MAIN10, V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_10 },
> +};
> +
> +static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_hevc_levels[] = {
> +	{ HFI_HEVC_LEVEL_1, V4L2_MPEG_VIDEO_HEVC_LEVEL_1 },
> +	{ HFI_HEVC_LEVEL_2, V4L2_MPEG_VIDEO_HEVC_LEVEL_2 },
> +	{ HFI_HEVC_LEVEL_21, V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1 },
> +	{ HFI_HEVC_LEVEL_3, V4L2_MPEG_VIDEO_HEVC_LEVEL_3 },
> +	{ HFI_HEVC_LEVEL_31, V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1 },
> +	{ HFI_HEVC_LEVEL_4, V4L2_MPEG_VIDEO_HEVC_LEVEL_4 },
> +	{ HFI_HEVC_LEVEL_41, V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1 },
> +	{ HFI_HEVC_LEVEL_5, V4L2_MPEG_VIDEO_HEVC_LEVEL_5 },
> +	{ HFI_HEVC_LEVEL_51, V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1 },
> +	{ HFI_HEVC_LEVEL_52, V4L2_MPEG_VIDEO_HEVC_LEVEL_5_2 },
> +	{ HFI_HEVC_LEVEL_6, V4L2_MPEG_VIDEO_HEVC_LEVEL_6 },
> +	{ HFI_HEVC_LEVEL_61, V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1 },
> +	{ HFI_HEVC_LEVEL_62, V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2 },
> +};
> +
> +static u32 iris_hfi_gen1_find_hfi_id(u32 v4l2_id,
> +				     const struct iris_hfi_gen1_id_mapping *array,
> +				     unsigned int array_sz)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < array_sz; i++)
> +		if (v4l2_id == array[i].v4l2_id)
> +			return array[i].hfi_id;
> +
> +	return 0;
> +}
> +
> +/*
> + * The Gen1 firmware expects profile and level as HFI enumerants, while the
> + * client provides raw V4L2 values. Translate them per codec, mirroring the
> + * mapping performed by the venus driver for the same firmware interface.
> + */
> +static void
> +iris_hfi_gen1_profile_level(struct iris_inst *inst, u32 v4l2_pf, u32 v4l2_lvl,
> +			    struct hfi_profile_level *pl)
> +{
> +	switch (inst->codec) {
> +	case V4L2_PIX_FMT_H264:
> +		pl->profile = iris_hfi_gen1_find_hfi_id(v4l2_pf, iris_hfi_gen1_h264_profiles,
> +							ARRAY_SIZE(iris_hfi_gen1_h264_profiles));
> +		pl->level = iris_hfi_gen1_find_hfi_id(v4l2_lvl, iris_hfi_gen1_h264_levels,
> +						      ARRAY_SIZE(iris_hfi_gen1_h264_levels));
> +		break;
> +	case V4L2_PIX_FMT_HEVC:
> +		pl->profile = iris_hfi_gen1_find_hfi_id(v4l2_pf, iris_hfi_gen1_hevc_profiles,
> +							ARRAY_SIZE(iris_hfi_gen1_hevc_profiles));
> +		pl->level = iris_hfi_gen1_find_hfi_id(v4l2_lvl, iris_hfi_gen1_hevc_levels,
> +						      ARRAY_SIZE(iris_hfi_gen1_hevc_levels));
> +		break;
> +	default:
> +		pl->profile = 0;
> +		pl->level = 0;
> +		break;
> +	}
> +}
> +
>  static int
>  iris_hfi_gen1_packet_session_set_property(struct hfi_session_set_property_pkt *packet,
>  					  struct iris_inst *inst, u32 ptype, void *pdata)
> @@ -582,15 +681,7 @@ iris_hfi_gen1_packet_session_set_property(struct hfi_session_set_property_pkt *p
>  	case HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT: {
>  		struct hfi_profile_level *in = pdata, *pl = prop_data;
>  
> -		pl->level = in->level;
> -		pl->profile = in->profile;
> -		if (pl->profile <= 0)
> -			/* Profile not supported, falling back to high */
> -			pl->profile = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH;
> -
> -		if (!pl->level)
> -			/* Level not supported, falling back to 1 */
> -			pl->level = 1;
> +		iris_hfi_gen1_profile_level(inst, in->profile, in->level, pl);
>  
>  		packet->shdr.hdr.size += sizeof(*pl);
>  		break;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> index 6981e6e84fd8..699f22cc7255 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> @@ -17,6 +17,50 @@
>  #define HFI_VIDEO_CODEC_HEVC				0x00002000
>  #define HFI_VIDEO_CODEC_VP9				0x00004000
>  
> +#define HFI_H264_PROFILE_BASELINE			0x00000001
> +#define HFI_H264_PROFILE_MAIN				0x00000002
> +#define HFI_H264_PROFILE_HIGH				0x00000004
> +#define HFI_H264_PROFILE_STEREO_HIGH			0x00000008
> +#define HFI_H264_PROFILE_MULTIVIEW_HIGH			0x00000010
> +#define HFI_H264_PROFILE_CONSTRAINED_BASE		0x00000020
> +#define HFI_H264_PROFILE_CONSTRAINED_HIGH		0x00000040
> +
> +#define HFI_H264_LEVEL_1				0x00000001
> +#define HFI_H264_LEVEL_1b				0x00000002
> +#define HFI_H264_LEVEL_11				0x00000004
> +#define HFI_H264_LEVEL_12				0x00000008
> +#define HFI_H264_LEVEL_13				0x00000010
> +#define HFI_H264_LEVEL_2				0x00000020
> +#define HFI_H264_LEVEL_21				0x00000040
> +#define HFI_H264_LEVEL_22				0x00000080
> +#define HFI_H264_LEVEL_3				0x00000100
> +#define HFI_H264_LEVEL_31				0x00000200
> +#define HFI_H264_LEVEL_32				0x00000400
> +#define HFI_H264_LEVEL_4				0x00000800
> +#define HFI_H264_LEVEL_41				0x00001000
> +#define HFI_H264_LEVEL_42				0x00002000
> +#define HFI_H264_LEVEL_5				0x00004000
> +#define HFI_H264_LEVEL_51				0x00008000
> +#define HFI_H264_LEVEL_52				0x00010000
> +
> +#define HFI_HEVC_PROFILE_MAIN				0x00000001
> +#define HFI_HEVC_PROFILE_MAIN10				0x00000002
> +#define HFI_HEVC_PROFILE_MAIN_STILL_PIC			0x00000004
> +
> +#define HFI_HEVC_LEVEL_1				0x00000001
> +#define HFI_HEVC_LEVEL_2				0x00000002
> +#define HFI_HEVC_LEVEL_21				0x00000004
> +#define HFI_HEVC_LEVEL_3				0x00000008
> +#define HFI_HEVC_LEVEL_31				0x00000010
> +#define HFI_HEVC_LEVEL_4				0x00000020
> +#define HFI_HEVC_LEVEL_41				0x00000040
> +#define HFI_HEVC_LEVEL_5				0x00000080
> +#define HFI_HEVC_LEVEL_51				0x00000100
> +#define HFI_HEVC_LEVEL_52				0x00000200
> +#define HFI_HEVC_LEVEL_6				0x00000400
> +#define HFI_HEVC_LEVEL_61				0x00000800
> +#define HFI_HEVC_LEVEL_62				0x00001000
> +
>  #define HFI_ERR_NONE					0x0
>  
>  #define HFI_CMD_SYS_INIT				0x10001
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
