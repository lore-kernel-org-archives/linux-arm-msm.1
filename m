Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644172;
	b=yOrlc8FXvaUTsThb10q/MZyNXPV7588o2WGUdHezaTbNFgDQvigRP3Pi1ZCW+lDXcnq4
	 fGQKXwI4ayqTMu8NLP2UR+Zk3NeJuKzbMwkOE+xgu2VfYo3HVUpBGOete+NY/9hLgZUal
	 mjXNaOPdoiOmMuckPG+/QuPeVXfhnpAkR9srs2ZBb/cmTLIh90peMvtsVqQWFeuULNl3e
	 /iZIfYC+IQlq0MOrr8UipBy2PU25I/t+1YVmX8JGWROw+dMb2ysmeesCUQunhKahHn6DX
	 WSKyLDzuTQWGZMA0wcXowXGjfnWTsi1+srVOMjysHNIciSbnEi4VPU0SUPHo5zJR+0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xz6VdEn5UbH1/Uo1zNgXI0wvbJiBrpuKWZeYPhn11sA=;
	b=3Ya1AgBdY9eh83QloqoL7pmMBNOE6oe/E1nJikNmtqb28bzRnMrPKgC6WgOhay79NYqp
	 AupFuhnMLosp1rtiGHpSrAy4stKJ/7JssV5GIj5y0EUlMQCPueHsCgchkz8f7LOlyTOxX
	 YNGYAoAMPlaqZKqsnU4djvZV2CogollUSNkjtF2G8eGqXrUQZ3RUzWBKVO/1HKX6qBtK1
	 zr71lgsdemjjEljghU8TnmWa2pLSPsiuKGPjVFP5yk+140hJUR2h3atRuBdGVF8b5aURh
	 8LXoH9XyqYRcMoFY7+gOICxcgAgaI5MSPSeojulyiDUA8xy3VPzRQdqJaNf+Zbr2EHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cfm1mfm0;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D310606A335
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D310606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cfm1mfm0
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so528381e87.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644171; x=1797248971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xz6VdEn5UbH1/Uo1zNgXI0wvbJiBrpuKWZeYPhn11sA=;
        b=Cfm1mfm0hSu+UFK6ouQIpFu/CRRgiioE5OpYQmqgOsA2fGmNLcVCg9FFCMRXQmXuSi
         ufKNoR9zeJEp5N1m4eFJsPUF+Um7kAtaRSHrDnJRnw28ukuSDZ2H361gmOboqmGj/qKM
         tl0GHWE2TkZc2C09Fypmr9BRJPrCOuNLAm+41OJWdIr+JZs5AXk50Gl/8aFh0X1UyeFY
         TL4XQnSZp+RQNcJ19Vw5UZUVJWe94Kx/aK/Kmd0AmE0445eLDYDcs/FDqqpb3Y7f1m4V
         922GnSX2cnetiFBeKgZuXoBPNyvOpSdj6PiZ+UB/4e3XvxqnU7M8hr+4NGFRWmOK03BW
         PlFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644171; x=1797248971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xz6VdEn5UbH1/Uo1zNgXI0wvbJiBrpuKWZeYPhn11sA=;
        b=hr1tnoLqY/gUU58j21VPq4fOrHb43GT4nX4WY1wiE1E8nPVoPaGfYgYRT12gtYKYp3
         PDMub+72tePdznOm3y9g6eoN0EyQOzH6Gdv2A4vlvbbygAB7iTSEt2I9pjr9rE9bG/3Y
         VbDrwxYUAd2lUljYFeYb8B+BHAR+qyNJYe2FwwcVp8FB+J8ZIdS3E/KpOJvg1wTkFy0l
         lx3yf8N0PylXWfFz0ALbKZf21RK4q/cxOtVoBate4yYb0T5etJda7M/2AQBSjZrfi+ud
         HAZ3rSZ2uELX1MahEcCMfjDWlshNpn3HgvQ8uAyKyeY6SF1A8XHXSD/pGXHSot3SYhwr
         YDqQ==
X-Forwarded-Encrypted: i=1; AL+hErFpp81/9jnoYdLuCgTCR122cUC/ORTbzus5hjjdnFitg7NWfYZOpO9QvqUNAqXHutmX4UZWAUOA+UTFdrMB@vger.kernel.org
X-Gm-Message-State: AB4q+uE+hMFZca0zfuuG8oAeLOs59mj5LVyFC80moYMH5DehCmd3JmDM
	vGuIDoahnnzmcZ8+6dSlD6B/QEOTEDvrTYTyuGP9JPuaMomu9K4MYdtf
X-Gm-Gg: AZFdTZdAsfkD132cOiDCbD+0T2mncsxS5ZTlUcikVVSxI+tZfhpvXpiZKX+mfllaj2T
	ObDQXR5Jtf0kq8zxBrorhch2l9Iey9KoagwAtq6PzyezSwakAjcvyC3YFn94QNZZFz1EROj+GNt
	p4Qg6t4lAacXswpL1s08Qq9+Hu9Dj3PKtEYyNWCHbCoBp4q6ak0rn+wH44FTrbah1bLarJUDd2h
	vJqm/JngHx7+TPhDoyH073rrBD/zyW1cU9nPtr5GBD6oX1L7Ip3ZGCjC4jfN4cIa9IvyOQacMIt
	OEYor5tusvuiUbVuLEOoVA4p56JaV71xpTu7WFHscYjMR94kK+vstAokWF3ODITRoqmbNXpAnUC
	o7DuB2/L1d1P2EcHRdifvhCjAO+lijx8kwiDgQoOhdv+BI38og0VMVIKyx7ktLf6bG0urhC7NoW
	vMndeEcfChKJwHT2wxKzskGjnpibFJFX7+wyZjSzAYbButW5o9GX0u0u6Vj2aGk0TnD7NF0O8pB
	Gc2K75WEdq1CHkWve+kQ3GrZymPG07szHFnyk1WhR8i2RCs7Su3Bvzct6g13deKPxYCdyHZaSRC
	OxQaQWU+8Dq5LOxGJ7+x0SEtGcvEuBT8kosn2xh9m/bx5kgmK1LjDl3dCM0Sr+TQwJiuS1d85yj
	ykckOdDTyRpXk88TkOPNBr3khO8a9bq5dInYylj9p0HNoUUbGUyLUHLaOoIPVgxBH/sg/pD5jc5
	nOuJb6T7U7AUERyXr2J9rLDbPIFmpBcRE=
X-Received: by 2002:a05:6512:3e1a:b0:5c3:9e05:141 with SMTP id 2adb3069b0e04-5c39e05035fmr818101e87.58.1796644170549;
        Mon, 07 Dec 2026 03:49:30 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa637dsm2802572e87.75.2026.12.07.03.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:30 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v3] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Mon,  7 Dec 2026 13:49:25 +0200
Message-ID: <20261207114925.2580347-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207061625.364368-1-muralikrishna2444b@gmail.com>
References: <20261206002248.1636316-1-gabin278@gmail.com> <20261207061625.364368-1-muralikrishna2444b@gmail.com>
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

On Mon, Dec 07, 2026 at 11:46:08AM +0530, Murali Krishna wrote:
> Since that touches the same callback, would you like to fold it into
> your series, or should I send it separately once yours is applied? I'm
> happy either way.

Hi Murali,

Thanks for reproducing it. Please send it separately once this one is
applied. I'd like to keep this patch to the probe side. I had planned
the same fix, so I'll leave it to you.

One thing to keep in mind on top of this patch: once remove() has
cleared the driver data, a late packet goes to the hold path instead
of being dropped. It stays in the device resource until the driver
core frees it at unbind, so that is fine, but the comment above
qrtr_smd_held_lock will need an update, since the callback then takes
the lock for every packet.

I can test your patch on a Redmi Note 5 Pro (sdm636, GLINK) when you
send it.
