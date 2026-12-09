Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831453;
	b=slHTKIibZxGh9uYyt0wUQ3ysCC9LR4Yi6RfATjzod/09GO5T0M9mLmTWtBCC2LdqX4lx
	 YzOS7XJF6TgzBX3QFILjoSEnAamfowuCL0JN15ai9RgDRrtER6r0kXankgD62sTJwno+M
	 ikKr9+C5eUBMJW66AT4VyPwb+/mkFNAAySvoQyFyXFz4AAo7ScKSWTNFFLBKFQNxiN8dF
	 evm7uxgkDfSFUTHBSToQPme1OAapo3+lu6MzF0wVBCuQmKBAM3DcM4qYzOdO0w/hkuXIv
	 sVfvjRU83ggKlUlzX/1BXu+DeksybsxpCyV6XWQmmYhwzSaMPB5xjse1TNPjO09d4jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
	b=ARsIeRO+4GR+dgMkw8dEbdFS6qrt5YBsPtwxg/a4QhZAPRtjXdiuu3Guxkhsa5f7wFLJ
	 JbRsISeBhSS5pkRffdYsr4W8GA9YAMmvfmv9GkldYZQH+zvdausric4zzhiDrztXkPPzI
	 Blo3k3jsnhLWlfl8p8IO/1x45pRQOSgWwl8jAkMzZvY8a/7esCOAaqHAWVJjc+IU82Rd4
	 jDvZwvUAgQtc4wLBQwnqdt6+c83ao9fblEdUvdd23OJxFisEqgsmLfxCUrWwZ52W+g3kD
	 AlE1wsALG1gjOy6ZWaXt4NRAhTsiO80UUpx9ylhNhb9sPBYsE1aPYES/ouS8l8tmlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXRoZnUN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B09606A685
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B09606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXRoZnUN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASm6p3088619
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 15:50:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=; b=ZAicxbLN8MnOWDS/
	QQoL33sxNtU3+hHfjaHfkbkLhbCvG3g7c+aJC1W7o1Lvz5I2nysPNTuaVl688XOM
	G9gqjcmzRW+aZdN6REURLhVzVZOCGRSq3K0CAcIvddCFp1GmPgYxTY4NVqIJgs40
	RTrXiFLmMJZUr1o3jemTdijBfbq6OSA7Y3r4HLhg9YTVL0S8Lr3AywmSOf768QJf
	SB4IBn89DBrP/1bHrmcb+55rvsQL2i3QxiHeEqD2+3PoE2KJVC1qvhP9ilBINkV9
	fC1VYrkyrZFPCHv7gNpsyn+vB1lp+tMJINIcrLvG2z5vJrNLbau3cvPO+SU/WcNI
	MKeE8g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173tf9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 15:50:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso2662091cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831452; x=1797436252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=RXRoZnUNdi4dNOZpjCNcRmm/kJBxDCg+wj3WmWeISc+zgXneUQSBi4KUmiS3vy9hdb
         WIVZ54guHVEgB8OQv1VikK9pTN/W3tivKF0Y0B/CSuzpxi7WpJ9SUgORbboASdWHiDfy
         gEETAH55gMz6SQyWpSL0W37o85N5BPXzJUMjAZw4A/4Rj3B70CFOHldZGcniCKQBSPus
         VHNQuzDCsw++ht9E2esEuNbc/uf90NhMxqJ8rWl2m7NkPSyC4x/SPdElSHNbO/8FCAdc
         f1CAft5E+NXsWsjwQ590f56iieH+8DT+3AVWsH5LacasIpYXpJRnvmf9sLzg/ervVGtp
         XGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831452; x=1797436252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=DPmfUeJo0/ShRpgROuNCoXiaT+iFiKviSQArUNtXUJ46JbsZNv5DLPLdkgTPIgx3cX
         fTX6BbAyPooOkY8tJH/7LfWdPc8FYipYuaFb92r+mj+PdZ1Ws/XL5QEoGuFm1D5zZ0T7
         THu9u46vKutuuXq/X1uJGeLd6MFeujZWCbf+nQMG1bCDG7Bp16EH1itFlG9QTYGZEBgS
         PRvwo0Hv+mWka9l12K7Y07Q7/VPGcHymJHc/0YZNXf/4PRpKWBmKn68YkK2nARe+wH5s
         mxQNqW8OEw3GwuoHcM8QB5eMtoPUuo/nwjaN4VSnO888CsZrnwySnOC3XLfFfoO3Xk6r
         oANA==
X-Forwarded-Encrypted: i=1; AL+hErEWn91thHiu2yndio2P3f3gZpnU8Mqg8bSFFvv46nWTK++IfSeI8LrSTHsIi1c0o9sflVAk07Tw2Cdg1XMh@vger.kernel.org
X-Gm-Message-State: AB4q+uHWzRYYj37/K/IflEVlAL4rwa7YzCO6fTgHLJIAh09PMP1dgJHy
	7XG6eD3m4+ZU/yzEXpySWOxqvyyzgO7Gb0UOLfpQ3MYbFfhjX+uRSnGF3N6hO9RwuRhzfeONPfr
	VQDFvtm23mN2tyiT7lFYvA2t/PwRj+A8lYFe5staoCVyOYm+N5YKNbcpCLThOZSdPtQNb
X-Gm-Gg: AZFdTZfhRLt91AB2y+fE73s0CHbVhWBcaJxvn9uyDckf5xTUafO3WT56u+8uJGBPPWl
	JCKHzpbimN3S8eKADMPGsbaX0Le50YqHSmGqDfmhjXTFCgLp/qKwqpeGT8XJk1QUF5lffuNLQ+S
	s8ftqveB4A58R10jP8c2/gON+6DTiuI30gssm8efKyEUybuVtylxFh9AZUUcrEW87dMboALecys
	1HwhkObNSsWsR/C7YPNWL8gGQK7D6DedOdxY/TYLY6Ue4vrGLvJz4vo5+T968q2gaXu6PIUFP3v
	33GqON0q90KL1JFeWY2tcUOvCIUymu7ZsZC9N2qW5HwVkKE4BF6lHOhFkei7TVclJ+gTZPwrk18
	hzDw28wqm2UYjSIKe9qs3YMmKaSCMIgstcza/ELgMcWO5s5o6VxTkEylvwLMnp+c7II2reQ==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990911cf.1.1796831451460;
        Wed, 09 Dec 2026 07:50:51 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990381cf.1.1796831450914;
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c25sm90932866b.33.2026.12.09.07.50.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Message-ID: <f6e937f7-89f6-42c3-917b-eea5bf989936@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:50:47 +0100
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
Subject: Re: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup
 failure
To: Elkin Cruz <elkin@google.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261208234604.1914264-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208234604.1914264-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: QpCaH2C13grsejYyZeP6preyVl5t555K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXwtIZxfbAXDHW
 nqYPuJQo+Q9i4NaOdN1JNhpRIRgnjF7HGqIC3OivbOZOSf8dzGYuxBaz/2w/ez+F7ZuwjKbGN0o
 PYxk8gvC+k6o+c91xaHdW2Gc01zV+SMMJYUEDjvV5XwAHJsQjpMvMuyTT2XLD+cpzG8rM8X9vFY
 +fJycLCju4TeUxUnjd09jmf5tdxwnrNWdRgb9VZGOldrQQum4lkndw4uPKliHZ+LgAUsJfsaN90
 AoIBzpC1wS1rjHJTglysRlaxbzMkc5wcYh3zR9YN+byizA7nKdqVkeB2RxmmhtL0/2uE+OtjMio
 fCIxVvUocGqQpDBP9NITG/9qAnLc0UhJu+BHSrRbwz0u2iGST9xNEXmZfk11Wp5QmC1MSbQxjog
 ttfaoAqxtbIGJDGbCGn6FXLmjjf3/w==
X-Proofpoint-GUID: QpCaH2C13grsejYyZeP6preyVl5t555K
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1978dc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=kGLJNCJRpUMKqb5lr-sA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX6hVZFHdiO7Av
 Kvfd+5MRtpb1vXaA9+4s+YqWa9kclILU+H1//uEleZjCELi0KhFmKYR8Bb+Fl0kSbZ19a650jT6
 cxS5rcb06mwZHZDLnonjq6sMOF9qo2E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 malwarescore=0 adultscore=0
 suspectscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612090058

On 12/9/26 12:46 AM, Elkin Cruz wrote:
> In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
> other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
> instead of jumping to the err label. Because devres frees the allocated
> llcc_drv_data on probe failure, the global drv_data pointer is left
> dangling at freed memory: subsequent llcc_slice_getd() calls hit a
> use-after-free, and deferred probe retries fail immediately with -EBUSY
> at the if (!IS_ERR(drv_data)) guard.
> 
> Additionally, resetting drv_data unconditionally to ERR_PTR(-ENODEV) at
> the err label turns a deferred probe into a permanent -ENODEV error for
> concurrent consumers calling llcc_slice_getd() before probe retries.
> 
> Jump to err on platform_get_irq_optional() failure and restore drv_data
> to ERR_PTR(-EPROBE_DEFER) when ret == -EPROBE_DEFER.
> 
> Fixes: c708b7141c6a ("soc: qcom: llcc-qcom: Handle errors from optional IRQ lookup")
> Fixes: 72d1cd033154 ("qcom: soc: llcc-slice: Clear the global drv_data pointer on error")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/soc/qcom/llcc-qcom.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
> index d0d83a317adf..74ff016e9cd0 100644
> --- a/drivers/soc/qcom/llcc-qcom.c
> +++ b/drivers/soc/qcom/llcc-qcom.c
> @@ -5877,9 +5877,11 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  	}
>  
>  	drv_data->ecc_irq = platform_get_irq_optional(pdev, 0);
> -	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO)
> -		return dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> -				     "failed to get IRQ resource\n");
> +	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO) {
> +		ret = dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> +				    "failed to get IRQ resource\n");
> +		goto err;
> +	}
>  
>  	drv_data->edac_reg_offset = cfg->edac_reg_offset;
>  	drv_data->ecc_irq_configured = cfg->irq_configured;
> @@ -5909,7 +5911,7 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  
>  	return 0;
>  err:
> -	drv_data = ERR_PTR(-ENODEV);
> +	drv_data = ERR_PTR(ret == -EPROBE_DEFER ? -EPROBE_DEFER : -ENODEV);

nit:

foo ? foo : bar

can be written as

foo ?: bar

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
