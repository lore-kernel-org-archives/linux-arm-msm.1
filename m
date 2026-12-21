Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860790;
	b=KXrk4v1HiBebYXgeBVC9BY0fBT8K0mHKXgkNwS+oIBU7+J/ivePkVo/vHG/zuufg7yrS
	 oi7yTAxFR3a+N/Qgyz7KTc1aA4XHG0girU9TlWsFV5TiA8Av4QCN3xy37tH9XiOw4VyyD
	 Ff22mjYRaemQhQ8IRHs0+qVzX/zq4NWEqRwq4zH4Uk9wyg0Q9+vZr35UXlahzTy18WCLm
	 eIFg+ut7wO4Yu9yiAzIgdrj6YeuOoAklnTBmz63efOzTlJqSKKNXdmIjN5D0KFhl4X7Z8
	 PQH5bk19kwUVii61zZxwx5wWyVeEj1nh7GvIFr+bJV0zcgIk0urNBW0b9mW346WoFRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=;
	b=gzYIpeB1+qMzvW99+yMfaAALtJM10qtUtxyUtHIddqJooWKz8cQHoB1QnPOtghD1u5gd
	 lWqZcmvjvAKUtFEPexPev6qgV23q2P6b1sAGNyZfFjZ8cts9vzCmnUmTdulZUGdCGIQLj
	 O7FYm7f+rfxRfYPX+NxNaIDQrgb3gkQ8IWFC3oN8DeO0T38b1lKSj35zdvM7lKVItut3W
	 FMTcKwyw6ViBuJ8SRix/28PPH0ztxHupo6VLuZPE1eDm6h7TiTWq4zgMN+4b4AIUnG7+Y
	 P5zjRSOLXpo+FJioM8rguXMuYsQacBW7RtBSfMhzDNVG14C2Uz3lRzfNfstYzo7Gc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMRDG3IU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSjOx2ba;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF57D606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF57D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMRDG3IU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSjOx2ba
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUt0K095549
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:46:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=; b=DMRDG3IUPt0gI+Th
	SUBOS/Ui389DFD//fl+TaQVfKkIX1XVCx0SXNzDC/494zQ7nLPGI5j3Vd4n0lk5S
	zTB5tr4+BQcgj25xFwIgFSDJU6hEzY0C7ysEf6pw1jLoa4GrMwPeTzpYpkEN2WkI
	chWu6g0DhaHjzK/3LmCIGZbuCG0gUXHyKS/SPs361h485O41VBxZdKhKiEoaPx72
	mAEjKEb2DFeXfAMzMDmqNCuXBw6K5YgAqPnZVgChP15LvY0stE33P9IhvSh36X0n
	jIu8sz60g/dRLeKkWY+DqqjCdkQn9ZNJTBPvERgOflpRRYxp1uLrfUxM35acEuye
	HIZO4A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahe2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:46:28 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so40444305ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860787; x=1798465587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=;
        b=KSjOx2baFVS3Fk1v0mlmNJtm99S++vv950gaXXhCTY/honYOj1oSFv3AE+2c8VWceW
         ZCUGIQGn/V0YXvQ8o6yGBhlTOJ4a5/90KaYtMQHpt6VaA7JpK6COxW/zyAFYg5dfL9Sd
         kHGYt9Oyrqsu7TCPP6BV041N69VAd6CzONN1JkaLQUdhb9CW9w2daGMIkXrugmy+a8Nn
         hFUlNAa1nvz9sPqYf4TTVmvkbC8OejiXP5Peygy5lWXVAQXIUS0GTeLEjlTudcBw6M7x
         6oTUldHRnGKai9NSEeiWVlM7WcCD+YjJJqLceWz1r9dQErasOCIdzeph0qlP8l8zQBJY
         Objg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860787; x=1798465587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=;
        b=RId8qm1kD4yiSf3Km/85As4751eUtl7eiVtk4DOM/kUupUQjsmwi4ilcKnxQXkx4wC
         ywVH3Ee48FIx5cRPo63X/f/Bw5e7s7hdP6TKeUnS7pPxqvxmjQmMT4jPGV41EEvHzsux
         4S33TDdr7Wcj4MHxanrd05cF+iEW9cY8o1Ve4ZJZEGXE/4BWYTiqeb+3AbPEiHqTOMj7
         VAoHW1nSS2HRrKyMeW1dmDH6VjfTUyIbLoDzEcnvNeU8b7mXGOw56KIyU8VhqMPdEKwu
         qurYDw6gxQmrUZmaOYmsUjdCx2dQZO4o4uoKo7B6UHLaxdgZhGXMoS2wWugkITfJPUqd
         dz+Q==
X-Forwarded-Encrypted: i=1; AL+hErESuU5Nbk+NzbJWNMJciWKgZUznH4WwXHnkJwEqey6NFPetuAqa4Q6J8kwRT6gBCfW40DFq5hFw/QE+/qH1@vger.kernel.org
X-Gm-Message-State: AB4q+uHMUvrd9TChOIJ/zPmiOOzR2X4oDTNP0rKO30gsL2BhKVpuALMX
	9MBxvMxYXLxlFuVKWVSmdun8yjkbUmWu00eSoa3IXbuBHAnQHukOWWbj6VBB7EyjLjUtWCPGTF4
	VjwCtJjprTOUj1ekMv9I14sqESJ4sfExsr7kbukhavrfd5go6PRrWU7r0q6i4TMfa44F8
X-Gm-Gg: AZFdTZf7jZJVjWjcWTyZjcjo0rrLPTU5U+/cpGoXoU9ty7OFMAhkVoQp1+3I9wBx2cS
	EZz3uhQKM3ye9K0m4I86lizYQogSGekxYy3jM1ZMiM/5pKKw4obIUj5HtHwsHgu1phZOOyKc3CF
	suGSXYGYEdIaW3lTcXgbBOfC+vJwhmHNc8zsxceIYuy6oLF3Jri5rxUlDKZR65ub6ySu+4wku1D
	2bw33b4tBV1DuP7sv/nWXYLbiELfMdomyQ4rZyQrQjDR4bWRgFytJmozvxzvSTVObLPc0m8VObk
	MgMvV4jLRbYndzRphojhlCfLl0xhJX0qxQp6Bbz6KUP4YkGHANNczEJmsmvlw6wfpbhJiJskeCL
	RoBZGAsf64z5bnMJXzn/fEDPgE5S7cTlIegonJZppfux4xHILg/a/Wf0dpPpf6MRujz284B7Aug
	xr7wmqeGSSAu/9aA==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr3751626a91.19.1797860787350;
        Mon, 21 Dec 2026 05:46:27 -0800 (PST)
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr3751606a91.19.1797860786860;
        Mon, 21 Dec 2026 05:46:26 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm7674951a91.5.2026.12.21.05.46.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:46:26 -0800 (PST)
Message-ID: <00d13678-f3c0-4875-b8e4-10e7d4f00462@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:16:21 +0530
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
Subject: Re: [PATCH v3 12/15] media: iris: accept gen1 encoder output at a
 non-zero offset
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
 <20261213-iris-vp8-v3-12-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-12-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXxK6/eMJmxNDU
 TXpHN5jog1NlXkJIC+FRr7Sb2gdczV0WWVh7RKWorCGBGbBHGeYMKpk/oMU81njVFnuaRoV4Uqr
 bO3XCsmTpOA9/ZjKYFt3p4UcBuKvnEY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX0fSdELlAB2vW
 2TR/ar3zmdOFcCnW8zG2s1xICaByMzqa6qzD+6ZogZh6YIEcCa5KK73b/lowyk+sHeMHg78/LCK
 lWxOL+YUw3hXHIWiw18OX6felDRYo+IClGceig8zyqJuvT/SZdogiGNAsj9wIio7VG+CJRkDn50
 TTdqCyFGVQ5Gmmh3oglECC4An5xmqN6s76yA2nMGEzZpRHSM9AIOj30N6A2hHU+VXR+IBMu8i9A
 Lx+t2bL9GLpiLWVKfMQ5Rlk7ya13mUKbZYt2t/d738uQmPoWm78xSB2DUEVT+lynZ6YjW/QMvpy
 DPx7wDE2q3v3LIy0gRpRSrkRx1RpBhOKcfCo8ENZQERugLdtXaNZs6Q07XGEyPVJpbXVIuLWOAS
 yRQ3DqgihEuL3Kj+KD7DUVqcx9g+toAPREIChKFRslIPHHlGhPncsJPLBGaIA6Pdwl4ErdshoC2
 eq9Kehj1LGIa3hvWCDg==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292db4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JGY4Twr6I5ntgW8-3q4A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: i80bFHznUujkHbVLWeqDoZlU2h40eq4C
X-Proofpoint-ORIG-GUID: i80bFHznUujkHbVLWeqDoZlU2h40eq4C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
> and by the offset it was queued with, which is always zero, and reports
> the payload from the start of the buffer. Firmware that returns the
> bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
> every frame dropped with "error in ftb done", and the leading bytes would
> be reported as payload even if the buffer were found.
> 
> Match encoder output buffers by tag alone and report the offset through
> the plane's data_offset, with bytesused covering it as V4L2 requires.
> vb2 keeps data_offset across QBUF for MMAP capture buffers, so reset it
> when the buffer is queued again, or the old offset would be passed back
> to the firmware.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 3 +++
>  3 files changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index 5c0f76cbe828..7be3ca14c7da 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
>  	}
>  
>  	if (V4L2_TYPE_IS_CAPTURE(type)) {
> -		vb2_set_plane_payload(vb2, 0, buf->data_size);
> +		vb2->planes[0].data_offset = buf->data_offset;
> +		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
>  		vbuf->sequence = inst->sequence_cap++;
>  		if (inst->domain == DECODER)
>  			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 8de6d86e7c66..4d4bd5fa92d0 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
>  			if (!(buf->attr & BUF_ATTR_QUEUED))
>  				continue;
>  
> -			found = (buf->index == output_tag &&
> -				 buf->data_offset == offset);
> +			found = buf->index == output_tag &&
> +				(inst->domain == ENCODER || buf->data_offset == offset);
>  
>  			if (found)
>  				break;
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 6638a899ea31..0b0d798d024c 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -270,6 +270,9 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
>  			vbuf->field = V4L2_FIELD_NONE;
>  	}
>  
> +	if (V4L2_TYPE_IS_CAPTURE(vb->type))
> +		vb->planes[0].data_offset = 0;
> +
>  	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
>  		if (vb->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
>  		    vb2_plane_size(vb, 0) < iris_get_buffer_size(inst, BUF_OUTPUT))
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
