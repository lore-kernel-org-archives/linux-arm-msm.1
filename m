Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856168;
	b=ur4Tl8PcIja2lQ31LdUz7/JQFf4spab/DshzYqnH1huYbvBCdTZIDvui8wJbrwa0osRb
	 mzRPZAvjDV0b2+06DVEKddejHlLbdq7P+DWg6gvIchmmzAACD69zrmspseJDLctv0+M72
	 WArDlR8LIx5UWXy0W6vVlED4WI4whfOxKnLg+rtKsQsRgnUqTBuVodIcLazPsMQipeyi+
	 WDDjORYfTvOwR9/Q9+cNvZVsmmBbnSeyWciBAGmVrJhc+WysD9OCOlRKKtqs+mLYUs7vt
	 2K+1UXbFhg79JYOV110ue8p6/AWkYBa8kV1Cq8PP1NJ9nRt4xqyiAwnLDSkAA1iyjUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
	b=uwvmrAPuZZNzv+CPlIL1k+yN3eXc9LoZUGDUsGpCMHW4GXmjFn7wx4B6s4fPWV9kYpBc
	 O/E6JUoJpJ8INFbFS9wlmRRJkqLFvLvTF1+MPzxJ0knrri62OAgoty8xxVElqCWXCCHz0
	 fe/0W7a6fmY1gxk2sQzXiPVYTcehK1Gkya1StPM+StmmMGS9RUsQ4wYdnCEOhTlQmvgMK
	 aMixk5nMq3zrIu8SDOmnh2eVcqse5ZAHM7eijJaZEu+zrdUOQGVrln4xaOTqAf1N1TFvy
	 ZKKrq3K/Jq1S/oyWfjGj467Higs1ZqaTV2lh5vppE0ht5oCyqczPvu4JpXekoNFsajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DF1606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DF1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVHhH1886818
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=; b=ncr31r5aHr9GJDcd
	tePof219fmyyKfZl+S2IoeppNDYszEvFmr4sR+DQUl23D6DQ8LWSBzsCpdiedkqs
	r+421mRypjUmMAASU6OEvGJq5ZQ73y0lVisB6i/Ji1fA4uSVyGZGPF+KP/LEwi9u
	w5ojYXV6klFmPojfddxkkhUgkuWkhm/1u+6yFNcgzHrdXnqV414mnbLwZyUTp7jI
	onS51LWkDIvQzMwQDJB6uehvoTSaw4HFBP4f2croOAP14JJV7BAr2eLaZhPieqAC
	H0nwlScRB3oSz0zCLyT5rkMMeEAE2XSp6raQcA4v262RIyieP9igtqBg5BzSWubc
	sZoZAA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgnb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:29:26 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd835c9fc4so110945137.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856166; x=1798460966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=BgiXVKTsEt/6QCxo2mgLFVgjhsEDpu1K713RZsSpr3s2/DhhRw8zITjA/JUTWPuEYg
         Hqz8GR/NwhfnrG57IwsrHS+wxZ5VUyaQIHc+V6dCn0iFbAegEFPSSlBMSBCx8itADrIG
         RSY9xW7yN8GJFt41CBxunPLxxM2Muwk+RAJ4lwOmbndDDzs3motWMRRJoYtN9rYxK9Jh
         /rX1BqbC/99lRlBC3p5SueJmePa+SeeSPVG6IZ05rwKGIEV/K0zqA1n5z3S2UwYiU5t0
         2oJI5m67J+VERP31iv8sWn8vqzV+3kY7zTAK1I/RfiboW7z33BmQ8/F/Csjop4ZyaEka
         9Keg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856166; x=1798460966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=ISFoGC+bEEfuKTuBijEMr2VEWYiKZAWeZvXsQWyRscWqckNmutcslGkc+8XVlMSrZT
         Mzbc2IO8+B5HyFULFYj0dUWCNOl2CktgRHvTuVcT8bowlG8poWf2DmPlZ3dU49aAchj4
         BmW/8CRaZBCgYquxXnhAMKklvPQq6xFcFZ9tCOzRCGBShCOAs8iNKhfSCBsee3RunLEY
         X7Rsy8zqn9PN7TIdp/5G76ZIEfB46YpEVBN2zaPD1aZHC5mLZoWZRvlpivYVhlbykpCl
         h2qyOAMD6kAo50nrrimBENgLRWUYTFsG8+HSTrt5r+nZ/sOObnGvteJgWV79WU7oppkG
         LC5g==
X-Forwarded-Encrypted: i=1; AL+hErF7bbCm7A0YY7WeNJDDn597i7slf4MGp0uletlFD48wfMGqR6+IhuRcHQhqJpTb2T0jDISugYtGlSjdbQr1@vger.kernel.org
X-Gm-Message-State: AB4q+uHshV3N+bJvdSg8VvMRWcyFwxwrNkJE8QfBl7SOsAIvr42T34g9
	aZHC9PmX5udvmjmWomBeqJQc0maH/8xO1aaPccaVfndbMQKAHv6djCZmYF62hIRQl5tiT6guyZu
	zLCKEFbrZLqAFHG0039WWq+EjA91o7UTKqDtF9L0lpPtPZMhMg3uH8r5QXO+ARgQvvRF/
X-Gm-Gg: AZFdTZeui72lfs68zFbZ9cIY+DLj3LlnJ1k4Lb7PPob8encMk0PQwmJMLPs22AxCZIJ
	0nZ/7EHg2NeDy/7Uz6WOSduCVtlR3rXaeSlOentnk0t45zYmalOaRB5RwUz2nGtFdTijJjAgMcD
	s89w/3mWx4wuXL3oCFqavFDSJmrJldavzfVsbBe72h9UeeOMpswGIGHmsmJvAZBjS2kLgKNb45G
	6JaKZjESti88NuNzB/I1DopFcqKY1/2dqR0QqmRkvWHLz9/TQuIuXzkEnxQcrj9J0yXhc7E7kQ7
	YS2+7jH4acI4xnDBivn2kHBu6nS3TPNQbO39c4aEoDpxosCWiWISi6vrXGwe6lZjhwGWyun0+zu
	Xf1VQUSZwo0Ox8YtHeWhNkQcQb0ysp/pQx2c0ZZn3bssM3bFlW2hZFG4uU9o+4QkFP/kFY+d79p
	rd/UTqzQ==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880586137.0.1797856166211;
        Mon, 21 Dec 2026 04:29:26 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880558137.0.1797856165741;
        Mon, 21 Dec 2026 04:29:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm166756366b.19.2026.12.21.04.29.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:29:21 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b291ba6 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=PxcQtNsWjO9aFy6V7pUA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: BYR_Gk3VwSe7Iv-uSmNIuTty5xYvq3Tj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6Z73zmY6FASw
 S6jlMyBBkIunoZ6AS0fMKXIszL970gGRCxI+vIO1W+pVAq1S+HpM69KS5mVHOzlCWHmcl0Bkyrx
 XQOvcb9OwazkHCZ3cEMWdCHLRnXPcxDv7yuSCD5+wb/R3DrzJJYdoFK8ql9N+Gt5NUBrhRZR6o/
 vsJXZI/1OncYd0Pb8l41CE7Q4UTCYPUehviUd7oKDwYtCbnemTLhGVkCl+/YJbfRWsqESfq9WgZ
 Dk7KGuvaNfC4IiSJkiivHpnIgQK104BrUam7k870Oj1/gIZGuO6FKNMcDhBAcubpsf1MT4XMiTZ
 i9potaWjQWiOuSN+ioc5hV3qNPt4SuWghbApbsKD+BakkWdERwV/u97l9Mz4knfrk3Vxqn/Eaou
 fbR1rAdLGUinyCjh667TDg48THYU1p23rron5cB2aCCZyVjUOu4JvqfyiDgau8WPzRWfPQrgZRi
 e4h+p78qjxMHWTIcVsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0HLdnUeAA3V1
 1zrNSqyJUTlkxlKPjQs9gqT6OmUmdNtgW65p6bXfXy2nBCpRfLLb+QJMjWurcyZxYV2IUTOy2Pn
 gZvrwPpVPV/ToEqlRA5pZmw51Odeww0=
X-Proofpoint-GUID: BYR_Gk3VwSe7Iv-uSmNIuTty5xYvq3Tj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/18/26 5:39 PM, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> index 565752af2204..b846af3f5ec3 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status = "disabled";
>  		};
>  
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible = "qcom,spmi-clkdiv";
> +			reg = <0x5e00>;
> +			#clock-cells = <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names = "xo";

I think we can skip the -names here in bindings

> +			qcom,num-clkdivs = <1>;

This should be a hardware fact (# of instances of this block)

Konrad
