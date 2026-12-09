Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825925;
	b=2zFjR8xVaFeBgx/Azu9lANoCUBpMrrPZieIXkNf+zblPLQ4hBO2vBnVWA6j4Lmb/77FJ
	 U98vwqcC4ff7SREWMFb1k2AM7v8xj3uXQtuJjs3F0oCVqTb+VQQ6FufSA1tZWrLJZrFoo
	 TOBViZ6RshpsBeeB9ObBznT7ol69l4P49o6IrlLNvV8xoJbif33YiI6u+9MGbBEs6aYaB
	 mHC/wt0ME12aGfSlF6R2xCxdB1qbtpQ+pYJLWoeY8SDALZouYtg5huyS9hyDfC+yVnbGN
	 Xg5ktrrMl9QdOP9haib1LvQhDBQGlOFfqd0Q6EaJds5JtgJq0TUGSUtsOt1jERdj2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LItThEHdklS0z1w6n+s1ylXTpQoQWa5P43vOY6Jme78=;
	b=AELeid5k5xtJQcRyovyOrqCY9KZA3Sq31cWwB0sZWbaU6YyjvWWUuBBwWR/KxyITpLqX
	 RgJ8Fqip9DzmlYhzb2Gg1OBXjW5JWqchLEewtuIobM5c4WemhEVmOfRDhLARCXTopwYEh
	 qnjXQ1+upTA+GvtELj6KIdzMTlv3NUarcFvdEgHNc//PtMcenZM8PObp06ZGmzIOgRDSa
	 YpA6nV02Jxnx2fqS6b5FDUI+n/jjsjIqnHkVUm4y4HM5HTrPfziBampa3ZsIaiYtS1QeM
	 e3ttWGRTuUmIt5hox+jQbWVbA9jQwkzB6Cpg4vNeX0ZHgLzwR1flB4uGLys2rEtxMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=CnpVv2hS;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAC7606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=CnpVv2hS
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48ed188ee81so517132fac.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825923; x=1797430723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LItThEHdklS0z1w6n+s1ylXTpQoQWa5P43vOY6Jme78=;
        b=CnpVv2hSJ40MI0UoJQiPoUFlCkDNajZdqLC8RwzNn/BA9CJl8R3HVmm/nQGmaXbS0D
         qGrYXsZZ77bf8Bdr2jc5Z1D2V5t1ZWXlvKFZ5zMdd7vvU43VBuI5C5yaCTcUmnU0H/CO
         Nmi/m5ClktFLSRQhdRJ1vbkaYVNgn6kVuys9HFbp8ZZ27a9MM1XKEyIYKT8fEiOnf8jl
         La95tt9L0AMvAUU6dKAp41JSIKRQ0uNrZc2n40meyEHhdEx3wGorpjtBbTjHBCUfEsI9
         vf6bQfV3SjyKI48vLr7/09wyTxPxEhIrhxUkcdtlQcCxvpBRU+sgA+6RYvMve8fxlm0z
         FhhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825923; x=1797430723;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LItThEHdklS0z1w6n+s1ylXTpQoQWa5P43vOY6Jme78=;
        b=hseuWrFUdySy97MYcwN5MO6rsTgyuzR/HBRX1nLIM5m2oPDgcPLJEfh0v/feosxmc9
         34wFKhwndgxDTm2ySDDZbROVh7Kj05DfnlIatWa41oDbzsEbrFT3JbGj7vsDDDzxw2qn
         Vs8oCjOhf2aYeuNS+YkzuuE6hjJmWoR9DKdtnLeOTlK06OQPzfMCsluUql/7jAQQxvNj
         PmTMNtugKA1H2bmec+fc4A0XuoHxZ4cyz0RzA/tZQnasPeO1CavmxP8SNpn1eKmUIZYQ
         14BxKv3U6oyjWw52r2Ust6ps7J1bvHxpj3DmLMKAR6TB2zUBU2LpYkW9CNnh3FQwYckt
         LgNA==
X-Forwarded-Encrypted: i=1; AL+hErH+v4htBaD2vTpQqYVuhfpWu5nSZTdv0WKFwdvSwoexDgWRJx4pj3D6SH0la+q4BCZPSeYFfFY89fJpgpx3@vger.kernel.org
X-Gm-Message-State: AB4q+uF5k9a8hPwGT2LD2epT72/SQKZxK1JwkAFB0CT1tZt/g4hbyo9g
	uoT4msieJmaufQplUJTi4MORvuZfKHeE330fzSzBpok79fmzkkJVBypETx5bad8nHkrDp2N3yKD
	qhDhDjRc=
X-Gm-Gg: AZFdTZe6D+lqlIJzYl0KHadUfi4Jq6ratOhh6H1JbrfJ2VdWYjpubcFJuv8fWj2ZTcN
	wthF4Mo00LfjdWZx9X1rcekzqA4V9Yz0oYV2YOiYyNen89DndHuA5rFMMDBC3ePcG3QoqNT1keB
	JQdL35DTlNlywxFlDaMUMDkDGkE5vom4jTr6m4srZpAsGDhW3KLDhd9pDVwo/ChSsu5HqtUrlNE
	nIFUjoWHqAJtFYogJ+vCzKQCtF561iSpuwVOVmEpVChTEfrDkJ4uTCCfCrRuLjRXCBDsZZatdCE
	vWOvmcmwQ8ZqCdjP35Ut86j3BK62Hb0MJcYL2wqLBVRzFYq9o16uahycRj0N36JO48nMmF7yBGd
	A9YP98Rbn1jXT767042CJMn52ybYWW3uduvnvw8VrZLc00Gjz2SNq9KwaCze2XwEkAEB4WZa4eq
	xISTATy499YNcZYxHk54NUXP4ugQuGfm48ZPRj7os7jrkMUVSgfCznYFyOs9JxtCz7tezJ5FHZm
	MX6aWlCtwt4ZSjbwIbzsw2r6jKGJI0eHg+Nv+uulPD4OohFu6h3HuyhjxG5Ucy9/+o66lC1GfMJ
	zXcUkGLm+Va458rPqM+PlRF6Y8hUM5fDtWCicZTizIPNFkZEpYKyTc8ZNQ==
X-Received: by 2002:a05:6870:142b:b0:4a8:5c86:20bd with SMTP id 586e51a60fabf-4f5132be23emr2039751fac.14.1796825923356;
        Wed, 09 Dec 2026 06:18:43 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2039032fac.12.2026.12.09.06.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:18:42 -0800 (PST)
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
Subject: [PATCH v7 0/4] clk: tc9564: introduce clock and reset drivers
Date: Wed,  9 Dec 2026 08:18:33 -0600
Message-ID: <20261209141839.1235590-1-elder@riscstar.com>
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

This version of the series addresses two issues pointed out by Sashiko.

					-Alex

Version 6 is available here:
  https://lore.kernel.org/all/20261209132001.1163105-1-elder@riscstar.com/

Between version 5 and version 6:
  - No longer leak clock reference if crystal rate is wrong.
  - Now pass the ID to the "devm" cleanup routine rather than an
    uninitialized pointer in the clock driver.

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
 drivers/clk/clk-tc9564.c                      | 343 ++++++++++++++++++
 drivers/misc/Kconfig                          |   1 +
 drivers/reset/Kconfig                         |   8 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-tc9564.c                  | 165 +++++++++
 include/dt-bindings/clock/toshiba,tc9564.h    |  26 ++
 include/dt-bindings/reset/toshiba,tc9564.h    |  22 ++
 include/linux/soc/qcom/tc9563.h               |   9 +
 13 files changed, 690 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 drivers/clk/clk-tc9564.c
 create mode 100644 drivers/reset/reset-tc9564.c
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.53.0

