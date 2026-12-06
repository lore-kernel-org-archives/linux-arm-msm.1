Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592527;
	b=VIkOsNExcae6bJmhWcwm/NWTpAAROMwAuwknu1leeWjc1eapOu4ZO3BYxT8RVRpOoxkK
	 +QSkZyeA9eHA236TXVlAW1Ofy5fAzCBuw5h5YlXpv0dRpyWh99yz+S+Tbvgx0CWziUdIs
	 mYV5hnTJw09tnGyYy2rm6qY6gCsi1zsWAeU7CDWA6tYNasJDxjGN8Cpg2e4lrzMD8Wyy1
	 fi1mALNd4MQ9Stcj2V9Cfydgq5QvnNlEdcv6S96DjhMBkMjXI2zLR+jGy/vHY9lrscNvS
	 5JqJ6uOaybTIb3BkrQo+akNeMqi14cBKjORcE7n0Z+54/k0FABlQaKDL8DyeN6051wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=;
	b=D490hisryfREtLiirgiiTeJ0f+GL/pbD5VjcYJFOtkY9VNhXxANXKAx0E9sHwQYs+//Q
	 Jt3JFk5GEMxZ9lJwTr3HmCvNfv0CA4QSyPFdKhXf2qgiC1C7kN7kn6RWTPWxo+GEktEIv
	 od6nY0RY6tVvy3TkznaqQ5LF62I01XqLUNa+QbQAO0mdDKZ2Ho0dhet7tXtgFyS2/3/D7
	 nf4VO6mpnTVwirsFuAOiSHNoLokfU00zpLyFiMzOsMblJeMe0artklBtdIW9KSXAGxZUd
	 CiC0c0rzYmRX7LqVHQt60vt7QlkvahyFc8dhmG5d5X245Z1/OvuvIewIdddHDEZ930w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ogVMXa7/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=auE1UTo6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8B3606A322
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 21:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ogVMXa7/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=auE1UTo6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6KcIku1009228
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 21:28:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=; b=ogVMXa7/nGleLXNp
	mfiQcl4ywfzBleTxHJ/TY54LGj/vffqd3bKy2MnFEQmQhFQg7Y8Nmlxa3z2wgDfF
	IhhtenhqUCFlFd2gdoRRwOUKGX/qM7w2ZufxNOheLHxOEZvAvW+f95MjZNFiLdK9
	GPFy8x9h+xN2CJO0E/12CqVoihT8dhYAvOHxhCjKO32KRSCFendA8J9bihg6hhkb
	raCXpO1U40WkktjgFyvjczwBzMNx37bOyhJjIgvRhjxnQFhZOv2+Jgsi9wP8RogO
	m0aEt0XtGg2dVkeedOrh2NZTXHkHbqgVZOpDVPGk1B5D6CVUc0ZL6FEcj2lIg+vl
	wf27IA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs4hs0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 21:28:45 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2cba05824so2100975137.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 13:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796592524; x=1797197324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=;
        b=auE1UTo6Zre4nVSNDn3Xq58VhwLxzPIoRqepfD68w8EzZo2a9Q2BhrEaExd0UFiCKf
         QOV0ZihjaibdY7hljJ8ibXU25eRo3I4FnzbURjbfCINyYBsGzw1y1QTo2nAAJrbH1BEN
         BmlB8D0k/pOSvAtS39pDEh58W2V+aRa5yvCYhMDXjvrl5ZfYYerc5xtr94Nc/BsyUrjl
         xrV6aDqpWL7MP715C71nn47MT7Kh5Ge4ZE1lYGYoektROMWWLwFTxAqYaXG5qILfiP1v
         9j54arXNjRG3Xbac3ii48ytoJjP2GPgYVbMlQ3YvC4GzPUNOnJ9NGe72O23g3Vic+GC+
         Z56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592524; x=1797197324;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=;
        b=H0XXdLIxdVVwu34yiV9Rx/G1lzf3HroNR6zrggYsvOc4qfzDdHPfDoVEUmL406YWzn
         po2L8zqzi9hbfULbo+OcB3X0cgxhkPVCgS7ueYLNATClnix/JG13Laa7Mw/37A9w4FNU
         DWxX2ZR4JTj9ONramULuydWBjO0gkvVvyJuS6bpg7j0G4O74jBGQDylo/JihCKMwTmqq
         0lQifSx5/4erwLy6WCZw4NzQVwJX2evMhe7GXxwwMLcghMWNTv+GAVpYnT5kBpl/d9Yk
         dPduXJtC46mrVAeVDAziQl7hWoY15Sj2kmrMjU+502K7PToy3VAGiMLdHnD2K3kmRH2i
         olrQ==
X-Forwarded-Encrypted: i=1; AL+hErFfPAwFmOsYNcgpskR4MRI3ESjHyYIOMI7PSpSTB6m5+rqh4XFHitA6pFQMLIr9z8zbNMcBgiVEq344vLcD@vger.kernel.org
X-Gm-Message-State: AB4q+uEE/Q3kii4bi/TUEr0xbLH7e998NLEClNF0UjtUxk9jY6oLi4Xg
	XQZNmCSms0hzfQiZ68FkgSxAHQo/kerClaCc+AlEvEtJt3iAtMCfJwM8x9RoTzT4Kg0qFqTT8r3
	BTHPdtpgSxZp6KwC8o7vTDDpoh/q+wmLQMM5r1gcSW/NSNPvr5XZl1pNGQH+BJKqzQpwr
X-Gm-Gg: AZFdTZe+Q6xkslncd26DzLeHzTVFK9/oMNEhVLuj5fEeISZGBqM+vRMu24xKkGzm43I
	qEPEuLA+1YneZlKItsdReBpIxQ+EbXoBcKVIDVLWT3k/sq5mbej9bi8KR5V7gJHlZ0ra+JPokYk
	zT4wjhOGernLo3um3vWaW1Tj1atsJFm2w4Xx8fPtEQambzGB6vqpLELZ+RJaQTnt3HPjHvbDW2U
	ZjvF7AYGNne4XkcXSPO9SPVI76vw++1gE2CNnLhaiMfAHk1kjXCa2vlI6CvwNby/iy87FODGQM/
	dcm4bdRpzx/r4j4qBUw3fkuPmQ/At1cnorOy0oUDlrwFygvaFNKjy/fEL4Fjq0p9ApVQWpy4VUH
	+70fNPIpGEgn+YbZTdNeGfhL6m04L0O6cp+7Z3Y4DB6YAzzhTi/dVxNW74UJTXcLf5arETqIXB0
	pv
X-Received: by 2002:a05:6102:5241:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7daec7a7a89mr7349955137.18.1796592523693;
        Sun, 06 Dec 2026 13:28:43 -0800 (PST)
X-Received: by 2002:a05:6102:5241:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7daec7a7a89mr7349942137.18.1796592523174;
        Sun, 06 Dec 2026 13:28:43 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm20087032f8f.58.2026.12.06.13.28.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 13:28:42 -0800 (PST)
Message-ID: <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 21:28:40 +0000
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
Subject: Re: [PATCH] ASoC: qcom: audioreach: Fix payload_size in
 audioreach_shmem_set_media_format()
To: gollusciolorenzo@gmail.com, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA2MCBTYWx0ZWRfX0tsf9at8I4uB
 6498l69UdqRSC5aL8R1Gg9vj7YZX64kkevaqvRciTb0KLIpahiqy9OIHGQZIpctqiRyVm3KY1Kl
 s+xY9kq8rfYmHf/+rhQO4Ar62NuerBwa4sndSk+lXooK+fDOVxlzyADg1AcTPCfV6SEq8CbjLeo
 0iNElmB7CiNBvMmnXGz30hZYXT/9klok6/cHosBf7S3CqhOM8Ackzfghj13alxDJE2tzOsRDCkE
 w9pYrfQwAfWQ4YFFOazue2z9yyJNjDKi6XB3Y5J7+r1YwBYpeVpenVq2sHafAsHadCuBYHPeu8F
 Os5CiAgARYAZ+YbO2AZ5IRj4+LtkvRxHJrcCkw2jbbGVyML1386yJ6evSjJ7Jq61gcEH3nY8V9v
 +TpE5t30oSbnlZzPlUAwnAwDZa0y3VQtq/BAVyMvEaXcMxcGfjg8UpSj4O847WhWAJOKoTMSsfZ
 XdgOjkNp6xqvfWL7FDQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b15d38d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=cKvQlzixOVNTAqNa8CkA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA2MCBTYWx0ZWRfXz5crucOATQbq
 +YlbvL5H/5L1fDf75pzGX36NaqpLMRscCUXxCprRgpb9Au+bGawKvm4H9/T/ti3L+JzwJ+oJS5J
 jKg0jT3XQyw2yW4MteGyPmfGTC48dUM=
X-Proofpoint-ORIG-GUID: GS4aCuSS_yyIPZMQGdJ0osAVmw8ic1j8
X-Proofpoint-GUID: GS4aCuSS_yyIPZMQGdJ0osAVmw8ic1j8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060060

On 12/6/26 6:52 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> In audioreach_shmem_set_media_format(), payload_size includes
> APM_MODULE_PARAM_DATA_SIZE and 8-byte alignment padding from
> APM_SHMEM_FMT_CFG_PSIZE(num_channels). While param_data->param_size
> subtracts APM_MODULE_PARAM_DATA_SIZE, header->payload_size sets
> payload_size - sizeof(*header), leaving APM_MODULE_PARAM_DATA_SIZE and
> alignment padding in the inner media format length so it exceeds
> param_data->param_size.
> 
> Compute header->payload_size with struct_size(cfg, channel_mapping,
> num_channels) so it matches the exact PCM media format payload size.
> 
> Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")

can you please help me understand the failure usecase here, how exactly
this is triggering any failures.

> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
> Verified on Qualcomm SM8750 (OnePlus Pad 3) against C.28 ADSP AudioReach
> PCM playback.
> 
> Tooling note: patch formatting, upstream linux-next verification, and
> changelog drafting were assisted by Antigravity (Gemini 4 Neon).
> ---
>  sound/soc/qcom/qdsp6/audioreach.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
> index 5b5289bf6..d439e2ba3 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c
> @@ -1278,12 +1278,12 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
>  
>  	header = p;
>  	if (mcfg->fmt == SND_AUDIOCODEC_PCM) {
> -		header->data_format = DATA_FORMAT_FIXED_POINT;
> -		header->fmt_id =  MEDIA_FMT_ID_PCM;
> -		header->payload_size = payload_size - sizeof(*header);

How about
header->payload_size = payload_size - APM_MODULE_PARAM_DATA_SIZE -
sizeof(*header);

?
--srini
> -
>  		p = p + sizeof(*header);
>  		cfg = p;
> +
> +		header->data_format = DATA_FORMAT_FIXED_POINT;
> +		header->fmt_id = MEDIA_FMT_ID_PCM;
> +		header->payload_size = struct_size(cfg, channel_mapping, num_channels);
>  		cfg->sample_rate = mcfg->sample_rate;
>  		cfg->bit_width = mcfg->bit_width;
>  		cfg->alignment = PCM_LSB_ALIGNED;
> 
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261206-audioreach-shmem-payload-size-ed18481679af
> 
> Best regards,
> --  
> Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> 
> 

