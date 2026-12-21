Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856355;
	b=i8xEUF/UUzqGQ8Px1y5XvHO5cHdrlWCA1CWG+FgA2VDR88hN7o7kj/Ct/QLTWHPEp9Y8
	 GbtE4DNILjGHdWk6dt7LU1IbzjPCzLwru/j4tY+MfxOR5NATofN1WcBl29PAmUetiYjqf
	 Ddi05q3Cp7bSXB8l9t3cXQHxg/LACq9cBb+krk3SPKQqUmp24cvoYbbUqyFSddu1oJ4BK
	 UhwwsihXIIKANEoKtJEy9bTYujCj6zsWzemJynK3YW1kV1It79x7dcFj0Ug3g1l/JzVLj
	 NXHmmeQXGENNWD9p+iFI7Lp0m/lQgV892aAQgO/l5jHAP88my1jtMFtM3GXxSaQSQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
	b=KYvi0qWg+DWsrBGr03UVk2Vv7YNb+kH4WslXu2P82FiYPkOpZPHvKAyMQIkubO3tNfZZ
	 IKRQGfUL/NKbVuK6pNdNgt7vzHvMexhPZY7WZbEp74hVGayGnQt+fs8p/vcdbqkpIqyGo
	 l5x1eBNEAlD6XSdTjGTtn72ZwVD7L8x8+CbExEzvpOV/fF64mmo9SGjE43pnUEwAOIInG
	 vhrHIrrBH4fpMhBcu4KlE7l0wGODIMvd54Fxmmlkm8/VTVn8xqYoeu1Q9CK84PMXnlW9H
	 5uFLur2SHGRvL021AeW3tn8K7qaCYqvkOf/vK2/rs/6xkxL/Q3ENya703z06XdG/B/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Dt/FVnuG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD42606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dt/FVnuG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV9972349925
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=; b=Dt/FVnuG/iup11OU
	hcxrBmu+j7ZWW9p7/nKwftRaG7lDHoq4fY+jMJlaaX9wVolXv1+51DnQff+19NMw
	udlctOjHwPxuuVzFpDNvppGP8nrjNEenzbXBr4kSvWEbLC/xSKLOZmmqOOKCcDgS
	QdVmKfj10/STW+qzPoZzmc46SJdluwZLhhOpMcEsvxwsHh75pdwpP3L0opgzBKE7
	iQbzkuSgt7cJtQGWf4bat4L0bHKmp3vJRQRR8uAhz2XwV5s0RDYWTblF4bFalxj4
	3PogfhwzOtkOJeVgCM2x3duIjHgXiGvvm5ANaqUsz6hIcJma6gvwuARYeKBad+vj
	bKx35Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j969y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e38b1d393so101314985a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856353; x=1798461153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=WnY73Hww6gSmXV1pBLLRIAnIpjTj4zFWBqar+vm6Trhp63dyhditNkhMnOIIaqkBUp
         /aBv1rJke4jSIfdkvr5YrHnHmuckA5nLHspV9CU9ICIHZFwqcQxluS1kgy3Zcl1McZLV
         8dWj4UiGhal/7Jj/0kgW47mng7SLQZGQG0Dd6fOnTYRdVVtXrgUolV6NypEzGcRFBHZx
         MyV2Qjazur4oX8RU3avA+8ggqvj63+EUO0z0VwwWTNE2UZ143hNRY8XXnbYDQvucvqqX
         rBy1Uz3wdSE7byCK0QiKgVWQteo4ycm5Ic1DmewXh7uegJGpFC9Fidz2GYSW/lA7Vjth
         wYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856353; x=1798461153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=eEZnx4sfGM7DCzlUFmSgOrsWB7TDotR748Sj/9rWMRC5YWs/c9jUJDLSb9hzbMLd/I
         y/BeTYLuHCKFkysqYq4RWO1qu8v9drOP++quBqChSWY1osSitxD1lheEzN03KXnmEkHV
         ZsugNVIMOpQHl7SwIV4rafxtrTekxUZYmNGldoX++XOj+4wXS3GADpnvORpaY7lLVS1W
         ImhTAmTpRj79NffnAHzwRUD3VSBAGzU+4FiBR8Ifjtm298i4j38qqmAcEfZ6oaiqdvmN
         5u5xcnjEswy3FNmy1ds37qyHP1dk19UTfJ1DoAQArFfvi1OCAdTtedR+Fr1TxLVnpFJ3
         FXww==
X-Forwarded-Encrypted: i=1; AL+hErFr7ZCDkjXeGiZ74QULqrv4yUoHPDuzZ4dIsGKj38YuFxGeCpGF+e0SkdBJwbT0Pws+DDXHPLtnzo1DdDWz@vger.kernel.org
X-Gm-Message-State: AB4q+uFdwU8Sh3A09RrEHryLAQlQfHmIrkVpxP08OHPq45G4nHrlt3QN
	7oJ+4gcoQ3p6iC5uAHd+ayFBCNXC4y92QFg6U1liSpzBvP1Xh5ZzL5Rm8fK3+4zWNxS2wLmkJaS
	mcAzYeIIJiu2oAwlRiVuH6cdF1BhzpTV7pQb9Tq5+d6CCz1I45vCrYeIuAuerjvDIu2Im
X-Gm-Gg: AZFdTZddjggyVNjW6aS7KRgAPEnIc2j0tGgSKd1ZKYQ78FrLTJQFdAdcMn7L8J1ltJ5
	hM+NYANxLRCqijh84vGJvxMVVOa0IcuMPvmmT9kKE4GVHjt4Kc5cgfixFGBX4Mt4RoUOL6f5BCQ
	LcJ4G1USSwVuy+3S2i6m//nP1yavQzkNTXxTH2dWbxq24iUy5RTsO83/n1PzIHnrVQxQgAaw/16
	alL2AHfx9P2sTTvDE89HZINmBRcKIZtr6WRccrGW13f1AHp+B38KgrX0etNdP+y4nC9gzzZG+jZ
	xeCXQEnmRwQQoNdbH+SeNlheVgH0ZYxzinGnIHDW7N1lqBtvMTC4JWDBRzQorD7o1giR9CDWLfE
	c0V+5EFYRdKiNyAn7sHlNqKGFx1i20Jxo9RKwKG84FmCLARL3ON/q0jFlxmXdLqFOgLnntU48G7
	vDGh8/kA==
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81145541cf.2.1797856353245;
        Mon, 21 Dec 2026 04:32:33 -0800 (PST)
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81144421cf.2.1797856352338;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm172541066b.45.2026.12.21.04.32.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:31 -0800 (PST)
Message-ID: <f5b268dc-f88b-477d-b53d-4ab1d4a94a74@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:32:27 +0100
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
 <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXz4CppkCGPkNu
 JJ1NCr8Am0Pi6NIk6D0B7cM7/5pnplD2fA28uXXQBr6RBRC+Scv+n0xhEcM+szhQclgI+pmSNuH
 O9s+bCus4II7uz0QxbPuIgAW/y5AEx8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2JFj7sOZT92Y
 4HR7uBGrP7orDp4BQzkmFLRNnUoB1Q432BYqtyOBDgE+rT39kNCAERmveiKv1uYYA3jOLdQoXR7
 SsAyi/md+KjnTrrkMs+BewE9dcP6Gm1HIDfbbNUyCwo0uwOaZq2PCITVWDPleC2zEJsaj+V9oAn
 p9++WdIa736mSQKYq6baPoUQikomQg5BxMwQLfDHz8QBcXYTv7wlABPC5alnHdEVhGhHVbEJ7BH
 hoU4HNfVqsoXpIi05MSFDe8sUYt6dDEV1XC3Ma89GPQ1fvmudpHO7th7w3hkuXceCVfvZPK1gEy
 X9f+rtEjr2EUlIH5LOPnsIyWY1kMDIDEnAVhSoHdpgIj9x69ixKLCublZEra2xukIctFTRjagZO
 sBSuptodFCJ+NGT7HJItbw29NIp+SiuL9HsjkjbKNJpkw++1f9AHYrB26g5KomKUA9zoSLolG+P
 fKpePPCpNugoKtARGhw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b291c62 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: fmTZFhB3SE9vUUMnfVMEFA3EA1B-VNOq
X-Proofpoint-GUID: fmTZFhB3SE9vUUMnfVMEFA3EA1B-VNOq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:31 PM, Konrad Dybcio wrote:
> On 12/21/26 1:29 PM, Konrad Dybcio wrote:
>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>> function 2).
>>>
>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>  1 file changed, 10 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> index 565752af2204..b846af3f5ec3 100644
>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>  			status = "disabled";
>>>  		};
>>>  
>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>> +			compatible = "qcom,spmi-clkdiv";
>>> +			reg = <0x5e00>;
>>> +			#clock-cells = <1>;
>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>> +			clock-names = "xo";
>>
>> I think we can skip the -names here in bindings
>>
>>> +			qcom,num-clkdivs = <1>;
>>
>> This should be a hardware fact (# of instances of this block)
> 
> Or put another way, we could do it like SDAM and have a number of
> node like this, perhaps

Oh, this series doesn't add it.. it's been in tree since 2017,
somehow..

Konrad
