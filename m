Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075878;
	b=wJ8ZUJfpVGLJpkE1XWX3OMSDdzZrWD+uskxI4JSYWn8Zn+JS46989UV9FEGFbME7Akag
	 cXbcvcdsaKW2+ZUtF0ErLoqYPoc1S8ZmDlsc/mJgUvm13XHzqMs1H2Tszbo8OA985iPAq
	 dPzK01JUEfsm+ZZNb5b8IZzEDXpdYoR4QIY772kJHsSB3Fe6TSNifx8nImm6xd40ugw9k
	 WsV5tAURVnCUYqh4b5k4xb5QeGjpL7V76fy0Dl6ikJKT8jlRm/KVX3k6RAM9n9UUnvJRZ
	 heeHkGeV7wGB4CVIrti6ARCCiRjbq85Fe6Umjon9fwBCj5o/m7lSYiRWXFltzqNGjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
	b=p/t1BG0RG5cFglQq02tWfeBXXelEr5X5F0oGkiOF3tO1U3aR2WzND710U6mGuVBf2YcD
	 gEpMyvrlMDO62sxz5wHiiAm6vc6LmOux+A0xuoOhgA3Gq9R+0Ybl0Fez4MN/c1KUCLSgk
	 z63sXI6eEKiNptuso37hNSdSQxxNDX2Y1ALgGGqcgYGlzuFitziplCLaTOPTPOstHlDRx
	 7feEpwxDBxiT9U5cBfYCJi16T/p3oUm62HwjneL08bgIj1HcKl70aAvJ9fwm7q/T6tdzu
	 lv5BQrzaruFqhOB3tMae33jAPs2nSEybWtYpbINhqTwSXfBPeNa1VResVtDMIwJ8N1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrY6IK8+;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20989606A33B
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20989606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrY6IK8+
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86649c37069so1575926a34.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075876; x=1798680676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=YrY6IK8+bkoVPCXzEw5fseyTMx3N3WpxxUm4GrjIVzW47vhbci3eyUjEb1lIz/ZOup
         PTQafqpEp2/z2PXRnbBRBHJJOeAaGC7GY6PzhKx5UNitAtRVzwuzJsSvzFw+PRpmaeFS
         7YLSfMEYQ5I+k8eU11Xt2RvF/d5mEiRqLNhg6CoYblrX/IbbDPH8/HWNH2K1/2Qp+5cI
         hTkfp8VM1jLfMYb7bL/HuHcf0UPKZKYuCeXJyuPqOotsqXYFruHh3KFekwngbTjSh4fs
         9a/0M5pmxvznSANw7XEO24TgAonM4LUK46i4sWFRZx/GzhZwe7XNyCnMfQq4Ixevxi5p
         T1/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075876; x=1798680676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=yhBdLI7F0NlmaCf0AA8+bgGdDxDMKjnnTRHVbNsyjaCIcGnLw+8JYlVpIkbUtN2r+b
         946FhhrpMwnk0yQeTPIBBT2zImTEnnFD3PMvMcpzjdYub9lRXwbeOMAQsO9N6WwcW4YZ
         QelFG8P2aZ+mSLucGjYziGfpSsdM/18bE7PV70/Aq1z09SEqkaopjHAUduLkWdFqMBoS
         VLt/aNEtE8YPpcKSP/+yuCVg5vSGBluhg59dDG3UQhFfywkSraxO+ykTTip3SEpMBs50
         bFTBsGxju+p5aTePcwGDO67c7Th9I53mPQfDQDWOGx5tn1MXGZHXAWWK3eKJ4fhLuzE1
         tzNA==
X-Forwarded-Encrypted: i=1; AL+hErEcyNQk949NKkUeXydMznhWtZwtP8NWN+yUTdx9XGwtVdgez7O9nCfdCoM4TtcpXE1iJndSoA0T9J9vOurp@vger.kernel.org
X-Gm-Message-State: AB4q+uHh/zXMNFOPpSCt4b/GBbQhM968C0y1MuGfhrHoIl04VG5xEsH+
	DgGlL5bm8b0OIeOO1N5Nf6OlNyrdDO3QUi5tAczKtk7M6xXKRTDenGtf
X-Gm-Gg: AZFdTZcWhXNaWpDVUq33M3t9T9DP6r1VWUE/B/vCGQmyFlMFxm+f2EpJnUhx1TQGpQ2
	/VC5OQ95H9Q5+qFN6waewY9Hug84vfY3nlOnRqYn1qu7nxPuMVVbr/LXgudINN1h+/vBn9Wtvuk
	lw0tk3ndytOKM/3uwFGfzTfHkiUdwID6NIjk8QvVQPvBrDnBq6qgxe9rG7dRVvrw7G96lX/SL74
	ByY9kNmJR8f48RfwlhdU0/5sWmVEOibmw3JpIVyzBw8c5Dzx+C5wBL/+N8Jq0QRtjK+l8EePjw9
	uiwakF2kIY6hjvCL5kVQwEjIs/hRuHipSGvioR68diNhRENAOPC3d1sEPGzVP2gFScV6Xr+neH7
	Nd30JNmbPxgqijrNt3GBfIFKIv/K6zHYBNAjyeJVd6DeITRRQdptcArG/znFHCmTsXcgQChg1cJ
	420QYR+7hwctp66GUDFZCWGTw/8MAefxnA7Vf/JKZ/jXdBrVRs7XzaWILuFA2TavjcocC1Quu8m
	40S5efDSSsTMnyHWgsFqFWkkxv/z5V9da8Cmq3TetSXSzf05IX2V8fakW0fEixUlkGIqHRf62EX
	gKh2H69as7V0XIpiMPlB3w4faHW7OTuoTNr2jev/7i+lJ7jUiYmk6dwq0NcWnhGwcf7SKWcRIIO
	q3Wf3g5KzmpRSAg4aYP3czSguH7ZxQINxwSTKHJkRbaYsjqEnC2FVYe2DpTXIPDBy/a8bk2vyDc
	Js4n7CRbP7g9Ye
X-Received: by 2002:a05:6830:3e04:b0:866:73e8:f747 with SMTP id 46e09a7af769-8668400fc39mr7899333a34.16.1798075876105;
        Wed, 23 Dec 2026 17:31:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:15 -0800 (PST)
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
Subject: [PATCH 01/12] clocksource/drivers/exynos_mct: Put the tick clock after reading its rate
Date: Thu, 24 Dec 2026 01:30:17 +0000
Message-ID: <20261224013057.3518964-15-oss.patchbox@gmail.com>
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

exynos4_timer_resources() gets the "fin_pll" clock only to read its rate
and never puts it again.

Put it once the rate is known.

Fixes: 415ac2e240f7 ("clocksource: mct: use fin_pll clock as the tick clock source for mct")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/exynos_mct.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mct.c
index da09f467a6bb..659629d5b584 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -518,6 +518,7 @@ static int __init exynos4_timer_resources(struct device_node *np)
 	if (IS_ERR(tick_clk))
 		panic("%s: unable to determine tick clock rate\n", __func__);
 	clk_rate = clk_get_rate(tick_clk);
+	clk_put(tick_clk);
 
 	mct_clk = of_clk_get_by_name(np, "mct");
 	if (IS_ERR(mct_clk))
-- 
2.56.1

