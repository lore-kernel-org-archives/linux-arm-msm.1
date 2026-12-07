Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630475;
	b=UaKbR1GXV4TLdNUv+1m1oC+h2nQDy9vZe6GYj6lsdsxEApciMbv787qWsBfE0cHb/toU
	 Sn1sepK08hYh8MGTPOtrB1lttepD1ruGpg+zHC6LRh0f4k6EyucX/XGytmFASyYYbesAj
	 rIY5a2ZUsSv4/xHbrdk1GgleqX/Ofaa+PxWr51ZHjwaUmjzJPMrwUn11R0qEGGz8ZMDXN
	 CD8AXvub1bLIiZMP8kqZlYAZLrtgmtk3gHJ0y3gFuS8wytIj4Nk9R7F3AO2TLlNA8/Caz
	 Ybs86sH41128nWesU2NABvycpw39kwk3iHttucxzpUaVrcjgR4qly0YDJnbcbze4voQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PoL0jxNBoCDvsKkcQYzEVohlKnykYZ2kqe2DWBuMwu8=;
	b=r68CdJ2iCvqNaALwRoalPiZNrx8rs+C7snlG24pY1e8o77y8Ik/6D9zz07WtBgj3T4WN
	 F2kftZ3MFiaIv11DiotZb7wO0tSZPtsyvhCILfL6VjKsV7Bnum15VGBAaWPX9qM4TKn3Z
	 kD2vML8+wF7vS7YP0tXjD3FPYgBBKQiQJDHmCCJm0Cw25jGCafyGxN7zIpMUo/UdjxRHj
	 K2qn4sKhzeKwAWLGo92tBYsm0FG+EsHCVTRTUjCZgRqgExMDKlBJ0RgxsSlolP9EqxM+E
	 WBRaD3EQ3xDHa7R/JklWGYnm2/KGpNd6vK7ABEQmc9kDluGQH+dwp/Tb+AgokqagHzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDZ4UFqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXPO8QPh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D38D606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D38D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDZ4UFqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXPO8QPh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0N4904282
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 08:01:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PoL0jxNBoCDvsKkcQYzEVohlKnykYZ2kqe2DWBuMwu8=; b=kDZ4UFqPY/PPR6hY
	yHEF4S8167kn2bod9/AV+iRBfv4VZ4UBRDudBrUudu4V5a+WAMC9GvVSwuWwP3v+
	NvrRKK8axkhEgiRt+DtqRvXZHSXJbhAP7DxPkOm/PVioLIMrAdkahY+MFQ9erPKv
	hX9Hn+XKADvsxLn/3W9lNxBZ4NooOVNPq9ycvdm0UEBygDok1mzzJukdxx/vpMYh
	cZotpTm4mxDLhmJGPA4v3nRgwRpxuaEgYqxUFCGOk9Nd432K1f+f063TQ5oM1q0f
	JpESmECcM0CCBwN/U2B05zundmikqliL1tLoHWGP9lhaS7LpKd+YWNyLPZJfR8bE
	jtyt5Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxeqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:01:14 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so844179a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 00:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630473; x=1797235273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PoL0jxNBoCDvsKkcQYzEVohlKnykYZ2kqe2DWBuMwu8=;
        b=EXPO8QPh5tNZhvZ4HVnBKqXK++ojmRFquNP+TBtn6i2MblE9P0mgblohrcp20TxFkC
         S3zTg5D0pP6j44r7aZmIPJwETiFvzUC0WsTRMBGWE61sWGlRMlj1R9JCHl8G4mouegfG
         re8P0JbgKocdo+OrzhXfSfX63/lkoU7HpbdI8W563QEYLYk72yxJNu7U13pR1mP8d6Zx
         K6akBc2oz36KQjOPtNpoQTVQ0XCbzPk5urKgvrzZ2QR/Gu6oMQ4etmhDGaJjg2GCYvKx
         j0f83fkLAzd/18dcPdpjSI7RPCHS2Fu10jdPElkDsqb2KdL35IfFsqZplhNAYg0LdjEe
         xdjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630473; x=1797235273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PoL0jxNBoCDvsKkcQYzEVohlKnykYZ2kqe2DWBuMwu8=;
        b=Ns4QMm9QFNoNVFONmhsJ0lDw95mEiz+lvrHC98N2JkDOAU1qxkB5wX5po+5NHJj0yJ
         MqlxdqNsFvnNmz3S6Joznd0s0EQxUz9ErjOKicfKZzYk/qpigGnA6DcdJlWrQiu8dyRK
         31JmfCyfeu6iHVJB82j0wlYIVFv9U5Xxqbm9/fuLa5sr+RhCD5cKsQmjjvFA0pCnE3Fr
         L0RQmhquWV4GuP7FH+zseUm0Oq6KPBb8kFfGWQj6lqXhiAD/iZV7aiRtHlp4iye0j9QX
         d5eDxKXc9JbCyImuXofdZvvq6Emdf6NnZgbzmbWtFJAPHU2aBt2OdaGCLder6Ebg8H9a
         UAqg==
X-Forwarded-Encrypted: i=1; AL+hErE1oazIB9E0YEJXmrLXBdaKFCwTojQLPMxW8rJsvhoXN/FyjQhKH3NxApAlXO4d/B4Uu8zqHIp6aNR/GvlK@vger.kernel.org
X-Gm-Message-State: AB4q+uErgmN2W1f6w+7W5+bF2GGfaQ0gnWP2+BQGTvACa21vhgXQAenB
	l1YpVMDUS6J2Fvxb0uhqBhryfIxvUQrJzb1t3MsuC/VvK48hwd9K/jLafCd22zBKxCIFl4MeUd8
	lSwoYGNMcc36Ouplt+AX401Wzz+je2zmLNqF2XAUcJPJYa3xPhKbzwaZ4mokpHKMbqlou
X-Gm-Gg: AZFdTZf35IObpGMghN9s6m51OoYBHIuJfslB6zyddP3wnWL+3tjkUxNJjZtpVHJYT2v
	8oMbfMcNLP9eF+eVXejE7QHX8T21FQ3BOl7C2fRPo/MHYx+3YZ3h94+VwxlDxPB8sLNkcN0oDi8
	cMgifZvXHqjTYNM0RZOYZBvT/8B7p5p6jwuMUSt0jPZWLKqCd+FIDWbg+tq6RgOizTpu6lBmw8d
	Jr1gIYl/7Jb/aTZHcdlhiSy+wb+fC4HXUHb92goCpEXfNt1lDijgk64Z8Sqdedxkci0fWzBQ9Nc
	EFWXXsCX7akOXq0D/b5KUJC5uUJs9KttT71taFOMk04y/Ypabof/cUKZvPbaUgKDNWb5BHw/ahv
	hui0vVcZtvsrbRw5L2j6ZFlqL6as6F/I4S0Cix+hjTke31z2NFAkNQv4DKjsEKvUVnmEyVraDm/
	A97sY=
X-Received: by 2002:a17:90b:3808:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b5e06a9360mr8199628a91.36.1796630472654;
        Mon, 07 Dec 2026 00:01:12 -0800 (PST)
X-Received: by 2002:a17:90b:3808:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b5e06a9360mr8199597a91.36.1796630471969;
        Mon, 07 Dec 2026 00:01:11 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm14346637a91.7.2026.12.07.00.01.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:01:11 -0800 (PST)
Message-ID: <3213663b-cc92-4393-a72e-38cfb5f82cd7@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:31:07 +0530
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
Subject: Re: [PATCH v2 09/13] media: iris: add MPEG1 and MPEG2 decode support
 on Gen1 firmware
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-9-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-9-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9CwWxr-Ha_mcHPHsmSh6TsSXOoJ1DJSr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX3LLk7p0rAWPF
 tmy9i0QfpQH3zTzD9ekGjMqKr937jzAwtYb4UHMTNDkYV98t9kBcCd6bG8nyRAPipB+38+ef0DR
 PUeRsXaAylduhWQW12uKPPYfsW6nXXi6so61qPb956mTzJR4BXEhdKCNtwgZZbPVpJPNoUs5XfM
 gb9eqA7cpDgyGBqGQ+xh1pOGLdgETkn/GKi/YwM1O/BiYgCEl+LwNJrz2hmSm59IO9KCAqtoCuE
 GHjDwIVTYZeDMdavgaI//ZrgV0EsFh+uw9A2Modebt3zstLqxT4DEFocEogLKjqy1zvTQsCntxr
 8w4FwDCzEel9cx1BmGr5XZMUafvF2qta1tFF9eIfS9ebZSTE98Bo34LsYDrtwvq8QEcjIQPp0i0
 nKggg3lqz/SCT8UDKgnwcWJOXAmCaB88c5XMJ06rLIBJhtJkg+ZQHRsXs5taHMkELrU8KnP3KT9
 stPFDeq6v39suHlURfg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b1667ca cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=uXTI3-h7oYcpb-3AfdIA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: 9CwWxr-Ha_mcHPHsmSh6TsSXOoJ1DJSr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX/mC9o2KhMYNa
 SXCCphNQCiHSNmZX1UAstC9jrGzzwQclJhLGoDMGVAC3YUICI52okIp/pxfFSbYM/HLz86qfeDf
 Gs5LXTKAMBRn6/Fy0CPJvvoErkm6HCU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The Gen1 firmware supports decoding MPEG2, but the iris driver never
> advertised or wired up the codec.
> 
> Add the MPEG2 HFI codec code, map V4L2_PIX_FMT_MPEG2 to it in the Gen1
> session open path, and compute the MPEG2 internal buffer sizes (line
> buffer and the quantisation-matrix / QP-dump persist buffer). Advertise
> the codec through the new Gen1 decode format list.
> 
> Register the MPEG2 profile and level menu controls read-only, limited to
> what the hardware decodes (Simple and Main profiles, Low to High levels),
> and fill them in from the profile and level the firmware reports with the
> sequence change, as the coda driver does. Nothing is sent to the firmware
> from them.
> 
> Also accept MPEG1 elementary streams. The MPEG2 decoder handles MPEG1
> syntax, and the firmware's separate MPEG1 codec produces identical
> output, so run MPEG1 through the MPEG2 codec. MPEG1 D-pictures are not
> supported by the hardware.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c      | 13 +++++++-
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 +++++++++++++
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     |  4 +++
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  9 ++++++
>  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 37 ++++++++++++++++++++--
>  .../platform/qcom/iris/iris_platform_common.h      |  2 ++
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 +++++-
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 ++
>  8 files changed, 96 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index dd1ecf1d90ca..b8414c6da2d0 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -31,12 +31,16 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
>  		return PROFILE_VP9;
>  	case V4L2_CID_MPEG_VIDEO_VP8_PROFILE:
>  		return PROFILE_VP8;
> +	case V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE:
> +		return PROFILE_MPEG2;
>  	case V4L2_CID_MPEG_VIDEO_H264_LEVEL:
>  		return LEVEL_H264;
>  	case V4L2_CID_MPEG_VIDEO_HEVC_LEVEL:
>  		return LEVEL_HEVC;
>  	case V4L2_CID_MPEG_VIDEO_VP9_LEVEL:
>  		return LEVEL_VP9;
> +	case V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL:
> +		return LEVEL_MPEG2;
>  	case V4L2_CID_MPEG_VIDEO_HEVC_TIER:
>  		return TIER;
>  	case V4L2_CID_MPEG_VIDEO_HEADER_MODE:
> @@ -184,12 +188,16 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
>  		return V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
>  	case PROFILE_VP8:
>  		return V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
> +	case PROFILE_MPEG2:
> +		return V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE;
>  	case LEVEL_H264:
>  		return V4L2_CID_MPEG_VIDEO_H264_LEVEL;
>  	case LEVEL_HEVC:
>  		return V4L2_CID_MPEG_VIDEO_HEVC_LEVEL;
>  	case LEVEL_VP9:
>  		return V4L2_CID_MPEG_VIDEO_VP9_LEVEL;
> +	case LEVEL_MPEG2:
> +		return V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL;
>  	case TIER:
>  		return V4L2_CID_MPEG_VIDEO_HEVC_TIER;
>  	case HEADER_MODE:
> @@ -546,7 +554,10 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
>  	u32 work_mode = STAGE_2;
>  
>  	if (inst->domain == DECODER) {
> -		if (iris_res_is_less_than(width, height, 1280, 720))
> +		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
> +		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
> +		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
> +		    iris_res_is_less_than(width, height, 1280, 720))
>  			work_mode = STAGE_1;
>  	} else if (inst->domain == ENCODER) {
>  		if (inst->fw_caps[BITRATE_MODE].value == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 178de720246b..613ca0497716 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -41,6 +41,26 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
>  		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
>  		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
>  	},
> +	{
> +		.cap_id = PROFILE_MPEG2,
> +		.min = V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE,
> +		.max = V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE) |
> +				BIT(V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN),
> +		.value = V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = LEVEL_MPEG2,
> +		.min = V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW,
> +		.max = V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW) |
> +				BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN) |
> +				BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH_1440) |
> +				BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH),
> +		.value = V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
>  };
>  
>  static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
> @@ -437,6 +457,8 @@ static const u32 iris_hfi_gen1_dec_fmts[] = {
>  	V4L2_PIX_FMT_HEVC,
>  	V4L2_PIX_FMT_VP9,
>  	V4L2_PIX_FMT_VP8,
> +	V4L2_PIX_FMT_MPEG1,
> +	V4L2_PIX_FMT_MPEG2,
>  };
>  
>  static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index 1f210a9a9a99..eebed65e95c7 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> @@ -111,6 +111,10 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
>  	case V4L2_PIX_FMT_VP9:
>  		codec = HFI_VIDEO_CODEC_VP9;
>  		break;
> +	case V4L2_PIX_FMT_MPEG1:
> +	case V4L2_PIX_FMT_MPEG2:
> +		codec = HFI_VIDEO_CODEC_MPEG2;
> +		break;
>  	}
>  
>  	packet.shdr.hdr.size = sizeof(struct hfi_session_open_pkt);
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> index 07d128fe96ee..a834135954d9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> @@ -14,6 +14,7 @@
>  #define HFI_SESSION_TYPE_DEC				2
>  
>  #define HFI_VIDEO_CODEC_H264				0x00000002
> +#define HFI_VIDEO_CODEC_MPEG2				0x00000010
>  #define HFI_VIDEO_CODEC_VP8				0x00001000
>  #define HFI_VIDEO_CODEC_HEVC				0x00002000
>  #define HFI_VIDEO_CODEC_VP9				0x00004000
> @@ -67,6 +68,14 @@
>  #define HFI_VPX_LEVEL_VERSION_2				0x00000004
>  #define HFI_VPX_LEVEL_VERSION_3				0x00000008
>  
> +#define HFI_MPEG2_PROFILE_SIMPLE			0x00000001
> +#define HFI_MPEG2_PROFILE_MAIN				0x00000002
> +
> +#define HFI_MPEG2_LEVEL_LL				0x00000001
> +#define HFI_MPEG2_LEVEL_ML				0x00000002
> +#define HFI_MPEG2_LEVEL_H14				0x00000004
> +#define HFI_MPEG2_LEVEL_HL				0x00000008
> +
>  #define HFI_ERR_NONE					0x0
>  
>  #define HFI_CMD_SYS_INIT				0x10001
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 88d625589eab..3195cf0ffda7 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -15,9 +15,9 @@
>  static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
>  					       u32 hfi_profile, u32 hfi_level)
>  {
> +	u32 profile_id = 0, level_id = 0;
> +	int profile = -1, level = -1;
>  	struct v4l2_ctrl *ctrl;
> -	u32 profile_id = 0;
> -	int profile = -1;
>  
>  	switch (inst->codec) {
>  	case V4L2_PIX_FMT_VP8:
> @@ -38,6 +38,32 @@ static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
>  			break;
>  		}
>  		break;
> +	case V4L2_PIX_FMT_MPEG2:
> +		profile_id = V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE;
> +		switch (hfi_profile) {
> +		case HFI_MPEG2_PROFILE_SIMPLE:
> +			profile = V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE;
> +			break;
> +		case HFI_MPEG2_PROFILE_MAIN:
> +			profile = V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN;
> +			break;
> +		}
> +		level_id = V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL;
> +		switch (hfi_level) {
> +		case HFI_MPEG2_LEVEL_LL:
> +			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW;
> +			break;
> +		case HFI_MPEG2_LEVEL_ML:
> +			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN;
> +			break;
> +		case HFI_MPEG2_LEVEL_H14:
> +			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH_1440;
> +			break;
> +		case HFI_MPEG2_LEVEL_HL:
> +			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH;
> +			break;
> +		}
> +		break;
>  	default:
>  		return;
>  	}
> @@ -45,6 +71,13 @@ static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
>  	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, profile_id);
>  	if (ctrl && profile >= 0)
>  		v4l2_ctrl_s_ctrl(ctrl, profile);
> +
> +	if (!level_id)
> +		return;
> +
> +	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, level_id);
> +	if (ctrl && level >= 0)
> +		v4l2_ctrl_s_ctrl(ctrl, level);
>  }
>  
>  static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 13f94af2a9d9..5709f6dc2996 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -132,9 +132,11 @@ enum platform_inst_fw_cap_type {
>  	PROFILE_HEVC,
>  	PROFILE_VP9,
>  	PROFILE_VP8,
> +	PROFILE_MPEG2,
>  	LEVEL_H264,
>  	LEVEL_HEVC,
>  	LEVEL_VP9,
> +	LEVEL_MPEG2,
>  	PROFILE_AV1,
>  	LEVEL_AV1,
>  	TIER_AV1,
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index 8d5692c82afb..e4add2bd05e2 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -298,6 +298,11 @@ static u32 hfi_buffer_persist_vp8d(void)
>  	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE, DMA_ALIGNMENT);
>  }
>  
> +static u32 hfi_buffer_persist_mpeg2d(void)
> +{
> +	return QMATRIX_SIZE + MP2D_QPDUMP_SIZE;
> +}
> +
>  static u32 hfi_buffer_persist_vp9d_ar50lt(void)
>  {
>  	return ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE, DMA_ALIGNMENT) +
> @@ -1079,6 +1084,8 @@ static u32 iris_vpu_dec_persist_size(struct iris_inst *inst)
>  		return hfi_buffer_persist_vp9d();
>  	else if (inst->codec == V4L2_PIX_FMT_VP8)
>  		return hfi_buffer_persist_vp8d();
> +	else if (inst->codec == V4L2_PIX_FMT_MPEG1 || inst->codec == V4L2_PIX_FMT_MPEG2)
> +		return hfi_buffer_persist_mpeg2d();
>  	else if (inst->codec == V4L2_PIX_FMT_AV1) {
>  		caps = inst->core->iris_platform_data->inst_caps;
>  		if (inst->fw_caps[DRAP].value)
> @@ -1159,7 +1166,8 @@ static u32 iris_vpu_dec_line_size(struct iris_inst *inst)
>  	else if (inst->codec == V4L2_PIX_FMT_VP9)
>  		return hfi_buffer_line_vp9d(width, height, out_min_count, is_opb,
>  			num_vpp_pipes);
> -	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +	else if (inst->codec == V4L2_PIX_FMT_VP8 || inst->codec == V4L2_PIX_FMT_MPEG1 ||
> +		 inst->codec == V4L2_PIX_FMT_MPEG2)
>  		return hfi_buffer_line_vp8d(width, height, is_opb, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_AV1)
>  		return hfi_buffer_line_av1d(width, height, is_opb, num_vpp_pipes);
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> index 684b459c0cad..4694467677f6 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> @@ -69,6 +69,9 @@ struct iris_inst;
>  #define VP8_NUM_PROBABILITY_TABLE_BUF (5 + 1)
>  #define VP8_PROB_TABLE_SIZE (3840)
>  
> +#define QMATRIX_SIZE (sizeof(u32) * 128 + 256)
> +#define MP2D_QPDUMP_SIZE (115200)
> +
>  #define SIZE_SEI_USERDATA			4096
>  #define SIZE_DOLBY_RPU_METADATA (41 * 1024)
>  #define H264_CABAC_HDR_RATIO_HD_TOT	1
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>

