Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989037;
	b=W+Aieh+j45sJWF21gsL/wBpIXGWnqxecIGVnDQNetkjaDohYTKzhz4hrhP6axqGgVxRt
	 gASI6d7+RC3/jhWA2wZo6/A4LyT9GVlKH0kuajl3RrV9E5dAKLE0YkQ6snX3OImqTPWTO
	 Fd1TTP/0eNlUAljKMZNNy5Zq2H5HieGgtam383wYU/D1YCRJwGrV+XNICpSIiHrChcpQY
	 wOgRxVzX/mtuBFwPDS4doXPwFzIKLTEROv9Osr5Sc1Uu9n1XbX2rSpySfAVyHZNus0EVC
	 5ZSqcqGQctjCWhrM41on6DMJmzecgZNHUrFrHDtdX9RNGAfrJHkwVTkBAD/KkX4Jm2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=;
	b=qCfmiYr6sQyuCgy4elqQ1kEyqzF6+pw1Rtv+0IKhPi2agv5zsJUbOiBBC08sD2LVOtz4
	 Il2jjbJOtPZVLqLbU1P/L5kSay91f783XTuc27IcFIieLkQzPplXLa0cFaFOKY2Jotgtb
	 E3rHy9jzOk/S3/EiTaUosdvrh2EeSzLQSkl+PAmcdXE+1VxdfGjG1tr8c6KQg4MAzJsK2
	 SEgOE3ocxlTzXBSVTYsB7XtQJBEnOWlScrcB/YxNxy/kAr6+clcGVsrywNaC/b/8MEACe
	 8U1giG1dzz5SOu6X4YQkTpeIkEmhKNhg3K/bsL4Qr9O1qA/5TuGsF794kSwFHHKHV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3je7Hmj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XX9zMiT9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F99C606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F99C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3je7Hmj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XX9zMiT9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pIoW3882523
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=; b=T3je7HmjQs4pq7Uz
	PxcHtg4e23Dj2qEipriRLWyXQDXb7dCbYhBjBiCgJLSX+wl+XyJOODmDp+Pmlehw
	pJ4K3nlEp8cUApToyM+cq8ypdYH9+cdnJ9fdRIeotgaEyqfi/Vwoea0jqNvVT/hH
	68AjpIlpRHOht9AaJFCK6CyazxHOT24piKO12bFhAtA3XS86AUxgRjCuoPvEnVXb
	DMzC/pIQJiLHpdUXF3FFDLM5zNuczjTKMAbPtowIrTtY+plBFx3WYRdDQFMxhbYw
	h1EbbCe3+dRmIH8xMgFCPUucOAIJ+hjOgnwqLg2lO9HjPfZQsEy5T8AGEQQ76oJC
	fbPS0g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv14hf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:37:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so2768791cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989036; x=1797593836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=;
        b=XX9zMiT9u7vHX3GoW+3eiKjpYPB9/owpN7tDSgW7/FAQbxp4I7ZvlPwY5+t6Y4Pg5P
         +hbztrxObJUAMaovgGHt4tdt2GT1eyRLnNNo7tl+44JZEOtULTIKx4XU03l+DshS/ke3
         bJDJS063ehIEHayM4dE/QUSFfM23tStKzj9nD3zSybXbV8Ztpc5q9xQUCLJUAjJZugIT
         xwDCUJ/VXT+GeAbEewPa6R/IsaH6F4ce4pANU7FfJdMhld41iQxexZHs0odci68be2Yr
         1aXc2BAcadskXJDGEg68Scztx2aK8KawhsNVw+zSI/itaDJ4g2wNA/kulAqKpEBnM4GU
         dXpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989036; x=1797593836;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=;
        b=x2T2lutbdT8r2+Sb6eoCuRe5vK6W3x0IUeZvWAuFU73IrXt0DaaTmmW06fxVD5GsMk
         u+oGTT4CdTbUV6IVsTG4cP+tWhOz3DzF/+/HbHUvwladkG1nV1hRq9n1Bs6qIbN2mKaw
         NXDS+CRv4b317sDYLvgoaF185Ef8FSdHyLkxS6He7vVdiFZsIp4nwuP2hP5/6R/2airq
         9KNzqMTs8Z1l5GgBGjZ8grJhkis+RDwy8j5/xs36aJ1wT/JEDpv2QRIz66O98vclZo1i
         t9u2Y3+fI414gKqX7vP0V6NJ6+5/YLpdo0//DwmaIrL5Z+jhMrPbzd3/AYB7OaUrWifJ
         0wDA==
X-Gm-Message-State: APuU4Z8qI1AyPbChOvxvlG49kJWUfLs1wqYN97whrKIxRkvILVps2Zvz
	yzPbNSVVLE0pegFaDHCVru6+t5GswS7EgXAaMToGuUX67eOa6fExzLSOq6QblQFUhGfJSqwqvnP
	9eUkHs/aLLNBVQZr2L1Jx1cmY7zzOsBU6hpevf7oOXwECqk/T17pOkHa+2TAU4ce3ckem
X-Gm-Gg: AZFdTZeRmCIekkI54mTLxmFKxh9TSEbhkizJBOUc2BaOgSl1enwyuLuIuRUtWHAR2v8
	a0BF0xkXTB8BhopUryDYzrzD9Upk8cHBGV3XaR9IZ2wZ1td//8WvgppnuihYJLBTyRkRhwPxLoz
	4MsMFVsUZ9b3Mkx7MtMJKHW5Mx7E8g9D5v1CdBtlRiqZhZ0a0S1f38t0v36XdWew0YqJfY0tXwB
	TvLiBIrrTTVpOdorgySr8g81V1hSsJC4ZLglO+mROlsn2E96NeV1pZZN32L069dAuZSjOFS5ga6
	0a2dtL7LZDUvdB+GRHwRAsSMFYwy9Nb4I+TpiHxTwn923V+0LTsos4YVw/Wen5Oh3/hEW2arkBg
	rO2ii9DTwuYhDbfzXHmkr18pniqxRgXxFTASoAia5XZji0oY8efGnubc/mdABVFYiQiRbHjA=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr14996061cf.3.1796989035490;
        Fri, 11 Dec 2026 03:37:15 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr14995301cf.3.1796989034756;
        Fri, 11 Dec 2026 03:37:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bca720sm70413766b.78.2026.12.11.03.37.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:37:14 -0800 (PST)
Message-ID: <c06ff9d8-436e-456d-834d-dc56c5b876f3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:37:11 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: add TSC2004 touchscreen support to DLC
 panel
To: phani.akkinepally@oss.qualcomm.com,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: D8CL_YezGe8A6NFbYRpgjUsFJ--Jx28Y
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1be06c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6Oj6K70Cw7J0h_k2oAQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX5CAXCzmjfQl6
 MfcuGMqzp1JCVgO5eJY8ZPsX74s887QbgTDFd4jii+7U9mRvKwY2W6dHl51ppbMXSUkoWsy9PyF
 I1q1NkZY9ZvaCgnFcFNb6dCiGz6yMZBUNW98tPQc46k8ridJSSAX8NyN749s19WKEKCv6f+hMji
 S7FCfiO1ppl1jORiBVQS0CRNCPklnRz+PcRjI4uSvPsnqry+ogsm28xJmAlsWuIHlkvCJkV9Y9e
 EGVrUXsTbALsPHVvOqPNKwsOPYUImyKghdl/j1ygvI/hF+KJLdGaow035lBGsOga0VF87gp5z0A
 ATW6ybUsu1+GWt1uHLO+2Ey2ywHJQPd2FDKo/rJ06fUCghBNhp8FOjWPIYcE76SED/Ky4NzQYQA
 ckYwcv7Usio60pNmj/bVlJKGKwwA9oxAvj18m9Jjr9mVm/01N78vl9dwyn+6nXXORtNV5/CgOhz
 CgTCCzuSDQBJfCf0bvg==
X-Proofpoint-ORIG-GUID: D8CL_YezGe8A6NFbYRpgjUsFJ--Jx28Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX/Pq9jqfiUvb+
 ZVm5NDwC0kQowXrep3KzW4e5Gs8kZa4kjrVL8Zs/04jD1qFQjjShaVg6og76pVmK4MfOxRADS6S
 I2c8iTskr4WBm8psiLkEIfc9qZEsM78=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110046

On 12/11/26 11:52 AM, Phani Sahasra Akkinepally via B4 Relay wrote:
> From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>

The subject doesn't match the expected style (what board are you
adding that touchscreen support to?)

> Add the TI TSC2004 resistive touch controller support on the DLC
> panel overlay so touch comes up together with the display.
> It sits on i2c4 at 0x48, with its interrupt and reset on the
> TLMM and a fixed 3.3V regulator for its I/O supply.
> 
> The touchscreen min/size limits and the Y inversion are taken from
> calibration of the DLC panel's resistive touch surface.
> 
> Signed-off-by: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
> ---
> Add the TI TSC2004 resistive touch controller to the DLC panel overlay,
> so the panel's touch surface is brought up together with its display.
> The controller is on i2c4 at 0x48, with its interrupt and reset on the
> TLMM and a dedicated fixed 3.3V regulator for its I/O supply.
> 
> The touchscreen min/size limits and the Y inversion come from
> calibration of the DLC panel's resistive touch surface; they are parsed
> by the tsc200x driver at runtime via touchscreen_parse_properties().

This paragraph doesn't bring any value. For single patches you're not
expected to add a cover letter, since it ends up, as you see,
duplicating the commit message.

 
> This overlay applies on top of the DLC0697 panel overlay, which is
> listed as a prerequisite below.

The discussions on that series have stalled around 2 months ago and
they doesn't seem to have been restarted. What are we supposed to
do with this submission?

> Validated on sc7280.

???????????????????????

> ---
>  .../boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso    | 40 ++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> index 2542abe59d34..c254af0f4e7e 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> @@ -7,6 +7,7 @@
>  /plugin/;
>  
>  #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
>  
>  &{/} {
>  	model = "Qualcomm Technologies, Inc. Shikra IQS EVK DLC Panel";
> @@ -16,6 +17,19 @@ backlight: backlight {
>  		gpios = <&pm8150_gpios 1 GPIO_ACTIVE_HIGH>;
>  		default-on;
>  	};
> +
> +	touch_panel_extavdd: regulator-touch-panel-extavdd {
> +		compatible = "regulator-fixed";
> +		regulator-name = "touch_panel_extavdd";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-enable-ramp-delay = <233>;
> +		gpio = <&tlmm 63 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-boot-on;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&touch_panel_extavdd_default>;

property-n
property-names

in this order, please


> +	};
>  };
>  
>  &hdmi_bridge {
> @@ -75,4 +89,30 @@ panel_te_pin: panel-te-pin-state {
>  		drive-strength = <2>;
>  		bias-pull-down;
>  	};
> +
> +	touch_panel_extavdd_default: touch-panel-extavdd-default-state {
> +		pins = "gpio63";
> +		function = "gpio";
> +		drive-strength = <8>;
> +		bias-disable;
> +		output-high;

Drop output-high, the regulator node takes care of that

> +	};
> +};
> +
> +&i2c4 {
> +	status = "okay";
> +
> +	touch: touchscreen@48 {

Drop unused label

Konrad
