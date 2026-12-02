Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206824;
	b=GJ8NX6WLqkKn1hiIbniwXwkHIbyOOVsUM3g8MYu5JzWm6eJCKG0ZJ8Ulq0U+pJ+l1TRh
	 RE6AtITEXXL5M3qiTPqXqfGCfAarLJSvbOgtkRH2yc5Zn4H/ruLInutIHlzN91/91AYa4
	 LVAUsb50bJV4dPV/gZFYdFUg1KhKsmn2Ubt3GSM+3Z8pwSnDAmGa1+i3Dt9LRrKs3CSCh
	 nu1B/qGKU0d/Snj+vzk3DfDgSOPmcbcAcWCV+7jSYGn+IRLB1IIP9D1KjJNLaC2DzujKy
	 lkbLzGiy8AMFOU5GAxzmzYKIEn1G0w6Xcy3HUrYnUoWCLNkY8rH3gCJfdBF2Mw/iEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=;
	b=J58jm87wS4xstC3ojwiv58Mddl10KHguRVmeAkiNljzcYZxXohHezTt9Gocr3auejl47
	 1xjdz+PufWazeWizfKDB4akz4yzodG8++Xv7x6GHRmz9OGGdNhbIKt6xNeyVznQJo6Wuo
	 1aJ6+Tt+Tkdom/iFVwy9WttSfYEMSeUrGXw8J7HLDGAaYRdbvrJIuaCQ/IEhETn5ny5Q+
	 ZmV6J0K4TC581QhsvNnYJMP03jEJWWt3cr8EEBZv22+yD6h+c9PJGjvILYS847xO6UL0Y
	 IBgzg5lDZWlB06xP8K2IZU+k6JDst7ZofrsJkAsS+lbOJRvtRzS7hcC8wb289/e1nWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LsCa7j0d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFltypa0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A158606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A158606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LsCa7j0d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFltypa0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAVO2383076
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:20:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=; b=LsCa7j0dAEgkTepl
	/m/y+wRP09YGSTmyL4tg0uD0iaMr5x+4lTSI/fwI8SgcazMMdOAZuhsdTNdZXQPB
	5ckRgRkvmfsycau4B+Y4BhI3XBkOMslk2xEHKWSmd2FnfLFhIfhPFAnBJJSsEwrz
	oQSYEZv7tiK6fL2asl/5u3PZP1jDcumZIYM8aT1DKlY08xIh6eWHAm0N4vetXSE2
	h+/JlK6KzRpL7VJHzchiEZQP237BNwzv/zCXzd6Y2gyWXJs25xVxXDO5zGa7IgIu
	BmRDnUVsFYwDCkyoifHFz4cEQ3D+LllWcWaOLQgCHbbCYKDYTt1D6DSDLBNx6hsn
	XXQqLw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9ju5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:20:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2358994a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206822; x=1796811622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=;
        b=GFltypa0XerHoyahrRnMz6tb8igrP2NUVdjgtJNouDhiYV/R28IXXjtpjtJTn8iY9j
         obHenUz6siI8WqJhYw7FOMzXPzHHHflKSV21vcuxuuTQOCz7sgqPXXq/8Q4AuZa6uVkJ
         uNzleiISwBSilN2/IZlxIwKTC0gOfJRSFj7MCe+J8W4LgXTJV5/CqLTCYOq0WnPD9QgI
         SHU4WXoHZtBz6WsMXPB/k5h0J76HnqeEv87SWR8WyQgSks36hKpNmK6o5zjBNLe8r60P
         OTvB20OMDaOWBr//crsJj7d68LcC/6tp20LogbVzmvw9fL5eC4yspkpELdeqOHDkdR3C
         wQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206822; x=1796811622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=;
        b=Kd2P8lgDzqjvQGtk5E9v3qgyYkxldLccM/TrXWbz08zmx0HLNlzaODXVlMeHXmSBi7
         yY0yHDOn9mLqt8GCFyuqbo33Yxyv24p3kfFoj3WOaSceomNDzj84aWfXv+hw4YQNNG/T
         u99/9q1EOmFt4dhiXg8yJczICxVQJLMJavZSyvAV2r+r5yPbPjT+Ca5IkWlEnda3DYMc
         Q5rf7dqHWlEC1EDAVi6vooKt4Z3sovZ2p2R06wCEJ2RvxPaxyKHNpiisXZ80M7XsHAFZ
         ejQfwE60yAoHDdzev+rg0qCRKCq6kj68/grdoL2z+c9aM4XUucOBs4M9GqiO8wvoRzRX
         3yUw==
X-Forwarded-Encrypted: i=1; AL+hErF2JYNBkNApjPuEWhZLt8zuHj4/X1nB9drlE+AbAUh1Gc16MoLMKQOPg7CeMSFKpugwvFrLFlDcOwGxf+RJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+14Tx+2EWCGT6/5LseGLnEt5k+Z90LutAIQ1tJAo1ayXaFQx3Y
	DMFmy3a4M9zuCZ7ZonGCTB1+Ihdx5apkD0ZYB6E2XFxT9dlLNW3+gopf6cTnsfx09TVkAazytyZ
	hajSXTeQyqQVYZieIJrQqunMW0FdTSXBydyeMTkjDwmY56ziNtAsYqg7wZzqdBORIrQ1j
X-Gm-Gg: AZFdTZd/R4bk7uPeL/LPDZ278ga79kEWaChkRRJwqpNczDZTT0tI6f6J3MvQpFrxF7y
	UiMeDkwNnTU5OJtrFk7unrDK8h5CotD2+WPuxw1eQvIu+5byPxISfNXt27ktIIyJ8t4nBXv049U
	Rl6HgVaIvp/tK/7jAlkRGi4G4CM0p21MG8nNGtV5Mxz8n3/+K915fkkzmmSdQom/bsNp0f6+3Ta
	PFXijWbPXSEWo3mT6+k2Ot1sSv/TUdFRA1tkIOKU0Tx+Wb1Nc+f6Eic2lXPPEQtRm4bzziTqd59
	Eei37vhKR1G7kJ9uyhvq1ZqUfAk0pN7tD/Jdxt1/Gm00/UEwYOYcWyC2b74bcaxeMq3iXKkZpvn
	XZVmLwEqFKnjOntoeylPOGeAN0xbdeEoh1xekL44GfT/H/k2alfEbz9+FPWYtuuwIggTUpFVnkR
	n11ms=
X-Received: by 2002:a17:90b:4cd0:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b41c92a56cmr39539096a91.38.1796206822390;
        Wed, 02 Dec 2026 02:20:22 -0800 (PST)
X-Received: by 2002:a17:90b:4cd0:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b41c92a56cmr39539077a91.38.1796206821884;
        Wed, 02 Dec 2026 02:20:21 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm64903805a91.15.2026.12.02.02.20.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:20:21 -0800 (PST)
Message-ID: <b592c467-d995-4cd6-9162-279610142a4a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:50:16 +0530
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
Subject: Re: [PATCH v2 1/2] media: qcom: iris: gen2: subscribe to the picture
 type on the encoder instance
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261125-topic-iris-encoder-fixes-v2-0-fe6af9761f83@linaro.org>
 <20261125-topic-iris-encoder-fixes-v2-1-fe6af9761f83@linaro.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261125-topic-iris-encoder-fixes-v2-1-fe6af9761f83@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0ff0e7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=IaNzAMV4UltgfAFRP_8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXxq5LCj51DEWH
 ZIw8iA1Y7cMMl301WrNb4UoUfGou74yiliDnHLxf19XyeHZ+778C+NrGSMuNGAogUQ+it5Qm0ss
 QrtSq67vQBuiGjYWvN8xjmQkruMaOUc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX+IoSjhsvA/Br
 ihfqhaDgBnrOOiYb6ImpiMQhGMxA65WZXwksaXnis792ml5qzSdEXopBraGSnHf0aDMJfQWV/6u
 AMb47nslHnE6muMqOuy2haz6DygtJFr7azAsE13KdLYdUJptpCFGbrU/yVnXeGHr23HMHNl/msi
 X9OC80g3p/IB9/N5wmG/AwZ2WFBYz6nsVIob3DuiWyHXEFCtlGg1IaJsFCKipTHdoAzV4aNGK/k
 ZFqaGfvKQLp9lgdw7WT4xKI3wlgvPBv+lp7pkSy2U1BM89V+SWP0N6Zo5u5CKMg5qRIe1U/fc65
 XkUX7oGKWp3+kIDp3c/JCWZi3zZqJ39e0LjpVhNLADAnkJBwWcyDR17FHppo3I4NY9jiTieydzz
 q1pBHt0/aEgEmSXtcUeLAYWYwQsioGeANhtKFRAdShJ40Vabn3sAnRH6stgOUcfWUek4hxP76sM
 whSGkTD/LqHPATLPbzQ==
X-Proofpoint-ORIG-GUID: 9vNSes51At4kbloVWyV0l9nDKXAqm1Oy
X-Proofpoint-GUID: 9vNSes51At4kbloVWyV0l9nDKXAqm1Oy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020040

On 11/25/2026 3:43 PM, Neil Armstrong wrote:
> The GEN2 iris expects the HFI_PROP_PICTURE_TYPE for the encoded
> buffers, but HFI_PROP_PICTURE_TYPE is never subscribed for the
> ENCODER instance in iris_hfi_gen2_subscribe_property().
> 
> Add the necessary tables along the vdec input and output properties
> table for the GEN2 hardware.
> 
> The tables are aligned with the vdec and downstream iris driver
> implementation subscribing to HFI_PROP_NO_OUTPUT for the input
> queue and HFI_PROP_PICTURE_TYPE for the output queue.
> 
> Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 23 ++++++++++++++++++++++
>  .../platform/qcom/iris/iris_hfi_gen2_command.c     | 15 +++++++++-----
>  .../platform/qcom/iris/iris_platform_common.h      |  5 +++++
>  3 files changed, 38 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79bbd06ef8d2..3b0fb408f05d 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -1906,6 +1906,14 @@ static const u32 sm8550_vdec_subscribe_output_properties_av1[] = {
>  	HFI_PROP_WORST_COMPLEXITY_FACTOR,
>  };
>  
> +static const u32 sm8550_venc_subscribe_input_properties[] = {
> +	HFI_PROP_NO_OUTPUT,
> +};
> +
> +static const u32 sm8550_venc_subscribe_output_properties[] = {
> +	HFI_PROP_PICTURE_TYPE,
> +};
> +
>  static const u32 sm8550_dec_ip_int_buf_tbl[] = {
>  	BUF_BIN,
>  	BUF_COMV,
> @@ -1985,6 +1993,11 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
>  	.dec_output_prop_av1_size =
>  		ARRAY_SIZE(sm8550_vdec_subscribe_output_properties_av1),
>  
> +	.enc_input_prop = sm8550_venc_subscribe_input_properties,
> +	.enc_input_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_input_properties),
> +	.enc_output_prop = sm8550_venc_subscribe_output_properties,
> +	.enc_output_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_output_properties),
> +
>  	.dec_ip_int_buf_tbl = sm8550_dec_ip_int_buf_tbl,
>  	.dec_ip_int_buf_tbl_size = ARRAY_SIZE(sm8550_dec_ip_int_buf_tbl),
>  	.dec_op_int_buf_tbl = sm8550_dec_op_int_buf_tbl,
> @@ -2032,6 +2045,11 @@ const struct iris_firmware_data iris_hfi_milos_data = {
>  	.enc_output_config_params_size =
>  		ARRAY_SIZE(sm8550_venc_output_config_params),
>  
> +	.enc_input_prop = sm8550_venc_subscribe_input_properties,
> +	.enc_input_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_input_properties),
> +	.enc_output_prop = sm8550_venc_subscribe_output_properties,
> +	.enc_output_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_output_properties),
> +
>  	.dec_input_prop = sm8550_vdec_subscribe_input_properties,
>  	.dec_input_prop_size = ARRAY_SIZE(sm8550_vdec_subscribe_input_properties),
>  	.dec_output_prop_avc = sm8550_vdec_subscribe_output_properties_avc,
> @@ -2920,6 +2938,11 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
>  	.enc_output_config_params_size =
>  		ARRAY_SIZE(sm8550_venc_output_config_params),
>  
> +	.enc_input_prop = sm8550_venc_subscribe_input_properties,
> +	.enc_input_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_input_properties),
> +	.enc_output_prop = sm8550_venc_subscribe_output_properties,
> +	.enc_output_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_output_properties),
> +
>  	.dec_input_prop = sm8550_vdec_subscribe_input_properties,
>  	.dec_input_prop_size = ARRAY_SIZE(sm8550_vdec_subscribe_input_properties),
>  	.dec_output_prop_avc = sm8550_vdec_subscribe_output_properties_avc,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index 388a36ff2b07..6131d22c579f 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -1059,12 +1059,17 @@ static int iris_hfi_gen2_subscribe_property(struct iris_inst *inst, u32 plane)
>  
>  	payload[0] = HFI_MODE_PROPERTY;
>  
> -	if (inst->domain == ENCODER)
> -		return 0;
> -
>  	if (V4L2_TYPE_IS_OUTPUT(plane)) {
> -		subscribe_prop_size = core->iris_firmware_data->dec_input_prop_size;
> -		subcribe_prop = core->iris_firmware_data->dec_input_prop;
> +		if (inst->domain == ENCODER) {
> +			subscribe_prop_size = core->iris_firmware_data->enc_input_prop_size;
> +			subcribe_prop = core->iris_firmware_data->enc_input_prop;
> +		} else {
> +			subscribe_prop_size = core->iris_firmware_data->dec_input_prop_size;
> +			subcribe_prop = core->iris_firmware_data->dec_input_prop;
> +		}
> +	} else if (inst->domain == ENCODER) {
> +		subscribe_prop_size = core->iris_firmware_data->enc_output_prop_size;
> +		subcribe_prop = core->iris_firmware_data->enc_output_prop;
>  	} else {
>  		switch (inst->codec) {
>  		case V4L2_PIX_FMT_H264:
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..cf5ae420f646 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -303,6 +303,11 @@ struct iris_firmware_data {
>  	const u32 *dec_output_prop_av1;
>  	unsigned int dec_output_prop_av1_size;
>  
> +	const u32 *enc_input_prop;
> +	unsigned int enc_input_prop_size;
> +	const u32 *enc_output_prop;
> +	unsigned int enc_output_prop_size;
> +
>  	const u32 *dec_ip_int_buf_tbl;
>  	unsigned int dec_ip_int_buf_tbl_size;
>  	const u32 *dec_op_int_buf_tbl;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
