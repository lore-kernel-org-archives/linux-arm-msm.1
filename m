Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193455;
	b=LLe5X2E5yEiwTKgZglpkM7AKBB779AHo7kaB07fX9T7HxkUxTeFv7t2olUMkIszvpBRB
	 Q5gPYycRgyBI9X/AOnbxg7JHOMraE81njs5UpNdCx3dcinKJfW957Ozy+vM8MbwAPowC4
	 w6OGaTfUbCsRd519WIXVFkYWoOOSAX5+kBQWkefoAKZFYLsbgxx42B68ZPpaKDAmzcW9O
	 rwt+nMmgUce8zecIFDP+A44g9QaI0O6UTn+baNzOdGl3Vbr+FFN1aHfZ9bs4BxUDZSTe5
	 zf3NW7uWA9rz76gLHlCa6baqnIWViSWXBHc2FoMRgtBzBXqkBZkd9dQxJzaSKWC8qAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ay5LFYEUG4DpmfZWUPkNuEcABNwFuG1XwHgSA9wRs9Q=;
	b=KrsEVEW1P7efu93uI7zA7nOTE87SnmwokzdlrpovId66cYOxxjf3Ugreap7VF4n3Q3s0
	 GsMfPM4nj6WyVmGo06UONHRFzh4kSy3JuaPKR9SjGHF0sXQrxHxuP7YHzwNwWDiwulN+5
	 0cMQm0NMHCsozH0sqvy+10sZHNb99MnUW6ftoHNP9aKgM7sPmOAjy2iTm8o8JNOFdrjp8
	 37wnhJ/l7RiKBIOmSEBbCXpTnptubaxuSTCfFLi7ozr1UhuzkyGAy6xWmYhoVo78tOjne
	 jWDsk1MS0sMy1L/+UspTYSYG5PfdC9Tn/KVN6rakTBFEi9ZImxOxDlPOFgvErelJUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBsjdaR4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6R0dkP6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD29606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 06:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBsjdaR4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6R0dkP6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uNe73302518
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 06:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay5LFYEUG4DpmfZWUPkNuEcABNwFuG1XwHgSA9wRs9Q=; b=eBsjdaR4dYAJBSgm
	FmdFLAMUCic66+v8o7Cj3hJLss0QU/Ltud/qnJGJpeRON0TzDUWIcMFqDEwIk0Us
	iX3TR+gKU88rbaWax8MupkQknpXs2+ykbawLNNm1gXzNjq2+VvASAbI1Rhwrh5y3
	JD1p6o0KQvtea80ZQVDdBOOrD9pu3bRk3ojqCT3i/gVJaop6MUh/RMzRbrhPjhp2
	fawbryrt3goCdG7Nj0FJmengwtUKVx6rONV+WlNGaY8eEyegFyAds8CazXL636x0
	z0qVtFWNeXW12NuIi4O+S1LwhkDQ1lq4CI61SvoqV53zjBkux9EXzxnphlXTXLZP
	72c6Sg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9j38x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:37:33 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde9044a96aso8811169a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 22:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796193453; x=1796798253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ay5LFYEUG4DpmfZWUPkNuEcABNwFuG1XwHgSA9wRs9Q=;
        b=j6R0dkP6YuABoQXZtSTUDe8KGfYvDEEe4HK70CDyu91sLBGECHwdz2t6kx8uXujQdy
         tH3DkBl/ujJfxG5kcAJlc2hnfJg7e04kTH1RMjOXZwsOgt5+V8UWVRMHY2NV4ijkvADi
         4tnk9Y14HirRelDJFvJ6sURUErB4Gt/+OkTctok7MKkI83q2Bqmay5G3aMaN/iiNYrHC
         xtt3rhmwT+hmKAJkpiC9Nb675AtrEQYAbuxUGYB7le5SHEY+6jd+SBj0hMHPcJDChI1l
         iHcjcoo1slLOf7MxH5ofLFLYomd6++hYJCs6wcXRvjFTj6KbQz5NJp5Sv6dywbfyrUuE
         uaAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193453; x=1796798253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay5LFYEUG4DpmfZWUPkNuEcABNwFuG1XwHgSA9wRs9Q=;
        b=nqQb17soyRVQ+C7/tcI7Qroz4I97sE197YVX/vT8ZcnyiBJ0r11cUNtExOMKPQkOEP
         ryIAeFZaqV15uu0gK9CVKxUqXqs7/NWnh5ipAh3RlifZ4Qe36viohB0iftlGsIcrpIW1
         uR6CTA2m/gsmZ1A7e41yCkqEyF2p2zLZaa8l6NVNtMRQCnNMkE4CZI/IqwILSmh8X/JJ
         4MyWayBhbFbV470FQjPOQya6XrVPoycDKKLs9/IcHlhrtOFCxSrx8aG71LQ7B7ieVSsC
         KO5Z1z27MKM10EVZ0ZtiAIgPaqoyR56ng6cwsEXXZq7XXOPjp2c3cfHk5tpfG6Xsco0M
         U6PA==
X-Gm-Message-State: APuU4Z9/RC8p8yXew7LrZ4G6Adw8F1DunfLGMrOVYbakF+XbcF2Lkj5V
	SfFWG/x6TphXAF7nbzrHHyFJpFVgDc0EHxChsfj2MLh3pBMfq3MGKMdVr5UZ8o19WPbQ1oRjuNg
	WXnvlldet5U6MmNII8uWXEX/EEbtPRUuuFmjV/a9B+kWq8RfCqQ/6/pLtpK8HWlQSSaXeCMczdB
	lTBv0=
X-Gm-Gg: AZFdTZdy27Y8w++1vwP/UZSYtBC1sKwKBM7Xw++SKmS2PlqORzYKzQChY2cUX6V3aIZ
	Ev0F70Lp3xHaRWnXGaEebdHbbneqcUT3I5idPKVvlRjPQ+8RuXZUgXR/XzHgRhSq9TUBLoXwL16
	Ru+DLGkmhGhOMg/cFIJBR4b8dBlohDEvKOeiZrYCW6m6xRYL328n4wIEcj/7rsl8cSMUoTWa30b
	CFVe5Bpb3OzEn6RWdC90CozdeLjKK3N3VDNmebS8may6prWG9VxD6DMLouCrynSj9ifD1nopPf2
	mPAu/uOLoxdOjVzbdzrg0HI4+Fa9l2uGu3qYH6ENvBC2XUgVOoZJMcimcufiQFlmimUtGd52fkZ
	vAC++46s2p4CBCQSkRzvXvftVyM+UesiBJbvYJJCHgsxxu64jODBJJdkOheVzrj0wy5BY38JsqC
	8SojguHeXLnwLm/FyfY+1X1lFoir7DBXQ71nIAVVEs3meHf6yyPI4aJe0wUxtuQkpT
X-Received: by 2002:a05:6a21:9086:b0:3fa:3637:beca with SMTP id adf61e73a8af0-4014c948fe3mr46261312637.31.1796193452747;
        Tue, 01 Dec 2026 22:37:32 -0800 (PST)
X-Received: by 2002:a05:6a21:9086:b0:3fa:3637:beca with SMTP id adf61e73a8af0-4014c948fe3mr46261293637.31.1796193452276;
        Tue, 01 Dec 2026 22:37:32 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0818c1sm21296598a12.30.2026.12.01.22.37.31
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 22:37:31 -0800 (PST)
Message-ID: <d212d45c-2980-4ce8-bb42-6b031428b680@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:07:29 +0530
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
Subject: Re: [PATCH 2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
To: linux-arm-msm@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4IdN1KZBl42sH32-XDNTtst154hfXqFl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNiBTYWx0ZWRfX6n/LN1NzlSsv
 YRPzk/m98rKJZmm+C0e+VsVyv2QUiR3p9R22S+SHcrklD/VV3EMs6ZVKUR5su8BCxrH8eb+1U3w
 akQ5hjjIUFPZ4N8otXMfnKLBqnLESeE=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fbcad cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=kcsNoKV2ZnmLrDdCTcgA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: 4IdN1KZBl42sH32-XDNTtst154hfXqFl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNiBTYWx0ZWRfX0oT0JaPaHTtJ
 XSc9hXcpeX11+IUmJCnVWp+cdMazN8oCQ8CKFJhY/PuL7tmY9X+QWd3BtSBRheOibZpjIjF+7cF
 pZbY8HDkBi+QZoAxuR1YbReeKDnc5WJvCadfJrISgPTkIik0aXgPXrd8np3CKevqe/WeyYPgJkj
 qehqV26Mzp66Xfyn/DLaxVUbYw7liORjE4tY/3Oj7C/kVCRL4B55KvOrcm/DahrE2AxnBRdwYq9
 DCWSpxNk7qbMEUAy7AsiI6swnNosyUDGxWzfsajyrRCC78GodcDWQPBbSX8j8o/IlhSAdVvqY7A
 LpKNNOrTfQ1+JpUlsnxcjklawTNY1uk9Xh7Smj9dCNQauVIj2fP41Z72vQP4hma6ZPL1C4zkO/H
 l5xz2vc3M3rbynxKtTY9xJTczyhB2CFIpwHLLvzeyLlxtjaStY2B+4ZZvIdpLmbPflzfTijFILV
 yrn6JwiwxYgTAemM43w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020026

On 12/1/2026 10:53 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 3) on the Qualcomm X1E80100 (Hamoa) SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/pinctrl/qcom/pinctrl-x1e80100.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/qcom/pinctrl-x1e80100.c b/drivers/pinctrl/qcom/pinctrl-x1e80100.c
> index bfe122fc7e7942a2893c8777afd33b1c81cb0843..c701cf92b4ceda96233f06fa47bf737fd914d202 100644
> --- a/drivers/pinctrl/qcom/pinctrl-x1e80100.c
> +++ b/drivers/pinctrl/qcom/pinctrl-x1e80100.c
> @@ -641,6 +641,7 @@ enum x1e80100_functions {
>  	msm_mux_gcc_gp1,
>  	msm_mux_gcc_gp2,
>  	msm_mux_gcc_gp3,
> +	msm_mux_gp_mn,
>  	msm_mux_i2s0_data0,
>  	msm_mux_i2s0_data1,
>  	msm_mux_i2s0_sck,
> @@ -983,6 +984,10 @@ static const char * const gcc_gp3_groups[] = {
>  	"gpio74", "gpio82",
>  };
>  
> +static const char * const gp_mn_groups[] = {
> +	"gpio53",
> +};
> +
>  static const char * const i2s0_data0_groups[] = {
>  	"gpio136",
>  };
> @@ -1453,6 +1458,7 @@ static const struct pinfunction x1e80100_functions[] = {
>  	MSM_PIN_FUNCTION(gcc_gp1),
>  	MSM_PIN_FUNCTION(gcc_gp2),
>  	MSM_PIN_FUNCTION(gcc_gp3),
> +	MSM_PIN_FUNCTION(gp_mn),
>  	MSM_PIN_FUNCTION(i2s0_data0),
>  	MSM_PIN_FUNCTION(i2s0_data1),
>  	MSM_PIN_FUNCTION(i2s0_sck),
> @@ -1617,7 +1623,7 @@ static const struct msm_pingroup x1e80100_groups[] = {
>  	[50] = PINGROUP(50, qup1_se4, qup1_se2, _, atest_usb, ddr_pxi6, _, _, _, _),
>  	[51] = PINGROUP(51, qup1_se4, qup1_se2, dbg_out, atest_usb, ddr_pxi6, _, _, _, _),
>  	[52] = PINGROUP(52, qup1_se5, qup1_se7, atest_usb, ddr_pxi7, _, _, _, _, _),
> -	[53] = PINGROUP(53, qup1_se5, qup1_se7, _, atest_usb, ddr_pxi7, _, _, _, _),
> +	[53] = PINGROUP(53, qup1_se5, qup1_se7, gp_mn, atest_usb, ddr_pxi7, _, _, _, _),
>  	[54] = PINGROUP(54, qup1_se5, qup1_se7, ddr_bist, atest_usb, _, _, _, _, _),
>  	[55] = PINGROUP(55, qup1_se5, qup1_se7, ddr_bist, _, _, _, _, _, _),
>  	[56] = PINGROUP(56, qup1_se6, ddr_bist, _, _, _, _, _, _, _),
> 

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
