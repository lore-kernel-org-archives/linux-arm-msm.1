Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062837;
	b=uC3B6LDyd8OSa111kzEa9AeLgNKZ+w8yk+TJ5+hF6Jkzz5e2RpKM2pS3R2dAb+PWDVOs
	 VYwwTFJKWjpzku1HYde9yXYswmjGem5nxIIPmGDeJQQ8IwoaY0NNzEH3xNcBzSWv7y9tM
	 1tJZ2peMftYx+sACft6pCvQ46xCD2sbMII+53gEXtHt+nL+NM/6qYDmuVY6HwQ/DDjz0/
	 rV9xH3g8eBXXnqB+qc+Hu/rr8NLOn40gY7TIYabLT8kbsSUZ0LgZuZo+0zJZ+b4it55yp
	 Df39gWzo6c4bLk0Y61Zv9TS0PB1KhJnkX6jl3nkLfXURCRZRl+Ongnh+tpkcf7CLOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
	b=EqUPFc05bDmp6eo8gGGlzQuYDovTuuVEK4B4Vmq8Xi8DR0muoLM/s0RwCw8/vo8EAYTN
	 9h7qG53ippppmEm7AVStANyBwdRITtzGuuqltL5o/KkfnJcK3jqMrdnwm7SqEAZC2BJlh
	 sRercMOCLO/1lsqPCYccs5furj4XqHXd7Wa1nWAzXwa7P92WdzSBcdfJ6VwlOdraJBoeK
	 ejyAlBwW6ZeHtz5AcCYAa514AwNczhp7dcRAcpSUtB3ioVcdX7Az9cwvfKFHVr5Z42Cuj
	 lZCsuhYw3S7BCh2jM4VFEfQyetcdlTHrHU9pU3p900sZHYhbTJ+7T76t5wDNZp1aGsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF367606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 08:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF367606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ee895fc8so35015166b.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 00:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797062835; x=1797667635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=ATpt663j52bxds6v5nXbp/Pm6bX1PG9e6nwpT8qNU1Hhl/mbftMRJ6LMAb+KquqhMG
         19W14PdEHmFgXz8oe7kpBMMk/fiQWWFSnCMPJ4xbiIzIXsd4gZXGEdTGhqr4SxLC7JEQ
         dNxwsuoimLo8euYJzDx1/LCbUm1UdfEF7EJgtYNp63g0QG35u3AuvA3peLRaX0VfLPji
         NWftdLHCQmEFqHw9ck2D+gc2d/KSATD8cRu7UreZNLvxVoMD4nmW1LEXHR1TujciJqZU
         O323YXzkF716qU/kaLgdDfN0Sh90SnUrJRDvmaiDTLKlqhrHNxVbKzEG6jjKE8yoAOzz
         X2bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797062835; x=1797667635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=d6ZuXCGjECfu0CnhlJTPXnMLO2b0mCz8wqCwlbeyMPI/3HQ4R3i5iHWXHU7cfpiDWE
         rkup+vBslr1xK5sNIgBT08D8b2fk2NrfqLKhxch9LEkBgBaTZckzdv6OhfyQfkhUZXfh
         a49NaoagmbJSl05oWrobMaityCUBq64e6Xy9Cx2YOgkNfbBU+FRf+RP5QezDaz5gjgY9
         7rOc7bkiCc/jX3OJyHX4epLSDjZTqH1uEvCSIHJTmD6WX/qOHW7rUKCr0GnlfBkORcUH
         KUIDfn9TaltSaBIl+e8bo0V0JEajWth6Ge8mPe3Boe9lcVW8BafIVYvUz6PNDliP+Wrs
         1nNg==
X-Forwarded-Encrypted: i=1; AL+hErHrMvMuvi6i77ZUXREdmBmwDp3TMI/JuWfpXw7ZWQKDih7qexJMZAH9eXh9CLeVqcqy5bodNKWhC67jp17S@vger.kernel.org
X-Gm-Message-State: APuU4Z/3O0qplWOAAfG9hesd0pMCip1KIiJ4aW7jlF+rNvsMBpRRN52+
	CpgDBg/DvJ2Qf2dzuV8PH/RF+k0TkQEtPHDKbididiIxhpofWL5lf3Xq3WA2qIAJnA==
X-Gm-Gg: AZFdTZeOxTNB6NDPvhzFGUA07oA8eiZzIgWIQM8TudE0+0q13Oq5ym8WsO5SwylMzMQ
	4W1pjsU3GjI4X3nF+WxIFsnXSHorOXoTqB9Pau2x+5mwWItTAK18WPcfpFw1b1+TUT/lUW7fFBf
	NavqH7rwq9Vzs8VnFk5eMuzSECXkwbhFeckOwcj9d/EQLcoUS1hoFVspm7yzwch9xzVrfKPVs4b
	jM//JelvqXPaTp1DlaQGVEZzVMkApEsdrPtAraUsE+9T8DetSqlTsUjnlzHrS7vTlW62RK7yhVf
	mFOsT4BFGjWbSptXvFEUPggJMBIa31zPBkRszZjdzF5+Nktu6ciMKA6+QCjmTGPay29jg3zoP+n
	nM9b1rQhRsgKjgfljyhF+YwrQndqmZtByJZijDK2BslpjkGHqH0J2cJujwchtv2xWvdCAiQ16up
	PrKrt8YvNAXZlj6g+5xc0hVsXcbgSeQwlPrL+BCNTTqlf0VjANDnL1ru5jckvunPNqaCG6b8xtP
	dpsCBtaMh4obIxq7vh3teh6ukc5bBHHWVzGXVud7ecIbXzTyfCrZN63stOOECsWqPNSL1W7FUj3
	0t0PCz8o/vBX2l65QgZrCCpZsj6dxqmw6N6HuMbYGzQfV/Oql22SvnXFqK9DC9iSRZw6HeiMTzi
	jfpQU0lf+8/t/D8krApqg+WTAwoqLLQJtRtF6JZzIF9IXv+f3Pumqfubq
X-Received: by 2002:a17:907:961e:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c55f3982dd0mr24169366b.35.1797062835107;
        Sat, 12 Dec 2026 00:07:15 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0c7sm177191366b.34.2026.12.12.00.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:07:14 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	Roman Linev <admin@mswin.me>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
Date: Sat, 12 Dec 2026 09:07:13 +0100
Message-ID: <20261212080713.27366-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
References: <20261125215550.1834075-1-majidhhdri@gmail.com> <20261125215550.1834075-3-majidhhdri@gmail.com> <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Konrad,

On 2026-12-11 17:00, Konrad Dybcio wrote:
> You might want to add the remaining ones (you can ask an LLM to
> translate trinket-pm.dtsi into arm states) in a follow-up
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for reviewing both patches! I'll follow up with the remaining
idle states from trinket-pm.dtsi once I test them on the Mi A3.

Thanks,
Majid
