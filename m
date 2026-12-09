Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799229;
	b=5RjScrsseP3l+RvT7Q7wgEeDT1u26io3dMKeQ9CnMOyr+iwSkCSQgYn954ogWV18JPrW
	 01qfItBboQjPDOWpOUzNXwcNvx48QNuQGlBecH6qfeWIrgmRQ6c+nz5fFwequjGrYZXha
	 z0zAGlaRkn/qN0VrJhf/aMqvmHbdfaVBh99N3+fns+tFLVIIAiivVr6rf77Wbx5+UFQve
	 ES0aGjaSwLLIXfTUTJ57S+/n0qfhFJWla+sYpgzHIl81wb8pVvcEzbgkRge6ybmlbsKXb
	 sTrZeLPmb8tGC4y4NFT6wBmk5CbxjNCfbq8UWuWhJ4sJvW4nOtpaLSn+Z7SHR0YP/9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=;
	b=bTRvEpyfv7c0Z8pDBUeDi0bwIOZm1G7sBuCV8VDD1p3o4WDbrVArfR0Nw3vAmNdVA/cx
	 5RJ8xoAwYB26/X+eqBoQxlVyWM4GEKK6ao3ncGfFy4T0sXP0NxGYp2EEBWbbgXNr8zfxH
	 Ghr838EJEmy9CvWEzIybLi6GcucAFwHR0CWjtyNoSWBFIpIvXB+eLB0HwQ59lt6JnIUd5
	 A/INQLsyiekGlGV7HFKMrOmr50S5/GtjCN3Co2Hj70KkoNDNJRuJO9qr9djUAXU8R2qFp
	 efEyrcv2g+pp0ve9h7oAEAufvJPZNzFsoYduig/hj1UFbG4GQRyIVtyFW+RGIR+UCpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnSY67As;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LV3gtzJE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC57606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 06:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnSY67As;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LV3gtzJE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B943pXL3325427
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 06:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=; b=bnSY67As0e2Y8G82
	XbsVOlI+2qCoTarCZsoBRJqh5xFguzvu1XXj9c3cw8tpdP4wVQpL6cJgEfIg3Le1
	BHm63f5tZrwJMVZ8M5cw8GMPxGxWnDxVYYJ0C1HMDG7op85TCr+gGxsqzBnzSdId
	8iqQB7y+dvXtr48BQlRVdHvqu5flfCt/SA4l4uZ9UOpbw9IkbOZMdk4mEk08qpNL
	4qHd/5csnKzWo8V3F/95RLLTULrICGu7vz+i5FGz6KmGeWxyX8u+LkjDAUTkIkhC
	I77aX8sEUtXM7IrK+lyzmHAwDv0L6+UVn/XcxJjpvCEUflVBI+E6DHO9kPK3JTmc
	L5KZ7A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh23j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so370336a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799227; x=1797404027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=;
        b=LV3gtzJETKsTo4q360NmTvukpSl1DiacZ7XfkBRYV2JxhEpm7iSOoHQ0logRAAu3ki
         IPCut81rz17XRrTdfYTlTUEluza9dzitnCbouwTRUj7M6bBxdcX4rDCX/8rE543jzxyi
         rVnFbRTM+UWq8RboTChJqXKheb1AXoZUkHAzvauHHkKssCAA5sDE6PFZIZ+wXRWeg9JJ
         4l7n6tSPkCgwgBTrWpl6lHyj+rjRIKlE/d9+gc+yt4MMbNCDQCxNGlKEIPWnqH/i0K2l
         oArDEUK6j+yfIBbh+Ax1BcQ4xfjLnMAxYPWwehcGaIc9NvWcMBTfit6Qs3V4U77vaLlq
         /c1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799227; x=1797404027;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=;
        b=pc9+V30bnLsaU5JEBOApf9tg+9VC884V6WtH8kw2IeHWO8+TDOoWFurXUdu/A/3xjD
         mGtV0zCBkf6yUlQFM6ONl2uqIiV77xcqyQWluOh9/BmHYPgq9fEIwaVK3hLj4uIwzOP4
         oJ1716iSrUa9I5U5igAzlN8seNuPvjdJhHP+lyrYG1DLVtFGDUovlhAp7qd09GkYdatx
         16Gm+Xs5B8xfhOaftcKuKJqXmIP/ctoZ+9bIE2kF3coV7/ziKHe7v+js9Hstr1Bzq7BZ
         RJeJ/GlPIOad2dmU0tqJXFoV2Qx3zIKRPI/cDEwu7SLcDiX4u64i7jteh/v2srJFBk7n
         dV1g==
X-Gm-Message-State: AB4q+uHmNYLmIxk26oUeK/nv2Bkr6bltxktqfn6fG1KpLAkSb3Ekvd2o
	un9YnCuz2rigjL4G2LXf/EnnNI3QMc/dYGaDYMYFT4uMEux+rx1oUetZR1EYcIXdTxVwYr3y3Ny
	0E9HLotd6IHnRdFLjZP8YxOi92bdZm+j8EFHXneLL3w81cmq0evOTz5ymLg+IxYETcsxb
X-Gm-Gg: AZFdTZdwJmaSKxk/FwK7o7kALNQ665EoNpw9/9tvoWq2s9KamsGMTGw/Sj3tRy8F1NV
	qpvr8G2wbH2yX+ZkJbpO3KAf/79FN6ugkSRQXij1Fk5SATSYjbBZb2LApWy1tt7606RFfw7W8Yl
	hXAM3d8P9dffAmIV2S8+iPpZn2l7UxmtTtJXqIsaA15u2hK0Y32gxJO2Cf+idBR54OFLEG8Vjko
	JQrLd3Yhy8URTxcA4UI6NRn274XEDQiZVT9CTM8vHm3Cn52YCCjnJjsjK+k75UWEg5MWNfEAv0g
	H9L+KCgi7kTzRcidC04hJ7LC4vmBIaIDbhJ1mDZW0R1f/n9TjZsHRKgp8uw8JVWODuG95rgzpAX
	qo2I2wX+kt0XkU/K0ekCA87umc85h462xHF6dT5L8cyp8FpiWDG6Ve+B8UdgubGR+B8123W1mCI
	WzG96exDk8ZGJYPbG+Z+JS3qYx2pLB+hTZ
X-Received: by 2002:a17:90a:dfc8:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b86f6b8824mr2029195a91.20.1796799226638;
        Tue, 08 Dec 2026 22:53:46 -0800 (PST)
X-Received: by 2002:a17:90a:dfc8:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b86f6b8824mr2029174a91.20.1796799226082;
        Tue, 08 Dec 2026 22:53:46 -0800 (PST)
Received: from [10.239.96.119] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846927fasm730969a91.17.2026.12.08.22.53.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:53:45 -0800 (PST)
Message-ID: <931882cc-1e94-49c2-86ca-6679803dd547@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:53:41 +0800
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
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
Content-Language: en-US
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
In-Reply-To: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX6PPYPJNLq8QU
 BBBE3vfWiG2BsU6QuRB6Sua8/RxqDqYNxctJJNTHMUD0ueQIBV73sTmkLDs1LJCOWwIIC29Oa0o
 Pel6GqTHj2edYcCNa7+vVfH80nS5l+FjHn7GMKVHnUMoB+KCeTjPbOOKrey6QxSDsQddLnajT7d
 iSxA7TcekHMPmQ1EpkNbH9kKiQhKYfoQc0+94cPKCxVxY3N+UV8uoK7okAtL7pDe6JXgKZYorLe
 Y2XGNe9iCFyU/if5xdAPw72u9XszyofVLBk4J9RC/piFMFMC5yd+lBC2dWFXMF2Ce8+cQ+fnrwG
 kCiKRnkGzRG0fmZF4bkjgeL/pNK/lIoKuKl2uqdbxOwhhaB9CDBfJh7/3KPF4t+SNjqNHxL4sEU
 CpkKcdUbsIur/bxCchxDQyj7EUPbi3rNP1eh8+dBsmCqiWMZwwjMTuA3NWEetS3HA/1P0/9IQMN
 d1BS40iOCKZ3Px2x7vA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX6zSWQSqx1Gyp
 vq8mtrws2Y5ZVS1hi3B5YXqPi3yWHETaRWO3+Kir7pHeh2+ibfBQZSFpDVjytQBQEzyqFLeRGgc
 IXIlIoR0kqpiKYmrZZH5GMd4rihnQ7w=
X-Proofpoint-GUID: WHKWlicMFBDRRWG8a0g0GjsTVMNlfAJF
X-Proofpoint-ORIG-GUID: WHKWlicMFBDRRWG8a0g0GjsTVMNlfAJF
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18fafb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=waihFY9aRnLWQaZruFQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

On 12/9/2026 1:52 PM, Wenmeng Liu wrote:
> Add the S5KJN5 image sensor enablement nodes directly to
> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
> and connected to CSIPHY2 in four lane mode.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
> The existing kaanapali-mtp-camera-s5kjn5 overlay is kept for the CCI
> configuration. It now disables i2c9, so the sensor is controlled only
> over CCI when the overlay is applied.
> ---
>   .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |  4 ++
>   arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         | 70 ++++++++++++++++++++++
>   2 files changed, 74 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> index d0e39855e0e62ac9a7863bef122d5a595504aed4..6daad8df5b5f3800eaaccc61f9e8319092a8d6a2 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> @@ -79,3 +79,7 @@ csiphy2_out_ep: endpoint {
>   		remote-endpoint = <&camss_csiphy2_inep>;
>   	};
>   };
> +
> +&i2c9 {
> +	status = "disabled";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> index c70cd39bcb75dbb7a9aa652ee4abdebec2c1991f..b57ef0fce31d51f0a5cac8d0d2e8ac85b23545ef 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> @@ -5,9 +5,12 @@
>   
>   /dts-v1/;
>   
> +#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
> +#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
>   #include <dt-bindings/gpio/gpio.h>
>   #include <dt-bindings/input/linux-event-codes.h>
>   #include <dt-bindings/leds/common.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "kaanapali.dtsi"
>   
> @@ -908,6 +911,39 @@ vreg_l7n_3p3: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_inep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
> +	};
> +};
> +
> +&csiphy2 {
> +	vdda-0p9-supply = <&vreg_l3d_0p8>;
> +	vdda-1p2-supply = <&vreg_l1d_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy2_in_port {
> +	csiphy2_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		clock-lanes = <0>;
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&s5kjn5_out_ep>;
> +	};
> +};
> +
> +&csiphy2_out_port {
> +	csiphy2_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy2_inep>;
> +	};
> +};
> +
>   &gpu {
>   	status = "okay";
>   };
> @@ -916,6 +952,40 @@ &gpu_zap_shader {
>   	firmware-name = "qcom/kaanapali/gen80200_zap.mbn";
>   };
>   
> +&i2c9 {
> +	clock-frequency = <100000>;
> +	power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +	status = "okay";
> +
> +	camera@10 {
> +		compatible = "samsung,s5kjn5";
> +		reg = <0x10>;
> +
> +		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&cam_mclk2_default &cam_reset2_default>;
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <19200000>;
> +
> +		vddio-supply = <&vreg_l4n_1p8>;
> +		vddd-supply = <&vreg_l1m_1p0>;
> +		vdda-supply = <&vreg_l4m_2p2>;
> +		vddio1p2-supply = <&vreg_l2n_1p2>;
> +		afvdd-supply = <&vreg_l7m_2p8>;
> +
> +		port {
> +			s5kjn5_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;
> +				link-frequencies = /bits/ 64 <1248000000>;
> +				remote-endpoint = <&csiphy2_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
>   &lpass_vamacro {
>   	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
>   	pinctrl-names = "default";
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-knp-camss-4d6ef8271828
> 
> Best regards,

Tested-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com> # Kaanapali

---
Best Regards,
Hangxiang
