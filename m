Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967115;
	b=5cZYD53AICc9n3q0smLiwjlzbNG6G5IRAs77LCNe2+/kUqTim25eyaik6zVDiwrRRoZO
	 rGn3ktxT0L5rUy9VbA2OIy5NrDOxdRjHfdKhTJbNdOvvHkOJ1M0icXNXJPUdlYoIC1irb
	 LN1+vUcgNG42UMP/Fg68Ik5YNb7HyDpTsZpExjEdE5OSmFzClqR7IR5LPGKuG2dA9BCum
	 5JpUWp7T6y4wWamVGJzwlH56NyU8H7szRgkUv29zLJezptzp++3PI0mun18rs5JQ11Z3M
	 aBwgHpk/TKlvMwrcyrfm6aE18zID87A1xxtdC2UXKtr/vjbZ0LFHPZ6kgbJiFP6mtUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
	b=ClZGCMIHVYXUcFa2HwwfBxIs4chadz9rsIEGR42i2m7Na5aUsJI8ArGf48IZit2UMhMB
	 WlsaZ6WgsdDapoQJhJpMMsWXCI1QQ3HTS8OjExt8Wf4zv7CQuuzr16SvUQSPjlWpTT5IL
	 Tn9z0uz0CNxvJN3aLhj9G+T5DUKAnXvA3ZrIHIJ8h7v6mWcQORzwYaFMlJgln9TGtjVNe
	 nC7xdWjRCwGdBSWJpCIQpdn4OirFLGPw5AfzORg0ZuKjiK2PobBes+E0BcCJieI67/DH+
	 DM+vd6q/gxyuzP/GzSXxmYx8dndzWFGHIutGG+QAnGPDEly5+QvPfKMQdel5n9qO9CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197E3606A680
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197E3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so722989f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967113; x=1798571913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=ZI8thsZAl0KTIFxunDU6Ol2eDPjjtYb7qFG6tcqkRb4GgW+6Rr/i+21L5vVtQqWz3C
         ZGp+jHywU6IuWSnG6+apZI4ycl4tqISUXKQS2NxME0nNH4SSPk2q9LerPdVuAvMmcGEb
         mdMX/c2OrxMBCn4EADvg5NE47gT3IFqq6o8GJ9bpmbkBwFeXedz5e9h9scmFWYLxUrIM
         vHB3NvYNIgYAVvA9uFY5tAlNdz3EASqX9gsxMNubmdtx93TczQQB2Enp+R6t22dYsgP3
         55DNCMN+cPIYTkRBxDaZDIST8G+DaaDdurI8722r2iZGuwscsXgZm4RAB9xVdFzfJ2Kt
         h6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967113; x=1798571913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=TQCjg1TjFJdVyhMqDx1ilXb0pyysqEeJluN0FUbywCo3NLoAVLSRlwX2otO9bKtOTq
         CNblKNryIcFvExQ5KnCyOfIn7PufeKRTkQ5lhPQ3whjqvxuXI0y2egQgcEz8rcUjlzAs
         c3wL0YdT1SqeDe4vm+96jkIZD1+r+Hr1tf9F4oZsHnBiJO9a5vx3+bRUAR1rNao4jrwp
         TBi312lKN8nXAOORmubFEfJZkyozKvQhfjohLd/ludTgHaLQueCVR2gw9rTEON04EbHl
         47OS5zDB3sY9U3fXnKc1fMV+ezLgQVt9nE16wjbxotRl6R+Sp6kdpIVq38piMvK+MiNL
         ZkBw==
X-Forwarded-Encrypted: i=1; AL+hErFhKvbX+IbvSIWcojWhAe5nfiE5HvZEPk44X/rMoCWRqbDGZMHW4JeT7fSsCALE4zL9tOippdhw5PKlJGN5@vger.kernel.org
X-Gm-Message-State: AB4q+uEfdmhBcNVPBTC7s1eIMZgouOO3qqFzHi2T1wUyTSMiphOsOsv9
	i8mIil9JK2/HmyAbTD4Rpp+Ah40wloH48YRFvw/vkPUfyoAF1X+ix+aL
X-Gm-Gg: AZFdTZdUovHXMYi8Nfh88pX+GX/khJv7Q2GJ3+tMGI181TuM5/ObW05oK3J+6Xt7afO
	jBRN8MTZmkpBMbJ5RBckYS/+M/ieCxPRm7oAaDg212X7xFFLHpJYwvwJjSetpMOsP6lIHqYbjwu
	wYTtWuCNVxe24KzWbLQs0r0qwAqLSIZ42wvpyDdA3rJJxMsMDCcuvBFU2UdUkX1VyB9wF/vnZWc
	XtkrpRnuaq/GjCUlsMtNBoUtajYp5kS8qaMVGGEq4i9QqnzMEHO1wVGDHMGQH5TWhFk1HHjQAEr
	oO0z/OdPITH4lX4qK7C8J+EangZcuMJ29Vja2UOxRJ8I6OwuDLZoEcz0REqt5QdYfofUP0EjibI
	A9Db4XBTFAfaAqF7RG9CExi7oiPU4XAon39JAsXNhpG15NlgdV+o3zESo7c1RiPA1suGbUcM8Ip
	10Xa3/yg9elcvBp+w1OlChjXEDVGp3HsoF+8rmMofz8GnieT874mIH8H1HEYOBU/rbMN8H/nmNX
	EHZMos4VMV8wro1t5FlNlQYbxXDoYx4DWxTr8xIAZ354D+PaiBOZno6WcieXLd9+RCb9s/baMud
	r+Zxj8igwdna/Bg5cY/Pq5eivhCLQaEdf5HISs713vJqULZfCw7TeEunIez0A3ThBIFw1QRuXuE
	rcHWycD4ragl0V+LGcqNV05uXFgjpdeL6MWfITkQM0HYKmCNGnszsHQmq29R+xwzTDj2daptlIc
	0kvPlytPTuCTKi2kE+uk1714jsHkXBYM8jDlv4ccbimSwHDywYRvXc
X-Received: by 2002:a5d:5d86:0:b0:4f1:3785:492a with SMTP id ffacd0b85a97d-4f13785497amr3847667f8f.51.1797967113066;
        Tue, 22 Dec 2026 11:18:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:32 -0800 (PST)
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
Subject: [PATCH v2 0/6] Add APSS CPRv4 support for IPQ8074
Date: Tue, 22 Dec 2026 20:17:03 +0100
Message-ID: <20261222191825.1086039-1-robimarko@gmail.com>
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

Add APSS Core Power Reduction v4 (CPRv4) support for IPQ8074. Connect
cpufreq to the CPR power domain so each CPU OPP requests the appropriate
voltage corner. Use the SoC ID for AC and HK OPP selection, and use the
calibration fuses to set up the software closed loop.

Dmitry Baryshkov's parallel CPR series, provides also CPRv3, CPRh as well
as GPU support as well, those are not provided by this series.
https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com/

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v2

- Fold IPQ8074 support into the initial CPRv4 driver patch.
- Use the vendor fuse adjustments, corner interpolation and TCSR CPR
  mode. Preserve the last closed-loop voltage for each corner.
- Move the fixed performance-level to fuse-corner mapping into the
  driver and use a standard CPR OPP table.
- Accept a dropped genpd vote at level 0. Release the CPU clock
  reference after reading the rate, and release the corner table on
  attach failure and last detach.
- Register a shared IRQ after controller setup, check ownership before
  waking the thread, and acknowledge on the originating thread. Fix
  probe unwind and guard debugfs reads before a corner is initialized.
- Match the new genpd attach callback and include the HK10 PMIC before
  introducing the CPR controller's supply reference.

v1
https://lore.kernel.org/all/20261201213534.343361-1-robimarko@gmail.com/

Used Codex to assist with the genpd, attachment and IRQ review fixes,
the fuse-corner mapping, and patch preparation.

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (5):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 ++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2268 +++++++++++++++++
 7 files changed, 2662 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

