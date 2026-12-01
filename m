Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141730;
	b=QBI7HxavXd3nMCIXN5f7Gu355BTvjc5BqykfECDq/Gao9wBucapAmyLlL/eSZqzncWWG
	 j7qf5d1F8AkKuERhZT+GMR1K1oCJqr+U6dSrVyT3haY0y7/Of+1pp5N84wWCInX6gqQQ4
	 26DErUc1hltDIZPi6sKBze9x8vtHuxandhmvPlSCUgRdtX3L62ZAGcbkJolSrA/aGhR/D
	 bQi6Uc2hfv7UdVjvociAY08UJToxdPUwGU6s/uZ+qVRV0NgYdlUHEwoKgWaB5KmPuO+GI
	 DOCIsrDnj3mBIY5y6rPTMNwE3X9v4pmwbPJYjrzrfhlHsQFjrtJeSfQk435pOUy6I+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
	b=ydwsHma9gGmXEA9AXyxGd16A3kMMp3Vgs2kyhfpfRtzDcu6rYEnbqq8wF96QyZP+eHH/
	 QljJmvGJrVRv5G42iETCGoLv8aKTFwj2DmjpdQH7FmvEYWT0HQ86Z6DlP0tgPwWrHB0Dh
	 0cJZKjfEVPvRg3p2nytRE3yLI/9w8uNPPwsG9fdMP90ZQ3/+W36nki3qIcbDlilviwJMr
	 8/EhWGihVkPA/fafggbAsiF8e2xpoN5Newf8c/Qi2ONyMtfDP/J1NpnjBQYfnaFIVZc/P
	 A4ZznohQEObsa/kA50cYlURLt3SDchQ1sdvye02c13gFlHl0vj+6aPiM1gTr7XQWGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C345606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C345606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1377443e87.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796141727; x=1796746527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=IH3wJUfYcyEGtKX6Ev8z9T5AyCGpubkdmFCZW8r2nBVLULxSOrcMCUk2QNh3YkR1A9
         ekY4chpNzo4nJ0rkiTqs5Qd87VltoB8KJzQprT7J6iN+2Cjzl0kCdt9NuIyrCi5IXY/V
         xb5s5ENcLYMn9WB0bP+TRKHiA1EP3UIba2OLjflDfYkM78Yjh7mPlBzFoechMg+0Z3Z0
         JPA9p7EBWiP3xFi7T3xP4GtcYc8Tpx02ZSFFFEG+4+m2wY/jTke5azksQpdF00DSCxDZ
         padEm6wdoDn7ks2SnwLJUkrzQuhWJVJ0TirjZ4TqJklGxrCM3LRJsRE/1PAM5IlXTARb
         3p6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141727; x=1796746527;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=wlmzKLq7uCGPJBjgN+h3CDABrBbWHWalp+/vjBogR853sTP5VIwWGCUxmNc8dabEkJ
         7AmKFaQqqBSFKFKfOZw9+nJPFbf11ggBQsoRJ93bRq2TzuvtxmGmuQ3fqB/cB3N+VxED
         k47Kf+k78h/8K2z4hKsKS+V0sBlHgDAGIizZDcgEUtacG0C1fBI5xM92/WSovPJCFB7u
         OpT/ejgGGarKuQbjJegVFA8ZkMZxY/MF53HEbjHLTcCIChIbUwZCcwLNb4S9PigLTuTP
         KuiyyAXBZbdr6+oNmoAnuGjlT7PNG+mmapRgNYIdk0tW8dV4ANpZ6tQfR5hO0wTrE5T+
         RghA==
X-Forwarded-Encrypted: i=1; AL+hErE3RaH5L2xkoek637pj7jWYxpXgXabz36ll/UAe2au2WTefUWDUBC1tetiUWKAHhJO9aMnq0YprxEALAqLB@vger.kernel.org
X-Gm-Message-State: APuU4Z946EtlFFsHv33SYDAb8OPIUOnQmKbN7WKrPL9JPd9ERWjznZBx
	2KZuBWQ6+sSm/lsrOqzBsPOIF9KD+4erUVDP5P2SOErvEhmk3m46OitFTcHmI7Wowlw=
X-Gm-Gg: AZFdTZd56DePagBoeIz3J6kAkr2eJLAUcS8kTnFNrS5yX9+KG+KKUfHN9vVvHsp5mDv
	xzLLKnsZekFgBfd556vFgtMhyai2BX/FsSsLWcLAVBMQKxe2paqXhISu4Ddug3nDIrvsvbiqAGv
	+CRXlcV4TGQbeJVaDKYprs5BZTONMf0YbE7muokEx+GnJ1Eevuv3bI38JSz8jO1y+LxYB2QkwEt
	ccMbrBA0by1H2E+HcP+gkQSP6HpiEgp8+4y9VfSg1JwuF2igcpvwT54wlKRA9j1GYg+SPSo1Q3A
	Ui1RVQfx4EfboP5q6C//Q/xyuQyBM6G8ZepgiJlNg946WhNobkTYWYGB/ZasjxpHOnOBkRaDR1i
	sFdMLc8dHfT9Z6nj6Hh2zHFvhy/zpiT4T9GS1GN7yJH25HAl1ZtcLbzpu2FXERlaCvOGTgyCpkL
	MVjcFVgguF1mkCPEBaFdBFxwZMCX3tNe3mX+meXV5sdJqmuRYzlOmb8vQJrrIQ/6gQipOVDUDn6
	UdMZukcYXxjbZ3+Vd+Ro9M4j4oVE468F2Z8RNqIT0Sn80vETqhS6oUSNjxAHOV8uZ/EU5zNVztw
	8Iv/FVh0ktUuCDhouvmKBfv7h4CArDQiyRD7/lCJSdI2xnpH0GG7YaTtVzHo7lBkGXJtdBKAFNJ
	6dgUCAA==
X-Received: by 2002:a05:6512:1320:b0:5bf:cf6d:ef1 with SMTP id 2adb3069b0e04-5c1bc5767fdmr13897265e87.0.1796141727367;
        Tue, 01 Dec 2026 08:15:27 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm9295426e87.20.2026.12.01.08.15.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:15:26 -0800 (PST)
Message-ID: <9e468f1d-0744-4670-88a8-bddb3f7fac99@linaro.org>
Date: Tue, 1 Dec 2026 18:15:24 +0200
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
Subject: Re: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
To: Luca Weiss <luca.weiss@fairphone.com>, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
 <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 18:01, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> index 9c8de722601e..4d9f37915196 100644
> --- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> @@ -254,16 +254,16 @@ examples:
>                        <&camcc CAM_CC_CSID_CLK>,
>                        <&camcc CAM_CC_CSIPHY0_CLK>,
>                        <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
> -                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY1_CLK>,
> -                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY2_CLK>,
> -                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY3_CLK>,
> -                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY4_CLK>,
> -                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY5_CLK>,
> +                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>                        <&gcc GCC_CAMERA_HF_AXI_CLK>,
>                        <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Thank you for the fix!

-- 
Best wishes,
Vladimir
