Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075885;
	b=S42u+nb3TA7p9jNLWU6K3rFuJQ2hpcmOQVWkblZz6x8Tl/UnBMCPp15GdOStOfHYfvyB
	 t6FxRs/KMeev9OqPMjDh4OG2Oaii2RF1wm+m0+Vghj7wNsfJP+2QWZ0U9EPSr4K0o+wbf
	 5URTQyEc6GXushqhKoVKgHx7GtvjFc5mH5aIA2hz1uB2X0/6nKrwIOA6q6nMAuqxCI/qX
	 /gtd0q++rpZOcbtkVclJ2K9WINg2dCucdmNQMFiXbLaoHF53mBf4HQwMko+i6UbFh8UZQ
	 bnT5PWZmj7/wbSKIXfUUxxiZYIQVzA6b+xq0tBG7XnFu9tpef9wNd3zRJGEcVp4g6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
	b=UFPLsZRmyC0UhMdtSavDsmckOgAanM5VlCqplouvJc50r/ZzCN63qoJ+1o6aVB0qUvl4
	 Po8GWBgyqF2X+pW/k9zYkgBGKevwyGLzWTuaOv7mNQJtW+T7jylhOTwjZRLmv0NGf2Dwv
	 aUNzSK5Ny/JAZ9NRgCoaletDRAXU7EMX6RTwN3zUruwHgPsnGPsF8VL0pFvnb4mbRijhG
	 F4ZkPR4NFjdunDJ9pUOStlyAH47qIU73byWqC/y0GlEOjX72p+fByBVT6ko5ACMH4EdAW
	 8gPFukCJBS0/uPcDFdDxEUjGvJ6gMuoCjCTrzlfHBmquX2tGUFF/0i7vi+gW5uy032Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBqdCc0U;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C441606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C441606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBqdCc0U
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8665653f0b6so1579711a34.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075884; x=1798680684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=dBqdCc0Uc53K8qNZCTWabi9UDCm3EHC4Ih9TGpb+U5YtqwpxYYjEkt215VGQWeWB9m
         dKtadaIgKUCSIL8thr0DP2F2iYUqndNHTfN5aNZ4RxkIW8K438m+csW2GnIrBCqjtWRp
         m50Ofi7GOpEAiAwC9P2Fsikm5DJH90dN93F8Ue4PUWmfoIQTUSQ8IyDMnMBe4nyf6f1S
         FMOvItRARfYamgBnAW0We/6r0MO5Q4glp8zwDHTb2Yjy3rjB9vqLSoqiH9zvJeW74gDW
         9YNsNt+fM7O3NgoSDG1sVVlJA0AUW4i2aVCNmVmY/ku9yK71JYrSsOs77MKOSvouIRy+
         KLXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075884; x=1798680684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=yvJ+W8otjLfmS2jMk1W2sfE3eJX4cZC/tjUYITr0C8rgMO6JZkXkembs9yaNbIUWVT
         GkU7kuJQudQb21cJKaTT4aCu+C4SDKwF7XfKiDFvlv4z6cVVBXeqxbHBdPL0w04Tb48A
         2hz7g0Kg/7YyYK7V6bS5e0ziuz4B+7g+KfeqS1mchwRADQKld2ArPQDlbi+zjBZe5x9a
         kLKDsuBcWfYNsSmSiVTsq29cs0Zm6g+YYM0w7oRgSQvWq8Dd+eG1HxbAtHMR8tSuDvth
         t8favM7Vjy6Vbaue/faen62uvbTALRZayCWtWxCEqCqj8M+fO5qTU5HG2V845bEzBb0d
         Q8mQ==
X-Forwarded-Encrypted: i=1; AL+hErHxa+QoqCt3FNgDoy/dDHqRHPhFuGeRfm9ofNYD9tSH22DTqI/RtoCbNtwosEN+lPdOHQpGNRf6y6vGgtBg@vger.kernel.org
X-Gm-Message-State: AB4q+uFsEoUhWpFYhGr9yV9/jHKy7ocIWCpl/ZOhKbZE8FehwDzAo04H
	j5Axb/8BvHgqyUckMPp0M1DUfFMFQsQr4NUxq99c7D8rsDbKSdYC7CLt
X-Gm-Gg: AZFdTZcKAOa5y5NOFNJApoCcoxU2K+fy80oxG01jOc7vLYw7UKXQ2v+WAyCeIREIBb1
	466qYFrzkHXd2d5gGkyLvYOsmi42KsjY0DFPugKF77V1PXJbG46BwNksy9plF2MF1uQS+kaNBUC
	mGplp6C39XC1FY6tXUvKp+8oF8zFn+OBI5aXs3FojOocl86NyTQjzr94x98hhquYRf9wMEIG+D8
	MLn3NoPFFZU3ZHDB1OMqqZz608VcoxpKZuX5hJ6rzrfeEhSDRQ5+i0kXzz3ijsVUU+xWNgxKb2J
	dml2ZpDrUWUhUHn6zhGeP//flSVJ7XM9BX+3MfbgHMEave8NUys0NjvdfCZDYPaGAfdJ2fjpxz9
	DAGesByoDVvmBlkI1s0Tpup/oAPOgm+heQP9dgDByyx9Ol3N4QaC4wZUzRCtsmJUa2eZajVUF13
	J2C5oQEkdlnxtUjgukLwX0t7nnQrg3Z6W7tr5g2hYEwvrhSQ7m6Tv6ryhKwSguw1NzpIUPQObHq
	JzHzWuov+zSNNMxtP0EtsHIRD5Oo9EVk81pTLzZv5T+XHfGtg0ttmop9Bv/jjcS75Eyb5v3DED6
	LK72U6S3lp73Jk6T07jIlGx9TKsH/i4PEPgPcfsKHqtQe9FYqDWapFJuzamkC0JWZ8XI4sKWgOD
	e+Dcz3tJ3nICyOcgHN0d1xVqqgrUS+8MrKNoryZjMVxSKmFiRg6fIkIYO+wYIRh1wiaagA4R9YM
	F2HFISlE9BQ9OZGEOwXOzg+RPb129exvM4Jg==
X-Received: by 2002:a05:6830:719f:b0:864:52e0:cca0 with SMTP id 46e09a7af769-86683ee78c1mr6925871a34.4.1798075884536;
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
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
Subject: [PATCH 05/12] clocksource/drivers/orion: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:21 +0000
Message-ID: <20261224013057.3518964-19-oss.patchbox@gmail.com>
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

The error path of orion_timer_init() disables the clock but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1e6cad00aa2 ("clocksource/drivers/orion: Add missing clk_disable_unprepare() on error path")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-orion.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-orion.c b/drivers/clocksource/timer-orion.c
index 61f1e27fc41e..c66968d8f145 100644
--- a/drivers/clocksource/timer-orion.c
+++ b/drivers/clocksource/timer-orion.c
@@ -133,7 +133,7 @@ static int __init orion_timer_init(struct device_node *np)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Failed to prepare clock\n");
-		return ret;
+		goto out_put_clk;
 	}
 
 	/* we are only interested in timer1 irq */
@@ -184,6 +184,8 @@ static int __init orion_timer_init(struct device_node *np)
 
 out_unprep_clk:
 	clk_disable_unprepare(clk);
+out_put_clk:
+	clk_put(clk);
 	return ret;
 }
 TIMER_OF_DECLARE(orion_timer, "marvell,orion-timer", orion_timer_init);
-- 
2.56.1

