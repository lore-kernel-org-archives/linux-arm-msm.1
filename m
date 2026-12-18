Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578361;
	b=RvdCbwjqdid2XWIs7bJp/PqR0S9KV02vSQi3hxqm+n5Q5SGFzhb+UcMxWQv+Rb5qhQVr
	 ib5zKJ2oGxjX5a3pehTctOr6V0DdcAuCBjA4XbQRzl8PTLrFLGcSpU6/ETryjFuXs7wcy
	 DmKkxSFMnIN8+AeE0BEaFAh93HVEiUz2Gv2gOVm7qmv5BVOwwvuoZvaj37EjXdsnYRPCg
	 5JLi4WbMZ2TM/lWUHyRTVHlFhW6eIGWT36spXdywc2C8AmxFld7bsVvB0IJz63qROGvj4
	 F5uJRN2JJYa8Z2baPEG4/0+SF5NwrwPWPrGF1/goBQCk24Zp0RejHlLvf3HaHqdcnvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=;
	b=Mw2Em4atoV531BJJHirAnyFSlJgO6gRIrDbh2cffuwxu9ziQSFZo+I3sDgi/pCB2RQ2L
	 5vfZVm6pMr3Cbup3K1c9dWRj6fuMZ2DWKCyG3X5on/dYLctC1PTqnL5YGLuMZ1mduY2dl
	 kZ5Ah1n6d0kEOi7EtvLT2nZ/8Anm0L29VbfdeY9/q/46sxO4Cw3EpafYDKJccoQbm49VM
	 dZRlLEy9dQfOx/FhsGu17d0fbWKmi+JA5trhq5DdV1IhuSmffU/wr8n4Db+8oCqQqfdfw
	 fQlhlIUgpOkAmWsrNXtsH+qJ9+Z4GWH/rYV6NYCGBpjg2cmvstkc1SsMMXXVXrh/iwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wrh4utsH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWNe+yC0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF884606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF884606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wrh4utsH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWNe+yC0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bl9S4144762
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=; b=Wrh4utsHeg/iKtep
	h0MaTc4g4tQKUUw05qvRUGCfINM1F7S0l/PR1LL8jvcl3C7CgMTMmpQjR6R/XJQg
	B5gIlMblR7CXvwGH++x7DNGlUIsyS29WGk8gfrF75+hUjVxIVgzrmnW2o/aDtNEp
	u4C/1j+9iIlvKFmWp548MyY1tzRVzru5415ySUU1XyUj+OcdLDbftEOCSenpE5vE
	acmHxUy3wuyd+1JgxcVzMDelAJLhE5XhEcShZaappxRV6ssfdP6Pj8Lczd8IWJ1I
	g3jF9ZE+xKgW7Rp6OBvftuEztzjgVVwXM1yVHWi8xmcnJttQgyOukwJ3lsCiSL0v
	xfvrqw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hadk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:19:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so479738785a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 23:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797578358; x=1798183158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=;
        b=iWNe+yC0qaH1a2L9ZtjYVM8/aouwcaIFuJrN7MtQaaA2b/aGLVKBR8WJ8SHzjj99+A
         dZuZHA2NZURaPuHadPy9gjozd+EikfmAZBXqbT/rkZAtezl05TKdHQTP7u8mi/8BroUf
         cnzbrsDjkIxMxnruZz4G3Z3ACxdLlccD/RM03FnY3nSxlWAa65/8p1jALvsB3R6M4ee4
         ydcoG0KhBeUB3LWleeDbZFn+Mq8Ku5CD1vOtrj/SMJrCfYWf/vAz0HqabHRCJ7qVaych
         Eek3ESaVuW3QXBd6FLosr8djc7if8GAfb1b5EzzcgCiMuHGdzWuWJRgV1bKh8UAEMBWD
         lfmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578358; x=1798183158;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=;
        b=SjETcDHo6t9HPsfH81hpLCPaOD7S0WwzJQPQiOMRs5RPKB5y/mnUla3h3wsbIuQZg5
         8M1C3aKnkxIRgr8w47BNaOwo4Sfba4aviJvOrokJcN70Vt9gGj8/wRbuloGlaRcZObKs
         l3VleXXBPzplHVkzq7SJaESUPS4pH7idhEcPdT9lAUJ2pwHARFDDawMqijtNAuJiMs4t
         5NoVdIDgza9jgr1gYxTf2UYRQEB09834prKPfxXJTMUBJ0LmOQoIpXxxDWkhKwUxSRus
         mBiY9XY4/r1QvoRcRq3jjiKsdKX979iiQPKnkWNvAe0uskfnJKeRKWz+bGgEtqFCx+ip
         BRUQ==
X-Forwarded-Encrypted: i=1; AL+hErGD66PNjQ0g3k+i6evQI6HPHQO7ttGc6NMfCF3/cYtfTeJGfD8WpJ0iYGHffYgFZQLdT2tSqsR0C8PkKUV7@vger.kernel.org
X-Gm-Message-State: AB4q+uGuBO+1NuIwD1TqIpxcTiiAU+SWel2bbEKB4c8iFnWZakkwO7ki
	YfvQPnSI4FHSyPmAKF7d7+YNjQozX/C4AV5KUVtGTUj6X5ly5Me33R91mM6R+RfKp+H1qG955Tk
	9Fz8GB2tM3PrlBOhR+wdk+lyXaBY77rWZeb6vzyrIRC1lq5qAxyo7x8g5HnxKW7eePMY6
X-Gm-Gg: AZFdTZdjsv6vGU+CjF7eFM1utZuvGtN8+s37WI0pilapHEORdoON8LKve8d8fbb8KHQ
	lndJp5DJdI+m6JVh69+6IWUHXl5dr9Qs4s7x+GO2aPqFKZYkckVyLmHGAaP8A1+ln2Y+QLE8oAJ
	nbpWRO6Fc2y/HqQPF+L5Xda3bPKiTXWDldFQAKEWsQc4tm6OyZzcRIVg/UiL5xGlIi2UsVmG+Vi
	/DG2xvDBJi2251HwB3AwhFNBpO/2/2cH/qj7i+nbTsd8b4+lYB2W2r8XCqExuwEGub8zXGtReUY
	04odccGKuvLTA82+EcZnJNDM435S5JnCw3I9k//yEgj6rJHGeNnyphtES8WFGTliVsrljLOvWPj
	D8uDD7jR7bgBQn0L/9DSkOMecfDx4dbHKWpk3RSI3UZRvXd/9D6HkxIwZQm7Ue5jv7oXD9fPBdG
	CEkZEc42FQiDmnqLlhDT+h8wcA
X-Received: by 2002:a05:620a:3b14:b0:94c:9c7b:901 with SMTP id af79cd13be357-94f1346112amr530471685a.55.1797578357934;
        Thu, 17 Dec 2026 23:19:17 -0800 (PST)
X-Received: by 2002:a05:620a:3b14:b0:94c:9c7b:901 with SMTP id af79cd13be357-94f1346112amr530469285a.55.1797578357431;
        Thu, 17 Dec 2026 23:19:17 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm240140066b.25.2026.12.17.23.19.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:19:16 -0800 (PST)
Message-ID: <ed216fc7-bb4d-4424-abfc-2013c81e96a8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:19:15 +0200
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
Subject: Re: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
 <dafd1ddd-ae10-409f-adac-dd194ee01024@oss.qualcomm.com>
 <7f95b6c8-bab6-4e0f-b9ee-cf628ae6e774@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <7f95b6c8-bab6-4e0f-b9ee-cf628ae6e774@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX6CLo/2vmJI4Y
 I1hPjSm9dVHJ4DXyYlI90nSaVqPG8v4PWqji9uwMv4Dwz67FE9yi3EQFJFVrwTVf+B07OMybHbw
 YZjy+fP+6elgUfBwuXi2PFKkUT9xkOCx/oy7XcgwIQkAqDfgmjLG9Jk2zsDdglFKtFXho6fo5z2
 PZ69uSfcTA7yx+8nqb3DnTK0Mmq7JX2+TsT5AGFIxvIXV2Fl6v3cQxfB0r/W8gA2EY8A50Kx6b+
 zrkZ0RYzvXyUsaHMvFEU/Q2lKfTRj5BQ8jb/5mRWvbfcc8J9gV+Suf10NNQy8Lb+2VSpJmBy2C3
 4oJIH+FvWCSMffey/uDjVevkx87ds7VB9JERimqlFw0FTq+HFECyGwLiiILSLoY6pFS/XcOsmE9
 WvoHtCbsBkOoObgYnWcGM/O8pzUCj52LKhNpxcbbA+efq1MXGDYrhDEcYyVhYZqV1ncCrwkDF8f
 YPyAo31SCKjBxZXZ8Tg==
X-Proofpoint-ORIG-GUID: fbhkQa8rSbEbJvvHEHEooV89waolr4bV
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24de76 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=aSfbx13R2LPnqeiUAIAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX+iNjgYHbSRTS
 cFHb8liRqxUKoGa0WC11/VaEnKizzr7L90KMdtcQYm13y0dRzM4J6938vfBQ+8nigtm9+Z26gTG
 NhOcdbgOq3VdeIc92kH5FDVfhRorSlQ=
X-Proofpoint-GUID: fbhkQa8rSbEbJvvHEHEooV89waolr4bV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028

Hi Wenmeng,

On 12/18/2026 4:51 AM, Wenmeng Liu wrote:
> 
> Hi Gjorgji, Loic,
> On 12/18/2026 1:26 AM, Gjorgji Rosikopulos (Consultant) wrote:
>> Hi Loic,
>>
>> On 12/17/2026 12:53 PM, Loic Poulain wrote:
>>> The TPG subdevice does not set an entity function, so it is reported as
>>> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
>>> information test.
>>>
>>> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
>>>
>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> ---
>>>   drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
>>>   1 file changed, 1 insertion(+)
>>>
>>> diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
>>> index 518bc800fd4a..33524e7ab59d 100644
>>> --- a/drivers/media/platform/qcom/camss/camss-tpg.c
>>> +++ b/drivers/media/platform/qcom/camss/camss-tpg.c
>>> @@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
>>>   
>>>   	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
>>>   
>>> +	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
>>>   	sd->entity.ops = &tpg_media_ops;
>>>   	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
>>>   	if (ret < 0) {
>>
>> This seems right way. But on some generations we have entities like csid which
>> have two functions, it  can accept the stream from connected entity or can generate
>> test pattern.
>> So far test gens were implemented using ctrl framework. So we may need to add this function
>> to csid's generations which support test generator.
>>
> My understanding is that this series addresses standalone TPG hardware, 
> which has no suitable entity function today(CAM_SENSOR doesn't seem 
> appropriate since it lacks sensor ctrl).
> An entity has a single function describing its primary role. For blocks 
> like csid that process pixel data and also embed a test generator, the 
> entity should retain its primary processing function, and the generator 
> capability can be discovered through V4L2_CID_TEST_PATTERN ctrl, as
> sensor drivers already do.

Yes i agree with that. Just to add that it should be mention that this is 
just for pure test generator engines. And that it shall be used only for those
types of entities.

> 
> Thanks,
> Wenmeng
> 
>> ~Gjorgji
>>
>>>
>>
> 

