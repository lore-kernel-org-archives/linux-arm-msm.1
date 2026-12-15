Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326832;
	b=sWqEgy2ENnOIqbEm7drB4WkirGFi7yba7p294Vgx4TmjF3rMYAeCAHBNN5xK52HA4yoS
	 siiwuMy/x1AnjNqA9EKnwzp/SE7yKkW8snixJVJAE37SRjTmRAR+gqcHFwJaO9/c52UIM
	 wzad7g1ZV5ouNlc5V2o2mg9yvw75MBChxw1ScvPCZ8VAHXgHN7p4RTBfT8epfI6dtumll
	 oWV9ure6NcDC2s7l/fN/4vwWzSLekqUuNgCaq9TeZT9811ei9PCTrPCUTmmZETqEllabL
	 votU7VwyB633dy2x6UgOwoJo6ekU0MkGIVSSeTX5I3hknPEkQJSwsSQrkiMEbU4rs5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
	b=J5NxYu4CpIBIj++L+Iy6GYXmdn46Zds96w2n2XpjYGJLQfWkpdW7fghhP5L5pA0hOjlY
	 7F3MO4MTGySouHnhL7RtqdW+dnfEUQb6vdzXO2aOo8w8cG8bHxaRO4LEFuSEUu8qexcYM
	 V8jN8xMhTsyUMb6pghD3Exy7cNcxdMVVZBCPsyHMhg1uHTZewBFXdmVnibgNZ6qcKebHN
	 JTqtKcbAqbcSEB1txhLNs6nFqQkbAJA/W9MRvf9CG0UtikwUwqwb6r1M91GpA0PitDwRH
	 K+IWB7m/YBY+T4/85R45Ci5DkrA6VRl2WE271PQnzmO18WQaN9onxVpgU8f/f17ErYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AKGW+/ZL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SAhFPXCS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536FF606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKGW+/ZL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SAhFPXCS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Xthu4029505
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=; b=AKGW+/ZLgvpRnCXP
	lxFNwXAWcBlL6jdADKZDbdmNDOvDKw2hd9YcSmAbfr6tO2ZqNVV+uQ4dy2cZ1YML
	StCR8FMEIyuwlPgegxQp4dkX0ddW0B2XorFD1Sus0+lfLxzfFJjGmb9gzsplDejy
	H7L+kqauq0UEZ9TDZfvFTdNwMXlg7AozQeXrM6Cje/EnjT7lvE+kfnrFSEM0+CRg
	Gtt4JC49XR0favB1mpeKbGFOfv90Oly5fRd2djX/tj/O5i+Yb7U5IwMbi7hWGKp5
	uuJLGQBWotidq2Hr0N8mFgrDsR+sDY1cJMNLh1UleD/YTL+2r+ahYcRZUD23q4fl
	JeVIhg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08x5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eae7c48b3so6947731cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326830; x=1797931630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
        b=SAhFPXCS5TG/KNm6LnhXqskTiniXSE8Ca0ssL9Uh5MJtnO2KiDNcum5F3BV1KhDSWF
         MHXmzdoBUpvkofILGNgXYwbvYH11c2Oin8XMR6YK8yJwn1CDlAswvihoGbKkMrIz18R5
         N7BQ15+F9OMLHGucFOy04+Udsa8VU+K/bsO1rAmi0mQfkZ8GBdVIwUH0HJwgxz88MvTA
         zJ/5RNXc2hEQ3P67EDFmfHgkBXfhk4VTvwMYOBHMb+W1iylmp5GBRmpvB7KRY88Z3ct2
         GA6WswVysUUTiTdkt9+/FwkTDt3KIIz92fO3R8i0MLB6o8EnXb8yj4L20FGo0DPvDhCU
         Jv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326830; x=1797931630;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
        b=PSKLwvofQGaSlK21/fSh1hCH83Rm3k4Gc+j8Q/mwUzTG7br2DX7D51GxPM0RxInZph
         koF3MBJ8TFT0QGpkBLsbJhAW5CNsa/06KZ6QZWHaWtnHamQmkLvrPSSwdKyYqLJlEZVH
         w+Sh5TptN1OULTKj34OFhqZSsvDEDMsQGycCyQzGGPF3AC1r6HWYzwRAhKeXf9nqWcM6
         lYd7HJ8wkjY0RvrOFGVsjr8dqNHIwbp8HG5Ylxk5vJJIVHJRsYHC7nTaY3tbczXJQQlM
         XtTm28hE16e+VKEaVyKj6jyN63tvvQCiKGDRnVeZW0at0glj7787X/0Zn2Mlyy5knd8c
         lrKw==
X-Forwarded-Encrypted: i=1; AL+hErFbLUIE3MmbqWb6h9PC4k0Qd30c+yH6Zy9/KgWc2ui0nb8UglAkuyJTFTtkmPMRhe3O95oqcIjrtj19kwdF@vger.kernel.org
X-Gm-Message-State: APuU4Z+nUqBFbDniTiEdRmJruKPvTgulPWMg5JMTgNNvUux1dcJ41EI3
	fvYi6WL3Bw1/yVPqf8S73JkF5yIR5dY4x3KcmcBojZXnIrkSp3pKao/RcmYCssZrwrIIgftronC
	/edRGuL3kYhf1ZZKi+v1Ylw8htk4THNebT8XRswjeDNiiiW8b+/0JtU7cj8ORHqNJOHHv
X-Gm-Gg: AZFdTZdCPzyc993YvQ1mNKZX4rtuFallMG1FKSRBsR605aMSlmerzjF296r/3cXtERV
	AQf0v2zdGHkWb/O096Bm/ElRe3TENmBDMFjYwUDXQHkILo0SLIRcWOVNFmgsTn/HVZSji8nXDQM
	RVy6dac1egvNa1vP2jB0zpuB7na+pgYx10IOASdFZOmr9iQtbh0K0rtqRcHWRCoNQ4EKrYGPkz9
	1ARj5JoGitJm0qVdq/8Z4CQAFNzyqr1WNGmjsRJ4/O1q/5eo70YYVslnKgeEp8J3AufY9ZgBHJR
	ENMlMbB/1TuScPvB/GJ6MzXfcE5jak3LgPyH54WZiomCe8xkE3nvHn6sNxd3/4oMBP5WrlGXi1M
	qvAUDsZRtqz/M/aFWGUN28z98hrtbdZJBTLUGP/2Jxm3W79bQyR2r1/7W5esIadtdBXSBKU+Gms
	a31y36ZF9PeRJFT05Ca2UEuS1IZYaZEqtJl6Y=
X-Received: by 2002:a05:622a:3d3:b0:560:3663:52a with SMTP id d75a77b69052e-56036630b99mr4238061cf.32.1797326830450;
        Tue, 15 Dec 2026 01:27:10 -0800 (PST)
X-Received: by 2002:a05:622a:3d3:b0:560:3663:52a with SMTP id d75a77b69052e-56036630b99mr4237661cf.32.1797326829920;
        Tue, 15 Dec 2026 01:27:09 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603319664dsm7543701cf.22.2026.12.15.01.27.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:09 -0800 (PST)
Message-ID: <3a10e6cc-b965-40bb-8d13-b194799c1196@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:27:02 +0800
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
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord
 compatible
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
 <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
 <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
 <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4L7YRShJViQX
 R8LvAESUjq6iVjflLHMzNbuvm0/ghhU8/i4wlgtnVr+/tfzfZcBVdmRFud8NuOdTbu4gDpvoQBz
 MtnrZiua3ZHEnPy910/72/2XV44vHMqB4BtJMZ9TJzgeSk/g2ihFZo0GOiWU0WWYkUNst/E7xGt
 UxSbwBd4Q4f3YCL6stJgi6vDwzuRuJGWBRpGBVmPBqJUrZQXtJcs4KHoEmPJK6JuluJlbMk4AZR
 I6feBwhPv/sd/20WmgHEvF4Ra7qIbLTWb6gz+YIvjCQWz9d2En37uPJ62Be9f0lK7sSN6ETfSIq
 Ud3KqdrADVcXKe8V5516EFVjO3xD6KSUWN1jd+JuGzcU3zMoLBwTwkAJZC1aP6huV8VIZZKiRqN
 dAol1F8GfzIqir4QMqgepDOIajK4r/ZXYjO+OOGsVKH4Uzl5pKOCfLIEpmBjd+OoiIx4+Ej6g+3
 EvldyZkuuj61Tcj+YtA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2107ef cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_ebDTS2nnpSsOu64jS8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX1jXp+7KGdw4U
 9v6H7FH6I9G03HYBbP/xwvO0JQcdXO9AwilaV7ji+pHk4DpwaNmLG21PFnopY1YeT5UoZdvjfEb
 USicg8aFficwa/tACliA8S9MgVkyvuI=
X-Proofpoint-ORIG-GUID: Mo2Vm9m_PRHRhMF2zBl5zJf4hikvGFGD
X-Proofpoint-GUID: Mo2Vm9m_PRHRhMF2zBl5zJf4hikvGFGD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037


Hi Konrad, Loic, Vijay,
On 12/15/2026 4:03 PM, Vijay Kumar Tumati wrote:
> 
> 
> On 12/11/2026 7:08 AM, Loic Poulain wrote:
>> On Fri, Dec 11, 2026 at 3:34 PM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
>>>> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
>>>> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
>>>> and the CCU output mux must select the CCI before any transfer can
>>>> take place.
>>>
>>> [...]
>>>
>>>> +  - if:
>>>> +      properties:
>>>> +        compatible:
>>>> +          contains:
>>>> +            const: qcom,nord-cci
>>>> +    then:
>>>> +      properties:
>>>> +        clocks:
>>>> +          items:
>>>> +            - description: Camera subsystem top AHB clock, needed 
>>>> by the CCI
>>>> +                register interface and to access the CCU output mux
>>>> +            - description: CCI core clock
>>>> +            - description: AHB clock of the CCU wrapper the CCI 
>>>> sits in
>>>
>>> It's sort of my fault for not paying more attention to this discussion
>>> earlier, but I wasn't aware that skipping CCU impacts bindings.
>>>
>>> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
>>> the "CCU wrapper".
>>>
>>> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
>>> AFTER all the CCIs' address ranges..
>>>
>>> Then, CCU and CCI are mutually exclusive, but in my reading of the
>>> doc there is a usecase (gpio control) that the legacy CCI is still
>>> useful for.. do we know if that is consumed anywhere in the real
>>> world?
>>
>> As far as I understand, CCU is a QUP-like controller with additional
>> features for specific automotive use cases. It's not intended to be a
>> successor of CCI, but rather as a temporary solution until those
>> hardware features eventually make their way into CCI hw/design. There
>> is no plan for an upstream CCU driver, so CCI is what should be used
>> in mainline, it's a bit unfortunate though that this is not the
>> default config/routing.
> Yes, CCU is a QUP-based module with I2C masters and DMA engines feeding 
> commands to them. It shares the GPIOs with the legacy CCI instances, 
> hence the need for MUX configuration, as the default ownership is with CCU.
> 
> As the architecture document states:
> 
> CCU Wrapper includes 5 instances of legacy CCI and the new CCU module. 
> CCU has 2 instances of QUPV3, each supporting 5 I2C masters, for a total 
> of 10 I2C masters.
> 
> However, I am not sure we can characterize CCU as a temporary solution, 
> given that it is the primary mode of operation on AUTO platforms. It is 
> just that IoT projects based on AUTO chipsets do not require CCU mode.
>>
>> Regards,
>> Loic
> 
> Thanks,
> Vijay.

Thanks for the details.

On the binding side, the CCI does not depend on the CCU wrapper layout.
The only thing it needs is the output mux, and that register is not in
CCU_TOP (0x9c1e000) but in the Titan CAM_TOP block, at 0x9a01000 + 0xec
(CCU_O_MUX_SEL, two bits per CCI). CAM_TOP is shared by the camera
subsystem, e.g. it also holds the Titan version register used by CAMSS,
which is why it is described as a separate syscon that the CCIs
reference with an offset and mask.

Thanks,
Wenmeng



