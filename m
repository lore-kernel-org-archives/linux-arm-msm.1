Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210310;
	b=Mo/AfWQEOSve1pPXM33/7z3J7wj+vrY9hsf7HhkMVVb17G6a/g6iRO3nBWhck1TFQ3NN
	 ZercsdUjNDJlj/KtZ/mlf2Wr/a7lW4yLHL2mF8OcCbhahT4pYPvWyq0BtBhIN6dEJ1puP
	 VA3gUf3uwdAgIRbWVoiz4/ay/z18KT9lZl8cfN/dznHjwJZvAjaKgrpxYpjCyxmQA2ZjD
	 vRLQJk427gX83Vt026rxgKki/0Wy8Ex29xlFzjy70sIM0g0u0kLXDtKj/LFeKD5oNnEXm
	 acvNqiKZz2l6ZoLoqfgLUvM1rF70LYCcusjt8uhwTYyIYdVAdZYvqgwbwSCyI0qvUTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
	b=Ra+D+huK9a2t5C+Sd4ZTnS4GiDz2TJz4swhOXBp3PdeeJmuFNjOHsnb423IQR6StlGBw
	 DPZ/fo7j5oG/Wtx/QPsRWE9gD09Ebea+p91dC7BCnCuBVIAt8tmKY89QRXqTiJlKzGjWm
	 IyopYcNHCRJiPTUgBteF9c3K7evF1Rb5ziPxZIbD4yVYL13lRkAi4D/8Mfrm7GQum2kqn
	 VUf+QKB1/DF4BVi3bXP1/AmlNL79EfQRBj1j0acLSTzO2EilWMNTairjZDULmHAqRtJIs
	 HJXzVEdD7R2v1q9zgYQq3y09owwwe6a48pyWKMGTStNv5C0IcQEEZsRx2DC71Kts1Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Lsv14/L/";
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81C1606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Lsv14/L/
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so309395e87.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210308; x=1796815108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=Lsv14/L/c86s76EIhEOB2CloKZFDQHQnfej3N+dLrTg7VQ4rXtpKa9eQWITk+k0QnB
         +ziBYSpzSTJoUOiKs90x6fMxdQytYJgz/kabXggrQdZdFPIZA/j0mx6wxvPygFc/CnsK
         wJ87O4NW7LFP7ibucxmNiTvtCGX+fplGbK3IOH7VFZdeSly1GFI7b/b2TwkQERlLkX+i
         2/n5tNxFxCiyijLLBVkzn7r3+8OQnu9tVlfLaWWTW170tql0MlN3DVyCMkfsfKP2RCau
         1C5MjNlBZ2a5eard8MglnClmtFXX80+MYJHJ8/2GAr9DgZ26Jbb+1gFr+Glg5tFEx4NL
         OsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210308; x=1796815108;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=0TduH4YbiF4BHeoRL6ifH07ydNEdxEQKHVHKI6qmJg9IHD06ElbcdruLj5SsfCa2uc
         8rRhFx4Hxy3Q2EBjTCYIoxRLqIgGsz1hIKQ4B4UeQmbOLtllxqcIZNA9PI6ZbbkgosjU
         Ol2lsaxkLuxN1FU6gNn/CIlxwN1U0rxYDf8vsQFOKlAnesBZxLdACSbY1OfvkZGEP7Xg
         xSVxU9vjXSWQpRLgH4zLRf3i4DvL7aUR2GvcQs+u+gJ+LupZg0lsVpOxOKZdCUG7jOHr
         t0m3I1ac9m0QGr36GV+0BX4LVQSFdDG9bdKo5Xbc+b5MbuJ9aaqd88REmKop0xZrwreB
         058w==
X-Forwarded-Encrypted: i=1; AL+hErFR4BxQlAO3qQgGI5qgwtiUcaj6JTXEXMWO1NIxFfYXZLnBiOtHvAwknMHkfTLpu0hxNO7K7XJD89aL2FPS@vger.kernel.org
X-Gm-Message-State: APuU4Z++e036IZFu2zvMCd2YhYXQ+hX4OKTccbwRZRberE15hYkAq1/s
	OekuTcOMHEaw3YU6ZnThnRYZEVZLm4CyrIQPyhWTSloYszx7eZxAOl2I/rtlwRvn95g=
X-Gm-Gg: AZFdTZd2qCty36G4ZuhoaXzonGBcvpaT5ikVtUvuA6IASy66xdqWiIsEEelSgP2mhu7
	x4p/7SRtxD6BD65EE3AjdXE5jwDRKS0tv6AI8/ycI/ITS1aN7agN8TU9DQNhQA6QjfN+EGNgVVa
	OVkn9BDJKGU3pBGHebRpa6U37MloKpF78Uo+PZFdcq+a/aZ0Fxf9NR6kPeByRz6ko8V+6ypQU63
	t7LPuyRwEcitqBo5+Ocn9ao6V14FT0gdrzejCLSdTTgtNUQ56fl1wEKxgjtM8TWjpOEI8mMqLBC
	FiyapVBz70vzcVYmW9ZBeL5qnLbmy6Je3nxPkNC8x11rRXH7akl7gdqXwnwc4fKJQ2B3EL0IXhA
	wvzbrd883bJnewQMm+PqbVypjs8OKubNkOyjfGj+Dffi9I5HqnVKKrZ2nbIi2d5YfRwDLGknqST
	cdAKkLjWXFidxIZbmWdHqRHq0lrVHYpM0wOaNX+b5CHKFR2rQvuPdjexzvXcIMOoWQihuZPnN6c
	0lh+nYPzoXmt9zT0xAwrIqhQ6uuRefZL31vRo2OIPMH3AA2m7pLTeDjZjkeEy1ZAks2/C92RbHZ
	vsOJ7TtdALLfqymw5N9XMdCpApvcw//RtEsOEIT2Jxkpg+am35klYR3jO6LQWShsf7kwmuLyYpV
	+ure0It4=
X-Received: by 2002:a05:6512:1151:b0:5c0:62:7fc3 with SMTP id 2adb3069b0e04-5c1bc7ceb5fmr16920843e87.5.1796210308110;
        Wed, 02 Dec 2026 03:18:28 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf33a96sm9868484e87.11.2026.12.02.03.18.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:18:27 -0800 (PST)
Message-ID: <da7b88c6-8102-487f-a5b7-8cb83f0995b9@linaro.org>
Date: Wed, 2 Dec 2026 13:18:26 +0200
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
Subject: Re: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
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
 <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
> bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
> at 24 MHz, is powered from the PM8010 regulators added in the previous
> patch and is reset through GPIO125.
> 
> Also enable CAMSS, CSIPHY2 and CCI1.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> @@ -6,6 +6,7 @@
>   /dts-v1/;
>   
>   #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "eliza.dtsi"
> @@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
> +	};
> +};
> +
> +&cci1 {
> +	status = "okay";
> +};
> +
> +&cci1_i2c0 {
> +	camera@56 {
> +		compatible = "samsung,s5kjn1";
> +		reg = <0x56>;
> +
> +		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m>;
> +		vddd-supply = <&vreg_l2m>;
> +		vddio-supply = <&vreg_l5n>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

The same thing about the sensor, 'data-lanes' property is fixed, which makes
its description redundant.

-- 
Best wishes,
Vladimir
