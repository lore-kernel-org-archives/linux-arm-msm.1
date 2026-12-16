Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415240;
	b=wFMJS3GSuy4oAXf8HhfGFHViyAJrxD3RLHfFotBKfPzLVMy2JrtrxI+2WEgJKfSDzBB8
	 fKP6+uTneN8pJx+m0o8lXwaL5hS0wqnPyUyES+ATzPM7CHVRwfwn58WA2g7YYe3lfSQ/B
	 tkdD3UjFTNv9LoK+b/IxvDXwFTHY8sMJn9oye4P5A6TdGAFhiQsa17KBoVjnySlqeyy3m
	 yM3CvIKM4LDGQtWkjAruLoUo5hCBnAR3E6TN9aZt4klAbQP3eyHZWXb/cM7PeT7ILvxZP
	 bfWr12Mc4FQbImRSScaDLBsN0q5F7y7/zdRQmZqDWkDMd1iBzkF6NpYhAO8azkmE9HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
	b=Wmhgc7mUeehKliLVvPWCpG/il5xaDcdBIbkmOtYPGRxoDn1VF97BWA/wT0/4u+IeYyHW
	 k5pEeB7S7QE4Go+Wz+Tfa9hc/UeObV6ogbEq3inTwQpB/77Z0uarSnQXltDn1ycZNNK9d
	 9dHs4DtmPdvCJqZ0yrE4VJl4KEYZni2g7by1+PemavDQUkCXy4VAZ3O8YBxBGS7MTO7xu
	 7KvjzZ+ExBJpkuucCvR7KXnOvucoDKwW80DXGql52nrJ3B/gUM8egqbJxJgGHeI1ygYSt
	 TM/LTCd2kiUQ8VRZvyJVPzEnCM6YDACj4DaGo7pTuuVilEXmqB/RFPda5pnLH88Ff1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBwK2SUR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6xU8ubq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD1D606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBwK2SUR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6xU8ubq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BHox3827996
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=; b=eBwK2SURUQe4H+0S
	cn2vMB42UsDOxWFI9rVqlVpo02VbNtCfSAIgBMxJ0CC5Il4NPmjwujvJ2U8VbY08
	bba1+fC6jc8tdP29nQUBlJNzT4ANa+PDnbSmj2fdyF/ZZroj7cPWdeYPGY5HvNTy
	0nkTUWfXQLVrZDfjwh4xz2ycc2nMI4SV8qjOwALe4gjpf4dWfbp8IVYRizFN0f/Y
	guLhetGnOHGLZWvQKSJoHr5dFx4k8MSPsluis3yVM9Zdt24cT78jN7m+lHjgMGEM
	BRR6hagfXCo/Zb4s1cFM7xBZvo4syv4EB/ayG+hHKeRZIKIA4vY3tFwTlf5HJuNx
	p0uuTw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3a22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:00:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so2651301cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415238; x=1798020038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
        b=Y6xU8ubqT9lQNHOY++5Gt7HRoSlYpQmuw4rTWbN7m9LfKBI3SRfTY5i9qoZNH7FwBz
         6T6DHD1bsJldDMTDYpfmM+1T1tpxwnxQRPuaq5eroFUrS7t6c2JffeMMwuLd2/18ruVe
         7FGblUM+c+S/EU6VmiMKVVdlFUaMKkckiaRIMmATo83eEVz3RYZxWvgT5rHPDWcReZpZ
         K9k9xwZJ37Avn4gabpTHGqt+U0hKqhItlBdQ8GF9u7u8awsq9/hXEfWauKc2p9m+V0dJ
         ge8w90gN2W7abjCfJegMKEM9ZiyWIMp5lP2YSd/jZrrncd8nWa/bjr3pfq1yEL2MSztD
         dhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415238; x=1798020038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
        b=PRul23O+Bab7c8YN5w8Pld+C+CktvpZ4WHhzfVvbeVu9ydIPffGQpYmQEfTBOd2JLQ
         dsiOqoiYKvi7yhASMHLSsT7fV/uJJRoV0bc6TN9wyr2smgeIO8HmykOBwGpAXp0ekJEC
         Bf+VEzNIUhBxO1qwLT4rEAUlBo+XFpei2o6FSRF2mIn0hDib6yKuYjhtQcaJ0/ftva3R
         I5Q4AoG60CIVNRpt286pduJj0V5+cCP6vBuhy08pFKIWnwBWNR3XVZ4yDBDEPkhu8+oH
         W5Rk9ikPTLZDgQS/YxeNBsVgjQbc/OhJw8pmR0Eb0jRyTMD6cZgLtuNN6pjiqy9JOR8+
         jmWA==
X-Forwarded-Encrypted: i=1; AL+hErHIipxPmvfW/Roe99YNVEFTd5X+6Fuhuf1adm+mUUikmHRav3pNAh1ZBjmKNU7YzNyi5TYbwpaNT4XO2rl7@vger.kernel.org
X-Gm-Message-State: AB4q+uFnkA7GCdyb00gTHeec+/czdankkHN4mGI4IFFtCotlKc3CZ/iM
	YcBJkpsJyjBycNeZctC7TuHLgTd6Wf1Y7NCkoFi0wN3gw1//tJxvb6YsytE7uvAYgZk7aYyWb5m
	DMe2/wB8dQGTYNhr8n3AbtFA74u1gIt0J/D7ZE3z5NYjLOgCg+nZ0DKj9VMK6wiMyjIAe
X-Gm-Gg: AZFdTZe+B+3cdlamS9d31cobFx6ss3kUCqur9APUAV0BfRP5nwdOY4ysUrJY2WaMsnL
	eTNeo2xEItgia1tsXkJi4ZyUDy7YO2ROJ5kchKsK+IaHE7uGom7fJP+WkRYgwPbYblbVR8Jm9Ew
	5ElyRywYfpnYzh4F5zFR6tAGS1ZAwwqbdMF8ciipV/1XukKJMEHCATW47WNKSyJ8YKmb3w/zwiY
	FWK1r5QrlkToTiUzqNtVnUEOTSO6Ve+2d+5m5hc53XADTqtpZkYZKIzwhb6GG1+3s60E3tU9LiI
	wLryvrd18MqaZDWuW823TDF94v6ssjtauvstLp6xwUw6+XWTImp5EPWTKPP6vHDNh8djwDo6daD
	IoNX48G0ArtF9mfrPlP2zKLSi28I1T2N/O2Vhlpf0stfoObfeSC97L4unHnwy4BiYRCarSo2xDl
	W/GeYKpw==
X-Received: by 2002:a05:622a:4c8a:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-5603de29513mr34330481cf.4.1797415237812;
        Wed, 16 Dec 2026 02:00:37 -0800 (PST)
X-Received: by 2002:a05:622a:4c8a:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-5603de29513mr34329771cf.4.1797415237125;
        Wed, 16 Dec 2026 02:00:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e246sm5046791fa.35.2026.12.16.02.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:00:35 -0800 (PST)
Message-ID: <74775cd2-27b7-4b3b-9dd8-29fc68911522@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:00:33 +0100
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
Subject: Re: [PATCH] mmc: sdhci-msm: resume the controller before removing the
 host
To: arapaille@atlr-engineering.com, Adrian Hunter <adrian.hunter@intel.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: Pramod Gurav <pramod.gurav@linaro.org>, Georgi Djakov
 <djakov@kernel.org>,
        linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MxBIfsa526_TU-dnpqIjRW_JUFrrQlse
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX7WSMA0UruMT6
 3iZyrmiNrc7eGbRW7HT5wk94N+b3DuY4UEjsu/9sYdWMoQ6hDropCY0O5QibfifOLIk2Z6bW2S7
 y8E3XFn4SDS9aA+P7pyGNpL3NVuf6iwjPRCD5WMZMzL2qh4NaqU7RUo/YxSm94uaJLVYQg+MH3Y
 aOEvs1JOPcyqY6/hXfbUE3aqgh9oAqD8i0u/hNuq7jmL0ozttujbI851IwKu0xe82IVUkv3iBCb
 U9+bNN52IoV77LLb9jSvBA3ca7D7FqkWhOUGq5gs4IZU6rSiI1p784SJqxCutLpWWv7VUxAwvVd
 xrn4Na5+xdoJVQPH1c+Qn/89ov4XvSfKFYmgjo9Tvkh++glBw6dP8xyp0TkHKXVCxJhd5m+8E/N
 gQIJzMiOwWVU1G6s9nFdeExHCQqsPVoNZlm3mAgo9bU2JZr/wHbkcR5SuQhTsfb2zeISRKg6lA0
 ESQetnYMUmBBiCSeN0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX5Zw/mTGB1/EW
 mI51OZWXZbWovIhZvYf49c/c0gVOor2ayk4ucQhqo0ZSR8Uj/QCGPk3O0kG1n51J8sqyxjnK/+P
 wywnEIGjbLGd/Bdhr4FUdSdVUj11YIM=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b226146 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Knk3v0qlAAAA:8 a=VwQbUJbxAAAA:8 a=fd4saZVfZm9wnyv43DEA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-GUID: MxBIfsa526_TU-dnpqIjRW_JUFrrQlse
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/16/26 7:37 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The driver core drops its runtime PM reference before ->remove(), so an
> idle host can be suspended, clocks off, when sdhci_msm_remove() reads
> SDHCI_INT_STATUS and resets the controller. On msm8974 this unclocked
> access warm-resets the SoC.
> 
> Take the runtime PM reference first.
> 
> Fixes: 67e6db113c90 ("mmc: sdhci-msm: Add pm_runtime and system PM support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
> Tested on a Fairphone 2 (msm8974) with next-20261127, whose sdhci-msm.c
> is identical to next-20261214. The test unbinds and rebinds the driver
> of the empty, polled SD slot every 0.5 s: without the patch the board
> reset within 5 s in 3 runs out of 3; with it, 3 runs of 10 minutes
> (1574 cycles) completed with no reset and no warning.
> ---
>  drivers/mmc/host/sdhci-msm.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba47d6..58c7aa52165a 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2925,12 +2925,13 @@ static void sdhci_msm_remove(struct platform_device *pdev)
>  	struct sdhci_host *host = platform_get_drvdata(pdev);
>  	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>  	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -	int dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) ==
> -		    0xffffffff);
> +	int dead;
>  
> +	pm_runtime_get_sync(&pdev->dev);

This can fail, but if it does we're sort of dead in the water..
we should at least skip the read if it does

Konrad
