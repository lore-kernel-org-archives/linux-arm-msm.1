Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783300;
	b=JRIgtDKvqbi/3P2v3A1BduM3vjWttnedvAQQBc/hGolaFEtg+Rk/Eb+xXDOeJMboxsPD
	 ROtIE/UKWr3n+ZwuVlY+ICw5aO/J1221ytu07DQazUytKCMKH9TY1IcDUImGOJtwI6Lao
	 LHJ5jqu+eRby9Ucpwpv9o9ajMPskzg7/W9LO98twXdlKvOv8sl8LR4QZQ56jJd/PTj14r
	 rUpG7YxFmCscbRKzf6YnIwtIvjvFWMWVD8cGHbu/kx1dP3qDnQZlVaFuRlPJrmE4jQSI7
	 bo8zr0nS+N2Wi/BgAWTki2QLZbA9w5GODW4TEV06vfyHc97H8Of6BP8j56pxdn4U20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
	b=09n0DBVcfRAWR0WvK1NbEKyhtiI7jOiWm8/DiDkiaMgULjdEGasp5HH7sYF5LSm8svsi
	 GZs/4hSILjh9LDMKZZrO9uwv04uyE3+/Rse2d5yER6tpcANIiUQ65OsHr1D5qXMQSTQwj
	 4cMrAN/soOGA+6jezUAbLPlo3sJoMUyUwtOd4FJiBspBsfLPaBEgDi/GATEkZBvvxt9hT
	 udrne2C0Zx5HtNP7jGVtWC6ef0wFfPxZGx+tE4/B1ktLsG71dq/EcV6+CaU73a14R48Ob
	 wTHpQfsNRSRzHd8+WOWoS/FoEmiNwLCrQqsPYEFZlk8JQpie98p4oPD9RCAYao+BoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw0zn037;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF205606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF205606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw0zn037
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso423712f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783298; x=1798388098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
        b=zw0zn037aP/3yNrCgyhg1F02l1XX29ua5pegat7wwVYZRo4k0dt2ngY0kFhNICsRc6
         jUYGnQwGVFfPuhRMjdBeuxOfhrsXcVbl+PDJgXQiM+ryHEk2iGexWLHWrWAAMYt9+c+f
         uXtguLdI9gz8tbElqPARpyXmNNmdydCb3EZ7MQv7A9qYcRtW81YOyqoGFmVWltAsA+8p
         HZJllQohqoILWAqXaJpLDVS4/ebE3BgJ643jbUc2Keu0tazjKvzk21h3XtLbwQH84/G6
         UIlSQDyAaWjtE9jKPhMNIpbsBv+CoWlZshxxzlRu00EyXT8k4HQTwyuNnj4OmFgCrEJm
         2qow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783298; x=1798388098;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
        b=JX6vwAqrZ1XjBRVSSUqDKwOszsT7gP6kB4NobY7qwQSL6TEykl2Aah4u+CSREd0ssh
         2JZ592zR8w1V7BalLijUYVmvfjUabmqyyAymda+dW6cQul1fw4YuPIxNqS5N8dSSQNdQ
         vYIP/oIOm4ahjgCjHMJy3gRQ/mjX8723U47jCY53y0X2Dgx8xxnm/eqoAdCG90NNIgh/
         Tib0hjaN3DV57CsvE2jpK+ObEF9BVH+kLqIKKO6SU8joNU1JaEAKTeMo5sQtmoJRT7nS
         Ar+SkCwm2R4WA8/cektX9TixFaQOtlOaNgNzlp3FmT3aAOFV+QUaMc4JKhX7wWErdlxn
         N3AA==
X-Gm-Message-State: AB4q+uGLNVcNaqLAjBmFE38b8s5M3B+xKYUCLkUuiLEgeztljEkyQYlT
	sOjdtmzCYSe/LTLXMaQ6b6i6Ay3tGSFISiCwmRhRe73cKD4YV+GB093G
X-Gm-Gg: AZFdTZeNwYZ7eJPYqPugQaUrVtD9KoGrXp4s+5eoy2c5Mw1tHSfL0IUbxv1HpttOLHU
	PoeZiaxGbALy4nMRfmmZ6vE7bKj/hLDFm7qMWt9pwDf4HWAdsr2xsIseEh7Vc3hc7DCGOy2HYnA
	+/Dd2dJjKkBOK42fcEW6u5uakvu+t6/EGbsi0s43PufvysHIi7lnnHS+alj3b8GVCMUt/pLRgxG
	SL5CC7Tr5jUS5KPTAMNTdPkbvowOGCBKp7wFz0Rbsu/uCKiXLDXPaMrT7kOj0allRgfsG4Vu68n
	rMh4+mTeL/6UhB3KpRGrdbRlTqmk1fHf9tNycAvA1rf3ViT0aqYDdFsHn/i/XkXnBmIzjHAkO00
	fMiHUPEBxCECsJsou7Fmam64iUHDElAGP7w7zIEyaBf+pO/Sf+z3eGNwMUfApp0A9iTGfgKoo8q
	kZFYAv0jM3hQBZJ5DkPhMAC7O5VJ4LFbV+tFhGJDmIIQLcywtiqdwx6HWYl84zw1fhQFckdMRox
	6WilVTtuFMUPntVoBS6LKY56xc6/r6Cao/pyoqvFX9kvYVErpZXBX+248yivTTkYAoJFPkx1Ke1
	u5ZkPdiYnrBPer4ajR+HX/LDGY5AaylGR54lGcEXYyyl/Q1iTtMg7bgoVHvsRztZ1ueYcb8fupp
	giCmsY4xA9b6I1vJwy+OUvnxv44+It57IF7Q=
X-Received: by 2002:a05:600c:2e49:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bdb2535cb0mr53567005e9.1.1797783298359;
        Sun, 20 Dec 2026 08:14:58 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm121508135e9.4.2026.12.20.08.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:14:57 -0800 (PST)
Message-ID: <9ab70215-0242-48bf-a8ad-d4781bcca28b@gmail.com>
Date: Sun, 20 Dec 2026 18:14:56 +0200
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
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): the domains register, CX
carries the GCC GDSCs, and ADSP (LCX/LMX), CDSP (CX/MXC), MPSS (CX/MSS)
and WPSS (CX/MX) power up through them.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
