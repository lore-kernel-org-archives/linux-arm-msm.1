Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905338;
	b=3i61TD/FI1KlF/ZD+8lTg4V8nX0h8Q6u5sr05s/rWdFHviaUOSriFKbTAKfUnO40CTZT
	 CAZbY+8sPIjmXbjpQjzCTF5l5jveGHky/il24gRlforeb3SHXMHGMnUqDhHmXl/btvidr
	 iy16WjGM90kJYptTwplYp6NfBj1gMZz3Xv3JxAhImJ2fs44KpPOkT3vID55IhaJdq6LKj
	 u1j3uxEgECvPij4quDBmH3gnw5lhtCA9RnkDe1jUB+KAADtbV6Sl/A+DuI57v5/1mZPuQ
	 EuYCNNHtMqBIgDIOO4GSNfzIC79z4ynntdpjLy6OnjFeNh2l0eOKYUV6yngukbedEyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=;
	b=yFM2LJuOmFWBSjQSb2qw3nSt/fVXYbMpyhoaaBe9Ai+vgEZmGfWyrVIEAxYUDSbO1P6g
	 WQ/Nj9Q5zjuFGZ0WDzWRnamX1PpmrUY5p//kaGyjJVJ8A0FGtz+p40QSPeXb+zGqC5dIu
	 BQaz8zuXb6EZ9zGSrUUaLQQhA1cFqlQDQe8UlyEVs5Ml3aSZzQ7CnDATKMXKQumj+T5ry
	 38Z0zyRGma2EuU/8clt828KRU0OiJZ/8pZqQWpPLIhtqMBQWMwCER9637oGixuKosbfTT
	 KUBduIpv+yolocWDcQcqWNYa3zf1TXinm+LQM6a1SPykObaVHaRcR9Utfwk1NbGwnCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q1wmKnBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItiIWlCJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F4E606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q1wmKnBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItiIWlCJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABsQjO4012871
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=; b=Q1wmKnBUGg8lkSiL
	MSmDC/mgNhkIJbN6KnGSKrEnzU0bEl45gLgjJa/sZKcUb1HqniIB8lQaggrz37JX
	6u0MCpTCJ4sdxksiL8JQlcgK57SIkMFMtaGPU08K/XAq1E3w2NVAig/hVxK02VCR
	ZVDLAPNF9D3jLZRKj1hh9giKTyjONs8kPYAaAq8T72hYZR9oXq1M6c8kRenMT0uT
	CwRhocTTg1fF0BtPG0o5IWjm386owHQZwpqDn+mNNfKMbBNr0FOwi4kyTMN5VD3z
	DGwaVtGeX4zQUqjLhNCawJZtDnqedDcXiCbsLj7xxL2Su3vj2xoovAlKcHHtiSj8
	tNSECQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9bm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:22:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so4240271cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905326; x=1797510126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=;
        b=ItiIWlCJul6HLDPVnbuyjdpqlm5EJSLnVST3h51TGQYOUCbTmTKiHSMyLSajbOFat6
         zK1F1Hrjfj2i5+J3wUMNsv+bskh903OP/m4LkzkXf8BH0agkXPbedktPmxIOvqs7WJXT
         x+koj/gZcI2xB5ahYwR1F/Z1jHx7LlcVdAy5/C0RefsxzpbO8QeEJinW+9yeVN+D6Sv6
         qwzhMf1SrELr73aVeyiEX+e8kKSqnGlwk7O2nfOkwmurG2B8u8fQE5SKj7JbpVZ1yAqY
         l7Zp2KxcT0JiNV1kvE4xSL6VXpK/uNHl04XOczQXn0wiYXy5zmc5sFK+GlkZfVmFy52T
         1JBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905326; x=1797510126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=;
        b=dPBYy6lrhQWz7139zPltAbUCAqlKIpzoD29eOpQm/PdGW6PbWX55GqExHGtu5t9Qew
         BnuVH+SQAD8zPKuJmgFlR2r0E2Z09SSOlQQ94qduWDHGx0uHuHK8voa6qPA+hrRzOg+z
         r6y8NGQ2f3UkaSsHeDAIh7p6jGQJUMVZB14hkQo/kevYCrr2gkijx4fpUD4l5A01whMq
         clxrmeZpyQtJoeW36A4OG3Z2Xj22oSJ7LLg2dZEt61sMOj0du64dH6ig+qmlsB7OyI8m
         m+fTTX/13701g6UrdH47PvlsSdHTa+DOTOGOnB1oAFrkYGG2mZ52XW0NXM+QryvyjSdH
         0mcA==
X-Forwarded-Encrypted: i=1; AL+hErG8clJi2CB4GC1/y94ePPDoQlYI3o8Ul0mmhthsZgHjPOB0TQAiKGw689LksP+CSHXukU8zsptAzfYu4X3/@vger.kernel.org
X-Gm-Message-State: APuU4Z/4fGiFbjVZEwN9VGEh3VKI0Zj5sVF2UpCd1RtiomJT3R4o5dht
	wxK8AZyn78razD2iQplFnqlnMd8NNokxaD5Oo+kJ3dT9u+k9VVAmiWV8LW8aiZImp50VnZgw244
	ub9lkViUT9mVgkPFGBJgh+CiXx6OK8BUHXI6TPtKxXOpAnsmsb490Njvuq+K9K3DoBmES
X-Gm-Gg: AZFdTZfsJkO07/Ytah1zgHgeI+w8r91jpjN5nvS4ordKJFwJmZDJJVuTejBsbxYpol4
	NfQy1G1CNqeX7+6Sh/cR85+geTzLuRJuq+JegUGWwZfgx2ND/eSmOX2AxcKKttc/WODZxXhJqD4
	apuZvEYkiQTRHSOve0suGHCedPek/ET7dqOpES2G59deMowQ/hJVpOaXu4S6jfaPr7L3TWq1wG5
	eUtnj7Qr+FfEwE9H1o2R4l+mHM9yDmGCVBnV7hbg7PZi+Fz5pn8MEoemF7WU4UYOuIGtZuh8MaF
	/sp37pMpvLPQlK6n02pBRTofow1CDqF/vmKvz+LnVitpe/NsdvHGhMZqWYmNw5qxEScwmVR2Y60
	B7SnVBvqZNrAacWDAmtnZQkOQXu+A5oy81Do4iV8+bt0xTo2pdBgmH22GUiWCHfiSGdDd+t8=
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr110432341cf.3.1796905325505;
        Thu, 10 Dec 2026 04:22:05 -0800 (PST)
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr110431621cf.3.1796905324883;
        Thu, 10 Dec 2026 04:22:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8e33sm188754466b.44.2026.12.10.04.22.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:22:04 -0800 (PST)
Message-ID: <faffd6a7-e05a-49df-bad4-1eae087f69c7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:22:02 +0100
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
Subject: Re: [PATCH 1/2] ASoC: qcom: apq8016_sbc: only set default MCLK on
 internal codec
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
 <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a996e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=4UA5glcI0jZMdOEpajsA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: KGaQU4JecUCwjhNlLc5-1K762URt5vFY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX/YnwAbAGeqa2
 LywkYV4IRH5uMsgzOqQyHpH7IIpf1+lYDCRN/RH2Km8NTrSvXYsylyA36DLiexspA9J8/D6GTCw
 nzDgOuKQPOW1udSSSX41gI0QIrsgZo11imzn1XvXvB5BCTqg1BkCQvEcVBBNoUsEtZxzKGHzMxG
 AJfmcGhXkxa89gB0bAes5xFf6mRZk6taMHAGFvet8qR2P1IyYsZ6ZCkanJj3qnDlnEM+HyUAYhv
 M9aCk/wps0hZuQp7q1dijZZaNNLQ2Ta2+3OCCRjRGAnGgCQabILx22YCpM0YxSJ0PfXC3F2HeaH
 Uc0r4XZjVPhwORcwICtRUUR5+9LZiMlvJQLvRhHk4Ss9BN9uK/pXJ+NgjoXhH+AFnSypAbwdzy1
 MfPkRTb2oftqaE3R5eQ8lDa3ymlV8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+yfb8WnngcGL
 b/8OiWOQb8SK0WwmLEFFtc0clj7kbIbFztrZBLlVMMbZs2Fe0Wa/lL7OpygF1TkbnnEHw8/TgqE
 UZvNSxOSm5srKxesf/r5Q4qppZ4SgNE=
X-Proofpoint-GUID: KGaQU4JecUCwjhNlLc5-1K762URt5vFY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 suspectscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/10/26 8:54 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> apq8016_dai_init() currently calls snd_soc_component_set_sysclk()
> with DEFAULT_MCLK_RATE (9.6 MHz) on every codec DAI in the card,
> which only succeeds on the internal WCD digital codec and fails
> with -EINVAL when an external codec implementing .set_sysclk
> (such as cirrus,cs35l35) is attached. Scope the default 9.6 MHz
> MCLK configuration to "qcom,msm8916-wcd-digital-codec".
> 
> Keeping snd_soc_component_set_jack() unconditional for all codec
> DAIs in the loop preserves the existing jack setup behaviour for
> both internal and external codecs.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

I don't know the audio stuff very much, but that sounds like this
set_sysclk() perhaps shouldn't have been here in the first place

Konrad
