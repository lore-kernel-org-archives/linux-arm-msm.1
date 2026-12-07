Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630945;
	b=e5Whsoh7D8iv44NXkiWznxPU0FfnToqrPOnTJIW29jKLUDfwhcSBXb3SWE9I09lmkmkA
	 x4SpyCdCFuGNhoiy4syzp7b5suoI3+fMz3/FPu82BEHi2ZxoDtgozqE9ZY47MeZcmIIrY
	 Tz6Ww+S9ofinkqTtUjSVQHws6upGtckCjcoXhGf27hO4wT/NAxO1p7wygevOmXt8t3XOv
	 D+3cEsY0wfkezzf+cawKYowoCKpk9enZyPIhIx3nmnRm+xr/kdQhSmunWCZEb+8uWsRB7
	 C+d1eUMs9tz1hPrjkgt5dbtvo54Uqj0+YgsBaw+FeG3jqxoMWvEXbIMo1wzYK6VucuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=;
	b=G37+GtSoHtMU8DhU06N43QMCfXlY3nF7w8E5k8TxnAO5g4ec62dzKTdW0jn2xv60p2W0
	 qiqJ6eU02pFnAf17DKXP530U4zqoISnI55PVc+6EkguCObuMP8Vk2urJjhJaaz4OCmlIU
	 60mf1bhsLA/Me1ACz68zvvvFJCHv2uvPJYjh5e4CKLXnv7EZV7MMBB1ui5acRtjsi2Rus
	 JqJZ5G4JlOIr95pFd4xXzHRrBvqVIbsoPxBF7Y99FFGOkziBN1y5ggDVuK3fwvQmkaJJc
	 i7oizuyUscQKgdvLmPoLfh99XCfSuxUuMXlkKfJoOp4PCQ2b6kCda8RBLfz/1pmgi7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JEFfXddY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZK6CIpUm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61245606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61245606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JEFfXddY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZK6CIpUm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kRdb333847
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 08:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=; b=JEFfXddYcVbbfRne
	m956rOZqru07Y+dWLvhNe80965kTUGIYF9UNGiZzMW2yzucHbtyJOIJDd5US7OCw
	l+0N1ZE5hYLbfh8Cr0xGqlvlEn+jxZjFiukUjbPjlrfzIfuCryrhqTnXOEvcCT3o
	hlG5+KiAQhXuPC57vPeTA+6fSShiOjdJiSJh4wdzIRUfqiyXhBuyo+xKtjld6fLk
	ce+lKi/7z5pc2VSjQYcsZpvwP2+tQnNOh6Qfhz7/qmmaMVf3R4rR0qW00Xe1k8Mi
	zfA5yh26I4jo0uIt4pzVBiy5NrcP8+sC0jCWtphCyCmwzcZ9PUmVLvIrJePHWDkW
	4s8TAg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9ggfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:09:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2817802a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 00:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630943; x=1797235743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=;
        b=ZK6CIpUmeH1MXjnPeFzilBTLtSB9LjK4P8zqGUdHLv8Ovgev0wXf6h1IaGga71tNxY
         NyJPhxhQ5dclEig5MTnGRXpwtVP8GvQ0SjpV/Kssef9N5QPdSgsbBToMar8gBM+SAhkI
         sgMdOXpPAJUoO9Z3KZf0y58R1S2iVuLrMdlbE+MyWdovB9Yo3c87MKKV912uqOD3b2XA
         ZNgQa39/SW/n0mk7WbspjRaVDlr1xJlma/Vry4gC0w8zsOwk0CPFuApVZwBNiQ5sAhvp
         q25RGXW2sNqNlcsT1WhoUI9x6l7C/Q3GvYSILWZzue3Oj6I7K4/r9FV6FIfKr0GzTzbw
         TynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630943; x=1797235743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=;
        b=nuIwB1XLlHwvU2XUPV9GZAOvdMsbNd2jBAqsPFt/E0T7S4MpHsjLW9ii5NtG56YBmS
         vvmGcKQhbTs9KVncVZjCjm1qxTitDO25VNJerKeGOjjM7u8zIw0OFvDo5d+AmxPzKBDb
         D0CLKKgsdJj78pPu/vJjYoMFwTaWOB2LoJwZ4WGRKF5MGx6Qu8/pSRFH1hjliYV9GJ7F
         okCvbrgZMgZPhCapTc8K/aFpWqWYwsqz9Jipqdgzt1PlCBh0ZQwk/eyuVAMGip7aJf4F
         ZMqXtEdAM9NoCvSC0vxqbLyTqZ5WtkRUGQ8Wj0PBx6OTN3ALi1nrt79zZqB3ZYFGA3oU
         eixg==
X-Forwarded-Encrypted: i=1; AL+hErGJGCiF0FEAsbrpQCe3BuAMoIJDVCJ3g8FmMqK+rk61JETqaRggwDs9zlsY4GGV8LyLvU/lz9cHNJftkmnz@vger.kernel.org
X-Gm-Message-State: AB4q+uH5X8T/kIQq33S7jYN0biY8HmsZwjJdnySI/vNScrEjoDYwC6UY
	llOxeLHXjXrPnhAmK/pmYHILMhdt408WKnuE9AHB+MIkD7ybqx9PaGB6B9uYtlTFZEmiqx1IvsX
	bx1QBu+F5XOTQP/OjobpWXHCQmiiBVEUvXH4Ml7Pfqb0tEAVB1zs4bdMA9vHxnMPTZxQX
X-Gm-Gg: AZFdTZfryaQvOeio4TAj+s1GXXElpOuHtYfoa0PtY4Og2bub4YRa/xIXWUtysCClEDS
	o/SC7et02IiQxl5jsrMSeaIKX9rnrzJVoUKr3dj1ZxMg6mIxRQN2QOw7IJ87nn9HJ8JdmejbAO8
	nzNT2HaxzD2PE/SXcy+GdYMlq8bCjSboGIayQfEVjbZTEwUhQRqy696VWxhAWPm4Nxw3U7/h1QQ
	kgTgg7PRNuBnMLMQ5NzEZTTtWuDmG89rOV82EhPhRPY3e4/+lWTKaYe2CMUGtdwNA0OHhrlK7N5
	0WPGCqNItSQhbZb0fUQ2MWEgEVsVSq5UoKkrGc0zgKXLmfsP+O5vonuVud77EDFNzX/60gVm4xQ
	LFI1tg/Ak5vilV0BnMO4KzmPTQB+9e9+tNSbvSrxSXCNIReNlafSOh9UolwXIOAEeewNM5NPQeX
	QDFkk=
X-Received: by 2002:a17:90a:e7c6:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b5e0622a1dmr7903709a91.26.1796630943202;
        Mon, 07 Dec 2026 00:09:03 -0800 (PST)
X-Received: by 2002:a17:90a:e7c6:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b5e0622a1dmr7903692a91.26.1796630942657;
        Mon, 07 Dec 2026 00:09:02 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660719esm7116583a91.1.2026.12.07.00.08.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:09:02 -0800 (PST)
Message-ID: <6dd3e21f-11bd-46e2-8643-b48f2748cba4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:38:57 +0530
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
Subject: Re: [PATCH v2 11/13] media: iris: move the encode format list into
 the firmware data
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
 <20261204-iris-vp8-v2-11-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-11-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfXzaWDvNaKPdYf
 StPMnniZk3RpppZYxFUL7oU5WzNWCe6L3GzEMQ+1+x7HIklUqpE5qyNgKE8zx/rGaItudhc11Zl
 N1+crygA5cPN2HR5ayJv9gsD+0DHlqUgifbUK+CKB7crfRMDNm+cUiyC3VNMQjsD4Cj0vPqj3R0
 E8GnZo48cT06QVngxCwoB0y7CpXaG9SmnCKnRjorHV6oaiyS24kxBXHEdHGKv6GCHIGKKUPrqpn
 th1GwFV59O5GXBX9+cRFwvBnTsfc1vyX0Zl3RXdHkIyQfRWWcAK2Yk3dXbqIYvelmHoBaSzkd59
 UbAwteIDTZEb9lwM3cM6PYLRhLpO8Fss5INtqHp4dDRCv80AkUkIsRC/re1YJYK8XpH7WmjIaWB
 SfU54K5zjkHlZS2KHo5N+gdEEeBawQXaTwizBXgNhxrAlKKmBrgOE+DZjE9GtUCJIVznxgFvQ1o
 W2YSdnpXuOIKmEmbKyg==
X-Proofpoint-ORIG-GUID: jfsvnEjS3dLn8V7tDzfKVfp9SA9UxGaS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX+IZ5xBmnjckJ
 ASBROwdAOOWIrnpqmxvGgQDvd6fmU0utNHadZfg+2DNEFf7AxEE3OVVoHKhgfs6OaZ7be1SaTyU
 TAH7xPIgZja6Ic0WFKgX/YQm/C7wic4=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b1669a0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=PXCjbb6ew0TLStx_VxYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: jfsvnEjS3dLn8V7tDzfKVfp9SA9UxGaS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Like the decode format list, the set of supported encode formats depends
> on the firmware generation, but it was kept in the encoder's built-in
> iris_venc_formats_cap[] array. A single static array cannot describe the
> different format sets the same SoC exposes depending on which firmware it
> booted.
> 
> Move the encode format list into struct iris_firmware_data next to the
> decode list, and drop the static iris_venc_formats_cap[] array. Each
> firmware data instance now carries the exact set of encode formats its
> generation supports, so the formats advertised to userspace always match
> the running firmware.
> 
> No functional change: every SoC advertises the same encode formats as
> before.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c        |  9 +++++++++
>  drivers/media/platform/qcom/iris/iris_hfi_gen2.c        | 13 +++++++++++++
>  drivers/media/platform/qcom/iris/iris_platform_common.h | 12 +++++++-----
>  drivers/media/platform/qcom/iris/iris_venc.c            | 13 ++++---------
>  4 files changed, 33 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 613ca0497716..d3f579f43153 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -467,6 +467,11 @@ static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
>  	V4L2_PIX_FMT_VP9,
>  };
>  
> +static const u32 iris_hfi_gen1_enc_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +};
> +
>  const struct iris_firmware_data iris_hfi_gen1_data = {
>  	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
>  
> @@ -477,6 +482,8 @@ const struct iris_firmware_data iris_hfi_gen1_data = {
>  
>  	.dec_fmts = iris_hfi_gen1_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
> +	.enc_fmts = iris_hfi_gen1_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
> @@ -884,6 +891,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  
>  	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
> +	.enc_fmts = iris_hfi_gen1_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 539e5352763d..604f172797a9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -2126,6 +2126,11 @@ static const u32 iris_hfi_gen2_vpu2_dec_fmts[] = {
>  	V4L2_PIX_FMT_VP9,
>  };
>  
> +static const u32 iris_hfi_gen2_enc_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +};
> +
>  const struct iris_firmware_data iris_hfi_gen2_data = {
>  	.init_hfi_ops = iris_hfi_gen2_sys_ops_init,
>  
> @@ -2138,6 +2143,8 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
>  
>  	.dec_fmts = iris_hfi_gen2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
> @@ -2207,6 +2214,8 @@ const struct iris_firmware_data iris_hfi_milos_data = {
>  
>  	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
> @@ -2274,6 +2283,8 @@ const struct iris_firmware_data iris_hfi_gen2_vpu2_data = {
>  
>  	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
> @@ -3165,6 +3176,8 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen2_ar50lt_enc),
>  	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
>  	.dec_input_config_params_default_size =
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 5709f6dc2996..a949feb6202f 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -283,14 +283,16 @@ struct iris_firmware_data {
>  	u32 inst_fw_caps_enc_size;
>  
>  	/*
> -	 * List of coded formats supported by this firmware generation, used to
> -	 * advertise decode (bitstream) formats to userspace. This lives in the
> -	 * firmware data because a single SoC can boot either firmware
> -	 * generation, and some codecs (e.g. VP8, MPEG2, AV1) are only supported
> -	 * by one generation.
> +	 * Lists of coded formats supported by this firmware generation, used
> +	 * to advertise decode (bitstream) and encode (capture) formats to
> +	 * userspace. These live in the firmware data because a single SoC can
> +	 * boot either firmware generation, and some codecs (e.g. VP8, MPEG2,
> +	 * AV1) are only supported by one generation.
>  	 */
>  	const u32 *dec_fmts;
>  	unsigned int dec_fmts_size;
> +	const u32 *enc_fmts;
> +	unsigned int enc_fmts_size;
>  
>  	const u32 *dec_input_config_params_default;
>  	unsigned int dec_input_config_params_default_size;
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122..91749e580d5b 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -80,11 +80,6 @@ int iris_venc_inst_init(struct iris_inst *inst)
>  	return iris_ctrls_init(inst);
>  }
>  
> -static const u32 iris_venc_formats_cap[] = {
> -	V4L2_PIX_FMT_H264,
> -	V4L2_PIX_FMT_HEVC,
> -};
> -
>  static const u32 iris_venc_formats_out[] = {
>  	V4L2_PIX_FMT_NV12,
>  	V4L2_PIX_FMT_QC08C,
> @@ -111,8 +106,8 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
>  		}
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
> -		fmt = iris_venc_formats_cap;
> -		size = ARRAY_SIZE(iris_venc_formats_cap);
> +		fmt = inst->core->iris_firmware_data->enc_fmts;
> +		size = inst->core->iris_firmware_data->enc_fmts_size;
>  		break;
>  	default:
>  		return false;
> @@ -143,8 +138,8 @@ static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
>  		}
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
> -		fmt = iris_venc_formats_cap;
> -		size = ARRAY_SIZE(iris_venc_formats_cap);
> +		fmt = inst->core->iris_firmware_data->enc_fmts;
> +		size = inst->core->iris_firmware_data->enc_fmts_size;
>  		break;
>  	default:
>  		return 0;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
