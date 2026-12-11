Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985005;
	b=ywn3hnkzw9xVLcdSRPuytSOXK+qBubflVCGniVwCq2YPtM8Liqg1bFP6+jaSzxCT23Uh
	 S8OZxC+xfMAlMUt+CY+6LHhdh6SD4uplFKKz+LA+MFDhBvjOMigFPT4xiK9m/04EDnxjj
	 kcGcOVruWRksoeJVuu51GJfc6YqP/omiTqSGWR5e2rE1qkhQJX6n84gkROTYUL13gpESs
	 5g57rSABr446XkTJHRh+ijaa4TpFNYZng2PajwXXA0dd/vzzdnvLS0U7XGiWP/JIYXbnV
	 t84dbK39Q7wJAyq69i4g3kutPWnhz7WAC1pncYmnf6ZMwPAThZUXcdBwzd7/u+TQyew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=;
	b=0zc/P7a+aYLgf+CqI/knINCieinMoxjmxRoZaDkaCiujmXfGTP4BT7THslmkxjkWqYQO
	 OG4In+IOv2hfuTUiEq5QXc0WDavoaQ5vQBVdswznr6UiNpum7fudjA4u3adHqVGMAQ4dX
	 X4lq7Fp+mqjwpb6Jxjz6irRJlzrsZnjjbii0aI6Ac3lKMqBiawLDdlOILEN2JKGWmYXjk
	 5O62lJUY6UG0az0xVYtZMVa55Pz1psFnJHqWK32EA+zEX5vqtKEmjt1Y0dLRkim4wcj+e
	 5SkA9iwog8xLaQMtsTOmAAKCpUjXEH5ofSuYmFJn462IWTzZCGve4LljWE9yh56am0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GGlw7Hes;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDvlag0Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DD0606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DD0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GGlw7Hes;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDvlag0Z
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDET3115235
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=; b=GGlw7HesOdnrZdkJ
	IkkZ0ckgw4INgmVYUqRGYaeP65PXxcF5Y6VGgArY6SdXY2K8qAJtaU2QH+fgzy5D
	iMgqVHOC57/Ei7YqSVcN3/BrCzenr7jSnlMfvwyDP8xXwgw5CaOJczVPqgr8/YfI
	wC9QP8P/mqEc2dKFAWHGo78zLFBt2TfWVMB6+MQ3tYzsaJSt6RvYjXKWRX3BOQMm
	z6oL6F44VD3fE4QNjTFhg9VnvFnM/xCUE5QFBXHzTF648t8ys1yDrKvrbN07xaMH
	CouFLX1ILx4ABPhd1EE2HgXTxW0DOR7oHHSnHo1Z+nym9csNoGLyi0GqX81X59GG
	cpxQ0A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjkub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:30:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso2271421cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985003; x=1797589803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=;
        b=UDvlag0ZshJ901yPXcqXFAP6eeaTkkELUqFmB/fpKbNz0x5yyqgcdE0HF2YOvHWute
         WBnLoP87dT07sLj02MWaWWtmwlVrk1ZJ5YELFMA59Xa4fEKwTk7r8arcaex59A8NkPcm
         qErtiR+fuwsis12r6LGk6z7+Vn1iq0SFtAiy8WPJQpOTrXnS5YWAIgn20fv9OJBvks16
         1zb+9dB5zvBCjnf2/G+6rWiPYL1xTCn+TtkxJ2whk3gnEQobThePsYEG36iBb+HI5mdi
         C2YhsaaN9lb22MwGQgDq4cXYCf4iISie6lGXf0VPYSRIyAcF8b0rtFMYfjii9laJoWt6
         ISSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985003; x=1797589803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=;
        b=LPywpdVy/SVcva9/BINflDLf/Du5kMYEROPTUYnwkr7KmLoQVxnP5vJCn5+e7deMvJ
         9cAXjZeFLYhDeGFFJygr/HFT/ooJkrh3KUg7EnLPClq0FcETZzT6wOcZoaD3zK/Jcvr5
         oMMbzPOxC/xtmKFzVAoYD3oyC6BaGkVzh2D0H6csFBbEKLL5nI4jSL7raPQxx37X4taH
         dZSVmc7GDr5unbZhNRd0/GTLKgkl99nghJki6L7BWGBYTmm639/+lCuT+BE2i5fldwIY
         M0AI8HPBw0YBxlaqqjcaDcenJAT3WDAtiAhV0sr8npLsKAtVkAniGvgrLbtU0zTu87qG
         9ePg==
X-Gm-Message-State: APuU4Z9f6Qtxjk9aFmXf9F148xiN7+CxdEC5HJprj4ge7XHnJjYft/ys
	lEPRtTyUCg9WqbLKEGVdaB4i6kK7KpPnIgO5L2ABKFXVpUgN8EDZDayrRERH67Bh13nz5O4LytH
	brPkNxiCxFr5up94KjBMeeETlcGTaEm1cTHevZMHpBriPxw8bF0U95c+WEJz5pBXz1wwO
X-Gm-Gg: AZFdTZc7iV5ecdT6g2AB5HYaUcRXuPW/PusjTMPtLbNLSTZLf7CHkt5QHKV6Otc1AIZ
	J98wpNQyzprGfRU2o8W8eP58sg1gQaJmpX/qLLIxC2E4nofz7ErGJeaq77ttGoZZp92uXZAp8nR
	w3+GtmBb1pNKOBFah1qcncz2q7RAttvRZa5HfgBo9aDYQOfT9mp8g/VaMdDqwe8+aDunyo2Uk32
	P6JIun6ieHXPXx+UA5HdQ9QcHj/f1ij4cVltUmJsbQHlVDro/WxjgeMWFWNtlhQhZe53YQ8XqA1
	4aTTsrLjmPYMiWZ9AkzCYg4I4srL7FOD5T5JwKC3lxr/4JcFPWspsQlFiYHZVMKYoRbMmm/5HhU
	VOOuN3C5BDMEVhkQWHn8qndqN8v5WjAOfGAeAI8BGliFgoZ+cZ+v5IPIZpFbUOQJb8X/mNgs=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr8833871cf.1.1796985002579;
        Fri, 11 Dec 2026 02:30:02 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr8833591cf.1.1796985001995;
        Fri, 11 Dec 2026 02:30:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc751dsm64416166b.74.2026.12.11.02.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:30:01 -0800 (PST)
Message-ID: <2465c88e-cbc2-4979-877b-fefb3a6d644a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:29:59 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8650-valve-deckard: add Type-C
 connector
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX+DYxHdXc3m1K
 aFDpBfKFuPfcygbhI3l6eRnayfEKn/f/oM8HBaLw/de7m4cioXqkg9+sCTHBV1qPdfr6PmksN63
 COTvthJGJ8tOpPeo/fpNtgJzAqatKvAeMyAnNaJ1fNFcSTpDnvBLSo4/XSF9eT7jwcf3IYPDQPi
 iqTl4xRR/tAwnWxFBO6v4J+gRB/+17ODyGeqB9IoYv556XIf4ZAfnXTc4HzhI907BAXWn6+NN8X
 yEEti3E+STWqOJHFy0MXqDDyOlGXmR0rgt+wxS6e6NEKZPs6HJtupccIH8Wqhg6WWFBUFzNmQWL
 qynvkhE7BC4tH7aav11HFIDBZetbByh37oGPQdvjIAkK1Bwa+15JD+MsptjZwBk9qLXaJDsMY4t
 YLOwScGlysd3y3q1gJBkZragbDJqV7+oOyF+jtdxLmr8NXDf6hCGBSySFMKUr2FAl1iUEAQZlz9
 2SP5U0BQFcV6kcQ2BWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX4jmf6eo5kUH2
 mJPgggSPcQ1+u/pT5LizSyRDtTnw1HLFJDCz3IGo+Y1oKGNdeOJshIHgSss2IIV/Etf6nyjvEhF
 zYgJKqjEtYJ0YjkEVOmmT22ANqitVAE=
X-Proofpoint-ORIG-GUID: uaQhTQ9w6Jvo_8eclypvepw21Zt7Y6ro
X-Proofpoint-GUID: uaQhTQ9w6Jvo_8eclypvepw21Zt7Y6ro
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd0ab cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=9oWfXlTkBP4cvbUcOIwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 11/25/26 12:54 PM, Neil Armstrong wrote:
> Enable the Type-C controller and PHY on the PM8550b and add a
> connector tied to the USB3 controller to support dual data-role
> and power-mode.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 48 ++++++++++++++++++++++-
>  1 file changed, 47 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> index 74bc0728ae7d..0e68c5a6414c 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> @@ -8,6 +8,7 @@
>  #include <dt-bindings/leds/common.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>  #include <dt-bindings/phy/phy.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8650.dtsi"
>  #include "pm8010.dtsi"
>  #include "pm8550.dtsi"
> @@ -1122,6 +1123,46 @@ &pm8550b_temp_alarm {
>  	io-channel-names = "thermal";
>  };
>  
> +&pm8550b_typec {
> +	vdd-pdphy-supply = <&vreg_l5b_3p1>;
> +
> +	status = "okay";
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "dual";
> +		data-role = "dual";
> +		try-power-role = "sink";
> +		self-powered;
> +
> +		vbus-supply = <&pm8550b_vbus>;
> +
> +		source-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
> +					 PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;
> +		sink-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
> +				       PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;

Since I bothered you to resend again, maybe:

sink-pdos = <PDO_FIXED(5000, 3000,
		       PDO_FIXED_DUAL_ROLE |
		       PDO_FIXED_DATA_SWAP |
		       PDO_FIXED_USB_COMM)>;

etc.

[...]

>  &usb_1 {
> -	dr_mode = "peripheral";
> +	dr_mode = "otg";

That's the default

> +	usb-role-switch;

And this belongs in the SoC DT

Konrad
