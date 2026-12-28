Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462537;
	b=UH6E88zUcA6vEZK19cXhgXoz/3VOz/zEBVxuxXCj4zq+cjhGY5q9Nr103RhTLHMN4ZN0
	 mFVmgbChDPADDKdtwzQKmSEqHQGdMrwv/b1lHu0WgVmNwYyz38CHRbwuNAnhzZtSYUz4s
	 ITM7Fzbd6VBFo1WzP/qNmtzLBa7iNpyXzKgtL70Q6JpHdUYFzSYCK6duYa66xrz/nN0iu
	 W+ikG0EfvUut/sxBkAmkVMB3kJI8TnKf7LbnmMieks5eK+Vs1LPQJT/BuIx5xnBOBaLMu
	 6/GfekYfYBJoBz2wx7pOrbCTL4YYcAZ1OL/00KLaOdXHApVkCE6ywU+ttc0gwsn3lrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
	b=KBUGzIzZ3opGBJwmut+Wv3xehBdhaRyk29J1LagTM2w97e7/haw5oKekn5ifp6mybzz3
	 JdEVe8M1+JsXwAnDz5uZxDQMMVZs1ubIHVPEYVXa/Z7NBO3/tJtO8Ila3nMKtCYJQ6nEm
	 YXCeXfdbQykvyToci0IjDSOnpBfEu+tb/6svezRDuX9LolG3ZdWskSDVniPLCW6YsWOH4
	 pN1s2WqxP9/cZVau9wWKPZ2onTe1cvltnlkIdAGwuqdz0d9LnvrN4kkfNgwXcMP9VZ5ry
	 P+r+jdY7mvf5tWvgi9GDQsaFAsAsWC0CC+FdMgU7/mkvtCqGYsArQ30iEtQH5sOrNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUIw5LDi;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9128F606A684
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9128F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUIw5LDi
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so36720015e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462536; x=1799067336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
        b=xUIw5LDiDNOh3ZN0oawerA/T24df7J7rO5tw1XPup0FSiVgQuEPr6lfEJ4geB4qFI6
         +meVwYGKizOju49ubIERbCuMWgG6jL7tQz63L0YsAeK5G+bFl1OXsoMo24kzPQ1617Px
         0XFDqkDOSDt+fwFNKqNIxG1J7jUx+NvvLy9B+7x0GpiLHi1o9CcS8BmUM+hMTgEYYAbM
         C6znYjkwYmTze6LYb41OcHkhrPLgBavlzHgWf0Q+5lWSWvnPiBIS+sP5zst7klv6fj0H
         fuDf4Rf4gqAomI22sBjyxRQOvXBjfZEaHkjDqI44eRj6ADxA95NVFL5vjraqJOlZMJBX
         CYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462536; x=1799067336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
        b=k6UeKxkhKkUYt+uBcqyJLt/ru5T7D8b3brInES2AtfPD6RvK+g/n3ZglX5dItg8NAS
         9WSZ2Zj+ZLdfOnxDC3Lbdd2q+uFz5AmcizlE++h/YxtbxnrSgk5/irSUP4H2YXraLkGt
         KHZBgBVVJH+Hvai6+WPPRq8QTejDRH5B1gtmWVNs8AAChT3MYDZ2m0jQpkP9WGsJQjTs
         5RBikuZhUVjuwThQgwTxWKLlTGqY3hxOqcyD1+afovXUQjxwQF13pSl5neZt71MVhYPC
         BK39/s9pWhCz9PiUx4oTzGHV/NlrEe44USHIURWZbC6a7SGWndd3KC9CiXExhPNfftnS
         0lhQ==
X-Forwarded-Encrypted: i=1; AL+hErHu8w9R2VR7jGUgB+fnLnbC0Cud2joVW3DOka0H7np89zdzE9OmB13xATyEo0KKkgxq7yJwtnLDIi3XvPrb@vger.kernel.org
X-Gm-Message-State: AB4q+uHm0WN+WNRpusYYJG0euWhju2/Pvjri/5s7DomBMsAPp42ALzkP
	GpEc//JfLkphuPRPk9QJzRdx/kAot8EiTbM0kGfsuUzDcz4fjIxtY1CQ
X-Gm-Gg: AZFdTZcDgZg/5vwUOcUSQjGM015SzUeyoFBrKTbVRcLz7lSr8yCAhsz21tNu4BbmV2i
	cELBjCUDVg5QuhT0iAHJ8AI13w5Te/Qxj1olAamvzw4WOuTOWrQ+7dilp7CIrDfWAczPVxDerBK
	O27gG/Nmjo3eOFeOet3cJpNTXETL5pK0KZGQ6ebpyenSWdm/edmUYiQaQeE+RTUNzRwEQDQOY5m
	AQj7FrTvhBjLN+AJfOFvDR2W6Sv3Cx/NhOo1BsCQMl5+J75vuGlzw4xpcNg4e1dUnG4xfyWw3uz
	YBgt4cvA5L6d6QmRIw46AcECXXRo6Yb4VP4Oao2hHVrEhyCnduztVA8FJfOUAtCu9n1mtscv44M
	A4moOUnTis5t+WBk0r7XLSXrPkU9Acfqjiw64WS5Lapksaw9PU6gd1G5n+jDmgQKuD/Qg1Lh127
	4enxYTUG/4m46KwakxIdU2eEKh565UVEILZEcMUFRMhfVZ/Ws/+EhwkET+x9tgaaurAnJfzcN7P
	mAPruCrsKHenGWGhCeOCzz9qE7T5tyFFygX3wzOxS8pxQubeqi0ElP3cPCW4yOHAo3nffpJ34kq
	AK9jWrmsDWDAop/Plj8PA5rh19oMiPIDkFhseJftPbkU9DlAeYHilNzHYcgespzQmfmb4Lpq8yq
	d3o8HRB8BlmhGKgIIu/pm78EqOAOCrVgF3mQxfnEaO/BdKV+qLrDse5jdGBnwR+ZmZaDJxeCnzv
	tGA2LSYGintLSpWNfrWRzkFLblznQyEcXahRAy1f1ksZv6z20igd/EmZc=
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr327204845e9.17.1798462535739;
        Mon, 28 Dec 2026 04:55:35 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:35 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 0/7] Add APSS CPRv4 support for IPQ8074
Date: Mon, 28 Dec 2026 13:53:51 +0100
Message-ID: <20261228125528.482525-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Changes in v5

- Leave CPR disabled in the SoC DTSI. Connect PMP8074 S3 and enable
  the controller on HK01 and both HK10 variants in the last patch.
- Fail CPUFreq probe when CPRv4 is missing from the kernel or the
  provider is disabled in DT. Use the driver core's deferred probe
  timeout when the provider has yet to bind.
- Explain the supplier state checks in CPR and CPUFreq and remove
  a redundant count_repeat range check that triggered a Clang warning.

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

v4 https://lore.kernel.org/r/20261224164554.970498-1-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-1-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2 through v4. I used Codex to help review
the reports, implement fixes, test failure paths with mocks, build
the drivers and DTBs, and prepare the patches and changelogs.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
  arm64: dts: qcom: ipq8074: enable APSS CPRv4 on HK01 and HK10

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts     |    6 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    7 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   60 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2395 +++++++++++++++++
 8 files changed, 2859 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

