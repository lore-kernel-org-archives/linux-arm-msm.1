Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489867;
	b=vOUh93OD6mSDzXBZJzEGKWzfggAKCYiGJ83aKh2Zq+9PBeEpfoK7Fup6oCP4hgnDktiu
	 R54J+A4JDI+5NlZz/2WTbmT6cR7g4A28swSpaY8bcxgFNcmN9B47CknorD/+Sfhm9syfi
	 RJDsyIj55ENxGp4nfmhq1PWH/Uurg+H73c6kTyP/Yf0FwsINHmKM39vIZiKg6FQOE+Etz
	 qnUjuKeCXy19BIqB2CRZLadobxuXsmu5rFoRWum3/W5sOmFwV1PuFW8G453NboSxlNCDi
	 8ysDCjKQ8B55qxLSCF3zLFlcGc5gSdx7FG0ZGvYUoXiKZ8WgXSYtHL64CreD3pn1ftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
	b=iypqGUTX43SlOIodWL2fm9lpuxSImXHGr1gu334sMERi9gYVofI6iQdBw1jNTlv5dKtW
	 qtVy32lJhY/Kp/XGIXUNHBpmL1+uEWGc2OABLssQlk+9mmK2QhNSzKbkoGiZk9grBB+vX
	 Pj8XqUfaALC4kBXUCmd8/y0mQLHwCy+3C/xleWPSIsKFYE7nX08Ia9piUokVVda8DuizF
	 ChXpq0nJwh7RjiZBNF5/3tyvCwOsJZ44yRtUApxyhIOzBINBKr80lJLfIG6pLXABrBdhz
	 WksbZJ1PQdTXIlCDbZrIA4vdsaiJxK9ci76MSu6K0rzvQRDoyBIKEFy4dbSYVcGyfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryt3PPxw;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2DA606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2DA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryt3PPxw
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df7e7f36so4679326d6.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489866; x=1798094666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
        b=ryt3PPxwEF7tc8IyDj0xilCLgtwqHjEQpKTPegNYk6l12dGbpbqQPQVGg91cztvKyv
         VzL0RhdWmsPA482T1lfMi6i/RAezF0vZGKIdGl7glnDtsKFUG7GWeE6f1NAHVPBuLwNn
         fQ6eSt4Xi6oT/zdaq1Y7/O0PO++FqhtYuuQnX6nxCkV7OXq6x3QB98hLBIPYJaKUHzQS
         emXNdaltv7ZdhiE+slRWLlDkYC/yGNHi5epCXq1b4c8GipUoOsZHe+9FgzP714tVvK3d
         cebaYo0XVdkwxQAgYVWrkETFocdyhj/iDdZkGs5Gl+5d0Wg/51H/BBFPT/44V+XBIbzy
         cRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489866; x=1798094666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
        b=dBFZFp7tsYGCWQdvkb54hvAcepbAUUf/x27QyzhssmoMKAevBXAjPHPdTavHoEeojU
         FIl2ETvPi+6WDO4WAnRQtI9DiA6sqSTLA8dInRWPtH93rXyzh6dUCwi6WzLjaWncb4IF
         V8VytvRDSBrcDOmsICV0h9cjL721LeyeCWzm1x1JxKRjXvI5qEPKt2sl6EDRkQGS3nuT
         QRAywATQQ9nBiu6vaCOSNp9ZkiRIF6rxuLwv4DeH1sztTy4WOmMOKaeg+fo+kP2dt8lZ
         tzijDmiWGzCGizs5yHhpv+7ASoVEBvOJV327vQqbwxO74Mzfp5+yHOMpFrtFQz7njp6u
         bOsA==
X-Forwarded-Encrypted: i=1; AL+hErG55F5eSpEcMJtDfCzPyAdBpwMFCgTbNxlfiilkWoL6407KnA2m3cPGRoH5N4veYbQh8n+hp8UvU1Mkvquc@vger.kernel.org
X-Gm-Message-State: AB4q+uH4uC7UM/KePymG0HklTCcmRPR4wl3pLsC2NRQHWSLk8TrveDNB
	P3w5MZswl4q31UyCDTmmEim8+6Lt+bo7KHHJJ2qiszD+5ctUT0rFZVQQ
X-Gm-Gg: AZFdTZcZ2wJtjZvMeY/Xr/j1GlDoYx+jwCl20irxPUR5+ldltGV31UArDRadHf1/Em+
	dOYaUF1MiTYTQplb6yf6wCo5L7vQ/f1TnqPrl37r9YxlA21WK1sWcPA/CQq88/rlpiQw1pxIUX4
	PU6YGu4jhUHtvF4b9qsOEdYUPA7TwC2DnQmShnF2lDagSKiYuDeSGiH863Tbxi5fYyMia1m9AJt
	vW6fLy6iIrQH4iDK+PXQ+gfxS9zxc4uZfZXgCtBCiajqfJncQ3rnUTqVoowHWGGgMmYakVXDu4i
	y6tTe1PeB88Xea0ndFgxhzs/dHAqpzg3auSeB0BmsG7JLlvvqhfCkTlOccYq1EXGIB40eutCEKS
	Qn0Asjsu5p/zrTzZ/PolWW3y0qdUPa7hwdb9kyeb5Jg36KZJzF1JzTwfsMg77qKapQ1cxfFnobG
	94NRxjQJWrOPOXXXRAA9LXEZ7xiANFY8gz0X0Ai95MDNO/bzgplecK55Tu3oYh2qFExb8lxYBs+
	Q4dm1atkGUIoYld3/vY3hgnQtr4lXwxIo3ITV1TwE5FdwfraYLm8zl2CWpU6ZCmLLqbgxFmBbCJ
	W6+kqSGTFpX/QdSsxASh6Zeix7XhK5mj95y0h9Lx1r0sPfEgVnMQ5vu9QnG0vssk1S8PmogWKQN
	yVCwCQPIO0se8Jqm2rMrfqM0dlhto
X-Received: by 2002:a05:6214:2249:b0:924:435e:e2bc with SMTP id 6a1803df08f44-924533bf377mr15372826d6.36.1797489866092;
        Wed, 16 Dec 2026 22:44:26 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm37009126d6.26.2026.12.16.22.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:44:25 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5
Date: Thu, 17 Dec 2026 11:44:18 +0500
Message-ID: <20261217064418.51891-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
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

I tested f29b683543cc on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8
with local DisplayPort audio fixes. I played a 1 kHz tone through
the speakers and over DisplayPort. On each output, S24_3LE and
S32_LE were within 1 dB of S16_LE at the microphone.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # playback
