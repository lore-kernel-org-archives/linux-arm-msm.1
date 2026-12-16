Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424178;
	b=PJPGGioGl2MeKuJlmqA737r7rU0dIczR1Ze1FE/75z0IYuvmXuGRZqG1nA+Jzqj6S4t7
	 NWyXiBHdVv94uEPsNthTJ5opMId6N8TJ5SJSSV8Hjsr6Qt6vw6QhURzF5pZn8FFsxx4Ox
	 zOeCw4ViVJcnMQLWuJHnpyNKu7Xi4kyxjkSRXOPARWOOnnY0b3364hC4tZsWSKVfrPCt0
	 aDnm8MHgOYoj9ioShWKLVUSvj7VW+ziqmWUC7Aa3WRudeP5/PFtJ13Ri3Uz42hjH9US/U
	 87VDtI9F5zsk6Rf58sd/GI2ZXfUmLR9BrblE50mswIErHI4rxHGmJ2QW8VT5eO+zbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8jma8V3qRK3iT2B7DVS8qJlWXXkPK5iHSdfffkwaADk=;
	b=4/wNTl4lXRpOvSDca+GZlOfso0acEHCQq9OpbOvFdmTCAhFc1GgIXBdCwk1ncZt9ja5P
	 2nf1GGYe/B+SpBiGJZPTaj/BL7tczpFbrunfPoZ81Y30dRaSgdJTXuKoFJIeL9xORIs9+
	 4LwLHnbxCt4mtHjQVQxJPmYATqgnzsSoj3R/Y5vivY5ILya97wDb97vOUZZb3srMiUQx1
	 sH+5lCBTGg4/xNLs80UHY7gB2vd6YrKYIY5UfxdaveXl2Aqm8VjBYMfN/AWJgCGFOwZS3
	 yOM1F1IySzMnZtds05o8gYVSXP43zhIoRt+A0xrjh59vRkvhXyypY1EQ1SA1vPMaxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JSud+IDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzKi3Cft;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802ED606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JSud+IDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzKi3Cft
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbfHt900152
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8jma8V3qRK3iT2B7DVS8qJlWXXkPK5iHSdfffkwaADk=; b=JSud+IDuYd+RwsR7
	m9SyGJZL6MZK+3Kz3Uw33z91+TNPti5t7FvUgSpTLOjcKLlZKKEXAE1rRHBdfGeT
	2mfHbshEaYrS+WOMQceZ4cQmDVjOMVR0FdmvWzhJvwwQ2843q9J+x0cD9Rv0RbML
	ZrNPGQe5PutShFNrfd9xAXxWKNJ4VJgYZSC2hPvvQPf0TYVPF2IdPN3Scipe57BU
	IdrmUtKjcKzpkvvSxtMLa1XXyiwI6b/Wd9HZLwmF0jl4HEA2OgaPZQp1yVIrEfEi
	wC7EzcmWxASa9v4h9hnvA7A2/hvPC5y6PNI4JQXkKS1FfSsJ6V7Norfbui0lIrsP
	Ijz68w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1st50-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so3974571cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424175; x=1798028975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jma8V3qRK3iT2B7DVS8qJlWXXkPK5iHSdfffkwaADk=;
        b=LzKi3CftoU3lhia95OxHyGfY9LlnfdjxoEUmtSWovGxahR9xEvn+93H3yVGcZHrZo+
         7yRd2QkxrEf56c/IjmTonEwouKIj0SDGO2jBb/AvBWLI3rn+tyrYnd2jv1JXbZtroVo9
         YZqEEas/CPpRPFi+N+fQxJinxfJYHKGAgllkyULYcPwy0mPVPMKzlxXUFOXsgdvnmvq3
         eNm0UII0WN+u+AjR/n5CAN0bJzP6ZTPEKkllnOrho1247QM7b9MYxxHiGKamNvzc2/7w
         Hl5iECTYpXmKgP8iRaUKPVupxOAfgp3XJNp1eMQUb5WKua8xSFhKAwZtZQreFRRfu8aG
         9E9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424175; x=1798028975;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jma8V3qRK3iT2B7DVS8qJlWXXkPK5iHSdfffkwaADk=;
        b=gepRnVmaPnlYxDm7GzsEnQu32ns8k0LoNmJi3I0NbMYcf7UKhadq0J8PRUSGkBOBjs
         c16XqUsYFTCfwO8JWF/YfTZJEU5fZ6aH9yocDa++90m96vA7HxBSjsC8qxiP+h1RXjDf
         6LOAh2KkwtjYiTAWV60ZCR4cpWnpx/WGkfXfjrLdOhlQCEPLtiryZbqplIjaf6P07LkO
         26YFN82UFA+e4/ZfFdfsbzk2g21Zn7bqe2JxjL7KCGw9G0j3b1vjWLyzXwvkUmasF2it
         Q2ZQZPkbQ5Nc84JofQ8WsRAtW9Yiaf7bZZ3/34Lqo/BV0eh+M/+OUizC6aSCDP2Rw9xM
         mE+g==
X-Gm-Message-State: AB4q+uHlCWR0P7yKVcZ9JM0cTBTmbYwyiOXvPPEznJ0krL0V5WFeLB51
	J+gAnutVVZVK+dJ4Dh0XoH8z2mKzR7F4hI9YIoRa5u/cnkAqIDCSHFxFM8oK84iPJOMAusEXeic
	msZsi7ywzHpvEuk+dyT/JSMSPtQ0rk+KTX7F3AXZZ9SqLx7bEEzD/tuZT+RtMxTOT+mWz
X-Gm-Gg: AZFdTZeNTyuLmP5qXBT8zHPiy6/IWqnCKFwrqBxGTxitt2WoG0buP9mZmxZBt1qiePP
	WvTRiN8r0sq9lXVW/MdCTuQ9NtywW0bmkR8IGRdnhN0+IVIAzMEVlVi+gYrWcplYaZG2KJFiocG
	Tek7OUudf3ziR6gZbcLkwwTPU5D+SIGFTZp8BOe2OC37rqqftqmRUzmK/vZn9jkeYtiQGp1Fh3s
	syPZcMLRPHu6VBYT3xgb1XYoRgx6OUD64V2imyFP6M9T/oTmlT22KYfBV0IKaU3q5Jt3qkBaHib
	eSoBmV10wSIpOdJoeRBxDQWlF6HiKL9ZYACH1lyLyEVHJw907zTwIr2O53IqQ8V6rD4CRqUZ9y1
	T6FQbk6wEfMzBZ/uPbr+OPgdn0e2Inlbh6H45FIJffkunxnE3RbgVqR/gc6kfEXsu1FInkYgqNq
	zvATwRXA==
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id d75a77b69052e-5604395db96mr18095661cf.2.1797424175459;
        Wed, 16 Dec 2026 04:29:35 -0800 (PST)
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id d75a77b69052e-5604395db96mr18091851cf.2.1797424170142;
        Wed, 16 Dec 2026 04:29:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fc9sm1831572a12.11.2026.12.16.04.29.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:29:28 -0800 (PST)
Message-ID: <e5014b36-c265-428f-8d1e-84bc328bf448@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:29:26 +0100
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
Subject: Re: [PATCH 1/2] misc: fastrpc: derive DSP instance and physical id
 from channel label
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_bkumar@quicinc.com, quic_chennak@quicinc.com
References: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
 <20261210-b4-fastrpc-mdctx-v1-fixed-v1-1-6f6e56bac731@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-1-6f6e56bac731@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX21yzW41c8p48
 jvO7CZKzNgnddRrHbdjctY1NINHb/hbKZ0movhI1Rs/KAkakCVhOcjZkK8fx+6RbEj1R/5U+PJ0
 8G0mh0DLgwbNBBF8ySe/HheSuHFw1YFfPOW1bNOjWvtF8tvW3+z4Mc8pO3rhkkaRW7l0QIQDdUx
 dElNNwOrteqVjsid3JuC30M9Stm24C/Dg/aU3OBYXaSRThIxu0OJv/+TamcJTRpZW+V2ZzqcZOP
 sUo5Ix33gcJRN5fZ80bjwfzoxuN25s90j5fnczPmjtRnfUQB5zvI98c+tlfckRW05lVjwZ2l85P
 MQ9KHzfzEu+zXdn/nW27lAi/h42rEFFUJ/IzhcCcJcek5qot22QO0r81wh4X1/9mRfqHG9TyJI2
 fRiyVcSSAm0+k4ujQygLzI+UDRI+DyROZe0v1oF+27QdOxPMUCTSwiHgtOQOBYjcN1WCHSQ1+c5
 PrSFMRqfGjz8MesJ5gA==
X-Proofpoint-ORIG-GUID: JVrShl_6xnkoymhy-PNHBA7OJXLrKbo1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3bv00lKdd0Fd
 jIfUAvv9e5a5/lK+OopSGPlRhKat37TW9aZtZUYVMHsWnaLvOXcJWMZSJnGJA5hs7o5iil/Y2ch
 1JhSvO8ltwfLhfdfs3PoiOGjcHrHUSo=
X-Proofpoint-GUID: JVrShl_6xnkoymhy-PNHBA7OJXLrKbo1
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228430 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=JGOs9hpvY3zVdYPq6s8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/10/26 11:09 AM, Anandu Krishnan E wrote:
> The upcoming multi-domain context feature needs to identify each
> participating DSP channel to the on-DSP resource manager that tracks
> multi-core clients. Two small identifiers are enough for that: an
> instance id telling apart multiple instances of the same DSP type (for
> example two CDSP instances), and a physical id telling apart different
> DSP types from each other.

[...]


> +/* Scale factor the DSP firmware uses to combine a dsp_type and instance_id into one phys_id */
> +#define FASTRPC_UNIQUE_ID_CONST	1000

Decimal?

Also, patch 2 moves this around immediately.

The code has a bit of a "freshly baked by Claude" smell,
particularly some of the comments. Please massage it a bit

Konrad
