Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769651;
	b=1LYVIVpt7epMJ7ZX69SlGNDhp1uCCzjfVhWN5LUuENkYjW1aQO3licRHz8foE1KwXYpZ
	 w7D3EQT3zriV7DApMOtsR5NjpjW68HSaItC+6jGXg3N5rCWaQ5H3kny/lVXsW3xvaaJJO
	 KE/BdE10nLS8XPkQ8aZF8mbtQ/foBgHD1POwysUIUOU881yuogB5xjEDgpj0MsVjR3whl
	 nnux+T2Xnv0LC6C5lv9nSgywN5yLZc2EszAcBxHHv588MmoyNAp+ZgxZJcZzPmmAJCtna
	 +VU2WWfyPQO24XzvUUc4aYOWiOTQWPsM+e/kAC8DhUvW4eZXhlexZnNjNf9/pRzHbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
	b=zmXHcz7Nvtc61YLZz4oyPx9Sb4R7XNzgZ1ozipUsJenIS5vNYvM9s2ZA4YodnnTI/0jS
	 k8pT3m7K6OPAmRTdXQxV+LR8nf6IQgEZxeto4wrR6RuNg65zINymUF2YmwaG8VHcYKNjT
	 g+z689Lh6y6TUXR+0EI/nozjkvko4v3eB+z3lKYA39w6vNuF6cTFo2qq0A5Go1NB9UKGE
	 aRQvm99Duuqytx7fleHC9k34o0dYLjGIR7qXUGQeSly9e1EujUNOEOo21DKozQLM9oM17
	 ykb0YyxOmH661Tgla0OTGd+G9WXrftvbDsdh1kp/cZKnVnmfZRKvaNGhkklH/i8w8IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC49E606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 22:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC49E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff61583c8so262961fa.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 14:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796769649; x=1797374449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=dsGc3n4itGPZgCaQAvvTT2TC0ar23TFW5JmeL2m/QXdYLz6jNktvgGWAmsuo3UDkI+
         lcUzTyn60AzoxiS6CuQP/uX09Bb8a6DgM0cJKd8ufNBfobRUwpWTTEkfjUSZdQyMavVg
         tQMUcBWLMxb4vnKMBXqIsCVEA5OVgXQH5/EIxMBn0f7MrPgCXahIzito4wsdQVgDE8cH
         egrWBeHINjfGTjtAskUhlqcic2758mQvs+sZ3ilhmWWGa6u0/jHvs5tYJHQRdUfgNoYq
         +nWz7mrfUPupoTWiBIruY2IRTly8fxanIReTd1bdRRIpH26vKnoG/OkzYX4TJvqcQiEI
         wc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769649; x=1797374449;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=t0rMZVmpFY4TAyYss0saVUVId7mZzcexXLngvvKR2yWkK2sJqWI1zARNA8SF2ocmez
         eGuBsa/VU/RaoBMGdpDRyPvq9MSm5d2oOppZ8/GrRacUVN1x/KF2i+RSGq/qHlJYJuGC
         ZXvf0ua9f+/aQBRuF3RZ8puPHWxDGqCmpd/No8wxgO8DX5FsSp7TWFhmqKGNjztPnTCH
         Qe3qKGYPe8Z0B5+NuXORuTjL0PHyZBFZdKGJ8TzrerICcRcwLc3k3VVLhEhbY0FQdxkR
         v7demofSrgWO7Ctjxcn2UQ24WbHROgScxuP9vvRQU0g5+MnImjkxD1QAtcO0qntd7uby
         luDw==
X-Forwarded-Encrypted: i=1; AL+hErHUdFAA19NeOpT6NRPo/pgDmjQm8HQuVaKjwNy/D0Xcm8GpMG8UQhq2TcAgvRCeofYMugSTS0n76OyGkXaa@vger.kernel.org
X-Gm-Message-State: AB4q+uFkQ/c441UPCoLHzLUFJgl1MA43RmZgfc5j/7s8YZ3gnteBCa6P
	D67kVs+aLgJKUKhZedxWW2UL008KYyqUGQ0JxSt2JRxznfCl+V1SZfysvGUtth8BUCE=
X-Gm-Gg: AZFdTZeN5XsynxMcWGsg5MLpqa1PdskvCXCVcZjE8udMtHSg7GAxiKpY7jUppWazj+b
	4dRAYU5U+PkVhkfZMXx6unf3h2n4uZZ13LaO/ZAXweIOt7rFEXOarb9wrJooRbcSjTXfSk6Qp44
	kY7tcN/z4y3DKxzGsthchfpvq8Z6FU1KDx0zm4hR42b3AneA/MfnqkQzYfpg1LkLWuGrjWbD4X0
	37aXSySo3hlJuj5n4xnva33zoIMU3cE/ElliiuWmA/UFFnRaS/zyv+xnJoeI/z3dIGqUG1xd8Fe
	4XtMkDCHvfjg3YFl58FVkUfG0l6t8pASVesAtkuPAVP1tl7BrAlUIxvZzp8696aZVuUxj+nb3l5
	0aBNVBvmunPYO5aVBr16QiSZ48za0obTTGsl90/bX8v/ML+3oWp6OJaV79NOUjB2z1py1oLLwwH
	o5jxRMrgzZ5YtOUZTPvz/NuSVGcDyii+/DaW07RPQPKEzupXd2ShkA9ndTcgvUU1LQV0/CZBHUj
	/jlV/s5yJBIT8kIfkrKyxsTJEty7NJphCig7SWVtlFBIIBsyzsGX87AgE+VRBfwheb18dWGmHHB
	tctL/cbYPyk30CdfItjN3yE26fkakhmalvFLdoFrP198yGL6eYE3KX/8XsW6/z1dw1NzvloJXko
	XayC+Fw==
X-Received: by 2002:a05:6512:4505:b0:5c3:9e05:140 with SMTP id 2adb3069b0e04-5c3b4b7ac23mr181087e87.3.1796769648920;
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9d1sm858541fa.13.2026.12.08.14.40.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Message-ID: <6a06d5f8-1f70-4c20-b4f2-f48ef7d5ca99@linaro.org>
Date: Wed, 9 Dec 2026 00:40:41 +0200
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 15:18, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
> 
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
