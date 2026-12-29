Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547409;
	b=zZgCQ78c3g1p9DSGuNuUK2rju0dv2y5HEAyTr937wmkfDL2/2yzZ9OBJrJrUmreZTlCT
	 QoK9jiyNJCcHAVQfp8cw7br/FTL6JnfWQaS3FlDzMy5ZVqiG/852dKrU28fna86EX+9kZ
	 Yd9GBK3WVpoibDBdRUFlhYk9hC8F6GtZxXOc/k7BqGQyEi6IX5xnFy4UdF+oSccbHy2PB
	 HaTpNdl/1PnHe6lqx1gYE6iZvaIb/ewfYb4vodb//4H4g235QkSn1bjM9bHUi5JVBdN4k
	 7jDnfBu2t9Fn2l3UDAfScSMyg1mgB54uZ6jSqyBC6je+JGpumUR8epgn2XSBPmNAZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
	b=Nl87dKQ9UqZG7A8G3LcKnfJ0VjMU0OK1diz6nwDN+BetmLwUriJozVD55y4OFEGjH987
	 zxOuY7DYnuIyYt2PlKb7DIE4aYBUMzglzgWpxCkkiGbG9SWBehXwbrHtnoxog08qc6PqH
	 s5a3qVirUcG+uWy3f7fiOSHUeWs6IQYHWoVHUBtHM1/AscAEXzP8jMy0+Z1nvmnssaUeu
	 my8kAJI/x1WWEYCMeajAdUbp9ZkE9+1VlgEOjhthdYxwiHbQNMyZCff8V4iXaKwNdRqVh
	 8uL4UySI+Nl/jl+NxZRMma+Qg7KgC1LpZT+yvIKR4tLausZn9LvmEvR+6AOjtCtQ2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="f/7K2Y/t";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CB0606A68E
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CB0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f/7K2Y/t
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3965463f8f.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798547407; x=1799152207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
        b=f/7K2Y/tdJ/TLhJydDkfRY75RQ2RBOXx0maXnvAj9HaWRr+nNTdAMUBXLpQVZnMc7y
         Xs/tn1pK7eXD0PdS5BvpKeEjPgxLJCOOD++E+6gaOiHZJrvXsg2vyCoHoX5JypCfNScM
         JBfkakFgoLCz6oCAf6vLpkExwJ2BiiY4Ihu5MI4UieS6GrpkLJm+iWkpLkFbNXfWWXkk
         UatjG4/zz5daeuHZR562/rff1gjXz6rENHrPHk56TUgpvGO8e0xAMafUXuFfSH73uuXY
         WrDF6wnPcxUvs12S7WrAxXdATeehk2WtDjOABGxHXINDR0xDLc379M7VC688cpKrbwX8
         dDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547407; x=1799152207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
        b=D/Ud8c8ctd16ujImXWwHDUycC2b+DbLWCWH2F4ojkmVbA/ly6sf9ePc9LaNDnq+1LZ
         0KRLZj+A6OuU/gzHG6F+g5psgHGM3Q4L8S60kaXJ8SkrehyglihN/B0ngey7yGgHJap8
         nNbVacXsu2qzSBpQItBf8dcUhrnFBX0krga8mgz6fECZnLoci3duxw11RnUFOa1jWBQx
         Fk6+2ezLaJH2U+lGf3460RBcz+6CdKb2tM0uxqpvSPytTyLHpBUO0NYQDJmrDpuTQ4aY
         4LEZEtAIYicIjv/FGKY2GojVeD7Qnw/OHmt4V8FgVZMgwb49+z7hpylFI1Z4bGa14AIZ
         T0FA==
X-Gm-Message-State: AB4q+uEaHqwxltCGZOJzUGI9Y7eroDgZo8NUlioLRO3KYSHA2Ckf00iD
	ZNSL45xkC1zjx5u+5twqtkopTnpgQAIej617xmCaQUqrAPFrmrSw4e0npw1ubw4DLek=
X-Gm-Gg: AZFdTZe8qV6lNCUZEUkD5BDLgmJlFRMhYGkjD9g9py3WmHyO9cBulAbKN2eULXRPeh0
	nYdWNP3np/vf1nB335dg706AE0PBOLl8WRdFWHZlo65vWEL/uBn9f4+9b9edWptVCYMGS2dSYHp
	FWO2zVFvOwE1ExK6G3D7jneA5iJQgscaSp2DKwwNsWFvRoLKGZwwHcY5YWoCYxuybXezzrNW/nK
	7f2oio98GyLbpayDcNXB7MdKShbhf5ChZmQChyZFVZ+zU/PsFd1uDqvNle3T4lzlhQP8qEvMldX
	Gu/AgAG4WsEZk/qnEXA/YJxo2dl70KXok4zXWF8VGXgY0naNVZcuAO6HVAETndryyEKXlDoBF12
	OKimv8Z/OpIx2QPOh21hlPNNbjtFDhIg3IkDPbYsvQRcxTW5fxUG43y415Z3a5YfjsgoFTnOl4/
	0AkmuDGtX2Hz8I9Rprf4ga6GbJ7JTbnvtfW4sZQ7HY9ku8FwdBqNWSmzzw5Qu74/2ueNfOXODbW
	qZTE+Ig9kXQRPezgTlNGLvHtrCAzqoNv3ESzoShmIDoCkKgsmLqUxUjBqYXm3MZWuXLJYW8Xnpo
	TbLU0F4RK/3xTD3ACZt0oR/DampyaMJmNeCm0P6ztr/gY2zrwNemicBoXgDexKfA
X-Received: by 2002:a05:6000:29c8:b0:4f1:6ffa:1d0e with SMTP id ffacd0b85a97d-4f16ffa1d58mr3409478f8f.8.1798547407333;
        Tue, 29 Dec 2026 04:30:07 -0800 (PST)
Received: from [192.168.0.167] ([109.77.140.252])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm65270232f8f.19.2026.12.29.04.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:30:06 -0800 (PST)
Message-ID: <761d3e32-6bf2-4bd1-ab18-25d1eb9ee585@linaro.org>
Date: Tue, 29 Dec 2026 12:30:05 +0000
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
Subject: Re: [PATCH v2 1/2] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
 <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 29/12/2026 10:15, Rakesh Kota wrote:
> Add the wakeup-source boolean property so the Type-C port can be
> marked as a wakeup source, allowing VBUS and cable attach/detach
> events to wake the system from suspend.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
>   Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> index 84ab93e70d99..1b16e32555f9 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> @@ -86,6 +86,11 @@ properties:
>     vdd-pdphy-supply:
>       description: VDD regulator supply to the PDPHY.
>   
> +  wakeup-source:
> +    description:
> +      Type-C port can wake-up the system from suspend on VBUS or cable
> +      attach/detach events.
> +
>   required:
>     - compatible
>     - reg
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
