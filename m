Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305424;
	b=LnL7OILxqprBnY7HD7QopE3w+oKaAf46jaUYFzy/UtJ1pucd+nptzFNfykiuyxqoLBQq
	 0dl4pb2AUGL/ajCeYRCWPgrhbLNMO+ZmOd7zvcFPbsYqVqDe5Q/MKYfzMOXV6JgYecCNO
	 l8L3/JcMnr/qk3xOSld3nXEFusGURzY5lHDRZHcokVVNIe9VY4455NiPJYMfnmFon9bjI
	 tTfDyAbuswr6+Nsft7K7AFuhWEjqF6Hklro3oTdOhpQmKWdcSq0sJwZm/8Sox35o5BSAf
	 Nqt6mhTthPwIo2uNKlsIOupHum/K5sju+FnR1b++96cqiO8vpFgdaBV+ymeG+QbmWqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
	b=PbmgeRY8LJQdOwEkUL23XMYZTNGRsU6fQ6b/uUHq21p1kadAoslsFUhnKEzIZIrag1tt
	 nEIegX/iGXDUmm3H+pWxtIs22PLpwEbUOJSgNxqf9WvTTZ38sRuoSyA5kdMfcQZgZvmVw
	 Dk0z//KKaA/DCQiWBB+JjhkeNDtCbObvILUhvy56x2AUWx+/pL5qJuFenPOSZcNIcr6wK
	 l9IHULmoXqVLKokJ42oDckqRyXAxpSzHIos1lt4Yf72HV0nsjINt3FnKvU/b0Qc1yXakA
	 +N4YcZxAwTd+W65SBqakZf4lh77GaI8+Ir/n7R9ToUAooaT8yWGjvFYbT7iwukah2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xtbe5L1Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B6C606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xtbe5L1Y
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGIK33730444
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:43:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=; b=BHSBaHJEl4be3SDs
	tBabHjxC1RUCjB4e6JcskIWSlsX1gdusxQU4An4uD3lZzabuCTB9rbFBzJTkwiO6
	QRgRm1SYhLnwAHxYDn2coAkZ+ksjad31PoIxUJu2onhva4b5CyNo6xnG2ECyZNJT
	oPLNLP4sTV16tF0chl2xLrLsB7rROi8Wr3q8g+HvPJ11lDuXBt6le+6ZKVmjGz5Z
	i4M/i7bp8e3OIiV8PSHlXlAPAUj1oeVIkfQ9AHDtpE5kSLH681dAGbORA71gQKJD
	MdhfT5XcbNhHWOHg+i7NZTKrU+r29Aczn61Aj7pgUQJMlne/NEqTWUjqymLXRlwp
	bBYRnA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7a46v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:43:43 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso2392465137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305423; x=1796910223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=Xtbe5L1Y08CGs/vD7OucBvfiTyHr8gr5xsb7YLsPhfNtc1B62cV/yQ6blrvWoo8W5R
         9BRkNWYsKkriDDXcFaB+kamyycX64xpbeupPX8SJve/nbuOwETUPGwP8Ulq8lM1ituX4
         V9BbWOz5bV721LJyOta2PleVinncqrDbPnOtS0plMlFGKUykl6epdMq11HvZWch4E05x
         K33OmZCUK1j7AMDCQVC6TERz6+7ccfjR6GrUU4TEaDYrMR48sKneyV9QxfVAH64L88hJ
         BTyO+j47qzIP1Bp6y0X3ygeBcJwFmx60zobzFQUnB3jIztCQvZ9Jd4hzQspOr1u5Nfu0
         iryw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305423; x=1796910223;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=sPOn9X0ubL113DGT31y7cqrySfk/Tt0vfCd/95bkuCvRcVA+1JurTLlM3FtNumAiP2
         MO56aEbCeM1uoe0gHTUScYYD//GyeEALJCyWrykRFIMNRJg6gRwb9T0kyqzQY3oJGQaj
         HAZ9Jxiw0TdNN+gZr1lm0Eyvwbhm1icwxW7MGWf3vrfQyF3PCkb2tbIBUWHTZuA1ifPf
         i2rPaB7GcfC7w7kL1hf2Fi5FOfSR0cUyNKDrn7Tn4OM2IHHP15lcDJ/8OPORBIxRP2GQ
         D4ohGXQ3iHG069d6ej7PV5wXBx6h6xpTOzH6X3Eoj+3FPCHJzNDsTY2im9fjFOnw7ODf
         VrlA==
X-Forwarded-Encrypted: i=1; AL+hErFjTsx0phKhP/JXBWtSS+tlD6fEZrZeXINBZxP/mxggUuSswP3SoVhZPn1D9LPR8nkW06wnWF7fiBOtkm8u@vger.kernel.org
X-Gm-Message-State: APuU4Z+SMbaP8dK12M+Yk9/aOv8rtqO9TukTsMkRNGyAdOBe6z34hWJB
	QTAXcbwM6seFxW3q+vpWGErr0TJuPpqJakP17QJ6jtPap7aWcM+yYDA7lwMuVf3GXDBPG2U8TaU
	iuPHI+5pYUZ4HJZ10iMl5pn7mdPFOyOj/6Y+W23FNieTnmEdzN9oPrzsmnhPujnqWQ2oT
X-Gm-Gg: AZFdTZfyT2Dv9icPXn59Mi/zRyqpMGdaC0PJyacwMKZ3fKQ5uHojLhB2NvuadLccXcq
	vM/w3/GyOmnWfWV+DuKNdKM6dRasVJolP7bqvt8IvKMXw1QbSYqsMYept4Vi5itmPsvyptomB25
	Is/yJCPTkhLF6gKcoyQh4AMkXDhKxEwu7mMLyt1BIwgVfUGHHdE127Fcd4/IRKqOQhU7j8y8VKl
	7FYULzIhw1/gHRvVFFIfSuwVbxz/czkMpL6Kl1vh7mlkrLBAYgSkOigIplI/uBnKQ+xbsPoUH1K
	29xL6pcrt1DXhh8IIBXqjNu5YmGHnyu3ug0CgpTHMg3nljmJix4vKOSQfp/a95z545UMLC+cIE8
	/aYv5RtDjmoAXZ4H3YYabxjcAzF1uzrY9cUdME92nH+X5S7p0tjhUkSVWW3KhqDd0TIzeaGhoXI
	rz
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7d73959f3cbmr27521279137.27.1796305422510;
        Thu, 03 Dec 2026 05:43:42 -0800 (PST)
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7d73959f3cbmr27521252137.27.1796305421991;
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm86583371f8f.16.2026.12.03.05.43.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Message-ID: <cf855506-bd89-4ef1-9a71-fabc515e61e9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:43:40 +0000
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
 <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX4WXNOh7DORCo
 V+v5OCPi/BrjC9rdV3pJMk+JP7rlaSQph1PwxeU14qI9ZZ6WP01cMqxnPQfztINfwW5heZ15Hyt
 SpFYkuuYzYjbB+F/PRKBDOYRimZ89DVEMndtdcC+9+yvwVb1Ii6YkWImzCwTj+I6KmeWs5m6U3I
 g9MlM5pJXloYMMAzxywQwt8IY/fOfLNmEvYLniohEvCpfXDlvcddllSw++wVIaOzsyB7oZsFkXs
 B2GXdp1O2FSbrhUVKQtld7QhRbWlZciobIs1BCVK4eb9SABfQnQi21TnwguJ0tRj8FoYAX47W3A
 /noj+dfUR6K5SwmHiXkr95yXoth37H5/ghpRo2lDrHCmhHkmNvTzKSyu3QTYimbTqtJk5j8UQRQ
 +uVW6Oun713Uaj91myz3IH2ia9ugxDP0vTVARnr/SfJSUZOHp9wdLEopkM5RlpcGxkaCwUzYXsy
 qLZkYb/UIXhF4I5R0Yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+vsFTaap2HyS
 +fea0Oo2Sf3j1tPNRRiyTseb3U25sNw7nxTNhK7hXZFugyui0Oo2qLXmOlEVF+1A6xb55O+Er8l
 QIKjBqLsI4MJvtjtjVViIumJ6vSS7aA=
X-Proofpoint-ORIG-GUID: edpSHqeuzDRZI-o8s_699yVJbq7X15P_
X-Proofpoint-GUID: edpSHqeuzDRZI-o8s_699yVJbq7X15P_
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b11720f cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 12/2/26 9:30 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>>
>> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The playback-side WSA SPKR codec DAIs sit next to the speaker-
>> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
>> buses on the same WSA Playback link. One MM1 playback open brings up
>> both chains via the machine driver's multi_direction_codecs flag; the
>> SP<->SP_VI control link in the topology handles the DSP-side pairing.
>>
>> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>>  1 file changed, 13 insertions(+), 7 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..93bee2a97e54 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -257,10 +257,16 @@ cpu {
>>  			};
>>  
>>  			codec {
>> -				sound-dai = <&left_woofer>, <&left_tweeter>,
>> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
> 
> I think we could use some bindings for this, perhaps 0=AUDIO_DATA
> and 1=VI_FEEDBACK? (the names are very tentative)

Good idea. But I dont want to put the series at risk for delay. I will
keep it as it for now. We could always get back to this enhancement.

--srini
> 
> Konrad

