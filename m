Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346787;
	b=Eqcdiq2l8l7H9zPy1ehJ+RuUar5KpdAiv2lSL76iFoPcXD3nyAJAuIcVK9x1h8YqpUrH
	 3yXWMwgxkrAU26qSiLnrH1TX3aVT3faSkiap09efXVNX/LISxa7A447iKkyctXdjfJkhp
	 P2lvueEv8LDiqFOvvRIXE/ysDaG3CXlab51cWtOFQJUyW0Fej+zpQ+TCmy+alSph3vE2+
	 4a7EgH9uG4R9JPx0/gQ79QvIUPH+Btko84pijiKH7wEk6/KKMmzeRBlWrva+nzslcGCMP
	 F6O1lmXvrAj3hVRfZn+Ij8fAMzeBeLGmzNJJ+DlTCfKBu5stK3jPNDQMXqLx71ek7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OA1/TAquogXyjrHg61bl+CkE2qaQ+vgizEo7yZE/TwE=;
	b=gGwUGtIsZFeokJhKTualc7W/0+tU/IuShF4Ff0dErY2tf2s+QESwdAdZPgg0CDe+aUYz
	 HSdJeZDf137mi3QF6Y0+54jru1Gq86bTi2qSFjIXseIKXWXbYzspxCUox9LrpMyqbqKLn
	 i8OFHY8bowEm6LHJFpNy+neqi25xYffuIpuiWqy88S1v5PYSgSbwFq7LEDHm9RkXTTUui
	 Y6OYHoeVr1TKU0EEg070LTP7+mljD/bYw2CO48OjwjaUIwYTbbtJEjBe+MhHL0QPCs7MT
	 +cEUQaSYDeuHneZKmXTyarNFbI6JGbOc6HkkACoeCwPIr6B2p2YlEnWP+wpwhUUIEwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R1a6/W/i";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78594606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78594606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1a6/W/i
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2117414f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346786; x=1798951586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OA1/TAquogXyjrHg61bl+CkE2qaQ+vgizEo7yZE/TwE=;
        b=R1a6/W/iOWZe6qKX7qxxwMh9So1xtlCy3s/KuZ6/Erkn1/8zJMOZuOAK7wqgc93r/h
         iV/ZdNI1z9AGS81mHu6NDHdGdR+gyvBEnTHMKMzGTEukJQS84Dx0JRQ25vWNEqMe8juV
         KTfDaftnPiL6Ti6r9B5L8d+VfCHCcW5qSVIXR6iRN/rYN2rvlIKPTNW9DmoZffkUBai8
         qVPv6w9jl7FZkciYrkZZpAZWaPbN4eTVc1e1C6CcGW1S1m/WG5Rf1g298mty5ysasz95
         Io9r0MnAFfpw7CCypjgVPdHkiDFnYEbDjNBni86T1w5d7LHfZcn1eWrZI9EmMa6m+koG
         4oSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346786; x=1798951586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA1/TAquogXyjrHg61bl+CkE2qaQ+vgizEo7yZE/TwE=;
        b=kyYEROq56gkWveshQ8OeQP84R/52yMzuYuRF6bJ7/0nhcALiTenROVrdKfG5IZBobR
         6tbuBqueVz+OgrrvDbmTac3W8IrCW5UopQZPeynlLs91810IAZSLIYmqVfRsdAM3nDJA
         A2m9Gbd4Fc0/jIvDb9G2n/1UH8LtQWAw+Vzg0YZpBN+dFZ8E9HxBRd7VQRHD3Q5dlGLC
         uyK61o3MxhTC9/zVfbIveTNlL7DmDi5bFNcCvCnZvQVBYT4nGotP8ZNGzZ3i6ZgohKkz
         Xgi//+veaNUoDqML9MvqJQQf3QodeVAw6WmyGH4gOvbY1WEhVej1S4TqFXjLbocZER/3
         +F7w==
X-Gm-Message-State: AB4q+uFpTnyrmvTzY0shE/GP9ovwEhh01FPy867BI+OqJwbsPn42ujW0
	6Bu0CT0SCnpiQRa8EetWtxh1NssZLa/lSbnB74MEKabRfWrurhkacjrIeRdvJgYE
X-Gm-Gg: AZFdTZdnGBW3ldSpD+UO252WeLBU3OCmF74N9VrwmLXNFWGJkMnZivGqf5itbyCjSUq
	0ZhaW90Z+dl3ehhhsJbg24ddEvbypXc1CEYFGnBH1mx2TfZ4m4sIyhfHcOYh0hUKmCxWEGYgFAE
	6qzKZ8px3+BlU7bCtn3Qj32LeF1iLcl+u5BWyUsR5adpnBJO5htysi9oJ1rTXKsw86X3EDtp1t8
	R3gwE8bwkPGKYH72FxpiOuoVmtyK1LIcla4lfhBlQRymcKwrObrF07ROrTJhPTfWRMcSnqadcK8
	5H9cz2EJZpcFgoCVeYP2oI1iDmjPWK2b1b9nKrqS+YTXK9VkhQhd7BgSuBj4zDmz7ra1QdShYxD
	392XniMESz8HqBUNEIxtfaH7ovYi8s5p0//DXwB8kkFdXAyeR8BVuGaKeNO6je1MWKCirO54djD
	2c4i4dZjdIkgFL1/TCLUuTBbqFLAT4EIU6pumI/k2v7oJwyBSbe4BHTtpfi+fEJOHvEXCAuMsO8
	GWn8i4piK6E1kVu4BxB/EfQ2PTVOBBBe5Cf5HK+l1wmhx0D1ngA8E+WOzavZdK/dFOg2xdTsV97
	wupgR12iEK7Tr4WZdB8bYC95nrAcXg6xeS3wuuasVKfI3aMbGpaqdjq0JxbOVQcPMiLOkCUZP2f
	+P0vVoYBdULfSzCKnmys4Tip+fLwJqaDp+R7pDqRlp4Ro
X-Received: by 2002:a05:6000:2b93:b0:4f1:62d3:5d11 with SMTP id ffacd0b85a97d-4f162d37d20mr3036354f8f.50.1798346785663;
        Sat, 26 Dec 2026 20:46:25 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:25 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v9 0/7] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Sun, 27 Dec 2026 05:46:16 +0100
Message-Id: <20261227044623.20952-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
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

This series adds initial mainline device tree and driver support for the
Qualcomm SM8250-based LG V60 ThinQ 5G (timelm / LM-V600) smartphone.

Hardware features supported in this stage:
- Base board devicetree (sm8250-lg-timelm.dts)
- PM8150, PM8150B, PM8150L, and PM8009 PMICs and regulators
- UFS 3.0 storage and MicroSD card slot
- GPIO keys (Volume Down, Assistant) and PON keys (Power, Volume Up)
- Simple framebuffer (continuous splash handed off from bootloader)
- Adreno 650 GPU with GMU and zap shader
- LG SW43103 1080x2460 DSI command mode AMOLED panel with DSC
- LG SW42902 I2C touchscreen controller
- PM8150B USB Type-C controller in dual-role mode with USB-PD and
  orientation switch
- QCA6390 Bluetooth HCI controller on UART6

Changes in v9:
- arm64: dts: qcom: sm8250 (new patch 6/7):
  - Move usb-role-switch into sm8250.dtsi (&usb_1_dwc3) per Konrad
    Dybcio's review, matching newer Qualcomm SoC dtsi files.
- Base board DTS (per Konrad Dybcio's v8 review and downstream audit):
  - Switch framebuffer to memory-region referencing cont_splash_mem,
    drop the unit address, and drop unused #address-cells/#size-cells/
    ranges from /chosen.
  - Reorder pinctrl-n ahead of pinctrl-names file-wide.
  - Keep a blank line before status and place status as the last
    property in every node file-wide.
  - Sort &tlmm pin state nodes by pin index (gpio20, gpio21, gpio39,
    gpio77, sdc2_*).
  - Drop &usb_1_dwc3 override (dr_mode = "otg" is the default and
    usb-role-switch is now inherited from sm8250.dtsi).
  - Fix gpio-reserved-ranges from <40 4>, <52 4> to <28 4>, <40 4> to
    match the board's TrustZone-locked GPIOs (downstream
    lge,access-denied-gpios = <1128..1131 1140..1143>, QUPv3 SE0 and
    SE14; the downstream DTS does not name the attached peripherals).
  - Drop bias-pull-up on wlan_en_state. The pinctrl state is applied
    before the PMU driver requests WLAN_EN as GPIOD_OUT_LOW, so the
    pull-up asserted the active-high enable before the QCA6390 supplies
    were on.
- drm/panel (lg,sw43103):
  - Serialize the panel lifecycle and the backlight DCS transfers with a
    mutex, so a sysfs brightness write cannot reach a powered-down or
    detaching DSI link, and sw43103_disable() cannot interleave with a
    brightness update.
  - Stop writing MIPI_DCS_WRITE_CONTROL_DISPLAY on every brightness
    change. The init sequence already programs the default color mode in
    that register, and the write cleared bit 7 of it.
  - Never fail ->unprepare() on a regulator error. drm_panel_unprepare()
    keeps panel->prepared set when the callback fails, which would turn
    every later prepare into a no-op; retry the disable once instead.
  - Request reset-gpios as GPIOD_OUT_HIGH. The line is GPIO_ACTIVE_LOW,
    so this holds the panel in reset until prepare() runs, matching what
    ->unprepare() enforces.
  - Add the missing GPIOLIB dependency to Kconfig.

Changes in v8:
- drm/panel (lg,sw43103):
  - Return 0 from ->disable(). drm_panel_disable() only clears
    panel->enabled when the callback succeeds, so a single transient DSI
    error could leave the panel marked enabled and turn every later
    drm_panel_enable() into a no-op.
  - Populate the DSC configuration before publishing the panel with
    drm_panel_add(), so a host that resolves the bridge without going
    through mipi_dsi_attach() cannot run sw43103_program() with a NULL
    dsi->dsc.
- Input (lg,sw42902):
  - Do not keep the i2c transfer count in a variable named 'error'.
    Use 'ret' for the count, return -EIO explicitly on a short transfer,
    and end on an explicit return 0.
- Base board DTS:
  - Describe the display clocks and the MDSS power domain for the
    simple-framebuffer node. Without them clk_disable_unused() gates the
    bootloader-programmed display clocks and the splash freezes once the
    unused clock cleanup runs.

Changes in v7:
- Rebase onto v7.4-rc6.
- Pick up Reviewed-by tags from Rob Herring on the two new bindings.
- Base board DTS, per Konrad Dybcio's review:
  - Type-C: use dual-role for both power and data, enable the PM8150B VBUS
    regulator, and switch the DWC3 controller to OTG with role switching so
    source mode is actually usable.
  - Touchscreen: move pinctrl-0 ahead of pinctrl-names, keep status last.
  - QCA6390 PMU: match the property order used by glymur-crd.dtsi.
  - Bluetooth and WLAN enable pinctrl states: drop output-low, the PMU
    driver drives those lines itself.

Changes in v6:
- Series structure & DTS:
  - Squash all board DTS additions (base board, panel, touchscreen,
    USB Type-C, Bluetooth) into a single commit per review feedback.
  - Reorder series so DT bindings and drivers precede the board DTS.
  - Sort root and &tlmm child nodes alphabetically in sm8250-lg-timelm.dts.
- Board binding (Documentation/devicetree/bindings/arm/qcom.yaml):
  - Collect Acked-by from Krzysztof Kozlowski.
- MAINTAINERS:
  - Drop the individual board entry for LG V60 ThinQ 5G (timelm).
  - Rename the touchscreen entry to LG SW42902 TOUCHSCREEN DRIVER and
    order entries alphabetically.
- Panel binding & driver (lg,sw43103):
  - Drop redundant literal block indicator '|' from description in
    lg,sw43103.yaml.
  - Clarify vendor as LG only: drop boe,sw43103 compatible and "LG / BOE"
    wording across binding, driver, and Kconfig.
- Touchscreen binding & driver (lg,sw42902):
  - Rename schema title, description, Kconfig text, input device name,
    and MODULE_DESCRIPTION from Silicon Works SW42902 to LG SW42902 for
    vendor consistency.
  - Drop redundant literal block indicator '|' from description in
    lg,sw42902.yaml.

Link: https://lore.kernel.org/r/20261215042726.73674-1-rofikcoga@gmail.com

Abdur Rofik (7):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: sm8250: add usb-role-switch to usb_1_dwc3
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 849 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |   1 +
 drivers/gpu/drm/panel/Kconfig                 |  14 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 636 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 366 ++++++++
 13 files changed, 2035 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

