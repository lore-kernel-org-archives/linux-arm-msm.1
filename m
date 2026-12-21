Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856556;
	b=CqVNb+nU5kSS5m3Id74AQGI5bNapkGgaVpC/yBFFJE/la99DbTLUvuZLbZmMsYcKxzIH
	 bM0OIhs2VNMFotmFHn1+o5W3E2tEs8e78lTpONWQ5xbrYGg6ti4pY3Lr4jAl7c3B6Fr6L
	 zQ4VeOKqOPtTIV185pa7/s+zephowzSlPDCv99oMVxQ9LRcdfDBEMXa+q/epbuSSlhdWH
	 BhRFUisW2Eovrr5Gfi+6dsfnbVTWQApIf5iiBExIxVIiM+SbNSjCFztOugAWHRrc/DyCu
	 Ae6RYm2fY8mdkhtO7w+46BHqlGTnIWsemqfZHMtxQw/sVNtCgTii/O2/79E+Utf/mhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
	b=M/o79T8qtTlcVn3fw231oRmel4t8d+9eNbsxGen2v2hNVRE141OMEIdo41UD1yDlWDlR
	 dW0onIWByHWquyD2agvVKao3dotNjn33XdTE1/EI0XcvEQICk0MEIhiCLdB/YlI33G8EB
	 FkK/D0QD7nISAMQnWa6TSZk86hhCQVh0oDXplHsQ1PswzU4+mnfHcoh0LfreOS4ppW3aH
	 WpZJyotJC48fA0yfnJ7H/ZVFowAaVxOec34VCpuFEO6Wea47aKf14f9BkS5WRVNxeePbz
	 hIwaK/2TmNZSjqHR80iR7s9nAOMm0yhyrdUwcFpDVn9D+wXylwRY/21k8LHLMLt6WrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NJUsPn/F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hppA20BG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B0F606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B0F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJUsPn/F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hppA20BG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5EV3464416
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=; b=NJUsPn/FOhFPauOM
	sO9mglGq7sbEgxC0Y9gPreGazAYwpfzBKbA67mwwYevBGzAFB+LJeThF1HuvCX/5
	dANGHfbKNfYhi8mbwCEf9SsOtR6WFeBnyPWEUuMPlVH49CMVjJSb3kyH6C0FsF3/
	oUBeoQckKbUtRK9MSwiscYsp8/elreIephFBoPgSej0ncoZ+PL4wvO49qFOGrMOi
	gYjNgT3ykYHzFBhG3f4bgsTbC06S0TNK8z85JA993iR6Tq59PluRie1ilxSougPy
	Tw3mTxTxeXeC5L3/laYNXd+vQ4+x2gAXmrbr2Ruy5Q8TyOL47Rs4EP97SF09F5Ac
	jrr68Q==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg8s6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:35:54 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c573ca4fso195598e0c.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856554; x=1798461354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=hppA20BGacAuV9NVBXlRlckiADzs7zHz2/yhEMKX+aauxuGn6gcwG1jZGQFXIGtDlZ
         zssGsGd+Buky51m285USHICZ4bzt/AKIClp32GdTmedyrtGeymO+IC29AKCF1REzdn3r
         dLs+YKZ7nddwbJSvfx90NcDiKzoigx2gDhCK6iALhT7wFzklFrkXkXzo1/z7/2dYtGSB
         RSvRPLYJGpox+YmsUSqJb5rXDaQ1MYFHriYiXVMg+xTs6jTUIQefrWkwNspxKv/H44v1
         RUhkWipgYP+kALTIXgzTMbJJVqAnAiqhO7IgyZz4O1CCp4JK2DMQmiRKlCwwFBmP3A1b
         +1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856554; x=1798461354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=pS4hqQO9mDNojkOzvT4CtkUALcoPh4aqPNk3gqsjvrfvP3jnEtF2CnCoOTABCGAMhy
         F7XKj3vlljnOIpmuUDOlAGwkqjhf0WGySaO2e+//blZoZ1t/FhYbLRs3WFm3yfd13laF
         wp/6e9C46nHYtq9M6cknJ0dLn6JNwALosQLUEI9F16r7zV4+wMbLWthRc2Wl2FjljuU1
         IvUv2vwrQy7IfD/UYDQ23Js+pB98xhdESbLtQG/vCEA4S3m045XGcc/s7m4NNdUyv7fB
         +S5mkOC4dSIjVZVkd/lTWnT1ekO9/FLN0hO+pz2ipMGdnOvZrdHedK8pDPXpMYvuik8u
         uISA==
X-Forwarded-Encrypted: i=1; AL+hErFcnXtQ5twLzjRAZ/7qikUgrTRvlKjWW+71ITsP/Dfqv5KsUc9ZzhANo6VDe6T4iZpsrpK9XVk/Hf/cNcvA@vger.kernel.org
X-Gm-Message-State: AB4q+uFIhXqPHAyEMhR+cYomOvSjbwMclwRE7d6fGykcNioGGy0/YWT1
	7VV/IQD1rNHVZT63vxGbQSXC+7rQr/MlW3PZjcY9Ht6PAZhD+Y5CqPFtaqUcPTGzJ4NYucJBg5N
	JWxbRHYXZmBXqflfeDoEgUbvPDIVJWVC2Bipof/l+AK5tlQQqZIxf5oo3oo5pddO8pIYg
X-Gm-Gg: AZFdTZftyg1Kfi63KhpIZefESMsXf6mTS/U52w3Hj9o0T5S6w0ygSTmcVnhP8PjsidI
	+0NP/5vsPcCPKyU1kBUMamj2doHFhsRuWufjK7NEgy31zNcbLd9kAsU+ccWSzGRHCTHj2OnxGFR
	sHpvfOTaZd7s8ZQU8AfwKf9S6vY191Bzu0rH/PjF+xOKWgXPO2ttiqP5akZFF4SJ3qY+1vxRV9/
	TB7ZfYr/ymjp3y01yY25pNw9OAF8L6RKh9tnR3SaAvHJ9VJVcweNDR6V9Q0/5yLBAnDJNeD0lk4
	xckFk4tWR0TQzIDqJTPtmBnopX+siEbqHWsm1XY9x3REmPpTnrQfEACEENLH5b5fyz4HtC+sxGb
	ODXL2iW4eGRdDkUMb0pioZtrLmOG+e0Az8d30JetVaUxBsdET9a2n9lkSKyiF53bFjHp6cRmJTh
	T26qF8JQ==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626190e0c.4.1797856554153;
        Mon, 21 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626161e0c.4.1797856553709;
        Mon, 21 Dec 2026 04:35:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm168416566b.81.2026.12.21.04.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:35:52 -0800 (PST)
Message-ID: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:35:48 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9FA546uIO5K5
 hyCGYrEg1zlPRVp9A/CQHv9tnxgwaYr4H+vLckP6hvakoOUNL6dPwGri6Wa7eMMuptS7XodyFoq
 8Y94noWrZMkc2VaYdVyP/J/9uH+mQHA=
X-Proofpoint-GUID: l6SLTkpMv1qk9E79cxcuFnklSevN4R-a
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291d2a cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6Opgc7LrPK51
 QPWQ0TiTCmpIet/EOLvNLqcUlJqwaPovPF7I3DHshYdLuxIYtY7r4nXMLhYGo4FbB6P85RppTea
 G87aP0UTc1WDpkl/4DWJhj+qA0QoU8yILqJtoKBAA/FbSMZOGl0ss0zNVBw3/Yo3/fm9+dH67Du
 fvvv4fGcF1yhbmwJt3PFTpw7hpbTCk9XgKPVCfAgWbtKXsDFmz8ITQQnZuB5jKFxQnNBHEgLCy8
 C0d65J8gXAhn2og4pSz0r/U36R5sXfe3R7c0Z5chZWd1eubVboCBU6fkEW5SbI3UvBrZP6ygBWO
 MsYlUyZfh2MQiuO93cUgbB8YYUbhTl01jpXuBlSOThNrhoyX8nWm90C3UMdkAfyZL/haqUemvol
 CjhNCmYB66SCecPtdc/LfqPPpjPvtp2w8Ne1XT/+rKsKM5NksJsxTzQtC5kLOGzse8WBYWuX2Cd
 46ohMXdluvgYLzDxV1Q==
X-Proofpoint-ORIG-GUID: l6SLTkpMv1qk9E79cxcuFnklSevN4R-a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:32 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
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
> Are you suggesting to update the bindings and driver? Both are a
> requirement by bindings+driver currently.

We can surely drop the -names requirement (as it doesn't impact
anyone) and use index-based lookup (since there's only one input
clk that's trivial)

For the other property, it seems like there are no in-tree users
of this anyway, so perhaps we should just add another compatible
(pmk8350-spmi-clkdiv or what have you) and not require it there.

We can then probably drop the generic compatible given it was
never exercised.. Krzysztof?

Konrad
