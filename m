Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243237;
	b=y+pWQR8CYSGt6Q5mwBqN2DmuqiJPzLfOSBigYM3+mLJ8bLmEVaO+ZZ1LUMKZSh6TbTj/
	 But5DKvvqbCnez028HWclrQVF62ZUXA4DoVShRjj8xVx7obW/TK4nJSUKMH9GRCJq0iMj
	 ZggmFrQgZ2OqUk4VnCsxBMIdjsD6gxSMmXifWdZa1j0VZSgfimdfbCCB3yQuldZ39ONBc
	 xWdjxJSx+DsZIsUNbJh9kabHhF/AVragRX0HYM4htN0MDOKGrGZIsh/Z+HPCMpluYgQ+i
	 +BelpambStFRKbIzoGFDsr1q5F18yZfepG710eGoX1ZVPOpwJRy3lSqw9JGzSnObL5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXvo3osOZ/jkwY9GniOuUrcLCHFkh6GYOODlNWctXGk=;
	b=EfinX/7u26MHpSBhi7koqxTc3oNSJTZy9b82gcgcTI5WaukkxnAiZ3/FZbs/GIzEWV8m
	 Z1iaMwmrWOJgaoplnn64RScxBFzF6pvDHTB+7O1aQzUA8+3nEaR6FcVuoQdQk9kFg3w6t
	 TRBQimfX+x6v2v/MPmIs8xfVLQoV/93rYq8NALU3K8WKYiSMM9NmEQMHgJXHF7sGT2BIl
	 C/78zsa/heZsj18+VrWeP/haPZSpx7NfJoHEK8RSTQH0sMX4jFhSFni6fi/KSuAzptDFs
	 3bQmmfYBmc/RzEl+MlT/OHApAh9GDv14x/VRNlbgsnyGGJUw+ONKEZrOPaMuVMzwoUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKA6Gko+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FAE606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 00:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKA6Gko+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso27169525e9.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243235; x=1798848035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXvo3osOZ/jkwY9GniOuUrcLCHFkh6GYOODlNWctXGk=;
        b=BKA6Gko+vacQcrp2DySuwNf/p2ZAbhQWvD0yYS+gZIs956pSJhsbO5StZk+BMDApyi
         mFz9XI9g1uycu+wZhzb9WyxJ4x/h28aWvWNa2IWJK0OsaHc4yNlGmBpdkiSpXMvkFTG3
         avZkaVbg6wLi0iokcCJuJFx98HD+G4oxHZOtXTPCurruc95Md7tqtR58HJMwDpRlO7aX
         +89E3yfZKAUMg/7crmehZlKB1Imvtqs1qNG0N44vt8rcxbZsXDrM2MCnEZoTyDXIYvHg
         VbHhPOgTld6BTmtJKWdLySucZ2E/5bHJU0FbV/6rzT/+hAI9kAmWKKHcbsxgoP/ts8ND
         bi2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243235; x=1798848035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXvo3osOZ/jkwY9GniOuUrcLCHFkh6GYOODlNWctXGk=;
        b=MuQu6lPBJO20qTAlCDBg5+69P1R9uH5RbLYqmabsH2LBeTNCZr5t3n6WhS805zfPwA
         qWvoTseDNvQ2akOd2npaj5HA9uBcSfKwfKOUI/3DKnvCV4URSMAXn5envLelxjLvxT1u
         edppczddKbt8cg3MGeyYUWnCWE7qXVYnzSbKP3sAuBdzeZiG0oxjinuEOgDd7NIcWosC
         za6yXzYSlbLy2ax2u54aLAHWqUdPBjYtAZXhrSEAVyfR6ZvNBOu0EQcJJd/9xTeLYoJG
         VqGOKcVAyVs6xuKnnqhUEAf1wzCXVndaUk/D5rltMxzDF05Y5iySJpNh8qnJTzCkUoBB
         G1dQ==
X-Forwarded-Encrypted: i=1; AL+hErHft2Tl1zP2OJnV95dtZdFXvXZW4yIfR/YvI2EGbQguq439WMlmmW9fl6/6o7RUuOHxGJpzk/rzSQXr3kEj@vger.kernel.org
X-Gm-Message-State: AB4q+uHvB/ETeuF15hLtXJp6rUI1VY8p8cPFfkXQwt3R1y0nkfbgr4cH
	CaN0G0v1nl50UsOJsEV3by8TXPPvyBB5rhZ86UyZdJbxx5QU4c6qF1M=
X-Gm-Gg: AZFdTZeXPMWKtW/2w2APynk8OFP47jPT1VM+aNY8kEBhS+O8/Keyt5XEoepmGjCnqHk
	m3wfbPkJu84LelYs12VubXg7PdlWA9HeR2Gb+JDt28FvL5fcmZes7ZFTn6Sv7I/EDSqXZG5z2Fm
	b54TXkAkgkivs5mc51yhswBtJ8g7VrP5V2Zw2O6Loy1zGj6lAYk8KewGq15AoUYVZzhHHqFwgej
	ZTmFH7Gm70oSLektIyP2KXOykaVHhuPIrRZ/8bB1bipkrdCnD4WMihJSJh7iQkbMVUNZthF0+ik
	rn2fzOyowevw2hky4Vobo21AsvlUsokDN6rOIgmZUqjmsVcFSMksGXs+7VQt744mU9vurv6xJ0a
	lVnVTohSLnT7N2VWQxw1Kj4RkuUGd2uE8epxpbkxWEu1wCpTRi3kYEbkR7XMb+Qr3R2lczIvIvw
	9VDkLNjZPudoisVdUp1+CsGbmelikS46PGqJA+xeLQZp8TGgCDobU2j51Z+bALlf2qmJrsjEB/y
	otCHgGC1k060DbvGr4ONe4XX3plBvA4cWJw5KaIQNDkWYaN8W9ttfaciX3Wr0Vf10S2hNwSL/o2
	UtcdyAEOl8NRSFBgWFzaLlKxya5YhtKZX3oC2ISUUzu3tWi7Ew2Pe2eqBs934IHPFpAicoq1lGd
	FAInxXWJQRh2S9uMvOA==
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr163498725e9.35.1798243234985;
        Fri, 25 Dec 2026 16:00:34 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm374652275e9.4.2026.12.25.16.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:00:34 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: 26rote@gmail.com
Cc: abelvesa@kernel.org,
	andersson@kernel.org,
	johan@kernel.org,
	konradybcio@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] soc: qcom: pmic_glink_altmode: Report HPD low when leaving DP alt mode
Date: Sat, 26 Dec 2026 01:00:31 +0100
Message-ID: <20261226000031.25006-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129232915.468-1-26rote@gmail.com>
References: <20261129232915.468-1-26rote@gmail.com>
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

Hi Joonhoe,

We hit the same issue on QCS6490 after 5090ac9191a1 -- unplugging a
USB-C DP cable sends a notification with SVID 0x0000, so DRM never sees
the disconnect and keeps the DP controller and QMP PHY on. Tracking the
per-port DP HPD state and reporting disconnected on exit fixes it
cleanly for us.

Thanks,
Gianfranco
