Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082862;
	b=ZZCSeQGXgtVUnGIAkMHtyhRIfdW3dI4pELJMS/PjxdZXlcKYjz+NH50jzGKgfba5oTcF
	 LZUURDwfZMWPQJwk36CmJ+eXktQBARlOr26AiQmXmBjmiLUbg5RlLvMHCGwUqOG6h4jIr
	 FEmeI34CV1hv/o8tSKq48NjNx5jkZayUCY9Pbo5Nqbv8h5P9r6QdSoNLTkSG3EgtQt/Be
	 JbCBi7MPvZOmicaC6vMe81PuCkCGsvjX2NW7LxwozOrBiJ+5sjBCEhmCzo9EOvP9gt8mR
	 uUo/G0+MTXEe1MwgeZ/U4+TqCTeJ9JEeNH/YouZnFQfRaTTrcxmZrO4ohHH+e0bCytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=;
	b=SuZXmLZQH8n2sqgGjimRqJOC/7X6RHEOatOCNN8cFue8r4wiQr9J4mvGGC7ProsPsdUV
	 UKFmWIB+qEGjM3SahD8GYxdxdyRztX5iFF3BEhofJHv+pYH+2SsDSoTF40yZH03okVuVc
	 c6BOr+CuB7mHosVBEDk0a/xCm2D26GQ0w1rvhF9G7A0SLqhpl3uaTAZjwvITzMRBYiF8f
	 HznrD6rO6CpgVHQrxCmuBlA7GIuwU9s5YIEepF8O6iPi0l5dOAEvATy5moEZkc0LL1SNo
	 YM8jziFlRUz7TwSLUAr3gxRdPrDzFvWy9MXtyPwI08em5TfcV9D25M3JtXFBG5qwMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TuSK84Vz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D2Dxujjy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E8A606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TuSK84Vz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D2Dxujjy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aMj01772486
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:27:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=; b=TuSK84VzV9CT9ByP
	eH8yAovMdK2zZvS3dhAvBomvewE1R88tEy+0Cwqt+VSfjpCADEEmdK/+ddcJ9lqi
	IayHs2Xzo2PWf0MMdJlGn/W6ykgdxLWxfirFDztlP8vLlCs+Edf1GpIee18vQUSG
	88oDS1iOof5BmOjO13cB8EhzzPrXrjNuEAJzS5cav1gDw+hiytUQbtX6LnpXak2L
	lnio3+1GlmGea5phWDvO67fbgJu1VkQj3L5wpPwrSmfSxnkF/8Yz/dBWqqFDDItK
	trPbAtjYfCIMX3USzjwrF8527rPrmvmMXF9RKPiBnec9gf1Lv+8x5fMrElClPxFj
	464JGw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw70tu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:27:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so1948882b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798082860; x=1798687660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=;
        b=D2DxujjytSKP6fyqkXV7usOZjjREttTpz2DoEhon5bI6Hl5Sw8QdTPhWAH66OY8QxH
         DIM2qJmCTMnv4BuEZdArSsYzCmlOv1CbGG3iq7Oe4xmB82TDJ+4OeQQZ7hAUGRlmOOXy
         Lu8Hp8/EDgTlgEem5lF2/x7IumSdMKZhn9PEOSioiNy5XOgd4rKz0OuMNBGwZUaIv5Ok
         80+vC/EWzDVWvvQVZt0xOuoar3tr3HIPS1KFb1oobl/i4BszK9QN9xVIhv81LhImoTF9
         uRtaiJljn/ykiQrY/69sDutPFvztjeznaW/AbfIaWK+0If3J9auNTew+NRFH0Ds6xoOx
         XEgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798082860; x=1798687660;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=;
        b=rk5auQOSTMbBvnRE56yFlEOOPS+uQYyGpGRlN+HMmeV1jqKfG5zjnLAS4bJsWyfOGp
         oB/RqpTDEx/OGe36UCF22GUBMo48EAf+mS2CLUUbhbXIRfEFsG22BoBKoMl7+b9qZ8/4
         oQD7j/ChF4ldaUZmbv0Ie4LWJCDQxucBoa2rPpeO8sbh2BpXodmkdhAS3G747xaDYU+/
         jdcwRdIKwimH4xgrEm4sEgJv9NHGQXq71+5tZK6IuQeTNa4bOc6gbqHSkwzU3DCOCg+G
         2Hjt1duGcOnhc/jo3GO1mnokf7BlNufhaCtY+W0ejEfm/s1BNUQVVqoLUhA/8gsKwK0i
         89ug==
X-Forwarded-Encrypted: i=1; AL+hErGSPJ4HBPJIINYvcZFncrVmHpwZUllOLeJwm/UsQLXooAHsdOiVsI7/yG1cdgrmZdIO5MrT2iYkym2ZBb66@vger.kernel.org
X-Gm-Message-State: AB4q+uEcEuMUgdgGC+Sc8c25E4yxi6LcxsMj7cdwzCZ53J/O434zUO1B
	yhPPLkc5f4A+3M0a14/WWMzN3UG9557w9yFYZAao1V71p33JE9QCmls9YwGpqnD620yYBYYnIYx
	vYR69c5/1ALFx37k5xtmE27gzaTG0xgFTsn6IXjbybtJCj1uAPmeCRxSvtGnaJhiKEdoF
X-Gm-Gg: AZFdTZc0sZUkFWf48uY7pQjT4NDB3wUA0+I8AdScZbPeY9rNYJM5fh2Zfk0iMQBRyUc
	LD/MUJ0zmObH5w2wfg9l+173z/xvTliiQvi+on7HApWAUahkNaRMk4eInBw7HDGiFIPoh6pCEma
	cfLb1JzBdl27nDtOZ4hzHlYWetTC3JVKzNy+BWYn+Mf7hrd9S6y4rVlgyGfzffdx7Tn0c+4eG2K
	bYLOhj03LDQPCpbj4HEy9KA52KKljcVGC6LWjlytvFMew7mV31rRcWv/0X2/43Spi+U2ELX8Wc8
	MhhZQxEuz3VUzsEJT7dgj9npVC3s0AjJfXH5YS11S1afgs/wwdNggIiVdOZInKT1mJ8NCOj8oHm
	5ms66njtVn5Ofu1OdWiljCuN6yt/UE3GpnWwh0n1pA51FOxIG61sAGXg3l90vKrZzeM49P3QNZW
	kItIP8ScIqOljOww==
X-Received: by 2002:a05:6a00:99c:b0:8e9:5d4b:4346 with SMTP id d2e1a72fcca58-8f274da62e9mr6422412b3a.16.1798082859562;
        Wed, 23 Dec 2026 19:27:39 -0800 (PST)
X-Received: by 2002:a05:6a00:99c:b0:8e9:5d4b:4346 with SMTP id d2e1a72fcca58-8f274da62e9mr6422388b3a.16.1798082859033;
        Wed, 23 Dec 2026 19:27:39 -0800 (PST)
Received: from [10.231.216.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm12139053b3a.22.2026.12.23.19.27.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 19:27:38 -0800 (PST)
Message-ID: <10afbdee-1e4e-41ad-95c4-85bb6b5ed4f1@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:33 +0800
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
Subject: Re: [PATCH] media: venus: Fix OPB buffer size update on resolution
 change
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Tomasz Figa <tfiga@chromium.org>, Hans Verkuil <hverkuil@kernel.org>,
        Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-fix_drc_issue-v1-1-b71aec516a0e@oss.qualcomm.com>
Content-Language: en-US
From: Renjiang Han <renjiang.han@oss.qualcomm.com>
In-Reply-To: <20261216-fix_drc_issue-v1-1-b71aec516a0e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _xyHS7s6MSznF7zwItmkPct_8qCy-f1U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX1/6Q/f/Q7lsG
 5ZXq+at6w9rIEQVqtyVUIoinyE7Io1SYNYIQJ+KfuU1w7859gNIVGlGnTrjp47datQCQBPISjzS
 1gRe5OJa3g9DhVoUtaTmvQ/8Wjc7ocfmIExPUp3MUlnSdbA3KoLAsUJ1GDds8zFxShGNoYVyzRN
 oxrrVxW6MPGFejn9ykgSVTHgt/hGm7r5ErCjFCCKsG9qYJCm4EKIA4sl2g8dLyY10uQKFY3mUKi
 308y6MBhShjo9BMr8jn33P7lEb5A2J6Arlw4wYTXf3wX2bZz6RlQm2/SPRbOVf7mpEFPEGnedia
 JdEnMaTbZMd7cvaZ4e7/ZXYRjz8LczZzlv2FRQV/B1wvsL3PLA1A++DPjPRoEoNUVvbkmsMpKIp
 RV6NmIXRsb4oSS14hOI42csuPMimEN0OpHU1RhcSuWjMqxotN0jVkMs37wunVY9ubfWNG4uoXPI
 R8jUYd5NiEOHMI0Gbnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX3ruPMA9OE+fp
 YS7HMP6NlVVWWN6VJE7m5s0t943MIJEOR0VCFp6tG33/M+cMaZBT0oPyvwt34kOzrncQJiyDkqU
 woCnXe8Knqe9NKqfCvO/AdnpINVzt9s=
X-Proofpoint-ORIG-GUID: _xyHS7s6MSznF7zwItmkPct_8qCy-f1U
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2c912c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=yZoyXs4di9v815XzTpIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240013

Hi,

Gentle ping on this patch. Since this is a bug fix, I would appreciate
it if you could take a look when you have a chance. Thanks!

On 12/16/2026 3:14 PM, Renjiang Han wrote:
> During decoder resolution changes, vdec_queue_setup() updates
> output_buf_size regardless of which output buffer type is used
> for the output picture buffer (OPB).
>
> When the OPB uses HFI_BUFFER_OUTPUT2, the new buffer size is
> stored in output_buf_size instead of output2_buf_size. As a
> result, venus_helper_get_opb_size() continues to return the
> buffer size from the previous resolution.
>
> Fixes: 130c0117e853 ("media: venus: helpers: add a helper to return opb buffer sizes")
> Signed-off-by: Renjiang Han <renjiang.han@oss.qualcomm.com>
> ---
> During capture queue reconfiguration, vdec_queue_setup()
> unconditionally updates output_buf_size. However,
> venus_helper_get_opb_size() uses output2_buf_size when the
> selected OPB type is HFI_BUFFER_OUTPUT2.
>
> Consequently, the buffer size from the previous resolution
> is used during capture buffer validation, causing VIDIOC_QBUF
> to fail with -EINVAL.
> ---
>   drivers/media/platform/qcom/venus/vdec.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
> index 4b8bd5cda2dbac88aac3ef638243ba8be1b6b45c..3dd98eea8911537c92b8887f2b8ba3a024c9f9d7 100644
> --- a/drivers/media/platform/qcom/venus/vdec.c
> +++ b/drivers/media/platform/qcom/venus/vdec.c
> @@ -1011,7 +1011,10 @@ static int vdec_queue_setup(struct vb2_queue *q,
>   		sizes[0] = venus_helper_get_framesz(inst->fmt_cap->pixfmt,
>   						    inst->width,
>   						    inst->height);
> -		inst->output_buf_size = sizes[0];
> +		if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
> +			inst->output2_buf_size = sizes[0];
> +		else
> +			inst->output_buf_size = sizes[0];
>   		*num_buffers = max(*num_buffers, out_num);
>   		inst->num_output_bufs = *num_buffers;
>   
>
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-fix_drc_issue-4b9aef18b432
>
> Best regards,

-- 
Best regards,
Renjiang Han

