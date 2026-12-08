Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730293;
	b=2FoShpOLznksGt66PuvCK5UPoQD33G7eHyPlQ6J/Zzu+5Fv6yma4Rq5ZzgHaetCKJgBX
	 s3bBnFTKMvbhtUu0hAgqexLf3jcMcvUcJAPxj0yw9Rf26whY89Cie24VV/SIsP0QqVvog
	 emFaPeaXKAhZUYxnoizy1iGiX8Qw8k3ZN38Lmd9Lw7lTo+pcY6A0BERdzQr1325uLS77x
	 J8CymXG18WjXwLleCohPMduvwSDsUhrSR2jVOHQIEAG8KKnmmnctSSSnSUPt+POhG4ZTx
	 yHJAHJXA74I5kB8jrjEDPymPe2lYP7SnYgrLyl3ceMtctrS5SjCGpQeeEJAhDcB+5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=;
	b=glyJphLsE3FW5sn0Sv1CImE7avMtgla84Z3kaVRMYtR1bKfg4Q/g2rd2Ivpsv56h/icl
	 GtdqaN4disvOgBE9CDE1E2GXCwAhnGgV9tu9I6eQtuGsux83LI1amMKtWXeXSRv0yynFW
	 h8fGnxFJ2c7NDRas0RAKLG1l151bDG7C2KAGCkGu8I14Q9EljG695SKSjxLllh8y7G5xM
	 HAowkIuS8RsMqSzLnhfvXpcZrgCp82jpIEUXKvACiu8DQwkrKE7Il4lauE2VWm3diXzLJ
	 CGrPct1/bAKCJGAUx5VaQGgyCmzpymqzuQp+nBc79NMaCHhdsI7FefysJUCujD2Md5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBiZlQbr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bivz0Nqa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBFB606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBiZlQbr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bivz0Nqa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQXYL1986759
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:44:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=; b=OBiZlQbrKfxTnh9X
	fLanH9BAQ9NVfDAngpyJVRYcZf5XQdK+zmNrWs46XkwMXODHfqH9EQkIdbabYIGo
	04r0yOumU7mbm6HJ6C3oPVMRrya78g/27PKflTRYbiHI1TdTjLpkpFwrbYhFYTxp
	q77aDOatwJaoAUj77ilYlkvYAdmX96XI64G9FmRQi6grthcDV3LliHbSeyeAkJq6
	Fm9BJSMqenLcv/zIux/bqhYIg6lXY6QXzgjkAWWqkJYJK5bRxOXSAHZUHgsVyoqG
	0S/bjNGKo+q6oLl+cWmktXyf6nArDJpw6m+IPwkdadWm4qe2tKsfGN2uLqjAe3be
	1KbN5Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8wf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:44:52 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso5942759a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730292; x=1797335092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=;
        b=Bivz0Nqawr3j8B25CApt5KPryv5BWFv5O3mKjjr2PyCAm1cII4VQBgl8/KJZaKm3mq
         nvY8MDYRwz15i6fazax1KfyseLyaxjqnBCs2/nC1sXkWtQcbXeSVeYqJPyVKFRqxkKlU
         dmoNCXn3UbA+s989rbD0S/KcGvNotfCQliwRspLzg+tknJPZcfeJShlNH4x8005aI2Wz
         2BjaPuFL7jLO7k0uAkcMFZ9i9lxjeLekTuakuGXUQtOXaKZJpvag0SA9sHWgHfood9ud
         Y4ktxnBicOEEfxsB9bCyzOzWfj6G6Z8ozw7u23TTwm+wIpC2c0bHUSqpOk7gSaAOc4LU
         frWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730292; x=1797335092;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=;
        b=ZYFZiYZ98e+TkYXjDX0/9XwFFeVqSsV5kKdip883AAFiQngn3bQFGWkjwg/RtqGZrj
         XviCwDJnrj/2qUcseGOXONFKtTDUftE9Gnd3gFVzQG/AaVK+Pc7GaAnlnH7Rsg8XUuy1
         I7YGAdd+NHoad5hP2bvz6VKSuPVWDJ4/KA3qhrb9wFd3f8jSmovx77oiTub9X/pALRZ3
         4NLorLeeEgDVylBowiszyixMnEFg2CALfhoMa9L60RWC4MqRnrtT8uaXxianyzs6fzKz
         zC/6J9xLetd0MYY17g1caqmM8Qu8jiYs0/s2pzCSrDQBBP9HcoAHhuzxEQD4KYMMjjie
         y5MQ==
X-Gm-Message-State: AB4q+uE2TP+evurxd/oX61/+zuOd55fYpzddjcs3i0gTc3FQ1f50uEDq
	KOf+S02tjPUphVduh7zjJij//kHwyDj0et1NE/+JDQ4Z2nSAxR9SGvzJg+oy0OePqZceFblnnLs
	Z+0B5b5SIbzJi/TI9s4a+yaKK3qN9Mie7fu6QDodfhnnti/hh9rwrr0hgi5EiuUlbFtol
X-Gm-Gg: AZFdTZebwfeUmc8hxFcGwzHNJkjQsKp++AGFos6SX/GtJDlKEe4SPMyS42gThm9NauK
	CQrqmroGBjy+lrL56IegyhEjVAfd5sC0l1JzyUet+VtYFq7DVZTgojQ0FMSjBkZVw8V5fFElmGd
	zeapg17ri6TYuPdo/pZRT9Elo0limApyIZ6J10Hnf65zbCabqJUolZ7d+zh0+CWwqeuw7l+gSKr
	XiKQnp0AdLCCXm/oRsPXDSthpeMpU9kDTDzEpCKu/G5JwUy1iPul6yDZW36983IEImYLncVSBKE
	Lo86Q+/2X7FUjOfxLwf0gsFOsppqzNiBuqT4aReVW7KvB4a51m1pKa4WM73LxMd8NOHIrWdtE2N
	VD8zONLBGplt2yjp6dgrWDvGKUk4EPdxFo4AoZuAur8/syOtvVML9lnc+EVQdqtmrlQv7ua79wm
	J2
X-Received: by 2002:a17:90b:4485:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b5e0653e51mr12255607a91.23.1796730291805;
        Tue, 08 Dec 2026 03:44:51 -0800 (PST)
X-Received: by 2002:a17:90b:4485:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b5e0653e51mr12255570a91.23.1796730291234;
        Tue, 08 Dec 2026 03:44:51 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4145546a91.12.2026.12.08.03.44.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:44:50 -0800 (PST)
Message-ID: <4f271333-3797-4cd0-b7e0-47bf3bac5c51@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:14:46 +0530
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
Subject: Re: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX5kgLAApMVgPc
 Cym8Pxf1zRGHTjlJqyaq5C5c/WgIfQo5o9j+N7910URZ31XoGpPmlzr8Bem1l7yzEbFej4li3xv
 s54bOIhLfN3eudIkzCDLxokhARdjg84=
X-Proofpoint-GUID: bj_MuMrS5EUrlelJX2Z0QlriJcpB-b_P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX/u6KzrKAk/Pf
 eCYAZeV5pzOHltREDS4WHJfD6kDdZoAb6928a6qv9vxEeDzhOvqF+BEOXEercqS4eCxxN8NfWu3
 c/BNVfqJSqkW1JH7ymbUvPyMF3PLtnkYmK3eQkfLYKOpX7uLUAij7BsaQ4B7g9ry4ByVgqQyab2
 /1k9PeAII1VxYMtaD+9TuHkCIBKFPrYsXpuT/YVgMjWhY0lDC2wOKsTStwjc4FQYsAJvSFnQmpv
 7VCnRdaGhsh3y63hkv5QskDS6l0QsDY5v1JebA4zs8s5P8Eki5740HQliPSBuCpj5GgHWT9bXC4
 cZugppcONDBEJqrOrvkGkeTczWvv9IdkKrWI/b16vNh+tkTZeZ0RyXXjEBz92ZYz6bhm7ZQJkgt
 HcaSSfNTn9l/hLq2HQKFaK8W1an78/bNhqGQo7LHCqD1lvbJQYjhVLXOHc0WBGcRUUvrtE2Efg8
 W6S+KGkShDx7M1XYaHg==
X-Proofpoint-ORIG-GUID: bj_MuMrS5EUrlelJX2Z0QlriJcpB-b_P
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17edb4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=V9x7WgY4WYd3fa2gO4QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080039



On 08-12-2026 15:53, Wenmeng Liu wrote:
> Enable IMX577 via CCI0 on Hamoa IoT EVK.
> 
> The Hamoa IoT EVK board does not include a camera sensor by default.
> Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
> Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
> clocked from MCLK1 and powered from the CAM1 3.3V supply.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Feel free to add:

Reviewed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                  |  3 +
>  .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso | 76 ++++++++++++++++++++++
>  2 files changed, 79 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 9072da5c38485a70239c41bb9499dc505907361d..d2ca8e9ecd5d834b0d37a6585783e18205b5736e 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -34,6 +34,9 @@ hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830-el2.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb
>  
> +hamoa-iot-evk-camera-imx577-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-camera-imx577.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-camera-imx577.dtb
> +
>  hamoa-iot-evk-edp-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-edp.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
>  
> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
> new file mode 100644
> index 0000000000000000000000000000000000000000..25ca2b208e49501533cff00f0d44505cf8e92fa2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
> @@ -0,0 +1,76 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,x1e80100-camcc.h>
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy1_in_port {
> +	camss_csiphy1_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy1_out_ep>;
> +	};
> +};
> +
> +&cci0 {
> +	status = "okay";
> +};
> +
> +&cci0_i2c1 {
> +	#address-cells = <1>;
> +	#size-cells = <0>;
> +
> +	camera@1a {
> +		compatible = "sony,imx577";
> +		reg = <0x1a>;
> +
> +		reset-gpios = <&tlmm 110 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk1_default>, <&cam_reset1_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&camcc CAM_CC_MCLK1_CLK>;
> +		assigned-clocks = <&camcc CAM_CC_MCLK1_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		avdd-supply = <&vreg_cam1_3p3>;
> +		dovdd-supply = <&vreg_l4m_1p8>;
> +
> +		port {
> +			imx577_ep: endpoint {
> +				data-lanes = <1 2 3 4>;
> +				link-frequencies = /bits/ 64 <600000000>;
> +				remote-endpoint = <&csiphy1_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
> +&csiphy1 {
> +	vdda-0p9-supply = <&vreg_l2c_0p8>;
> +	vdda-1p2-supply = <&vreg_l1c_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy1_in_port {
> +	csiphy1_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&imx577_ep>;
> +	};
> +};
> +
> +&csiphy1_out_port {
> +	csiphy1_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy1_ep>;
> +	};
> +};
> 

-- 
Regards,
Nihal Kumar Gupta

