Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202198;
	b=a2CffI5PhqAzv9vkRhhH5BqbBfavqJd9GTD2AZIn5Tfcjh4gnmgYqp43jtudtiEiewIS
	 hx+KaHMt7vXwRT82rhBCCRmb7MYEn8E00cdXjtDPvbo4zr9+HdhLjlCp6FromDCSl1xRI
	 Qsx74pzn3MeMYr0HtMn7OwUyOt7QwQMRlMHx/QZMEFktMHq0eCzU00GKPXRbQAn8eqgJz
	 UZZCv7iMVIcHe7q08EXKnKOH+k+4XdTsnCZnPpdfFwCVijCBs3RO25PBFrpLN/uFsQaP1
	 2lwKw8ldWUB0OhCVkrtuYJA6wQmgAPD72ebujgfCzv9YmQQ0Nk0oX/1LGmwQxGSU5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=;
	b=CIa1VY8CIiITsT5+gcKMG3RwqbnegSzfhUhS3wnlmj69WGlNu5ms9ZpqEE+tc7lyuDJa
	 dQzlg64v+ctsOG0oPMn814orJv2KujWOoTuGkm67EioWwY8U6MlHNRL4IIA8TSdXENdoN
	 ijK5uk11kE6bGq3MvzpYWv9FOY0GtjK1h5uWS+nZ8VXpBUt44XfZ4ZWEJayRvog++nDoe
	 hMY2G5fugyziBiHHRugefCaG1HtESDlPU/jmBUt8qOhRVwXRtOJnbIgKtVvgy0/J9+pM+
	 VuYEwbEFjkAiKVDsYqVjU4d6z5M5nR+6/ggPVjb/yZ1DHShNi+MJ11wVoc0on5z+brQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HcL/KuwL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ds57GnO6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2063D606A68F
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2063D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcL/KuwL;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ds57GnO6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pKJo3193147
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=; b=HcL/KuwL5HfhBxi8
	SmGHq+E60E6NsSbpXBxhvs7txf4fip5ADRJPVkHQn2hybznY22lf6CQ6BS9Otfzd
	X/fmMLmtSJCCwkanzPFlJXJeyfvotA5Ja9MrWGdZyBRGwg8/9NH6kfA0iokIQuXV
	dtqMQfFrg17FPjgfMx8DKLmms6qrkQlKhcgw1DcI2zz9sZVBvBRHp0Yn7mqwF5VS
	J8UYW+HveEExfY0ZkIhB1sO1H8WFTQ6EOr7cKYeR5jAxoGTVDIUJn4EXVwqvTWEa
	kApim7NviPQXlwxHuuT500yTzmhi93XW2R+h6AMa5CbncoaCnpoEdPp/UMVlLORo
	cuRFUA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92qye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:03:15 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ecba171914so692939e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202194; x=1796806994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=;
        b=Ds57GnO696mMkxjWwwsAknk+OKvkimOkrLmwPWU0PbskRsgCpMetZneTqBzUKYqWhK
         iINOQUuuaD+0cRRi/gY6+s+bXPIwuDzwIRdySHUCV/mE4Qi65RjcjvPugemBSGCG3wgK
         J0p5/vb6YZWrpsTZPNlRiXPeh7x5jRBDeZSdMG0tjxrv3VmKOdPQRVIdtBVPwBM6cNed
         8drqA1lDElTeYQRPbQ3eZ21u3oUn7BixRNEYrprnUf9GFWf/EKowiKJsMsiMCNz85QSp
         6hhRBmHgUPcr657h4rh0J4WyDVNYxwIGuKAdaSQHMEK7Rgp04lP1IntE8KQL843mx55g
         X21Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202194; x=1796806994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpneSn41DkiLWe19Ol1NZW7m1V8Wt7EWZZdTWBPlMyI=;
        b=wjRLvo864fz6vl4cIDblbE9fSsiaG/irk2Wv9wz9Y5VqDk1Sy8wAkKBY4WAAeOTLNh
         g//Gz0dzXEQwcHNCWCd3iNIwdWRw95g4LlSRnD52hGxXsdHLEuWv0qYqyNM4aw26xOpK
         ecswV4ntDxejt2cC8tRwHj7gwtIHpSbWtKAj+rVRFhtbLXuojKnwixVzGnii14T24CZ6
         crK6+zOd0YF+RyirmQhGew2MO8gFqnWq+LwH4rhQRgaiwkcsaEMytWLneoPMqaSldXwr
         pXgFTBdglBjRY72oVhJIEXg53P3QhqUOMzpoBWic9cWYCBCARsUj2b+6gwiuQYsif1u1
         S23g==
X-Forwarded-Encrypted: i=1; AL+hErEGnUaVfMGI7V3ZGixCMCNChiV5DqUnq1OGquifsJopdXMv6F5GGKwfgpQ0H0QrpZzDc3yvsTIiFnGDELJf@vger.kernel.org
X-Gm-Message-State: APuU4Z8cARBYVaG9RJpNjrrAYTbeAEz4OM1jH8b+LH3drba4bNV9IcoU
	pcjnKUYpaOxfYo+5gi1MAjd3LxCKcvBBBhkhxssJf3jgc2+JAJtjZ+SHqFAkZ5XEA+71ggdgSx7
	krBs2ATmgRdHnnXqfoIrIR5hUW3okOMzZsGiAPU3wJNvHBS5H7ZhKWDSlWOhdPJ5sZ/9M
X-Gm-Gg: AZFdTZev5gjBsO4gBLhj/SFckVM+wWV2GbAKKFsvZ1mlWEs4dBAIABP85R4WNfUIHln
	/ebyus4PZAH+21B0b/lvF5Ua2rB8TTBKWcY7ArQQihP43QYyMzYFm7HS/pjtFOV6Xs92xFHJGbG
	pLzwPMrcwXMJ1WizaI7Pct7VK+Sb4pwvDQe5TDd8i7SOhw6b+zSIrvJ8ITu/IB2MfI9ZCL7deqW
	XmHROhiy7FlUwp0egQcgJZHcw5FRiBRGONyXBd3TOwKSCkwMeprc9w3jTwmTiMGvZYZpAyfXNHM
	KVP3s46ZnS8sNp1Kq/z5497+BUx60xYR1fGviYS9J38GlER6ZA0R89QLHqDHSMgXdswQ6gfHFTd
	y3hiyBHRJ/uHrQFdPse/xgx6frgcsjm+pBeLQUWDXi042gYzEReGJbnuraC4/AJqn6CZQfg==
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr29040720e0c.4.1796202194156;
        Wed, 02 Dec 2026 01:03:14 -0800 (PST)
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr29040708e0c.4.1796202193520;
        Wed, 02 Dec 2026 01:03:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea1fd8sm1316919966b.38.2026.12.02.01.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:03:12 -0800 (PST)
Message-ID: <018844e2-adbc-4222-af55-e4e956818016@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:03:09 +0100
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
Subject: Re: [PATCH 1/6] ASoC: cs35l33: Disable runtime PM on component
 registration failure
To: arina.kharlamova@mbzuai.ac.ae, David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Zhang Yi <zhangyi@everest-semi.com>,
        Oder Chiou <oder_chiou@realtek.com>,
        ChiYuan Huang <cy_huang@richtek.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
 <20261201-s2p-asoc-rpm-v1-1-477189293ad4@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-1-477189293ad4@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfXwnxu1k26AYU9
 M88SosJwVI2TJX+oTE/inFbPoUz3ztKGhSZq9BZPIXLbzjbcIhBdCKg7wglwVE+lOFrvr8hhbHp
 dpqX0WHM7tsFZVOKQ0z96jhe+Evxar8q/uw644kNlpwiYl2gZm5OKX/3h1lHBJ1eIHuFhX4XzUe
 Ip9bPXQI5zImQJQXSKPxXv+ggOhmPJNCOjK9Rr9HJNNop85dO0kABbzYL5A+fWais6tREXv2wyE
 UT6GVr8ypNntNlBeVIYb9BgOQcC5FD0rKVYxwgBS54kDBIoF7NuWqO8p53xLvT6jG7nGXUpqyoa
 rVjTK8hoDng0wyQ6UtIzNg8UAj3TAuI6v1IXtn8mwADAPLVwVr3CH4YpE3G4H7v1IcIAAgdDdP8
 HAA0YDY0RJTGtJ6fgWLsKAhl8MdeFlnJA753rxyrOpv8oUWwB+huJgk+gqDi7di3b3qkftUbhoT
 mhKb3MkovpSHcq81Jbw==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fded3 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=ZHnISu2PJ7wkcokV9vEA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX4PmUvIVf9CFu
 fRjcjXjyQ5qOiPwq12m1Y1oiV8QzzGUoHk3XjhcsvXeSQyQhJePELQ8JXmca/PMLO/1/DHD+Gdt
 QjrOALnYN/UgkS2IKB3/8GdjnuXt+UA=
X-Proofpoint-ORIG-GUID: FaPv3A0VH6Id77qUkv5uU7EBNkc_7aSS
X-Proofpoint-GUID: FaPv3A0VH6Id77qUkv5uU7EBNkc_7aSS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020035

On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> cs35l33_i2c_probe() enables runtime PM before it registers the
> component, but the error path of the registration does not disable it
> again. remove() is not called after a failed probe, so the next probe
> warns about an unbalanced pm_runtime_enable().
> 
> Disable runtime PM on that error path.
> 
> Fixes: 3333cb7187b9 ("ASoC: cs35l33: Initial commit of the cs35l33 CODEC driver.")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
>  sound/soc/codecs/cs35l33.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/soc/codecs/cs35l33.c b/sound/soc/codecs/cs35l33.c
> index 40a3a7449a66..f3d0843fb5fd 100644
> --- a/sound/soc/codecs/cs35l33.c
> +++ b/sound/soc/codecs/cs35l33.c
> @@ -1245,6 +1245,7 @@ static int cs35l33_i2c_probe(struct i2c_client *i2c_client)
>  	if (ret < 0) {
>  		dev_err(&i2c_client->dev, "%s: Register component failed\n",
>  			__func__);
> +		pm_runtime_disable(&i2c_client->dev);

Let's instead switch to the devres flavor - devm_pm_runtime_enable()

Konrad
