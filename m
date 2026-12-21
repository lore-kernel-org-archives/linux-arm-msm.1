Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861269;
	b=N7Z8dM4v1TciC8xKHGBBPKXaV5Hxtakm1ZqXvzhelEVkkzSx8igfhGrV0ylYvniPjMlT
	 yXzP+ba4CSziPf5hscb6d/Uah/1+GzpXrdDd0G0XvEOPqo+tTYP8108997d8A8fjvtpMM
	 VMo0c8R0krPmK84UO9Ht4LAm6C+EvHp2WQLNBLSUPsMkmBT4ZldRaHveSHXiR0HT0U4po
	 yB45rGL4H0gxYJV8pNRh6c2FERuuTenNqU4TXqnbuHMnjP0L1UI8eqaGhZlMXjkIjt3pK
	 U/fK25eVzgE9tND5oxRAe8+y8D9Vxcwtki3Ut7amac0pjvChCEitI5znsJrYc+ZLOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
	b=TXZDnrc2kYAwnBq5i6Z4QnzdPvrNCUqzFvff+zvO3ZkzqjQLJ3wDQxvyArOTXDy9V1ik
	 yNmoPDMeJf7hovXFiu/HOdRemj8fpBRSAtZVmO7CNK97iqDihX+TblNSvck4h4Ygu+c9F
	 pQ6JztfDn49yERoS7T0UR5g7p5fxmuACechgAkHxUtpHpt5TDGO9gsoP2bQUKBu6uqIh3
	 eX41FyX4OFKCUkqSVGWJaPAp1jvmSsWeKIRJSwoxeJpxsa5+ZZVkypKNy6xIGNwe02jHs
	 wtD4P4ICS/fn4lmZnJpJ7OnsX2P4zFzU6HCki+6Vv+OEJxAaK7uBEAwvxQTW6bw7nLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB14D606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB14D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5qv095662
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=; b=U9o5nOkdZ5Pp4oAA
	Nur4ZMj61sfgykR71N01QezABPKdxiDiYe/QvcHUIU2VjQah9b7BItwG2X2NHaS9
	ryDzGthkgCQNLCcIw8s+cmT7n5LCFE1CqayqBeMuiMJ7NvjZ8x8cqX8C+p5B+WG0
	/x/VDy9kzucwtC2Zy46xZ2zNT7S5twsEMtHDRTkpBNL9ZQ4wLRppkCpCxKZqj608
	v58Ji+aogt4eVm0yDz4DAyLCZoQ3NiWqrbkII//RqAygFH0Xw23NHlNcZJmgjlCw
	OIqA2aX7DK3F/fvu8r/gGqsYuyNrIJFDpSB/yTMFtSYTCzCVyBbrGXPeeqNHhJ9+
	gjkh4w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aher5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:54:27 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so161020e0c.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861267; x=1798466067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=OzEUMsdyWJkWAoFcrB5t9kRx5vBouCLTfMQDbUblGOTLCa60OOugaEb8E+T3YZiVfg
         4FM3qleimz8GPdNAXFC8kcMumP3/ZiBXXqX6C22Bb1qhXvxRxCKnFmdvUWYjuSTM8SrO
         XtfeKhBHcx9Lj0iKKpcMBskULIK+xKobkN5cWKSD8UfYuuVMLWPqRXf7rzPfM7uvPLl4
         KyJUb8Ot1idY34fYW3nTKs2elu5+BJlVof9N93bOEX+xj3GehzZXn+xkTUbPopi+WPqY
         KiTD+pwBJy6D9mCs+TE0+j5XWkz+YKkGGwCGISwwKkDD+INpyDvh4mdYPTjJa1RYfFkR
         O1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861267; x=1798466067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=tr5PM9pUwVKYnMXNbNRscNzjqgK+EyZKeRdzG8vxoiaGPakP37IkfmhMctMULMXBSr
         c8cbnj9VSEFM1AtcGcGQuSfuUUYy8Rajwe0DZn2/sdj2GE0MrlXN5SljVmfkkb25QkQr
         1W6I8LJLa8XRXOqbf4ceJa4bwy1wxuYMsPDgXr2c3tl5pjfqon9uI+FvH9pZdkVhcnwb
         MLH2dxegCpm0rJG2dEh1C8wo/XZyghG2FUoTL1eQzHGbDSzZ0aHMs+AClV/jYr1O8ZnL
         UTWJV2Bpret439sVI7u9TqQLTqfyaP7GSg748pgJ5p0ZZlgc8QLPjmXCdIYLEQze07wz
         nNiQ==
X-Forwarded-Encrypted: i=1; AL+hErFv7Q8qdHTKry4t9v2GzN05jdvb4107C5EiJzRhkWs1leei+Nds3zuOC27st7fs5psUdEI0vx7gjmaSSYW8@vger.kernel.org
X-Gm-Message-State: AB4q+uE4KmbwFzynJW+4rIwbGe/LIhsai62DZa5MIyYAT+5gCbT936Ci
	3q+PUg3I5KOfNOCNqZME4nh7RiMXM8V+FbJEYzjzO8atPM/aA4fi4euM78d+49GSyS/mvlMd1rR
	Ckv4ws5xKy+qE5rdy+WA7h3GaoyFSajsCiVsjlVpG3Tgn41MWYJwURYS3Guq+VHQbPYZy
X-Gm-Gg: AZFdTZeQ7Q1LE9aJtcfS/u3l90XhWRweY+TK0Im0Im7xmxy8tvZ1ncrGiYbSRlFQYND
	OfK+aH89DYBcThKTeweGYkA2WVQwAcC0auPAB+HhaOrfFP8bccftFgp/72gufx4kH8VLkuOYTZ+
	nJiKb3/rjfEz6d78de/kaj+sG8F6mR/IXMNhxakcaadBzzChbOgyEGiAgo+1suXjXBAvm+Hhh2v
	XsYp6MZfrKJVaLd/UrSW1zOAyEjoYox+DRkFGL95ymkZRMxnov3ISSh/eWJaGomNAVgD8JpkydI
	7ekt/w27kY0zH3oosu9gAKhhrfihwvBcNTHitwY44gE2I4GuiqI+LtS1+CSroL+OkzCVBp4Gnw2
	roWdMU5zRo+VQb0Md/2WG0EP/y53gQFiHOLtUrgRTXztBwBvtlUlgzqeHc+13z/NPxHFhDNdLz9
	vkUDbatA==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658287e0c.2.1797861267134;
        Mon, 21 Dec 2026 05:54:27 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658252e0c.2.1797861266679;
        Mon, 21 Dec 2026 05:54:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca67esm174012066b.26.2026.12.21.05.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:54:25 -0800 (PST)
Message-ID: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:54:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX14NLRz3G4yuj
 OtOfrIwcKy4TqSuU4q9iEBYl/ooyC4NfsVtkvhdeqoPSpmjZYBlNgpanPQYTJf/i7EZKGJHlTC1
 VLwJ1C33Y2TkBJEjHDN8cTp75pLq3/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+4OYumyhUn1/
 SASHg2YUZdj11ZYkkJ2BLwINejzu/v2tzaOYhSeQ+Z+gmndr/VaktVGNe84yf14pL0mCsCyt1NL
 /QqB9TnaLI/ABTsEb5FoB90APu5EbGOraBiRkpA/X9B0tsnex/0u8pmMVeF6R8XmLfPLhJtgPu2
 8aX4fn8pG/xT4Y9NNp6+9MtLdgNe8t0r1xDorN+qcAHpWhXKtZ9aUpUsLNLTllZiiFPlQ6enjeI
 gb2s6xR5yztulpeTGxBZ1ctSbwRY4rtL3qF49FBDNhi+MpwaET41JLvdfZzLtJEQSsY+gWkCuiX
 oihs007XLxEPi2HPXMOl8hvd8qaKkEDyo8LZb8UuDZQoPrYsAF0TSzGOWBRPPVFhcCMknQF+b/A
 F4nYUdfq70TqkCF4w7NQSzbWfIyQEJxd34E0KyqvyBa8IwTc4OCFL7mCw8sKPht/Z0r3mkajAC9
 aMIv4UhmAMqUy2vRI9A==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292f93 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=6H0WHjuAAAAA:8 a=h8cxa7mbKYcinOmVvBwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: cj1F7QSGUs4S-VVhF8oo8qKJWxfEZRcQ
X-Proofpoint-ORIG-GUID: cj1F7QSGUs4S-VVhF8oo8qKJWxfEZRcQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

On 12/21/26 2:03 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>>>> function 2).
>>>>>
>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>  1 file changed, 10 insertions(+)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>  			status = "disabled";
>>>>>  		};
>>>>>  
>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>> +			compatible = "qcom,spmi-clkdiv";
>>>>> +			reg = <0x5e00>;
>>>>> +			#clock-cells = <1>;
>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>>> +			clock-names = "xo";
>>>>
>>>> I think we can skip the -names here in bindings
>>>>
>>>>> +			qcom,num-clkdivs = <1>;
>>>>
>>>> This should be a hardware fact (# of instances of this block)
>>>
>>> Are you suggesting to update the bindings and driver? Both are a
>>> requirement by bindings+driver currently.
>>
>> We can surely drop the -names requirement (as it doesn't impact
>> anyone) and use index-based lookup (since there's only one input
>> clk that's trivial)
>>
>> For the other property, it seems like there are no in-tree users
>> of this anyway, so perhaps we should just add another compatible
>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
> 
> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
> devicetree nodes for it, as it's probably just hardware copy-paste. And
> I'm guessing they're just completely indepent clocks with no need to
> manage two clocks from within the same driver.

Indeed it seems like an exact copy

> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
> entry that defines the number of GPIOs on a given PMIC. We could have
> the same here.

I can't really decide here.. maybe it's 51/49 for separate nodes..
unless someone else has some meaningful argument

> Most PMICs seem to have DIV_CLK1 only also.

Yeah I was surprised to see that too

Konrad
