Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075885;
	b=oS5fx6BZd2oon90m9SwOopvA0UnWGgMVVfHZAUMXIcQVojCaWiBA1FYCAE0YlXOh/LMi
	 jsQAKdng73jDpE6UC1NPv1IDophkiaePnH2qRGIjpjvDOn50BivW/OKfpKwBSnXBN+lLv
	 17cRLvnLJoY/Ohrgp7292OPfamZnhObK2ElTZIABibqoMJ9A3kH2RyCQl+AZLeQqNsYiA
	 OsYLs7yajBi6rb6JShh1+kyxX66xM6vJxPNnQAvtD5j8v0g3EkG4EqWmNAKQPefyQ7dLe
	 lKKDtGk0xRhGkCnI0eAzcbtqY8Hc41EX2qgICQsGd3WRUK2h8iKd3Gp3eCI8gvUJvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
	b=IOmqf0H3rFtFc4LnnYGi6fM1dk2Y7Tcim8ipFSLjtXTzHZ4LpnsdqVJC09I9rrnj0+3t
	 gcnWzlX0zYnNQx3OIpg0pBKONFGVz3J7ZqBhXz4NCxK5xkzgqk8LWPB4T1ojsp3XKsZej
	 GLx7LkaCCpAebwy7lKogPQX8lbjWxbhZDiPff6kyuTeuOTGA6/1mmEQPuqqckrCgXyLzH
	 RGuwhANaYtSWp4qe2vesesjq69uOfKIOAtt+jDRZK+kqk8T9lGj4NwN2yRN2faSUB0BJX
	 dgmThIJpKiiPDuG8uA55mAw0dPsdd72G9vzCkVyKe07Ba7XtT8o+6wovluYeF4zi83A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0LmnbzR;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054D2606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054D2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0LmnbzR
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so1315022eaf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075883; x=1798680683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=H0LmnbzRalQLD00Cal0o22CMgVoiC23tWbtuC5xpub2T2YeKtVSoe+ogHIC7CRxKB9
         SMk8oOEbIVLDfynUU7L4m/0PGWG/bOoST5BlexI1EAdTthfynYrfhtkz5rL5CECXtBFc
         azThgj4TOqYSYFqbTygkKpD43Q+tYyf2LnYkqQTRZdhta56SPCGjatVwkB6QeOTDtyME
         jyXAQhZ+foTw7sL+01a5ZSj7YPR2GG8Gei/z0vB9vIs38ur8fRXpUJMmtmWgFD2bQcui
         wlXmXf5a24xyjI5fohjTYOhlpxHE103wNEKuPKLHtHecuwqOx27svBkfEgaePFb43NtF
         xGKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075883; x=1798680683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=dWrdCA2xFUta0bvzlUCiKTT/NBy6BX9dzaF9nyK5z4H8OEooaxmkx4G+ZaMQMrz+09
         wlXV2GneQwJPbvbN6G/lS8vh778uu1uWJT+7uWgtcFGttwXwPh4y8ecdfyqkiDQiyeBl
         ck1FKbzhj9e1+yOWVK645czW0JHHPZE//jVBFFMY+MyGTwBrqUI6WayocxCJDwa7tzhD
         I0M3c+JGCcxARVGjNg2kJaZbcZf1933RfMQbc9ROXMOuVGU6QDmRSzQfAJH8TMLbkt9G
         6+D44iYZOQ1XFru3IP6SAb1UEGX34mrCJVFBysvdqVOqspN9xeD0buLUW/W0LSPqEwYc
         qUDg==
X-Forwarded-Encrypted: i=1; AL+hErE6LwyeQvwkWhuTk1kTL7GpJumnX+BePwLmwUUkDX6fJM0TYmXhpfb0o280ykPk16Ybuxn9FmUPLCbCi2Nj@vger.kernel.org
X-Gm-Message-State: AB4q+uG1z9HQcMyhsKKUctYFz6aNxna7vCWoy1a/YaDwJ0RMp7LzL4Sd
	0c3PKR8VIKMofyBT9Ljz7LTyfqqTu70vJVo7CoN4KEqwt9TqWe2cQAn5
X-Gm-Gg: AZFdTZdXHCGYMj++ybOdGbqsjLurpYIjvgV+G/k3CsMXM3KwBRCrlgBNxF/zOWB02qm
	GHM8rDoYCLYR+7+46PiEXWy2ncHLjClRxmkeFN55P/iobL/t5/dHsezjeHGT3nkva5bR4Op/oot
	ZmoRq24OqhRw8ZPaK/Dx8v15BkevkG1E/t1s3jfXVvn3CraLdQjW3f8ZCZnizRog4c3HxG5Niik
	inR0TtiK7Vm8cvYbOKgy8PG3diqscqpro7Te2opWNr5iLPDbg6yV3lahMxIblnLU+pHbzile2x9
	VxFNPnJtow+SdLmXqzV7IL2T24o46rc37E5Mk5+vjROYDZWPmL6Y2XAUht/P6ehqps3Z5WTNClG
	TEnsreAPWAv5CfCSZ6u976emAFuNE7UYmsCmCiXg3slg47w7VOAwJ+C4Nvk97VJ12fIqUY7mKne
	+9ooiLVzDuth1Lh8UM39ui1SdauNerSjkDJfPGY7ajlrOwK/aMd8EW76RL5pM3EBP4KeA40aW4p
	5kBAbCSUm36qFcSJuoknEuxhbcpuiE8uwwhIkvVVGNl9zh90Q2ySe/L8geipgqM1u2llu3kh58w
	wvJ5QYIe2lYh9oLkIMqZTTjq3lLNWfVpTf2YlSUGlSiNs4VK/Y3Cg0InGpeUM9KiWERgErk3/ya
	wqQMY6MO0mhL0Gn4wdA/Kb3IDxen9OOZ1w4IVgMKs0/ms4SYgkCjP8ax5J5E1gaf74YuKWK5pvn
	eiDZZqKSAU14W0gA==
X-Received: by 2002:a05:6820:6ad0:b0:726:f21d:d307 with SMTP id 006d021491bc7-73ac6d376b2mr5932908eaf.59.1798075883042;
        Wed, 23 Dec 2026 17:31:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:22 -0800 (PST)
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
Subject: [PATCH 04/12] clocksource/drivers/imx-tpm: Release the clock when timer_of_init() fails
Date: Thu, 24 Dec 2026 01:30:20 +0000
Message-ID: <20261224013057.3518964-18-oss.patchbox@gmail.com>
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

tpm_timer_init() enables the ipg clock before timer_of_init(). When that
fails, it returns with the clock enabled and referenced.

Disable and put the clock.

Fixes: 3825603a8076 ("clocksource/drivers/timer-imx-tpm: Convert the driver to timer-of")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-imx-tpm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-imx-tpm.c b/drivers/clocksource/timer-imx-tpm.c
index 92c025b70eb6..78f9ee161deb 100644
--- a/drivers/clocksource/timer-imx-tpm.c
+++ b/drivers/clocksource/timer-imx-tpm.c
@@ -199,8 +199,11 @@ static int __init tpm_timer_init(struct device_node *np)
 	}
 
 	ret = timer_of_init(np, &to_tpm);
-	if (ret)
+	if (ret) {
+		clk_disable_unprepare(ipg);
+		clk_put(ipg);
 		return ret;
+	}
 
 	timer_base = timer_of_base(&to_tpm);
 
-- 
2.56.1

