Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249890;
	b=JVKUSTNuaZxBV+eexTBKxQ4ETE15+pRdyzS5RJ2caW+9MIekKATezo9WNYdTDvy5FkNw
	 1KVeA4cjvl6FKqlDqMF7GevdCurlN1+lNsiwl0n6Mm+vfI/FVzgKU+kORNab5wkohkX9a
	 x9e8V3xp79zsfq8Zic9GKfFe7jg1lN8yv0CbIAFG/+UhOYzOpqyjc43y1VXCCq+IIqCm6
	 bBM2oqhMmHlEFGoVHHVtXNcehSLIIEdc2MyDsSXzpr/ziGRq3mrWDYUou2t+QTWbDlgD8
	 2tQ3dwjx8IZsjW5eZo6hTUxUWSD06aBnyRk3Gn8UnVoLrwKUo+LtFtPY0qghKXiSclg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=;
	b=rzJTm/vLQr0nEk8ETP8KWGOjFULU1wIEM7dk93urBUD0Q7uPOgy4AubtKQTCV9Hwve1x
	 tSzBB8Qtmao3MZ8vPxGNJCzBR2escOA9iXT1deLMYQ1qMXmNqNGf77bLGudMcJOr9jG/U
	 CXv45VopBcIY2uix7zjiMeoIQra7fDVqDPJR4uWaTcWi01PnU0HxnSbmGfGuH17W1wQu0
	 e7MBtbZHYDJeCoO227hIOCt3cC0IEKXzYJGReCB4VhwSXiHyhuh7TBeei50BAJQyE3uFT
	 k74FXl00sqGVGdcuanyuI/rtiqoHxhFkilSRYiPm209kSlhsEFBHkZXbvNt4d8dSuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfNDN+zL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAODrSqm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4CD606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfNDN+zL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAODrSqm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHSa8633730
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:04:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=; b=BfNDN+zL36o6K5Yc
	fWzfR1H9hqX38qz1u2HytiKvdeYzXioaBItkYoIbjxzekpmTHox2tRBDbLSDO5re
	5exfUl53MtAzhkA2mQNJCh1lmd3ROFP1aZU8GWvD9pJVlBzFaBMPBS9NRPsT4LUD
	b8qjqv9ReLmYQPkb2XWeLFg0FDcEBIoUqChXSyn34ubdSnHS4IDc8WGYhwQ9lEcl
	Uc1Ooi3SRrhmw95QMNcAIZcfjzA6y+sk1QguG4kPxQHUIgKDE2Iu/hb/Mk/lVx36
	g+RHC6j8/vnyLp4jqst3/ORzDE1uX/VY5hYA+yJ+a8yGHVJbqd60YyUMqiK+mOBD
	0sAZtQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj2t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:04:48 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db061f9f1eso109429137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249888; x=1797854688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=;
        b=NAODrSqm9boiZadHE8aPVC4CZqAxpLzWh1bk1gGusF5yXd3pzf1KxVSGpsEVwZRhu3
         JJT9sjhh+aoPyh7LM9EB6hS8lbquOSwK2MGdQm4AVe7aqv6/lQSG2rIDObwhfvVLcivL
         OARG1Gh6VzPfVhlAcJ572VpR79n9ik1ZA5yieSQxKPHTBH2XsijrMzcC0TdR7PAcGs4m
         NAb9FzJLbPwBtR4foJ5VZViPLtwXGNvePUfUYJU95auVgMx1eG8jCon5DM8ef4dxswux
         JKHbG/mzFCZ1wHJfkjsjYtY4axMREmooDdSzJUiFQC5dQoLcaVSFGa2FxvLDp229sTqE
         HHZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249888; x=1797854688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht25l4nk+ez6n8awLhW2Up7fgN/kUWUWsn7uDi78lqU=;
        b=ris5YNRvVZHwBh9KqiayJvi47ABLtcBH+X/ToCRko+sB+3ug8MmgcD3q2e2nA2sWt5
         3RhJAn8Sf59q52dqhU7KEp/Ia1pMkFtmE26vPkZktzWePaP4TJIQFadJREhDAYD+Z4UV
         nv88uQk0/MklsDzyKk4WOozMdrL2EQRnZv/AVtvJHtLUk0wI078jdME3r+DRox5qMT5Y
         Qqyx7u8mwT7vdhe6ff1HcgmYq3mbms4Nu/JvmXc+oevzpu8gJXTNlr5rRPwz0Z/ZV4R7
         kyEl41QlwJgZSnWzmNvm1k9W84LxCXq8kZwEWI4yvQdJJnDuo1ktSU99BCdWqdoMitNG
         0/Xg==
X-Forwarded-Encrypted: i=1; AL+hErHO/tAMukwdNt095bkTXUBhoPHO/vPx+naQebImfRCw3OShj8wKoCZvvppeNzwaD7kIEpNtpLqIb2iYnE/V@vger.kernel.org
X-Gm-Message-State: AB4q+uEGRLkb/Z1MNqQXgM8xUMYkDrFmwRdoucKkmo+OuIwiN6Im9vJt
	xop4yWrkux+K+09tDCHd956iG08HchrQ9EQ3iWllEeT4DmHuYYWMq4LvQPhtOL4WSsyJa3+OiN3
	YgrgICEu0LT/mhm1HigBYcs6YgBuEi32um47GHAWxM7he/lx8bUpfvR3sOPBv/9vRFipOP2uqKP
	Z/
X-Gm-Gg: AZFdTZfeT7zHO0ntchzm8DPgO9NpaTf8jdhDFkOy6yG4UFnbFVdW5v2/JGb5gRzi9Yc
	vTVdS8bzCNaIwXP7h46dYbWDbvT0vFNGYmAsab1fMYU1VuS/DnaU4Ly+4v9FRktIiNh3/RVXQZ6
	VHH+53iRrB+CQsN4RfxF7SWKJKzgAihAo5yhV0UBZMrrMWeKA3IR5EZbRLgfeKk/fVacSsO/FQB
	jFD7eP0cPt/HlYhy6xUBuyRp5Ggce+7h649B/VxmCMZ14RndKo8g3eSqgGbVfvmXmXU2nLhK1/r
	FHc55/4hgg2HVuynyTa3RQULDqmSBXeeTBWVebP30uWjAGyLcRlS/SSWuxV5CKvTiD/wGmLy7SY
	1gdeIwtEgOIA49akp8f+CW0T0+i255/y25rTW8TAoneDzMTmNxQTkz0DjhkP/kU/nHJoVe8M=
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr3777939e0c.1.1797249888142;
        Mon, 14 Dec 2026 04:04:48 -0800 (PST)
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr3777901e0c.1.1797249887669;
        Mon, 14 Dec 2026 04:04:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm171150566b.18.2026.12.14.04.04.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:04:46 -0800 (PST)
Message-ID: <9a767a96-4526-48a1-9b90-b0efe4ad1862@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:04:44 +0100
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
Subject: Re: [PATCH 1/2] soc: qcom: mdt_loader: Fix segment bounds check
 overflow on 32-bit
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
 <20261206-mdt-loader-overflow-v1-1-9bf8e7781247@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-mdt-loader-overflow-v1-1-9bf8e7781247@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXzzEZR4/BvBoL
 GBHczOr/uCXiui+ucpirUbrAhlKyBWMJQg+JkPwNbNffPT6XEpCl3CC15qNJIVCS83f8vULbTkt
 EAKMa61U4klPW79oDz6Vpx44k4IFB1c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX2ejGbkJTWRJ8
 in52UvrgdaKk84z0vovukk70XlTnFmmg3B08OjLwn9wnwQKTL6jrdzWIYyEJAvq94oZmHqhzQwz
 Vtw9jLVIGmq18KsTKcH4/cya+j/cu9C0yH8qZwJLXgtZJoMtWxccc2Fdyy6laIFX66paxuL5LCM
 +NmBq3ZSwCb9f8Tx9Av0tp73DupYMNk8LPUz82broNUg5UcqCsBSAHHy7rdI/1gbtEdtYYUf2UV
 7rGPLF+JUK9MjsFNG0/iqttG76ppVgn6SALwTz0CSSkU+09XCVgGAAitgRe+p/goa6ip2UB0sQp
 t4HqSGDN0KcTwkXLz34o8QJbOEaNiYQg6bC000I8PlnMiJyG7XrqGLOI6Ek7XwSL/O2tfiJqbyr
 0SWr4TojPTstGu8eOofCn5M6PLVUMZev8yDTh2Bi0rM7l8I4elQWi6tisDdHwAIzYoWvf2ebynV
 VIvhCfmzlL/FGpSNrQw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fdb60 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tDHUFU1o0ahlA1uDPosA:9
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: wlfiodybLtnoCi9ZyHCk0MZ2R0XQiNw_
X-Proofpoint-GUID: wlfiodybLtnoCi9ZyHCk0MZ2R0XQiNw_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140047

On 12/5/26 11:26 PM, Abel Vesa wrote:
> qcom_mdt_load_no_init() makes sure that each loadable segment fits in
> the memory region by checking:
> 
> 	offset + phdr->p_memsz > mem_size
> 
> On 32-bit platforms, offset is a 32-bit ssize_t and p_memsz is a u32,
> so the sum is computed in 32 bits and can wrap around. A segment with a
> large enough p_memsz then passes the check, and the memset() that clears
> the part of the segment not backed by the file writes far beyond the end
> of the memory region.
> 
> With LPAE, the offset itself is also truncated, as it is computed from
> a 64-bit phys_addr_t, so a segment below the memory region can even
> pass the offset < 0 check.
> 
> Do the bounds check in 64 bits, where neither can happen, and only then
> compute the offset into the memory region.
> 
> Fixes: 7f0dd07a9b29 ("remoteproc: qcom: mdt_loader: Refactor MDT loader")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-f20c72c2-eeec-496e-8e64-0d17d216e416
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  drivers/soc/qcom/mdt_loader.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
> index 0d55e9e0af3f..0009e9a03e17 100644
> --- a/drivers/soc/qcom/mdt_loader.c
> +++ b/drivers/soc/qcom/mdt_loader.c
> @@ -346,7 +346,7 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
>  	const struct elf32_hdr *ehdr;
>  	phys_addr_t mem_reloc;
>  	phys_addr_t min_addr = PHYS_ADDR_MAX;
> -	ssize_t offset;
> +	size_t offset;
>  	bool relocate = false;
>  	bool is_split;
>  	void *ptr;
> @@ -396,13 +396,19 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
>  		if (!mdt_phdr_loadable(phdr))
>  			continue;
>  
> -		offset = phdr->p_paddr - mem_reloc;
> -		if (offset < 0 || offset + phdr->p_memsz > mem_size) {
> +		/*
> +		 * Do the math in 64 bits, as the offset and the end of the
> +		 * segment might not fit in a size_t on 32-bit platforms.
> +		 */

I don't think it warrants a comment but I'm not entirely opposed to
it either

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
