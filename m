Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075873;
	b=DWhuU1vsdA13MlP9URMrdd3GiMXFACBQ5agwDEzAm9tLGdBTVwR8738MmEVAotLUVWQy
	 a6zi+wvKUvY+UErakaUrvOLERjjpLZJs1++C7tl0MM1GMC+ggugHdRV43OtTyntohPicI
	 c+RJ0YTkaAkhqd+Kk4FWHgnbwix3EzMPPR8Kp2/7NjRbZVaJZxiqs+T3MA/F+dQYL+sRU
	 fzFZ4PxlHpsyihVuPcRYFZEHpFoPr7JDou+Z+4dHtsW6dC72XmQ+oKBex+AFnGAWxTPN7
	 f2SC7mRNrrH4di/5g/pZsK1qLFQwCFBn0Vifoh0qddaoznQ/Xl4Dtf20Y5QJUcpjMuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
	b=Mox12ggxew4PJOj7V6cFHSQ6i09ummEDsyaSa7K114j8el8KdBLrxsRq5/WftC0/m3zf
	 yRm5Qfdj6FQCJpmhQF4zYHBfqI67qH8rLSXjQ9JYaIps7waOYP5tNgZGJZ9Br9MQ2to0v
	 gd7dXIBDVs/2SCJg1uuPU6SwGc8YJVVnVjza8wWGchN6TV67IlIa1Q5WIECK6mdGnHDLY
	 HgBMtrF3GTFNa1vZYy8ZAhPXUyxz24st+s9VnELP2insHfHTbKmev1helPD5ol5WyMvLi
	 r9H/PAzPEcwFqwhrvUioi3idQ24RgTLe+aOVXZCIuv25KgFSBKkevWXhucG4eY4Abzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9Ir28Qn;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB76606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB76606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9Ir28Qn
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86649c36fa0so2141637a34.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075871; x=1798680671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=a9Ir28QnIKyXpQ4xTcTc5Oo5wKhwjwNx7z0ed37oUkFXTBvXZqT5M5UvOS2xBzDmHz
         Ck3J8NrpAkflIZxg+LitXmNibdpOwbEEdALP4BPoAxcNtd2r4J4dgHpvFjNsT5Ud/MSk
         66iFNquam3Zyy/T/X/kHJF9WZRNRmPcOPCmjbwX6NaRWrM2KlusjNiIGVifENtvk+2F4
         BrFojBgSAJs9XSnH9ZZ+JMyFTK9HDZH+4OUyPq/ba+Zb9AdEHdOwL25QagtT7KYmOGl9
         cWa7dJ+XlQjm5hW6+973rbjrkE0OBluKsys/eukxACC+66veWSUvjBLhOpyq6c8dJ++w
         Oibw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075871; x=1798680671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=roFt53T5f3zLlncbRHAmnnu1Zcsrm+JefNeGZuXM9nXdFTjgIJtRQvkOcAOBG/jcxZ
         QVKntRyACBv9Ypv3qmU0K8xfoaFbx2b2HEQ7X1R94sfn0AZdRHJenCOE7g0XZJJWAFDV
         TSz86l2m6PVYCXiHkyZVOKia6aKlp6KpN2EfyGzOMKOTyFzz/Ha6p6ZEZUY9xIuvpGWV
         la7ctmh7I8ggxgjhKJ09L5U4SGmVVfnzYPw22VOo5j8hOaWw/OnFigAUYnvHM6V8cBqh
         xyvLRjVbjbvJ2FR3l9qM661mS0J88JoljPDN+njg62YTPQaqZrbYOhxVaB1Qq2wPYYwx
         g0lQ==
X-Forwarded-Encrypted: i=1; AL+hErE48uPMR/MG1tua3F+YCJmTbcnXsRdk+cvcL8UmgzURCzVkDZqihokIUgCS/I/ABOGVBgQUU66U/KIfZEKB@vger.kernel.org
X-Gm-Message-State: AB4q+uFA+cSaoF4r/g3ZpJ3SRDUo8YWmkt03SWdigJGJdb7DmiVMN/yk
	Ve28/fT+WOirWJO5BtM4HqKWdo6wFR3rwiTp6msiIUPbu9AUzRNq4FTI
X-Gm-Gg: AZFdTZctO3NsBT1TEYPihP5F2B+CR39W9Lj+3VChOCK/0NM9EpapUPNuHjn8dznPYNB
	eqT9P3m0bnGUYwqg4lqQF52xwmYmpf9jPo51IbKGB3fS6mJ+ZNAKC8S8rFZ/Q57AS5+FiKQl/pc
	TfyBC2nvKWwNXqZnEy0CXx9uSybjOpvGBtao4V4clMpkcOwMyJtFJu9FxZMl5VKGtxAkXVrmCKj
	Dxv+6Z2OH93Te3dvqEkLFp48/q7ujCZqm3FKSyqMvhA6hJHBgfjb2U2/KfPznC8EZ1x3f3NbUty
	yqNsSFnEUaQhO3TZvn0jujFHftHD9hAdKVlKWJ8l8SyidorvczYCaUarNAYMMkh+oW0NMEpdxnN
	nrorl52d+NQTWOC9TbUZB7g+2c1OtQD7SqWkMNYlAhsX03hvbtR+q1Slr1TgysuR7qbTvkY8UyJ
	ItqhWRLDR7AtIyXBUnsmE5uOCsBxW623xnHTgHB2AQMYP20Mq7OToJBI9b9xCl5fyQmlQBhTTbr
	CLB1UatwK6Z3KQNH5WKY8eFEY/1C0cUqfYYl144AK+DkQlGvJpxIKaNyN0LrV6C7CNY44mby4he
	+q3tFRyU+/0aeo3LWBUnDESO4DlrmJTNmRn43v8ezAa8OguQPOzwT1UiAEf5zMfeQIuBQs+coq6
	PVtCXeC2w6BSq/zlf2mee+yjSP/z1avqxiJDT3F+en07AQ1fpZjV9q+FHxczMOt2ymLA49HNra5
	hVMRJV1K6xVfXH
X-Received: by 2002:a05:6830:4414:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8667b3eff94mr6333829a34.17.1798075871514;
        Wed, 23 Dec 2026 17:31:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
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
Subject: [PATCH 00/12] clocksource/drivers: Release clocks and mappings on init errors
Date: Thu, 24 Dec 2026 01:30:16 +0000
Message-ID: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Several timer drivers return from their init function without releasing
a clock or a mapping that they got before.

The first three patches fix leaks that happen on every boot: the tick
clock of the Exynos MCT and the unused third timer of Integrator/CP and
Integrator/AP. The others are about the error paths. The boards have
other timers and go on booting there, with the clock left enabled or
referenced.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

All patches except the one for arc_timer were tested on next-20261221,
on the QEMU arm "virt" machine with test-only device tree nodes whose
registers are plain RAM, and exynos_mct on QEMU's smdkc210 board.
Before, clk_summary in debugfs still lists the consumer handle, or
/proc/vmallocinfo the mapping, after boot; with the patches they are
gone. For the error paths a test-only kprobe or an incomplete node makes
the init function fail. arc_timer is compile-tested only. Nothing was
tested on real hardware.

Yuho Choi (12):
  clocksource/drivers/exynos_mct: Put the tick clock after reading its
    rate
  clocksource/drivers/timer-sp804: Release the clocks of unused timers
  clocksource/drivers/integrator-ap: Put the clock of the unused timer
  clocksource/drivers/imx-tpm: Release the clock when timer_of_init()
    fails
  clocksource/drivers/orion: Put the clock on init errors
  clocksource/drivers/pistachio: Put the clocks on init errors
  clocksource/drivers/qcom: Unmap the event registers on errors as well
  clocksource/drivers/rockchip: Put the clocks on init errors
  clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
  clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
  clocksource/drivers/arc_timer: Put a clock that cannot be enabled
  clocksource/drivers/arm_global_timer: Put the clock on init errors

 drivers/clocksource/arc_timer.c            |  1 +
 drivers/clocksource/arm_global_timer.c     |  4 +++-
 drivers/clocksource/exynos_mct.c           |  1 +
 drivers/clocksource/timer-imx-tpm.c        |  5 ++++-
 drivers/clocksource/timer-integrator-ap.c  |  1 +
 drivers/clocksource/timer-orion.c          |  4 +++-
 drivers/clocksource/timer-pistachio.c      | 16 ++++++++++++----
 drivers/clocksource/timer-qcom.c           | 15 +++++++++++----
 drivers/clocksource/timer-rockchip.c       | 10 ++++++++--
 drivers/clocksource/timer-sp804.c          | 15 +++++++++++----
 drivers/clocksource/timer-ti-32k.c         |  1 +
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 12 files changed, 68 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

