Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075896;
	b=sPQ/unC59Jt4MIAaby4DKme4TxC4KP2XcyhuCqYA25NOg1ea8Y9QoKbM1kG6jzBELm4E
	 3jLsh1ETyklsPSwUeDaur21YSE6ZDlGBTMBBIc4HPUM5plHx9yd+9ubIxKx+nY+ZzypH2
	 Z2V2lx5ukScxpF3fYUJRA+CCjZWNOQV5W+ma51pB1EdP265mhlyM5nbJgB9lD6uKyPfsf
	 m+X5/0VO9dnTe+n3VVQUoBc5Q6xs29KA/U8YJSwopdWpCS7bqB5XwFgjYRDBDhiF0S0dL
	 4JDzr6uygTmy9ov5en7OxmHJ2BwNFcThs+fUPfhACe5QMHK6kjOrN9HFxFQ1k8TrYTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
	b=FIVF2xoX9saF9qeWXCTRcv17jFgbdP4gUXZFizNZSUS5UBiGzyNVlmoC+vkdBDvrt0ds
	 ZYWxY9ga2+vEWHpQkmfvjXNuHmETsOWWAEdnYS+Z6/qz/+naQLsJMCtCFvL9OH4FK5MRn
	 F0zZGef4YYl2GG19LeY3oWmiepXzwq51kv1fkwZ8U5ahPij9QTrM9C8ZkiewuBnxu+jfz
	 jAI1zCufgktGjZqG3K6hF5AROHDhRefYnm1yaJjDVJVC2aVmCLXk4v3WkYyJbZLcFDgI8
	 Y2/ENSKHUMyEksYzLJ439G7zGZRVQribiZA2ZwzQXYoyzsNRjAQ62LO4EPBF03+3+3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTG9QwdC;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C387606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C387606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTG9QwdC
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8654be80da9so1596833a34.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075895; x=1798680695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=UTG9QwdCNU6PXJwm2Fa7BO5atcRaQWgM8Ztb3ct5FfSm4G3fKGWC2cVgvisiUg1C9o
         H4etn+29VVnDh4oCi9/nszfHUC+1Lpahr4WOFAqrAw2tjeUtVuPJBD/TOs7EITe0EjD5
         o5J3Xk8v+sd9DbaVX2CwaQ5buubUQfB5AUXV6aSz0f3RSaw1EC7e0JTsDhtPxep300tr
         0FutbwpmTYdD3KSdxGbQp38tGt0REM4n9j6ZecKwLC+VcwCZWnkMi3S/nDbwnn7efX76
         VLvU/Ri4oKPd7eGvIob+DsDYkUaEi/x18msKx7X3uBT6I/Ak5OFWf3QyKyqGMiYp/jDg
         Ua/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075895; x=1798680695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=B6FIsID6F7aTNEem/g/AwH1YCpWgdDmutSst07Jo/OO+oeXOZdQ/OsLihjUcsj0LuG
         I+ZeRLtO13JDKLStZpY/UO0iSlJGI6VhP4HJ/K1tBhb/sId58qMHc5yf9ifNzRFLkT3A
         tgzFNe32Z4ZLR2x/I0JRtRzfRHdYrjkg/hwzepcntr0GINGD+Y+Myo4k2ksxtq8PYOCi
         UDdVeUhIPXEf1t/4IBJOPxuiUtMOn0Ns3LlediWpVyqSSJShRSu0y/QRLmS3sc1xpAS1
         KUQFoYiDCciCLLGRnQt9trCVrWFZ90k4rZM49pMXeS2LJlfkWhCUNdqW9V0YAIhsMZyv
         WIfg==
X-Forwarded-Encrypted: i=1; AL+hErFE4ogvy4FYtTeJ02V49Wf6danEeAvyq5Rc0dh92hOWShlsVh+6RoxQOnawNKOg1HlJ6Ky6HVKYwDaFk+rQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEJN6G6EdGzNeps2OYiQz3aG3oe5PFevpuIXrd0JcWoO2enC2Z0
	H4uI/OnMByYEQtMejJrQiVIZFrkGQR+P/30eBngVHljZ3dF+jmh4MEfj
X-Gm-Gg: AZFdTZenTZOjaQ/b5RFq2oGcHPrRUoK3t96EeF3cAM7FynZS0eyDU5Z78lYDXF/04LB
	WXQbBRlwT6Qrdvo/HOGtQxd9h45yRgoW0ugjPfTqMlxwsPY54CH6UHcscxIm/uumjh36+08n/as
	kp6Qs7JdK8mHGWVrsRQTXwisXmVs0qMNpZz1Tv+rnB/laC9MeDHYcfRcCurm8iRVrOUVyaEtiFg
	5jYk6Qzgitjq9ZBhi7zwYvd8m5X/6pg8ZOavFR6qf5djhCPavxUQ7EEAMr70R7lRZjfI6K6Djst
	DCb1kNZuva1mIxQ7GjRd5uXzdKMWl1rafT2qHxHBm1u7s4vmPSjcoAfyJPjTBfg6LAjpvvwk54V
	YJ65tfF2xnQ5uYoRMTHLat3if4yosPC9gcUJN0LXESa6xAVJqtSELM/Aa4BKz3WRUcv7ZGUMjbo
	Ozap80boeafGi3/oOZl6zNTXqxZZJ1daN52XFz6wS7+77w5SHjYhYCvo1XB6h+/EjsB4GFdx+mI
	6alFjX+junH9Ifmg7+sI67p/ScWZA1wtZjJLS/tiP2Sr7umkRG8UDEDHimon2M8EX03P8thghfA
	rEu9ctCWuo3EMC4zIpiL+brwu8uGbUJrBA/wvULmOhLQvJ2OG4+bU0tGvP4ByVZTBSMcfeYon8N
	ZFlRExLkTsnvk6dymFhu9u20ZrNeWfIF15RS41nUM1akVcuDIR4850rC13vKjKMtWelcv2HbGYE
	ccNVIzWNd3PQw5
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id 006d021491bc7-73ac82668b5mr5599096eaf.79.1798075895444;
        Wed, 23 Dec 2026 17:31:35 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 10/12] clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
Date: Thu, 24 Dec 2026 01:30:26 +0000
Message-ID: <20261224013057.3518964-24-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

dmtimer_systimer_init_clock() does not put the clock when it cannot be
enabled or has no rate. When this happens for the interface clock,
dmtimer_systimer_setup() also returns with the functional clock enabled
and referenced.

Release both.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..185e97d141dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -340,12 +340,13 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 
 	error = clk_prepare_enable(clock);
 	if (error)
-		return error;
+		goto err_put;
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
-		return -ENODEV;
+		error = -ENODEV;
+		goto err_put;
 	}
 
 	if (is_ick)
@@ -356,6 +357,11 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 	*rate = r;
 
 	return 0;
+
+err_put:
+	clk_put(clock);
+
+	return error;
 }
 
 static int __init dmtimer_systimer_setup(struct device_node *np,
@@ -390,7 +396,7 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	error = dmtimer_systimer_init_clock(t, np->parent, "ick", &rate);
 	if (error)
-		goto err_unmap;
+		goto err_fck;
 
 	if (dmtimer_systimer_revision1(t)) {
 		t->irq_stat = OMAP_TIMER_V1_STAT_OFFSET;
@@ -418,6 +424,9 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	return 0;
 
+err_fck:
+	clk_disable_unprepare(t->fck);
+	clk_put(t->fck);
 err_unmap:
 	iounmap(t->base);
 
-- 
2.56.1

