Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030553;
	b=wme8W8XPdWzY5NZIVn47XcyfDmHeNOriaSl+sLxxxmeVNn4UkwvgbjS7LodU52OLIgoP
	 HKrkPQVirlrkg+6Viq+yRG6yiRUTKXLrI2IFMvBtE53lYp2m/Og5DqS1mL80Jeuochlcl
	 1es+Z8W/oclwdRL9flUyrrGRM9VHDPP/Y7opEgl+vKvYm3sMuD1/X59YvmuTwhx9X0ait
	 et82IVDkBq7SATCpo9AIa5SgyORtbGPyJObmWUNlYmMSZHPbpJrSY7GB8V59qXIduscMy
	 AjDkpf0fVJH/wS6t+lohFxH2D1N0TM7pANJrfdozQEzZYlil8uagldhMx/Wsq9wSdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MDtKfJDpIYC7stENAZSyFIWZW/uy10vmKaYrjjEVdtQ=;
	b=UPAK9QpsDMU3u173ZcCpEOToHiMizm05Ktk/m/z0Em35U9nRKJ/foxbT11CcDik3ymO5
	 esSfvT2Vx/qW1osMjqQyHp+eHGdGI44OK2xvEy3+UjdkikSOIa7/BjuBZ0uvaYcHOQ+uP
	 +4SJh35dul6ZrL4Qquw2gCHtAihT2uS6Oo38zO4kh1IHDuuikdpGG3ZVfIHUA1me5rPTM
	 jy9MwD0zA5GzksCsnIfzLYV0atUwMIbv4OzInFNNv6LXZmKCKwKmiaxkaCVHkaRSviMlF
	 944yxKOym5aB4+W5SwWmA4FdE2anoJZs/6dxFHjMz8NIQTD8E5cUkaPfzORZrAawY3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WXbtUye7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IXwL7RDV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB562606A331
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB562606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WXbtUye7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IXwL7RDV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9FvN82341244
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:22:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MDtKfJDpIYC7stENAZSyFIWZW/uy10vmKaYrjjEVdtQ=; b=WXbtUye7yDAR7+GC
	owtGrTYhams2zc3pPV0XljNlVDnXmDXw2VF9j1ZwYi/WB/cwcAKeB6D92dI1F6+x
	aDKbHBm4FTQfzFGdU1RNyG8UxulpfRtgPpYmDHxK0/EIWc5+MQSHcT+bOttn19c7
	DG/E8olXalZ/IQC4fP1HMXZgC+51jVisSi6SV5usQswytblauhfK0zTyVYPAvXkN
	Vnvm5jTX8tXy7EZKuQyZepQAWckhKWdbLCJUPUVYJeMQYjRSqJLoa6B2k8K1KqE0
	lcr1cZzXLypsFPygXcs7HZWIdswsq1nhGt3il+r68H9MdT56IRrBv/B1hKZ2qcSf
	pmIbvQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r150-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:22:31 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so5949997a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030550; x=1796635350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDtKfJDpIYC7stENAZSyFIWZW/uy10vmKaYrjjEVdtQ=;
        b=IXwL7RDVnbdtjuxALA8Ms23qsIS7AJ8cFGVUXoFdzLwDqsflih76ERzIw/iPNRS8tx
         uiK3X0FSZC4QujETWIrlAeYQSkRSuhzP0GDD6sEO9mmK58lYgHmRUp3T+sPnE3IeR+h0
         lAyOkD2E6HDqKJ4udbkUQ/gMu1e21As9UIijP+C0mRmErNEKPkDkm0ZHADuvZ49dX2Fj
         /k9DzCNElAwSb1ELfkk+Pu/5Xw6UuRJZ8tN/fHtwKz6LlLjqpnmFRQgktuAP+hq6izAe
         N/vbRvCR3uggvEdDkuWfQSpXP9FfW57O2tTHsrDW2xWL10zTphqboL+lziacz77/WENE
         uVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030550; x=1796635350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDtKfJDpIYC7stENAZSyFIWZW/uy10vmKaYrjjEVdtQ=;
        b=AqkyxfmvWAd5BPstLBANGtrCf7NHhMjFT2RxUylEEgRjV6A7bHE10+0utT/a7r8YTO
         e/1ryBRTp834KgDkv5+w4t6XfCEOJvPuzN9HyEeFnmtRAtxiftbUVYBJYEuuozkqPeoP
         oQnpF5k7rIUdnRZk7/90hEFjjkqNUSY6bgyrsYhDerkurunLQupr08Fv4SkbCviuDoPK
         1GUxNFK7QDkvplXBQI+eim6ri2rPsZmnD2NWRWHpj6j7yZC8z5BArjZGx6sQMaEPaBYr
         NHpwnOXnaYMavydAR4zEDKqPC3cnnN8cFHTQtGPyZPsqupdIwRbhT0sSBgTBeFUQogHV
         gMTA==
X-Gm-Message-State: APuU4Z/n3u1oUkgQtt+HcGSHnsvwVM6WNbzIn0h3oTdP2OuxpKulXgWh
	pSfoN9NxNMadGw+MueQuMJEHW8WOEp5wHBPdxnaEv/XglatqDhD3Ip/g8cebNNl2ZR9tNhrex2w
	YgAk9TxHUNA9obvLscYK+FCyfJlU1ygWRbZdjrAph+okwmZgEMdZc/s2yHQHEwodvq1KO
X-Gm-Gg: AZFdTZdRNAKeX+qe5BrrKLACvADhWL8aTzibRkeoQOoeEhZUPQY+eyj16QIdQfXIfsw
	ON8dq5t0/x+I6iJnLCmiOSC9nD94C1aRZOzO/Njb4z9WPjWDwu/mqfidRu0Sebxnx5jQD0DwQZ5
	ctOVaMo9Rz2I8QiT+VkQ7a9UAh5bhHA0YVFZgDPdqHAhOudwjKYldZogWwYrwdWXbZqG4K578vD
	aUG6Oed3ii0WWzIiPlaFNYb/Vu/5XtmHpaxcDc1/ln9GOMO7zC97wAy6Fh9O5Nu99tPdJdUyFjx
	CQC6eG78PmJXGLLOxtky5mIkwnLP0mxAIvyvRgHdJgEzY/+WBmSE85lbMYOwrgpNLXOHR7c5zEX
	jcuWIqHls7SQd/4PkocKOJwoNiA9+mynl1SVHq2NROmH5ibtHyz/2P1U1pASLApXDkQqLhyxI2s
	HO
X-Received: by 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr291455635ad.65.1796030550074;
        Mon, 30 Nov 2026 01:22:30 -0800 (PST)
X-Received: by 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr291455375ad.65.1796030549591;
        Mon, 30 Nov 2026 01:22:29 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f11770df61sm48838585ad.53.2026.11.30.01.22.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:22:29 -0800 (PST)
Message-ID: <fc643ae8-1fa6-4ed0-b5b7-c73f77647cb1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:52:23 +0530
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
Subject: Re: [PATCH v8 04/10] arm64: dts: qcom: x1e80100-crd: Add ov08x40 RGB
 sensor on CSIPHY4
To: bod@kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
References: <20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org>
 <20261127-x1e-camss-csi2-phy-dtsi-v8-4-2793b8e5138c@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261127-x1e-camss-csi2-phy-dtsi-v8-4-2793b8e5138c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wHJiYXhebBD_BP3LY8JjIbgDWIX9hNMH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX6Ckz+j5w+tLr
 rjSnXZGyWdeVqW6Y19oucmOwkP5wb1kToTR9j2MVZYOMUZPKxA8WLocBGI0BJT+L+qdp+5IiJBZ
 D9VvSB3ZFesy0JhVWeEBbybV3tpUXHo=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4057 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=7bkNsZ07kEeckao9TO4A:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX08e9HML2kVgK
 Mt4i8KC/oYX/3EN3WiiQbGraaYb2IrGqc6fHv6GMoiAZU7AM03KR99JriSyHzNumwSNgp4V6WVh
 TMEBX7sk8K+CC+OLyDskEr59u60mVb52XmLveVExu3Ia5TAP1rynE4ujRC2CPPIq2C+XdtCpyTg
 vT40P1732GqDw4cYV7G7QfMIKuYi8yyxjA1kK/9jOmmjdwsICK1OG8X3BV5cWZpx+d5yKzGy2Ti
 PHEpP356jT2hMN6rEHRUzfxO+EiHC9oqOGPLvMWFTcZXc8QLURESOOmBl6rdR9Gs5uJJjHR/+ww
 dlp3+4yJln8t+90NX4aDYiAVKy6OKIBflvTj/X/rxsQH1EiOrEXIJB4TcX6uSiujze9kNAN+fOU
 k0H5ZNFJNxVvU4+jTDhsNkE9LdT5O6nNWzX/MEyK5qpgCwwxh2rMFIkTlBWrKKQrI95eOC3u1Ih
 AVF3mHwyqecUOR+EReQ==
X-Proofpoint-ORIG-GUID: wHJiYXhebBD_BP3LY8JjIbgDWIX9hNMH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037



On 27-11-2026 19:57, bod@kernel.org wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Define ov08x40 on cci1_i2c1. The RGB sensor appears on the AON CCI pins
> connected to CSIPHY4 in four lane mode.
> 
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Reviewed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # X1E CRD
> ---
>  arch/arm64/boot/dts/qcom/x1-crd.dtsi | 82 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 82 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1-crd.dtsi b/arch/arm64/boot/dts/qcom/x1-crd.dtsi
> index 71c819aa2d43c..5f66e23e694db 100644
> --- a/arch/arm64/boot/dts/qcom/x1-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1-crd.dtsi
> @@ -6,6 +6,8 @@
>  #include <dt-bindings/gpio/gpio.h>
>  #include <dt-bindings/input/gpio-keys.h>
>  #include <dt-bindings/input/input.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +#include <dt-bindings/media/video-interface-devices.h>
>  #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>  
> @@ -933,6 +935,70 @@ &gpu {
>  	status = "okay";
>  };
>  
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy4_in_port {
> +	camss_csiphy4_inep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy4_out_ep>;
> +	};
> +};
> +
> +&cci1 {
> +	status = "okay";
> +};
> +
> +&cci1_i2c1 {
> +	camera@36 {
> +		compatible = "ovti,ov08x40";
> +		reg = <0x36>;
> +
> +		reset-gpios = <&tlmm 237 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_rgb_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&camcc CAM_CC_MCLK4_CLK>;
> +		assigned-clocks = <&camcc CAM_CC_MCLK4_CLK>;
> +		assigned-clock-rates = <19200000>;
> +
> +		orientation = <MEDIA_ORIENTATION_FRONT>;
> +
> +		avdd-supply = <&vreg_l7b_2p8>;
> +		dovdd-supply = <&vreg_l3m_1p8>;
> +
> +		port {
> +			ov08x40_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;
> +				link-frequencies = /bits/ 64 <400000000>;
> +				remote-endpoint = <&csiphy4_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
> +&csiphy4 {
> +	vdda-0p9-supply = <&vreg_l2c_0p8>;
> +	vdda-1p2-supply = <&vreg_l1c_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy4_in_port {
> +	csiphy4_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&ov08x40_out_ep>;
> +	};
> +};
> +
> +&csiphy4_out_port {
> +	csiphy4_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy4_inep>;
> +	};
> +};
> +
>  &i2c0 {
>  	clock-frequency = <400000>;
>  
> @@ -1585,6 +1651,22 @@ &tlmm {
>  			       <65 1>, /* EC reset */
>  			       <238 1>; /* UFS Reset */
>  
> +	cam_rgb_default: cam-rgb-default-state {
> +		mclk-pins {
> +			pins = "gpio100";
> +			function = "cam_aon";
> +			drive-strength = <16>;
> +			bias-disable;
> +		};
> +
> +		reset-n-pins {
> +			pins = "gpio237";
> +			function = "gpio";
> +			drive-strength = <2>;
> +			bias-disable;
> +		};
> +	};
> +
>  	ec_int_n_default: ec-int-n-state {
>  		pins = "gpio66";
>  		function = "gpio";
> 

-- 
Regards,
Nihal Kumar Gupta

