Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447388;
	b=wnciBySMis2a52sLEgwAe/J3zriPkvQOpFOjl3uBmiq8lYLW7mOIh4bcGk+jfOfIolXp
	 sAqGE8OBKJrxdBYliPFnTAcMCSAmywHWX2OXmUBSPD1AjAHEL8ONiD0SiRVLZBP4hKHwW
	 +8c24wjQ3HPXXcs0Bej8Wf/Yy37jabUcVkOHumO+74QutlCpxIrp3TKq8QJOAb/9mxyjr
	 ey1JOFtWV9TgmSSyu7p+zQFTQ2dkhxlsewQ97fZvCApaPY+vZaMQnSI58FxaA/UuIEIBe
	 eg9pP1b7+WAl9n8dwZEUYG6c21j6ycsyeO7K89v7D1cjRm3m5wpNxi2456rk4/siImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tGd29qJL0hlTaYtWRnreBLdHiq/mbyQLMR9i3KmYj2k=;
	b=DaPdqJrBUAwd5swMwq1e9nB0DDMPx7DdPfgx03MeR9tfDLzKo5O1vZ2fK1FuvKl+RthN
	 nsrnoJJ6iTi6S5OreugVry2R+Dyj/H3arYVh0/I234p7ID8ILlUYXty8Xx6xzGRaYsJEy
	 QdSxxMakulyBWwYUD9pHZ8UgSXnt32Tucf+I+/K0nCBPbaQWYYiIfO4nEySEWKWRLexuE
	 6hob9nLAuiHtUmx+Kr4hiYy/L8Mr7W08Y1YSfDTcmbkPiElikJCM+POxSnT0TvIxrMsLi
	 H12740KNdLItOvJaN6Jm4RcHak8uYS4EqeDlhw7sgxVBzwvdLBM7cyxbvVi6GKJyR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DooPsJm;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B154E606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B154E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DooPsJm
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso8558980a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 00:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447386; x=1799052186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGd29qJL0hlTaYtWRnreBLdHiq/mbyQLMR9i3KmYj2k=;
        b=0DooPsJmeUAd7D2VECKVjr8HvkumonXlIccuXPtCdM8cJgqBXoTmRrAxKYQfrrsHhn
         F6J5bGFed1NARR43ThbEmnOgeHYkGjSKRRRBejyXSPnLP9AGilkBTsvWgRX7CcaXdV6v
         73oD4IpwCOx2e4Ec74ciWgLm4HcEqkez88+QlTXABw7qMB9ii+toRWmHq9zPjbM0u8Ey
         rvJ3j42XR6ZprhNepi0q/8OdxgS3Uce1S1EtmlUT0+42cymn6SK4the2PGVtk37xtg8P
         cs+yXgdUTR2FGQNGVqhAYAWj1HkfuFdK47K6s8joh9VJ8gGZdsyegSCdPGGtrtUkjCSY
         DSKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447386; x=1799052186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGd29qJL0hlTaYtWRnreBLdHiq/mbyQLMR9i3KmYj2k=;
        b=SD1dh/agUWsvHp1ApW13ZJz6/fcKsHunuI8Aqr9a2lJekcnXUX3cTGr232Ea4fag3y
         ilZU1WAg1x8cyAzTNaZiQrP35qs46i4aDPt3pS52kmbhjvB5bVWRHMC1JetGCWJaU6SY
         izv1262mKmXsFwsoconP05JtCJsSuz0Orr8eHUVlJolEWHbsa5HLruA9Xhut/3yDvnsm
         +bkuTsCx7rSP20OZS7cBhOdh2hiiiVKvO4meVNRjYOr6uy8klmDU/bEl85e708DQWDZT
         kv3K9hP3waZ9oREtyq/lRbzIvyyJs2vdPPEcH6jW3MvVHZaRDFuJ7/yl3bmhNvbfP0vi
         xgyQ==
X-Forwarded-Encrypted: i=1; AL+hErEC1qnKDd0shuigd4mYN2jcKpj5G8HWjtXUXayIkjZCCdsQFfvV8v351Nrt2Rj40wRtcmiA0+vHiSRIkJy5@vger.kernel.org
X-Gm-Message-State: AB4q+uE/qn7jqx6aEYHig0ibFC5prbkeIHpPfVKuDeUBLCaihH4/bmpz
	tl94A3jKYuylv6O0rcmtcEj3exc5/z1ilp9WImTguRRKxPhyvH8+jApC
X-Gm-Gg: AZFdTZc4I1Ie8wNtx/zRHzp0UkOykvWcqQrJoj42c5wkRXerCjNULowUVL1mL499qwu
	CkyEeJRhwHoXOwTuhNXm/8wHRGtJpT6NXcmYzfQv/ZQq4GbyU2wZShB6RanYMQttKIRsq4ay7IO
	B89iEmM9Rw6f3GgmGXQxjl1aTt8U0p/EuJOzY8M/fBOJQRHk1Vy1DOQR7SJ5+/5TzJ6AVI6fGEA
	eBYL4h5R2UR98xJsKVapgE1k/cZSJe3ZRDpE3NIoiDAKVqcvMEWPr3X7xwTzaGna7EaEGPHPHT4
	spIORxyA0JvNwGmZp4v/eYpP5Ks7FXm6MOsEZJBzARooLBo2YxqtVLVsWja9t8+QhakvM0Ml9Wl
	e7ooVx4tLIGc1KjRo/ogMZrcvP7ZDVi9Okv+NoXl+iWeobipqN4eoIvbmcDauJU8idEb8fWd0HD
	h6zkpkGJu+vDkLC+I0mg/wuwpZfiaiJH5MGCgoRATBW/xY5+nFlPNel9DGzaoWKX4QGlvnUGxFn
	Dy4gVDdH1rqZjHzjQ3jB0kN4yMU313uHFZJFWbTUHaN0VqV/KitFQl9v7d8lSWd1PntU7WOB+fo
	aRENp7/8ntsugjEbIR6Vdj1/Cf2zfzL9+bPXOnyTH2RjC7TOc9EHHEke46B0HN6DCd0Qflv6DWz
	Ios3TmQ==
X-Received: by 2002:a17:907:968f:b0:c59:a384:f0cc with SMTP id a640c23a62f3a-c59e13544e2mr1209962566b.22.1798447385729;
        Mon, 28 Dec 2026 00:43:05 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm746888166b.52.2026.12.28.00.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:05 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v4 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY when re-enabling RX
Date: Mon, 28 Dec 2026 13:43:01 +0500
Message-ID: <20261228084245.10117-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <7de0a54e-2cf0-4ffb-bb86-791a3b331323@linaro.org>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com> <20261217064441.54496-4-vladislav.poplavskiy2004@gmail.com> <7de0a54e-2cf0-4ffb-bb86-791a3b331323@linaro.org>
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

> This patch 100% needs to be broken out into the three ? separate things
> you're trying to fix here so they can be reasoned about.

Fair point. v4 piled race fixes on top of the original reset path
instead of simplifying the design. It's two small patches now:

- start the PHY before the port in probe()
- disable the PHY when TCPM turns RX off, enable it when TCPM turns
  RX on

TCPM turns RX off for a Hard Reset, so the PHY restarts for the next
session. As a sink, TCPM enables RX again after a Soft Reset without
turning it off first, so the PHY keeps running. The second patch adds
no flags or locks and removes more lines than it adds.

> A second lock but why we already have a spinlock - now we're adding
> mutex too ?

The reset slept, so it couldn't run under the spinlock. It no longer
sleeps and the mutex is gone.

> Are we arbitrating that the phy has started logically or that it has
> hooked tcpm_port ?

That it has started. probe() starts the port before the PHY, so TCPM
could enable RX before qcom_pmic_typec_pdphy_start(). v5 starts the
PHY first, so it's already up by then and I dropped the flag.

On a Xiaomi Pad 6 running 7.3.8, I saw one Hard Reset on each of two
builds with this PHY change. Both recovered to 9 V. I haven't hit a
Soft Reset yet.
