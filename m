Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141955;
	b=zChOmra8JoD2jlo5N2/+DlNJXpxcOXiZ2fsrbDwc7T7G87C3XFctjI5VYMLpvUXt0X+L
	 jHt57zqrAm5xIkSr2KyY7TBZuHmMjS3i/i8zx7+I0QS28MfFMgKzbbqWnqIySeWBIFJUW
	 Klan+vAm/XXG46Z4Jv56c33h5IygjG9cZZ2XhnikKEPjd9cwLIjAbTWTH8NI73D8l4haw
	 Lsd0FO38XymUqMouWum+lvArXeCGQvVlurg6LB3u/NDYr4WvWf0dUNg2nqrvUlWYFJdfD
	 Xn7V2+E8gYF66M/Qpwiq0qZ7vdYqYhwmQGREQBivoUBxtj0uXZYlWbOaGZSDPosvvnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
	b=SY426P5IUPogLSEctz3pSkZwsTr2xEN7+Lx3Zn0CdyjS1y9RBHrPuyl05hX1l/RyfWfw
	 jo9UFhvPLzsmNWm4HzXsYQ68U9C5RzLPU5CNJmbqMmfQC4BmYRhe52Uf/aP8L5AkTLVGV
	 SCn5Z+1RNXJIhZcW69I3jAbqSfWGoMEf3Gl4YZxhI4gzoBAvZo6ShaBAhvUedzA8hRB+X
	 SJ8FLpt+CQhFAIo0nhGKaICvxMLyTCeSrUGnrm2HqeJ2Y/LnwB+QSiUq1tdxqf2hFYrTh
	 iaKxMaIBUUGsCM5sX6aoTEU7j16lvJlnTJosdU+t4o1PYyjqNAWTmDCnxRKN8Oxidlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nT8unS8y;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1FD60A5BDF
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1FD60A5BDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nT8unS8y
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso59935025e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141952; x=1796746752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
        b=nT8unS8ytiUqC2SuL5EA4SJlBH6xrDTQFdemoJY15XrwgNLadNu5klq/yDvHL9wCbM
         LdhkJTMVB6/Bj0IQhSDmiLdiEdTSgIsn17UbR9w2/XxznQUnhaZKpVw+NlnHKorH0at0
         xMcVJGcwvlVoq4Wnt/6lV+F7frSOyVjv6KYCt5bdVSQSjrs+0LP4vdK4lwXFM5dQhWKq
         B8+yGFuRnEUcT50KPbs9eT7h0zNPHalkzW5AEMsR6QCEqJyRCZls0lqEFIvQkUkGTWV+
         8e5dII2uGFBi1QDE9+PTV1BY/BxtruwEFb8IK3s3ES08eio4SkGCOpGGNlbJ9LahuX7u
         Rryw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141952; x=1796746752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
        b=CImhp4+PZlPLIgFCOPiwOgOVeORKT5vxUYKnNjLsnqOKtwHITZbfVkh7CJrKIZSywZ
         6nnL1SPGR895wWoTYcIpfDKPyA6uuefGPUdDS5ZrenMKsQUfQgVIWAYmB4DrdHNI3raB
         2OH/AxqqZ7W7ENk+Pf4F2qRGE/oTb4//QL+9U3m5zlvyXEzCjSLUeTxXtm1jxouXGqwc
         cbKfRvEMe84ca7yma57jkGETOG8jhNzUeUu5J4ZrVBd5EZKY1RVESGitfOePCzQMoIt2
         QbhGht3VtV8SQt5oP2lPc28wH2PnfKcBXtgPtTVBAsoTchaMUBz2UigWx9JsOXJwKtH6
         XQ7A==
X-Forwarded-Encrypted: i=1; AL+hErFrkzxOL2p2eWTT1YtJnSsAS8J8IKicKJO1mnMVOcleywpmO+AQqsj0hwCUN5OjJL7Ttdo1rEiGtHU4Ges7@vger.kernel.org
X-Gm-Message-State: APuU4Z8XCfM3UNbZBUsazvUy1Vx0+XRjB2mVMy0ZEEnFjCY92rb8ExDh
	h9wSQKaDZjrdbechtpLTraqhshu/l4HABQu9vTNR7BwjxPSvpJizSDEBNtIcp0kIvm4=
X-Gm-Gg: AZFdTZeUz/mQOlUq9ObNxEBAqwBndHLl8N9ijBpMX1mRVxdI8o0+QtGr6JfCAEFjg9n
	QvaFrwJFIuX0+8XZi7ccVEcZb9fN2E1UL8zc9uCMxB5oUuNH8ZUVn9W2LXPUTUxXm682csT/Ctt
	LaiBD15TUgKt8KUHMtdxQXrwsqi0/UICzs1bO0D/Dd33J20MgVxyS8V/b1D8g8eZP5O80E57w8W
	P+yhFlrVzLPBRDwyh5OVqBUGC2fyGnbO4eqfQmtM5zBFT2JXpk1zcchZvFR/2VZbI3WFRA5np4C
	2qcd/ZB9ZG/RCLVLl67QM5UVOfpDhfu447Ztg7GfJvOn1H9XwNmzvdQOwBt7hYCoX201T1YOQBO
	qO4Z1LOz3La4TqNwfWO+a27GS7fazm4KT4Srbqcw4jjvD0mCiO4PYwNsviO+kRyYw4VHY4Hlvpj
	3NH6tSa9Hsm7mojtg32QhWO/Foj2F08pKsmeK7MviIoNYE0/X/q0MgCknRUO7TtKBfUjIQ60r1c
	qpkiG5ZDlZ5TH6Ewx3o/758070ecei6FqcYitXbkXsfordQZ6Pj/dDAdracNiw9zEqxOLbjbCyg
	uOrL7dTSOvqcvMsWg5wIvK1UeQPF+nXcyJ0vGIow9xEAf7knB5kiZjRMsLgYwEKNDnU2pUjjsZE
	8NICe
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id 5b1f17b1804b1-4bb8e958ce4mr555004685e9.23.1796141952404;
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:11 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:50 +0000
Subject: [PATCH v2 04/10] mtd: spi-nor: Unify of_device_id list terminator
 and padding
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-4-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=1769;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=ss0+5uPSZizydN1ueNcDrzY/q+dV2ixRed4qdbzY+v0=;
 b=1a6b7MVJ8SZQdwJnvNhuYWAZdIjvxHD1Ctb5UGetytEvzPQXeyJxXCTmFaB19NFjh66mp1EI0
 KlyPuU/FMhxDgYgXiuNQ6jjA0jqrbmUlYssofNnLeQNFbENVq7eg5wL
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Pad list items to have a single space bar pre/post item.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/spi-nor/controllers/hisi-sfc.c  | 4 ++--
 drivers/mtd/spi-nor/controllers/nxp-spifi.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/spi-nor/controllers/hisi-sfc.c b/drivers/mtd/spi-nor/controllers/hisi-sfc.c
index 4f6631950a5b..a2a1a8f44b86 100644
--- a/drivers/mtd/spi-nor/controllers/hisi-sfc.c
+++ b/drivers/mtd/spi-nor/controllers/hisi-sfc.c
@@ -473,8 +473,8 @@ static void hisi_spi_nor_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id hisi_spi_nor_dt_ids[] = {
-	{ .compatible = "hisilicon,fmc-spi-nor"},
-	{ /* sentinel */ }
+	{ .compatible = "hisilicon,fmc-spi-nor" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, hisi_spi_nor_dt_ids);
 
diff --git a/drivers/mtd/spi-nor/controllers/nxp-spifi.c b/drivers/mtd/spi-nor/controllers/nxp-spifi.c
index 30fe2d414f07..d7ee409aae9b 100644
--- a/drivers/mtd/spi-nor/controllers/nxp-spifi.c
+++ b/drivers/mtd/spi-nor/controllers/nxp-spifi.c
@@ -439,8 +439,8 @@ static void nxp_spifi_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id nxp_spifi_match[] = {
-	{.compatible = "nxp,lpc1773-spifi"},
-	{ /* sentinel */ }
+	{ .compatible = "nxp,lpc1773-spifi" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nxp_spifi_match);
 

-- 
2.53.0

