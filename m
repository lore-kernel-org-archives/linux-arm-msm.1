Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860608;
	b=tmEXKwFzQemQBSvPM7w4iXIy5apf5J1/XLEsR3/AlerEmBIho3oQ45GpCIkruLSMu/lg
	 tr/Kel2+kZ10zJ1OnG6yk/9ziIB0LA5QzJ3bNYCC5XLpza7KGw30d+ngqkID+Fq+xRdSP
	 Oqs/2becsC0P3TrZAAYfuhlYidTjK9XxKh9wVyGnZP47jVFRdJYxuVgUrrvt/hqMV9c2u
	 w+CoOSagZqhHjtzKiWIpSercebqd1n/2waUcsiw+yAqEzh1XLaNO4ag401msf1eswNLD1
	 IMfztuhFsQnGGId5NRrEpigCjgLNjNe0ZP1GOxuQ1aWcfdHhKxts4q13TwUsILc0Ejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uqTk5gP3sLmyBntf4trJVODMOdG1+mRofqyi8/Od2nU=;
	b=mbkTEcDy6PzcUMBbkC+/qLTFDqR3Re6DVxXOuM1CBPwWp2/aeASqbEp2aWXE9BzrOyrb
	 h+EFqaGXne7/DXonr+W5g4gCvr372apFDx8mL7zKviFv4P7QaNyX1IhJgmLCaM6dFHHjD
	 P9ZZwbWMkL4a/dMhDuFPSsKpzOPg9e7vb0s0yXOCY9+/se+jfzXm9oDrKb+0nvFIHLwPf
	 xl4sNuJNGYZkP7KyYNRx8Yz7U1hePbaXKie7oORxdUV6FPo2YwAe3hwX7E1FtIoJI5z5n
	 O9GRaX351VVhYsxUMntDx8shZn9sHQn+bRfNxDaSt6q59izLLfYf4UScSYPDo/x2Txg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZMNi6+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VFmZQpSL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CDA606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CDA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZMNi6+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VFmZQpSL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5b93247630
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:43:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uqTk5gP3sLmyBntf4trJVODMOdG1+mRofqyi8/Od2nU=; b=TZMNi6+qiLFG0HKe
	CItSMv0TvVDgM6FnPQh8HROPt6nhkdvgWLgJothvOBE1YaTWHm68FW6CvUerfloZ
	d/jQPqOCRihuZLzxnMKoRNxSMg/c8+nHjuervtGdLLW/f+LQX/fIo2dVaesHTZl5
	YslqDdNZVfhQeqaaJoSmZ7Zs3KHUFEXhqA7tqReLvADtH4uGwjWd9NuKVb9WCX1o
	CtQ0WIjuTZHAn5ncUDTqh/sZqP8OUBxL/CumQctKDVH29fyNh/xDGLfTvymr3Nz5
	Uyy9ZYah8e4jZHNNgBzPxiWiMpeVwNQ97IkanjagN3DFMdrVGuzz2YPk4MSDOPFd
	oc7Lbw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189dkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:43:26 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so3226583a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860606; x=1798465406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uqTk5gP3sLmyBntf4trJVODMOdG1+mRofqyi8/Od2nU=;
        b=VFmZQpSLmkC8arew27KNsrOML+4FVNzWU4gFhPenG+dT+PrIAeC/EmYDLNaScBK2lv
         d01gBLAoZz00w5HILG3Cn6LqQtGORBvGZedxngLHaUxWQ0ZdbYEQ6TMZcEe7lAfNSGSq
         uUN2lyisy4ah6UDxsBfvgRuh38qe8ZZ+86GbNf4/ICCwiWQPkIjJJBoSaprvZlkeSmG0
         y12jrwkWSNcsbsnGCyV7zqJRR/TcfMEw/ITB7UmhXNmqqNBUj+hs+DwKSF3dBc0QjCFD
         uIqDxcH2zmn3jdFUmaccogqmv4ZimutFNnTba+BU+/wn0CifG/c9Xy1c/1ZarZkl6bFY
         FsWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860606; x=1798465406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqTk5gP3sLmyBntf4trJVODMOdG1+mRofqyi8/Od2nU=;
        b=P7ZprI3LYLOtWLPp4uFRHa1lFHKemicu5Nwq2z356OcDGwx5ey72FKtL6S8KR78cI5
         YSvQ7DBPPzq+2k0NDOfxLqlIS1pqgAKue8LmQrgu2WuVhxEm4DlZ1ufLquQbq1JECh3B
         i/BcFNg+VbVdgGaVqL0z13+hE2ouvXXf41WR1P3ljBQK0WYxs0T9uIG/IIlnYYNwRiTG
         KwxqQLqcLd1G3vN0KPrlqz/5XGP7CyLEqEGKpEpeihgSli9nhf5fdYXy+t11uODICqDk
         E95ZQUlly6y9MGcGAKZyRr+iNZEuQ7jmQJ2UCsMKfPGWC5fuFtdPZ4fkZCzfaeKvoQvj
         D7ww==
X-Forwarded-Encrypted: i=1; AL+hErESzgHrzjfQqVfZl9uGH2VftivK6KopaxF7v7PKzC6It8aJHuCp2txcDlBA07thfA6EDw0U+Sauhr8ULGYi@vger.kernel.org
X-Gm-Message-State: AB4q+uEmO2iGiZhWhQSJkqrGOZgUxsdh238UbHYeaEel8fcSopU/SpjH
	sxrUO5zDSXH0LVRR093RxRGgDCJZu82sNpwH6kh8kbZ7+vUXBv7lMpJnvYQlPzakCa4DFS3ym4S
	cPByT8uHJJ9zQBSgIWZhNyb08IWGuqvkIaR/2Oid5e1nBWWpP2hkNAqKOWxoGwrfTHBnh
X-Gm-Gg: AZFdTZc8QUisXGOL7gnOBz7HpiGr8LmTtlY3umG9kOls7pV6VJSmQQb3W9Y+sDukiur
	A3JRxGf29hDOke0ImQlTQCZxLQpD3gm6G29pZoE07LYoKrD8krrW4PfKVx6nF8UdsgjeW/+26wj
	9k4LK9m6puVf9Bv8ZjScTxFmIX2jLpVI7Aro6mX2DVFZ2B8cRSB8ZUJ9lE1Qj6wjQtJ0eI0VixJ
	GYrTvCKqz3ZNpshOvuMInLbvGNDylyxYatQLqGOKc8pwBmY/BqPi5NMEA1cj9/3wFTrHY3PWA0T
	lr0gEn201x/+GLh5vp5vz/Uh54slAQB2gaZCx7Cs8yNv5UxpgO+JLuYpgEez5o3p9wFl2pTIQAb
	oCBgr9W5KovyAPJmXzTcnmODJwH4jeHXe4EeMnMMcvPgfqF9NcFBpO0eR/6u1S64aeFJXUSci8e
	vNO7LqQWpBvYbiyw==
X-Received: by 2002:a05:6a20:10e6:b0:3de:46cc:b63c with SMTP id adf61e73a8af0-42ccfc92bf0mr6360995637.11.1797860606021;
        Mon, 21 Dec 2026 05:43:26 -0800 (PST)
X-Received: by 2002:a05:6a20:10e6:b0:3de:46cc:b63c with SMTP id adf61e73a8af0-42ccfc92bf0mr6360973637.11.1797860605560;
        Mon, 21 Dec 2026 05:43:25 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43d5544casm220837a12.2.2026.12.21.05.43.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:43:25 -0800 (PST)
Message-ID: <bc990164-c8b1-4b6a-a2ba-4baeaba03b60@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:13:19 +0530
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
Subject: Re: [PATCH v3 04/15] media: iris: size QC08C buffers to fit
 field-coded pictures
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
 <20261213-iris-vp8-v3-4-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-4-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RIyIA6cFOg4i3B0zZ-6Csad2LrjBCqAt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX3UF55u99+kju
 BPnZNs/b7+EQiD5sJnsCAYLpqQYwVlaxwHKKCTEozHcoIBkF6wU8Nh46IUFJKmvpWU8RGqr/EzV
 +GSX/i2kX5Ei8Tb+cgfMVEsycCyxMf8=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b292cfe cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=hhwyD0wB__BlksK461UA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: RIyIA6cFOg4i3B0zZ-6Csad2LrjBCqAt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX4bYP3nfpw0tm
 gfEKyjMqMbE+/QGyNRUhY4vbTlmNAbePXyGjYWKmqgJKiKzEYpQs14eAHatISrMUedbwtsMG9pN
 qDv5RDSTBaOorS+kjP1QBZYD8dL4chuKzL6si/4Rb47vB3fpO49t1WFrjA3sG3Of9IMwsRh/RpA
 XKqE0CBCakhLxa2Bkg15ZdOPoPO9RzXmWdbZaMXczaqsJ8lMgXYkV/4++viPkLs7xS9jMEP2MOJ
 V5mjFbghMJCzN7bwH3m+fh2ZSf48EfybKnwNAsgC1P+kTB6lOMrclyjmmuIDdTFlkYnqlRcnzoG
 JfwsMOXNxzYrS/o8WTx+MaOG1GOJCSu3n9ozgEcyMY16XeuvEUJ3pG6IArjJ2AqaDY5Py+t/9gT
 f/TlV5USDm1GXsIFV1QC2RD4VrhzM9Irl6XqS7ELgCXYHtiNNNUuqh7VQTFqpiXB44uC472LouL
 g89iSqKaGv3VOUoVGmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032

On 12/13/2026 7:23 AM, Dmitry Baryshkov wrote:
> Decoding interlaced content faults in the IOMMU: the firmware writes past
> the end of a reconstruction (DPB) buffer. iris_yuv_buffer_size_qc08c()
> lays a UBWC NV12 buffer out as one frame, but for field pictures the
> hardware stores the two fields separately, each with its planes and
> metadata aligned on its own, which takes more space at most sizes.
> 
> Size the buffer as the downstream driver does for both directions: up to
> 1920x1088, take the larger two-field layout, otherwise one frame.
> 
> Fixes: cfd71b14b0d6 ("media: iris: Add support for QC08C format for decoder")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c | 53 +++++++++++++++++---------
>  1 file changed, 34 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index eb8de60c1177..b5588fd8997e 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -228,40 +228,55 @@ static u32 iris_yuv_buffer_size_p010(struct iris_inst *inst)
>   *
>   * Note: All the alignments are hardware requirements.
>   */
> -static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
> +static u32 iris_yuv_planes_size_qc08c(u32 width, u32 height)
>  {
>  	u32 y_plane, uv_plane, y_stride, uv_stride;
>  	u32 uv_meta_stride, uv_meta_plane;
>  	u32 y_meta_stride, y_meta_plane;
> -	struct v4l2_format *f = NULL;
> +	u32 uv_height = DIV_ROUND_UP(height, 2);
>  
> -	if (inst->domain == DECODER)
> -		f = inst->fmt_dst;
> -	else
> -		f = inst->fmt_src;
> -
> -	y_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width, META_STRIDE_ALIGNED >> 1),
> +	y_meta_stride = ALIGN(DIV_ROUND_UP(width, META_STRIDE_ALIGNED >> 1),
>  			      META_STRIDE_ALIGNED);
> -	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height,
> -							  META_SCANLINE_ALIGNED >> 1),
> +	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(height, META_SCANLINE_ALIGNED >> 1),
>  					     META_SCANLINE_ALIGNED);
>  	y_meta_plane = ALIGN(y_meta_plane, PIXELS_4K);
>  
> -	y_stride = ALIGN(f->fmt.pix_mp.width, Y_STRIDE_ALIGN);
> -	y_plane = ALIGN(y_stride * ALIGN(f->fmt.pix_mp.height, Y_SCANLINE_ALIGN), PIXELS_4K);
> +	y_stride = ALIGN(width, Y_STRIDE_ALIGN);
> +	y_plane = ALIGN(y_stride * ALIGN(height, Y_SCANLINE_ALIGN), PIXELS_4K);
>  
> -	uv_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width / 2, META_STRIDE_ALIGNED >> 2),
> +	uv_meta_stride = ALIGN(DIV_ROUND_UP(width / 2, META_STRIDE_ALIGNED >> 2),
>  			       META_STRIDE_ALIGNED);
> -	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height / 2,
> -							    META_SCANLINE_ALIGNED >> 1),
> +	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(uv_height, META_SCANLINE_ALIGNED >> 1),
>  					       META_SCANLINE_ALIGNED);
>  	uv_meta_plane = ALIGN(uv_meta_plane, PIXELS_4K);
>  
> -	uv_stride = ALIGN(f->fmt.pix_mp.width, UV_STRIDE_ALIGN);
> -	uv_plane = ALIGN(uv_stride * ALIGN(f->fmt.pix_mp.height / 2, UV_SCANLINE_ALIGN_QC08C),
> -			 PIXELS_4K);
> +	uv_stride = ALIGN(width, UV_STRIDE_ALIGN);
> +	uv_plane = ALIGN(uv_stride * ALIGN(uv_height, UV_SCANLINE_ALIGN_QC08C), PIXELS_4K);
>  
> -	return ALIGN(y_meta_plane + y_plane + uv_meta_plane + uv_plane, PIXELS_4K);
> +	return y_meta_plane + y_plane + uv_meta_plane + uv_plane;
> +}
> +
> +static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
> +{
> +	struct v4l2_format *f;
> +	u32 width, height;
> +
> +	if (inst->domain == DECODER)
> +		f = inst->fmt_dst;
> +	else
> +		f = inst->fmt_src;
> +
> +	width = f->fmt.pix_mp.width;
> +	height = f->fmt.pix_mp.height;
> +
> +	/*
> +	 * Up to 1080p the buffer must also fit two separately aligned fields,
> +	 * which is larger than one frame.
> +	 */
> +	if (width <= 1920 && height <= 1920 && width * height <= 1920 * 1088)
> +		return 2 * iris_yuv_planes_size_qc08c(width, DIV_ROUND_UP(height, 2));
> +
> +	return iris_yuv_planes_size_qc08c(width, height);
>  }
>  
>  /*
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>

