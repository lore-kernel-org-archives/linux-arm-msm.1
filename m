Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782941;
	b=ltsP9kbqLPw1CqkxWKzyd3FsB3zcDzM5zQe+1z+9lQOsD4P6Ysas8fVEJte9J7INr8b9
	 KZXWUOgPVY3ATY47/hAXvqfHoJWO3hr5CFqCrrIPFX97BMv8XRpseo5uBhGuvyFYGDWW+
	 JEzBRowrtvhi5gS5Ij7AVYgWaqNIISSw5YR9YsUsAfpdHIbjuSiH+mIxaNlPKOzYQReFd
	 6gAguyeHbdKDT4caV1u7jWU6wgPcVI1GVT9jHjJOXryH1BP7zlODWMrrzlFK7DJnEETnp
	 /I+TcttuywIkb5RvNoNWemsO+wtTXZDdNZ3c/0AI8BV0wv5DrylFdyNPmi/z1Kh5uCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
	b=H9cGu/l8R8hvGW3JtnZ6qwRAIpfavCtUIEko6lCqocTx4MsflVASz7qRuT3Lpr1OSlSX
	 o6/Br3PtV80YvFBd3VOw7YiirnHvoJNljhEbsEXGt7AKwfBZH1clINTvvTfpzAelzbJCx
	 Sclfs9vEtN0O/TwhXBvbjdjiA2lpmNBEnZvQgqx0JDcFiYS5cZkEV+9+16IkJqmvce1z0
	 nYCJaOC/MQaupvd6YQo9pNQys3yZ/JMmj+nBmWbnXU7EPYg7FPMd6mWtZ17ouZL0jnKXQ
	 R+x0PwP8uSjSZEFehGvbTIYx56z85mn7xLu9tYqkJr3VF8Bw/D3SRXMboymT67FXifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BAC606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BAC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efdad4c962so12698f8f.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782939; x=1798387739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=glkzrTF8hQjHRf8Z0wNOGC+oudgS/9rSH+VgaZbMFdgaJrEh+TNOhRvWlKJhJ7ggn9
         tBkBwRN7En9fd7Cr4VQKwyOraUhoYwbiHe7cvy0KoiZbZmRTaXWdTTHU6BNKVzbnKR1l
         sFdX7ypzrJYLBFlHU6sEoqMyRNw++ZIfJOfr+cfpO2kzMrJKQL/qgGQ5j6Heq8ZbCTKV
         x2ue0HI0AcZs2JEgydD3Wt/v7LkC2bINw2WuVUIY0Iu0ESD6/0qO+y0rwJhaP5pqO4YK
         bDuuit1Di/Wb63/+vFKPiOfeZLQeP6WzT68WmH4d9XTT+LU+gdXkxK44zQ1m7AvbJUJ1
         uMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782939; x=1798387739;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=y+HYiZJcuTE4elGTiHCJnevHMxdYjyPPZg6yla/KbgeDGCxo2tY7zhdQKrz7SRSj0m
         /9BtzecOAamuS6A87RU4HGHj1YoC6q5i0kdsV1h/5CvPtgQC/4r4DhjsrTe5A1WjvgmE
         kpjRUF4Z0n/24vSjH8m1OBa3F3130Y/OXuQ4zcpm/BxGdnHFvByzRxhnvn3g+s2sJe6V
         sN2TV7MWL8mOyMtNQqb4vD7Cm5Y3rxg/9oU4w5XuLC5ta7xIEPOpaIvBLZdsULbVdZv6
         +Mydm3uzE1pmv6CY6wZw5kycooCYp4DrM3E37tISm1y7SStvtW9arzh4109O1X6chbaG
         3nKg==
X-Gm-Message-State: AB4q+uENWTvZQz+ZMhRyQWdAOffpHSXDVIFP8NhkzJ27vbZE9ygVfmy2
	Z36SA5YZc+5bnYD+ja/GqRA4Ys8QE6FBZ5Xj0u602LiiPYmqWp+13wA4
X-Gm-Gg: AZFdTZeiC4A6JHEjGXjKN5aXu5dEIl1EtkyUEA5k3du7hMYpBI7Pm3C+qLvblKgS8bz
	ie3wRbuzr1Qp2IDjQqU8SBmlJFCz42cGZacwN+CYSH47vPURmttIICl6HKvdl1VoTAGwjvvg4tc
	5nWmLLEkEW+2LVwwcotSAvpMU420/4I6fo9QVRHQCTysthkic7FanEwn9fS60HWMhB+uMG/89Be
	Ij1yBbkXXQsouN9cQXfpYL8mBqiITVsa2tIjIOVLjkLvNZSR2siWVLIWfWP6Yfw+HVVEMgo6fZF
	nD4U2fUiP1endZkVDmpCvEZUCmfJPS6/y4DxzyvET6yXgcMILnxKhtsF9PjFsvCGWJHGfqk5+ya
	a4EHdmCFopTkkVeRSmLmhckg7l3C/QPdSHhdojxQF6fo9wYMdaVtBhdp1MD4OaX++pOxkmh4W+2
	0qBTjbCcFQt60pz3S9ZBwuc3nn5HnX1Meb/SY955FUplu7eGbqzV/9PCfDckergtO3xbMfFDmRY
	QZy5JuZz79t+ZRb2V9hoUVcTkcVjgopXi96jPfS2TNNTy9mJrqtdQw1tfG0bR9ljzf3WVpnwUw8
	bU0s3o1QpilWpB4YHyl6K8cVS5PpM6d6l1EEIDJYh5ZEt6FKEMm7dM2GCwGVr4gKwuWVyLntQJJ
	bIbpu5oW/9/nGgqxAT9WuD4jG8klcl2+9zil7
X-Received: by 2002:a05:6000:454a:b0:4ef:d91d:153e with SMTP id ffacd0b85a97d-4efd91d171bmr643452f8f.6.1797782939017;
        Sun, 20 Dec 2026 08:08:59 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm11048861f8f.48.2026.12.20.08.08.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:08:58 -0800 (PST)
Message-ID: <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
Date: Sun, 20 Dec 2026 18:08:56 +0200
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
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): gcc-camano, clk-rpmh and the
TCSR clock controller probe; UFS (300 MHz AXI), USB 2.0 and the four
remoteprocs run from these clocks, and the UFS and USB GDSCs switch on.
Suspend to RAM and resume work.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
