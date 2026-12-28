Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439216;
	b=1/zLoVHUUAwOn/W9IIhTs1boSzHU/UnLvvW/6+wcDmT/vtRPTsGudAt/B3rdSnIZaqjT
	 i4w7/GALOLrFoXpOVRdQ9bHB2Sowid340I2DyMLFKInEXDKU12zbFOsuOBI16Dzf/EvHu
	 tKJtBExVJ+NPt6jSHq5HT4t5jwI4lOjTgV2wzH+GJ48la51Eu7PAQhC/q7DsT18jVdG9n
	 F4RHWEJP/vzU6pLYDPXs9BUB7H98c3tiI9s4oGkM9BkdwOMZaGrCP7hlQG3ivv8f1zSry
	 ghDFMBptBiRZz+bZnSdjVr/Js62X8tffozGku92wLUKs/Ov+HI5a7IOUbwZq1CDhYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=;
	b=Tnx7ydd79XtRu/8QkF5Loj4bs3lRSItShprTshaICYP2AUa1LNZv9A1TvvXKmeURgCin
	 iULkE+ciHsJzAv8FX15WF6BatjRG6aC4Ymw3x7+Et3/pyuPN/9KoeTSu7w9HUTokxOjJP
	 uSPwePh0lljUjckoxhDCUaqDoZhNX2/41JhoyOWgE7+qLCoAcbRgcUUy8tkJN6h5jEWPt
	 gpGM0NjgHJ47mbE72sN0OeNwNymILZG6D4VeFWNE51FRhO3BtvfM4hmAq4rLV6SNvXTW3
	 J65AKm8i45uSziIiHpgescW2C0uVi6EPzYqB9fcPnKg3S+RHiicsaKe20Vcfdq59sMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EO6oYgU1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aYAAxRlo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827B6606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827B6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EO6oYgU1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aYAAxRlo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pK7h1583464
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=; b=EO6oYgU1w/0H5n9j
	SRaNTzj3pCnU/wb0Tlam3TCA4G+iWyL6Wn/PfFZpnLGTfBh04dV1IBqQHDwbEllz
	k+NaasYhrnU2AcBLl+0Ln3YvkULHDwZNswQMqdGLFzHXhCizYgzsvRe7w3W8unFd
	RwgWj9cz5Bz/JEHZiHXDO2Xh0wuGO6lON9K1dpaLUldNSJv1zZl8WxuUkfQ3VoU7
	3vNrVlMg8t2cUER5eODVxWKfnsuTczvb+2yPz7GNnwybWW1vTGoIHS8oF4wz/D4a
	MDg5dQKTPStG7t0fPgLB4AXn+0hcYcEkS9RmupKOdIeIt/ZvFhf0ShQQ0l7j8q0l
	fE7o7w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7m64x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:26:54 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so46088175ad.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 22:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798439213; x=1799044013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=;
        b=aYAAxRlokMka6AEhSt0Hm/QgUrZLa+JDT98nlVmlbn5RYYAyoCFZ4S97yooYMy1rox
         muG9TynG2jOs7HLjmCLLKSQ3CoJ5/TvpjOaOF5dMPMT4M1vf8Kzba8Tby5ZP5JknSKa4
         StWDJDtoRJSXwkffMIpItiPxIij+bzZ4hVJHQp0aNocjLk+GbZMr0nb+7NmpVfCJC3HM
         dMiZr82OFNURiX73dtT7PSI1EONU9i30rIFZbIgOP2/QAwhYJMWJaz2cEwsDJOoSrcKY
         uMt4NhL3xSldMspeOTXy7RPyZCQrhPxSEv7zhC4QtHtwEPIRb4Mk96d6ddQZu77bKtaU
         H+vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439213; x=1799044013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJdGJogeVjivwC6I1BABFY3uVxlpSCuTvfdqugSdKgY=;
        b=KBLz1z8lwe9W4zIV6e0xRbYTCaMrei/zsYxpyN5MOh7KexjdpfDgMN265iOqiujUtU
         ZpzmHgi/yXAaGR/HOwe+amawPiEcPu7bxSZ9alapV4PTsmtWTNyqVFMmSRuUssyUl6qd
         yXpWEmruQi8NWZworU0dpdTlXMJ6KaGu4j8W+Xoq5AIfwsJaA6/SLViezi3wJ96exqVN
         CvBIkXZBVoDwyrMr6a4xOSZNV5c0t41UpOcUOJcmiO6BeuZwzBzd9dGVC3fQKOQfNgMA
         gM8v/Ha1IZhTBsNOrbfSfUJMXYxClPekr91qO9LNyMi8VfjWjyYwHXalohuB+vgQDiBs
         a9fA==
X-Forwarded-Encrypted: i=1; AL+hErGv7EQf7KmN+9HtuH5GwPuIp94cOq9DAb1UQwD0nxb9MAE6Nh4XplEtdiEKm/F0oleGCw94OA4+RDeTqNEM@vger.kernel.org
X-Gm-Message-State: AB4q+uEbxRIF/HLmE4hIkuuThzJZ4Cux9EU1UUbiPPJn6wQEIKYov3TK
	jGzIFXniSWRD3UYCCl5meIptkLTo+ec/SyiCMxDoULc47ay7ETrqGNmitIsfw5rGItvDUKRZ02Y
	yrm/n0+dF43G7lD2Z2RWT91CY6j+JqMsKN4H5EYP9sDultSMeuwlEqVg2yVk2HmeOADLk
X-Gm-Gg: AZFdTZegOvu8lWixHdOxtC6LXCBxgKGGIEBWYSO2hnMyLH5bRrkuyM0eFBAiJ26o2oo
	et2rFNzv7y9BCdxwtq6n1LpycYkm8Ib8kze2cfiOLZMhrYAmTPlyLfsfDZqGDo93TKtB72EIYbl
	HSZpFnOkYL+sBgywtTkLbB3kk2Weypw6R3nNDZ4VYbufKFcmq9Lw6nk3iP/03ykJNFNJ7gNjkU+
	qX5QuI7lEiaLmY8T8inaRxStaHmj52Ei70DREfEUecxP1O85Pg0iWp+Q0h/LBziKPaNV9TrA1dR
	gTQe2sq15TS0rszXsSIXCewsEvq/fPb7DSuBi0/Ackv7M2U2EmpbnCgQGsWi/sb7u+u4TIkZRux
	1vbqhtDTfaB2sRrQ5XXldmTN48cigY6GiM2wDr/1Msrszy/sxz6IGKnoUyrfiL/W6EYpga1XW1t
	Qvt/tcAecRhDI=
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr13708109a91.35.1798439213197;
        Sun, 27 Dec 2026 22:26:53 -0800 (PST)
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr13708091a91.35.1798439212716;
        Sun, 27 Dec 2026 22:26:52 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm42398164a91.9.2026.12.27.22.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 22:26:52 -0800 (PST)
Message-ID: <01115cf9-a0eb-4e77-b3ba-8f62e7a087b6@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 14:26:45 +0800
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
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998
 haptics driver
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        David Heidelberg <david@ixit.cz>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
        phone-devel@vger.kernel.org
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <e2198b0a278df12f939c0264cdf6be2b@gmail.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <e2198b0a278df12f939c0264cdf6be2b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: doiqbEnndBQxN34QZWhnppiqSxhkYF0j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX5kbgI7HnqPu0
 IhaT1AJZB23kucvsR0Vu3D8mYvXaLDXVJEIGyrxCLdV5IA7M+m4rsw2FPRZV4hysdCyjOBWI6ly
 ND4B3FFlS7O0qzTCftqDOkH3aPMasuWOKuNIap66iI9QEiS1vaz2gjp/XHzVFEyTR0E7jVnFuoJ
 8keuPXz47Y6vnqWKtjGeioEcZ7k+Jpx99t8zywLaS544j+Mll2dnG6fYLWyPfb7KAOP/3YT7LqU
 F6ZTnSfyzxzSSJglVIO9its85LOy38iMHMMFyyV5GOHv/U1sXc34SbbqS8Va6er/gQcGJmgz80W
 QeLq0u4P8szg5/6N9TBurRNDxy9HsqfMv77FkdkngM/QaAVbSYO01U1WDnz12Av0GdMtdEaGAo2
 e73NdYayWCNMSi8rNKCrP3zL4OoAmbYEoG4gfqBRGghrghVa2cvIpGfZ3KbbBRZJZwCTA2axybe
 lTspWIhRCR79M4TB3Hg==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b32012e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=qC_FGOx9AAAA:8 a=CK81PnlbdnFMVnUQ-NwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: doiqbEnndBQxN34QZWhnppiqSxhkYF0j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX5F67X6ivrtJQ
 kPcrDALWf0RWgiVzl453en36bhK64RXJ7HQpExLRUvlWn1IJ78ib6Z9C5aTu3bjpybPvEOyDOIX
 DE6Wa0hZZtrV8IdNdlCjuuHyuUWidAE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024



On 12/1/2026 12:48 PM, Dmitry Torokhov wrote:
> Hi David,
> 
> On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
>> Add a driver for the haptics module in the Qualcomm PMI8998 PMIC, based
>> on the downstream qpnp-haptics driver and using the input force-feedback
>> framework.
>>
>> Both linear resonant actuators (LRA) and eccentric rotating mass (ERM)
>> motors are supported in direct and 8-sample buffer play modes.
>> FF_RUMBLE, FF_CONSTANT, FF_PERIODIC (FF_SINE and FF_CUSTOM) effects and
>> FF_GAIN master gain are supported, with requested strength scaled
>> linearly between 116 mV and the board's qcom,vmax-microvolt and timed
>> effects stopped automatically after replay.length ms. For LRA actuators,
>> the module's auto-resonance measurement is polled while driving to track
>> resonance drift within the configured variation bounds; ERM actuators
>> disable auto-resonance and use the configured sample play rate. Active
>> braking and short-circuit fault handling (which shuts down the module if
>> shorts persist) are supported. Audio and PWM waveform sources, overdrive
>> and multi-set waveforms are not implemented.
>>
>> PMI8941, PMI8994 and PMI8996 carry a similar block; they can be added
>> once tested.
>>
>> Based on work of Casey Connolly.
>>
>> Signed-off-by: David Heidelberg <david@ixit.cz>
> Thank you for the driver. Please also mention PM660 in the commit
> description since the driver adds support for qcom,pm660-haptics.
> 
> The biggest issue here is that the driver grew to over 2000 lines mostly
> because it uses input_ff_create() and implements its own asynchronous FF
> scheduler (effect array, request queue, spinlock, and multiple work
> items). Since this hardware has no autonomous effect memory or replay
> timer, please switch to input_ff_create_memless() like the other
> vibrator drivers in drivers/input/misc/. That gives proper handling of
> replay.delay, repeat counts, FF_GAIN, envelopes, and effect combining,
> avoids hand-rolling partial FF_SINE and FF_CONSTANT support, and drops
> the custom queue and work races (including the work()/erase() race
> Sashiko pointed out).
> 
> As a heads up, I am looking into reworking the FF core and ff-memless to
> better handle suspend, resume, and "slow" (sleepable) memoryless
> devices. There is no need to wait on that work, though: a slim driver
> built on the existing input_ff_create_memless() with a single
> work_struct will be straightforward to adapt once those changes land.
> 
> Also, is there an actual userspace consumer for FF_CUSTOM? Right now it
> exposes an undocumented driver-private binary format (1 to 8 s16 values
> restricted to the signed 8-bit range, and -1/-2 end up encoded as
> negative zero 0x80) that is also incompatible with the layout proposed
> in qcom-spmi-haptics. Unless something depends on it today, I would drop
> FF_CUSTOM from the initial submission and discuss adding it later with a
> documented ABI.
> 
Hi Dmitry, David,

Since you mentioned the FF_CUSTOM layout proposed in qcom-spmi-haptics,
I'd like to explain why I want to keep FF_CUSTOM there, and check the
direction with you, including a layout that both qcom-spmi-haptics and
the PMI8998 driver could use.

The haptics block in PMIH010x has an 8KB FIFO for playing arbitrary
waveforms: a sequence of 8-bit samples at a configurable play rate and
maximum drive voltage. Some older PMICs have a similar FIFO mode with
less memory (640 bytes on PM8350B, 2KB on PM8550B), and I plan to add
them to the same driver once it is accepted.

FIFO streaming is the most important play mode of these blocks. It is
used on many Qualcomm-based Android phones, where OEMs define their own
waveforms to suit the LRA fitted in the device. The vibrator HAL shows
this use:

https://git.codelinaro.org/clo/la/platform/vendor/qcom-opensource/vibrator/-/blob/clo/main/aidl/Vibrator.cpp?ref_type=heads#L189

To be clear, that HAL targets the downstream driver and is not a
consumer of the layout I proposed. It passes a structure holding the
play rate in Hz and a pointer to the samples, and sets the strength in
periodic.magnitude. I plan to adapt it to whatever layout we agree on
upstream.

I agree the layout in my proposal (in qcom-spmi-haptics) was not good
enough as it exposes register values specific to these FIFO-based
blocks. I propose the following instead, and I can define it in a UAPI
header and document in Documentation/input/ff.rst:

  custom_data[0]    format version (1), it could be increased to support
                    a newer version when it is needed.
  custom_data[1]    rate mode: absolute, or relative to LRA resonance
  custom_data[2]    rate, depending on custom_data[1]: units of 10 Hz
                    (absolute), or samples per resonance period in
                    units of 1/8 (relative)
  custom_data[3..]  signed 8-bit PCM, one sample per s16

Strength would come from periodic.magnitude, scaled to the board's
maximum voltage, instead of a private vmax field. Out-of-range samples
and unsupported rates would be rejected with -EINVAL.

Does this direction work for you? If you'd prefer a different interface
for streaming waveforms, I'd like to hear it before I send the next
version.

Thanks,
Fenglin
