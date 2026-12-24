Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075892;
	b=ZBfTyF/JUaIprAqpeqvm4iL/ezkywKQ/FBSKjvgbDCzF0IuuK2ydGg+u7drzyJmQzt6K
	 f3fk+2dkMawLHHO7RA7caVDN0iXyfgDQahFadLpHFav+WcYum2OI9xwMDTdGuukIb5VfY
	 bvn2JuKmWdGdIN641xvKfxqN1gR/8BWLcHoqFKDpf9L58Fe7Hm1fcEVFv2H9LqJQKKsdq
	 GZ7GkdwCMR1w5i7oYvu+oUZ/xUozop0oszUpajCBAHIyd6mPnrp9pVO3C2zwQ/Kqb7ala
	 xLqVxelP/lcL2mtt5RfJxN+dZqJAVAcHf+T6rT+McxrZym/H1Fq2a32HqUI55bAcB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
	b=VvhmPJfIGkWt21qmyiSq9M0gDDmElcjnDqkFP0CP87SfF6+hNUn0og3B1HJMPfyTUS4l
	 rWUmCt3Q2HSgCPesJtMjjzM9ro55rGZkGWk3RGm5XJT9l6nULG+seF1DG86GQAF2XXn5Y
	 txcqznANjt7rjoDKoEgS4ctVC3khY6dQZq1j+We4+bh8BNPhO1zDZbc4l9TuqX2uiiY8w
	 NpCkbdDC2np9RrWEYWsy6LnEG382UaElp4nCOez06by73s1XQjedRGV3YN0lBxTVV76cM
	 N/mzCZE+Y3DYQKuVDouNzXUtVHL1VJsL13+/G6gMTJpEJ3hl55N6hp3/lau8eGS1ZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGn6cgO6;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A70606A33A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A70606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGn6cgO6
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866709790c8so1274867a34.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075891; x=1798680691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=hGn6cgO6BO3Vib5Hsr/3vJMXtaMl/ZJQxUfu/Wc4eQ0nN2jV7Rqcv/Vt70NQjaRm0w
         W+VSmNJ1iLTkpF4MFk3DqXo1J10bv2jOXLvXxeFTIIodXqTrmVbjuX97ipBAK1w9ZnCE
         gd4pAdRMlgvGqi7V4k3NXlAHX4iJncuuX8lZRn8k5UIWSh/AlYRWs1TXSP/rM/S462X+
         BMKGoEw1zfgQiSCpG9a2a2zIo50j+bC6miJNzq0SAe/2RcP1RriDMCrv0/dP82e/kJO6
         RgvntV9JBwYZsbLb+8ncv3AKE+MIBFBO1p9M2pSLbSuLYdkFcnV76LWktmwTVqtkGUj7
         KCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075891; x=1798680691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=N2MnScOoNFv1hkJg/dHLEtO4BWIUc9PopczS8egEHrEkB8CPP092vl0iEGcdJIFZCj
         HNkL6U0svAzZU0Gk1Ed47MHcMIap3mLgBGDuJppd0pFb15MVbKcrxWxiHuuSuYYzXYYU
         B4Zx38RCcY/LuqOUKXoyAkRd+VYuuxas3dlRnTdGqp3o/YB66ck2V1MJkZRirPDZcnGb
         TgZKAN0bwQVWl4XGBRCu2hb20Zx4RlLRpBr8Y2HD1QRgyPvSIanDpHR0EzWh4xAkC/oT
         /+S8VkiqVKYpXLKpF/kFKC05tyYoRGTbuJgq303uwyf26Qjik6wnYfDjBEyiJkI1kZcb
         I+yg==
X-Forwarded-Encrypted: i=1; AL+hErHtmqblujh+UERuXZ2Z7dZ4BjBywx8hTh3tUK28EYXwdtGMti9h7vRXrQg4Xb81jNsxPrjhv0zZOLaR46W6@vger.kernel.org
X-Gm-Message-State: AB4q+uHF3RKat3HQfxYS6+w0RBizrdDUV/51fbnz4cFfW/0nD3BwleY0
	D4WPOuatSZU6WqMG8W/d+kvdotceszCI+R9Gb2x1TFe4j456a7MlqslW
X-Gm-Gg: AZFdTZfhyNWwOH1WJcZ1Y1OnvFNiXJQaKGVlVDDuUg+qOUkwsWxJLr7zb+WnBqcej2e
	Dt8cGdYwo8hH0DJKTJCL4WsTRHiLLkqA9VKb5pCQmS409/HI35b17uulZe8tefwFwdT4qwIWj/Z
	AP/AwzVAAlNVfTqVMLt0TeX2Hv+ezjeqQZ1oKUxsGY+tCk9SFwWZKmmog3DHB34Lqw+foyaL45N
	UoyBHgiLvhK+El8XsirIYAjrRhDu7F6DXCr2rFoorlNmhLn0wS9dUx0dtUvEa7C7dbzmsVwtHQa
	wV73+t9jwBAhvsCVopDD+0rMqD2yy6Rh4jHRb9BNWndnlk23AhAcVx6R0UXollYC4Gyw5YSs3l3
	8jyI4jlKp0Vk8Lv/fB9SU43yQZIHgz+xPr2ssCIMA7cUEDm5NesQnx+pCdrp/fJ24j6ibd/EAv1
	SQM7MEte1YlEFYnr0wg+R6sedqN8y90kYjn2p47CcbZ+fRb0JiwxVVXVofti9XYvMbw6TALaIp5
	3u9l5bqXkg5X+adwXaZWHG/rlwSAJ3zu0urb7G8zuRjNxNfRljAJkkzTstHV1gukWcHeYYYwRII
	T4Mf3fO+l3sQyVbRRSPxENq23hyOPfEZo5T3FEnjCZEU3CsrDtd3StOsvcZ6GdpSo3adr0meGez
	mDkp1stGoK6FMDnjDR2Fdrzu30NY+J8FQOOBLJBveN+XzGSB05dxGQhCDWyGvuo76zHQBVP8QSf
	ulusjn8IolYsnBB+3eZGYAilhnQ7Vbt6EYzA==
X-Received: by 2002:a05:6830:2707:b0:862:c685:84bf with SMTP id 46e09a7af769-86683efa73bmr6765099a34.4.1798075891641;
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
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
Subject: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:24 +0000
Message-ID: <20261224013057.3518964-22-oss.patchbox@gmail.com>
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

The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
clocks of the timer but do not put them.

Put them as well.

Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk3288")
Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clocksource timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-rockchip.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-rockchip.c b/drivers/clocksource/timer-rockchip.c
index 540a16667145..31adeeb13d74 100644
--- a/drivers/clocksource/timer-rockchip.c
+++ b/drivers/clocksource/timer-rockchip.c
@@ -153,7 +153,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(pclk);
 	if (ret) {
 		pr_err("Failed to enable pclk for '%s'\n", TIMER_NAME);
-		goto out_unmap;
+		goto out_put_pclk;
 	}
 	timer->pclk = pclk;
 
@@ -167,7 +167,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(timer_clk);
 	if (ret) {
 		pr_err("Failed to enable timer clock\n");
-		goto out_timer_clk;
+		goto out_put_timer_clk;
 	}
 	timer->clk = timer_clk;
 
@@ -187,8 +187,12 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 
 out_irq:
 	clk_disable_unprepare(timer_clk);
+out_put_timer_clk:
+	clk_put(timer_clk);
 out_timer_clk:
 	clk_disable_unprepare(pclk);
+out_put_pclk:
+	clk_put(pclk);
 out_unmap:
 	iounmap(timer->base);
 
@@ -198,7 +202,9 @@ out_unmap:
 static void __init rk_timer_cleanup(struct rk_timer *timer)
 {
 	clk_disable_unprepare(timer->clk);
+	clk_put(timer->clk);
 	clk_disable_unprepare(timer->pclk);
+	clk_put(timer->pclk);
 	iounmap(timer->base);
 }
 
-- 
2.56.1

