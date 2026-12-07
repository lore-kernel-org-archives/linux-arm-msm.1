Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646664;
	b=sJ6WkP2RdL3krmI+3ULsLozs6r+KizYI8YA/DiIGBmvCAfq17zgtytxs775QSEJBoXce
	 EQpJVwOlzrTF5iBkbGOkYP7iB4dfhNOu/XWqo8SmvarSUla0YvJF/0A5OszvES2hspyxs
	 lINtQ06o4nGZ5kLJ3Ev3qeInzxSLhTq8QCfQ9HsWUy6vkvfCNdT6khovLWv910V6SxOC0
	 V4tWsXZanhkMY/YHxoEyZxEH5AEjQNCa5AnJuwWg2LqWCjWhJ524Z4jVLmJslvKGmtrLf
	 9RBrajgJTEAzez7c65OkHKZ53o7tL8I4Jww6B1d6BKGAkCJCJF8/+A/FAoPTF4QiBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
	b=2Ilg9/OwIjXF3YYxkGyAcNm2oXZz+xzhI+ofaFYRBRFweedOivdVWmhAwNb7txj3ROD/
	 L63tqFGzpeejNHmY9+7CB/CaTob4GOD6BCThZ8cjW4FrFuSzAZ/rK+y1xrcsY32UxSfNN
	 scaZoJjygOZl463E1fS28uMhMYUuouhqrQVNxVEAu8NGJ6TIpyqNzthTMwv0Xk49viSB8
	 RKInyUUt1rNieA0G9AEs7jc3LypZmtHj3DoiP7SToJl7++7PE0RuvgnVamNTvidsuqtwm
	 c5XOJYGyGWcemGyB0XeoaQU5mLd+0hrKm4xc8J9NiiA3Ub+FA3aT9TmXXvNgata9H7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42B5606A685
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42B5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so68371e87.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796646662; x=1797251462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=fKdCpEKz5cgzWATDX5trlZeAAly7opdN83XXHwOEoMpZ5W00F5jwWnzx1nBv6elblI
         qpnyTqW+H/SBl3jRo7meAz9hnzFyJe8sCtUJNTinAHC2+3TuAxcrwPhszmxRD9MHZffP
         wloMEDu6zS7Qi5AoqGWeQG8pBhXfK31KM+WHbPJqQ30Y1JeiAQaF6LkD2d7hHCX6O2YS
         RIbr8Afy3Kg67gHI56VobIw1SOsUoxQNG/iQfUk5NXY/sRU2AlwV83znI/by8Qm98BCV
         le/Aw5LSXknScbUR8I+p1GqKhL3TjUe93ulYYI//i6MKuZoDpwyw3QJTO33xfbQHvL6+
         XJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646662; x=1797251462;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=Y58ZslRHZOYKDE5fqyek8NZ97eS6pHFykerKDzbGMeL/SMiRj5nuDUM5iZJCqfmHyV
         QOIwtB4gQQnHPOitglfKifzqtsSn/S9hdhC0+8nIvs7Bpz3uDNwIHJqhqD/7Wy6lIjKJ
         i944St/v4JZGoyIf2cJryhwO9JZuU0scBqeYk8YD3BV7a3ZFAte8pUMGKXJkQW1gnqQ1
         PtYXu/Jtxm15ICBZe/1ACyV5UKWs4C/u7S0ozTMS3Cgu3+vKSIjheBvXnql9UfcvcZK4
         4E6JeL42lYfYEDhkyHb7Qxmwyk4aRn9vlRXFXaW/pj68A5+iHHxPS47h1RM73hmKQEJU
         JNrg==
X-Forwarded-Encrypted: i=1; AL+hErGqO8W+dtaH5Lit5bCNalPg2hfKpxIyrxSvAMlyz4aDBtDDSOwwEDTYEY2Cfxa8QlrPnE0LtexJvePB7Qe7@vger.kernel.org
X-Gm-Message-State: AB4q+uELHm69LKzGqlnTwk0vEN3wxZVhsZA8ZCIF2Xitme4RTJ0phRT0
	o9QPZe5XuROEk1hOSupRBHmt5E8Mk0bAl4ZZa3ng42Kuk0chZ6BV0qz1oMX9USslEUY=
X-Gm-Gg: AZFdTZcsGZShoRVNM/nWVpcK6LYPSNaOA8yn0e+SkZkWphr0nqdU1glD5sd4/QBIjds
	K1choEQGCyoBvkuvB555BognTDMkIhCrlEXrzpR+i2mfqXbP4t6rwc0KWzCyeO1dX903B/Kqr7H
	sfS/5vYSOIgTw+hytmNyJNYiY8eza2dixH1mZkxvPQ1s28f/0mxRZkJODrVMzS4eDJmSnByd2Zc
	nwdskH1AXlqZ4Q8+REUy1A9seWxtfQYGkDIV/nzWYwy41AchrI75xjZY7Mqj3Rzzicb2AO/Zq4/
	ElDXdU3yIN4gZZ6oxBf0mNPIyqTz5HghCjkwkMP9aHoV9X/TaYCqy+OHTeaDo80nCX/gGeyvHQ2
	JoRr192yKtJVb+qnN+MRwz5Ab5GHJuSR6xFj3wbmPFgvwvGSlFyrWMLLVGCrVyclsd6Y16efmt9
	O26r2tnWOfGURpoQIgF6ehssyichDzT3Nf8bcAD0HmCsvTy1XSGhtCJtoU1orYpcpC7pRxQcPuk
	pc4u+pftav2ac/vG8/xkIoY+1q6rCNs2dIIepukvVcyYxtFQ/T5EM338rkO4T0vyBBKAxTCnpKX
	O347aMdMV1VOQrZ1lMSFomkmKDv7mApg/VMy95Qkn9mw/wUqmtIGYPIh3Dze6QiPTuRQw4My9zw
	KtXs5Mw==
X-Received: by 2002:a05:6512:440b:b0:5c3:99ad:64cf with SMTP id 2adb3069b0e04-5c399ad678amr1032905e87.6.1796646662023;
        Mon, 07 Dec 2026 04:31:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a58fa29fsm214792e87.29.2026.12.07.04.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:31:00 -0800 (PST)
Message-ID: <76185278-a5f4-4914-9717-1f0a2f6fc61a@linaro.org>
Date: Mon, 7 Dec 2026 14:31:00 +0200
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
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 09:50, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
> 
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
