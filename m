Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304832;
	b=cIYZVmc/YSaspRoS8EnRKPmg1SpFbSlf+AmOEKzxUraoO97zfOn2DR+H7ms/IKpy5ekw
	 TV/w3kCTIqLnBNaUAy5Vz/YerSG61v0B0BHXmet9dlLUSnLbD80Ho0DhJVJ6O5vDUqWdU
	 p+SHNpmXdmnET1jBznAC8cruOa60X8UfEWsf5/QC24pBLmf1XElK/TsQwozPOXO0fBW74
	 F/5xKmDrzg58IexneUkis3zYgYedpYUgGh7vH0faASfNconmL3Hwg33Vi+Sj3QYUoKrnu
	 FpzbXMD4M+mYBMd72D2M0vUGMAoCfOb40e4yfA+oYRR6Ux1L2k+F6+o5jcVWjDe2rvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
	b=L6oTWd149Jux+ztbQnBrpj963Mgn23ZbCSUBavlDZp/Jw/FQrz3SNNMvtsxNvYmG4tib
	 Y1avbbnju3pNwyZum1rdxKrKzBLg4l+/2bUWWtCTyhn4q3NLj317IM3XXPnjAFzfH3JlQ
	 7Ew1sNZy4+RY/pMrSAptowrTpxxexm3l94pV/gAIyWMG4VEsW1pB8NzysOGNhHH8FIs2H
	 lCkJA6Z5zHgL2zg6gtZmI2P9+jvVB3Fok44tLsm+kQjHhTrfyrKs8mbb2FSGYfPQjmXCJ
	 NoSXpV2dclZrY6D/SsDUzlSPBKNNxdTEWJio2bR7vUCrbxyknrxcnJqnCdTpz+Yw5NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Doxn0p9a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqQrIIru;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FAD606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Doxn0p9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqQrIIru
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGI7Y605203
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=; b=Doxn0p9acxH8JIaZ
	y4RIZpVelmwb1dLVS1F7F4SAxGLhP50omKnvq+1uk5W5/1K9Xsjn5aDb6w2PRJpA
	K2jycKvptkULiv9vNm/yCnNow5Z9usEv1H+KSgn5CO8SDUER5PxGX303NfZeQW5K
	PfkxhB0lpZVGa8KLeGMxTDbdgj8hNK44eIt4g/mK3IbXnGZ5CzAZe2mJl+V7MPNu
	RJ8MZeixPGles7jTft3O4N6L3RQ8pbOutAs4PyCcaKJDZk7EiZ8UYWwbGKwJV0vS
	e5cZTZlicjOlzszKOj7gefgoE0SvRhiRQkmcgMUBTHQbh450Dd833DxttHIdTJYE
	/ica+Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrthw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:33:51 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso568794137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304830; x=1796909630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
        b=AqQrIIruPXsSk9y9hqUTM/uedW08TNwOLLxm4e2Tlj3Pw2W968pk3mubqvqnT0z8CR
         fa18z+4sqFnazgVqla3FtwHrO1SkMSH2bNB47a8fZ2coscrykorubNdTGLSwBi7mU3cV
         nDxsSl6ZVAP1SgvHNuFmOXqmZkBwT6DLUlHYku+sut1PIe55MktEvxf3QOjWrHIPQlE1
         09tjljedA7mf6IkC7RtGt1o5+jwe5Aejyh5ojZlfGvmSoQrvwvxJrQqKbghiTJ6NVBxD
         zw3qM+NrSU6aY10za2OYOYSNgn2SAX/xNvrOq8vcUuuMPnkrIrsRS6GQFPIVg28eZorn
         FmIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304830; x=1796909630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
        b=QJwxOsp07irbsPSYNoec2jYHJwbrTAiJO3xBfUrf4Ud/dAOzm5wHyAPgfn8P3HbBxd
         IV3Gf4GZodhvFqZGNHirWU2NUsTd4IvL+Ded1M8xRexw5uxNTqh+/pqUXJt4+OKfi9Xa
         uLwU5J3vKESvk2T8wUOB5ELQ4sFy/6vMDsBmrw753mcarJE3kteg+yo7LkzW3KRWu9gw
         MJhkuxpGq6qHvBqwuPau/4+MIehsf5S6NHml4Ikah6URHAsHEGR539a8UZ2uy2bI4nYS
         SNG/IDsxbo3Puk0QQOPCaQYLJyNCc8V2jhPs64+DiNNnZB3Ye0BB+7bSz0Gei+coyXeo
         pUAw==
X-Forwarded-Encrypted: i=1; AL+hErFC/HbC18S0OUa4JDxCkoWJ81zIl7PmRDu2C06CIRBa6pB906FSmGcn4j5uvSx6bNNkA7I6cxXewJgsBBH7@vger.kernel.org
X-Gm-Message-State: APuU4Z+dr5z+f+NWoD0ksWLODXqmszWggjEvFUWIPB2xArS5YgehKFRK
	XXLF/SnDdVD30lqh0XdGHUW8OM5svNGnc+MhneULxvKjkN30mY8vmUigTA4abXkcNpcMJbdElfd
	WWylVtMBka7bSu+zLcj/z8F2JLG0l+mm6v3rJNhvebziU/AbagGTOU6wAMgCFBRvSfgiH
X-Gm-Gg: AZFdTZe1P1B3aINV22LbyMad3QXmwaXjmXN3fjJOVlCME/XZKW+KvNrVZY7gluwTlJd
	ZErkviALZzHw6wN3dVfGSXR3QZHUD11znLhU6kCkKLC+Qdc3kor8dm6IQVHDVehDhg4zy57ees+
	kmdvKKbYEwfy66WvBvEHk0Et+v+oTE+JPc/tipUWFQ5M2xbYPMBkdJQFtH6qjM5sWuKS3iqm/On
	HREtMT4Mp3RBOgfPAiQGpQcmqO6WgUdG9mKRjpKa4vqBA/uZLDwyQOFv77smcMeLk997aut6xxP
	mkJacZU6KEejDCoQ0FiTUEYD8FhpJtehGv9pcjop1CjfOpzOjb1rPh7Jcqc1CeBwFa7+UJwr0Xk
	1joeDhLoLnBMh29QJ6MIrNb71FOHBNFDDVuzt/gK//xdtMfnUV76Z9TyD0WHLsAsRJuUcng==
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr978791137.0.1796304830342;
        Thu, 03 Dec 2026 05:33:50 -0800 (PST)
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr978766137.0.1796304829809;
        Thu, 03 Dec 2026 05:33:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e77d8sm16924823a12.14.2026.12.03.05.33.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:33:48 -0800 (PST)
Message-ID: <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:33:44 +0100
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
Subject: Re: [PATCH] drm/msm/dp: don't fall back to a link that can't carry
 the eDP mode
To: Jesse Casco <jesse.casco@gmail.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261115000021.78869-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261115000021.78869-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: N4pW5aOxuTspAWhuFJHSDkzGjIOSBnXn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX4n2xvqpXth0W
 +VCmesrwB6rkldUZwwhyPZg5Mgos+GBRvUbMQ7R/ENIO7oIf0cUe1fMSFg+4tQDjJKxFS9kOLTt
 ZIk2HYt3F2OWY4eYcDh6ddxn0m1KFag=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b116fbf cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=ZTPtOyypCOfCQTq_:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=Ba4LWRsRVM7Mwsa_cCMA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX7zupNYiBWbM4
 HsFiRDEqX3j4WjkT7hcdI/2waZQMVdqkzQ3PQ+7eA3RtlBW6xQ3FRzwYBmZq6UirLMVCK5ueiM2
 7bmn9amSszMzVB7E5zZI/TB8PxDap/0YLIyXCDtQYmvwp6ktghWFs3Ue8rK6gwDBBeEBv0HjfwH
 iRg2GvFMTyxRUyfJTvKEf18wvlEBkiWn6vVms5YnUt6xScwfqdJeupJnmjXgcUiohY2ucgARvPs
 NQEeBokg/5Wj1Lhz5bsrHVzKxXeUN6vy5wPChHRvRXApHKXPjZAQp/1QuITn+WJraJ7o7gRqjfC
 OKT4/mW43lReZ4qJfMJtgvfQqSGDDSxPpQXcdqjqu8HGzR6h5Z0VcOO8B3Ji82ABaHxISjzfw+C
 buquaOmtQLsPvP7Wz80pKmKSXcuM6crIeBYMAEjQZlLMh8cS/6AYy4xxPhB6r2mmU/tMqOSb9ER
 CzdOwb7gxYCa4CGE+9A==
X-Proofpoint-GUID: N4pW5aOxuTspAWhuFJHSDkzGjIOSBnXn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 11/15/26 1:00 AM, Jesse Casco wrote:
> When channel equalisation fails after clock recovery succeeded,
> msm_dp_ctrl_on_link() halves the lane count and trains again. Nothing
> checks that the reduced link can still carry the current mode.
> 
> On the ASUS Zenbook A16, channel equalisation at 4 lanes x HBR2 fails
> on some DPMS wakes. The 2-lane retry trains but can't carry the mode
> (17.03 Gbps needed, 8.64 Gbps available), so the panel stays dark
> while userspace sees the output as on.
> 
> For eDP, check the reduced link against the mode with the same
> bandwidth check as msm_dp_display_mode_valid(), and retry at the
> previous parameters when it falls short. External DisplayPort keeps
> the existing fallback.
> 
> Tested with 100 DPMS off/on cycles before and after: channel
> equalisation failed on 6-7% of wakes either way. Without this patch
> each failure left the panel dark; with it, each one recovered on the
> first retry at 4 lanes.
> 
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_ctrl.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> index abd3dcd..261645c 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> @@ -1587,6 +1587,16 @@ static int msm_dp_ctrl_link_rate_down_shift(struct msm_dp_ctrl_private *ctrl)
>  	return ret;
>  }
>  
> +static bool msm_dp_ctrl_link_fits_mode(struct msm_dp_ctrl_private *ctrl,
> +				       struct msm_dp_panel *panel,
> +				       unsigned long pixel_rate)
> +{
> +	const struct msm_dp_link_info *params = &ctrl->link->link_params;
> +
> +	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
> +	       (u64)params->num_lanes * params->rate * 8;

I take it the 8 here is a BITS_PER_BYTE?


> +}
> +
>  static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
>  					    struct msm_dp_panel *panel)
>  {
> @@ -2383,6 +2393,9 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  	struct msm_dp_ctrl_private *ctrl;
>  	u32 rate;
>  	int link_train_max_retries = 5;
> +	bool is_edp = panel->connector &&
> +		      panel->connector->connector_type == DRM_MODE_CONNECTOR_eDP;
> +	struct msm_dp_link_info prev_params;
>  	u32 const phy_cts_pixel_clk_khz = 148500;
>  	u8 link_status[DP_LINK_STATUS_SIZE];
>  	unsigned int training_step;
> @@ -2420,6 +2433,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  		return rc;
>  
>  	while (--link_train_max_retries) {
> +		prev_params = ctrl->link->link_params;
>  		training_step = DP_TRAINING_NONE;
>  		rc = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
>  		if (rc == 0) {
> @@ -2472,6 +2486,18 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
>  		}
>  
> +		/*
> +		 * An eDP panel has one fixed mode.

I'm not sure this is precisely right.. Dmitry?

Konrad
