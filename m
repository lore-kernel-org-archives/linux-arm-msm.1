Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416304;
	b=BH2yGSeTur6JNtB6qVwn9+FkISaTuXH3gmmU7negHOUf+A2bhra0y+Y36u3bOijRpnUP
	 ItQt0TvMiaTpe5/FVpNJlh7ifMB6dhsBLAyOU1E1EHNFW00i19d/7AVMQ5zTUz8KFCugc
	 BAd52ia1Pt2Txb30ZR5Wzz4iUCnPHwoTMVNCmF1rPetNUWucn2xanqijz0zBiNANEEqYS
	 dWJ3dJxajJvq98o3lm3t9jTWGa6waNcK5gU+1SlIvXqhE40iX7JxWDkjz4+ECeOfbpqcA
	 voRevwalMLFNTAEqovgWuqiLyrTiNcUXsaB3XmLJ/ubuS6lwI1GuRQ3msW2by/Kvv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
	b=UpifHANgo8NykgQY/n87ORKVKNNWjA6t/DVlhlN4Pe5LiDaUjt+mUdYOFBkGzpboVdxS
	 mDkb4ORodXqjwiFai7eA0ErUHEPvTGQPwOei7LBw3Gi6SKCMxTxvxAPZ8SUAtEWkADGxj
	 rz0e/iKzaLl5HRk/XLrKxqq7rdaqRzfQMd9eeJmUJE7UZzucBgY5MIX8OFQX+FWFabWT+
	 lluwUxMK2TXu0JzQRRZ7BpDY/XYdlju/C1OdhT4jcnCwHhltA5IoVXH2oKMPnNBK0xcKx
	 sxu1J/hqfdtNeeQY1My2pgkCzqMIOUv2b2rVY+BUBehYsAi5PnO5/ItKZQJdXmf5F+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED320606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 20:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED320606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8633b750a12so624133a34.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 12:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796416302; x=1797021102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=eWpWASVuAseN7ZaD97WS1LRpvUIT4jVYCp99AFptAj1Y5tlIyjAprkeyKBCtHdFTGa
         N/+3BMZUketuP8ACoQUrIGOvceAVAC07tvgfhKl/icafafdi0fyEes5bwj3UMZxnfc3p
         /qNNt0Q4wA5RBNF5bi3YgkBYU7wI18X5Adolc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416302; x=1797021102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=UWe6Al7vZHNBGDzrtr6nwvDVUzGxLnwp34YBTR9pDfJKo64+AJ2PCRbFehws44FIso
         kLSnpck2gOoeqc3dC57OKVXmEM/g5RtqxF1mPSs5bpGb/Wdu2staHuGvzx2pFg7VFZGU
         sCKeZ81xjiBCwquJy2tc6TVSSEArZNyYpIf+vNwy0toDvUwCy6LS0B1trypNoD8nFjbR
         41qhwR+SLi6+fI92Cbx4WZ/kZZXPsa5lAJMMwxSGaAgmMJYHTIMaki43CHkhuUZIKzQ0
         1ei65F1N5xqwsToytNu58qxgoeJhtgTZv2r8fxO7SJVSGabrybaG8+kZsj9B+CZjEAN7
         73Hg==
X-Gm-Message-State: APuU4Z9hczBvy7oKomnZmrHN5AAUv2647JN/qT1M7Qcuhebh0PG6jFBM
	8vnkEBPmm928dKAjkMiR/WX3wNpmOCIJHL5EbnWQ+RYnmyqLdc/yYISZxl86BUnJUg==
X-Gm-Gg: AZFdTZd3oeBU/+1ga/sbadcWtay22UbhGUEa/nT0CQ2jM9bTjWYmu5qLb8vupUvUcK3
	wYpX0mWTkuq83Q5PwLHwiOuf8RobTGQCqABCYAvngCJCapg9qmyoDGhqs0pKVwXufHgh5LVzaUj
	odncwKSFPpkRt1Uz4uWbHHJ5lx94mxqKIhvcFqNYZewjpE9pBrODtR2dOqpa/QNR6553jCWFjwY
	wgpZ9vX+9s0L8qFJB4COpi+q0Txai+vS/bSH5lKX7hV9oYcNXTY1FpcFi5o9iJdSQFv7ZR0ul4H
	42O0BlwWd7fcHEmbPsvBaogpMv5o0x3CQHJtNz30PUH5AZNXevBR1hUaKr0msDyf4fdkpK1u/4r
	Z9KZFq2Q83jbxTMj2TueRI+Egma7MeFIpDBTTCEbvnnfV9Mj3bwEr47d6n5o0eP0lRgE9115EfL
	gd9hxchvK5lLWHu3xVTd+ofNcfstRFqLOsfOsXeYa4jzdtkE0iPa4nN82/hYxLWYoksYohaeUSb
	H4EdhWyNrDCg6YVFtDnpaMtgeNh5L4vsa3Ex50/9jG219xnKmzVv7x14ilcxJyb71s50Cctsoar
	FjPcf8GQ5lsQ92arlmujwvZnTA==
X-Received: by 2002:a05:6830:230b:b0:862:c3b7:c2b0 with SMTP id 46e09a7af769-863f898c267mr4087737a34.9.1796416301957;
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3124220a34.3.2026.12.04.12.31.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Message-ID: <10a2087e-71bd-4601-8587-514d4736217d@ieee.org>
Date: Fri, 4 Dec 2026 14:31:40 -0600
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
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: qcom,ipa: add
 qcom,sc8180x-ipa compatible
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 2:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X (IPA v4.1) compatible string in the
> Qualcomm IPA binding.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Looks good.

Reviewed-by: Alex Elder <elder@riscstar.com>

(Looking at these patches now...)


> ---
>   Documentation/devicetree/bindings/net/qcom,ipa.yaml | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> index 38e3830512feb375572c8801e06fbb97c33d9d89..99e5464dc47e53514dc8012ecd06654789ef6019 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> @@ -48,6 +48,7 @@ properties:
>             - qcom,msm8998-ipa
>             - qcom,sc7180-ipa
>             - qcom,sc7280-ipa
> +          - qcom,sc8180x-ipa
>             - qcom,sdm845-ipa
>             - qcom,sdx55-ipa
>             - qcom,sdx65-ipa
> 

