Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239921;
	b=zW08quDKRCppzNzlwLTrk/XMFwZePRTbKvYssF2HP77Hq/XN1CyISa1gWxLZMcsBFBe9
	 FDpKM/Js9+flQaIWzVkBQOnOwiYhkf2AsbFHSy9yo5JRiBTZYxrdTsYO3Zry0ghxeudfL
	 JMkg3yIRaDYeTxDFB8hNvoqC10vXzc7k0S9PYl4WUvczlD2zCpWFBn3mXEaHLbiMEesDy
	 2UAeYkXZ6VdN3WY0KCAeY6IREqmISaAin7EsyM6wWo/G6uCWG/Et6S8q9kE8HV0811N0l
	 SWA8j6a8hQv83pMnykNGuVVDRGPsZtvZ5oBstHMs1ihUYd1mdzjf2sQ5mWb5Oj+gpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
	b=RPt7kSfcddusNVKHBzngDIysFJHE7C/MTg/ada7UpsNLMPI8/eKFAGRAAU821Sb6x2Kx
	 vhA0dQygxmY1WqH/+gHhDgO9yhJkY9JQ4kAc++wpSpWIxAXm2W3+ksIktLolvsVUTrFnh
	 pGX7Mh4YiXhvNVW6Jw71+pHu7XOVu2NbBoBKlc8OkvkFxWLQh+tvQwRXce0I+L515zztA
	 /goQKFaF9HgpHr+hNtMKjOoScBuJLcYaY2DMAGicECF3Pu431ynGkbEtjfBa7ysuk69Gs
	 lfXvlE91BnHtwE+5cammKBkjgrgrYlExbOb+wXgoPeRflMxuCMBaT9JvH8yi1SpvUnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HicB1G/M";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4B4606D18C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4B4606D18C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HicB1G/M
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UsDF1068715
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=; b=L1LuXug+f8nAHcDJ
	wuS0qy8jHgOsOVrz2ch0zb1yge6Ap+mOsQe5DhKjdujB3JYsktIadIFg6tv7gRNV
	pgIYSbWrrWyLLcjD9mU5J3ry6lLlp3IM1IdIzay+NK3eAAO8js/6lw2cFOX6F0Ii
	r/FUjiNSBFm1F2VEF1tOSUJ/GrIK715q0WK7XtN7zK9RZHSpIz9IVNTkvcigzqcW
	9TKBWXJoInPMV6zVodSC3TJiP8LAso9qNWi7jT+Xi6hihTbGgIFyCnV/tFOYs95E
	CJyhMp+kvRdexAiHCRHFhMj6jrkzwMSw8ezgteohVXwzsJPo4CXHxAzh9wH+q+O0
	NstWUg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt59kr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so10906281cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239920; x=1797844720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=HicB1G/MIJm25b2ABV+972ZvZ5x114NDx8B2HjboTta7A3xoNJXQbNaovDIQky6lDr
         ant1bcEhyAh5peGei0o0ci42BQeMxwrq3UZKV05nn40KlatHtmugcU+CdNaHMzvCoAlC
         xazIYxE+NH/4oBxB7g4f+eEUYHd/2IuXZtAIevKmvi/ohNvgsPrWs8MqjVm+CNkVEkfo
         7w8BbRUWNJqLHmsU9CDwBb+qgn9QWiC1EZTgQRYUufZVMOTEXgxBE1M4YJI5L52uPJc2
         feKGP5Q1zq9C3/zqQAe+4osLdD+Gjdgun2mze4ZVquRIhiui8o/LZA1lifTPYLD9p12R
         T9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239920; x=1797844720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=b9HyrYyElGo1Oh/Hf/0Jy0hcAOZox9519Ybu+1lDwOh/TT82Zgi0rT/chirWj+TWU8
         hBQO9IB9LPgEYOVymDUTC8NSJBYJdJhNZOmjeCzENnO/vZTKe+jBDJihsEbqCKwI/sid
         LnDfQs3WD5IBu2/USNnGKjzBfPGBb24sAQ0YVRbxNvGOjD/4GfnFlyW35TCHrt0Y5lwU
         P4+3nm9MpfxywakNo6ONISWtotFuE/nvRSR4OkA+wMKdhbQGjezZmXbxVUuxHetrTbHF
         sKusxpElpZP1HsAq4FB42jASDFZnSoil+uLQEZeP/Wqgen4Y4RhwxiRQCp9164B/1REw
         +Lpg==
X-Gm-Message-State: APuU4Z8wlby/SflhDtWKiQCyyj+a3bMIzJEMEIyEGe8mFHi2Fhgi30ye
	FhAHUbECGUtVquaDfkaWKwSbZBj35M0N1vUqDzzeHVZuvjsDupxaRgLro5RxDAhUcHNHyOu/gmM
	NFX00zsNkTEnIVKfjtT9AiSDVhScKbRIC1ZNewnCeEF1ca1irmLscrONovofkaMjtsJ+j
X-Gm-Gg: AZFdTZcLIOKyqYulxBmbw9Ch4GuK2Vg0huolWFakN7M4RwRLgWwF7YmXZMBcZqn0xI/
	NyD/4QMCyNueezAC7QL7LpITU32nLcTua4g6vZkhUsxK/dvciecfQXbPzWERSwJdI4oFa3WNvLy
	P8lr9noYowmUKcX8M8zSbsy2YagKdDw8hkDB6vXNly3igdvbjJSBXYcyU/ki3noLmTytyg5XKeU
	JzZj0UuWDRc04PzrtyfvTvGrKa1sfP3P6dl4VTsqLcM/eNWk/IQsEzjkJg2CznaiOkSAhExz1Yo
	18oieuuznO8Pabm2ofL0ArUeyjL8yCu0OQ7A/QoX0YG5XT0Q4M4kLyA/pHcxUnm+veVTlX4/MiA
	mlzFyEBvC284JkAi1a2JLEDNDGw2Cf1RQLZloEj4hLhe60LmY28GgYtI6wPde9L/voYhA3SA=
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329471cf.3.1797239919671;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329111cf.3.1797239919196;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm159064366b.52.2026.12.14.01.18.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:18:38 -0800 (PST)
Message-ID: <96bcc996-e43f-463e-a8fd-b99121bafba4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:18:36 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fb470 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2i8-H42JEvHh9WZyvNoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX6jVioum4kn7n
 Y1h8MzPdw7FNZHWI9Zgx74joTgPkU6ELgxxALn5oTExnjcE1mTXH/U0Sp7jznLffCU3/RHeO9qZ
 OP7iNS2HM939IV6Dsba6Kw33cBiCgVfRi1+AoMzBqnBvMoSXDS+ztsGB3lQMw8pG1BjJhAYlZgT
 Or1VhYHjERUZmlACipJNkoiXO25buiHO2CFLK7p8cudEtf3nzby6Z+fsK0Te0f4/546uR3R36ws
 fXWBhTDbN7AZeiFKYpNSpzp3YmD50yNI3FC2cSGlSHjwf3w0LAG3O6eGSlmchMxG9ddiAGo/j05
 KOQatp+lEgc8lKMeuPo5VOg9EweeHKRs3bmPi8kuxXnaVGu/q7XJjLxbl2RvLQIswUmRMydJY7N
 lJI1RxeM7MWr/v0RnvQ79OoZMbXqothrrmg+yvQ7kVW0WUjdYNmHE5WsATu5IJSsAzh8NBNnt/o
 NhDZAJlrg1uu8C+qRCQ==
X-Proofpoint-GUID: 6aGrQs9kx0Rju2mfTD7y1zNQZapvwl0u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX6SM1zs9yDZ7U
 8khNKHu5waT0wFg7bxu301FSKas/BErhhMJ5XwwA60J/wRaVsgO3kfmURVEB9uUo0qOOGX2ZWfr
 xi6qWMz+qg+ZvDXRxs3RFySSloYqyUc=
X-Proofpoint-ORIG-GUID: 6aGrQs9kx0Rju2mfTD7y1zNQZapvwl0u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036

On 12/13/26 9:36 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The OnePlus 6/6T CDSP firmware (cdsp.mbn) has LOAD segments spanning
> 0x95d00000..0x96600000 (9 MiB), which exceeds the 8 MiB cdsp_mem region
> inherited from sdm845.dtsi and causes CDSP boot to fail with:
> 
>   qcom_q6v5_pas remoteproc-cdsp: segment outside memory range
>   remoteproc remoteproc1: can't start rproc cdsp: -22
> 
> Override cdsp_mem to 9 MiB (0x95d00000..0x96600000) and shift the
> following mba_region (0x96600000), slpi_mem (0x96800000), and spss_mem
> (0x97c00000) regions by 1 MiB to match the downstream OnePlus 6/6T
> reserved-memory layout.
> 
> Fixes: 288ef8a42612 ("arm64: dts: sdm845: add oneplus6/6t devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
