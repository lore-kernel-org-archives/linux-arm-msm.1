Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130767;
	b=YYZaKYayB3hXrika6nk0gk5CecDqEwfw7n754QowOgtA2juPPL0/u2vif25iJYpIBQwE
	 kUvxBKilHHbr4BLIus3TXyEQ6QRtk8EoQKo5MnheKGvun5xaQ4BHe8w5dqhcDvxlgv9UQ
	 8CtDj2k2XzsJGeZ44UElrhfenq+JImhnllJRr/VpdN/pdlurDszmkdJ4n5Sl9BDtBRU4j
	 aZi7kRaKF2yZnewgzOp60iqx6X/DDv0mKur0kcbe2aKKK4giPht3iZSmKtRKrg7AL2mKU
	 SOEZx4wN2tbx8jZFvih/UT+brR5dISi0flPh1fnShCXYxOut3Y3bGRYnq46YePThj6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
	b=OperjlCPgC8A/E/j5q+DDgEXrTUoFnHG5a6Z81PRZcRqhnwfB19aKeNyhkcnKihuy9LD
	 f7fSmpWwWa5VWbdtXpLKt3pjcfmTpo0Goged+v/a4/d0NXyTEfn5lSiEQDrkYPAU4DMSv
	 54weulgriTZYLsNXYMqR9Kyt2bF8PbTYMAFl+bZa2ecHCkU6PA+F7VbglU1kQOqm+lmBO
	 IEOsbl1z6yepl1XeuhLXjGold/PgMWYHfCYcHF5gwqEHSWrN7uvvSn0gKrcazuARnAwI1
	 epJBP48O1rf1RrAkHbSSuiM2gD3nCZhqdIwBLfGm75LZez/3Mwo1PiIOODtmNs+SdlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p3/xRZqU";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DE4606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DE4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3/xRZqU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso18707615e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130765; x=1798735565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=p3/xRZqUAdDEQMGF89KrokCPtlnxMZitAVjeOtUVcIZBmGcJJqGj/FtUIaHuAudBLS
         09co19lzArikhnUs4fZRhpxpmbJV5Nglbe/IhklKHNQP8x5EZ+rdV5Y18dvmhfIP7MpA
         odY/O0teahonTUjCiHGtbDsWptyfAxeLgq0vCHdsxIl6crKC2isLDFBRtTIJoTY1kQXt
         gYcUKDBkKSAxbOWd9omk5yW+ngsFwIYhyGpdOl2kSfjQCAQyITUeN9ABMOIpR4urlObY
         GcJAQNlOgAOaLXHlHVOnO97u1Q4DAGiP+i7/UvN0/r9wYP9/B/KFAPEPAj8thaggM7kR
         HxeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130765; x=1798735565;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=EhbZ+Y95BA1r97a0IAsPEZ9daqJRxAz2CJUl0sfCGPZiiR1HRLBlXMvsFQ/G5hx8VH
         3OPV2oFqUCQzcEAXvfoijnLqJlKq0M2FUSH9VL931JLwvVNemc1DyQH1kSRGYD6+qSUs
         K/5GXJONwACA9xZhbexzRTEtd213e55f1kMwOQrxgddbteqjvQYmrFVFWh+EQHnKF1Xj
         6RItLWhe0QIObK6ofUEvmTO8WkO/9KxjI14qzy1V2rh96qQrQp7BWXS2W0L0yLqnXvsu
         XFTRZYWni+tB6jHRvw8INTP145ieCqbxJmdWqfLnT3q8Dx76huyZDLD+xzSfT+rqH9cF
         ABIA==
X-Forwarded-Encrypted: i=1; AL+hErG4SDdEIbS7I2jkyz3nsduf01RKT74533e3MvM6oipb6Sq+8Z/oWjme22d8DPJ9NV+48EZI2jttBJTPCxJb@vger.kernel.org
X-Gm-Message-State: AB4q+uH8w2BxZOUE+DdUlErtpD/aEesMEAGFKSAj5W0rYWcrD2tzvjOi
	bf5j73SFuLR0dnMx5hlSNNwSS3kg8Jo+3MJEyusUuGikYmiSi9G4UBgI
X-Gm-Gg: AZFdTZfX7ZzdWBS+o+ou7/jTKD+DL1//t6yEasPzxFd5lo6/kgjHoV2lccWbuGLesNd
	8UW2EdGWR+BAIrV30ocdaV+zQs9C+ir7X4+A5ug9k7YZI8e6gCeSGePbjxq8VA9MfD0quTr/78R
	qioBIJ5SF/LAvbhkz0oe6hpgHYCSfoXRlxqIqHj0iSCNaVRV5b6g9qlsN6d6U+BapEyALFKbqbW
	zVL1Aeq9bJXV+MujhvV3o8Ie7MYKt/a/QKI6kZWRtpcMMy/UZoYuN0fdOF1FzpGWAjmHcpxGo+w
	oVQa8ZzbxHSJKICCzq/JUh6ocBlpPfxxjXBP9sgyfhmH2SO6wHn7M1g0FpzmOHu8acCk7ACE+Q1
	0fsl8VphUvrMQyaXgdTR4UI/Uu6ShK/IF3FjGo31embIBVOYpYvAYjbOFPm7i+w+CLpp7ZShy+q
	An6wCdXIDlukR8wMUTJ479RZJkJQOuDJuJQ1X1ulilfGdfpMjxcOPIWhGVk1gN6iGq23iTKVOuY
	H+5mB5YlycIYD/noJ5nmIVUl0xxcO8tb8aEXE3J5CjNCD4K0yR3XWkAZ2Zl/2GKgau1Vf2Aedqe
	mSiEFCeBhs+z/ZX3aA5JyhNoxREhEhJsbkoKQB3wrYYKbcKvc4+D5vlmbkFuqtUKwc6E0oC6nPw
	KiHr898zEt2lgmtBNHHdpqzLVAhPwupaP3iuafP1efGhcyg0NNT8+y0YEvPWv57EN4+LsleHIDz
	Ouv7dOolAQlYyQgwLs7DeZ/r80QYHKtUk3yg+WV4NJnlLbTjiQM257lI8=
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr162381285e9.7.1798130765242;
        Thu, 24 Dec 2026 08:46:05 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:04 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 0/7] Add APSS CPRv4 support for IPQ8074
Date: Thu, 24 Dec 2026 17:44:31 +0100
Message-ID: <20261224164554.970498-1-robimarko@gmail.com>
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

This series enables CPU frequency scaling on IPQ8074. The four
Cortex-A53 CPUs share a clock and a single APSS Core Power Reduction
v4 (CPRv4) power domain. Each CPU OPP requests a voltage corner.
The SoC ID selects the Acorn or Hawkeye OPPs, with maximum frequencies
of 1.3824 GHz and 2.208 GHz respectively.

The driver derives voltage limits and ring oscillator targets from
the calibration fuses. In closed-loop mode it uses the oscillator
measurements to adjust the CPU supply within those limits.

Dmitry Baryshkov's parallel CPR series[1], provides also CPRv3, CPRh as
well as GPU support, those are not provided by this series.

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v4

- Mask interrupts and stop the loop before clearing IRQ status.
  Clear stale results again before unmasking at the new corner.
- Limit voltage interpolation to the fuse frequency range and use
  a 64-bit divisor on 32-bit builds.
- Track regulator votes separately from thread state. Restore the
  IRQ mask and loop state if power-off fails.
- Look up the APCS regmap before adding the device link, keeping
  the supplier locked across both operations.
- Return -EOPNOTSUPP when CPR is required but CONFIG_PM is disabled
  to avoid deferring the CPUFreq probe indefinitely.
- List clocks before interrupts in the binding example and DTS.

Changes in v3

- Use a zero-cell specifier for the single APSS power domain.
- Order CPR and CPUFreq removal using device links. Keep the CPUFreq
  domain attachment separate and retain Viresh Kumar's Acked-by.
- Restore supply and mux state on failed transitions and track
  closed-loop voltage changes only after successful regulator votes.
- Validate fuse data and register fields, widen timer and quotient
  calculations and report the loop state in debugfs.
- Distinguish QFPROM cells sharing a byte and correct the size of
  the third oscillator selector.

Changes in v2

- Include IPQ8074 support in the initial driver patch.
- Move the fuse corner mapping into the driver and use a standard
  OPP table for CPR performance levels.
- Apply fuse revision adjustments, interpolate corner voltages and
  honor the CPR mode selected by firmware.
- Handle dropped performance votes and release resources on detach
  and probe failure. Register the shared IRQ after controller setup.
- Include the PMP8074 PMIC on HK10 before referencing its S3 supply.

Previous versions

v3 https://lore.kernel.org/r/20261223203117.1652562-1-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2 and v3. I used Codex to help review and
implement the fixes, test failure paths with mocks and prepare the
patches.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   52 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2392 +++++++++++++++++
 7 files changed, 2836 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

