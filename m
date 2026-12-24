Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075882;
	b=nQ4rRnbaNXj5bM+XQwYteR/XCN8naPlLSA3rX4eZL26PFX24+E3erQrHkydLOuJfSxRA
	 Q13o+Iw1AC5Jg5O0KknYBCFb83kIKd88nc7/PL0HiEM2SXwYBWEwnPEA0Gcjz8qLHhwj7
	 Kg892Er3fVhVGj7sPwrPEnJJEcTY5kpDVKVYhyZByfO+f54UtzY1fT5hemqE7jbrKCy68
	 ecj8Q8U8mLtkzYmFUcqOYB/l0bGYW14PhE3xEkwlKElsQWP9I1QQ7dsr+Ud5smamCYNkD
	 NXLctLc88hPxesh38cyGJwkMItXLuDKMwj7KjmtDJYzi0xtb+jVuNaprvUlfOWba7XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
	b=P5EZ2aMKxUy8+c+aQ5qfNkD60GwEnUIzInHgvDTI/TAZ6mOPy/b20mxw+If2CC3QCMcW
	 GJJP1kSkDI7Qs5Mww1ukp5VixNDhMt6u9L91SETeUXCxNREBdC6FInXmHYHngZQeoeZaU
	 FwkJU0McZdA1BipefNRSOBNUkWzPi26f8JzFw2LwjV2vGpcGGhsCK09ddomtFqg4BZj5M
	 iJhVX61/1K/nUa7+1fmjbzbq9AJygXSv6wwxRQpMf98vmJjSDaXs5/1RrgFh0lS8TzNwM
	 qMK6sBuvi3C8q6aCOPdTFOFh5aLsDjIpxUn66micFthHxrBNHPgRJ45sUe6P/mEysvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT1ZGRsU;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EAA606A33A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12EAA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT1ZGRsU
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-720bbdbdbd2so797251eaf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075881; x=1798680681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=RT1ZGRsU24cIyfmavtsVBusTjark9nHbIeJLRNOOg21oOZXCgnz1hrVxlu/6alPtRi
         +Q36dwztYjJ26ZznwMHG/vAdlMUR5gz6XGAHL8tk+kAfsrnecHzy2CsLjGCSExZKHwv0
         ope5TRYUbqEf0td1wz8O3vA+EkDnmRBUU/IJQyfvlWalrZQc+hO9hU3UKqcibfo3927G
         MffN0Ihru6yVRQZbELCN0wOA3N7r9QRFgYEwZfjvwGosHKotcpO45nCefrIypJOMH7gW
         ZttHaeuaCn8Ng2Xim0hZy6tA3lC8A8iY08FYGG3PHkS6kzAzzfVPyrGHhlWNUOrw4xu6
         tZBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075881; x=1798680681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=iT0j8cvpJ5SV0b7i3eEcg9Z6igsjbn5MaxM4V/Ffnd+eeY0G7ftlJ3jN5KtaQM/k2z
         Nx/wqlt1hMrFfrmwHjTAS2gjHn0Az4rpSdVdkvoEK9poLugCz1SyIbrN+MIQ9V2Kvx7p
         CwNtarG6AP4tqLF/z7Tnp3fohzHo5kPI8zhIFoMSGDLdpLT8f0dw79sWhyYK70NvbdLz
         so8dTkkQMakFYnlls5s2bOMR85jyFbkrHr/NTW2tj66BKjK+ms/+2d3Nxtmu8DkDbJMr
         htFpQCJm7svIjVGlehrKyvgZabiWnEDI56VVGPJg7voG/Pc5TDNhA+YUWJdRK3VLbOgn
         HJEQ==
X-Forwarded-Encrypted: i=1; AL+hErHAzGulW6JYLa4jWpeyQqZgY4GbZPWVgaCF/nArTnGcxI6yW2VW0ytFTf4YrfI/mRdWrXz7iPr9TYcsVuTA@vger.kernel.org
X-Gm-Message-State: AB4q+uHFcAaGDIGbTp0Dgwc8neSrDwzK2IDbTPpWhkT/qJl64qmqV9/2
	MAFLHcPg+cYuEansv+BZYzc149u8SNGi3mC7sYveApB2rhwKB7i8kJcs
X-Gm-Gg: AZFdTZfnnfM12vaEN+rfvR/4j7mzNzDOrn4c0Y4a2WsHw6LC12b8EimI0BrYt11BF6H
	2pFJWbzUEp8Dip1ZQBWyibDGDENW2cbnmcSWlTLXkbYfE8Yyu3BgQ4uPtxIxG50CVY19kWiuoLn
	9LZeNkrrOiYNBjtltHHjtpdeWLmDeR3p9uFi7BvN5Erj8FOEDpKZcoKGscdtO8fO6RE8zOwIMVW
	/cvWreXOBIbE3Kco1zGPlc3UpvrkFFc+G+2nq2jbdiQUxyty6DLGheirc3TBjWMawOk7WfI3erR
	nKMaktFzaMreA9RNZ89xOqD0lwjxo4kCIQSXPeDnuMPw0CVjB2vzEd36x6ZaZn/E1baeMcRci9k
	c5Fg/WztGEtZiHQK/1dPHQ+c6Pg44gF/tXINkTH3GYyMOnb/QiKqaZaWThrzB9y3JVO7DjbQuMi
	nZ11kf0EtBMRFLcP6KOPffCJCRx/gZqnBTUVBjgx3HhzYoxskT1vnfMofaBiJ7MeOuShg4k1XOA
	lMMO1OX0SicgZ6d0WtOGMJ1E5OfHBw0S1LtegFytgl67XeJN0FRr06EQN7MBMk5SpmoE193etKX
	yo/WVZMY9OSgMo4Wqi88jE/SYE6itvNe0T2+3bn1rbDi4Kgsa0t4bdLyKoEpaw1a4LFOiun1sY5
	i7Bjo1GS8dMyv4uJjqpiwjmCWWl0ppa/ahGpaHLGKOy4ks85+GlaaP8bInjAZxv5qpTixnUgDrM
	+Q/xtVjapd88Did9ZX0vHTNvcQMSTDJEKLjg==
X-Received: by 2002:a05:6820:1384:b0:71b:3b7:f5c0 with SMTP id 006d021491bc7-73ac7d99553mr6117548eaf.66.1798075881039;
        Wed, 23 Dec 2026 17:31:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:20 -0800 (PST)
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
Subject: [PATCH 03/12] clocksource/drivers/integrator-ap: Put the clock of the unused timer
Date: Thu, 24 Dec 2026 01:30:19 +0000
Message-ID: <20261224013057.3518964-17-oss.patchbox@gmail.com>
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

Integrator/AP has three timers and the driver uses two. For the third one
integrator_ap_timer_init_of() disables the clock again but keeps the
reference to it.

Put the clock as well.

Fixes: beb5818bd012 ("ARM: integrator: move AP timer to clocksource")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-integrator-ap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-integrator-ap.c b/drivers/clocksource/timer-integrator-ap.c
index a4c700b11dc0..5f736b1ec9a4 100644
--- a/drivers/clocksource/timer-integrator-ap.c
+++ b/drivers/clocksource/timer-integrator-ap.c
@@ -217,6 +217,7 @@ static int __init integrator_ap_timer_init_of(struct device_node *node)
 
 	pr_info("Timer @%p unused\n", base);
 	clk_disable_unprepare(clk);
+	clk_put(clk);
 
 	return 0;
 }
-- 
2.56.1

