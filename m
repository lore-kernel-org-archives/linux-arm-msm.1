Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075881;
	b=HNEJe6H7SiQsW5aCjagd5YT0C7pNHQM5nKcLjOo2vC0wacPDOqnWxJo6G2Hd8b7LX04A
	 Ycor6qviENO+0wLfyaTEzRPCWvM2oyjaYkFIsAfjwqP9UXaDA7j7DgyOOAgt9YFlA7ez+
	 3x0j8KQxI/sCGm35IrfZ4zfyZVsPTbAe6GzuMjiXx6iiE6oQ99toVojPO9+MErPEUNkib
	 U3OEx+KyO1nQzYmYe/m1Bkb9jbZ5t5paYU1aR8LuZb9nht7AWiDMUL73y8Kk7CSnEyS4X
	 QxsvI+7ZC8K8xBgsODfMi7KetTQcThwrEKUZWA4mxCKihe2AqOzLkA3TXz0ZCy8Kbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
	b=R3D+6MBui34jH9xW8e24E5yBemm7rn/VNTarij2Lhgw6nJpUTAobnx8ftuhlwbI3Kdo2
	 2D/k1wS2DY9XHbgqTd/+kCdr4Ynz07P6bddYwmccObzC+Larjdv+4XSlnqTiO7hEL+6yP
	 trBK9PceHTcLjLmH600U6p5/4V3rr3P4UKFbxxcr3Qn9t+YtjfPoBWzLDUqnCDtg77XZk
	 iQ57u3r0ys0mUNqI8nAgJkPr+HVkDDkrAVWXdV/YcWTlCvNx9Sbb1GG26Fb9kDd+QSBX8
	 8DDQ3UyXU/FlYzbGAKiwD/ovOOHK4F13x/lxiiicAHaMSOYuudT7cTcDpfwQgRbjisw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="So3fuix/";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3E0606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So3fuix/
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8643d4fae53so866395a34.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075879; x=1798680679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=So3fuix/Ufx0WnNKkzz3TX5apDQ5l3hB7QlPhUCR6d1SD8bE/ivdTP9VUU0o/K7dkF
         E4i4hiZ6+/aMY5iX2L1TxtHWji0dR5jk2gfTQqShPmpc8bP/g1Y5DweTmsHwKMF7+p5o
         7QPOYHD8Et1vBayVCxiwgL13oxPCPasRgQcZ9LcxC0m/FP6xsQQksnzoUmtT/a5OI953
         T+jXcZyi78n+fTSKreUFH8R/AcWiXznEftWWLBybsjActdPq3lj5B5kb0gw+oGPDpli4
         wYWOvjkDL7uCtx5FpDC0JLn5shyPG/bSDx+3Gv+q7N6Z5A1Rg8fWlgpnPN3WvJU4Y4NO
         gAww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075879; x=1798680679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=uIKRnNkeMhZvCC9a43uNlY15thA4fDXCSgZIwaDjMTTimBqDl37xXDJl6nJKlh03wz
         +UDcHLOt9R4YkrIftv71JXUsSuTjkMTOnBLXfwgCwNNlk07PJ4dtMz8C2seEOOJqui3a
         IAea23U5BkfaXv9NapAejBYQpb/U8qSBx6tV0eglJDS3k3yDMhdE0JwRoD/q3ZbBxx6U
         x1PoNhW6NWucLgI7KyTqxSR8EPprzQkne2IKMI/zdD0379jZTlGAskKAIvENG2TiVVp1
         0Vyhwyz4wM25kTf7/rvi98cgbJUnUCPDV+fABa2Fxf1QO2vZeQ8qUBL8DGKTf2HXHXRP
         PEBw==
X-Forwarded-Encrypted: i=1; AL+hErENCcxSOUAz53hBuEWNLKUulMN5VXbDK3RN6b2tOclzU+STRlBh6f0499eY9syWsHjT3EYQfuoDLvgrrK/g@vger.kernel.org
X-Gm-Message-State: AB4q+uHoSYhxXjsY9Bxhz/8yI970anXW1VcNZ3rYB0eKcqWXA260Y9fb
	WMLdb6VOcn7HGwX9GZhRz/6bGbmcJQGd6Rc8hiFYOwPJH5UPnqyrblrI
X-Gm-Gg: AZFdTZfd6DFWiPlbYS3OO1PgjrOWP06l5w4DISD9cEzCBjmthGTyHN2GEbOl0Cov8wy
	r1VcAIyxD6xIlOvK0IyTvf/60+CqebASFirfTTXDRTM8+tKictfK3Dz/HmTr4KLbrlCSJ47d8Q1
	wPJurLJkWK+dR/rhCx5FDqr8UAGs0/7mI4UNo/nIlfNcHD0+ysLEZICMzYeLpAxr49HvAN4ICF1
	HFLvkkceO+LR+lWX3kFhY4B0ZIVnOFvfcpm2IJKzNnEU/001DJja+3AfjymMPFjJFlnCimKJZ0j
	+ONXUKe72OfwNTFJTCqR7laPBRTNrJm/dETHeInE9NtxDPiN9b+DX8ua2+ar0cA4zVwnmRUfMP9
	49FQ5VWSL1e7biCcRR4TIYALWOzTjpJ/ZnHoBqQ6YuFqIS2x98E081pJcOFy1N0EWKFgcjqKF0w
	xLKBbB8gNGj7p+x7I3An+pczmpORhdIit+lL1vOjc26KF5ExvSSzr+U24SY66nkVLrGPnKutiiT
	RhNLKo5uisJv5DlvheLHU3bgalfLwDnWqWTeVnqyucV2ie+Wn9HaeCHUrd5yKl3jw1if6kmXsmy
	vxVmtLL3bewwKydBj2SHTm1L7QZkRyQkTFpbud98Gds11DKL8Qz881PgRd/22pM1nUUgwPd/hhW
	j5oQSn1imQxDtjpYhujaYrNymmCJKFHy8irW9J0Rw4Jo817XSaYIFs1ewOceHx7Uq/n+jpNfAum
	W6bNaUTyO2FYpt
X-Received: by 2002:a05:6830:2b29:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866840bed12mr5732247a34.26.1798075879317;
        Wed, 23 Dec 2026 17:31:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:18 -0800 (PST)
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
Subject: [PATCH 02/12] clocksource/drivers/timer-sp804: Release the clocks of unused timers
Date: Thu, 24 Dec 2026 01:30:18 +0000
Message-ID: <20261224013057.3518964-16-oss.patchbox@gmail.com>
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

Integrator/CP has three timers and the driver uses two. For the third one
integrator_cp_of_init() unmaps the registers but keeps the reference to
the clock. The same happens when a timer has no interrupt, here and in
sp804_of_init(). A failed clock lookup leaves the registers mapped.

Release both. When the clock cannot be enabled, sp804_get_clock_rate()
has already put it, so leave these paths alone.

Fixes: 870e2928cf33 ("ARM: integrator-cp: convert use CLKSRC_OF for timer init")
Fixes: 7a0eca712118 ("ARM: timer-sp: convert to use CLKSRC_OF init")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-sp804.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-sp804.c b/drivers/clocksource/timer-sp804.c
index d69858427359..b1790edef6b8 100644
--- a/drivers/clocksource/timer-sp804.c
+++ b/drivers/clocksource/timer-sp804.c
@@ -318,8 +318,12 @@ static int __init sp804_of_init(struct device_node *np, struct sp804_timer *time
 		clk2 = clk1;
 
 	irq = irq_of_parse_and_map(np, 0);
-	if (irq <= 0)
+	if (irq <= 0) {
+		if (clk2 != clk1)
+			clk_put(clk2);
+		clk_put(clk1);
 		goto err;
+	}
 
 	sp804_clkevt_init(timer, base);
 
@@ -383,14 +387,15 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	clk = of_clk_get(np, 0);
 	if (IS_ERR(clk)) {
 		pr_err("Failed to get clock\n");
-		return PTR_ERR(clk);
+		ret = PTR_ERR(clk);
+		goto err;
 	}
 
 	/* Ensure timer is disabled */
 	writel(0, base + arm_sp804_timer.ctrl);
 
 	if (init_count == 2 || !of_device_is_available(np))
-		goto err;
+		goto err_put_clk;
 
 	sp804_clkevt_init(&arm_sp804_timer, base);
 
@@ -402,7 +407,7 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	} else {
 		irq = irq_of_parse_and_map(np, 0);
 		if (irq <= 0)
-			goto err;
+			goto err_put_clk;
 
 		ret = sp804_clockevents_init(base, irq, clk, name);
 		if (ret)
@@ -411,6 +416,8 @@ static int __init integrator_cp_of_init(struct device_node *np)
 
 	init_count++;
 	return 0;
+err_put_clk:
+	clk_put(clk);
 err:
 	iounmap(base);
 	return ret;
-- 
2.56.1

