Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210692;
	b=R/+NgXKolqUxdkjXRnqjAbU0rGEoiyP+gNOQJcC7Id9kr9ihlkHnJkCujgs25TgEojYX
	 6b9AwyXbMmziC5Nc80GrI5xYLXDonll03ydnM8Bzy/R19G1mOn4Sn5pAR3SnoXZHx4TSc
	 wMQ8OXVVhFHHU5bInGWF4p5FyUcB/qmQDSauh02Z/RLBkF1w9MyrflRt2H8TpC2/xoolg
	 Bt+VGGRyMgSWr+PZ75YLm0S0wiBcd5cKKbBGEd0uano0mhVPVByLhw700z0zU4x9FX5mi
	 xAc3lyu7BJqEYpez8zPYf9No9S6VQOk2MzG8W7Qf/dAtUjwMMWnINao8RvpFDqVTRqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
	b=gnkFy56iGr4xa1tl/n8rC+2QwErDZs9q/BnDOhI8MFlXFK9/0k+cbEhhCQifrbA4+sAK
	 2abeExmi0qnhUGPkDQz7wQnlt/Hx06YFPS8u6TawTrMeYQPq8j1JR1VKust6NWY5Y4TbX
	 rAxtgL5zJG1cmJWMkV8AusVkCI7QrJU5f1DM9d4AnnuPXcbZPV/4CSWkDWaTOvuRFDUsN
	 0IzPEIsmWo5kZuOujT43v2VjEQvGSdrVnFP+gHZy53uvy+4gyseqtHbs3VJDnqSEi1Z2X
	 QV7mhZNbjSgpo4fqn4j4+iwNJCCzT/zhrWl1ctw/iRajB1nVvKiamW21vYmElsSPHzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=avtSUJXF;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AB8606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56AB8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=avtSUJXF
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so10664961fa.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210690; x=1796815490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=avtSUJXFlhLm+zYzUqX6tLIiA/Jzw4dQbbVXnkbg86dqRIzVk4mTmZqrJHKXeRoxOa
         bR4yr6z45e9FYgncY36RU1Ypku2CZ8IgCd6VrGWt1q0MOfATeesQt5adbs1EQNxv2NKE
         Q1YkT/4BTP3SgptopgFU/bPqruHdQb/a8o6wh1Xyh78ij+FNjGqUTm8dIm8XRNVOsD+i
         piQ83pc3/nFIp76CmDJDIfuHDPETlGmytyz8ZqQpIFEgOqLM/TRSJVUiO7SJhLV2CefH
         eS7QLB5UBxXwPAKcfjK9cD1uOAuSlhbp2GOpT7qKR3UjHlvKDzOIMFYi+tWfw6qvQFXB
         XW6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210690; x=1796815490;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=Kt25ZdWHX+cpjCSD6/AAi9Xms9l0onUt67bNX90GF4aHsTgh+FJxIMlkYDzzAF/CpV
         J2M+iHQoGRxXgXNiR5GrcT0cPnEBvfDhRTTaAFWpvhQHLfpISC7egF6gDv5Zo/L6bCbD
         O9v7qd2VAsZAGFBf70iGI+dx8C6Qj2745ibIGfwaseu/1I0iqvSljiVYQYEOEung6rcj
         lPXqft238yaBNIA7Wu//1GV0q/P+AjDCekLWleJ7W1K6Qr+lN4HvOEv5fFjyMchHHC1B
         yZzZ5psA7lW4Y/Ly0DOHXB8AQMctvzZrCKqpWoR+8K7xKy5KS7imC7kRtuPziBWoqm3T
         BiPQ==
X-Forwarded-Encrypted: i=1; AL+hErH3a6o2C+6W98DsZkXnA6hnrRvg4XuHfO6Uiz+LsVa1u6sgv67uk59aKmt2VDQ7fcWJcJWApTvTkhGgu8jU@vger.kernel.org
X-Gm-Message-State: APuU4Z8jG5a0dbALqgV9c9gjqUUHXZW9cVs3oB+hyaw/CkLwcwALC6sD
	BzGzV3I29N8vEtCWzcqJhTPFONrHe/5PJ9CCuG7CzMKEwOFAu1+ICYBPJ5+rXLxaTZ8=
X-Gm-Gg: AZFdTZfenjz7a7M0IExKohWzX1cnaIh9hbxJ3u/4l77AKQeQkOHgyk6VZgdVVcJy2E7
	kXISp/ric685p6oT5WCirCZGWafbDm20evK7UyNgJC6+sZoJ0H1+pD3lr0WEyTtlxWs2IKFPjuG
	jH7A7e4lI3b1ewtzzan7ZJnR7n0XlvUqW3Y3VqSk7+KGS/qAEdfLUSTP7FL0QDzUKHtjGAGUCW6
	RiXoXj6Kwie3rxdqIMOiNEJDrQgMnYl+3SzzI1XPFoosD3cQxAI9W+6l2Ztg8prsAvsywT11dSS
	9qyixVmzdTVvSpOk3iYliM4lUjWetUdKmimI5AwxG38YO4LEJo1FXfZwk2NlTTSnrao1LG0JwFg
	7V8PFV8CNQAxWFBkFtLCdN7eykulB6ly1XLIjZoXHlOkGyGjlfsHQTq0eNxQMIl/zljiqVFhPvK
	b8qINq2VMPqzSqiQFsSrsuUjKdi4gcfejAyMzMeL848mJHTXmBd4O5wdV8gUdAwghnre3paDtiM
	nZapZkkdgu+AxNp07lROCZEVNaFWdTyE036wJAZcMdiB9u0+wRCD4DQYAHp4FhmevaSiwf62uRp
	MEUFTPKnkMZNFrJC2UaBwb9qSNadMwH9WjK03gnPSZV+dJLYn4WDAXXI9WL5bSathexbje6dHmN
	RkUHQBVj1SB06fEt3doa4RIBOu18=
X-Received: by 2002:a05:6512:65c9:20b0:5c3:17a6:7bb6 with SMTP id 2adb3069b0e04-5c317a67d6emr6805767e87.5.1796210690485;
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06d1efsm10026438e87.72.2026.12.02.03.24.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Message-ID: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
Date: Wed, 2 Dec 2026 13:24:49 +0200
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
Subject: Re: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add
 DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
> shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
> uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
> The overlay enables CAMSS, CSIPHY0 and CCI0.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>   .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++++++++++++
>   2 files changed, 88 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= apq8096sg-db820c.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= apq8096-ifc6640.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs.dtb
> +eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb eliza-evk-imx577-camera.dtbo
> +eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza-evk-imx577-camera.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc-imx577-camera.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs-imx577-camera.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-nothing-froggerpro.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> new file mode 100644
> index 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> @@ -0,0 +1,84 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy0_in_port {
> +	camss_csiphy0_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy0_out_ep>;
> +	};
> +};
> +
> +&cci0 {
> +	status = "okay";
> +};
> +
> +&cci0_i2c0 {
> +	#address-cells = <1>;
> +	#size-cells = <0>;
> +
> +	camera@1a {
> +		compatible = "sony,imx577";
> +		reg = <0x1a>;
> +
> +		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		dovdd-supply = <&vreg_l7b>;
> +
> +		port {
> +			imx577_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

For instance note the difference, here the 'data-lanes' property is
justified, because the sensor supports another option of 2-lane interface.

And even here it may be removed, if there is a match with a selected
"default" hardware configuration, though I didn't check the .yaml,
if it is the case or not.

> +				link-frequencies = /bits/ 64 <600000000>;
> +				remote-endpoint = <&csiphy0_in_ep>;
> +			};
> +		};
> +	};
> +};

-- 
Best wishes,
Vladimir
