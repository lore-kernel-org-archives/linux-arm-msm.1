Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141965;
	b=XaL6tFKsEuN1VZWIgtpOvTaHLgo0S+hbXXEk0Kn/kVhDuwc/+JU4XPNeNE8vtWEaHGFU
	 bWiIIFj7L1RHES4Qzg6xQQz03jjR1X8IXWan+RV55kjLeP8ZPvkW57JaWWHPWqVBNVBPy
	 wHMQtT7z4lF8jl963OxmZ6Z4Gsy+5QVbMt4pWDjXKo046RKK4UEJP5RvZjePfNWq3mb3t
	 CtZE9dMslb1oH9+TNkpHWtmqL20JCYL3RqbG4S3DuCnJeHONBuF0qeDNJ7ddEsJV5mptD
	 13by6dkcT5mrUOlQtfnQlcXSzlPpLoy1gE9eoPYzi6UPgBLbQ4dP748POEcehMbiEAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
	b=i9dbzK9vdQebkJ4yo8kKhJQ9nN25SSol0s3MAB5EtwjKNX7srLrwHfmFi2zbpTmCS6rR
	 C3A1OQTlztYaOp39J2ejT3+ZFNcIXizv12DxAm7cxhqLs+vgHF6mipttcFHsBBE+fZzcH
	 7tm3j9zynCNxrlfJCjgldiGK6VsZQrbMZQJ4bvswX3f2akPrOnu9ALaBmGV+3icpbaqA2
	 /eSqiJ6ouBFh4B4x34VdJvgZrd6+9XC4h0eVzB52q0HAXcPPHSEtNGy2x2IzW3htyeR4x
	 L6UW3ZCAVOJhDruL7vDzaLbXq21cwsQ4SrxKS/BPUrqP+SIU6EzDdZOQzorbXrTtufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BfJvFfnm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BEC606B960
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BEC606B960
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BfJvFfnm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso114696125e9.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141964; x=1796746764; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=BfJvFfnmRvFXvDRW56cs2EtIqusGDWk8NDiSU8Op+HFPFxSSyQPBJGm791PkHQeM5W
         G27ir6tr/0psT/Q+9RgXtxubfJkQ5+ZNeoykxs8aKQQutPUM3GYmRkwwQLtnWmVc49pW
         51eS8bM0i7jRKV17AmgUHGiZt6k+UrWUxSi5C18Ay8PqwR/+NuGUjITKu/vGOb4tNxKk
         beb6CRlF/S2USdFADu53LzpvB9r78awiB+dFJj9+vXuTO8NGLOz08/UHlmuP5N/MXvtD
         SjI+71XmyPpc5AN3ORutVmX4ECpr3wdWtlft8HY52BCKczKMDwPWWlsX/jwEHK3etoyB
         LMXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141964; x=1796746764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=1+PHTs/LY3FhciUnIjFk+gjM6umlIrjV5o3SomLzdwCsHdqayqnjjuBLfG35n7WCvo
         Dq9/0LLrpoO5jXCkx/3h9bP9CoxIw37dnSjIn9v4LgwzRE0b8y9QdMjQjO5R1623LtSk
         KmkamYVXHX6sR8ol4k8vfO+Hth0WrvygbngjqABNc1khCXvOELwH7MDzZr1DdNeND49V
         hg+m48bxU3pNsoSuQzrGTphMr6zrGS5mVPxCiWORIlPmlUP/0lh7qbAVqdKWhhW4tKUG
         BnmNwIclaUjnJWP2G0ZHtjRBENa6cLf3Ox1GDexglV1Q0XASFA/4202iy9UbzK1WW7sq
         TmaA==
X-Forwarded-Encrypted: i=1; AL+hErF71NkrFpquDL2NLBa4JiorI8sxpJ3/O45PVMJGtaue65VEJix7S1AFeOPQGkzDDhzHuslb0KazgPqx+7zA@vger.kernel.org
X-Gm-Message-State: APuU4Z+OsR4XMDV/sBE3q0d2CRhPGy48jackPjNyGGCrZBvtNPemm373
	NKMcK8th4h7rzgYdbDQF13cEIW8wqY/0ZrE3VjxVNY5hv6cKWXzKUJmrqp5m6Sgy6Is=
X-Gm-Gg: AZFdTZfoyizaw0ZOfe+IeMmB223/4iJjkHAAHeP94TjP9jeujfnKnO/v0C673T9wM+f
	ciSwR/zKe1yyxlAxd8QSG0Ug7mXXf3kMVTaj0dbChqpb4Wkp98GOmYAut+APWyf0sxg0UGdLv3/
	qOErzYxzyAiiwN7lLdwXjqiimoFvzhF/AD8kZHSZUJXkXCCvyR3Um5irMohlcniHqnTpptQtD36
	3M6U+5Xfl3KyLUdTRLxa9+C+ZsNeUP3LRThysGWV0OD+OMtoiF++3IOK08uYaT5ktd9tFMkn+jr
	il9daB+A/UBLgLDWaaeYnhlQm6ZB51M0qypaYudy+XxY6hSmbi96DCA98aIEnCZDaGlUsBt0bkP
	ntecUucoP3HT/3NRSxPodS6UxjkCO5mhM05lGEtKWVvBsUhvnh2cL2xsyfcYfUZknRgljhQKcDa
	j7QFwPb/Bh8NbbEbwzZHZ9H8w9Rdf3KfJoPrneKri8yeNfEwNZDrkrgFz1jRao6BuKfsOR8PhVE
	rW3b4uxRkrsD5vgD46E1xpsWChZCPh9Y6oPJQfnser+tu6WZk2lmBkTQGJIpl+SnUfAKdqdMABU
	PU31CCtxng1O3/0A0d6n+FHOO+XHVvvZF7qfPWCizr4B/ZDAFkAa25o6hxwzE/dH5DGnCxuUeXy
	qZHyi
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr716199015e9.9.1796141964006;
        Tue, 01 Dec 2026 08:19:24 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:23 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:54 +0000
Subject: [PATCH v2 08/10] mtd: maps: Unify list terminator for of_device_id
 lists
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
Message-Id: <20261201-acpi-mtd-v2-8-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=2078;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=S4PruIDgOCDO87SqFCkzO+DoK6KLGMDPT5AWOnOfdqc=;
 b=YXk4wEAU4TKN44xsQi4oWfKttOSO/SHiC54lStPgCJ5Y19ZL/aRgwDFirC+X8O7rNsfWwOa78
 1JVs/J0IqHtAnjSezCsU2TOuP/ANuKgy503/wQvVnuuy2zE1a49IJEo
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/lantiq-flash.c      | 2 +-
 drivers/mtd/maps/physmap-versatile.c | 4 ++--
 drivers/mtd/maps/sun_uflash.c        | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/maps/lantiq-flash.c b/drivers/mtd/maps/lantiq-flash.c
index 519126abb9a5..1ee15d50bd7f 100644
--- a/drivers/mtd/maps/lantiq-flash.c
+++ b/drivers/mtd/maps/lantiq-flash.c
@@ -177,7 +177,7 @@ static void ltq_mtd_remove(struct platform_device *pdev)
 
 static const struct of_device_id ltq_mtd_match[] = {
 	{ .compatible = "lantiq,nor" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltq_mtd_match);
 
diff --git a/drivers/mtd/maps/physmap-versatile.c b/drivers/mtd/maps/physmap-versatile.c
index 2e779111bf79..9d308c4f21e5 100644
--- a/drivers/mtd/maps/physmap-versatile.c
+++ b/drivers/mtd/maps/physmap-versatile.c
@@ -58,7 +58,7 @@ static const struct of_device_id syscon_match[] = {
 		.compatible = "arm,realview-pbx-syscon",
 		.data = (void *)REALVIEW_FLASHPROT,
 	},
-	{},
+	{ }
 };
 
 /*
@@ -77,7 +77,7 @@ static const struct of_device_id syscon_match[] = {
 
 static const struct of_device_id ebi_match[] = {
 	{ .compatible = "arm,external-bus-interface"},
-	{ },
+	{ }
 };
 
 static int ap_flash_init(struct platform_device *pdev)
diff --git a/drivers/mtd/maps/sun_uflash.c b/drivers/mtd/maps/sun_uflash.c
index cac780cd23f9..2960cebdb0dd 100644
--- a/drivers/mtd/maps/sun_uflash.c
+++ b/drivers/mtd/maps/sun_uflash.c
@@ -138,7 +138,7 @@ static const struct of_device_id uflash_match[] = {
 	{
 		.name = UFLASH_OBPNAME,
 	},
-	{},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, uflash_match);

-- 
2.53.0

