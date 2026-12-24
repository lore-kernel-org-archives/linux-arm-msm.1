Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075898;
	b=jCGRSr3Zua22JL3qiGcj1uob8yonaOYCDgiRf71up2whTvGz36iBnzjc+YeSpa8ilS0k
	 KjP4YvOAlmsQg/fSGyu3iIzZfnuTr+dKBFolcXg0Vn6KjH172FwUA5ijL5Hv9X0RUGvm5
	 z18moMSAPLX1OnGt7YHMpasPXQOZTP2IJDU0yNDQhKSYyOYyWX15/kCADuMQmjsGv9alp
	 dfSddnR6/fVmuNS4rhxoWymWAzg/YbHMNkzwzI/A4i4gBdkUpwfYYFlFExQu6pT5VXARr
	 DvegOZDWZJ/d3HmG2NXTMF7Vfl+5bax/381FTb8MwWD1KXkQkzpRcfreI/O0NomUXgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
	b=cX7Sfi05mOGg8iwB/GZcw4z/Fa00ZfKYnh4IPALPSTunVoRQuyWEMecC0edBJ3FSxJT2
	 7P1SIsmXq9VRjgVDJC5nOl8kYuGzWRruHSJ7JRNmLQ6wwSGStCKEkkpDj2pJvEAuDAX2u
	 NJmRjB6GphYhlMTlWjnzp14a6C6o8Pv8ZJGz+FDDbQDFjETp//tmDonxi/M9Ch0w7UUK+
	 2ia74fmBIEzocWxdAD/z15Dqs6zfDAAkUAeYUb/hY0TQ8awuD/pyVnHMycFMEx6Z5kNR8
	 V5VeQk2FgJof+za2TSz65NFWypftdfL7+/r1OgF1AtdVvk2DXk+xfWD7gbSS0j9y5OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUtrCX6+;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F55A606A338
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F55A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUtrCX6+
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8654b652497so1500371a34.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075897; x=1798680697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=IUtrCX6+WJRs7HU1SnYtF6E4mr+X8sPWa9yxvO0f1WW5BT9SfddRVZT4TYNg8ZpG7G
         pPSSnPS3gBsb9Hcxw4lubRqWJSzt3Htzg22J11mzv6rrD4eV4vcHe3GVpfgVP9PPVdMw
         ht8etVchIy3U133SNBE0lwtarKX2/tP6HC5BXstR0iteuUPfknJtJpp/spasNznAGAM9
         Dh64M1LyJp/J1mSnZo8nifRIT5SdVN/6PZcmeawMdzDJROEC/ZFBZJOm83yG8uMwVvoI
         ogdQbZI8JjQpJsOmkAvw7rXxpB+TXlCv7KCz1bzOSi8sYysBfYe3rW4ulvKb6K0p5MX5
         JdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075897; x=1798680697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=XOuNqmSx77C7dzr5mFwbroRr9uUzk/wv1EcMF2OpYnU0fFDCLCOD17DFe8wh1KQevN
         RxSUodolIhpbg9cUBpgWpwoKaYBs7qbY2BhFluIftQAqqkx0OXqO0dEuiZPPlY024Q5i
         6ebzVVt4XMq8qg2hm5v9UuTYCQzyH1gJ/0SHDNckm1OXZG5oKhGNnSWV8nU6fWdRCtD3
         gIQ7y8WfkkktYTZkNPmlRbHKrIIG1HmuKsmMGmoYiUcBCqYIFMZ0S1rhf1XLs2E5mQ7A
         L+fxJ3wyySVx5gvyF/hMWEiSuL/Mp3dTZqaRphxx0M6OdOrKoDg1NpJFEL7lm9syJqZI
         uI1w==
X-Forwarded-Encrypted: i=1; AL+hErHVz4qn6ZP27Kd18s7tGBElyIluVq3s8mcFhb7sBcyKdV8Hut/Nk4FQ0acVgOnhRAMFZxEGSD+IKvrM88yM@vger.kernel.org
X-Gm-Message-State: AB4q+uEQHYbPsDQRpVIlMuUIyJMGk6vGnERk0kfw//rpyaXJg4Bliwhb
	7Rj9E/zXsqjlgCXh7CvwtmRQS5xNsxANvB/XaCqkftRjoC94zyHOT7sL
X-Gm-Gg: AZFdTZd4ju+5tW+bcUjAWqL4eBASbcv3HA+aneW+Z84GTDDW0JuzUoLlbia6reBisrI
	M6EhOlLKDq99mvuFUmFLPP8WacqgGhS3eo9NB/kxLpfHeyJaip6jiy+OJKWnuhyPPUDQ2+BLo1/
	LwwmoIuaThlUY8mzKcN/HSqT1ROFtoFXLSbOjI/qL2PTq4UBjZPwXbFunhk+2fwZBMcexWIA4jg
	YUIMD637pt1g3Z19/Tm4ioW9HWAo0mgNpJZOXbCFy6xMmg6IGF6sV8g4h/xicVqcl3Pwb9TQp9i
	O2yHhl+r7JeNGzmWUQNoPdFpP2BZvBwP/FmCzZ7ge5HRHOwY48YlNCQ2wQ4MIH/b6IPwFnxyZR9
	3kwjREeoEkGIODtgF7HEt8ZYeoW7CncZ4OfVNDnIs9KLEbveYXFZtcg9I5ItMgJxvAcm5mN47Kb
	S9TxCZS/yiRlCRcKT6ioWSbONSXyDoeDW5ET0Vo/I1udrhbmm22EPYTBgqaRtO8O/pbp9g8QswL
	r4If82OSBpTmzE0/4lKf9iJmBAJccwgnbY1dLD+d662VWKlP8el2D+JQ4Pl/SEaV6QQdfBhu2v8
	8Jwh4IETTrmTxmlKRh3og9yFkFQSttC+QS2CG+vz0PtXzEWLXsZ8mju8WWpj0XroaTUifIm/j84
	TqF1Ds1x8rEC8FRNnq0kOFsVuf+lKoCi8PRRTUY2RultI95hKkBg61YC1bwJCBt0mS1BesEOj7D
	+ZYwkHl6erlMmL
X-Received: by 2002:a05:6830:a19b:10b0:866:74b8:d47e with SMTP id 46e09a7af769-86684081264mr4592492a34.30.1798075897304;
        Wed, 23 Dec 2026 17:31:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:36 -0800 (PST)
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
Subject: [PATCH 11/12] clocksource/drivers/arc_timer: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:27 +0000
Message-ID: <20261224013057.3518964-25-oss.patchbox@gmail.com>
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

arc_get_timer_clk() gets the clock of the timer and returns without
putting it when it cannot be enabled.

Put it on this path.

Fixes: 77c8d0d6b3f4 ("ARC: clockevent: DT based probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arc_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/arc_timer.c b/drivers/clocksource/arc_timer.c
index cb18524cc13d..1f0e359f948a 100644
--- a/drivers/clocksource/arc_timer.c
+++ b/drivers/clocksource/arc_timer.c
@@ -43,6 +43,7 @@ static int noinline arc_get_timer_clk(struct device_node *node)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Couldn't enable parent clk\n");
+		clk_put(clk);
 		return ret;
 	}
 
-- 
2.56.1

