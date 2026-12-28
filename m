Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498403;
	b=k+cIoSfrA81rXCfChPi9wKZryWhb/ZAMjqv+YiZAPv7CYbzPL+YqD5vjE9jgJYzRXP53
	 91D23SVTruqu4vyRxvHz9c33vUXR9aLl9cnBrKJ1gGBynJbif07kHnCuu4DgKUXjQDEeV
	 bg1/Rij1eR+qSpuAB5rWs6v6dvHP7czrslFQrSCJYA+I+pylaXuRhrGsgI7gIGDaVouSc
	 U/L+jDQS6sTN0OWLEtFI/cUhperSJ5Ltyjpo8XYNT1ddJg2epyN1ACxhsBhbk3ZMb0pOg
	 EoQ3PWWtl8ESHtbbcoYmLog0VTMJ/VbSyCOnkybqVNfGXanSe8zEfmFes3ziCn+FDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
	b=g3v1DiLmch2YkEOkBX5z8AzUCtW77sRBK/1fhGPwuPYUOhqoRW06PhRi0Zz8qCpdFiED
	 7J49l5uBafdd8zrqm4hVugRyTcuUQjk4Tkl7Ay6c1p5kUmgKmMTfUdbIf51nukPX4tDmZ
	 nTGv5u4rS8hRzKAi8mgWmiJKwk73alUz8God7AKQ7/gy/iVhJRjKjv4Z9vbgoOtZnqxkk
	 eNIcodiM3c8CiBdWRcUB+oV+Q/+Vxflidw88gmXcHEF/1vgpJG5llS1ZQu1E9KfD+1Pbt
	 a2G+jABluVKM1H5fODypEkHBOpJi/w8uSCjjKOn6ODfYIYIEVLhFKuOEUkp5jKVZfBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi6HDbKY;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0322606A691
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 22:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0322606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi6HDbKY
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so3906196c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 14:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498402; x=1799103202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=mi6HDbKYs2zGZ1BpaxYN2fzhgcjOOlYRihsNT7h3u+0Sku8LtN+V6PiofLBIOG5Ktx
         RqSV278ZAW8trn9DJMvysi2FpnwX1YY0/b8AwypmB9myH+r3yxzIrN0s/tCDtafNUBBJ
         LQCPthQkBWL/YkMs/K71rXwjP0aH2EF1kAQ/nigawnG7EDP1/Q062tHx+scX7Xr5nMcc
         x8FgJoBAjc8FotxmNIZVlsa7UfVq+HD6904JFpjwoUr1AA/9/feueCQtTb2MGC8x4DZB
         t0Jqjpsl4JYt7nHpWQEAYQpGPiu+iuzgh7xnvAEtyU8u+0LjRDDKcJdk7qhF8rwQRGjA
         Twrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498402; x=1799103202;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=nYFEnc+29J3uAI5CzN2fCrzk8YYumveqWNJTRrqRsxRJ6eqdjSkckcewUTGb/taltM
         1pjkzMrdwEBnpKh2L5P55ZjFwDoyKUhqxShskGNA/BW4m6KPhKTG5jWU89NDOZSPBPIE
         8i2iP6p5F2jatuj5EMbFsncEOsoyRaAeIWOdwWz2j/b+lmHN1okezg09SJbEjcXx6tS6
         fhSfYytEtUeM/KHnaEEaHDrzDPmGj3YeuN9SFPUpzbCjFFkXC/k1bEJcZ1YZ4Z0ulNDK
         VHCNLnedmYvC3CFkzAVAXHmuN1huN/W1SVv8MS5/ATkX67dD/jN8yH29m2ouNWSRoI+c
         05tg==
X-Forwarded-Encrypted: i=1; AL+hErGSfGTCyj9OKlBb19B5m2mSxfg8GkwAWyCf+7sY8vZbKTuSfw1pPnobiE/W9f/N+chI1grllR4lyK9l1mMw@vger.kernel.org
X-Gm-Message-State: AB4q+uEyYu3WTRCPUgspA7iStk3O69zUjn+gGCojZZRM7i/pOR7DiC92
	9QemvKZxiCiZUIoQERyPnmbwaEZmqHdRG/ESWLIMsMNGM51ii6AU74Ly
X-Gm-Gg: AZFdTZfVYJyfH2k5T7qE5osNDHjksGTV4qaj8BMbYyBSi/gFXAfQ0CPnJlXXq9sCH1w
	k7KXbt8xsYdY3kcnRurIT4xGfDWyL2KjBe4yV3sk7L+pQ2N4RVRp8BA9Nthdd6UW5/7jFvECZWg
	5fOXtQNIOCqV9BPE5YoA45/u9GvwuR1BDv6T7/5OT87BVQS9I8GmEC7URgZMMHnPENwziP7gCzt
	GU/NneJVPl8eK2id/2OsBgDt7IpZBwCpRgldU4F3Z2Jdp3zA61sRUpMuiXIHLwFTdQKKw4OJcjK
	z5Er3iZAJABQb3uJ7AVi2i6swixbkXx0jcCaNoAj9LfrMMWmqq4ZGWfVQJMfA9FT5siBOJlK4OO
	3xZTNySl+qr+M3MGgXRv1vjjMv2eNMUd0LSsvWQ5ofnUU4CiKisX22c3amgiPCVg/Xdo7F0RQXF
	M3zpJukVRLU7zovkZJwcxCSW70x0Lo3+WMtdMxRpIXhn+nAKCs4ITggP0/XAAQt0YtnuWcCeTMO
	UfmcM6LLWaqrhqDo/lPMr957MwcqRzU4hCsBkdq/nX1WsnqiNyMJyyC9cjTkZV70JgeNQk3BGJi
	1Du0odwcWRhKCZxGGEGSe5p0XWOS87FrE3lm/mDsQ1q520N0uj5aq6UX8P+1nqqZDqDOG29xcmG
	9hUbaC9WSbhu70R/BA6+G9niPukJxMZsU/a2o3jSpoakhhAAS+R+yfi+aV1BtEqwa2UQoBGBjBL
	hK
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr20033720c88.12.1798498401709;
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm85607251c88.7.2026.12.28.14.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Brian Masney <bmasney@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?q?=C5=9Awigo=C5=84?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Xuyang Dong <dongxuyang@eswincomputing.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Date: Mon, 28 Dec 2026 19:53:08 -0300
Message-ID: <20261228225308.14967-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Brian,

On Sun, 06 Dec 2026 20:49:34 -0500, Brian Masney wrote:
> - The sync_state callback will be invoked for each clk provider once all
>   consumers have probed.

Thank you for this series. It fixes a boot hang that I can force on my
Radxa Cubie A7Z (Allwinner A733, sunxi-ng clock driver).

earlycon does not hold the clock of its UART. If the UART driver has not
probed when the unused clocks are disabled, that clock goes off while
earlycon is still printing, and the board hangs. To force this, I kept
8250_dw from probing with initcall_blacklist=dw8250_platform_driver_init
and booted with "earlycon keep_bootcon":

  without the series:                      hangs (1 boot)
  without the series, clk_ignore_unused:   boots (1 boot)
  with the series:                         boots (3 boots)

With the series, the clocks of the main clock controller are kept, as
the log shows:

  sun60i-a733-ccu 2002000.clock-controller: sync_state() pending due to 2500000.serial

In a normal boot, one clk_summary capture of each kernel shows the same
hardware state with and without the series, so I saw no unused clock
left on by it. The only differences are mmc0, bus-mmc0 and their parent
ahb-store, which go on and off at run time with the SD card.

The kernel is v7.4 plus Allwinner patches from the lists (the A733 clock
driver among them, now in mainline) and local ones, one of which adds
the CPU PLL clocks to the clock code. Both kernels have the same patches
and configuration, apart from this series. CONFIG_INTERCONNECT is off,
and I did not check the power domain part beyond booting.

The whole series was applied, but this tag is only for the clock path:
patch 1 here, and also patches 4 and 5 if you want to add it there.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7Z

Best regards,
Paulo
