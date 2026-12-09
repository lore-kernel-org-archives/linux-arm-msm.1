Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813167;
	b=ULc99L8aN8ODJQj73KVHvI75qitJdYEmUMYZVmoLUkYpLR/xwSgVuEowHnesWLLlxppq
	 B2jAys31McAkcy0ISuqt/g/cvNpH0ra/H+musnsMmyAJlfHphmOLQPFNbH9Ioabk+rVwd
	 /rdy5LxCXqgasHDPonTbaijziiV4FieiM0TOmQH434eoIQIBD/IX2N08oJI6otatEC3G0
	 U+R7FavdrVH8vTwzkMwpxl934Ayudt7HwX+u3WujOISGLiirw/bi7g7QaGKyfcQk5iNQe
	 jFmjyYG5ufU5L4j7k7il1xdaf2LkYHZsTnkZc1dYUZ93siQCo+sI3YPX3DjLjfbbaLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=;
	b=5JbDJRyp0adaKld1sHE0TN6zTRATZJzp42bWpn2/Ej055O12/kDLcZxlS22YygEOo/I9
	 rxtd7Z2s2Soyyj7hhwuFgQyc8BG/nwmTn2EasSxcVpxxLaroRlqpzlh8bos3x+XVc6jcA
	 B+QkJKAKmCUM2DIWVynL9GLf0uLy/h6T378/l5nSkcey3zLwp0yOVo5dq7Log/Xu1pnSB
	 aIDn76y7pvPIOY9xqu3xp6cALvh8G7rs+TJqOPEJOxqw/zAEYQG74OIVd9SP0PHGJ4jwL
	 CgMhlYIYWQoDoS6v1YOWgFFnIJSs3xzep8bs08dGXtmPzbuf4/MTVmf0a5dONcBJsAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2OjotR7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RRqaaDwV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC09C606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC09C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2OjotR7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RRqaaDwV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMev1498679
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:46:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=; b=l2OjotR7wA5bVvcd
	KCRlHjsI9BX3tXlln7uEiHoCdkx7VixZSrzekB1QXVNbLoANMrRjHAGcwFjLgeas
	k8DsrWb1gzVrrJM8n0PC3FyS7BVF9OX9ThnHMYl6thzX4yNxJvlLypDeT0U8f4Ae
	OwpChXQVA+Pjrsokaqhbjla1rEFSoZqR6EJgAN0cLmpeSTjRFrBQoQd6Y74/uk16
	2rhKpjsw5plygMjdB4wuaY7VwR2DG2cPD/Wtj8CEZXC/bErALvtNhywJJSjErwRH
	XdqqCSg71a9GS0e9AbqPojvnd7sUDJ5NnnEZhYc8WzJGWlEses8zcNw+e+upWgfJ
	rJGNVQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b5n1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:46:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-943fffbc5dbso17610185a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813165; x=1797417965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=;
        b=RRqaaDwV9FRRpLS3BVNna4Z0BtMLKo3PcxqRin+iQQ2iv0B76S0pXnYZFonnO3mhTY
         DrLHO/OdsnNInC2p8k7YgDRUIQjqUEKGmVoxkw+U8rThoY92DXDhzJ9zBZedfXQZwCqE
         3D8x9Bv/qLrSPXs1cVptx4dTK5QRevtlXF6eXYh7Enno5a2cFR26Rv6f0ZnMYCl7iSQA
         wDTuPeU2UR6CeBl+cORz3hgD1ggCOLFLbrF93TFHyAiasmpc90Ts9/VJuG9m8RNwJLZp
         cLovtyQBzVAgtLdNKv3yIEXRLksgL65mg4AnB2Skid8qYdkKZWMPxyyyM+PAC3qHoyuv
         wZtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813165; x=1797417965;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=;
        b=z1107cCcHG9edGAvVGh+L8RIz6+oXkxlBHcDldxFcz+0/zfdOhpx10CBAPrw95mzV0
         R2XjUSE14BYsyPjw4cOM6uLe9A1lR8INYXE9K/oGOMruUquhCZWBEKNE5SfYNDHcVVur
         sCmr78i7ib5O5DUBqhhJ46f8Jq20kNO3gorU/XaLPfXAHd21379qvsUCwz7Ka3nptQzD
         Cst3OMTeo/EDDaSaBUlWNptsJBfGVqCWEnEoQlp0d7YjLCagzfBEQhpS1WNjsLcd5LJV
         7oz9kJ3KSj+YD3aizI6+s+O+VtAYzuuEOhGbOrlXoRljEkvyMNdKIAdDUlhClNlCixjJ
         h9lA==
X-Forwarded-Encrypted: i=1; AL+hErHi+H8Q+tRP8YHOdClLYnnxRpk/aM01DFCqjuYjdHk2YS6m1hWawsEYinYu+P7hx3Hg62TTSixW4LBqD2P1@vger.kernel.org
X-Gm-Message-State: APuU4Z9RF7eeZJx00zwD4TrnN7A/Vh2CB9UXh0A7fr9AybqYeoDjY5co
	jb1gyZ5k75rTWat0syCy7jz1UpzYNdm9Kak58Tq6l2WFcA+JKCda8rUpJVRCU0m7QdFzlIwBKVJ
	Qr1aizrGhhUhlYdfWqPalqi6vzy8cUo5IR+GIK2z6t02d5UtWR2vm0xw/BUGjSSLNJ8rsMuRQB/
	UT
X-Gm-Gg: AZFdTZf1Dyxe9Y278ihHeHyYFR510MWeXWw6vQ6LoXXDFqn9mtoSNs81oC/60wE4fkE
	IVkDQfACuHB0kuISM+TbgviPgsyx9w6MsGKzLrlxXhpt6rxMgmu5svH01kkKq76NA26EoMCT32z
	UM59FZZUOgA5SzaOA8gpY6YRW4V+4i3VaYta5CWOlqFn1/UnYeGXEZC0msYVV7UWSDGPkbIv/s3
	hWkHh3t/wtrMBc3v2Alg4jOUwDiTt7QOreLNFHYxWZNk6JAHjuZPRNbazm4W3e7ot9PTIs96O30
	xg9nWzS9eus/7GngJhKmqswej2yMcf3l+elquHPw7P7oeLHb3VL8HMkJ2pWbUXMFYsdA/LFzjV2
	L75yn5o/eof5MeW19C+zYW6lke80b7jsKzlKbhc6nNeiC/nvIhKTHTCfGfq81ODoz9XpOgw==
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr124543685a.1.1796813164967;
        Wed, 09 Dec 2026 02:46:04 -0800 (PST)
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr124539685a.1.1796813164301;
        Wed, 09 Dec 2026 02:46:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6caf4125sm594549a12.20.2026.12.09.02.46.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:46:02 -0800 (PST)
Message-ID: <9a2a964f-cd6c-4608-908b-e050f57d9c0d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:46:00 +0100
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
Subject: Re: [PATCH v2] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on
 startup failure
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261209-apq8016-sbc-clk-count-fix-v2-1-4e0a3c387e3b@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-apq8016-sbc-clk-count-fix-v2-1-4e0a3c387e3b@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: gZvAi4Ef2fGRKzkcJmBr_xJrsqcfTfxI
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b19316d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gSoJXvJPVkI3RoA95J4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX4ARVjPx6q4JX
 ZaesRwrqZ4/WXX4UxT890kI2abLZKBB49bAiwcVCtbGT5ctpAOtOoAafdYa0YOjLFb6lns92fN7
 yOFXlbssBvnxLTRUiL7Wc43fWn9CVVVzlS608zZKOMzNCg95HHNHM1csXSStiBoxbT2MH/GLyb8
 niSxAe7vdjd4ab2UvuKvOAt2GFF08Kp3GXkxuyf0lYM8/YDRWJ8aRMEQjTbjTIzJhsrHF5m2iYg
 mCEwJvDNin2lNYqvoiNyrBTK6F7MAw5lV8EGQbZukW4xQuo88cPZ/L95VNJDbco8Pg0beGn/JhN
 Ytg1EIRYugxSFWbFYi4MoXWhqO6PMj7tTnCoArRCL3bwpfT8hB28O/JpXbjRJZcezuaGL0GitZi
 j4YY/jD8qI/5O9MqWmnEYmCtZ/NHE/q/YcgBKZDlbUCmsuuuVKWCaWJrLF0yEZwHj5Aen1uIRg8
 jEeHrBFz8R9qF3RSlqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX6sFs+AxihJIM
 kKhTEHbd90Qv0VoV5UFggXkdQHG77qzLwAC/oEhg68/J/frDJ0zM32qWGTLfS6TMNT8kh62triG
 K8W6ni77+JJBgNIidvRRAa2mj9Noyg0=
X-Proofpoint-GUID: gZvAi4Ef2fGRKzkcJmBr_xJrsqcfTfxI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/9/26 11:24 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> msm8916_qdsp6_startup() incremented mi2s_clk_count[mi2s] before
> calling snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However,
> ASoC does not call ops->shutdown() when ops->startup() returns an
> error: snd_soc_link_startup() only marks the substream as started on
> success, and the rollback path in snd_soc_link_shutdown() returns
> early when that mark is absent.
> 
> As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
> at 1. Subsequent startup() calls then increment it to 2, hit the
> "> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.
> 
> Only call snd_soc_dai_set_sysclk() when mi2s_clk_count[mi2s] == 0 and
> increment the counter only after it succeeds, so a failed enable does
> not leak the count and a later startup() can retry enabling the clock.
> 
> Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Suggested-by reads "I didn't intend to make this patch, but Konrad
told me there's an issue and following his suggestion I fixed it"
whereas what happened is "I found the issue and Konrad pointed out
a different way to solve it, as it tends to happen throughout the
review process", so the tag doesn't apply


> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
> Changes in v2:
> - Move the mi2s_clk_count increment after snd_soc_dai_set_sysclk() succeeds instead of decrementing on failure (Konrad Dybcio)
> - Link to v1: https://lore.kernel.org/r/20261209-apq8016-sbc-clk-count-fix-v1-1-a5331fbe8dbb@proton.me
> ---
>  sound/soc/qcom/apq8016_sbc.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
> index c12b699f9..c9e01e821 100644
> --- a/sound/soc/qcom/apq8016_sbc.c
> +++ b/sound/soc/qcom/apq8016_sbc.c
> @@ -202,13 +202,18 @@ static int msm8916_qdsp6_startup(struct snd_pcm_substream *substream)
>  	if (mi2s < 0)
>  		return mi2s;
>  
> -	if (++data->mi2s_clk_count[mi2s] > 1)
> -		return 0;
> +	if (data->mi2s_clk_count[mi2s] == 0) {

Another way to write it, keeping the early bailout:

if (data->mi2s_clk_count[mi2s]) {
	count++

	return 0;
}

snd_soc_dai_set_sysclk()
if (ret)
	...

count++

return 0;

> +		ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK,
> +					     MI2S_BCLK_RATE, 0);
> +		if (ret) {
> +			dev_err(card->dev,
> +				"Failed to enable LPAIF bit clk: %d\n", ret);
> +			return ret;
> +		}
> +	}
>  
> -	ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK, MI2S_BCLK_RATE, 0);
> -	if (ret)
> -		dev_err(card->dev, "Failed to enable LPAIF bit clk: %d\n", ret);
> -	return ret;
> +	data->mi2s_clk_count[mi2s]++;
> +	return 0;

nit: let's keep an \n before 'return'

Konrad
