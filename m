Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805779;
	b=fat3c2jOAPWonPnuOl+CE6xLjrH2u7Fv06w9oqXBENWs6i8OYEYiE3Ja3avgmzLPmfuI
	 QEwkteKePGxHi+1hKZZMQ64kJrHZOQ3jgcD6pJ8Svj2I7pE86aT+n+L9LAgSfZVq0VxOr
	 YcUqsR6Re5ds8dHUgZIqW+itLFYEqy/dlaAaLb151DbS8guemKCGrJQtAU6M2JifZiStr
	 vvG8mycE8vaR4NVRE29wHp8mXGTiN3DUZDnVV6cnqewmXIK9vzZZ4OrDWOleC9p10WxAS
	 zxQNVVdLMkr/ebF2+NEK1x4gFflMx0U4nCXPlgCFh5slPjHrDhFdhVJYL8TVONXblVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=;
	b=iFNzO8u0syyALteb6etSW8gSCy7/jnRLosR/lTm6+bo1TD8b9zqPingNFBUgMPSmxc+z
	 hUAe23eqytwyqvBwMtKPjseEVS9OnXwIE2EYcnWni/gelC1AMa8AzVrKwQxPui1DdsYwd
	 s0oaee+CpyZqqMQAWRKs2D9qXhpFtWUUQHas/n2Jd+5AZi2sKQshn5k5K6d5n+adzq9p7
	 oTY73mOss/P8pVigKd2y8X+C9KzpIoCoirbmnaVlofkK9vfyO1w/+TBfjpr80J4AH87zA
	 I9LhiOFIfQj+44uJ9aN4RCH7kln+hfH/hIOxHq8ZYv4DPoncnQ1cw4naV3hsua/QWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIHzMlQk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HO8RI9wg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE46606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIHzMlQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HO8RI9wg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aREI3334507
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:42:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=; b=JIHzMlQkC35/9SkZ
	Q9eMBNQnNvo/sPOgJSt3+YPTe3hojuUCJbSaTvQhhRBYBErIh7q2se+HIBqzK+5l
	x++31oSJBbZTWrypG3FPEM+KsP3hesTt+XWqqcLwEbzyVgPEc33X5BhH3dfq2m+7
	1zMx1GHVYMRE9vjSU7FrS7Q320JctMygxGw3II+TP5aOWLJGJXajQTBgLludLSLI
	j7DrwsNsoPz0lIKkGphGfIv+jZASY43Ij2icJchhSRA7oaOKCQWcx3gMJpQEoZ4B
	gfxY9GKyqHp/4i/L0ARSZ6wt082s0LWsFZ7LZNQXIdDB2XGXqZIyfnnZbk6x1PyQ
	xtuCXQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22fc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:42:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so1240621cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805777; x=1797410577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=;
        b=HO8RI9wgra3P1SrAPMwoMz3BZCHbybETAwL992TmJl6r5I4zkaDW+9iFkQAKuMV5PQ
         2h2OCBNb9IJqZEbwB8GcglCJj8EJr4mxsl17aH+jBwI7D6MbouH7iD+pmYFCEdhNpFXN
         7+KC8dyTzUmE/j4FR8c3awAeVfEQfhXYTGP0FCqQEUgI0btzR3+0IssfC/PFuMKTGC1c
         U08GzvpVIvKIsacLkuziUvw4THFyt2zhjDRLkO5+rZV2GDhkv/OXngJzZrk+5PVLhqjK
         jAVXrUi3YW8UsKxGEgH+PigBxQwcqw8vVNmZXVXfqwwuuNWyo4LxyzcKBP1pOF+x4Kg7
         ECmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805777; x=1797410577;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=;
        b=Iv5sIu3BmyBfZThFMgOjlJv5HksAUt/TfIJ+AFpvH2zjpzXcve+Zywm+5pEWZOSVT/
         bJs91mmYXsYB7DdFA09EI5gA/nYVpn19yTK2cqG1QnP1GnAhsyn2Ri6coIiwNh0gyU4a
         Db/1DYiBvoIJMHx6TkHhpSuKVwPRNUzPvsOi/Xu7johthhFdPYQj9PiZcUTQXmO9FDCt
         JfPgjrEaFpGa3jb0X7DeowVkdw698pRXxk7mZlOiNfpoAauldxJI6dEa8bPQnPFaXkCO
         GBN01sawszpp52ookBUjKbG+fIgFW6Lm9bntQk3w/x3nzz8rorqB3AfJjpeO78WmvtsS
         ljvQ==
X-Forwarded-Encrypted: i=1; AL+hErEyL9e66l6VeUExnx5Ak858C108cyFjopbRrtlb6NgvKIy1xPK2sKKb959Zx05qClSuEeI2eBkh3fxqrdG0@vger.kernel.org
X-Gm-Message-State: APuU4Z9lF/2ycRiome0B7UpWCed6fHHV7AAW+Mv7pPc3afDoHxksXSoF
	jBHzAWjCYG/9aNYZBxhwu+zdNRLxxOFRas+lTLiCfQa3Yu96M2Ac5xJ2qOYVjj2kLmyN8yO0IQU
	Snw22j7B+vA3x+fdc3ydtreE30pwlqUw2ynyAF6BFFEPGQvIoBUArr/4hT9IEgu2AJzI7
X-Gm-Gg: AZFdTZdqt5u+wQPH18x1WqCQO7iprXXP0R4iZKpvfqdx5++bNX6fBcA5aPsObgP6tL8
	dm8tIJnUjjJj+9bOoaRUvEZrizxPy8DLgR5hUQjz/Wm2ULT+B4B9VCyyEy/E/iR1PnMxJcCEGu9
	mFkP584P/+mZACVqG7vq6dGhHVmCYB+7Jfr9wiip9IhP169INc4ymUw3Zn/IylJ1fuLpw2ghvBE
	dJkSiguuTFzlofqn0DCOJPwmbMw3V3FTwHYZ36TTIDZgVPrvCOxxMwOgedO8wCtgepcAbIfFNFi
	Rxx5L91hEZYa8Fe1nMuC5u6lMugbWmTjH3p01+JXy+cHKybSltHsI2iNEAydqphICZjYRd0Sc3D
	dB/xp7JW0uHYfaEkqKVpfbN0zpFDbsmoIyaHU3JsC77q14osHfDuPGRKsOCPhWU+yMY7Leg==
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr6721311cf.1.1796805776918;
        Wed, 09 Dec 2026 00:42:56 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr6721051cf.1.1796805776416;
        Wed, 09 Dec 2026 00:42:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8e33sm61040566b.44.2026.12.09.00.42.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:42:55 -0800 (PST)
Message-ID: <a1ed19c1-66a4-4183-9a71-6e97f1a26833@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:42:53 +0100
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
Subject: Re: [PATCH] ASoC: qcom: apq8016_sbc: decrement mi2s_clk_count on
 startup failure
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261209-apq8016-sbc-clk-count-fix-v1-1-4c1449d6f90a@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-apq8016-sbc-clk-count-fix-v1-1-4c1449d6f90a@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CTaNbauCdK2yBiLyTGQAzv9TdQUUq_6r
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b191492 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=S7NRiSUfzvY0_T3qg_YA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: CTaNbauCdK2yBiLyTGQAzv9TdQUUq_6r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfXyqbYjS7b2IfI
 B/y/6LjvIQIHruicBCHDIkdE0u6ExUMQNWAL+tnYAQsZxLSpozaWyb55K2lXkRCfGDMo7JjXpdT
 OAcJdibxeWXfqmwA3/aJz5A9D50IRFDEDptGk4+u2zKDrk8LcLGDB5v/HrKTzzXnXNmSpyZiu1h
 Zh7SXf5xHdRZ8Q1EisiZaCJtiJZXC0Ip2enD84b8Lv/Gb+txauZxn/X0NcDv2wsaL2oP0Y27k24
 tCtFB51Qa+AJyflqzF2gpkVGLBFQ6L9O9PzMqe0OolDT9aJDbuQ+AcV3lNtZZD2C7DKs8pkXDLa
 xnSL9b6wySlWawkjAd9ns6ndmCB2T9YfSlJBPGIkIMVfAiDjNfeUOtfd/hNVTla7H4fBJYwnSWN
 lvuCcWMAh/Crm9otNCsrCRnmoCiXtx5+J6gz7nn/8vX3uIJ8mSwUzHLD2aFzqiWUloK8gDAHQD+
 a4b4wZoblkLXjA0vJfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX5yWv2AkzwYS9
 5gOl+yvNapLbuAHoWAsz8BoDDOWerpJwqGcwLw2tk7AieYCDH38tsefvA6T5Cy5FkVY0+B1Y2K7
 fWUzbgSJ+zBQpQhsdxjWbvhawneRfFU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090031

On 12/9/26 9:03 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> msm8916_qdsp6_startup() increments mi2s_clk_count[mi2s] before calling
> snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However, ASoC does not
> call ops->shutdown() when ops->startup() returns an error:
> snd_soc_link_startup() only marks the substream as started on success,
> and the rollback path in snd_soc_link_shutdown() returns early when
> that mark is absent.
> 
> As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
> at 1. Subsequent startup() calls then increment it to 2, hit the
> "> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.
> 
> Decrement mi2s_clk_count[mi2s] when enabling the clock fails, so a
> later startup() can retry enabling it.
> 
> Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  sound/soc/qcom/apq8016_sbc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
> index c12b699f9..9677bf4c0 100644
> --- a/sound/soc/qcom/apq8016_sbc.c
> +++ b/sound/soc/qcom/apq8016_sbc.c
> @@ -206,8 +206,10 @@ static int msm8916_qdsp6_startup(struct snd_pcm_substream *substream)
>  		return 0;
>  
>  	ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK, MI2S_BCLK_RATE, 0);
> -	if (ret)
> +	if (ret) {
>  		dev_err(card->dev, "Failed to enable LPAIF bit clk: %d\n", ret);
> +		data->mi2s_clk_count[mi2s]--;
> +	}

Perhaps a cleaner solution would be to move the increment after the
set_sysclk() succeeds

Konrad
