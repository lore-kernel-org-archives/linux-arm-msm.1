Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630299;
	b=iRK6Qr7GF4/gToWU2eXM0ErccXwSV6dA0/tca5tpeQO4mbrmjE/vGR+I7rZ72ccPRp3n
	 OcjhW/dHSJv/gT46mdz1IV3OwRr7Q9lmXPChWonBet6jAzUSUZrvVZvSsXbNXEnjdd7iO
	 yajBE1KdOpwJcQk/5XQuAtX316bYdiuxTLDwKCiCCgdJbBGMvXsPZDcu5odxYiy2C3b8F
	 SDJLR7QkWbr9yEHGphj0zTlOYbh9+8mBrAvscacoNEouFJpTMafyTEX5joqiYofhIX1ec
	 n6UmWBO9KA5h095B6JP7SqWCQTlGTzGZsUavUpQP70QPWnDjMp3AtSS0jWK8kvClpLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630299;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
	b=Siqtk9wGPMsnykovSW3K2d0j4hpr8z5hIa5vhfasleNQ7elamwzDeU8f2XbbwMgmmVEg
	 9xL36QN6BqTjYcEXcTFeaUH4NRuJsG4dkl4OTJZCe2wD+PhFBIGD50CJfEGmQVaNPCaGw
	 FUi8haFbD3omVXRaKAZYV6ZgGpIz44f/JERIPAeTzd9bw85E6gct9vzK3/kLpws4/GtOX
	 GGyEBbgog5sZjKzYcbAP3zAU7lplNELdUHQGdBLXQHxC1+f3ovEA91eAKLQ3RMczwuXVF
	 Ntf7XBLE/AsLKAfOWIPfN2p5SUN3PwKKtCPpFpBdjpJT7tt169ZbMDrucmkpYU6xyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITEAoNw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMUJ2diL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA72606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 07:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA72606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITEAoNw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMUJ2diL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jt4f2933027
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 07:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=; b=ITEAoNw7/lFLdgjt
	slNDkBuYf1Dw/iky6mIrrTnjJyKBj5DU7K6da0t64GS3dkwi1uhOJalov6paJf9A
	mKezdLdirZzDp9FS1roFn8k1PJ23rYNlbxyOHCyiuKtSpJEj/b+9G4egb1RSEoeq
	GKuX4/pE10cTAhP8ArQUxAQNBj3U29t+MxAIYMZ4JYilwCW+8N1lxQsQ1sO83bI1
	MYq/2zzNRSCY+6mv0a4mbognY+R9S3G9Kh4RJxHTmZsGQB+80YS0KiAgI86qRrC0
	KsD4eUCzDMQmF7FLh1B1UXkYpcmQ3+4l1AsJbkK+ksJm1dFIK8aUHtS3u9aa9o5/
	Zq+kcA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6f9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:58:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso4224122a91.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 23:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630296; x=1797235096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
        b=KMUJ2diL8xL5glgBX/cFbT0l1KsQs7lWQWY685N/islwcXmTRJgOFxHXIxpncvHVYT
         PhmBYb0T2j1N8LsJkqRGAaoi6K7mGjamWfErKbwvuOyF7/QWyWzAqXtjYlDYTjXvoS8j
         GFuMLIRsgv/92SXy9/6VqPzgxdCXDHrrw7FribEd/u92n/9FZHf0DXp4h33faLRUfIl9
         f+ctsvDsaHvE/i2LhpIQcFATNmpW/lVN0TH54U0DCqwDr9FmlSVXNZ7AlH6fsV1ZVg3w
         8fBAUoJUeV6aZfTG/6OhFjfIbaP2VzFknyYComYwM+j+DxHAr0JvM5B3h5ZDUE1ANOyR
         39rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630296; x=1797235096;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
        b=GoXdnaByCv9ufxOBVI/ZWe43Z5Q/FJ6rL1sJZAjjmMrVhx44u0B6Z7S1eoKVGffN3l
         7L91DYYmrWoI7+2r8PffWEGA0+ywEVyhXRiDZVwX281rbtsQUahZL3ByQte4hu7ETUNN
         F1jid5LubP/yv7oku0YRe4FK7cRCdU6YP+G2fnDSXxC+VR11hOT2egTaBLMk6p+TPwFA
         B2WGPrNcp4ZsKrdqDgWRSX0229kiK3FYhjg6SboSZlz4IXGFpBzzFd7ODj6QesTwc7SO
         MMZuYnu8OFZhx9H7OVbUGM0KksvLio7RqxCdm6AgiM0sznv8ivIBnHiGOuhou6Ik9SBv
         T1Cg==
X-Forwarded-Encrypted: i=1; AL+hErG6rSR+tInyqprjVIY4TtxcqcmykuofqXCFdX3YL8jICp8fUO9UCyF1uqYcyOOqihVFCoTXaIaA1ASrnLcM@vger.kernel.org
X-Gm-Message-State: AB4q+uGChB+Dc6WU/EIHWkzk+p3cBbKuro5o9vu/a35cHsZD7OWZm+Dt
	34VEPeHg0LrmhgLZBqm+nsKcHn4VTriyrADRzHupvG7WmOK1SPKp0bwkamSsGG12eLdgvpvzQ1V
	rh1QLJ8DymvaPtMFk4UlQAHfatC3yVCUg0+ICzqoroiosH1Hv+9q3JadH+URC0b6H08uf
X-Gm-Gg: AZFdTZdNpJB9ldJGL418d/OG0ZBUeANU/crg1Rd2wWd0gPKF8fe5hFU2ftCn2+Vm1Np
	advV5vVwYErxyOF5Cz9d/KgVJVdczEheDktMqVyPCD6LCLbtuDWdVrrlf2aoGBn/BJINp6K7goP
	Yh3XtRxFGolEhxy2aoinXjtUT6wjEO+tGphFdXHwywy5edYU0ENbN1rPIIHEr6hpAjDIrlvm74l
	9qiLr5W1mcI2purfu/X9WkZq60xHa3pIDmsb4p2IjMcyONO16z9PrOpdYjT5HU0KcLUeoZtS1Ot
	nD4xkR/F6y22PVzdYoiE7W0O5BWXgJuy13PhildCkhiO1869GuXUd0dp6+wuI3Aio+412bc6cHt
	WNuJBOxC/P9YZKQR3wTG9G2mG3AT0SyhfT3ZQXAvQ2VgFZbe0fsjFIyc2fpgmnyA1Sxy+ObyOMp
	nRF9Y=
X-Received: by 2002:a17:90b:240f:b0:3b5:f366:ad70 with SMTP id 98e67ed59e1d1-3b5f366c483mr5773367a91.51.1796630295916;
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
X-Received: by 2002:a17:90b:240f:b0:3b5:f366:ad70 with SMTP id 98e67ed59e1d1-3b5f366c483mr5773354a91.51.1796630295458;
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm20635942a91.14.2026.12.06.23.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
Message-ID: <2fafcb87-dbf8-4526-846e-88f30ae7cf65@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:28:10 +0530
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
Subject: Re: [PATCH v2 01/13] media: iris: apply the capture buffer minimum in
 queue_setup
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
 <20261204-iris-vp8-v2-1-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-1-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX0Rys5v8YTKD4
 fwNwgbjvpdaTRVTQ1gS1KYihh9aPw1lRsROUkqRztJxD5+Lc9ztN14ZDQAvpoF1yVImtgNyF/1m
 sIwYB3j9/PZO7E1umh21Qo4bRMgPDys=
X-Proofpoint-ORIG-GUID: ElK5XNmqkXvFYIzBqqK_tsavA_ZX9kue
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX0iR/4xR4kvpO
 imE0T3OZGi0es0q+Iqho81q6uucjZsENppRmJxWHVgwB8kOKzg7Tr+yUfUKLmKlPkNEVZTEMFC4
 9aJk3VsSN1o/xjeR/1i4+o7yr+1XFEzB7/tsAnx9cdIUH4F8gWRwI4p96Z7IhdD2yvJK4qyBKF0
 vlsrEwnqi63vVG8IecDfWBR0r/SSOqoD9NVC8eg6CAHUjhIVnfTFYb1SQGOmvq/ICnvVlhAftWM
 4BuRJnhpcnxOXhGj+cvDdb5qxVVWkqwSb1Mt/102i1QudPyiheB6v4zICQ6oovMqL4wkireeTHM
 WMjdMSpYJP/NCC4JILQbnZ7uV/M3GoksLBJ0w3NKnbL8eOnmC9APd+aKukZ2bmx+B38Y5NbInjr
 QrQTQNhjBYbn8jkQe2Yu2UQRIDz6xVObVhd6yuWIucBFAk8RkH+O9mlTYno7QHR5j/zhSSSbVFq
 5sRpxvvY1LOGIcokm5Q==
X-Proofpoint-GUID: ElK5XNmqkXvFYIzBqqK_tsavA_ZX9kue
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b166718 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=BffKWXVFPMAA3CPP8gkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Decoding a small VP8 stream with FFmpeg fails with -ENOMEM from the
> first VIDIOC_REQBUFS on the capture queue. The sequence change handler
> sets min_reqbufs_allocation on the capture queue from the firmware's
> buffer count, but it runs from the HFI response path without the queue
> lock. When the event arrives while REQBUFS is in progress, vb2 sizes the
> request with the old minimum and then checks the allocation against the
> new, larger one, and fails.
> 
> Leave min_reqbufs_allocation alone and raise the requested count to the
> firmware minimum in queue_setup instead, which runs with the instance
> lock held, the same lock the sequence change handler holds while it
> updates that minimum.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 3 ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 3 ---
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 4 ++++
>  3 files changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ffa98139f0eb..a1167ce524ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -32,7 +32,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	struct hfi_bit_depth *pixel_depth;
>  	struct hfi_pic_struct *pic_struct;
>  	struct hfi_framesize *frame_sz;
> -	struct vb2_queue *dst_q;
>  	struct v4l2_ctrl *ctrl;
>  	u32 full_range, ptype;
>  
> @@ -162,8 +161,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> -	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> -	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
>  
>  	if (event.bit_depth || !event.pic_struct) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> index f0782c4b1e6e..69d5f0639fae 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> @@ -532,7 +532,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
>  	u32 video_signal_type_present_flag;
>  	struct iris_core *core = inst->core;
>  	u32 full_range, width, height;
> -	struct vb2_queue *dst_q;
>  	struct v4l2_ctrl *ctrl;
>  
>  	subsc_params = inst_hfi_gen2->src_subcr_params;
> @@ -660,8 +659,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> -	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> -	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
>  }
>  
>  static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 8faf709c26c1..2d5052782975 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -145,6 +145,10 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
>  			goto unlock;
>  	}
>  
> +	if (inst->domain == DECODER && !V4L2_TYPE_IS_OUTPUT(q->type))
> +		*num_buffers = clamp(*num_buffers, inst->buffers[BUF_OUTPUT].min_count,
> +				     q->max_num_buffers);
> +
>  	*num_planes = 1;
>  	sizes[0] = f->fmt.pix_mp.plane_fmt[0].sizeimage;
>  
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
