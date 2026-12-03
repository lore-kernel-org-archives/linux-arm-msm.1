Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316534;
	b=OZK6BtpsQrOd0/MYIhwuIVQSt5y89/kT/DhXUiYdtxNCucbjPRDUXLguEtqdvM3QJJkN
	 CKc1DKnxj+CPe/jU9mMvMc2LWKzz6rPsd4Y7sW7H6wRh3b494R+YUtNVuCN/tgQJ+DNKi
	 S51xhOOeOqvEOW1ju9C7OeAdYgG2Xipm7FLw3yH0p20hWTYsuvppU1AczCfiXJOXNgDzN
	 YHaGt7UZAaO4wLY5UMeqO1iVLpIEGTXsEjHEoCg96ziDsmyBbUF0kDSRQS417cMRgKyrB
	 51xCoDhsAa51/CuQ4UgR5j5DIpcPMbYxt7IZSGdKrtttiESudlLMeeCPwG8F2siGqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
	b=DhjWhkyBBxuSZig4cPIXl0q3cFhaMsFz8eGk9V4LOGtEnXtBlBgaacJnG/E5jzwUdGeM
	 687A08HE1GXQocVVphrlw4VW9DII4TJhKm3BPjxokUCDgzpZzzRaTLAnIkyGzxchXIgPK
	 U6wpkuEarKWoK317TbKdRgiBPRgMs5VvGF4LSB/8/0wUGQXsOlPojBCvb/vM2RYIqSd2D
	 WIiU0jjBH+ukvKEF7uiIBvCTMb6r/5T2ptI67r2SYnezw9pNnvR/GkGEBpivr48OBQ10a
	 3cavTecAEmoDPVu/PpRKzobd5dKXp853AQQGuTLB0fYADND23Dh50V1F1pkbu8m3GPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A8D606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so50173f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316533; x=1796921333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=AZrfmO0AfE57LKkIYbsbI+QJjUX/TAzSQHNtVnu33w9DHqFK04sEashTBZH5U4APUx
         Nc9jvBwhsk0fc3+GDBbmlDAlVIK8tEK7h5NVvZXn6ZQY/Z/5VVg6x9TIKgEbd3WPyPgN
         1yMaHs3rFX+h2FAp9+uODOjAXD/rCuGK0wpXR3SXJrIJbu7gifuXLJnkxf9fiLDp5aPE
         l7lU+uUy9VJsH5m8jpkB2q6Ad1cJb53O2Zt8/PDSNSFIS0lKPsUACDoQDkjxohO3srFb
         3UhsCAFOATRQoo7QiXChkDggyFdSh3k0GwzZRJeYRaRCBAuOzbH3EDgA+C22GrvmWO3r
         YNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316533; x=1796921333;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=NTBIi5W6oKIVv0acVvZAGSycOqNADbzebzpHpPpV3U0chBfG1f7xmmgtTzAi9H2X4s
         s/ojoq3UUQI++/XGKkO3ozNNrcqdXKKhFxjVJiglYOST+h7O728KNg6upRO5oVL3hVad
         pESFozLmIcthV5KH5GKypmL9nirp9+hZQQi+MdUQBIeULu/0wFhP33hr1j7bhj3csqXW
         qTViLMHhpfnPw49OAJl5+IwiwAcysAiGteAqgfS6C5iyXC/pEUm2Hl7Dk/v44zKbyNsw
         vUCe2NrTNFwUVEZelwMcmLPOdDgTGtT3ol90WkYeNXVkoJEmrBDH6WY1zvXLJiIKVBDn
         rRHA==
X-Gm-Message-State: APuU4Z9qa2hheFotLsSxXQbnoPQiko66R0iQAS0jrCzzDWhG9zl97dys
	1fvN7HLUtJlQeY8GHrFVOwUFIpW4wVSneEDxqR2H60UDZFGvVW4sWXSCpf4VYTtEgBI=
X-Gm-Gg: AZFdTZdQkFTYKqiKyJu+YUwZWaFNC19ueeHD8D7qro64lEshbx41P8FnLLPvmdeK1o6
	EgD/B8T5/W6XEEKB0WSUJBxiippTKDH8Uwm+erg1KiY5pmExr9Wzot8CEa7mrmk5jwo+GMLx/Z/
	RuoGhpGC0VF+VWjg5nCizSMR4h86cKzDI0B8ppOmtxN/cCShqdkmZBbWPDJit0MVR5uh0nXq0bU
	oYhnLPsOG46TcmvjeFvPgrX3h26aIOnSqu/iCT1wKXtmC5zmIchGclf6CPcCDeYIxcFsQLjEUn0
	C3n5Lg9KsgwtWQlmuq7aAvPrQBW5p1a3KPO+b2XEnO1CJ8hm6bGaOXlMsD07R7g+3Dodj0Kc3Ht
	ROci4H6ihbc9scAdl9sMU9Wjwp7V+yJXg5FONlq30W+0bZKxNjVIr3ae+aWlRGKPKTLWTXPQf2Q
	ZwvqPCSiqXSOyaSOTZ4QMWuPWr7Ew8y9AAh7by+KJBahLegFjHW+EF0pvSnAw0YAit2ZXxZOAKu
	v7oin+wIo+yLGHQ7C2wn7ufydkuLftBc/+WbtlscEfNt5vtgD6pNnCymC/8tQmBkxannwDo00Xn
	oUdRPGOqLo41/1Xn1rKa6EkaqSOHcWBq+ZXughc6
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr84186516f8f.4.1796316532677;
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm192315f8f.22.2026.12.03.08.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Message-ID: <cb5bd749-ddef-4939-ba72-99fb2d438223@linaro.org>
Date: Thu, 3 Dec 2026 16:48:51 +0000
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
Subject: Re: [PATCH v5 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
> The binding documented CSIPHY4 as port@3 because the initial driver data
> reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.
> 
> Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
> port@3 with port@2 for the third CSI2 PHY connection. The matching
> Glymur driver data maps port@2 to hardware PHY id 4.
> 
> Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> index a0b77edc212319fad69113f3d55ca24f184d4b23..18a38fc4f9025f6b927780f55ed4fab194091c02 100644
> --- a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> @@ -109,7 +109,7 @@ properties:
>         CSI input ports.
>   
>       patternProperties:
> -      "^port@[0-3]$":
> +      "^port@[0-2]$":
>           $ref: /schemas/graph.yaml#/$defs/port-base
>           unevaluatedProperties: false
>   
> @@ -288,8 +288,8 @@ examples:
>                       };
>                   };
>   
> -                port@3 {
> -                    reg = <3>;
> +                port@2 {
> +                    reg = <2>;
>                       camss_csiphy4_ep: endpoint {
>                           data-lanes = <1 2 3 4>;
>                           remote-endpoint = <&csiphy4_out>;
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
