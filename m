Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599622;
	b=lWE+24Qk7/GoWPqgOVTNUz4HlGeqaOoIrZH42HdZAuc4wm2fu/uyWqJRqiZ1YiOu00cg
	 ZVtcdg2My+JOTl4JDvg/JGOXSgs+dIqJhdwpFA1AdVoHSd6C87CukKXzfIw/X2A9LSBqN
	 aWibYxc9BXRQcFsjt+BJnBXr5yAwMYnDZvYp3GpRDE9MKIilUuy1O1xqy77BUG8hmCWVq
	 FJa3LKPbRmT+njM30kqVdR/jBCV/YsWuoUjV9feIj8czMLiWPqpPuGfxt42Sx6lpNi43I
	 I2T8vxowf70hFz5qdrWg15hUMlbH3/M3ro+7Q8uyGQkm2QTGxP3t/+wRbLaXe8+k+7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
	b=YC7X0bpxtNKjXXHn2lkKYpwzp82XcdsY928eyF6iZK3O143vlNIh8LR9jQYnuagzBEIr
	 3Du2KtvLZa2HfU7632uo+KRNrSc/pUhYhrXk4IYbtJbJOMH+wKRIlNIXoQWyQp1MB9F13
	 HtCq4iA5UJIIawODS0mcVY1SJyIexgJzWgNo5wCMsSK6VPeVCSifhTtsgSlAe6FaHtoPz
	 lbDX47YSoKZoj9LbgdkEEQmdM18a6LpdsKrimG4tZR2Z6IPulTYpQyjF9Glbx/q0Lqpps
	 L5FgYtt3056lpqQRREeYr/Grd/0ZjTFAzODVXZWUp4fR+TCgP7BqCLXFxEzmGmF0NEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ov1dGnqP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CE1606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CE1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ov1dGnqP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1471478f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797599620; x=1798204420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
        b=Ov1dGnqPbRTy/KhpzG0u9iH4C85UHnN/oFCyVDVjmSTTINq3J4I1HjlqnI5bXe6569
         cte9JH9V+FRC1+i9xq6F0ZHZxSvOJoynMZr6YukyYY4Kb22sPjnqmgb5wtsEF0QkQj1c
         iqOwqQvaK4HyeMCdQd89XYNYZDpti2N7FCzFdEzkOI22Wmv5mTHYa7ybJua93r9KkWjt
         a5m/n1Oj3DeV8HdGJeTEwYm3+jjFbBPI+xfg3dLTp1QExuwBoM5aljvIZer7qQCDM7XW
         Tyzpz0x8xejkAuv5swWFk3Js45N1An3Ee6ZJwDYbMTd8YpY30S8ea1KshSeY06FTlLYC
         PQKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599620; x=1798204420;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
        b=BXZf+yP3kOxn/Cd47ThiBYoFjY7CNy9rxVQuE0gvkKDKZ5EU/ZhH/20vBBslauIB2S
         K/P953mO4GLDZdEoACaleszEH6+/LhrhB4XKkhVYULNxC4PxvpPABiyXWrrVgX+tZTAL
         hDEIxupdDK40ctioYIp9xCDDmKOaxB/h6/Ogs7oDGl3ieOMpEXPwqgq42fyh9nwGO6DI
         0K0ZIHNSTlSVjlLlTv1TQyg366xDS1nqhY6MM21mHOQtWl84LAbRtHCHmA5fBvYbvOUr
         7HNYUYio/BSwXComtY+FFlZqCtRacNpakLi0GR9vo48EYr0WjGhb5hPHbAfUR8ZLDaUp
         RAhg==
X-Forwarded-Encrypted: i=1; AL+hErGLEgndwqJNoL9dc6161t9wBKJerT4Z6Z0pjXJUj+0SeJQ0nXNIBj3GBnubRHe0Yvq56j5n9MMXJPLnrA4C@vger.kernel.org
X-Gm-Message-State: AB4q+uEvJI5q+dJkHcqbjSnm63tjwzSEuwArWTy6w+fTsvtp+7VlOQHs
	x/J+9awkh6ROSE9OgzPP1WqHdbYVOEZo5zeo0p570pp14Uw4aQWs7pk++48bhuYNcJ8=
X-Gm-Gg: AZFdTZcAUm8KG06UV3kpGU6f/Cp5oBX8tCSgIPP7ahO656XNy63NQg0F9ugJrLWLab1
	b9PgDZinVEwBFXsfEM7l6LjA1EE0MN/K0KTzlBxZvKfaTVXtAdzNw6qWkUTzMmi9DiB58CN1v+f
	DJrZ/zFXFWJQeW5ZKFc28esSk88ILgIxT2vJdLj2iRhp9Ua99tL52Yc6y6EyzZ/GkNzRp7U+KU5
	fwcmC1+wd2/Or/DMUxj9XDjdoArq1EaMWq0sFNcNGiqSmdGOOUVpSI0cIcQCvJFoYD/mu0H0Mj/
	DL15ZtLa1iYtX+FZaWXZOtFhLsTzrzZHLVv/KiG3FEbm9/dC6FleUsNKSGC+nxjiNYxtszgGBW8
	MqC8IR+3uBq0XPdx151NHOs+3qGGMJ+jCYydmztFuU+Ch2WoGryIdtQXZghQ/q8KyT646KNJIvq
	cIjd8gc0yTeF1Yhp+U9MvLKTZEBfOHUX4gwFqmeBAsu7bNmJSjeRwyMMzPbrNGxHTphCDPz3BwI
	ZcWcriqdCisDT/SWqFXI8MKk/aXmmPZ509LQjuZMRXrKu030ZPk/WGoT16U2CqRbGYeZStKwJSN
	j2HWsa9LgjQqIvZ1694UcIK32ihdtuvwaatPSVdj9pEuxaGOAtirGTC8a3Z8bw==
X-Received: by 2002:a5d:5d0c:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4ed6e066f05mr3096260f8f.4.1797599620367;
        Fri, 18 Dec 2026 05:13:40 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed325d63a4sm5395658f8f.29.2026.12.18.05.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:13:38 -0800 (PST)
Message-ID: <dfec1d22-1fd0-43c7-adaa-771d072982ee@linaro.org>
Date: Fri, 18 Dec 2026 13:13:37 +0000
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
Subject: Re: [PATCH v14 8/9] arm64: dts: qcom: shikra: Add OPE node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-hardening@vger.kernel.org,
 Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
 <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 12:23, Konrad Dybcio wrote:
> do we need some sort of a limitation mechanism like iris is
> now fighting for?
> 
> Konrad

Not for the writes - Iris has the problem that firmware generates 
different SIDs depending on the IOVA address for reasons.

That's not to say we don't need our own device / iommu domain just that 
"ordinary" upstream writes "should" be fine. YMMV.

I agree though its safer to exclude CDM for now.

---
bod
