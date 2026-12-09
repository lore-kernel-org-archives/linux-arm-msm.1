Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808923;
	b=4bNx40BVXVNGw6Ic26Zlhk+8z7GsODLb8vujOm4RLJOqxVAyl5NkRgGAfDXlCvyqqI/p
	 wHDoi2ehqNZjbpWzXS8CZqDe352g5VtutdtAG/Tt3fIMzpWEdh7Gx+FmlJojtMgmZMJ4D
	 3tACglkXb/SpuZv2htYO3ljJVV+MKKXTf2BAXkPhbKiJTbQHlBSc/ROTxB7zycqRAiuiy
	 jUqp18G7f4LCciZqyjh7jajID8MQ08pNRkzhLbGHditNUpNFgmbyMRQp99lZPT8cdFzvn
	 mdg/WmfAD2PgJM4vKE9wKepB0WaXuax8Q7nxxxpyYZg3eDtt08buTzhot0EG/mAMhtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0nlH+Z1WwGId/1+jpweVWC1X7f3ab0NTIKGtnu6dKpw=;
	b=n7DkwihfWs4ePv5y6w14QM+ORtKvNW9PQT3G8LSGSHowccSDVXJjkZFwLVl1ECJKGJdi
	 q7xRPHvfditres3OFiET6MutDVqo1CZCjPI6tsykI79q5ZkF/pXsCv5O0AutmzhMX8Rpa
	 kWdgDtKyXYkEL1WlEt7aD3cca3P183CGh6tD/2/HEqa000mADQ+TFZRr9YHfG22woh40D
	 bGRxe7JelecJFtfbAlxlb5kfmqYZ7LNPvfNrDnmXQUWaS3Ye9g/2R5vFyCrnoacjZPGxC
	 ReONGDmASyopoWp59y19xsfrxjrA8yrMRM8DdPWQ2/ht26iW70lKAbvHHO0F69qyh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvVr9+W5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLYfMuL8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5200C606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5200C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvVr9+W5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLYfMuL8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aLFn3273840
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:35:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0nlH+Z1WwGId/1+jpweVWC1X7f3ab0NTIKGtnu6dKpw=; b=fvVr9+W5v32fLGd6
	L0KUbcdZz7dbIUrUEKHLW44puabymTCDvMSX1uaNwNpkhiO4MQmkKg3vfSkAn2js
	qXK9jNHY+jwzFrWhjhRAw1u/pFqiVQsB4bbypKEubuju8qAGXQV1hDxuilXGBPwj
	W+Nb84Oo+8XvMl8udHRU/OLJUDZZa1SRqhoXO7Tcw72yz+Nohfid1AIl4qa83Tky
	R4Qwcv62I1eyRryji+eEzohicgVZtBdDQcDcp2yr6+cE3ruHAwX7j11K6gK079eU
	gH5wLkuNYkGJAkogRSzkR9854+NcwwZweWC3673H+2JnyNg5ABWELSneGLVDqOCW
	oOKgZg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9tq9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:35:21 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so558414a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808920; x=1797413720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0nlH+Z1WwGId/1+jpweVWC1X7f3ab0NTIKGtnu6dKpw=;
        b=aLYfMuL8D1MaQWooOLpIYz/pl8Npg2u6pHpYmyrOnuxkdnrImaN9zssvOWHiJ35RFV
         sGVlNHmAxoTt4HEFWgP2cYTPiZa+wNIogQBdnSAPKAW8+M634s7AQinvjPqffrUBk0jn
         DvuUvk8CDbfdlWWSV8CTYihvA09cvBNZlun0Dhg6ecKu234qQxXBWhB39nvc1dwAEBL6
         51FL4tTo1W4CJC0+S00Ct0chCnKk5jyMdbXaRCCMd3mF9CgUEwQkiYLOXclasjveRh0k
         KeUV1CAv6B0jR5Em9y9v7PlkdONJdhvv5z+G5y1dMhph5tC6TQMvvUw2yxtIsGkqAPF4
         9dmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808920; x=1797413720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0nlH+Z1WwGId/1+jpweVWC1X7f3ab0NTIKGtnu6dKpw=;
        b=vymcaNwmfGUum0DFwPgFCQT3cm8Ba4NMVuDKeA/GW0sS3Rj1/t4b4kBiWu/Cj9HWhQ
         sQ2cCVquRlBc9mLstZZsKepQBWtEIUOC/KJlCviXoH3W83brlhR1jTgbskvq8xAc544h
         Ou66Z8Nq7uK2au4XWdqFxFKk69PKG/Law99EJVINozL8PdYe3OsFEzgY0j03MlkDV4gK
         5yzv7uwBdzNenJ+01j1ne69m0XePpWn+W9WVwYXKPq2OXZesE6TsK4sARL1W2O81k72o
         sgRjbyrx6Jpmb0iCMGm34Dy/z4TxWejTawuDq3KSgkbMrb+B6UiFKg5Q4Uo3MFR58zAB
         QO6g==
X-Forwarded-Encrypted: i=1; AL+hErFmPvgd9ZtA7SnzmFus3pf0QwhS4+Ka6j1lOFq2k3PpM9Cit+4AFwRZ4UHAxis2gRVHSLJKYjGpLhwMJgWb@vger.kernel.org
X-Gm-Message-State: AB4q+uEPop9xAewPpNaYsals/Cyq2vQtFUxDl+ZjcYzWfN+y9nvw1ziI
	/cMaKGq6zolenMz1/Z+N5VkC+nFKSxxSA+UbH0TL/baFlnwZ5SrkP3pzDeh3yv7Y4cpaT8lzlzL
	eWQSIMW4kTnzxKEne3q9t/YyFRcg6NI2Kmh4WNu5RLVrGIJpqPqPYy4FwB9WX78cWAaEI
X-Gm-Gg: AZFdTZfhiyyT2Rvg2RWnYeHubLUXDXXNCmYt69BJmDVwdYPgq07Q9jsSrPViCGoe7rD
	goIVVSE6DUcYyx1yT/EOUc+RbMYdieXeqbDoX0Zj5KPQKV78zo2NgOtEMXJCYmXNi7OeUATKp6L
	7j6KzALnrZLMQcSkvGcLOx9WQVGQMHFiZ8RGgqHgn2vTK0EuxMn/4w2x5q4AVt4VZPfgtChyxqo
	kfLo9obxDWelNRsc1pqlHPR3BoillasTbrY/tgODQiYtL1nDQnd832nV9DC9iuLJznMDKd0s4Yp
	TuAHInOuk3OfBUVgmuSBHvg1iW6qN6O/ncjMfc425wroMY6hyBSwKAzmdQrx+s2+QQHaim8nMNl
	2aTPWbI9EnGi4hAVpx9UqfvUlX1oCJx+M4ESynIw0HC94jNsD14sgsPWyP/74cez0LTiqchQE4i
	Zyjw==
X-Received: by 2002:a17:90b:4d02:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b86f7529famr2687691a91.57.1796808919908;
        Wed, 09 Dec 2026 01:35:19 -0800 (PST)
X-Received: by 2002:a17:90b:4d02:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b86f7529famr2687666a91.57.1796808919413;
        Wed, 09 Dec 2026 01:35:19 -0800 (PST)
Received: from [10.204.100.22] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm1426510a91.4.2026.12.09.01.35.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:35:19 -0800 (PST)
Message-ID: <cc5357e9-4e05-472b-b5e0-797b0da4cc19@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:05:14 +0530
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
Subject: Re: [PATCH 5/5] media: iris: encode from P010 and QC10C
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <20261206-b4-iris-gen1-10bit-v1-5-a01a8b901ce1@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-5-a01a8b901ce1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1920d9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=xL6_Ouh8lDDiQpCD2kQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 34gsbGUOmLtk6-LVok51WHukIje6pOgC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXxgQWzn94B0Ni
 gxbvWQBdb45uo7Kf0bkv+m/zp5mOolkVS083qDxaJFHzwBTPJisf4ZelYS4l8WMXXPQ6GJ0eD4Y
 cAEafdg9kuya49FLwT34lnRIUX1IDbmr+0lN7UdoFQDg5Z5BJ4XEBb5Ce8gzXVNfyGlM888N/p6
 1ENJLni1uvr3g9C/vPRzR1qxgOKuHRU+RsehH1arz0uAi1BeWWhHuxAV+hWpdB5UEj5av2OTGcG
 HZMvJuRjG8VyGqv2uKymObZ0X+6Sc9+ySroZvdOkb4gvAMpVAwle4BTz7dYI/yqsDxc0DLq+mkU
 CJ4kHyctTtd1rrzSqd3x0V2jW+bxeEzqaLxmze9lSc6nQHf5iwg7KSxrpCpzAfGNwmCjwoZrzQb
 cNViazHZwHJEC0dVJ7CtD0xNs1qJg0SWaDqJzT1bBL2At3trZpoY8QAEgfbc0b+Gp2KeHbePE9z
 WFXIWbQTdB6uZolxJhA==
X-Proofpoint-GUID: 34gsbGUOmLtk6-LVok51WHukIje6pOgC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX8/otGd4K1x0d
 7NR9LPIIu8jvcABDn5LU+Ztd74hZGo81bJgYzfbTHfX8tWV1qDkmhgd8Pis34EhgivLVAFDlIjh
 rweqRMVG5D7UvvEsJ8qlyICODHP3SXk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

On 12/6/2026 4:39 AM, Dmitry Baryshkov wrote:
> The firmware on both HFI generations takes P010 and compressed P030
> (TP10, V4L2 QC10C) frames as encoder input and encodes them as
> HEVC Main 10, but the driver only offers 8-bit input formats, so 10-bit
> content has to be truncated to 8 bits before it can be encoded.
> 
> Offer P010 and QC10C as encoder input while the codec is HEVC, laid out
> as the decoder lays them out, and switch the input back to NV12 when
> another codec is chosen. On gen1 leave out the NV12-style plane stride
> for QC10C, as the downstream driver does for UBWC input: the firmware
> works the P030 layout out from the resolution.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     |  4 +
>  drivers/media/platform/qcom/iris/iris_venc.c       | 89 +++++++++++++++++-----
>  3 files changed, 78 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index da8f3bd37f76..2d1daaf2a100 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -488,6 +488,10 @@ int iris_get_buffer_size(struct iris_inst *inst,
>  		case BUF_INPUT:
>  			if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC08C)
>  				return iris_yuv_buffer_size_qc08c(inst);
> +			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC10C)
> +				return iris_yuv_buffer_size_qc10c(inst);
> +			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_P010)
> +				return iris_yuv_buffer_size_p010(inst);
>  			else
>  				return iris_yuv_buffer_size_nv12(inst);
>  		case BUF_OUTPUT:
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index 2448fc453061..ecca4bc28332 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> @@ -1178,6 +1178,10 @@ static int iris_hfi_gen1_set_stride(struct iris_inst *inst, u32 plane)
>  	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO;
>  	struct hfi_uncompressed_plane_actual_info plane_actual_info;
>  
> +	/* the firmware derives the compressed P030 layout from the resolution */
> +	if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC10C)
> +		return 0;
> +
>  	plane_actual_info.buffer_type = HFI_BUFFER_INPUT;
>  	plane_actual_info.num_planes = 2;
>  	plane_actual_info.plane_format[0].actual_stride =

For P010 this still sends NV12 stride, ALIGN(width, 128), but P010
buffer has a stride of ALIGN(width * 2, 256) bytes. Please send
ALIGN(width * 2, 256) for P010 here.

> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 91e70da4d7b6..d324f0528895 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -86,26 +86,56 @@ static const u32 iris_venc_formats_out[] = {
>  	V4L2_PIX_FMT_QC08C,
>  };
>  
> +static const u32 iris_venc_formats_hevc_out[] = {
> +	V4L2_PIX_FMT_NV12,
> +	V4L2_PIX_FMT_NV21,
> +	V4L2_PIX_FMT_QC08C,
> +	V4L2_PIX_FMT_P010,
> +	V4L2_PIX_FMT_QC10C,
> +};
> +
>  static const u32 iris_venc_formats_noubwc_out[] = {
>  	V4L2_PIX_FMT_NV12,
>  	V4L2_PIX_FMT_NV21,
>  };
>  
> +static const u32 iris_venc_formats_noubwc_hevc_out[] = {
> +	V4L2_PIX_FMT_NV12,
> +	V4L2_PIX_FMT_NV21,
> +	V4L2_PIX_FMT_P010,
> +};
> +
> +static const u32 *iris_venc_raw_formats(struct iris_inst *inst, unsigned int *size)
> +{
> +	bool ubwc = inst->core->ubwc_cfg->ubwc_enc_version;
> +
> +	if (inst->codec == V4L2_PIX_FMT_HEVC) {
> +		if (ubwc) {
> +			*size = ARRAY_SIZE(iris_venc_formats_hevc_out);
> +			return iris_venc_formats_hevc_out;
> +		}
> +
> +		*size = ARRAY_SIZE(iris_venc_formats_noubwc_hevc_out);
> +		return iris_venc_formats_noubwc_hevc_out;
> +	}
> +
> +	if (ubwc) {
> +		*size = ARRAY_SIZE(iris_venc_formats_out);
> +		return iris_venc_formats_out;
> +	}
> +
> +	*size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
> +	return iris_venc_formats_noubwc_out;
> +}
> +
>  static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
>  {
> -	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
>  	unsigned int size, i;
>  	const u32 *fmt;
>  
>  	switch (type) {
>  	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
> -		if (ubwc->ubwc_enc_version) {
> -			fmt = iris_venc_formats_out;
> -			size = ARRAY_SIZE(iris_venc_formats_out);
> -		} else {
> -			fmt = iris_venc_formats_noubwc_out;
> -			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
> -		}
> +		fmt = iris_venc_raw_formats(inst, &size);
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
>  		fmt = inst->core->iris_firmware_data->enc_fmts;
> @@ -125,19 +155,12 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
>  
>  static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
>  {
> -	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
>  	unsigned int size;
>  	const u32 *fmt;
>  
>  	switch (type) {
>  	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
> -		if (ubwc->ubwc_enc_version) {
> -			fmt = iris_venc_formats_out;
> -			size = ARRAY_SIZE(iris_venc_formats_out);
> -		} else {
> -			fmt = iris_venc_formats_noubwc_out;
> -			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
> -		}
> +		fmt = iris_venc_raw_formats(inst, &size);
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
>  		fmt = inst->core->iris_firmware_data->enc_fmts;
> @@ -217,6 +240,8 @@ int iris_venc_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  	return 0;
>  }
>  
> +static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f);
> +
>  static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
>  {
>  	struct v4l2_format *fmt;
> @@ -263,6 +288,17 @@ static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
>  	inst->codec = f->fmt.pix_mp.pixelformat;
>  	memcpy(f, fmt, sizeof(struct v4l2_format));
>  
> +	if (!check_format(inst, inst->fmt_src->fmt.pix_mp.pixelformat,
> +			  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)) {
> +		struct v4l2_format input = *inst->fmt_src;
> +
> +		input.fmt.pix_mp.pixelformat = V4L2_PIX_FMT_NV12;
> +		input.fmt.pix_mp.width = inst->enc_raw_width;
> +		input.fmt.pix_mp.height = inst->enc_raw_height;
> +
> +		return iris_venc_s_fmt_input(inst, &input);
> +	}
> +
>  	return 0;
>  }

S_FMT on CAPTURE can switch OUTPUT format to NV12 even if OUTPUT
queue already has P010 buffers allocated. Please return -EBUSY
here when OUTPUT queue is busy.

>  
> @@ -277,11 +313,26 @@ static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f)
>  
>  	fmt = inst->fmt_src;
>  	fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
> -	fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
> -	fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
>  	fmt->fmt.pix_mp.num_planes = 1;
>  	fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> -	fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width, 128);
> +	switch (f->fmt.pix_mp.pixelformat) {
> +	case V4L2_PIX_FMT_P010:
> +		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
> +		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
> +		fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width * 2, 256);
> +		break;
> +	case V4L2_PIX_FMT_QC10C:
> +		fmt->fmt.pix_mp.width = roundup(f->fmt.pix_mp.width, 192);
> +		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 16);
> +		fmt->fmt.pix_mp.plane_fmt[0].bytesperline =
> +			ALIGN(fmt->fmt.pix_mp.width * 4 / 3, 256);
> +		break;
> +	default:
> +		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
> +		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
> +		fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width, 128);
> +		break;
> +	}
>  	fmt->fmt.pix_mp.plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_INPUT);
>  
>  	fmt->fmt.pix_mp.colorspace = f->fmt.pix_mp.colorspace;
> 
