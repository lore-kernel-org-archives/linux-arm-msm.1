Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209366;
	b=PtfrxB3FuvtMICHLq+OLu1ObYCi6NsRYq3FSGQNrhsM1/OoO04MK3DJFnKBdTRS0dTB/
	 oBQjErfx1bQYyoGLThGj7O6yuKP5ofC5WChmzwHQlwrEbqOr7WdmVxp6I476fRcK9qW09
	 2go5vMNM1dCltO/jdwaUd3/qkp6WA2NAols9suoO12tBrfG5KJiNbI6UwjP7evrM4qr9Q
	 dyKjVXazy3zwIaywoLR1YcYSjV6jEKlIelli6PZr+ZYqCqXHl11GIij0YGK7JyQNQzVr4
	 ULPGU2HGWBB0A1ZI+Bgl+9NlLnhUPCxTd4Wfq6V+AcLkYkqxaJU4+BTWWC1tkX/s9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
	b=aJr0F/bXt8xJbyn0K/An9cHdqCB8Q/yl66x2etdBsu8FmDmTQaypmxlIKoB800Xjc4ka
	 ZE71Ze9oSexK9PT6Z2eCbIlKR6sLzZkSzmcjBfGriKSump7c3NmKFbIKmxJyD2ry/FXc6
	 ATQUh+aXTDk4Ip2klFXpsu1lQ3riRB+KklKMsSx+JwfwqzobUniFdxABfFWbFe0IQ2keU
	 NeZ/do+DerQnuGx3if1cux19KOKQwefnGqa6Oqsb7lRQ1daZavfxJtFfELBicM0x+R7Xg
	 uzdjCbcPMMP4onPk0WTy4j9j6rusNKdyhpRkv0YlEupThyPyIdOMKg1HMc7Wcze0L2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD58606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD58606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1146757e87.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209364; x=1796814164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=mShQlvNYinOK3DXfB/u5nTxtcyVUY+eDE80sEL7oo5f+3JeowuGwZqebN1+QxqlKP3
         RsMs69gp9F211+xazJElmqMsHILebYDBlLvGPNIhUFwn8UPe7azJkFM+MB1YY5TCajpz
         OXhzYlsWf4JKKNYQWbTiuPmKxtFynLkWTeFs/YX6HgUI21lXhsnSxyNhvUyMcFnMa62m
         rNALvSkE7ckKbQEytjtj/sxlPXYl5suy3/vGohxVrGzOJfImMH7blryo5qwS/4TvIvWl
         PKYS7iZQCpbnicfmgKMTZ/1XE0uDxGcSDhecF7S8MC/mfW6DW8qUEgeqam4Qle+c8zNZ
         SI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209364; x=1796814164;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=E/AE7X4Enw4apJyf1eYIaRwjvaULcjksX/XFZzI0V5v6CYSXEcVJCCcbhqmfCsPS98
         CYVDE1+eC5t4osOuWKORaC47TCWOier81aDZvTSd4WI1q0HhhPR1EaBHWnMqNx2YANms
         9BW811t2l/ClVWtsOhCSNZ+Fninn5oN9ee9RGLX1mgEv+ZrwAFyB2L8X8UV6GXFUjNNI
         XF0aL7ElNjpg82JZRsiKrTqpZQeqw6fGh03zzq5gj5px2YemzPz2LoK5DW6l4OohwyV6
         7GyQieUg7g4b3HutX5IrRgC/ujeMb2uAKAn3IztyuYn058cGU78TJA3C+vuO8PcNBzT3
         A65g==
X-Forwarded-Encrypted: i=1; AL+hErF0xqJK0nr49cU8Xpp/vdExMQaFx0PT1HiLjYGBQwG00Z4asCfFr8Iqe6Co4WtPfBtgJkQOXOtCTtWh76kA@vger.kernel.org
X-Gm-Message-State: APuU4Z+wwAYL2VIvziqgYLT9hViTNRHPE23jCi/m2itt4WRzDGCZAqmn
	JeyHZ9U3AynFKyvCLIe65yZ9F5iEe1Bad2yekAc3k1CRFVW3KeR+STFpsg95rvfmd5Y=
X-Gm-Gg: AZFdTZdbya/XIAzbbIl9sBuKR2hNJi6pJky9puJfjNrXVf5IDT9RbkWWqcU2tE3buZ5
	CzQ6mGaIoiUFXYXHpYwdGHO6gpNx71Mtoztx5qy/WDVWJPpzrGpkeQWskAaaRB1ZtJj+P89rvKi
	i8X47MVxW6sS2/ht1S6NKqiIXV4TLSyIs6suC1dOUby53Ued5GDBsqPhOvOM/lR5w7NLYqAc3RK
	s7ME3HSXI76x5QLFc/68/11+A8fViOFjF1fyNo6sgzmiYNwzxKqC3TgYbMJ6FDT6naDxzjudlTD
	EBlpSFtAwYRC8qbXRNkWj6OtvDra0ovrIJ1lPbdtPpcEBP8kNx9o9fpvu94AwtjSqaQG1rOBDbj
	aBXOpaM0YwRD+IaVH7tZmi9CnImHUR/tc+G5WWDcJ+TrOjHCxltD4/CJ9kWtuVuOhOvQ3QyXz9v
	hcARI8csaDCH+No6M+9Tevgyqa1SvOQKwznmvgWj1D+ng+yBXOaRqJN/f/jimchY6408wnZ1npB
	j8sbzX1eKkOXUlrKzxl5lmA423vfUmgWs5fX8zaHo0RsLwHsiReJuvaG2PO1C7VcZOj6n8lQ/Yx
	zikRsIw3kh4VsH2Lyb3SOJ1/Yhab4i7Bc6dHWBkWL/CLu1a14PYF9VffNqosISz1LqJVE/eq9kV
	gIvxELw==
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id 2adb3069b0e04-5c1bc7c5ee5mr12051349e87.5.1796209364198;
        Wed, 02 Dec 2026 03:02:44 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd080528sm9539954e87.83.2026.12.02.03.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:02:43 -0800 (PST)
Message-ID: <3bfe318b-2222-4bae-8358-057565f06fb8@linaro.org>
Date: Wed, 2 Dec 2026 13:02:42 +0200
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
Subject: Re: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
> Eliza so camera sensor nodes can select the MCLK pin functions when
> enabled.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 186>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio65";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio66";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio67";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio68";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio69";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio70";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
