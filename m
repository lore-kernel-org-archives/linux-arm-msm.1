Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920384;
	b=m/C1FkC65OjEgKoNncm9kbw5CoWmKZsflKIoOTNUZk5eBdNGjiJqxc6epRzVp899bPO+
	 dHkcHieZHtWqco7WwDbrKwEx6+Rter7Q0V1NMokjPg62hObSON/afVztLw5WEjpsxe+2U
	 j6i2+5yJyoLtq8CLCUyzouF+KmDD2snghyBwo2AfLf9qoNWVnBRX1wDPmXzE8Nepba+VL
	 N4nIbsWNSTr3P1kaLS4VDaytnwb8S7CkIFPnaKkME1D0GBxa8x/bOrQdqbOli6RYHRFuZ
	 lHJhJTUVSoHdXtWgUR6ayK41e4m+sjBNK1eOdly60TJ2KanGO2sTkIjIsbEn/0R9aVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
	b=5U0Np6/5LqU0T/pSQhiol6JqpC1T1zcRCflWYJwZ8PkQmhMaG7Kbd2XTDbcGhwdj7cat
	 amAIfXxKtYGGuHJZ7fOM6vaHvT718kZHVIUyeR40paV1u4CBWz39RxU41sDNZS8+IplCt
	 ImJBYbvbrLJfhsro7dPQaYqzbFU0KznyzmpWYB2Cllyx2aI60+PuIjU1mZuP+d7zQxk3G
	 fzFq2cTipjzSkVQr8JOLUPsvYY3mTY5ilQPZjcM3bwH7wGBFDj/GfO7BvMDg/6LfP2+gz
	 ca2Uv5a6dgukTW7xOp2B/L5kvttHwOB3JAV+uik/mFPS4ILpRVfZgpgnxK0lvCaJQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41A7606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41A7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWegn3227694
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:33:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=; b=dxCHCpS5D1MjeV5y
	Y6hOS1xJ+jkiqSRYCNY+OA9b2ZhyxROygXpctW0JZ8F185i8ApANXjJE2oiVTZF+
	wAfa7lrAKGnr25/xe0/UnAH8QWxSrQcY0Tzy7gIOpyrfNQN5JW/FI9XqKasb2nA/
	091bvDYZqWsxHIlX9Am4uZhm5z0t7j1+FFNBP8411tgggWdaEOYqVQoFbJbR3pOf
	JeMa3vVY6fr/YEBVGqhA3gCGYGwb83hdJa2nwdCd4gT7S9NF7DL3AUl/lDmtjfF/
	chPUjqz9k8azqvlz2/JzUxG/KJ/xXofhY6tNabdFDmLfqsjcCjE4wxX7T81jG6Qx
	NSMJyg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg8qp9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:33:02 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f046eaec83so138729e0c.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920382; x=1797525182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=I22rPNPybQgamJh2mKXNXujGGnPXpThuSAo1WrGio4FT7dQcCGPQOix9NfxTAljYIa
         luqqPpkvbOf5JvGb8b+CuwrYripdkrvVJ6C7X3iJf0k1ZIr2c9tgKqffc6NvvH8+P6lV
         JleZsi17IPBJPMNhlUkc/fa3CCOP5aRhh9+qThgKOTvtpFnqRe29TpFAvNmL2HBTqg6R
         bRSdaXJeHwj3YvmWPkhT0kr0LGApVXg8sSe7KP5Kupqo5FnBJ5wePiBSp4dlHcUidT3s
         U7K+cyEzNLWCkwL14S6cowLBHgV16y2yaPGIqwIS6C7v9YqMIa3OdiQZegsqtn4OYNnE
         U13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920382; x=1797525182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=ST791JzboZD5MAD9iFOi9Clo1jPewld4TRe1grht7WFgg7QCRSi+kM5Oxr391x/sNL
         KRaAWWCgVsqLNt2Chpih+ury7zUw6s+3FY2TECQ5fjltH7Bduet1hv2qAErgsIyWh8hC
         /cM4UAZZwkUvSHgw/f7XljebPN6efBucqNpOewdywXtMCaGsG2kMj73x1R3JwBh5F+9m
         9/gI1ynU7SvB3rkFiFBgDHUG0KX3+0GSRlutASfP8J6gc8mq9PVI6lCs6ZfqoKQqCjYJ
         /9uZxOLfA/lRYSmAxyDxCTLcygzYmZuuFgUiHIpvKQ7fsGYQoWIzjOPane+heCjtomFI
         AvKQ==
X-Forwarded-Encrypted: i=1; AL+hErH/cGaYkGlp9UvxTYK0zkEBDosCq8+uPV5umx//iGHY98vSIseLDj7jvAKbrv/m7YV9l3K/yi4QlxTfzxIU@vger.kernel.org
X-Gm-Message-State: AB4q+uF/otA96/LskxPGhDqThwtCOR07rbdFl+aDtMX7w5mXclO6AKR9
	+d9Nsg/10uwYE9ynUPNvy5tX01FQ4FjMXnzGJsmT3ol6LJldFQ5Ci9nfxrhFT74ULW2rA9qQk6h
	ZVL1F1vKnuNgwKxdFN8xuwxhgwzarqe/L66QOOZGVcPWd9YLB0iK7F3ZoSAGescjAWHq7
X-Gm-Gg: AZFdTZcO9i1nb6JL+eCE+DjHs5aXeR0ga1RERUXPMMDtRn8XW283xan1Ytj1PBYUTSv
	CaRKOHHXb9sGbAIX2wQqmr+ahRWhlBu1MKMfvPG2hmTMFXAPtSubN2sI7lHcbcGzYJObkqtOpxi
	/aAEnpZQTyoY2SdythYJWKfdXmBVH4zYvk4vSOqSqwB+q9yXsJzItGWDSUcW5nEv/+maKIMsqLt
	STlDBlR74nqlFaHoqx7kKcAd9kr3ENQe8AVRBi9Ys6NT/vokrr6GptNtrb/QT/dQO/ehMrgnZer
	E17KcvjES2iNHx3gMktpEuvSnmVlVL3t7PqG9L6fxpOoP+tNs7pXE9N9CFaaCYiW6KHz6S3EBVf
	FWnkcQhOjQsi2nlwAP1viD+LreNml40Pl55Ey+mn4uX1uI3K8l6hnHRybDjLyri8w2Lf2YxI=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770105137.0.1796920381796;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770041137.0.1796920381038;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm5674a12.15.2026.12.10.08.32.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:32:59 -0800 (PST)
Message-ID: <5c997b78-d50a-4452-856c-ec232f2a9d92@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:32:56 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
 <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
 <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
 <cddfdf41-0590-48d6-b424-6e978b03e6da@oss.qualcomm.com>
 <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXzjleho63fWSV
 9lTHbqluizeaDMtPd2pLGfsBSiWLjgd9CBJs+4IJjgehUyhPMLa3e7uo8VbhFaGZn+cqOjsPr/9
 FiBsBQoujZtReDbTXiPCfg1Bicmwf1gI2jz5cgKInb/Z9gtXYWOaRhKw/oJFvNwRWULurmQ17MO
 RCdmu0mNG0K7uhLKkvEr84kEJ7HPUCq+l053tKW6DMx+rpOXs8oTLiI5KlB+rX08j36F3swWAzm
 pMnHSnXrCQmFBUZ49kpzuisBPKOH2N3/yb6ZlM12PbNBRr3WU5rrtssLs7Xd9r7G7JoV0xJYjwN
 dmcXdAz6OLSIkEUwJJK6jlmW40Sj06IMjBXvq7l2Yb8MMYbjYHvK51np+xwBqTOGjza3vv82GaG
 ZFBRr8E9R326XnKHW2lM98L+5tVhOnelHplPO17KINrLkuG9jjcWvj3MdAcVWEq5p0lmKaa4KXv
 UE9Nl3MhvogTvRB/uSQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ad43e cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=A79u8XSGfmBFf3qZagAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: 9ICvX42VqV23mp9jfCanejE38gnBhcgc
X-Proofpoint-GUID: 9ICvX42VqV23mp9jfCanejE38gnBhcgc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX63vuc1YFQwgP
 czzEBj/Dm+4C4M6OEESMLiW0uHcd5UdHMlq0C8My+Ds6U92NedbYxPTj4PfK16Xeik5hvRpem3z
 b0hJh5XhwT1cquMaBMjLMpaReCdkSL4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:07 PM, David Heidelberg wrote:
> On 10/12/2026 16:37, Konrad Dybcio wrote:
>> On 12/9/26 10:53 PM, David Heidelberg wrote:
>>> On 09/12/2026 15:13, Konrad Dybcio wrote:
>>>> On 11/25/26 8:38 PM, David Heidelberg wrote:
>>>>> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>>>>>> On 17/09/2026 12:25, David Heidelberg wrote:
>>>>
>>>> [...]
>>>>
>>>>> The change would be such as:
>>>>>
>>>>>          - description: Xiaomi Mi 8 family
>>>>>            items:
>>>>>              - enum:
>>>>>                  - xiaomi,dipper
>>>>>                  - xiaomi,equuleus
>>>>>                  - xiaomi,ursa
>>>>> -          - const: xiaomi,dipper-common
>>>>> +          - const: xiaomi,mi8-family
>>>>>              - const: qcom,sdm845
>>>>>
>>>>>
>>>>> The files like (because the dipper doesn't imply shared base):
>>>>>
>>>>> -#include "sdm845-xiaomi-dipper-common.dtsi"
>>>>> +#include "sdm845-xiaomi-mi8-common.dtsi"
>>>>>
>>>>> firmwares would be:
>>>>>
>>>>> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
>>>>> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
>>>>>
>>>>> but for specific devices inside dipper/equuleus/ursa.
>>>>>
>>>>> Would be that reasonable from your POV?
>>>>
>>>> Why do you need to show this lineage in the compatible string in
>>>> the first place?
>>>
>>> Heya,
>>>
>>> I would say for userspace, e.g. mostly the middle name (e.g. xiaomi,mi8-family) is here to relief userspace from listing 3 codenames for almost identical phones (maybe some fancy fine-tuning of haptics, firmwares interaction etc.)
>>
>> But one of them has a 3D IR camera, and others don't
>>
>> What if one of them has a different fancy-tune of haptics, firmware
>> interaction etc.?
> 
> Not saying impossible, it depends I guess. I'm fine with adding the middle compatible only when explicitly needed for something.
> 
>>
>> I think it's a pointless exercise to be frank
>>
>>> The facts:
>>> 1. all sdm845 using Android codenames (thus introduce one or two different doesn't make that much sense IMHO)
>>> 2. I would prefer product market names (thou maybe for new generations of devices? but only when it will be enforced for the majority of devices)
>>
>> I think codenames make more sense for the individual devices. As
>> stated above, I also think that the family codename is an
>> attractively-looking tech debt
>>
>> i.e. I would just expect:
>>
>> - enum:
>>      - xiaomi,dipper
>>      - xiaomi,equuleus
>>      - xiaomi,ursa
>> - const: qcom,sdm845
> 
> I'm fine with that.
> 
> So I would propose the main (shared) firmware folder would be Xiaomi/dipper in that case as usual? I guess people would expect it's going to be.

Might be. But do check if the MBNs are actually identical. If
some but not all match, you can create unique subdirs and add
symlinks to the binaries themselves

Konrad
