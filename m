Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600366;
	b=wnn1NuKporoAVtEauK18IkciFf5CAQjbMIZZwC1X+cEXVAopixMt5c6s45ZN4/mA8quE
	 JLrDYJdgrAgy2n+rYN/OCsBDnWdwKD0a2uQ3h/UIYeqg2dIHNfDsrWxM8rV0VEehrGvZ3
	 FZ2iS/mikOl3CAmNybIHp3jh6X/JRls8U9HCfFwoxy05G0l5XzwnhbcHaW9HNcRusODEv
	 TQhyr58mWEfUWWVJowZUqXF97u8lQe/WLIux0SVoJk7Fyc3Iwsv++Be2YGdwYEeNF5L/U
	 E/XDywlxn0knk7KMz4dpywLmwzEeXufNhD1R6u30zjk6Poxz0PPwB3rulQ6uW4XmlTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=;
	b=KWyXAyuZ4kEhC+/C8uvR3kBCO/dh6YGw93dntPEMKDro0wufv77FYIWOYrAvf8zJo5I1
	 q9nruLs/ig0env8zUCmWNU+whkzYlH57+dEaXktQfGIFUW+V4NYqukFqlTwu+sL2rxDfB
	 hVcMwBi+rhcoE4ZTzoM1nl89E9gTI81MBSHqqY3fpHO+e9VmCPdgTzhbr4bJHwe0w51IG
	 8tg6QYF2EScgnVSrTgOJmShQOmrD0G+cWj53a4WnDtqUs+Rn/AcCB2adli835wLGQpAbp
	 RDMBWzmRKGiSfO+ct3ZaDgJWGEqx5yfNLD/3g82dfMGxFFV96QGFAi4H+liuJK1M40g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asTmCsVk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i3/cNnZE";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC8C606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC8C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asTmCsVk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3/cNnZE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3dr1084196
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=; b=asTmCsVk/fHQp+fN
	IWyRBXhIz4/LCX7suvA3C7E9uhLeUkZeZqmP9OVMGLsoTcKn4v9cbXVppMI9TSDT
	Z6IlfaVwee3PpyyCN0n7eKzdJRe2eT/cas+COrQBY/YfbyMsR1io+aWIz/HIHgh2
	Veg1VaozgDaS4htFBZ3HuOhAiYjmY0PvQPTE45s3OiMHpvPs73+mHfMY35YZRDR9
	lpBdq7Ybj/H6cnxYmmdUhOYYHuQBJr8LUOAo/yoFtzbjbAHC5mX2OUwhQ2+iad6I
	FY9/k2yjMqNoYzPGfYn50Kg0m4Bq2gKbsxen6lX4vdxBmEryek78tUePzXlsTeET
	QNDucg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbw5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:26:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso1728584a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600364; x=1798205164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=;
        b=i3/cNnZEqsUalpATSciTaybor4mB1SC3CR/S3CqpuQqIi1d8z1a/wOxl85+kOgAVK+
         a94VCuh74zpK0i2bBgMITH/WXnhfBgQqPi96EJOHXLg5qjhtEqjXrVDblUBM0YzUbaCV
         5rra2C0q9cR25hwsJcC99pXfRFtNFkHg7cqLdUyL1JnGRqnYv/Mjc+q7vleE2KTDWX0Q
         QlhYqoV4fYlEftU5C0yUZN/8u92J0/N/HfWLJE9pi3p5vnsdwee0y8Tm9x+jzVLvtB8l
         wSbn0HQthU64C+2XO4CpawOVfgPhFeiqPpW70Q3nbIVH77jMotF2gFyss0zthmZ9cLf1
         DwfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600364; x=1798205164;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=;
        b=SkiV9NhoNaS9WSaehQPb/uTelw+bfQ6fmqDuVGKSdOx5GKNbYXdvhsno0PFNf4bzSr
         313kKv2t60OyQe1fwqBWTPvAGqeO5GM34nz+rX5qR7Zilr9mSwe8A9BVlp/uZLpGagPN
         g52r32n9Re8UE4FCIgNibNr+3fe8cNDCy8qy46nxPSDsoQCkbNNELiRKaY2Q6qhGjBKy
         gQskI8wIe3BEWUJFc4cg31pLmAKUtBnP4iVr7A5kK+v1PZFUJoJUw/3GWJMcGAAjT9Fs
         vzknUBrZybzOuWrYQoMVZsWOd0mDz6gJheYSDq/SWu+Qqq4Y/ypUWQaPN4bs+FwiYgUD
         Mf4g==
X-Forwarded-Encrypted: i=1; AL+hErFWTI13N2U+XrHSII7PUdsOljrHFhZNeqemTKdO6HZ+sRmHHdJ4cCucPYiu+nb73Av5GSaWVQL6kN/KF8jX@vger.kernel.org
X-Gm-Message-State: AB4q+uHrZQ2aWk12HF/BTyCy/fXZek6Kas8/gRIAmoZD1p9wcoJ4Uork
	p2/IiVjvaZl3E89qQZAfTtjAT2yhqgBmOhx8HJrwbejxbgWFdsX1DnCdjLG6y5hU99UuljGVRVX
	GWEthkXTVvKesh5s9/+Dy92pdYxipyVABIEaaGgsDMbaMN9h2+WlpM6taCAkrstJjv4pk
X-Gm-Gg: AZFdTZcqsEjjKLY3kxti9bvRF9YIhhD09JGvZ/+ZB7roOnJjSOMD+DZt+Trnsq/ZTWT
	kcfdszs0tWWMEAFhRzvXpAWoujp1ccC96mIDBecbCjvsCJ8AXBKnemCXnOiUHMcRLLFkYaV6XGy
	o0jzhSz11texzujOQFljj25wZqRiHe6dsRTaXhNnAAap20TjpVJliSsdjwXsSdrCZazz8ZnkEP1
	WeO1UNRDigL79bvIqQYFZEprASWYAJPycHgiadtXV6W7ZdPK3pd8w+kspSvkN8SbUzwqFQt5Vpv
	d6orrrmpiOuqjIv05alH9OLbJQcSFM1W3zT0jHC+srHMay0G5lneqHnjJUuZEkCiqpNs0uxlDyk
	5PaGxFZmes/X+DswCtV4pBpaTT3V0M4IYzteZK53wO4PRaJ1cXeTUUQoemXEVyNFV6N4IttabsY
	yJon+yPmlv/KXs0A==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr4177848a91.58.1797600363453;
        Fri, 18 Dec 2026 05:26:03 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr4177831a91.58.1797600362895;
        Fri, 18 Dec 2026 05:26:02 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm11480874b3a.39.2026.12.18.05.25.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:26:02 -0800 (PST)
Message-ID: <d0fe1037-de27-45d4-a850-2ccfce18c51b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:55:57 +0530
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
Subject: Re: [PATCH v3 10/15] media: iris: support interlaced MPEG2 content
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
 <20261213-iris-vp8-v3-10-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-10-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfXwdcGsfiscOyi
 HCX1vrGJA3aCZ6gt3YQZBgLkvKztr3m0dm+WBkEIf1FfBiDsnKkTB1AOUE1GFS94bXd7nqMD8Ho
 VfOTvHaxEGzbx7QbEzmZQVrn5uMb5X3cALeHRmbdZdI9dDYeFx8SY6i33oYxG6XTJpT4+8V/yKN
 lojuQupxILSWy8+gzNNnsVxz/ZY5A2mBHKNinBEEw3eKH1sycdkzIpArS6wy5WAFcRGYhWHF4Tb
 At5wiXnr1H3ZA7GneRF6/+3UPHCIQuCKwETVNNjBYd+CbLm9+fox6pQNGc24gc+gW5DSicXLwZJ
 Zm+i02lDy/azy30PfWQjIHuVGUMI//JahqHZ3kHNj0Pdwu3iq2E4nee/Lvv7x+23mN5eS5xxoAW
 TZ+nsTUr2GdKpVIibCACymyas8f/X8d5c168BeQq2B6DVVugkkaGmZ03wgc0j2tUQLrpk7a1PL7
 NyaU3weBkTjcLLjBJsA==
X-Proofpoint-ORIG-GUID: 6pMUME4dYs9_SeE5Wd3RHVi82fX_hnoP
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25346c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-617IaBvNDbQfE9ORtQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfXxp0IrLdn3170
 0iMnJEMp2KPlGx464eR5rNN+pgAjVfwPbN5fJIDUdQKD6ZVW3Y0IQbjeQqTyGt/vzzl16wSc3ka
 gsdeqWYnx3WoTzXCVKRdCwiEBqrjiNQ=
X-Proofpoint-GUID: 6pMUME4dYs9_SeE5Wd3RHVi82fX_hnoP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> The Gen1 firmware reports whether a decoded stream is interlaced through
> the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
> driver treats any interlaced content as unsupported and moves the
> instance to the error state, so interlaced MPEG2, which is common, cannot
> be decoded at all.
> 
> Accept interlaced MPEG2. Track the interlaced state on the instance,
> report V4L2_FIELD_INTERLACED in the capture format and buffers, use a
> single pipeline stage and skip the bin buffer, as the downstream driver
> does. The capture field is the driver's to report, not userspace's to
> choose, so it always follows the stream. On the bitstream queue accept
> only the progressive and interleaved values that userspace such as
> GStreamer sets from the stream, and fall back to V4L2_FIELD_NONE for
> anything else.
> 
> Keep rejecting interlaced H.264: streams mixing frame and field coding
> (MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
> SC7280, even with all internal buffers sized as downstream does.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c            | 2 ++
>  drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
>  drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
>  drivers/media/platform/qcom/iris/iris_vdec.c              | 7 ++++++-
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
>  7 files changed, 26 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index b5588fd8997e..5c0f76cbe828 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -922,6 +922,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
>  	if (V4L2_TYPE_IS_CAPTURE(type)) {
>  		vb2_set_plane_payload(vb2, 0, buf->data_size);
>  		vbuf->sequence = inst->sequence_cap++;
> +		if (inst->domain == DECODER)
> +			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
>  		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
>  	} else {
>  		vbuf->sequence = inst->sequence_out++;
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index b8d053687906..1608d7e2fb9d 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
>  	u32 work_mode = STAGE_2;
>  
>  	if (inst->domain == DECODER) {
> -		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
> -		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
> +		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
> +		if (inst->is_interlaced ||
> +		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
>  		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
>  		    iris_res_is_less_than(width, height, 1280, 720))
>  			work_mode = STAGE_1;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 3195cf0ffda7..8de6d86e7c66 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  		num_properties_changed--;
>  	} while (num_properties_changed > 0);
>  
> +	/* pic_struct carries progressive_only: 0 means the content is interlaced */
> +	inst->is_interlaced = !event.pic_struct;
> +
>  	pixmp_ip->width = event.width;
>  	pixmp_ip->height = event.height;
>  
>  	pixmp_op->width = ALIGN(event.width, 128);
>  	pixmp_op->height = ALIGN(event.height, 32);
> +	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
>  	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
>  	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
>  
> @@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  
>  	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
> -	if (event.bit_depth || !event.pic_struct) {
> +	if (event.bit_depth ||
> +	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
>  			event.bit_depth, event.pic_struct);
>  		iris_inst_change_state(inst, IRIS_INST_ERROR);
> diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
> index 771269e705d9..fe702ebc4409 100644
> --- a/drivers/media/platform/qcom/iris/iris_instance.h
> +++ b/drivers/media/platform/qcom/iris/iris_instance.h
> @@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
>   * @metadata_idx: index for metadata buffer
>   * @codec: codec type
>   * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
> + * @is_interlaced: a flag to indicate that decoded content is interlaced
>   * @last_buf_ns: start time of received input buffer for current one second FPS window
>   * @frame_counter: input buffer counter for current one second FPS window
>   * @frame_rate: frame rate of current instance
> @@ -104,6 +105,7 @@ struct iris_inst {
>  	u32				metadata_idx;
>  	u32				codec;
>  	bool				last_buffer_dequeued;
> +	bool				is_interlaced;
>  	u64				last_buf_ns;
>  	u32				frame_counter;
>  	u32				frame_rate;
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 2d5052782975..6638a899ea31 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
>  	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
>  		if (vbuf->field == V4L2_FIELD_ANY)
>  			vbuf->field = V4L2_FIELD_NONE;
> -		if (vbuf->field != V4L2_FIELD_NONE)
> -			return -EINVAL;
>  	}
>  
>  	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 737ccad68314..2adf84aa6d8c 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -204,7 +204,11 @@ int iris_vdec_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		return -EINVAL;
>  	}
>  
> -	if (pixmp->field == V4L2_FIELD_ANY)
> +	if (V4L2_TYPE_IS_CAPTURE(f->type))
> +		pixmp->field = inst->fmt_dst->fmt.pix_mp.field;
> +	else if (pixmp->field != V4L2_FIELD_INTERLACED &&
> +		 pixmp->field != V4L2_FIELD_INTERLACED_TB &&
> +		 pixmp->field != V4L2_FIELD_INTERLACED_BT)
>  		pixmp->field = V4L2_FIELD_NONE;
>  
>  	pixmp->num_planes = 1;
> @@ -241,6 +245,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		fmt = inst->fmt_src;
>  		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
>  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
>  		inst->codec = fmt->fmt.pix_mp.pixelformat;
>  		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
>  		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index e4add2bd05e2..e74746d73ea7 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -1001,6 +1001,13 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
>  	u32 height = f->fmt.pix_mp.height;
>  	u32 width = f->fmt.pix_mp.width;
>  
> +	/*
> +	 * The bin (scratch) buffer is not used when decoding interlaced
> +	 * content.
> +	 */
> +	if (inst->is_interlaced)
> +		return 0;
> +
>  	if (inst->codec == V4L2_PIX_FMT_H264)
>  		return hfi_buffer_bin_h264d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_HEVC)
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
