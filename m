Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727739;
	b=g3pSQvWM9bLBJKp35g2Ffi5/8R2qgizkuYdxXs336f1Qv0szcKT3LGcG5iPj5dztAFI0
	 2CWbRZqtPf6ZrzigWB2SCBh6Pub1I7rZXRuFjA02/K5SIAFBlvWcamvqHKb0BflsRi/AN
	 3LiwMSwQIc7e6/ODiar0QXs2dU1dGup9bGvCyEtOiDKQdtL/N+bVHwafMOrrHaXSdO0DY
	 6MJ3a7NlnFSRBggPiwuhoKIF8Pj6mELLujGvU0fHp2mpz6AFIVwT5Dk/pn3A0NhjG1kZw
	 iJLAVl+JG0L3meCRSag3FfoUH6Pn8oKGX6ynpLaTHJGpL0NlIX04+ajQsgShcrB8toA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
	b=WdNhoUuQz9eEGhJ9JIvNCzWNSvXtix1eKj5B4uRZ8a2SpU0rS7LbtGUV41zci/zAZ6cz
	 2nCqqQ/bYjsPQAvwJxG94cuh+qSv01m79o2eZAqK+EunTuWFLJkCihv2F+dkmdefrpXjx
	 mdLCrJ14pk1ycwC/kqkm1ydkX+ClaE+X3cCI0fXkyqXfUYn+UMUUyvdq18tDgkw93qwjd
	 ggZATBAHxiv3u15tkweRfQiBKYdRvWRThFWmh29BmGrQ1Jk/ASCn9TWvEuJoAQGmUIUcF
	 h6mOruac/BPI7dDF/sm6u+e+oQV49cK2kv63obuLEmuoqD5ZkmuEE/hg+lQ/tMVMwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=txAmc7Kp;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2219606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2219606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=txAmc7Kp
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso1429831fa.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796727737; x=1797332537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
        b=txAmc7Kp+vNENPT729V8BL2OpmiCPRbboAwz5eRSS9IT44THqZdyUgrci1PxX+9KAh
         vjeSwolUWW+cEvsn0APb0PKyPOyjI7hJtgj1emTIW/2w+Z6SITZAycpA6wUrV7jV8Q0O
         mfDsTA/a4nXRIRuNWVzvy55g+f3JlX4wUOvqbX/09Lui5TmE6l13Vp2zuWHCPBF4CVCh
         OooveIRGQy+PJEkCMkBG5J+IYDZL9n2iImqCqEbZoHy1y/yyECtYBA+WUNCaFICS1ezM
         c0E5lGO8JArj4l/IXx5iSRFpdWSLpnUCKNDC7RqtNEvz6B6TRKh0TPeOgAA2LU+JD+1B
         Xolw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727737; x=1797332537;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
        b=bCkVnA9P5LpZcru4B1cK2A9o8A1HMcEYch41g6fTpE+JK+YpJK8OW57mQdbpI0vOVu
         Vybhb23Zk1OJO6Y2Munh6pCV6inU3aiMPKx4d12GQfSLIcLqrcaaxRniecD9PnVoQqS2
         EiU/3JqO60kVTf5aGGAjMd0lD8d71ZZaQi4t7FY5Lmp+2s/QPOEUZE+S+SKlbRwLnO6K
         78P/9crGe9vdYZ9S1XGBRkWVnAUARNzc3sooeWgcE4a4k4qDefemO6FpKGl9DPQ/kRC9
         p5TbsJFRjUpXY8WLOpJDMRi0xT8IIlHpzFRRhNKdjdEszqvSi8X8Wrw8v4S1CsjxQXbp
         8Y7A==
X-Gm-Message-State: AB4q+uE6H/yOc3eZVeivmBzyNR6mwHmfQEUGzwHk75IsDX3NyfYFAlGK
	pLaZQO7g6QbPrw02ONvMvaA0GWdHWoAnPEHNFEuxcWnQzw2MZtZ51ORQLR9hPNu1cPM=
X-Gm-Gg: AZFdTZe48R7UDjIJ1NmgWVoaVza+78yKRHLPcCjUdkkbvZaeHQpyTv5SYkbM7gtpTvE
	SuXimK6HcP7p4ziMrJrZE+Oz81SrQbRD2cBGpPIM4GMP+pYbC8m05ckKoTsSImgThyaQAZjjE1d
	i3vLk5MHbXuGYTX6s/xDyyIdmtRltCl7aVEw6t6jQoc3u+0U/d2N9LInIWGOvKaqO8GkTgBCzue
	TITz2f7EEvgjXlDDFKCcR4KUte+b3fvb8M2TW29VD+k5DmdTMLuLkNZfCG0n7yC7ZmfsDEjjlsp
	XSXAWd6yWQGdJBa4WWRjkgzjdJ2ul/T3hCJP3ROkRFFu4W8SUGPAg4L5PSm8U3yWZ+LjHZ84ael
	RAPAuu9sYk6fyFNFNkezfm8iPhcpUKYKEdcpbPqF+Czmupwb9y3UL2AR5IVJ7h1rhlOUS4fvoUO
	JeTcSCiG3fVuSQMFr8qsWTM7MAWyMxCasgMCTxPJAJxkL8n/M54uN1akgAxU2ej8SBH1S4SfObq
	d3dKd/LGytzQ0ws/WO5/zipmoJD4r3LN3LOQvHV4/Jmb5rvDyN/XEWjQf4NgNSsFgxAHWtabHPP
	VRCqFHqwioHS1zyKif8Dn2X0spHNRtCOteiBbyAyBcnnOTAMCVYGhghOtAcQCOvfmrEkX9jJvio
	qTkhgCQ==
X-Received: by 2002:a05:6512:440b:b0:5c3:99ad:64cf with SMTP id 2adb3069b0e04-5c399ad678amr1876167e87.6.1796727736889;
        Tue, 08 Dec 2026 03:02:16 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39c81a77dsm1580161e87.53.2026.12.08.03.02.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:02:16 -0800 (PST)
Message-ID: <9fdb3caa-7b8d-4c37-b45e-4f09dfb9e570@linaro.org>
Date: Tue, 8 Dec 2026 13:02:15 +0200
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
Subject: Re: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 11:03, Nihal Kumar Gupta wrote:
> Add pinctrl definitions for camera master clock pins on Glymur.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
