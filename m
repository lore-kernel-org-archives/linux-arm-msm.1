Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822410;
	b=mgoVVCvPv2cMHli1NVWGImzHhtWDnoEHisaNAkY4pvzFpO6QT3xxsohw1nOkZ0x8QIpf
	 eJosEdaZI8F31aie/w7ZAkKm4U1Gkz8rTwx5SA8xwfJXPWfvsfgRgi43oPejRhUFETbQj
	 oXZu+hX1sOQgD7mnybIeThKhNZ9LIuCG1qTJcLyt5hvIvIbsId2qnySDuazy20T8ZQeq/
	 uMXe/34fqKWiyI2YWIASZLouLO4G5irslS8aBbAsrBnk1+j6jmqdPgfbN9NtHGy0GXo9a
	 MNEQC9bymVsA+XatOOljph62N4LlFaMjx6ixNEBBDUMkQ8G1va7j4s8uZfd/N0yVl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DmRSzMHLwN7L2oFI1nO/g3avcxHa/zK42SbsfuQewkA=;
	b=VtfUgZEdg+gfa5EAIDsRUI1VxSKvVYwy9hH2unNzLuxoVqeg01CM4/YQ+TOWJgGaTgBJ
	 /t/S07OGpprfId4lK6PIWu5i+DzylBrB0O2S98iTSNU71yosRNqcJjXWSik0L15Kqe1Qf
	 /VWnPavCqtmA3ozMIeRNPOPyq5RyNumxAbqxFiFb9zHNXHSBgjVBmWSLA7Q+ZigF51C5i
	 dbyO+OD/SycM7XJAR24z+dcaOSwfvEBJ9zgdDDFz+pGZvcHexB3ojvPIhcrEUaWQ1VwaU
	 k3Uzi6KpoJPx0ju9CP3Vd+Bo47vrgusVQDAzcg2fmByzvdJXb7gHMdFiSEKQ4aGDlvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=h9DoFytE;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559F9606A68F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559F9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=h9DoFytE
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-717080a2d50so947380eaf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822406; x=1797427206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DmRSzMHLwN7L2oFI1nO/g3avcxHa/zK42SbsfuQewkA=;
        b=h9DoFytEhsFiBaHM31p3qRmk0at+uvYrxCnkpttEtTynv/LF/QLoAueEUc/DTkomWv
         qV5FhQz02RrzvmX9j782eaaPACBDZRrW6AptVGko3z4R0FTGgI07D+L4zYTtugCsd9XX
         0oJA5AYpj3DgkGEX11c6xZaITzmGNUOjy2pKDlMbCUjxW3lOs5vMzEflLMONuGvFLU2x
         C5MZV8PqciPcW9jEFeIEw9BEm2p+3/sDD4M0tRuBmmLmWRLSc68bT/EXsSfaeRpMRlsr
         1W+L1Me08BzJJhLRpWipE9rnw2FBS6/uR9aIOmd1gAmARp2bz0zznYBegTS3LffZ/DYB
         A97Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822406; x=1797427206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DmRSzMHLwN7L2oFI1nO/g3avcxHa/zK42SbsfuQewkA=;
        b=hXHpGMMKAxJQRiZbUrPQN8rZYmaSA+rFfpni9HvpXVpaP85ZQTUXK1dUcGR8CJ/EjB
         /ZuX/hNANrbG3D6zJujOy7tUlyVlZxwbnrMMzSou+GAR46K31QzvJgUZQ/P2d7IbFKYO
         KCLNs2uwGRHGJs+/qkCFz6h1dQbRFwfNQ5RTL1eqB1M/ynvHqb0ju1tFobTwf3FzAYbq
         LHKYzu+ug9mJOK44aJF/6dwS4I0AWPki03bs9byygmvUDD3nSDCNNvK+jmOy28c/psIy
         CsUH5XPsLhW8XtUuUAI0UCUd8ivVKfMpeHfvk4F0kfnjHBQpAdGYU9TPJlIxwkoaAuGE
         PP4w==
X-Forwarded-Encrypted: i=1; AL+hErFu/lx4VnQgG1FPycPlTGUHa1qszI2Wb14EhuhkTCH57R87ou8Btdw42RulYdhI5peoW1xrB1UC8fKb45dy@vger.kernel.org
X-Gm-Message-State: APuU4Z/IbQi+iaVG4hIyL/b+jA8H6mWyQlN7WIgovZ8M60f2ydUUzlBB
	BHe9pbD6DWqQj0EI3btMEZ6UYU21GRyy6CWiiHdIajv8CsHfn2rNtAZQRnKS+RnpLu8Z0wNhH7h
	OQYFpq00=
X-Gm-Gg: AZFdTZdtGSfcXBRBAwFysyr84f1OnB71psEyj4PJKhX7Ou6DTSgToTZZfIwXvdulpty
	4EZY66kMHYx6byOU/qwcRr9KG5L/3gYgdW7iz5iE6njNq1aRDm6Ecd8/WleArrzyiRudQq9YT/8
	pCxVCYImVjWAp1aOG/sU0iuJ+91aRx5/HtH2Z21BzjBiZ6VHXOQs+JiaLdQ33pD4QZLXg3VOPCj
	gRJzAnhaRg8hd4+T6kQgNZZLs6KRhIxRBPwdXQ9EVPTpOjYVO1ZfCOYdKzyxqgJovx2iJd6h7AX
	WM7QQRndMTco51BCBoJx2LEZWKeeMMw2iKz4MFkbK89vTa03/R2FRITwV12EtEsMnyXtf8gUm9L
	40lGD1/Kul/ayduis4hZZ+7fl68t9gz4gHnLERX6mJegzKm4iIrelJVuwW8NGBhMtVvWYTzTv49
	1gvGIrh7mIdBvHNWDhMq4xiqTcGoETUmgNdtkvEsQQHpgEdDMUOa2/HNN1ZA1SCi6jIS+U3q3Lb
	Yvv+CVRXrw6rZzGhHevBwehNv67+d4/MMQ3qTykhAC2/mIM/lA0W4kky9oo/pIKcgeng9Dox3eq
	qAdgPYu/+XIQkg8Et6LYjRsjKKR5FhR/8sJa
X-Received: by 2002:a05:6820:16a4:b0:71a:e74b:f98a with SMTP id 006d021491bc7-71c29b89540mr1974596eaf.14.1796822406092;
        Wed, 09 Dec 2026 05:20:06 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:05 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] clk: tc9564: introduce clock and reset drivers
Date: Wed,  9 Dec 2026 07:19:57 -0600
Message-ID: <20261209132001.1163105-1-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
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

This series introduces a devicetree binding for a clock and reset
controller, along with a clock driver and an auxiliary reset driver,
to support the clock and reset components present within the Toshiba
TC9564 chip.

The Toshiba TC9564 is an SoC that attaches to a host system via PCIe.
It includes a PCIe switch with three downstream ports.  To one of
these ports an embedded PCIe endpoint is attached, and that implements
two PCI functions.  BAR 4 for both PCI functions provides access to
registers controlling blocks within the SoC, including the clock and
reset controllers supported by this series.

This version of the series addresses feedback received on version 5.

					-Alex

Version 5 is available here:
  https://lore.kernel.org/all/20261203200948.1595470-1-elder@riscstar.com/

Between version 5 and version 6:
  Devicetree binding
  - Dropped a sentence in the devicetree binding that talked about
    two clocks being critical
  - Added ">" to the description line in the binding so that lines
    are folded as desired.
  - Added Rob's Reviewed-by tag to the binding.
  
  Reset driver
  - The function that updates reset registers now reads back the value
    it writes, to ensure the write has arrived at its destination before
    the function returns.
  - The reset driver no longer provides a name in the driver structure,
    avoiding duplication in the name that's eventually assigned.
  
  Clock driver
  - Comments have been added in the clock driver to explain more about
    the fixed and gate clocks, and how their parents are determined.
  - We now call of_clk_get() on the devicetree-specified parent clock
    for the PLL, to be sure it's registered by the time we use it.
  - We now verify that the input clock runs at the assumed 25 MHz rate.
  - Only the gate clocks are included in the array of clk_hw pointers
    in the registered clk_onecell_data structure.  As a result, we can
    register the clock hardware provider using of_clk_hw_onecell_get()
    rather than a custom function.
  - The clk_hw pointers for PLL and the fixed clocks are now held in
    temporary (stack-based) variables.
  - Initialization loops now assign loop-local variables based on
    array indexing, rather than advancing pointers.
  - A memory leak if ida_alloc() fails has been fixed.
  - A function has been renamed tc9564_reset_auxdev_create(); its old
    name was too generic-sounding.
  - The shared data structure allocated when creating the reset
    auxiliary device is now allocated with devm_kzalloc_obj(), to
    avoid any possible use-after-free.
  - Arrangements to call the function that frees the unique ID allocated
    for the reset auxiliary device are now done earlier, to ensure the
    ID is not freed prematurely.
  
  DTS
  - No change here, but Sashiko noted that the fixed ranges property
    on the PCI function devicetree node, which will result in an
    invalid address translation.  This is addressed by a separate
    patch series currently out for review:
      https://lore.kernel.org/lkml/20261105212412.591931-1-elder@riscstar.com/

Version 4 is available here:
  https://lore.kernel.org/all/20261201160810.2422466-1-elder@riscstar.com/

Between version 4 and version 5:
  General
  - The reset driver is included before the clock driver in the series.
  - A few things have been reworded or renamed.

  Binding
  - Comments in the header file about the I2C and PCIE clocks being
    critical have been removed.  (These clocks are still registered
    with CLK_IS_CRITICAL flag.)
  - The I2C and PCIE resets no longer have publicly-defined reset IDs.

  Reset driver
  - Without public reset IDs, the I2C and PCIE resets will never be
    asserted, and the code that previously warned on any attempt to
    "get" them has been removed.
  - The reset driver Kconfig now selects AUXILIARY_BUS.
  - Philipp's Reviewed-by tag has been added.

  Clock driver
  - In the previous version, the clock controller driver erroneously
    added three separate clock hardware providers using a single
    device.  Instead, a single clock hardware provider is added
    using a clk_hw_onecell_data structure which now represents the
    PLL, fixed clocks, and gate clocks.
  - There is no longer any need to track the clk_hw_onecell_data
    structure that contains the clk_hw pointers for clocks after
    initialization.
  - The mapped memory address used for clock and reset control
    registers is used during initialization in the clock probe, but
    is not needed thereafter.
  - Because various pointers are only needed at initialization time,
    there is no longer any need for a per-instance structure to be
    allocated for a probed clock device.
  - Gate clocks no longer specify their fixed rate parent clock with
    an ID; they instead indicate the rate they need.  When a gate
    clock is initialized, the clk_hw pointer for the fixed clock
    having the desired rate (which will already have been registered)
    is looked up and used as the parent.
  - Each fixed rate clock is defined with a name and a divider value.
    IDs are no longer used for fixed clocks.
  - The probe function now iterates over fixed rate and gate clocks,
    calling functions that initialize individual clocks and return a
    clk_hw pointer.
  - The clock driver now uses __devm_auxiliary_device_create() to
    create the reset device, rather than duplicating code.
  - The clock driver Kconfig now selects AUXILIARY_BUS.
  - An unneeded include of <linux/reset-controller.h> has been removed
    from the clock controller driver.
  - A spinlock that was associated with resets in an earlier version of
    the code has been removed.

Please refer to version 4 for more information about prior versions
of this code.

Alex Elder (4):
  dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
  reset: toshiba: introduce a TC9564 reset driver
  clk: toshiba: introduce a TC9564 clock driver
  arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node

 .../bindings/clock/toshiba,tc9564-clock.yaml  |  72 ++++
 MAINTAINERS                                   |  17 +
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts  |  15 +
 drivers/clk/Kconfig                           |  10 +
 drivers/clk/Makefile                          |   1 +
 drivers/clk/clk-tc9564.c                      | 341 ++++++++++++++++++
 drivers/misc/Kconfig                          |   1 +
 drivers/reset/Kconfig                         |   8 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-tc9564.c                  | 165 +++++++++
 include/dt-bindings/clock/toshiba,tc9564.h    |  26 ++
 include/dt-bindings/reset/toshiba,tc9564.h    |  22 ++
 include/linux/soc/qcom/tc9563.h               |   9 +
 13 files changed, 688 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 drivers/clk/clk-tc9564.c
 create mode 100644 drivers/reset/reset-tc9564.c
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.53.0

