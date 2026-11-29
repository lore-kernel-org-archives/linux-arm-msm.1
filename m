Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961509;
	b=pqqRP6v21omcT9ODTiWKd6lwaaOcQ8AQGluvGRqs1VMH9cS/9NPzJB4ntRgTRpNiXles
	 V/yxCUOrJrCXld8iotfg1gPYu5UCPLjNJeIyLw+afKjRTyRPAaoYzJe7e7R4Vfx8QAJWI
	 GCtPP3IXwgK5SM9Z9BYkmgxFOfVmyStfiQkMg+5Djp//gsiARjntRXUS1t6h+WEATS964
	 nMsFOMtjFh1bj7NM4O+iHEIQAUk/1R38y/yXjGx6/LxaornZS/0gL/f0UtWopWmvUXF4s
	 ma/qV3WvEna/YDMzkWENwu0NHSpg/7kEiR8K6nRpMcNPyIU6i0/ZzFObOhD9RYAWKXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
	b=My3/4YV8yciOrW3S/Yg7ir85lU2K5K4embzIq4Q/mVqLy/WUgvI+RuNjYQp4AAhVQ972
	 uMAOv6JaYIhprTylSywPG5BABfr9NBeIWN3Thg+sMZ6wMs2tHpePne13EjizUMZkdVxwr
	 LpJNjJ30VjN+XKYyP+MQ2vooHfHa4tk7FLdoCuYCkG3qWZSFUrjfUvHCa1iPSvXvLdcRs
	 MR/hZCe2aY2RLdpGgmD5eGClPJPPt20j9MMwrCLhdgMpchWoBj/qEyv1aXHMGZ3fRqibe
	 Z0y9BFuw2h28/pRDaN/0/iFaG+JmvB4og0fs4oM/1nvcqnuNYbDAUIoH8uTmakU/NrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ipuJaTnf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZKOPz4c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36060606A32D
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36060606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ipuJaTnf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZKOPz4c
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALIEV1674964
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=; b=ipuJaTnficII7u1i
	bE8S6SvKQxwlnHprH0SG/ogIblvl905n3X4OV5SvguBv1pVGu5mfhUWDGS5YqePZ
	CeV7Vvd2wGOWvsl8MEVllLIXpkcPyIR7GllZzQ0f4Rnx41FSshl+vmkhGiq4zPRa
	ChYzCWUGttK19tayMvUQcuRNOL+ssG523jm+HgvB+NiytHuUwKZQSpKiPTLUp2Mv
	XIW371ZXqH0Di0YRFNAy/uudV3kwN8X7GLADkQZQkoIk815ydU5mdD3M7c0S19QX
	hmJsDfJYQ5t1h/Ny1WlNwsDG5KKALRiMVjRs36k84QQdp36kyn7nuLuYItde95jd
	KSPUnw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7manudt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:11:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso14881418eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 06:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961506; x=1796566306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
        b=HZKOPz4cP2Z8jY0KAhsvzm93P6rj1VOJ33O2b8rhfOTa9QZXP7xyPhBFxfi9P1y8sA
         rYgQ27ywKW07p3lmdCCuCkfVai3NKFVlQ9LITDOyg3FyV+afDJt6QT/h1Kfgi3DWuM4s
         UofkTYf1PAa3nwHuDKQ6MkGO8a9IkztlgUW3a3m/BzYl4PUnSr9cHO6uWs9x7Ue/4jCq
         yD8DfGu6mFHfvR6p36qgn56h/5k86HuyaVAwb07wZ5eZUs9f4+c/2vftzn1jv5OfwxYu
         eBQ7bOnrIvo4EV2JS60+Y6tweyOJHLBY6PPcKby/1X/V8St8uzZhmf/YtT9pI9e2qAPw
         zW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961506; x=1796566306;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
        b=Hl3KQrCX7S1YvE97ZENMgFw//xplC1VnfChtgo0uQYGTSZgRzyrhEScDuy4SPaMWRz
         Lkr2gZamRCzXmCh8AzoqSp/AO9NZscd3ck2w/FJumAt6y62/lKh713q3Ir9fHbmt92f/
         uq1bAohXzGph2D7HDNY3sN7f9zB9l1/wWLYwvbjqeMhulKGVMnZl7eifKeui1q2yjfjb
         nS8oRbI+VPdzao95rnET8inql26rPdTgnHf+o7NuZC0BUdlQWZVyPsDaMHxUuBz8K6sO
         WFGi6a6sZbklDueHjlrm58ts1YE7KCZUjtZIsaSni8N8mH00pedJpptl0b/aoI0y2sql
         s9Ng==
X-Forwarded-Encrypted: i=1; AL+hErGDCMK89yriQPCMI1CHBBwhhrH9JpRJRGYS9w/jG9tH/jGPYgQHGF6B8ZVjV4qPnNKh10Qc8Rc+xmNwpXXX@vger.kernel.org
X-Gm-Message-State: APuU4Z9DEnu2cn3QxZCesXyLn+3huqwTeqIduhDHeGe49xUYTxPHO/Hx
	h2VLK3l7LGbQshYf9faa9ORVvprKtWr37rl3CwBeRwRuwmpFDMiAbR2d9q2DQMRQEMC3Zf2IMX8
	cdz/0U5HxizRpcXzXLG8EfJcwj7pQAPOztTyZWH8bzQi2EDKh2YAvt+OFWHxV7bbhI7Iq
X-Gm-Gg: AZFdTZdVtSuUm6YhOQofjRC/DqmHvyX/XyppfDKy6m36iyBk4WxV4ElqbsT0NY4f5Jh
	Fo34N4Hf3PEMiHTGK5xvpRJivSvQgZGf4zh0ePEjAQ/nELjO5AnwZsidYiiu0kJDKwG0HNeWiKI
	mc5H31dbzq9io+ILWsrLTWH1PzMTi9T3oQI6q3fLuOsEw3GpmLyZfvwJ78HBn7VO9ksg9zn1kCr
	24sTFK/g4r2OHF7Vp6LhcnOY9kgiYfRZhKMDolZEyppojFJFXBdPOzqSjonFut6LDW4QMAgNQr0
	kwC9KCHtJM+QDmNTpIs2tOZI1rf/3nIST8kFWonxgaNs3NAXKchSb7PlTsT7clcRGFkz7X5J9mR
	WMqUdctsifFsMw7Z0U4iUl1Wyk8QSEYxLWIGIqnB8UPkffOZxwfhNBq2kpibN5HM0fqLw72omdn
	G0dyukDsCQ
X-Received: by 2002:a05:7022:1708:b0:1b2:3742:828e with SMTP id a92af1059eb24-1b5567b21c1mr27335943c88.3.1795961506072;
        Sun, 29 Nov 2026 06:11:46 -0800 (PST)
X-Received: by 2002:a05:7022:1708:b0:1b2:3742:828e with SMTP id a92af1059eb24-1b5567b21c1mr27335893c88.3.1795961505286;
        Sun, 29 Nov 2026 06:11:45 -0800 (PST)
Received: from [192.168.1.102] ([157.48.135.242])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm86111070c88.5.2026.11.29.06.11.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:11:44 -0800 (PST)
Message-ID: <e55c49d8-3de9-459c-a774-3aefbcbdd4ee@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:41:35 +0530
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
Subject: Re: [PATCH v2 1/7] dt-bindings: iio: adc: Add "qcom,adc5-gen4"
 property for ADC channels
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>
References: <20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com>
 <20261120-pmic5_gen4_adc-v2-1-94d0e1fd6847@oss.qualcomm.com>
 <20261121202713.15008e5c@jic23-hlaptop>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261121202713.15008e5c@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LRVplp4Yor5vEziqE6TR2wvkofjbw9sK
X-Proofpoint-GUID: LRVplp4Yor5vEziqE6TR2wvkofjbw9sK
X-Authority-Analysis: v=2.4 cv=Qc/zLcbv c=1 sm=1 tr=0 ts=6b0c32a3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=nc1psVOndk8T/X+6wm4l9g==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=SQlus4bTuwTGnp4YfWIA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX0dg7BqityOdn
 m/mxUBHExDuHKKcOSs9KSXu645UpJqQGAQPs35+sAT6M0MR2OGUUIKYLtqqsu3QVHhfurNKqaLC
 xUacATslBRhXXl5mrQMzB4yvVO9CecPBr/yF6sgH60QdktNUqa2gv492NxBG+hECuwRvvx4GsBj
 3SUyEHBgsFpdmLALhNWvJAYUyPJ0JaNe6u7ZDIZhEA54RWil8Ry+fpPdU+drxVJtZfypkKM/cAu
 3CtsQmDaxAwRfo+dzZ471efa3ySEcYh2iJrGYdvir+ZF2+M2zKMoI8FnC9snT5zPppv8cmfltI+
 tISxpCC7tozaNm1OezL2CN89EO+AyKISQyQ3HaW4lkaGn+LIbSw7yWfCItPNesVXVIKaRKkzF2w
 FwmW/EoHc12uxyYELUGubQvrASLYoMg2wVCGL2Gj5aIV9D/BSri673i3hoceX/dQ/zWuCbUZWV9
 aid+ZBF+KnfkwmIsI9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX6SifSkO8wvqk
 /QbmJo+n9+bc2D6wcMdDKBZ10+nouDdJlxOTZamHXSjBsOy9lw4XxPqEO2dPh4dGLmZYIIg0nFD
 0xf8FXp4b2SL9vFyycG872oK2Jayevw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290056

Hi Jonathan,

On 11/22/2026 1:57 AM, Jonathan Cameron wrote:
> On Fri, 20 Nov 2026 14:49:41 +0530
> Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:
> 
>> PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made for
>> improved performance, mostly at the hardware level. The main differences
>> are increased ratiometric conversion resolution (from 14 bits to 16 bits)
>> and increased bit field width for PMIC SID (to allow communication with an
>> increased number of PMICs, supported on latest SoCs).
>>
>> In the Gen3 ADC topology, the ADC peripheral on the master PMIC
>> communicates with ADCs on other PMICs. It is possible that some of these
>> other PMICs have ADCs of a different generation and may need to be handled
>> differently (for example, on SM8750, PMK8550 is the master PMIC with Gen3
>> ADC peripheral and it communicates with PMIH0108, which has Gen4 ADC).
>> Add the "qcom,adc5-gen4" ADC channel property to indicate that a channel
>> is of type Gen4 ADC.
>>
>> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Hi Jishnu,
> 
> 
> Minor thing.  Other than one long line, this binding currently keeps to 80
> chars. Hence the new stuff here looks a little out of place.
> 

Yes, I'll fix the line lengths to 80 chars in the next version.

> One small additional comment below.
>> ---
>>  .../devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml          | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> index 149f4af8f4b8..065b82c41e86 100644
>> --- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> +++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> @@ -83,6 +83,14 @@ patternProperties:
>>            This property indicates ADC_TM monitoring is done on this channel.
>>          type: boolean
>>  
>> +      qcom,adc5-gen4:
>> +        description:
>> +          Indicates channel is of type ADC5 Gen4. This may be needed in cases where the
> 
> The 'may' seems confusing as implies there is an alternative.
> 
> "This is needed in cases where the..." or
> "This is needed when the..."
> 
>> +          master PMIC has an ADC peripheral of type Gen3, but some of the other PMICs it
> Is it too loose to refer to a "GEN3 ADC peripheral" ?
> I'm just thinking the text would read better that way.

I'll make both these changes in the next version, and similar changes for
the other documentation patch too as you said there.

Thanks,
Jishnu

> 
>> +          communicates with have ADC peripherals of type Gen4, so channels of those PMICs
>> +          need to be marked as Gen4 to ensure their conversions are handled correctly.
>> +        type: boolean
>> +
>>  required:
>>    - compatible
>>    - reg
>>
> 

