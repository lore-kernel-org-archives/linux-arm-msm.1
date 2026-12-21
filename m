Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861488;
	b=nJ4WdY7WEAiaJMtPTNgOYgwKJqwLKo6yrYJyVsme6p1hQArCC/TbHLCtb8E0zm7nnaYd
	 J46dBqiS05zJpufCyxl2p31Y7Qoh4yCjWaa5r/lhSe3cTY05kMxX5gW/caenZn8+NRwRv
	 30OSoh4a6Y3+47nMcEBbpzewIwgZh3fDaZ602uIqRaujrZDJxoYyWJNo1w2xAtUFIbk+f
	 BYYFdrQD1EhI6ktx1g9XiHZ/Kd95fAn/BLqY4f/ieltmN0ii3ypFxIzlCL8ogGSiBLyZw
	 KgaybGRSurTpXr1bSVN9/l6TtCRP4LzfvPV1GVLXBjtJ22ABRSOlpeTiZmjQdH7JaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=;
	b=KmSsb2TxnIQuBpmV3yMZEVttcooMybS4Qc/AOquE2gVDcDo+tG4UpMvUAZ5hkCUooKgL
	 sVg0p9Gpw+Ake838yXwIjAgIakttW3e9W5x7pyDOlnqVuCTQbZc0SL0UzoIaBxJQJCJQE
	 843mLlqh49DbsJ9Fru4ekO5RTkvcJDxpQQ48hcvvgLtjqxXzM4MZdvbQTtnDKZmDF96d6
	 t4t8wk+KzhWWoLDkxiaQ//Fh/jlz1FmUuXicWqjt2KsBZRDYPxVhuLxcd7sX0jr1QX0eX
	 ptcoBJEZ+Dd6P8QTL1NT41vpqSDDK3vCaoSsQDDRg8AJqv2VGAj2r8w2iy+5QbHn/aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt2fc7JS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qt3+YVGm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC292606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC292606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt2fc7JS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qt3+YVGm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVctl3465082
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:58:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=; b=pt2fc7JSpKxmDGiw
	jNyoXrGoLPXZl9XFSgrPDD0wDpTSwcURysIENSn63SN6LoKd+0K9Xq0hMjyNe3oT
	6EbEElhzxdgVxuivHx0wVips6523WbkniJGLAKH6nlrA0EspNky2wvg4PNxXb6OB
	zwULCJNW6tYrso2Lv+D57YBbqLB3avnBgD9BSxWQ6NzuL6jdhgEB5+hia+RSflDp
	CyIN7BKm4w23nptEvUvI7fbzo3EDacm2JoxszTHbRGiRd7iGA1zIeHn9LqXGii4p
	BKywHsV5j9vb2os/UU/TXU5edIIjU3gpo9fqJzoqqvUOZk0344aLze2i84Xa9zYL
	h2plOw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyggse-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:58:06 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so5767566a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861486; x=1798466286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=;
        b=Qt3+YVGmh8fHoqsCfXdN84CSGRU4g3Fi57TRDyPTjuEqdcMVSEs7S706Q6l6aeqlsn
         TXXVGoWIpXrQJ8uVWgS/KbIFwA2F78vfxEfLpAKrrF67Dfd6ZyrmiazU+9ErTkvSrKd4
         qgR96kTrPMhNs4fft7v7EI0RkE3aw05so89oZX2wAs5b8xB6mkxZrfeOpMqDXYS3PYKB
         0JrXzHOG1DXAfOyyaU6pHqjBQxKnI/MjZALas3RLQnK9nxHMlKzF6MEljn1DRNsx08Eg
         TKAgNnjaXXrIAyqqwy2Sj6bKqz3vmOMKC8MA/R67C6ftRyBGnmUEzQ6PgIPdW+4XRjyw
         Ph6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861486; x=1798466286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=;
        b=LhulCl23BFDf/PZ+DyMG7E8gh62ILxK77AKrE+DJJOo7+7DjvSopzKBb/5NJv3zGdn
         2hHCsMWMAzACTHSqNG+so2INVVOSARkso4YqV21/ObUwufYa6WYMRsLXUFt2zlEM5VAb
         IsvPLtitA7iLtJYFn41DyZlMO6opc1lU/NRa3kd+Jk6tXwewFK3nIVynWqsh1gGuos4H
         7sBPylDKRS14UVb4UcXDf9qj49OENm+pMwzCMsoTq7S8bdWulvRiZ2PrpM8n57jX2YLB
         K+39zjoXiJaNyRJmeXCfWLyTiQkGuoa9KGWRxAmfc63ElMXlkOj9Ln4FJROTUFhB6G3j
         oF2A==
X-Forwarded-Encrypted: i=1; AL+hErG6hBLoXPLbV8O1T9VAoBu2v9U4ii7IsOSn7nOSMsfqAMmzHHddPlcys81hHa16qhjqhHSTq57H5fSjWSa2@vger.kernel.org
X-Gm-Message-State: AB4q+uG036/bMvY7WbpoZ8jDhNIVfQCXNkUgdr3tt4cxjOB6T/4sqCf3
	e5w1FCy3DnJRuoSSNI19GzHiptzrw8I6DqI9HO4Xj2UTZoQ0QIWiQTk2QUJ4WrKfIie0ps0SICC
	HnuPLfV9DlV4/DlzUArIxsM7Wwj+aAEZWR0LMP9VOxRttP7czv0VUayyX3IOnqLZlNMgS
X-Gm-Gg: AZFdTZciCPld6LhoT9qCb2ldtahM6BRrr/o4u8l7LjwVKyswZyVdQD3RwP61ZJOJsp4
	WPjc5/BsR5/Mz0GlzIGgsKlOK60YrYy3M7uOnLif8/SJipioJ+PoCuzxlmDoe2O4clhU+aZYKf5
	d0cYBEIJ34FekaBVd8KxUp1e5IvrtI6CUnlsYJiznkXgYerI6xkIJGo1qr/RSWKKr2GEYP4ecsy
	cP+Zq3TdZbER/CCJog23zlmQXG42xZHOZFTWbG5Pi/Z0gSl8CDFDMFA51CCgjramu0W/DT9STiH
	5o+XZIxFUg/1isDk/bH+rao149hZx77xi/KAFGnrBRrjiyuDuiEaXS3zzJKWU0VHiJsT7UcxbXM
	A/gbwv9p0Fce4VPo4Uj3hyM5fBLDhPJE8SUYdQwHEWxx3FsOLLkx+ZdwdGvgFUUXnVXMAzVXYtF
	dFmll7wsUnZylZYw==
X-Received: by 2002:a17:90b:52c6:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3b9b7d38df3mr5171214a91.21.1797861485613;
        Mon, 21 Dec 2026 05:58:05 -0800 (PST)
X-Received: by 2002:a17:90b:52c6:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3b9b7d38df3mr5171200a91.21.1797861485120;
        Mon, 21 Dec 2026 05:58:05 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628f8e7sm5570655b3a.48.2026.12.21.05.58.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:58:04 -0800 (PST)
Message-ID: <71082cf0-6385-48b4-873e-4597b66db4f2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:27:59 +0530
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
Subject: Re: [PATCH v3 15/15] media: iris: decode interlaced H.264 on AR50LT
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
 <20261213-iris-vp8-v3-15-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-15-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1MYiqnEB73sk
 6ITWOhHMRo1g+EVCQxD5CbCMMJbHO4mRnTh+7PGRu9NBbjskhodkfnLX2jgilP8BErHlMn7bqjY
 XXuJDWs2kUtHnSOhmO5cnztTQC6l/ag=
X-Proofpoint-GUID: rs3zyN2FAMWCDFbrX71N5JeGSSQEOvL1
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29306e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RLanaYcfYbLEjVFZPBgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+0m5SMAvEagU
 pkgGbCjs67dCwW+DM4qDbB56M71UlslOBLGNRhsbWNnusEkV7G+DCrdveSeVMc5LXC9RA1q3lTo
 AyVn3RwIGVCkHncHpximb9ESexry4/yhv2A15gasU3+Jq2FUJn3c9PA5ubdWjgSOvjOQjyg9f21
 J0kYxPK0p8gZXhzT7erOq5DPSs/Ux7tQpurur2Cggtk3CuEIsQQrNphbmOp5UdqOtylbDSFaUkY
 slc3BxvV9Akcx0hUO3NqjKZwfJjKZPM+/Ekfqac17XUyXZjfDN3OSHBY2dFCi7eDxX/QWJb7qe+
 RZN1q6rfJldmc1/DTcs/kSivUgveLRLejqWVuJ7OlWyYXd1rhXqW5+ipcwqLNPuzVmzjKKPLWzf
 +6ckb+deJQpP8Q6BbtLVc0rKgBsCExlvMXOuycT6NlovAWNZhJpBEYG1/WmwJgVyzAfXq9Phz2l
 BDzOz1fT0QJY+OWD+mw==
X-Proofpoint-ORIG-GUID: rs3zyN2FAMWCDFbrX71N5JeGSSQEOvL1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> The Gen1 decoder refuses every interlaced H.264 stream at the sequence
> change, because MBAFF and PAFF streams crash the firmware on SM8250 and
> SC7280. The AR50LT firmware doesn't have that problem: with the check
> lifted, RB1 and RB2 decode all 48 interlaced vectors of the JVT-AVC_V1
> and JVT-FR-EXT suites bit-exactly through FFmpeg, field, MBAFF and PAFF
> alike, without a single firmware error, and venus already decodes them
> on the same SoC. GStreamer decodes all of them but the three labelled
> Extended, which it refuses at negotiation.
> 
> Let the platform say whether its firmware decodes interlaced H.264 and
> only refuse such streams where it doesn't. The firmware reports a stream
> as possibly interlaced without telling field pictures from MBAFF or
> PAFF, so SM8250 and SC7280 keep refusing all of them.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c          | 1 +
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 +++-
>  drivers/media/platform/qcom/iris/iris_platform_common.h   | 3 +++
>  3 files changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 8073e98e2a8d..78b84e2a6eb9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -1076,6 +1076,7 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
>  
>  	.query_buffer_requirements = true,
> +	.h264_interlaced = true,
>  
>  	.inst_fw_caps_dec = iris_inst_fw_cap_gen1_ar50lt_dec,
>  	.inst_fw_caps_dec_size = ARRAY_SIZE(iris_inst_fw_cap_gen1_ar50lt_dec),
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index f7b49f22ded1..3bbfa34b8b8f 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -295,7 +295,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
>  	if (event.bit_depth ||
> -	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
> +	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2 &&
> +	     !(inst->codec == V4L2_PIX_FMT_H264 &&
> +	       core->iris_firmware_data->h264_interlaced))) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
>  			event.bit_depth, event.pic_struct);
>  		iris_inst_change_state(inst, IRIS_INST_ERROR);
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index a949feb6202f..5449cac25fb9 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -277,6 +277,9 @@ struct iris_firmware_data {
>  	/* Query buffer sizes from the firmware (pre-Iris HFI Gen1 platforms). */
>  	bool query_buffer_requirements;
>  
> +	/* The firmware decodes interlaced H.264, including MBAFF and PAFF. */
> +	bool h264_interlaced;
> +
>  	const struct platform_inst_fw_cap *inst_fw_caps_dec;
>  	u32 inst_fw_caps_dec_size;
>  	const struct platform_inst_fw_cap *inst_fw_caps_enc;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
