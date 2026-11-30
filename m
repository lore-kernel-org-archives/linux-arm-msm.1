Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059926;
	b=Tw8NG5GCABQs9ynG8czFgDwX43n+CdApPMMsN6hemKE3uc72dURAz0+xJK29IihVZxRo
	 tVRm0cdrtyCNA+0ptu3o0eVbRF52Qjqmm8yaQa4dhlYaViVoEYZC1XvQSNil2kB/qGs+q
	 MEL1mHH65cXhBfIXf4WUeC8mWmOMpD98FV8rOxmz63Y2pcOqXpp/UFUFQaAhrl6OPmohp
	 yK0dT281PzIQ3MGKTeT9TALgPbnEzGZBxlHkTva+mz6PlkJ4o4WS5nnoBH4BlEIZ0XFuz
	 rjBaxUYsA2ay6N+umAYknrkGFvdIKwbLtxG0mtm1ajHSezhtcZtsj236vpaEmhuhs7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
	b=dq2SHutSJ4TmPttC9JTfAsMXIIi2FxkjXPgJHylTqDENG2aEBBOevHHNHuxd6d0PlaZr
	 7nnhFAEYdy52RUfTu6jlqlHPsE4+cr7HYUPsxxIp8dwT4EMUJoC9b/EulVbQFdVnL6g99
	 uOxHUxhgIziyakgXqBGSqD9x0rzYyxMEe8lqlAkhoH7U1rDc/tgCgykdJdGqwrIePzMQC
	 xFQm3agFTyeLsmTk4eeRtIiAPXUydmUaeQCmI6Linl9c3837E48zt/Qjx9EcZsZOyk2lz
	 i2ZeC68JGmyxUZMjWThnSeYTcuTvxE8042XMQDGhAOKmhv9be9SFIOJvW2y3jUN3u8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdE7hjm;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A23606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A23606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdE7hjm
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4f14642adb4so6575934b6e.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059925; x=1796664725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=KVdE7hjmH/SWisRd1tcfGCTbmg82YeUfWAI1siYwmTrgno79OryjCwl6BIuTRg4K7s
         woHa/FmLkUNwGCB0kPE9x7tL4eETMm9MxqOxmDePG9ZYcO7WCQ4JztuT/F6cisylyKQt
         CrfZYmPp1iSqFI53PsUER22EW0ZMfKmjJsbVnPW0I/d/7MEs8UjyZMIipvhucdE11gLx
         Hs6tz6lMoOGogU9VwEOT26nVIDS4JSITzPl2Kbuysv3KPjkDA5gLqFXefgIWGely3ckf
         w4CHpJUx7b2nxX28Mv68cl/aULgCb3PqqcVLElwqZP07mnDwZnDZUSGJZrLn1fUPA/cL
         49Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059925; x=1796664725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=17dmzY0WPGrCLKCl3OUE6gzPjvq6GLed2kiFqMsbAdSrHKuE+P5m95ztqp2NUXV5wN
         i19ZMmQrtTja/5PEfofWzHPGC/i3mThEpDvf9IbNNPrsZPpgxOs4HT75nE+eoXSGQ2fQ
         kCequeSfZ0yoXpD9kVfRz56B3bWa6t3FyOOPdoWenla9rzY7XxdIYsVpRX/jdmjZQJ4U
         oYRJRGyCo1hVNdc2FSVVxLLszyZTWMaQgadOAVuPX+g04In5Mnows97WW8mH4d4t+xen
         Xv8L4q+XtI3Za3gvMBORIYCSMHCcLGf/GfxfhyHvXj4+hDlE2/MiKgnpMwWRzJ4xfRww
         wQTQ==
X-Forwarded-Encrypted: i=1; AL+hErFZBp7GptTj0AKqibub2OJEsOwUz3NQfGJwEU8VET826rU2xI53oghzatUJYn17NJ84xVUcx1SCeowm+9q6@vger.kernel.org
X-Gm-Message-State: APuU4Z+K0f40nH9xYQldXgwBhyH95jhfiureqh6sYfaaiYDk6jC+Slwa
	dxE99OlW3qs2LIUZ/Siq+UFvAfvt1tb7dw9jBvbOmQw6qKvv2w3c2x0j
X-Gm-Gg: AZFdTZerOlnpOgT8WmUO+9fgUqjOSrZLu+mIL6hv1Ijp746VC8icjAChkS65rv5MSxz
	iXTV7qrsoGCVLMgi2aocyYCYCQz5H85+mmq1t3BkNlK5y3gAPpIoSc0R2W0Lnbml1IFYRz/eRUG
	7dg2eQfFKOGEbxUzL4Dga+FJHPv9GYGmgdkaRibVRYwiRYnrmEYotUal7vpHtk84g/JuM/7jiPa
	a9M+JxErKBIY8DMeN0RefnwkbANHhuDD8F++QjOM/+aazxY6K2818vNeo7reVqS3O/iNdENIsrT
	P3BhseQIXCEcFYwUS0WzJ0KI2ZQP64x2ZNAH4gE4AXCFowCULY6hLePs1LFk0/wxcyfP4IZ19Bh
	ZgaXYeiM9kBRItpe/QKXl2kysLBhGO9S8MojQOnS7x+wWEFXf6dAp+JjLy/eqdTLFuO08OmLPuV
	LDAJGvm4DZFRQNKWG35JXjq3rRNbh2JtHFRzofYIeEf/bpZwI9ibCHU+YJjE2UkTmEZrjxFzVIU
	HimsO2txRM1STz1VVJwNb+jgGv6SUU/II9ETtE+PGEgLUAUat6tPQXPOpszBZOUPer6z7PHLPt7
	WdfaaCM46LHy2R37q4KO3AHPyojldFMPoYmEXywABbpZy3RvMnGUz1uaylSYTIKYCoiMxT5YzeW
	lkg6DcL2EJ7wdHx/pLrZd/xJg62EyQ9dDa/Nmk8YzYLWUOq5erv1yxnqIgK1+NaOl61iGpJ6Hvd
	plPfXhx66h9WgO/ZNR1QkGC/XbTnLyLmQ+avpJ7F2+2lK+B2QOMuLhyWFajFDEIpPeTS+NWyQoi
	K10NqwDK3n06nWkQ4gAeD+ZavEaIINZnuz0fD5Ymdft
X-Received: by 2002:a05:6808:23c2:b0:53c:8f0e:ee3e with SMTP id 5614622812f47-57a0b34690bmr36084939b6e.36.1796059924721;
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:5f0:920a:34f6:405b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm303355526d6.10.2026.11.30.09.32.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Stanimir Varbanov <svarbanov@mm-sol.com>,
	Eneas U de Queiroz <cotequeiroz@gmail.com>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	brgl@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13] crypto: qce - split the crypto driver into core and crypto parts
Date: Mon, 30 Nov 2026 12:32:03 -0500
Message-ID: <20261130173203.84058-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
References: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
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

Tested on an ASUS Zenbook A16 (Glymur), backported to 7.3.6, with
CRYPTO_DEV_QCE off: qce-core binds, the interconnect sync_state
completes, and s2idle still reaches full CX/DDR collapse.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)
