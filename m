Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308851;
	b=uNqazh6V7VjRnXhCZu3IllfYnTjLhZZhgF9Pofkwn1HeDaQAHXM+JUGUcAGEWXtccEVy
	 oGJzVicNVKuoniJQ2Ur2seJ7vH66LTLjxAQSoi58Q3U9lull0MrNB267ERBhHS3bumrq5
	 ASF1AaOIp0Qc1h4FGIpcVMcfUC3E8/ZRghwyciMM/RfwrlOI/v3xUytkxQh+TlhTHW8xz
	 4pgnPS8oGySuxLOqiT8FWByk6kqLxu2X1usAG7dKi43uLrLQ+XelsapON6ISK+hUJq04M
	 rAJFWJx9IVbc1Niy1HOV9CM+6EqKCXZmjsUrCWnvkPNrjPfcqFWhg0yJ0coxjHPO/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
	b=gb7tsAL+SqJJnZFvGAAejkX65rUUbZuWENIQ6uS5U6Gil4gYgvu4Lz5r3Jam0V1mRBcO
	 iFktxS1jWOWh5n/O3W4RaqxOVgCXBvBFr4gkQ6QhUhbTdWbcUMfukq07ogwp/Ogt7F+YU
	 1gLE/zo3XnOLSW62oGnHi331pD018hY40CUsw/7W9sAw05iVPuG5I8JcMxGPKTjHWjvXS
	 ysmt6txa31mVAoEg5hnEpncmuO87hyQjAdF4lvajA70X1bdXjzGb1iW+fXYoSPuUm5y8B
	 dxRxT/S9qgqjinatBfRh4Iopki8x6IowEhbapM9wfu9ZYZMPJ/5Jx7r3V18L9evMRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oK/u/1YD";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2F8606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2F8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK/u/1YD
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso150179f8f.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308850; x=1797913650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
        b=oK/u/1YDWgvQG4wXRIsCcJoLsF5TJ5iax8RPE7HEs5ra0Yjykf64ss4CQBGFOdI5hP
         CijMw+wGRkqlbHceN/MecWmxdVnQ05+BJMJyEF+e7x26UQke+jOhS8efDwf6l76bsIFd
         3Sz58cYPrRgFu+a04si5Qwx9aHyjAF5FebBHxxQoJNlACu4y+5pVemRtlkYnZSKOQE6u
         nRiIfLowM+/RAaBhK67LJcQvEPbeItwureYy3CZry/KgTyix4mTOsBUbU7uANRQWU6SV
         /M/CXsO6vCS9aVSPUhOOXMGMyQkgyZni9ZFPDOP5eFjG8Za/0kVij7OOC4RbrafPkv+c
         Tbmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308850; x=1797913650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
        b=kyFZ46aR1KYmgoAJyvfBYrwAZyA2NHMdsAgikgYpE5WKtT4S0sKH9HWwTnFNx/uuq9
         Z7mpPW7RO2rPpYqiLYmENnVC7yt9HwAcDmDSlFVeOoTR9k/4xj+kGNi97yQs8QgVKO7f
         jIRh19b8rpDLJtkeFHC75I28WiYmwdf8WAY6pHj9j/X1ftsFS+1a1fKjiK6a0seOi6GX
         FLOMyBXnWbVSG3stVpac1PohlJ2gjsZKlgumB5lB/yu+4VwN2T+X0NxeFTYTs5wNwjz3
         hG6UB62nx783DL56wAFWg4Juw0fNyWtiVRjP1n5TDtlBAoWAXooxCmk/fAmfuFZ6iKeD
         XDMg==
X-Gm-Message-State: AB4q+uFn8oef6TmXSXKQC/6NpJkG6lWe6beKtpQCEBJwxDoSfh9GqCFd
	hg5LkvKinXgd+ufibqNbr3nYxhBp3GhJ4hUo9XwdAPvil3HhjOockhdvuZMaW5VlvY4=
X-Gm-Gg: AZFdTZdgGPrJVBUa76eErj0OTfmDvHq9anSc1ahRwKlE+ahzU12d0pXhH4lyYPoXNC+
	QhgfFKzs2RZYqQOyy79Y7BwynEeha3QahWmgVNZjb7LEV4mA3WxOBDZXc88hruhN+IxLER7ZJTI
	fnkDVAlcVz1xUbJQxrcylzeQFlTVSPZN75SmBj1OmGfSObkh0mwDH/5KgP4ces26FlXweVE9ksm
	PRWM9tWayIAbBOZ8QPuxX8yBNbwtRPTqm1CVWDJe17YZ3mtCvI7POT+iVnMnOnQ9cFYn9wZN2Sb
	njm15QB98bTPRLlWOsZPgttv8XLQ6ImJ9ozDSH+t6E1S6jXtbOzwwiZdNRqwWqr0R+DJX1euK1w
	09eD5gcr8X7w3E/8kCUWFRxTdWh4F3NNyVsn/mr2X3k6Wuz/b5PBMtLzwrshjN7SRDEyVg8U9pF
	WS6N5rdt7eg3qRRowrh75FZ2kYuCqyjGoIRTm6boLlLojwhkfhRzx7bGazn0GEME2x47LUaxilS
	v1slfZbJcnLuyC/cbJHGS4iLEaMb93aEX26ZG2vhjpgwn21IMsZLwEh128G3jdNxHAeUfOIG+FQ
	wR9M7ZUBwsTARBDTj6Od12EEP5U3OTgH0F4WWiOZWAwowLSoe2/Fxw4r5+3mCSbM8kuRAKBY3+r
	X2k/68lkgtvBXYbgcHs/lB9my
X-Received: by 2002:a05:6000:420c:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4e923634116mr1203378f8f.11.1797308849677;
        Mon, 14 Dec 2026 20:27:29 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:28 -0800 (PST)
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
Subject: [PATCH v8 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Tue, 15 Dec 2026 05:27:20 +0100
Message-Id: <20261215042726.73674-1-rofikcoga@gmail.com>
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

Link: https://lore.kernel.org/r/20261212033807.32422-1-rofikcoga@gmail.com

Abdur Rofik (6):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 844 ++++++++++++++++++
 drivers/gpu/drm/panel/Kconfig                 |  13 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 596 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 366 ++++++++
 12 files changed, 1988 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

