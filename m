Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141951;
	b=xixrL6z4ljmNeDZ+xyv/THK0Mz3VbVHUKa6TPj966kRUxXfDFVay4yPKtzMqRFsv0MQ0
	 3sqh0jsAEKJuAhlLB5lOzA4MssFpItM5eaMorXKnWSoySbxREdmVlMqmI/Ch6QC3DWOS8
	 8hClX7AWrt6hYOEx0jLpMm2osbwbWMd7WLV8O9LRaXYmsxhwupgyV9IeM5ML0fuW8+oQJ
	 0TsGocXkJMjvQU1zj6SW5xszmxoiWWAmHPhgW36umxJDOd/mmAIjXDQd52TlB7EPdT43/
	 N7J+5HuK6P1yQrkoakxLkoybIJyy4b8bKxD5KnObIOe4pJuzRDABgcACnK/rHuP1pcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
	b=g7k9NXNpzMOg54+ZRpcy4IFGVqOCLJXnw9bpbp0DSEbSH/sBYQCPAa6Y6BpSQIyv2d2A
	 0KkvmEX5ouKZ4Rha3W93aG60Ejx9gUc4HhihJQm6XjlEcPFOsTv//ISy9r40RgxIcUOQy
	 xopXks0aDkrHxmzhZFIZmDxqOlaVkcw/GiL+nTmRHMU23PkKifn9EBoggP7i+2i7jA+D2
	 hZ33rlRgCquaYoQ+YWef6vbOfmgO8PLJsYzhbf3Xr1gQfMVJpxXifuQolB4gmWy41rz2i
	 pdwfjTo8xmupAuQndYA1vkIn2MlRLcW0jh51IlNnAJK1H0l69nLstGPKehtRr8bem9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QL6yWWwG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438F160A383D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438F160A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QL6yWWwG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so8073317f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141949; x=1796746749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=QL6yWWwGkny+mbiTGufNfVmw2As/QJL/Uqh6/u2yifjec6lKFJs51L3x6ov9KquAbQ
         zKL9MmDw/ZgPLDxYLVPa67RvbmZM7EsqP4EguW0D7tKNACS/Ev48SkRF0b81Cb20R73V
         blxziM0A+vjRjWN6WcvwY4njxY9xYhz2nWCpaiwu1JaUlagLe+T0YjpY8GVyTmyyxZ93
         mpQ2tmZW0vLemnYfZaoaL3hKsNCuGzDC6F+yXWnswsZROjGoS4K4XknxxdpFWZsRwSbU
         JZ/3qCBw38V3W2ARfWdjo+BoYtFSJ1PPgGOVnozbyEwgUWAXYspWzWNcXt65W+B36AV4
         oHng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141949; x=1796746749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=LtR3JMoEOn/KxS0TCg+OOVkOzS6SZNa5C8k9oHLi2+Xve+pnpncDOtMp+NmbqSoa4w
         uVxz+5rRWwTWly+WTWmhtheO2q6hPNUD2MmKBCzPIv6rFPMOrrVFAavlmNMCDHLtmoyj
         BkPzdqnwhB7/1uCzcx2O15hUw0CCkpEhteAitLdP5zvYpeu4zdJIKUU10ev4dnLitVD7
         0pseR0pU6+1Qqh0bkwUdErOl1jac6lr7Ttr0bc5AghmQngrfLLTaPa61W/EMKvPIeTrc
         io8R+qfS/RsA54s8Eq85gusfhVxW8fWXB8FmVjGgJDgXRqltFngGHVtKGxnak1dgKgWk
         jPMA==
X-Forwarded-Encrypted: i=1; AL+hErGIkZ34ocfmZARomHwOvVdwj6n7bbBBDRX9UCEyuIzr2RttIFWkDwHWpyOQZqrh9WcssOqCo1GBsBUK5D48@vger.kernel.org
X-Gm-Message-State: APuU4Z8RJ+UN+qQP/ZQUFtGlRRcE1td+dGgYzFBPlDVEmbA7N54yHAFH
	iTeWDC0vLrzWB1Fw0FGVDyFIMAcrlS3ui4TNxCjCtMt9lofOpbsJH5eSopr8A3TZG2w=
X-Gm-Gg: AZFdTZcyeO2QoViEsIGAJJMIJe5ZtEd/3D3GILkaq4F/MgYGIPFOUWe8Ak116usztzF
	48L+62VwwvWdeEH00qraryIGb4C7OGtTPMYV8z4pH84y9UmKNMIZFOEowshk5he3jw1dHwA9zZv
	NMyzMkPyviiHCp/KxKtAAMJeXMhk6QXUcp1issB+Md2QYMS4pT0pnRM2awMDDEF5okHL0NRBY01
	+Sym/0ZkP0wZkrqO7WdWyTEFX249D63tbMO3QUaWH0NSXUyylrPkFTBj0BEtpIcF5gGD3/ND3Ln
	rK/oWZ6yfuGskjn7AsJ37ag7oVfgaowBjeBc1LCPhQ4IgS488LTqpLfvT41/9bEo4/iTJxLsHke
	QJRdZTuTEy16Oya9iuvKqpf2VKko4vBaZyRY0Y4DUl5nwUCPEfiwikDLiMbFcK9sEvslrF+sq3n
	5LG4jTtNVK7EK7K2oHzXFXxf9phEod3wqiYoB+IwCmyMulXvOwLIAboQ/i5fLtcj128cTmCFssP
	jFX2ZfqC2h8jVx/jDihRoKl8whzQmtJjL8u0jglTqwANkc0jxxtSBDGQPGfeKYQBHzbPdY5Af8w
	rryXPu0tqCBTmTqgPeAPu9BnqOYXTAPaLLm4ipQmnUbx5PAYPVY7Hfb/I8ChRzPJNAg4WEQi2P9
	NEm8FgKvgJvgw7/Po+RigQYUM6A==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr277150995e9.35.1796141949614;
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:49 +0000
Subject: [PATCH v2 03/10] mtd: maps: int0800: Use named initializers for
 acpi_device_id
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
Message-Id: <20261201-acpi-mtd-v2-3-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=893;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=SnrFT6fD2Xg3tKM06mppQmWbU2PiGfhEY9tVgnX0H0k=;
 b=0ECBswAzyVv4//1wthOwX0bD38qhIrqyhCP+l74QoX8DG94eUI+2jMwJ6Ysm7e8I9wK7XsmoM
 0OTLV82oGqaAcU0eQUuV+Q1UEs717IqATkONvAs1YH+qRzWnmb4F4p8
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the acpi_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base. Also drop explicitly setting fields to 0
where it is redundant.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/int0800.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/maps/int0800.c b/drivers/mtd/maps/int0800.c
index 1f5a7c4936dd..feb721908989 100644
--- a/drivers/mtd/maps/int0800.c
+++ b/drivers/mtd/maps/int0800.c
@@ -88,7 +88,7 @@ static void int0800_remove(struct platform_device *pdev)
 }
 
 static const struct acpi_device_id int0800_ids[] = {
-	{ "INT0800", 0 },
+	{ .id = "INT0800" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, int0800_ids);

-- 
2.53.0

