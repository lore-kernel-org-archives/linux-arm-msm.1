Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108501;
	b=gosvvTq6pjdSVfNskA5XF8K9jdSy9N7itn5ogy9yMTCPNqF0VPraygeHnOwhbmPeuESF
	 resl4BBj77ub7HRO1cwlsj25EMK/rSUE3plFnkbRvWjNloL9wdkAssSQEy1IDooIIagIl
	 chh8rOEWfa5kPOIEnVfGSWiS5gHbhWsZ1fuKI68CP8p1XrSGVHv1SXd628P/ojAzeUE7H
	 7ICf+8kDAxCQE+vGBwHoarT7m6c0gKBT0HLku5gtZS3cRFlliF0ymqC04ddVn6ZHkRZsA
	 lCSUlrEHxQWQpByhShkeQChY9/6wBJlf57yLxoojvdjQ94WBOxpsd0iiLRXZBE7exDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
	b=Bxs36F3XGVtSLXiZ9RgJxBL0uvtNj3LkM+5pFmtcnQgg3Pfytfwt78eAYG+vKNN3Mw22
	 IO8RUDfXbKOYfGPYeZgudEvI8zKAna5e0t4jxjORgv/YeiXIZTZGXqTCWH9bhLPKAEPgD
	 ql/nEaGMBweGyFk7ayu0BIJ16xJb/DH3dv83ke0TF4AZiuEt35irU4xD/fBtFHgaRE/HK
	 SXFvHAz5DTZG4qt7vRhAbZTzvnRJPvG+t8JzHAV/DkAP1Q/+f+LjuNmZ1/1IdbTwGnQ58
	 URQT3sIH+hIgR1uZOLWEQ1J36WCR9aTuq9reT8Aeedc3VfeFsVhXDW1q6NqX91P4YlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF406606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1581595f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108498; x=1798713298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=rWcokGwiozOPwWmIvZKyrQFDPxGUINiN5+oEV7mkw7f1mLVjz85dB3OttdVC1MKMPa
         sy0vvyQm9YYzKKvfhayGoH101mHtBG6K09HOc3CFLL8+mmHQruL3hGktRVeeH/sY/4DW
         kOGnJmbWijKzv8XA1dNgCifdccqG0+nU0ol6WC+EKUU1BTD/CVNFU1EyoMy3ps0HOr9k
         5DJLs+K9fHVXnR/nezq50JvURfqzo9UGJVRR/QhI9TcTkQ0FhnEbsOyER7VovoZyY6OW
         TGv1AqhnpOhVsmE8LWVtENvFpY78PwI0tjBNOoyR/B5poZtcU8hM2eyi4GEv7lswEuO2
         lYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108498; x=1798713298;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=kYwKp9qUbULrMo1tUyoEPVbntfbQgkn6HqAPSIDFN/RcjhN6mK2txCN3gf2sx2coVA
         zU2U4uaoskQdrth7okl6EvTd7SelnYCGY+PaoCeyYPWVl7KeKenU9thprXsw9FY1VmrV
         nurTwlkMYNMPM1r9amavogFmLab5rwrpEfWYUqpPE7LchesMCnyXJmqv1tDAvGl10Bpu
         yc0TueDoH/8Tf4X/7V4CVoM9y2awj17yzt25Sq0KkIw3AXjMGBXKbCdNgbIDoeMat9/+
         n7ZKCgGs6bKusrTB68vBUaZ4T4dBrxTdZjecn3SQCph/4M42GXwNLFV6Z+GgNFYkJ0L2
         0hdQ==
X-Forwarded-Encrypted: i=1; AL+hErErmiNfk1AoT4/IvEZFdd2QLh2m2R4hBHyayej7Muj+mYhPWGfyc5cTBcXI+dqwuDwwhYMI4dzbF9vrfxgM@vger.kernel.org
X-Gm-Message-State: AB4q+uHb1J3GMYWvwo6zNnz/9Z4xXc5kww0IvYGh8GVB574fNiTyjaNB
	HArINKlhhPjtifzbA//2XQ8S/SyjlrpEfYPa9ymLGOabiie+qPjuSA6WCGLPRfcbXKA=
X-Gm-Gg: AZFdTZfM3Yxxz//ckTRi/7/uW1hE3s/AtQp3ZY/gzdP42OMaICilffzZlchyv1rcBgr
	QtKb0NBy7E3QerDdFTeq2gG/ndg6fSBbdb/60cK3fLLoDB7envE6Z1x7djNCYhpbH8HgRNW+G1t
	/vO9/Gx+ngah7khCT2gzaS/+oao9Si2mlZ1h6t1S4ARL31JOz0z0VJ8/89YAsRmDxvooFVL+lTW
	8WnUEZdZI7DTxfgI0rL80tbOH6IzGHdOb1tYm6hH7wTs5NuSAErHNoSvr3ivdfD5CBjOuhb1Gcd
	Z5+vBTl3J2NBB/zh2udCT24GnphYtZbxA+8Q7UEXY6YCi4b6SPDOIDo+2NpchfQv5Vvg4o0bu86
	k9GLoUhH5xR+LR1D5UpSr0Z2+sCRr16w12xpjAZyLaQ6OnSpBQnjwq6X4iM47CPkEWis9Q2TOH7
	/1wLKOOduVXTJHDnHTuHfCNDZ8W0w7/OV2hzrFdNz45VqHM5DRNdn4grPuqMfrZDeN9IBUBo0+U
	j9Y0BA0btAiBZSJwwzcvUJyzORl4pzAHC67mBdXEkAF/RtIMlCF7vwg9y9fimCWHMwZwHlNZWxi
	IlRjF3lX1wLrmurC08voWITdQdJT5crqLm2P1MZXeGVdYvZBkZK+X8sSyPKvUKkp
X-Received: by 2002:a05:6000:43d7:b0:4ef:82e:c82a with SMTP id ffacd0b85a97d-4f00ba95d90mr12156382f8f.15.1798108498390;
        Thu, 24 Dec 2026 02:34:58 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm27116605f8f.46.2026.12.24.02.34.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:34:57 -0800 (PST)
Message-ID: <6a22119a-4b56-484b-867d-2383bd6b17e4@linaro.org>
Date: Thu, 24 Dec 2026 10:34:57 +0000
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845: Add CAMSS interconnects
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The CAMSS node has no interconnects, so CAMSS cannot vote for the
> bandwidth it uses and capture stalls when the display is off. Add the
> config path, and the two camnoc HF ports and the SF port into DDR.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
