Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428608;
	b=gb7H/4ZOVIKWK1pkG3dr+4VBZG8AuGRUGSMcq15sjGy35Dj67ClCoAaWVvpjG6ck7xkZ
	 MMwXZkJKtH6HuCfS2r2VZDOqSB1fQtwvj95XyuBDAHWyt/NthHsnuKnNcWUJ3f/Je0+1G
	 gMjZRAALlzhwi5rcmWwmafkw4lPWjuO8KlLc2R7lBk552DqtTSzpGRTNxDzxiCREx0poq
	 AQorhHrvQEBsIUPwXEXxBmNL1bEQzIOys5mzhXLR8HH3d/xVKpc+dh46SHSqEExCOMLR1
	 qn9D6d9MCxh+sK/JJnBt12dPzY4sFsOhboLPUwX9WpKFz5fJyKfKREBMpU5MaVzPlzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
	b=Jxth64wUUlUu1faYLh1wY8681Qu4By0ccjNIPR7DKu2LBNio2EPmdXW6QRvXaqSYbQHl
	 RKb2fCt4RS29Y01nN+PpCEjkktF8IB+6RTd/wH7Yg4GecK0w9S+sJAJQLHRaASk14bqtg
	 hJOdMMer2+CnoNj4CkkEs43/GAipAwZtSu3ZRPnK4tolAeVZckUHwjHS1Q9RSB1FcfRnQ
	 AiO7Zfn5WklHGJAWxaInZNpvS//HHWUKsircDveMVfS9wFj4MhOwz5k6KYkZSD4RYy5E6
	 Xh/92UIQ97Ddtrx85GiZmVoOrTHvU2byrgRTsi5wCkJwMS5i7cPx0Mb0yDUROTUPcaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cYCqZxTX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e3JFjG6z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172F6606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172F6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cYCqZxTX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e3JFjG6z
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgnW900176
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=; b=cYCqZxTXG+VngDid
	kYMCZlup5o3quFqSldsqjWEzf93kTh5RmKtrRF2K+dnQ41qFAproEcgIUFO3eGgW
	Pyi3Iygx8RdDqAY8O/FCEnr8wCGBdDWefG+xufTHdq0cO059lccQb81MiwT8Q7A5
	S1aU3T7TEm/5+msSdsUWzgMnacEmax+G69ka4+sJFCju1GL+L8TJqSwhgqD7YzXG
	1ap5WqSXD0FTiWtcXoIxQUT8vnTuwr/0tZZY4FZvwGD89he0+VjuGFfsEpCn/RM5
	IjyWWYTqbujGGlU+kK5Jfo8Qf5ifk4HCPolYvyrCaF89qChq2rymu2a+TPf+1fpJ
	StO07w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1t2qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9539f7f9fso97713a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428606; x=1798033406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
        b=e3JFjG6zV2dwEd1rlVhvnWMCLNZWTtudVH2FLY+oTipU6kasKXR+gKl3GFcsrXQMcI
         Tj1G/yq5UWzUC+ZGAVRXgDJgOmu+CWxcwJWdOzjPMQhLBX/Um1sAioPCBm8EGswnD5Pk
         Z2E+BJoH3SlBHrR3gHS1d9hRdYUam17QqOUU2GWfZ/Wf+zyps6sItljGYj6TCESyf0V9
         vVTcyIaBA9zSd/OkcZkQPrOCW6+JWyMpc0LBjagPV4rke2qr6FYL+SpDuw+bB4vp8RXs
         rmLL1OWdCiwF/UPD+KX0/8BKQrAS4IXQ50rnCq1OnHWuoPcgIIgNDpgAohJQFkBj755a
         //yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428606; x=1798033406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
        b=hFXqugdb393H65fsZ9Gc7vhSZBF6itVt83N6A8HAfQKRgdsQ/WbBasOY6Ti07Ihc7r
         g95uVXSJS0/+V1STzbqG5R96D6WIKYmDKIoaHaRyuSRJh8aPvU9miAQUBOujA5nlhOFH
         vcedbI0NNrX82Y5u21dC/JqRHE11df/j7ZjdgwHFhMsLiaXB51Rp3vhE/qUFt6+fqGrR
         rBjnTon+po/rI+f1N9GsSxIorw7iS+ZX6KX8AEkgSd/rexcfOhEvDLu4RbHI14Jr1KSE
         KXWZBZ2cHIzOVVIbomp7AR6Va0rGFr7xl0ruuFIceccPG+8b61xGQFQ0kqU53LAOsDcF
         Cc0g==
X-Gm-Message-State: AB4q+uFzKEKY24D3+NSN8f63kPoO0qHAs2TU7uycorp5SIRzLFAc/Wfw
	uqknT39IWTmPW4Hfl3K/ntUAKraK1CGtr7ZB94/jHucVTsiXVSxZp5TSAtNUKtEEfMM9m3iRt6R
	2aHU9BwE94jEyxEUll7tZaraJND9yBffovJvlD3vogI+qZNIAC+y6zxGM7lXxN54zt7u0
X-Gm-Gg: AZFdTZcEbp6ngou/cEYNy/VbwkE0bY28/xT2OWMufNMk/0aF2RilskEjwq9PZOpXnen
	5009ozQhUnXW31FrXVTQFwkYwbv0dovOQUBvkMvO8c3moJwsRbTMJwvUpC6yZuIwa9e6Kw+DQIT
	Aq/+YDW8Ny0tNI/LKB5YxNyPSjuji4U8zJJy52fRs1s7foJ7UGHUfvYfVhqkbDdrkERFewI2rc/
	yx+4FLJyVlk0XEWQsizkga9Pw54xHUyz/24P74IOmBm5fI/iLN2kat4piOKqEZAgmxBn0M+c1Wh
	RXkNye4orx3hXmTdkxEgJTNunaKUFUpa383gDWq240hHPav+V+PQk4s2DZYgA2V/TjyRq3A9HWo
	48JOck1S3Y1VOS1wW9FNI4O/i2WvhzZrwXgl4xxBQjLU6SBuL9V5gMlR3Ira5jgAkD097AX6dTN
	jyflYNfYsdnwEKm5Fbivv85yYE5m0XwtxvVphDerbjd4PJo1B5r2IDEA+s1nR/SimZoTywOdwga
	6g=
X-Received: by 2002:a17:90b:4acf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b9461949a2mr4534254a91.4.1797428605218;
        Wed, 16 Dec 2026 05:43:25 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b9461949a2mr4534214a91.4.1797428604614;
        Wed, 16 Dec 2026 05:43:24 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm2603071a91.4.2026.12.16.05.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:43:24 -0800 (PST)
Message-ID: <36b47294-d54a-43c4-9ebe-7177370a1ed7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:13:19 +0530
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
Subject: Re: [PATCH 3/7] arm64: dts: qcom: Introduce monaco-embedded.dtsi as a
 placeholder
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-3-39a5230075c0@oss.qualcomm.com>
 <c757ac23-1714-4adf-a2b8-ca057308eefc@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <c757ac23-1714-4adf-a2b8-ca057308eefc@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX1S+0FBB/HMkJ
 /IS0RUohc3nFsIi2mNIicXU0A8e4bu7Uu2uDywI4k8H9qI8eoqTSKvTcG3Nm7aNQlgDGirX9PCw
 uVmtlnfHL+yEl9IsayevtothrOsF6fhJ8NrCTlJJwmvDnUMGIiATJzRPwMHyy0t3JST10oW2G0L
 Mys/M4+OKSm1FuQw1vzzYUf2TSLo5QIlnHTOJFTCSfsa/sKtAdK1mGFq/EP9nMtXfFbkQpHtH2l
 Vb6jC3ya60taZFgx7qL3Yg//MFz+mbCvXg9g+7J5xF/fau8dN3RF38mJleBUPtUKSViGDuwCCLR
 ZiHVh/Pop86iCoXm4OevpyOxlj4c4phw0qW0FrwTxUftqHcTXCx/1WpPABgCOXHMYaUN2BcGZ8n
 nABrGBbgoS8836OmGpvXwcCXcdgrUdP4aDDn4NaszxgcbrgyL5m2KVKETnGY29DjNJe9ZU5nh1t
 CLGzAkLyhCSTEw9OOYg==
X-Proofpoint-ORIG-GUID: 6AEaxbREndl_aW6HntV6Z5u4Vh6MHfmB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX+UfmTg+ftffK
 9a8Z/X3XmHyg5QojflcV7oq/EIeL/64T5O9WWgDkdMId4LlTwOJ4QPr/QYp07pL7TfhWBkAUSji
 GEfvYVhR0the715liQ8JlOjBMCiZqcU=
X-Proofpoint-GUID: 6AEaxbREndl_aW6HntV6Z5u4Vh6MHfmB
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22957e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XEkVfR-ND3jqPmIZuskA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:30 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> Monaco is a Qualcomm SoC family with two variants: the Embedded variant,
>> where platform resources such as clocks, regulators and interconnects are
>> managed by the operating system, and the GearVM variant, where they are
>> managed by a VM acting as SCMI server. The current monaco.dtsi covers the
>> Embedded variant only.
>>
>> Introduce monaco-embedded.dtsi as a placeholder and switch the existing
>> Monaco boards to it. Later changes will move the Embedded variant settings
>> into it, so that monaco.dtsi can be shared with the GearVM variant.
>>
>> No functional change.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 2 +-
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi  | 6 ++++++
>>  arch/arm64/boot/dts/qcom/monaco-evk.dts        | 2 +-
>>  arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 2 +-
>>  arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 2 +-
>>  5 files changed, 10 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> index 395489c65242..e138b592114f 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> @@ -10,7 +10,7 @@
>>  #include <dt-bindings/sound/qcom,q6afe.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  
>> -#include "monaco.dtsi"
>> +#include "monaco-embedded.dtsi"
>>  #include "monaco-pmics.dtsi"
>>  
>>  / {
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
>> new file mode 100644
>> index 000000000000..c2bb55cb9583
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
>> @@ -0,0 +1,6 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include "monaco.dtsi"
> 
> This is a pointless include
> 
> 
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> index 539c9c80a808..6906b13213af 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> @@ -10,7 +10,7 @@
>>  #include <dt-bindings/sound/qcom,q6afe.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  
>> -#include "monaco.dtsi"
>> +#include "monaco-embedded.dtsi"
> 
> And this is a pointless rename.
> 
Agreed, on its own this commit changes nothing. In v2 I will fold it
into the first commit that moves content into monaco-embedded.dtsi.

The goal of the split is that monaco.dtsi keeps what QCS8300 and
SA7255P share, and monaco-embedded.dtsi takes what Linux manages only
on QCS8300, so that the SA7255P DT can include monaco.dtsi. The same
split was applied for SA8775P/SA8255P with lemans-embedded.dtsi which I
used as a reference.

If you prefer a different structure for QCS8300, please let me know.

Thanks,
Ninad
> 
> Best regards,
> Krzysztof

