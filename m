Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794145;
	b=zURi8z/nCR6M2M0ILS3AR9uAqXJHhBAMcDELWRVuNVRX9dyW5Btfq/3OjXl5XNZOZQUX
	 nCMrU756avVHGBA2RhqSv/WE4B/QJEex/QZbYgyZXEFSJq/sgLDF3sB/PUIgHNlpBJ3th
	 Mm2tD+iQI/XMFeqtxu3n8AKmpwmrc7dPxwcLlhT4vO2ENxRNI7BoYod6tx1RX+ZEVZ/hf
	 AF0rtKSrHc8leOMEJ1rRNsRApFhLc8WLucpWKVr03HAY6CrJsjUbGcB5OA/IADs0YNJnU
	 vN2XoSN/p8g2W9ekUxCBX3PuFfnquOTomMc2wv1YXaB+K75OVLnCmGX8g4ocdUEzooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
	b=o84nEUCbHKv6/tx8/Of/Zz+YdZjJTfu9UnSV9/Bzr70cds7Mx+rluXX50lCUoyMxRyGs
	 0L2lh1nVCbUCLx44Q+XB36LDi/L1agJCi+2ySHVtJ4Ias5pEa+1EVw+2PuSzus+9PXFJ3
	 c3nLbwdL+9YxuQttko+vHkjNbvTtSAI0Uvk/5fvhoeiYlXENaPdmhKP95Xyjin5/EA9oE
	 6gxygrslTK8W+ij85Qey9ezPmE82Jn/aKOWhdf504NdMVeF1Y7MDc98I90EJxfTuw9hwU
	 uxfTaw+tgdxVYYip+c5OUaApjt7+oCRkpJpOEcLq3MUDyRUaLWsFXgsMA9aDNtlt2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221FA606A333
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 19:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so512775f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 11:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794143; x=1798398943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=jpMKVtT0ZrbGmZcBMUFlxOFubnmqOFywBNYgOLUtTFXqBWfFokEJAXWRdwcmyLbGNz
         enqw0STSVYckpi+qkmRiX0Tf3rlEt745FIh/xJ7IkxLYMwAFP9yQ8wZMvKdZEGIkue3J
         bIp4Obwmg7Xvbnf7AY4HiRSU0zoX6+DcMwscX0gfryst/mdkZ5JGpyDiS0gOd97TDdZI
         //JDtkidNYm1VJkUO0OI/Pz6bH3X7hQ+JTo781fVSjAnZyB4JIDnrjZmSn7Oo0PokuOS
         UbzWyRhLcVY/IcQaXW8DZAN6nUQ4mj/lBz1LRNrchFAzMd8UCKuqnwGLDKRYUGH5X6xY
         u1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794143; x=1798398943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=GYvqvlmZVXHwE7d/AiTeeeixY7S38sPMECkP8VWEqZMCRaG3e6+1qA+8YzPKLwHt9+
         P9l+yhWYg6NRmmrMQ9ViKl4Bu6l49PROIrvXCJ8mex43PAlKmBjITv/DT9njYuT5Undg
         eSatEoffn7AJi0P1J+FxT9Ty+kZtYtjv0+0AVNgte1cJ2EnQYN3xD0eXVs+UQAC9GFsy
         qD9H58x/1HAWhZXpm92nfpk/8tpJXHSqf9yK0LuNrF5n71xoGagtlq/E/6OOHgfefica
         0W+kyCzkxXSdalQtvwNeL2nff4xa27L6V7SAJygYScgpyTWeH3MeVJnzkta8lutr+GRL
         HjrA==
X-Forwarded-Encrypted: i=1; AL+hErF8PzqpQqDIJ3x7kF+Loe9+MFOIKWqEXL1HXPq+rmNpvBdlghi9GiDjBrPbg4DMZ/aZ7Vhp6pItydpxLdgT@vger.kernel.org
X-Gm-Message-State: AB4q+uEa6L/UU2bIsieD4AlllBZxDt13/1XRPsmVG4BAdE/9FRISsI6L
	mmyyZkCgvtE5n2WgjcAnTybTX60aH4mQe+gYN6QTlcfEpAagjD/JQwVt
X-Gm-Gg: AZFdTZcOy8AIvBZzec5Tcw1ojla/UV3Jjr5RK9CE+Ud4m+1+2I6QNwBnxq9TKTFe3KQ
	WYMeZ+gSRp1mSByrKWxq/kbphwRnxLDgJTNyLfNDX/yavNsSobCL6Mw87va0Kedqu3ASmUIi0kV
	y0S9kw1vF2ov4iOqhu40Zer1nwu6KWsVRXyqwhxWze5cF6pWLoKv9/wkSkiFEmqOX1PNvmIm4Cd
	/WsqbSg7Hbj1Oy+erPmobcMxLe7hHq0+BXT3EFWQCbcRwm6j6dAja/g3NVuORsS3gsj/D1psWfZ
	izVfBTQ9J2mmk4//6Xk2Fz5YdrWNKiUtSjqt52PEFV36ndUD1GgOgSy9T1MVRyEilrj5MrUpyYF
	Sgnc6JtiC5fd2TshGk8WfDn3lxHYre7lfMQIhyc/PCj31zC7/iyYni2IjB2B/gTw5xCHwIULHAl
	rn9v5K6RH1pl7Fe+NezLevj+kAQJuJiMg05vAqDQ+1Y8Nj2AvjazykexGW/R4VOzYlQCfcaSPr8
	Qfqpp5TIXUQz9tfCWYMllf6N/RHomJdrUK0s1LHivkgdLBcDXPSMaBLSR8S3yuPBUm9f6457ZSR
	fCvlRbyRE7nF6FE5WHqfzXlptBKdhr8A2HFrc/E9ub9OD7maDMh2hxM2mPihiW9PumPpj21mEPg
	kQKtMHgdtgUEgU/HeRoLAQLH7GhCxejPGMgE=
X-Received: by 2002:a05:6000:4388:b0:4ef:dfb5:d650 with SMTP id ffacd0b85a97d-4efdfb5d8ffmr221533f8f.2.1797794143318;
        Sun, 20 Dec 2026 11:15:43 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12151224f8f.53.2026.12.20.11.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 11:15:42 -0800 (PST)
Message-ID: <252a871d-4fc0-4657-82fe-a50cae8f8938@gmail.com>
Date: Sun, 20 Dec 2026 21:15:41 +0200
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
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
 <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Right,sorry. The tag is for the two driver patches only, 2/5 (GCC)
and 4/5 (RPMh clocks), not for the bindings.

Best regards,
Andrei
