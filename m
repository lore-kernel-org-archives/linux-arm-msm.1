Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209277;
	b=hGDzTA0O6F0OMZ6Hi3S+aLRTGpK0uZWGKQG01j+t7zBeG9aIxxeT6pr6yEWBaxZXlWgL
	 v8xwd5NIaWvXE3vL18HfSqb2H7ze1mzsLsaAx9rgwGyYx1pvCwKNE/z/yayheRZ/I3V3+
	 pWrYJoD/mKlbTC0HK1CvI9hI7IQbWJYuyms1Fk9+ktdZrD+R6BX31dRnEWNvo/9UyRGh1
	 VhP6IXVtFO2lqA2nw/11ORqHD4Z/8kTmYVrCRlmYRA+P+6b9ry96ZS6pTs6D2OB/dtX1B
	 boEcNuXbACbD/YeQCBd2vX7ysgAytSeS9U+MSf/Be4t1bQ5DsZ97/C4q7/H9P9yvMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
	b=jHmwazu/W7zJFVM989aEBoi9Xm5SctmBQsy3GN30WnZanl/4gvLTfFEVJJkHaXsaYiD3
	 ya7cMBfSFNYPa8yl61fX2vTtZfuKhN4XXDLN0g3fx8Bl7410p+PAYWtqnqY9qxK9G8OYe
	 muLg6datEDeox9IJNW7/v1m7wUPH952Att0u3qX19/wVP/N7gV8B+fvd2v1UpLM+rcmld
	 aKQwH/9NXl/6yzsPdXVjiNztffJ/e8kmBZ09HDAzmZmHkVB/JAelukB+hKEBka8Pkdo/J
	 E03qeT643dxO/ygfBGUdcLlCFshc1QiWhaU4FxSCKj9BHFk7EkHDkx0oL8iXL0uC/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="s+1bgj/Y";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E80A606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E80A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s+1bgj/Y
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1146594e87.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209275; x=1796814075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=s+1bgj/YuhUeU5UfKYAcsVv8hFOcEy0lPclcHqTJKJPo4BxYTqHz/op24/75XSSet5
         wItOl68X2fGBt6biVEXxhDIZSwWSav4lCfX48Baw/m6HF+f8ePLFEETHbM3Gf+TtWOFj
         JesgS7waLqVKy8FzhfrxD2M12oNlZquB0RudZbbW11kEpPBix8inAn/29H1qnvViRInZ
         xcFaGLpRhBN9vwWrv69k9zQ03qOpAOkocM0U+9YhgGrxbuVHfv8S3dNRnOWKvUMtGy+F
         GRiHm1rlXyYYTbuK55LQ+A+61Vfw+wP1g2/HKzlOkyfIT29faCuFzJbYyfz6Qwp7RymI
         KYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209275; x=1796814075;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=CxkIQ39YrNuNT1aRPm6aL2B01beya8nwTPVriwMZyjsxnMWSX52iASWEcf7F22q+JO
         hV2DuC/ED+XFs4X7YKCm23AHduj0jLAfgGK4vpYngdtZRu2onW6lbAEKOisl136p2kSe
         yZuE8gd3iRODhVzfRob58vdSrvoTSPFAKR26w7aWlFXF6VgmXedwwSQbMzc7T7nQTzbK
         +jy14TwjwDW2t+E0dhvknWN3a6c4TlAJZO2AJloaF/wKx7UeFr9sBppx6M5l76GS0v78
         fzCpW2HdDg5mykTi5k2SGk/yTp4sMUs12xMqeRf8YWvee9eCi+V6an0k9A34V8/c8fnf
         DQJQ==
X-Forwarded-Encrypted: i=1; AL+hErH4o2002x0fcRYTmFqOikI/a8PWFYBQnMkDMnn8GnEgkLfDAJsulEe2MRfrFz+DZ6C48tQ0EQhxtwUElE2u@vger.kernel.org
X-Gm-Message-State: APuU4Z+lh/gJC/0YDAhPydui+2PgIehg5S3rIPM+H7o85Dm65WlSpLnk
	iumVpIjci6XRaNaT91o56/JzZuV1DEtP0JcEcmzrO9E13mELDbF3uB0DpxxYQ1JDlFU=
X-Gm-Gg: AZFdTZfcV22/gSdEskZ0BD+++ShXQ1uF/HCNw8wotStZd8TTTppS57ubHL5acefo5m6
	6t2yv2DdzMXW8BRNxPFpmSJlPlsNo0LUTrfO4Xm83Yh2zI7RMSX+up5cwdDny5PHyhkQ5Ah+tBN
	jGDstLorYU57TSUoKhxOkXCAxfjqVUmyoCBs5zrZpd60yTdb+F7jKrST26mZbp8LPiemSQ1xq21
	9r66kF/C5jg/NsKrFV7TyxiVHqHfgP0ZDStpnf6kr4oqCtCU/8l563hC2DiGvNvzlY5wCOUfSUG
	M85pC9KjGbUbOR0YtpqcZfC3e86NF4z/4qRkrAvJZFdAZhmZyFx6FsHwfL+NPy+F20PbYa1gFiZ
	ZnvUf4QmpnrcwyIeUYFw9/3OEG/NWIt0wwpJefthzHXKDmRCZqcL7cX1PgTC6cHeUeqNOEMK0zA
	n53NMbq3qNeYcNbpXHex342bvcQTW5zMPhSqeGEcIGQI8/cmv8eplDy0qmyolnrvk0j2nfXsvGp
	ITfyjo4ZmVCfTDi1Y7NIsHDqZ1cjjECpmfT49RRsNV98ddL3+jLJ2aXivo/s3WDXIadamA1Frjx
	yo+SsfjwM/yAfC/7840CbVpc+hJJuUKQuaIRyo4hH/+n4YmczZoBY+l7GobYTiFVsc43DvtEmR7
	KUM9pGO9yXP1pzi45fbZqXsXXtiVf
X-Received: by 2002:a05:6512:2514:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c1bc57989bmr14842979e87.0.1796209274517;
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm10027783e87.69.2026.12.02.03.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Message-ID: <a623c7d1-cd5e-4eec-9bbb-9752cc896e06@linaro.org>
Date: Wed, 2 Dec 2026 13:01:13 +0200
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
Subject: Re: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Define pinctrl definitions to enable camera master clocks on SM8750.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 216>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio89";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio90";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio91";
> +				function = "cam_aon_mclk2";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio92";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio93";
> +				function = "cam_aon_mclk4";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk5_default: cam-mclk5-default-state {
> +				pins = "gpio94";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk6_default: cam-mclk6-default-state {
> +				pins = "gpio95";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk7_default: cam-mclk7-default-state {
> +				pins = "gpio96";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio113";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
