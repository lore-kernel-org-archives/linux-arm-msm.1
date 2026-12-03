Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305097;
	b=2b2/Tr1HRq7V/jBo798l3nh8GBVuulClTWjbxp5GcRylWZ+hAmmCYwaFBdaIA6Xah+59
	 M7V1sh8gDXZ+SQ6/lImZxp5j3pym3+3oZyE1DW+frLoestwD6LAlYRXZVxiPNAneJLLGu
	 d8uPqAgA7M9G5dV5YTFIzIUll1000c3xPcEs/rzvRMgFa2tx8zr+YT7AWPpDGqugKwmGw
	 mn8noomEF1l3YK9wXziBNaL34o9p83pDgRZyo03ca5ZyIrWG2BkXQL2feq+taSjXgs8hN
	 PhwWv/OSxBc8fGmUvmjiNhYyB+uIByOfUydr9N+aeK70ZNZhPa3fZBObOYXYTQNm6cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
	b=Gzb1gb7PwBjBmJEJIgc0D51xcfp/LqQY8pMO8ocMaKPNI335FEl9d1S8p0M0ufyWbawT
	 h4O9I71qeGEYveasOKOeqwpKYTYX42vNHokUwXv0IUfYGr/3n1ymIjLhdcL2gTFe+Sesu
	 /g5D0tmr2sWkcXUCg1S18O3Ly0RInILzqXLiyvKk/3bgJwTD3KzSkK7QOm1J0f6OzDsUU
	 7r6koY+8VED+/mt5bOY3TveXpwfGEM3qkVz3onEf8Csujx2lMHdFzJ9lTaOMQHAvRzDsa
	 pVUJc4+3d9QjcLro6mK5/jN0AoKINW5OUv9Qe5RZVW9/Hz8DNLlE9UcJ4dAJvgWCmGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CB7606A333
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so118534875e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305095; x=1796909895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=zlv0N4OGQE5qeRAFJOq3M1aV3f4y1H1JfPIbijUVHiBiuWluPDHd9pHqNGwK2Jn+Z+
         GeWmYcyoGXy9kErwxKA6KqVOx8neyx8vyhw+nniA3TmGUreyWvHzn5wQlS1LSF8S3q8h
         ssm88LU2EchDnIMPZaoPe7WJouPsqwaTSlwAYy020W/nrf18JaKu9I07XjmF0cBjOW1d
         l//AqLvaj4Dbmq5QtJ73TJI0+XA4cLTkv6WfYU+c2XHfEAssJlb4kNE9Kn8+iy0KhCcb
         4wDYV03Z2QMILch1Pga97zxi436zhwYTZAfyFaypMSS9Hn9+9x+4FbVOO5re/4QyQOj8
         U2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305095; x=1796909895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=WWy6LMpoP1HPoYjqiu7v/U4i7KSjd1pHiE4ybss62ieAEVXc8FyQpfL775OMoTRepF
         fpuMAr31xtbeVUFXyEfo9zhUH5/+9T4NS/Z/Vk15dU/MHhh0gIBWDePd7YB+r2r9Mi5R
         CsjvXsax6WNN3L3KOubqAXw75Kld4SmxkKHI61KMjuebR9V4AFo2YHnl9JMi9Xeby862
         P2qfr1Mq3/PnWGtZnQso0gVxhAJsHfWZkX7fJZwVz+18oWVJZeMJ1A4cV8TH7tQwtazV
         e7NjCnIAVChKGbt7DID4kJmj48iFQrLfs0DjFz65RJtNRnaTV02kDuxjGB3WXM8xtF9b
         xBOQ==
X-Gm-Message-State: APuU4Z9UdCOb0iuRFkdb9wH5XhQQuHxdObTsYnrKXnbDycYh1feZvy6F
	gO8KxILoNVSuesz15Jg5tofJhViycLOMBGk06XGoeAO169YpUSRatsUqiv+y0Q==
X-Gm-Gg: AZFdTZebp8rlmy/gJoT10NT8D7huvNrXNkUhU9qX/n6W3PuaDpiF43Z5joMUulCWkr7
	G588RtncD7+hkgiV6WV8kO3QkEx8U0J2LJn0y8bXlV/DlxQDWW6Hd5T/AazmgyU9NHAMT5DoBuK
	vD36jIacarOP63iH++h/cZl2PuuZJF9OgZBuCEeBcOpohfmlGh44MJN3OZyG2xGAf6k30HcH///
	N64K3l8scES1dyvipognmd7VxniIOxLAfuXdqAfV62EYuuWF62aTl42sFPSVTPO8wuoSS1OfwI9
	cy4tTmOHyoWcpL8Z55uw8/V5xcQ9Eq0XgPV+dYwRk90NKm2m3bStp51EQIl4b73xsJfsIFE7lyr
	tUz3Q+EuzxZUueb5Jo1RrWEyCW0Juq8tQ+47KYZaiyetreXoBw5zdLCyD39WQOFi4d9vnuqveTr
	uWJCCqkxY5SzdJkLpjJ7i5W/twhJaeerWYLgEcV3uUTmk70f3IvqH/xS4YIBfKjSNpIYMEzHseN
	6jKnDXCnE6i0v03HM5/603teSp2smAEy1bnn4MZvRseZihyUQ3WzpFCRW3rheYGQtFb2UQx0Ln7
	pMqQf/ucfC0kAIfJjtY3j2Bgik2JutFKC1wvitVAYGeKI3fHjNLUshBhoyvyGcSAUVcGkE7hQYS
	bsPQTSCFelZFlWVCayIgcIXw=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr853463135e9.33.1796305095318;
        Thu, 03 Dec 2026 05:38:15 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-88-41.pool.digikabel.hu. [89.148.88.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm79836155e9.3.2026.12.03.05.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:38:14 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: Re: [PATCH v6 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Thu,  3 Dec 2026 14:38:13 +0100
Message-Id: <20261203133813.3089-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261125032802.8460-1-rofikcoga@gmail.com>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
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

Hi everyone,

Gentle ping on this v6 series [1], sent on November 25, in case it got
lost around the late -rc window.

All review feedback from v5 has been addressed (vendor consistency for
the panel and touchscreen bindings/drivers, removing the board-level
MAINTAINERS entry, and squashing the new board DTS into a single
commit).

When you have a moment, could you please take a look?

[1] https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Thanks,
Abdur Rofik
