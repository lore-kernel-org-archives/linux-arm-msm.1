Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757118;
	b=B+HG5RM1uCfO6YFSMadko/50hpZ3UVA7/z0P+3phWnCXadrBkaV2/yzfDLRBBlymYZVl
	 xUjWdUtUEEgTkzv3b4etzNlzhi2iEOk3kOn7F2oTRfbBaTqRLMW0ij+V5rXwc64HIKvUt
	 NwgZG7SpEc02NUr6sj1b404CViaqDf3QynydqcHa9W7wVo+j+jsm4NHVWz6xOdoT9MuFh
	 Rro4xSqgldq1ReZKwuDcNS7Keo0IyLxJFy5rj9OVBQmJ7tBmuzrPq2K5UJXHIQIAyWvfJ
	 FpWIeBAAtRsQtWY5HJ3FAbKxeLjyIbP6CbckC4eRTlZsxA6qB0Anp6jC9L1QLFg2wXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
	b=ftYYQcOCv9+ERyWNrZ2WZtPEYQr+Zp5+9tLyPmdqhAOADDkwQriF0VGfDgtABO9jYjwO
	 dx9lT7aDW6jt4+AuFoEbTrycw0/Bfv66MVhGQ4qU3KLtYe5axvTqAKAf/km7ihxk5pthn
	 FJ1Rbwriy6KkEDJTC2dPcuAcPlJxT1esr0qTcg78DdWyoPWWoH/WZOLDURHkr6YDVpyIA
	 6wAmHYxohw4yDAcRI/Xq/dgtaf2+x8/rn4V+YKBqi+U3OgEnKgICwElIGthU67EAhAt8M
	 6SPMZjt078mzxapCiBI10UhIPFOP43MRvmrO+0T5m5e8WCbhW2PJm7BpTx8CZWcN2mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaiEScTO;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFFE606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFFE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaiEScTO
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68025ff7ea2so154901d50.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757117; x=1797361917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
        b=IaiEScTOXL2NopvAtw1UIhpCK/XujD82ujkhr87OKq2uxWinVsv23k5P0deTIiqgUX
         4KSomGuVEbav5veMQJlptebVQbespKXTjJjdWxvxSCuaPrQ4MevVfxMn3p10wyQKT01T
         Y7MlJN4jevJRJIDsRuzyYqXjc9QjKsqSaMEbzzAHY3njRrC+mB5TX6q/u98lMlwLAoaJ
         nESmtjLhul0bsROQQTmD6zvoFV0mSMrSqP1YWOgCSr7FW9KrVJnWw9kK+kfuNPRZKypc
         gZ5OEidjpcm5wXYzC3cAQ11lxVQwn/x36rF4xprdUOMizPeTjxxOgNtFuKI5smno1axb
         XbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757117; x=1797361917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
        b=j6fgiNr3Vw25h3PDk+IGU+v1z4pWp1M7FfC0246YCitNci5uMjLWAEdzUwttwRlk8r
         F/0XOp6aAxe3HwAimW6Rk2GgBKbyQxfm6XXefMnnEQCXb6WVmDcA7AO3HWvlIi+HHBVx
         ifymq3uQhn+SMc2Ts7T3/DvEclLKz3+XjIt1dL2xNVFIkFmMa00/JYEMtgPSNTZHSAbH
         xXpwAOizFaUh4ob3+wOILoWw1GqpC/hz3TN9MSvp6OKD8/621lGh56EF/WZdC0vobBBV
         krqjyShJbvHygdF9JRyJRgEHzRbQ5nnhgAb34pNRpPfoV56DRn1IhU9NmbWj+jlbYpsI
         qvbw==
X-Forwarded-Encrypted: i=1; AL+hErF8ajzpEGJBpGpJGqLIkjoSxjGoui7jeqXntGBB2v28NJmN8nvJ9Ui3lkgTwrKNpCQt/IztxiPU28SHgpZG@vger.kernel.org
X-Gm-Message-State: AB4q+uEJtB7dPbVDPM2ahnwEVUSP8DVYh4W/hIX0s6L3JpXtf8RB5wTk
	8ZRHBq/2Axwn45Y3BI/ZyzqtenXLLEUGsTzCqaq7Q0u9ffEDnro2Tp+t
X-Gm-Gg: AZFdTZeCdqPmEMPGFw+V+lmgVh7cIE2m1IdGmYhSoeS1smahzJtmAOqghqYlAZvX8G7
	aJ9MLVpOTaOmZuADpGczWZpmNedOmhW1/UT86kOLzT0QLO5e2wVwft/qjE8BR2sPVNfVi4dRTHa
	rBwKTm85bXdv1b7mWkVcAGbEseCHXYPEOBIsFLyDD32wipWzJQlBXGp/yY8frqjTb+ttYqKpPXA
	Nz3cL3+TtlV5/Wc7yf79m02r7YvIwaWu6zjZaj1jLthPLqL4qD2gWt+0/xtb3LL5l9+grpJaZxv
	RMN7DxhybaBZsiIpBI1dCBl33pecwQtjWyx+ZLFFbfHC4nodLe7K4BPvyjzkDzyqwQm5ZoKpBrK
	VykMailSt316rbUCSZ0ERSZeyvjWim+jiQvklEwocGb2ToKsFyMFwM03zaZ9v+671r7gfMd6UHx
	qFwscClTdlxoRqpQwMUIGytmx5VpWCeeKf9u/ceKA2O9xkixvb8UkeP4DHzHMJsXpLl9nR3LJ/7
	/b3JiKulD3rY7J/Rn4XR7DB/pmnpU9CvEVuMUG/VJMK0BHODZcMNN3DnlPxRZ5NI8fIwR5XDJ/N
	exG4t1ns/NcDf3LM2dEDlzexTPcFiric8zloqCsaxCseCqpM08nDc8NjRUdFpYDQuzUTyBx4cQS
	EGIqcUlhj+vpd1yzCBEHHMNixztxiQArLCjbHy8zyk2tlrhTUC//KKQNZxLHR
X-Received: by 2002:a05:690e:1509:b0:679:887f:a2af with SMTP id 956f58d0204a3-6802db14520mr11099d50.126.1796757117044;
        Tue, 08 Dec 2026 11:11:57 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb49esm216439d50.10.2026.12.08.11.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:11:56 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	arm-scmi@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [BUG] x1e80100: SCMI perf fast-channel level requests closer than ~500 us are lost; CPUs stay at the lowest OPP
Date: Tue,  8 Dec 2026 14:11:52 -0500
Message-ID: <20261208191152.1085756-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axhBw5Dn3V5I5dj3@pluto>
References: <20261208040333.303678-1-felipe.infante.de.castro@gmail.com> <axhBw5Dn3V5I5dj3@pluto>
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

Hi Cristian,

On Tue, Dec 08, 2026, Cristian Marussi wrote:
> Nice analysis ! I have no clue if the FW has such a limitation on the
> FCs minimum update interval (but it is plausible) and my guess is that
> yes you will need most probably a Quirk at least up until this FW version

Thanks for looking at it.

I will send an RFC quirk then. What I have in mind is small: when the
firmware reports no rate limit for the PERF_LEVEL_SET fast channel, set it
to 1000 us in scmi_perf_domain_init_fc(), so that scmi-cpufreq passes it on
as transition_delay_us the way it already does for a reported value. In my
measurements 500 us still lost 1 request in about 1500 samples and 1000 us
none.

> I suppose such a Quirk will be probably be forever even if/when FW guys
> will fix this and start reporting rate_limit_us.

Understood. Since the quirk would only fill in a limit when the firmware
reports none, a fixed firmware that starts reporting one would keep its own
value, so matching "0x20000-" forever should do no harm in that case. A
firmware that fixes the drop without reporting a limit would keep the 1000 us,
which costs some responsiveness and nothing else.

Two things I cannot answer from here, for the Qualcomm folks on Cc:

  - Is there a known minimum interval between fast-channel level writes in
    this CPUCP firmware, and is 1000 us a sensible value for it?

  - Is it specific to X1E80100? I can only measure a Surface Laptop 7, so I
    would limit the match to "qcom,x1e80100" unless you tell me X1P42100 or
    others behave the same.

I will test the patch on this laptop before sending it.

Thanks,
Felipe
