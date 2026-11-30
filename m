Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057903;
	b=cpjwgABjau2AgDo0/YGcF8eqWfmdlNwmKGiGppPS2ksUROlYbZvJCbkgQmVOlYzs3DB/
	 MnwXTxDugHrY0/3rRxdUJ/K3YqaLqXZdDlMY/EO7uifW0lP9DjCzR6XShnB8PRQ0vgrvo
	 2NMzPBPAwNJRGaPxbd+8E32JQLD8gqBKMUbI8gZhOO1or5OfVQucf8yFlmVQ1pqnnlYnB
	 bRrR268d4EQ1MgWd+HhB8k1KE+74h/6jPh6CSKWXf2um64olSUi2s2UUYvSk+N+Dh+GZs
	 z/tJKdcl6R+wQyHTfzTom50v1iqU+Gxlesg+nHp3/aaNymoFjK+b8BNRjYwcH95usUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=;
	b=26QcMBIwltV95uQHwM2rIAx40dAaK/WfZBXM3F94CNeXA56kTXbbVJExcD158z6eZ1hO
	 7rfCRdLZmNSPBUkBRIVLt/PTchibw9rmUrRa7749dewGycxTdxZS6MivJb+86y81WQUMK
	 9u/SdALul4Q6AKHrAaQDGBJAn6l0snz5/I52hVrrnT782fMVI7zG9umfUvFH6+Bge+a3p
	 eo/fJbUuQCo7Zms7ggTVVUo61vRMiBR9z5a3HmwyzriPWe5gZhTEGDh2ZNnFqYyYtMRnf
	 WSSbrsuoocYvVA+ytPtYWi1Iuw6ryJ7vbW1RJBFHD0+T33p6x9ZYG5T4EgVHWb6YZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Bt+qv/94";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZC3qZ2e4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F11606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bt+qv/94;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZC3qZ2e4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkES82837472
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:58:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=; b=Bt+qv/94TMDHIh2e
	lCLkOMoXsSX6fz+UICVgqvlPkncbGowpVtCnu5RcXjH0PgkyRt9W4AVWUm4/l459
	4Vm9o+LnmAOGeJ54QuB9FHWxHS1N5CQduJrffROFeoazzhmPgkbvRmx6MJ7YUgBF
	pGplQ+PC4IYQXXhobpgIJvgnsjTUEI17vdCVPFIhqFcykUPKvSJsMrxUdKeOkZfp
	XsqhoC8UJRRJRD3g4xP+MBXkbMRuUKuQNpDCZM1iY45/u62iXOulH73UbFbluV5O
	f97NQxQFiyKXkqYR20hLHimM4Ah/PIMQhtH/XywZfD+VRGdSYIZWcRa1+EvbhPxs
	D6yp5w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477jee1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:58:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so10286178eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057900; x=1796662700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=;
        b=ZC3qZ2e442UrQpoKUaYjsRDWCH4d0n5bL/VVc8kOU0Ntn1hyaoZpgWkZeZYI1INZdC
         5aM5ryiojjfyzcqNm7dEqWXzSNxeK3KUr1M2nsIKDJUMQMpqCwtKXbYt2i+IvwTJNq37
         O8VD0vMmS9QspznvmImfUOp40FsHOLu4iChybZ9+5M8kYGmO/hE6mWF2QnS6VRY7dqrt
         vYFUdnd2PwTezdf7d4MI+mIJFxCbA+EgaM6PCswOpxY8DZ415Fv/oESBdWpFjQDQOzvl
         kfPRNnKjZub74bFeRjM6Iu/FgPyZ9hkRy9bQxthTzOWjWcuLs+SGJ82UVpaei9hQMswA
         S5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057900; x=1796662700;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=;
        b=SoQ3ULfVA+jm4k2U+Ld72aImqS9hR8elwyBEShyWlo2+6cfR83L76XTtj2aMdf/Nsy
         Kk8imlWzQr8m1OU0Z7yp/X93AWtTyqB32acN6i0gwy5sH7VCTh5nTS9azk/IWldCkk/D
         9yh8ePj6S+85p9+v1Y1zarAsfjmy8KT13gb1XcNwjTk2SMpyGL45x8mlVJ6TGO95Bu6t
         03YOoAtuIFO99zv99Vp2eKqJrZt2H+YRcTkqCHRyqfISGIhu5ke6FNQJ2YbjAA7L9syG
         J9ca6XdF7e8qx7U9ZHGxlmA/7RyRnnQ65DkhqjNNzIJ8jlvzLhSFXgDFjmp5PXafD+cj
         RTQQ==
X-Forwarded-Encrypted: i=1; AL+hErFIvUEtlz323t1mwgkBghLwjYd5Ylr0NTlxBZok+3pGMXjCGZ18C9y2U+hi399X/+ox+PT/eaIQtAR7NzKY@vger.kernel.org
X-Gm-Message-State: APuU4Z/FGxteB7BxUvWEo5wQ2i8+6ceS00NJ/RoS3d+3Mh6EnVAMfDRz
	XfSfmQfkCq8Um2LR77vcd8xZfX/SOVwDhRvTM8hoad72Vjq4yEPN5f7XxUGjBFyDuN4LDEniVh8
	qsQmYzSVXaYoGK9Md6U+O+f5Qzysb41bab9INj5eBmP6rPZMqYAvaocIbP1Y7nZQHBozd
X-Gm-Gg: AZFdTZexAfgbOgr/BX3JjOV84Vugu1GMnlkP+801l99DwUdvinxktU5dY4iYLrlhlAL
	C2MA1ghei+ONj6oTamGdLGOxwIe1A8lxdiyXRGoz7JsdV5XZll8UmXGiyNpHkjlnJaqPNv52wWQ
	ORSxk8wNrV5ap1i7jWZXhy9eqsqLHr2Fsg/rGSRLXxODSyjFLRbSihGJXoWt2RKw+XLevyeXy91
	qkX0zm82t/Bt+8rExcWeIBGMfAqyARIWm1Ikjdv3sPj5fVnMwn7ubkvVyClGR6QKMjT1KKuO8HH
	Z8LwHWgiI5LXHDaa5AWr0sIUEXB9rcExPZBWO/TtRBSVN4NDjCnpbIXzocHY59FJuMyW3UVWFg0
	Fcth3wTiB7eTgvlLp2/1VlKiFpIEB3XDqZ03hbAUuiNKVIrxoMB8uaaHfeoCCeAruNJoao3UkWJ
	iCW70=
X-Received: by 2002:a05:693c:8947:20b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-3869ef28fe2mr25319664eec.0.1796057900006;
        Mon, 30 Nov 2026 08:58:20 -0800 (PST)
X-Received: by 2002:a05:693c:8947:20b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-3869ef28fe2mr25319622eec.0.1796057899240;
        Mon, 30 Nov 2026 08:58:19 -0800 (PST)
Received: from [192.168.1.9] ([106.222.229.100])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm88597121eec.19.2026.11.30.08.58.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:58:18 -0800 (PST)
Message-ID: <dcc204e8-898a-42cd-b2cb-f0702171def9@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:28:09 +0530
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
Subject: Re: [PATCH v3 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
References: <20261113-thermal_bin-v3-0-878df6eef8bc@oss.qualcomm.com>
 <20261113-thermal_bin-v3-1-878df6eef8bc@oss.qualcomm.com>
 <20261118205056.GA839455-robh@kernel.org>
 <eb44a4e1-fa9e-466d-9e97-f87f365ce44f@oss.qualcomm.com>
 <8d6f9b42-a7cb-4403-9718-e7752324b048@oss.qualcomm.com>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <8d6f9b42-a7cb-4403-9718-e7752324b048@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: rnUKxniWC1L4BEBkTWrEZYk03yGbQCOC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX5nLM9uBch104
 oeImu98zQ35Ee6gHMWTmRgi1wd/W11TEySz5pwO1CUxCrqW0GtGQxvdSWs1hS4LFPs0yj407uZM
 GQwnLsEocTSJxbwsr7lO7MkZmoq+IAo=
X-Proofpoint-GUID: rnUKxniWC1L4BEBkTWrEZYk03yGbQCOC
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0dab2d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=3wEmEGQDlUa/GQSy6TfBNg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=BMCTAA__F29u2XsngHwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXwEQ/RDeRX/jE
 GVKTOU6EL6SbIdW2mLt4ysWun5Q52rgSomrRXWID70kvZXuQzveiAFrtoSRjUV0l61gPes0IZxz
 X8X1gRD6L17edmULpico7MCq5LV77BBZMg29lwMIfw/Pd687TLybg5gfG7o09XqcWLP/KjVy1/H
 9zTsJPulYMeS5ddyGeEG+ARhhsrupvg1VYTfNhADW2Y1mR5ZMuvaKmWyOBdRow98FsW0tGs1NW9
 uWThHx24UwJ0t2cry5nrs3RgHAHJ29J9CLyD7KhVxtx8Si6YSs3G0gepNXCU5YpQ0xZocxWzTz8
 hWATUTJry77bz8jpmqz/fhmxR7aBaJgPO7G8mSv34tjy/4GgRRUV6MZCrbYUlfRnl66dYzwLGAA
 JHJk7Rz+JPCnOfnk3KZpXH4w1yylJrwj4slxT6S0FLwFix6vPJ6ZgDXnsCfWrYv4dDm0f8cyETa
 W5ATD4v9qa1tcT9b1fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067



On 11/27/2026 2:55 PM, Daniel Lezcano wrote:
> On 11/20/26 07:47, Gaurav Kohli wrote:
>>
>>
>> On 11/19/2026 2:20 AM, Rob Herring wrote:
>>> On Fri, Nov 13, 2026 at 02:13:44PM +0530, Gaurav Kohli wrote:
>>>> From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
>>>>
>>>> Differences in SoC packaging can be used to provide multiple SoC 
>>>> SKUs at
>>>> different thermal and performance characteristics. The underlying SoC
>>>> remains the same except for how much heat the packaging can dissipate,
>>>> thereby influencing the critical trip point at which an SoC SKU 
>>>> needs to
>>>> be throttled. This SKU-specific data is typically burned into fuses
>>>> during manufacturing and can be read back at runtime.
>>>>
>>>> Add two optional trip-point properties to describe this:
>>>>
>>>>    - 'temperature-bin': an array of per-bin trip temperatures, used
>>>>      instead of 'temperature' when the trip depends on the hardware
>>>>      revision encoded in fuses.
>>>>
>>>>    - 'thermal-hw-bin': one or more bitmask groups describing the 
>>>> hardware
>>>>      revisions for which a trip point is valid, modeled on the
>>>>      'opp-supported-hw' property of the OPP framework.
>>>>
>>>> Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
>>>> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
>>>> ---
>>>>   .../devicetree/bindings/thermal/thermal-zones.yaml | 60 ++++++++++ 
>>>> + ++++++++++-
>>>>   1 file changed, 59 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/Documentation/devicetree/bindings/thermal/thermal- 
>>>> zones.yaml b/Documentation/devicetree/bindings/thermal/thermal- 
>>>> zones.yaml
>>>> index 999ad40a20d5..cb9a8c96d053 100644
>>>> --- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
>>>> +++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
>>>> @@ -152,6 +152,58 @@ patternProperties:
>>>>                   situation where the trip gets constantly triggered 
>>>> soon after
>>>>                   cooling action is removed.
>>>> +            temperature-bin:
>>>
>>> Use the standard unit suffix.
>>
>> Sorry, my previous reply was sent only to linux-arm-msm by mistake. 
>> Resending to the full list.
>>
>> Thanks Rob for the review.
>>
>> Would temperature-bin-millicelsius work for the unit-suffixed name?
> 
> +1 that's the suffix used in the other documentations
> 

thanks for the reply, will send v4 with this.

>> I’ll also add minItems: 2 and maxItems: 32 in the next revision.
>>
>>>
>>>> +              $ref: /schemas/types.yaml#/definitions/int32-array
>>>> +              items:
>>>> +                minimum: -273000
>>>> +                maximum: 200000
>>>
>>> minItems: 2
>>> maxItems: 32 ?
>>
> 

