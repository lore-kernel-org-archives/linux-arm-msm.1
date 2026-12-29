Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527977;
	b=xrV36j3e/3buOJodfhcUH/iQSCP60pS8p7sbbWSIpxOXr9celNS2ZX6RO72mLJ4Aykch
	 eEVYLaV8uFf/99wKmwWgdhHIMVASMagCprjZgISXxLCqmpAH05YnZQES6X1rJZdQstT8q
	 h0X9nSkJ7uZEtcqtbGmG4ApiikwfMUnsJ9xDwVJHcvQL4+KeD3hbxgtEbhnzAO3rnvxXJ
	 X0rlkXhDJTsrUtMvq6fZQsdkO+lulAnEGK3V5tgaexCIXmKtALkgHVVq0k7jgcD/W7MXu
	 5wNqvTyCFoJ3jPp/1agaOUvDaradl674t34N7NITL1v1Xb6Lo4QtbgQJ6lWJntLez7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:X-Google-Original-From:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=;
	b=hgbU79a9TWlH9wAiN9C8BzYolSBFmm0ShjvUvffTR7MfmEn8XPf0aFHdCG6sCBFWmIr7
	 LQubI7uGT+cnNNBOiFlHb1CAft61dIMW8h1NTP0FGOZG6Yi/PSwowpRrDjsNTpYM4MZ3O
	 LHS59b2B4sC29qY8PJuyOZ+XvwTNPYzd2Has7XMd6DfA3K0NKFhc1u4TJOvENF1Z2BIcI
	 kL/93c4Rzp2Er2NWAHEYDifAVjP/DpZKw5vdzfaCpBmevZAkrewbPL6WJJjIy2z/uGpPb
	 g3m0JFAFPa44JrkgZrBAe6g0Zm8w2SI+JZJ5dA/86obAxNmYvgog0Dppqo6DLxxSNOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJ3PatLk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBxN3m1X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9E9606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJ3PatLk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBxN3m1X
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mgHQ1886027
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=; b=IJ3PatLkq5zFXH69
	XUhiVUW1tyMQVNzjSNKCmK0Il8rkKkO/aouLpFUXO7bytrtgod/2sWNlkpRJsZou
	bVecISeraELkobSIiZE22HgMeRbLss2dB1L8tstiFqGMIcWnJUBFLApXROAf5HmC
	DKUALfFf8sr3FJqWJ/KbF9egSJKazEMIjR+TGSqltSvCGiI4RhnyR4FNc1gZ4ln8
	M+Kr1eX/ncq9nrAupR+HLt/CK+RbUdgUH8OkCMDmV+VlvrJnNEY5I4oBZ7VhknvK
	5w+iRKh/dfFTy4GfGL4mCCUbjRWcBcnjmjPY4JPugv6+ZWhH9OMhXF08xo4KF8Ci
	3pJbvA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qhem9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:06:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so2566719a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798527969; x=1799132769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=;
        b=EBxN3m1X+AnnThReCrjOkZs72UEHcYc/8CbNrWrEULFU5vcu9JtpgebFLyTCj3DxBX
         hO4ND/Bs4dmQ5u2c2ngmTQSYGmed2O9F/XJzI9NaCq69Vi1Rps2ZfQQ7tdnSMLeFR+Dm
         eIqwfhcLTsKK34dDdUZnvjBJsMFIfIfsvsHcp2+bt/u2EneeSa+bIPrXBPnCjcgkLaag
         Dx76EQmLAr4ntyna+mO5vCD5+LcFCaWGarvfERuZyFfLA9zJnQgt7ETkdf+5jZRdy/0t
         7D+rZq8Wng0OpSpsl22njoyJDj8i0tvL16avFwJ70rmmXn6SshFq3LyCkHj8dxlYJD4H
         HYAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527969; x=1799132769;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=;
        b=yi2lefRC1ai2zKYI3qUFvI3GHvDTFTc80SVmGmAwepX2E3Y2g0usHk3HWZoxNi1Rd+
         FUKzZ5XrnaEpxZbykdHZBNVIO7OAkpzj4FvSqhUHElo10zGuN1UxRgg86S8eqjSuf3Ap
         y/R9XhZHoPnVJ43YJJiyyHtUNpmfJjJO8A9xEydm18K1qFmyjEluiJ5fLQ6T9W008xsM
         MooXjHNa7I/Iqn0bpEz9puaJbshV3wvqsDi8cVHcjIVRmdDhtWh9IWobPFd7BJe1jGKm
         BTN7OqoCzhSQO69ED9bsT3aTwJmnxlw0hB45BSBLvtmjmbEt3RWBmeB3MF19GYId/5/B
         4aPQ==
X-Gm-Message-State: AB4q+uF6x8xAQPhPVyjeYUqsP4NhV7zFV0LfCnBO7uX9XmAoD+J3e9sq
	jTsQhR85wqCf4JmzlrvjQa5RUqxebPuyB18TMc/AC+B8NnTne5ei55+S7xSRTrbVFf+0JfJLzZD
	iJAFQA21BdfaPxCeWNJ5/wxbdS/5PhbQM1TNx1lRyDJtkR9miwILVjnJorN+XN7HPxzZ4
X-Gm-Gg: AZFdTZdh2r7g9oxLp0T7YQPbIQmvKSpenm5BqWngEVt3WKUVTmT126XB9WGwvnfO4aN
	mt9ReMrc0dWwEmZ5KJMTxDeqpMgL0Ax0cp/7YpzSgNssWb+MCHlWjvk1eR026/z/8rnAiy+uhWY
	uBcvoAEJOp/auGCGoDK1HXv6/L5nFUPFuIki/3axJ2Mn9OLMDBbz7OxFFronCzjbByiJs6Gmgc+
	FaiDM2cz7/bVNbBwihIZGSnltU+WRHj0hRvk/18E0VNaxIKZvqpw2tPX4cLIKvZ6ba0eFwC/a6t
	4DszHdixGCe5UdkmxZg+zD/QrFGFffj6b1CBjpUkbzLPNcptdXyMhdXYDPMNwFG4KKxzfJyiy7f
	Dhp0q+IM1bREBYydYCn5wRBP1sm+6mSEnm8TD54achvEFLdv1RlgADUfYVsoNzCFPxMZKqLdXrA
	lM0f0D2emEhTzrzYijUQ==
X-Received: by 2002:a17:90b:384b:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3bbbb7db4bbmr18777738a91.51.1798527968689;
        Mon, 28 Dec 2026 23:06:08 -0800 (PST)
X-Received: by 2002:a17:90b:384b:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3bbbb7db4bbmr18777720a91.51.1798527968187;
        Mon, 28 Dec 2026 23:06:08 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm4886938a12.28.2026.12.28.23.06.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:06:07 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <73cfeb5a-b72f-4914-a475-161138898e2f@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:36:01 +0530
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
Subject: Re: [PATCH v2] drm/msm/dpu: program the source split order for split
 planes
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261228-pipe_order-v2-1-c85a42e00663@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261228-pipe_order-v2-1-c85a42e00663@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b335be1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W6ukPIWSZYgaht498E4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: ekyQostaaZiSHnU5nEPjjRG0Z2OeZ9pW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX+n0oRHIQIVUV
 D+/Au/gGol6flC0RPOpmCqkUEqw5DfwCVyI+wG5eISRHQy7PXbib8sEs0EOq3t5DrSb0S2v93BM
 fq31j2EfrWi9tKak8hNwALDM0l7J6TtesSb6bZCAvcB7YOCUTX9siVmig1JXJA8TYt34+RdKZJQ
 LEMzhuOSN6+Gj2U7xu7U3KruEywDW9Y4uyyrQXUR10Cml08AV5OZv5nclp1Tw+m3LBHLPRF5LyK
 jJ+Xab5JjqvtGClFcxsfQK0KUNVI9iBKnyDuVhSU6/qkK/4DueVTsFvoKcEegr5BDILyH/3guoZ
 GWT/qyMDYKNQofTy7G9M+U4VUU8pe4lz9Rw6xBw4oeEpJ3NP7KL9FJLQ0YGwQCr7HYpK80QspZ1
 5PUiS+hmPdspxsTzb2/m3fCnlr5aCCFwqLxSiTvm+ts6ND4FEXPJQWQdKn/N3o2X2nW5rg6eFXE
 hLbuiuAocngVjLJ8J3g==
X-Proofpoint-GUID: ekyQostaaZiSHnU5nEPjjRG0Z2OeZ9pW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX4GW8CsXvrqUi
 /qX5WXj5O0/zNoF1WWCMYitSpPSsF0/LwAOpNFE8DYu33I88oL6TUg8w6ZjboyaUbHeviScd0EA
 PPpEN5YqbwU6Tv8W7i65lxDBv7TyBjk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028


On 28-12-2026 14:44, Mahadevan P wrote:
> Program SRC_SPLIT_ORDER during mixer setup using the pipe index. Set
> it for the right source at an odd index and clear it for left and
> unsplit sources at even indices.
>
> Add the SSPP operation for both the DPU 5.0 through 12.x register
> layout and the DPU 13.x REC0/REC1 banks.
>
> Fixes: 8c62a31607f6 ("drm/msm/dpu: allow using two SSPP blocks for a single plane")
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> ---
> Changes in v2:
> - Drop the pre-DPU-5 SSPP priority patch, which has already been applied.
> - Use the odd pipe index to identify the right source instead of comparing destination
>    rectangles. (Dmitry)
> - Squash the SSPP operation, mixer programming, and DPU 13.x support into one fix. (Dmitry)
> - Link to v1: https://lore.kernel.org/r/20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com
> ---
>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c        |  6 +++++
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c     | 35 +++++++++++++++++++++++++
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h     | 11 ++++++++
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c | 14 ++++++++++
>   4 files changed, 66 insertions(+)


Reviewed-by: Jayant Shekhar <jshekhar@oss.qualcomm.com>


> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index b6ef9746c2fb..3d35b6938d95 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -443,10 +443,13 @@ static void _dpu_crtc_blend_setup_mixer(struct drm_crtc *crtc,
>   	struct drm_plane_state *state;
>   	struct dpu_crtc_state *cstate = to_dpu_crtc_state(crtc->state);
>   	struct dpu_plane_state *pstate = NULL;
> +	struct dpu_sw_pipe *pipe;
>   	const struct msm_format *format;
>   	struct dpu_hw_ctl *ctl = mixer->lm_ctl;
>   	u32 lm_idx, stage, i, pipe_idx, head_pipe_in_stage, lms_in_pair;
>   	bool bg_alpha_enable = false;
> +	bool src_split = test_bit(DPU_MIXER_SOURCESPLIT,
> +				  &mixer->hw_lm->cap->features);
>   	DECLARE_BITMAP(active_fetch, SSPP_MAX);
>   	DECLARE_BITMAP(active_pipes, SSPP_MAX);
>   
> @@ -475,6 +478,9 @@ static void _dpu_crtc_blend_setup_mixer(struct drm_crtc *crtc,
>   				pipe_idx = i + head_pipe_in_stage;
>   				if (!pstate->pipe[pipe_idx].sspp)
>   					continue;
> +				pipe = &pstate->pipe[pipe_idx];
> +				if (src_split && pipe->sspp->ops.setup_src_split_order)
> +					pipe->sspp->ops.setup_src_split_order(pipe, pipe_idx & 1);
>   				lms_in_pair = min(cstate->num_mixers - (stage * PIPES_PER_STAGE),
>   						  PIPES_PER_STAGE);
>   				set_bit(pstate->pipe[pipe_idx].sspp->idx, active_fetch);
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
> index b5e50fc1916f..f6ec883f9066 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
> @@ -84,6 +84,7 @@
>   #define MDSS_MDP_OP_IGC_EN                 BIT(16)
>   #define MDSS_MDP_OP_FLIP_UD                BIT(14)
>   #define MDSS_MDP_OP_FLIP_LR                BIT(13)
> +#define MDSS_MDP_OP_SRC_SPLIT_ORDER        BIT(4)
>   #define MDSS_MDP_OP_BWC_EN                 BIT(0)
>   #define MDSS_MDP_OP_PE_OVERRIDE            BIT(31)
>   #define MDSS_MDP_OP_BWC_LOSSLESS           (0 << 1)
> @@ -260,6 +261,38 @@ static void dpu_hw_sspp_setup_format(struct dpu_sw_pipe *pipe,
>   				 ubwc_ctrl_off, ubwc_error_off);
>   }
>   
> +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
> +				       u32 op_mode_off, bool right)
> +{
> +	u32 opmode;
> +
> +	opmode = DPU_REG_READ(&ctx->hw, op_mode_off);
> +	if (right)
> +		opmode |= MDSS_MDP_OP_SRC_SPLIT_ORDER;
> +	else
> +		opmode &= ~MDSS_MDP_OP_SRC_SPLIT_ORDER;
> +
> +	DPU_REG_WRITE(&ctx->hw, op_mode_off, opmode);
> +}
> +
> +static void dpu_hw_sspp_setup_src_split_order(struct dpu_sw_pipe *pipe,
> +					      bool right)
> +{
> +	struct dpu_hw_sspp *ctx = pipe->sspp;
> +	u32 op_mode_off;
> +
> +	if (!ctx)
> +		return;
> +
> +	if (pipe->multirect_index == DPU_SSPP_RECT_SOLO ||
> +	    pipe->multirect_index == DPU_SSPP_RECT_0)
> +		op_mode_off = SSPP_SRC_OP_MODE;
> +	else
> +		op_mode_off = SSPP_SRC_OP_MODE_REC1;
> +
> +	dpu_hw_setup_src_split_order_impl(ctx, op_mode_off, right);
> +}
> +
>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const struct msm_format *fmt,
>   			      u32 flags, struct dpu_hw_sspp *ctx, u32 op_mode_off,
>   			      u32 unpack_pat_off, u32 format_off, u32 ubwc_ctrl_off,
> @@ -636,6 +669,8 @@ static void _setup_layer_ops(struct dpu_hw_sspp *c,
>   	c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress;
>   	c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill;
>   	c->ops.setup_pe = dpu_hw_sspp_setup_pe_config;
> +	if (mdss_rev->core_major_ver >= 5)
> +		c->ops.setup_src_split_order = dpu_hw_sspp_setup_src_split_order;
>   
>   	if (test_bit(DPU_SSPP_QOS, &features)) {
>   		c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut;
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
> index 69d68cc916b2..9b9ea2e00a00 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
> @@ -236,6 +236,14 @@ struct dpu_hw_sspp_ops {
>   
>   	void (*setup_multirect)(struct dpu_sw_pipe *pipe);
>   
> +	/**
> +	 * @setup_src_split_order: program the position of the pipe within
> +	 *                         a source split pair
> +	 * @pipe: Pointer to pipe context
> +	 * @right: true if the pipe fetches the right half of the pair
> +	 */
> +	void (*setup_src_split_order)(struct dpu_sw_pipe *pipe, bool right);
> +
>   	/**
>   	 * @setup_sharpening: setup sharpening
>   	 * @ctx: Pointer to pipe context
> @@ -349,6 +357,9 @@ void dpu_hw_setup_multirect_impl(struct dpu_sw_pipe *pipe,
>   				 struct dpu_hw_sspp *ctx,
>   				 u32 op_mode_off);
>   
> +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
> +				       u32 op_mode_off, bool right);
> +
>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const struct msm_format *fmt,
>   			      u32 flags, struct dpu_hw_sspp *ctx,
>   			      u32 op_mode_off, u32 unpack_pat_off, u32 format_off,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
> index f8f96ad971d7..bdf1201d8134 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
> @@ -149,6 +149,19 @@ static void dpu_hw_sspp_setup_format_v13(struct dpu_sw_pipe *pipe,
>   				 unpack_pat_off, format_off, ubwc_ctrl_off, ubwc_err_off);
>   }
>   
> +static void dpu_hw_sspp_setup_src_split_order_v13(struct dpu_sw_pipe *pipe,
> +						  bool right)
> +{
> +	struct dpu_hw_sspp *ctx = pipe->sspp;
> +	u32 offset;
> +
> +	if (!ctx)
> +		return;
> +
> +	offset = dpu_hw_sspp_calculate_rect_off(pipe->multirect_index, ctx);
> +	dpu_hw_setup_src_split_order_impl(ctx, offset + SSPP_REC_SRC_OP_MODE, right);
> +}
> +
>   static void dpu_hw_sspp_setup_pe_config_v13(struct dpu_hw_sspp *ctx,
>   					    struct dpu_hw_pixel_ext *pe_ext)
>   {
> @@ -299,6 +312,7 @@ void dpu_hw_sspp_init_v13(struct dpu_hw_sspp *c,
>   	c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress_v13;
>   	c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill_v13;
>   	c->ops.setup_pe = dpu_hw_sspp_setup_pe_config_v13;
> +	c->ops.setup_src_split_order = dpu_hw_sspp_setup_src_split_order_v13;
>   
>   	if (test_bit(DPU_SSPP_QOS, &features)) {
>   		c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut_v13;
>
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261009-pipe_order-87a83717ac4c
>
> Best regards,
