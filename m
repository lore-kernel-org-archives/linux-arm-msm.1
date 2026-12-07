Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630345;
	b=Rfw9Ut8cxo9gQdAQd5vKrmuLhyNT60lJGhslDzEADR9Nql5skrKBJp5jzwMZBJNcld5H
	 IMDNo7ZRCHssjrhRFWdzrd1t7g+w1Ph6VmmRwpeVMv9MpBDXZQkkMueUI17Lt4W2jQBn/
	 UV3QWiybcuUWWYLjWvyHkczAwV12XHn5v6Go9V6E03VSNwNsFhCKLXrsHXQb2DNeqyZ8h
	 eMi8hWPJAzJa6RDdXiGDjMMso/VhQ/Us7WTzg2ZcnO35pBD4dMkOCwuFETw5sudODGLS4
	 tTSH/9/PFFOzBVeXuzQ+E6kRNlwxxO3VfgsCdQOzjRh4M2W+cMlXnIsEZW9knJUL2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=;
	b=eXNOO9pMv+eNWkL3ROwLmT4JtGcx1iiYwLwOQJuQnLNGgFpuJIW4NPJ19P9H9dt5O+Ba
	 O8SjtNUHnnwrktqevyWM2N9POvCxf2m39mAyK2zs7iAAEyM0Q1+2YO4Mnk4Gd/4919raP
	 ObV4GFhn5ptT2Z0NAHvIdY9FjgqcMciq4zohZHqN8DPLHDBxGBHtj8cf9W41lAm3lt2bE
	 Wc7DPOSiE/rxePqhFXE0pEl7fRUvB5GIONbHOsI161KlJIZBCMv5qQoXxHL5G/gtPG/WM
	 tuLTFye/i+rn3vaiLeKBNkB3UWqNA/4upC0QSc+YZYAOI8z4Jr197lWLetriHmusf7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BI7DUgk0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNRrYB3U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7BB606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 07:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BI7DUgk0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNRrYB3U
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvrv1026187
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 07:59:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=; b=BI7DUgk09o5uKfBt
	HApayvvIt5pTHfqUrGRP+CMgjcv8AvTVhGXv2v4GMGSsNPIZUPLC9JV7TCUnYopf
	lfwECEjBIxjs06BZZCUxiz1NvsL5ZjjVJ4dgvYOeVQfNJfzBI5r0RUoQLI8FoD2I
	lyKoaFpKRTui2F56TQG1xsgpQN3+2x7w0548EoGouZ64hT0IQlRdKaU4aw/FENOK
	D/6PEa16K0Z4dgV4r6+O/yJEOpZIxTd0fZXhg4IeMVyTFVreCcjCVo5eT4vAy+lC
	t7VmOL4eq4Mbls6iISgQWfCoPHHiJmOsgK8WcjzPguT+SaCayqdTYFBRnfoIa4kt
	U6JN1A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpa2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:59:04 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f9631cso45881505ad.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 23:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630344; x=1797235144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=;
        b=hNRrYB3U9xb2wy3WgATAU8gMBQjUWjwzhSPzgkFNTHlt9WpQtDXR03PlsoDWYNP5+9
         g6KJQsGl/pj7YtmICAeig/DsbncGDqnTo802mpSq/Hi2iQE4IJJJmAXYu0ZNZxRNHzqq
         yVyK9d+MF5UT39q1+rJS5NYImxTEhqOm/+0xsQZdyMMWobZMxNYyrAmpCLxcVjwdT+6J
         vH483fxlmDg5jTOoQRFd18M1PcMtAH64fvqO4jOuJGEU/QI56KtbLCJUQvtQZqBBHJ7L
         +f4SStohUwKurKOrYg2QFecWI97zY7oo4ERopLd0StpikA6eNoQfaGLr/mmrrvCQQ9Kk
         wYJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630344; x=1797235144;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=;
        b=f+vepPbBUVhGKe1Aazk/ZqqVCgIvED3O0516E9ktPwUZZqAZfz3jMN2KLh10f3nND1
         XYYw0vZUQJYYcS5zX2DDs7i0li/QD/SalUNkXYcaMIh9EYsPd6CjZ4OVmJp5kVCHz4nX
         llNmDAUPE3rHEXGt3PCDVjiRbDZhW1dm9qzero3yCfEs3dApMZyt8MyktXAtVsT741Pr
         Beii2eocEgVPmwaetuatamhqdxIj1H/62dLb3TwFd1JquMPfxlppdlMV+wMYtnry5HgZ
         7oooQNWEyL3rW/VIzRLoKfkqlyHbxJhuYx/MJbWtpO5CON9SjPLuGPF037Bm6ksCi2FA
         0U5Q==
X-Forwarded-Encrypted: i=1; AL+hErGpuUv/+oIjN4zd/2VoVMTYNW6o55fGxuuDhoBYLhr0X+iBw3m/UoqC44Ho5i3SriVf1632+qxHZfa8pVcY@vger.kernel.org
X-Gm-Message-State: AB4q+uGMkMmC/+xK3C5sq77ANIYgH6yxmVzk6bCvbDh8PPUMtXndS9l5
	C3UUvzE/lLOFcaI55a/L1nSQtUu0+eW9V8fWAOvvmol5v1DFYQAX3iPNBYIjNrkiuYz6z2NhDGh
	l4Ea62ER1lESbNv52BJE5ooZ0yfQgUg3KNPfZhZSJllAcIFasua4s73+iU16dkVIPumFm
X-Gm-Gg: AZFdTZefyYoC9Ws8Beb/KumWRpjC2ez2z6qXOfWHu78GymIyDSpglMkX0Kpd346cUqN
	0RH2qCmJlWYNwKCo8kvWOQsRfanJ+qbd6kWrIAfcHRPD3uMwYU/ta4riKqp4gRH6S0w7TD5ERWa
	xhZ2jIqwjtc+tLs/39qpA91gDvcS77g9eoVSDkXrnk//KfxPoejHNnYE6Pd4fdIPoRHKSJs3RNd
	ro70f8bnaEXwrEUjk4sTFPV+xMogP0ZPDv0iiYRdc6kVKFdidWRmrAPtpybhS75y9wcZ7jZp79c
	lpXk54VxHSVgzQGaIW19o84VyJqtVHfyCOGijylEGe6kM/YT8Ge2mN5TibBpH6TEqRSqvmrepiv
	Q6NNWBLPFjvsFQMiy5kJMrA142Up7wHOXFOe/AoJQfMb1mrqbwISNWdRlEexptw1lgxd7ddTBZu
	F0Q50=
X-Received: by 2002:a17:902:da86:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f1ba199e91mr100115275ad.36.1796630344091;
        Sun, 06 Dec 2026 23:59:04 -0800 (PST)
X-Received: by 2002:a17:902:da86:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f1ba199e91mr100115165ad.36.1796630343613;
        Sun, 06 Dec 2026 23:59:03 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm45099065ad.47.2026.12.06.23.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:59:03 -0800 (PST)
Message-ID: <c697f6d0-b289-4aef-8288-997eb0f4d2d4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:28:59 +0530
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
Subject: Re: [PATCH v2 03/13] media: iris: default the Gen1 encoder level to a
 usable value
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
 <20261204-iris-vp8-v2-3-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-3-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX3OmTMYzWoXgb
 tpzN3WAiQ+1vp+lQs3VPyLaG70bltv8SULXAQgNoUm6YKCVBdr5XsOqTYtHTqd58d76apqm34Rs
 sYWNUFtXjaG5+id3d+iTr3Qi5qYMjOA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXy/EKQHSD8/ov
 oo6veLw0aGGANm5DWD+cgtngRECnzoANBCUSLH2B035ZqVkd0aS3cayvVoOZbLL/+lRcS8ra7qU
 fmoLb0DgekpOrTZO39Snyvmk+C8iRuNfTSuq84jXxwdI7KxpvZW4dgbFVGX63qOsh8He2J0chjN
 vT0hYJ35AvQEPzByKyz3kwKxk7kaW5D4LVWRgCvBnKIVtVd0J4++mFEWucVKzzeDpdbzP5KwXD8
 gJlTC1/oY5ZqQ/rvFuQrp7wReHb9HfpePZJdN7XEVzBi48cfajcitTd7UsNo/FbwclCeS5eLiZd
 bQ7smkifcdcHrdD8gV2aXeaiU0unZ3MysbZKhCyuh8Rpgi/voLifIJAGxdzHjAW9H3NXqPrdtoI
 hdvB6PHt5t1REo252zWeThK9Jt9R7S9qL/2c89d+0RWL4n3KKLjQFBm1xJTm3/bZxHfLYdA98Sb
 GNrHYc9ERubSYWPWnWw==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b166748 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=q5VOe21QsFlbSjWKM2MA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: dMayNwI0DHeCHsI8DlGQL3a9M7_iieBR
X-Proofpoint-GUID: dMayNwI0DHeCHsI8DlGQL3a9M7_iieBR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The Gen1 encoder H.264 and HEVC level controls default to level 1. Now
> that the level is translated to its HFI value, unless userspace sets the
> level, every Gen1 stream is encoded as level 1, which only allows tiny
> frames (176x144 for H.264): a 1280x720 stream claims a level it exceeds
> many times over, which strict decoders may refuse.
> 
> Default the level to the highest one the core is meant for, as the
> Gen2 platforms do: 5.1 for SM8250-class cores, 4.2 (H.264) and 4.1
> (HEVC) for AR50_LITE.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 1f87cef986ef..c377ae1f84db 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -89,7 +89,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_1),
> -		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
> +		.value = V4L2_MPEG_VIDEO_H264_LEVEL_5_1,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> @@ -111,7 +111,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2),
> -		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
> +		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> @@ -512,7 +512,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
> -		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
> +		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> @@ -528,7 +528,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
> -		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
> +		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
