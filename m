Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720657;
	b=fpCggwtM5yC5kW/MOgU5/sdHx3C7vkC3ESwscyVxUGnjRtPSljKURgRK21bNv9yBkgCj
	 +VM+jTCScD4ZyajNqXQuwim1aYFfsS0L0i3WA6rVT9Ly/z2lADJpnFIdstOdWdFrEqpT1
	 GFGjdNH4H9tvwyZmo0q3CD7t4hXI1tfugPW3/F/E2vw+Z5JoPlaf7DwengAjeEVfAUr2e
	 TC9vTchoaaRi1v+UeQfvuLQ34Tol4rtJSYzdlueXojRqofXWS/mUXcx6WljEHI8U4skYT
	 /z6GRu6Q/uQhc2iUQSS5vvWjld3O8L7U1AGsspA7K/NaSvs52b5OxGagQg2NXEkifkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
	b=wfu3wKKVOaBe1mryzSPdHitj69V6il9DPzajjpk1XEn7Pzgwla6kHnGV5PkgJGcE6FYn
	 X2eHOqAGgl8aZ6JuQNXw9NSpeYGCO8lGBb/wt5Nolv9kUd8ESOk9bVQXv+vwDDjBvRdfC
	 TJVY32GOmrmV87CPsLzFiYGQn7GCfasJmUx1fa+DLb/VwHvvE1uI/ZEGAidj0IXxwfndZ
	 lOT9LzDd//FSpjnTbxST9Udq51/MSNONcWizYSrBAHYOwPPzMjCh4vM+31Hb/KBxIbVet
	 mql8Z3tKQ32SNNjd+2b6FRhnCEu6oqBgWqY8gwtmopoblN65v3DF1k1NagwxsG+RVlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fgx5Hf6F;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF22606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF22606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fgx5Hf6F
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so1051969eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720656; x=1797325456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=Fgx5Hf6F9fJnNmker9WDqGakASga6l54O+LIbmzl27U118tOssGgxROjOehwSCdz0x
         ZTYrR/i6OFZzUPnsusVkamhtdpSfhuc6wPBmQ9lpEneAXOD092vrhAJSwuiR0Vl59kWv
         kV/GceLIHY/LNXljdh7CNtEdEu7kEUEnYgSzCKen87avh64y2q5Yb72g04e5H86J+ltM
         h0KWu/9fC5vJ1tVEbuUISmKyzod/NJvWLhhdMqQwI6m3HzBflHO+WcU+pQptlvFF3o7b
         TSZlyyLg2TH97k1zqmFKfNuakZLhFn/7Hn5phffBW0QUpUBQ98YKXkSGBTBYDzNwMAqL
         p2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720656; x=1797325456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=r/5l56GvFoRrauKqGpqQKfvuHi1RfOWPL2XZT27pO7ZDfhhF6jYycOyoKJtfUeGSFL
         0haM5OsJT7/uxeIKHKeMx2lqMR0X2sSGfPkTHzhdu+MoJ+IwXMiAiD+MnhQbBblAVFW5
         LKF1ywsiJlIzauSFYwKlWYgCpz+YBgLp3KDZ6a1TE+K3mfKGwDVhdKtAOjtROR21vrtg
         wq+tNws9/xHJa0xASfuTcxgOzDDBO1Rye0BjylMgXQYgjDmrWm7EVT44BGh/iX/OFlJ0
         S+j53KwCcos5YoG0ZSnA+5mHCZjyxbaL5XB9fDmHxVis3UJaTPWyvJuSLtCiYP6sedpJ
         5EQQ==
X-Forwarded-Encrypted: i=1; AL+hErFHgZexQrqkpCy9k/biuJ8ofGQN+YtEuB1vd91S/3iXsJIMqotvUs5pR2iu6VdpNm6X8HEXxnQRorWFHbao@vger.kernel.org
X-Gm-Message-State: AB4q+uFJbbAuvWMjp9l89eyOkSheqTq7lgEbVMyfBkyTRZxd75Sn4+6C
	bHmp2VERVG2ZYQ9wdeQLK0Hib5eejpuXc4+jhE24NKy2XbiJtP3Pfnqh
X-Gm-Gg: AZFdTZfLPQUArjBCiakhHj2QO3kG5ViorXF0hfK88q+Gfq4Fjui7MsIG/F+4HLUHCwK
	eaKgevGvFjfcGpr0AaeRhVn5xBaat+jlHA37BkfbOkklmUv/ogsjhTDShU57RZfiyvsRRTtm6v5
	g1md+Ixd00V45jBirc9y72PeeP/XgRwMMltHgJ5bTg8BJrTLlxLQhwWnpYuO/ckJuB8db+gSIZ3
	zY5lcBGpxIf/bwf2lpAhpbRsVA0MLUxOi7EfXIqshcbw57Hjc1eKZ0SMWVd+0FOm+E8vw0qexeC
	rY/dhG/fY2vluiWfPKRXzfHN7+AslrSd37/0wZDYSw1cKleVlzeb/4FTdDx5sQ5LOmLoRNYQGJg
	s24X2bn60ru1Y5FG+rOtgdeuKV5YxfWDf9UmhGgxir9AtFaCOEMB44581zr6hiwaMVdfmaqtOJf
	GJoXrXZYMvvlgvFEfF8/+Jnt829mv0Ro+F+qA8UApGwo3FTqZERHa3yOv6F/NaainIw5SYFlvd1
	iuPZTbISVcd2W6sr7lKrh4jE52h57BStpeq3T7vMTIzulmBPZm4h8IeZDGGSAG+kBNvkQrbX5Kt
	NbjjnCVLR+x4BxI449ZbTnk1/Dk356dbUogVxDIbzUXgKTs2CEcuNDYPrkJJ2g==
X-Received: by 2002:a05:7301:9f06:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-3875212fef3mr18437333eec.26.1796720656279;
        Tue, 08 Dec 2026 01:04:16 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm55513075eec.14.2026.12.08.01.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:15 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:04:06 +0800
Message-ID: <20261208090406.214377-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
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

On 2026-12-07 10:10:13 [+0100], Markus Elfring wrote:
> Under which circumstances would you become interested to apply a statement
> like "guard(raw_spinlock_irqsave)(&ssbi->lock);"?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L594-L597

I would use it in a separate cleanup patch that converts the whole
file to the guard() API.  This patch is a PREEMPT_RT bug fix and I
want to keep it to the lock-type conversion only, so I have not
applied guard() here.  I'm happy to send a follow-up cleanup if you
think it is worth it.

Regards,
ShanShanZhang
