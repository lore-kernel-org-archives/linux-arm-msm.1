Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972632;
	b=zEBN1JvWXaUulxpX7qvlCs9yft0+RrHqhdoMoq3DbS5l5EQeoVIYqTm0BAUW195DVpyz
	 heV7Wp/s37OqKX2zgQOpsS9pGc+OU5nFR46R8g2LCKeOWuRecS7pCMmRcgMNvWhf4TMmV
	 K0dES452/2yrFHN7Ke08ICdL4R8Z0lsgI5Xo2S/z3dwB99BIJ1KGRC0Umd4sfdL5T1bcm
	 L49xcewZoRnC+qkDXOQk0Ravh32G9+HAq5gxKJRERP4UXr1V08rdc4D2ZsLA27udoQH5x
	 Q6OkqiGas2qzpLe/2WluUl/MYXLEP3eu7vFOhMAjGw4ouo/9/vWZK1NCTLaE+Vnn1tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
	b=O1GAJIvdxnPWIveYKsadSSq2wv0GX2jsgT8FK6dCy/czt+Yor0xSivSbToCe+mrCIqIV
	 e0QWfUxmKOxMhqGtHYp85iysOXI8pgAUdWPNDelTLCe3SHAiQ43qpLGNosyDWzrW52mgt
	 4yTuZSwurkz9zhvPirQQ4N0yKyWkIUkN07iE68pDPWw/3FqwL6KqFpwZGmXrrshusBTub
	 cqKvjI/j+f7lNYUCst5yVgBAgr4EDSyads0nkptj7TPFw6BrsFinTaKxVEQG7K5j+86+j
	 Ue3zGLp+JG9YMEJzRHDx2owfBhkkEosCjgac4RXhj0gdUXgEePVZ2kRNIbKmolpZWTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D37606A337
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D37606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso132597f8f.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972630; x=1798577430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=jiHXMHTrjStZIcpMpvCAjdZsqjUxlm4t8bfpo3jP5k7S/paS9EjaXw1v3TS64M54kb
         DOauHIHLqZsi1wj2qs5tJhoUhnYix6+U4WtUoR28n7pTqawJbsXnH7uvB7UICgINesbz
         lg9xP5Vz6DHsPIOmc6N7awg5hqbm/T1s6D1c28OhSLEqGI/1ZHDiVZRYkJF+cCN6wVSp
         TvjgBBFoRgAdYi6cHmjl/rWS8Ib9W7q7YE3/TMNH1TZ9A7Bu52gwWNBKCkVPatPGlvNf
         CNEXkm+gPfI6xApYdxWjyfsqOF+FEu4m3ESaxAeS6h41U2B5MNWIedGxJIVECMw+Qdby
         K8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972630; x=1798577430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=HUpX2/T9POKwisdKWCSNxdOgIuYWUxISzHUjcQShfSRh9xPmYWhLVcKptdgdNrf4d1
         nMWwZWUKIgBRr92s/bT9fkWQ8p8TnwoAsw4DU7Yl5K5lnjegNYcVXE7jv0R7/VpZGk1i
         a8AoxxAOnGTsDy/QRnt9TBbGkdxIGtCSQlpNF2SpgtNa3REvwpCjQ5FAQaPAFDP6HGHN
         zvg+H4aG5xyH+bbpqSrXrVxvpoT0dsezNI9J0xxrb6sZqr6d6JQAx2m4Hz4/FTLxIMON
         7buUeABSXqe+EXuBR2QV4IXD12bXCJhGW1j+kZ1Zy9sGdA1izMIspO5YtHU24vQ0fOsD
         hR6Q==
X-Forwarded-Encrypted: i=1; AL+hErHW60/BZSPT+hxsYfNwSDVv3aXuaEguTPjFIyYVhkcD7eK3gbkkTc2j2nqNCVkuwoPAooauXj0Me3gkq5+Y@vger.kernel.org
X-Gm-Message-State: AB4q+uFjVnW0pU2qPhQlJLvgtfv/pl/HYeEHm5EXt+OForScrUC1xvC1
	46dFELZUqaxrVvlXFRSGwUUSXQLUMzGdKnoXlXhj9XUaEPmp174IZOUAipvTj1Ru
X-Gm-Gg: AZFdTZdqH2b2lrsjEQOAa9k18cglUU65qA9n6XoNK1/ox5ci9hzuOnViVf+M0fe9rfR
	h+B9CGcwJf7OF9P3II6UV8km84dJ06dKdC+UU0D8OpBL3ZUqUzAr5oTjRIF43KoWkcEUetAjZz2
	1CXyYVJmD7jVcBlcuxw0ubOLMvoIaBy9+YVBW03tL/+HdO1+/pNkr1+Q7BbgmcSJilbuke3pSR3
	Ai5yo7MAYXgoSk9SeswS5CPmwq2D+Kj/QwTjLbW0tiuK9Armuu+wzDEw7+2gWpSdP67DEj35EOx
	e2Oj/FxpTjjttq66iT4MPAcGhu9h2WbSGZAdF/IIowyWedmFdXm++XRw7e+KTVNPts5caboS2Ys
	4Z9KpbqN8WCDa+1TWj1dQXIQAkanJDMLVnRHngw1mAd0CBeZDkbGNaUoddlAXEWIOYziulgx9Ou
	lKtS8sbzvna/X0FnMQDJ/qNdurtDvm/XkElX7bUmrNTLtH2ir4qgspiX6PVqBDYKi8tLxB7TmcV
	cXlcyzN8wkZNQw0LdOIP2oz8jxO6mbvazZnmqNOlazV7r4qhQc2FgAPC7hwrPpJhq3f10eDrWNT
	UcNtSN81NlieKpBo+64EMOy0Xu0psbDwTXUUtdtfe7NdK9BZ2LgL0aeyu4xP86ppsp9IGlniLqz
	Qe3GZVcLgF3/3Lb7jtm9lqsh+At2n7u205rU=
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr51939965e9.0.1797972630173;
        Tue, 22 Dec 2026 12:50:30 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm207041975e9.1.2026.12.22.12.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:50:29 -0800 (PST)
Message-ID: <3fd8b506-2dfb-4974-9ddd-3b93d9cef4df@gmail.com>
Date: Tue, 22 Dec 2026 22:50:28 +0200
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
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with this driver on top of
v7.4-rc5 (SM7550 support is not upstream yet). The AW86224 is at 0x58,
with the reset line on a TLMM GPIO.

The chip ID check passes and the input device registers. A 1 s
FF_RUMBLE effect at full magnitude takes GLBRD5 (0x3f) from 0x00 to
0x07 while it plays and back to 0x00 afterwards, and the motor runs.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
