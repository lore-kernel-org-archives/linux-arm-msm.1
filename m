Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650444;
	b=uQUYOUJLbwG1cnyFO6m0p0p4c8uBA+YWcKIIAK9Hi7ooRnZlq3mrAQNDRq1KKuIr/lMr
	 XJaMiO58mfUj35A6fAGWXN/Ca7QAfgnKZNDVFfT5BsoAmw6mKJVT5YtEzgLNZ/0NNYwL9
	 Kgto7mK1q50KgvSQ4pHQD1Rhw1mzRq/W2pY5OsGiyY8zT/laqVXWw+lRTIBvL3+QbLyps
	 m2SJTKNGcfn8npTJ60IomDbrRvIe6qADtGG/Wqnv3slT+iz13zw5wI1V4j/3WU696cP+m
	 U+D0yr8IcW+54CX1oS6Xmk7sDO+WEbLukJBhGeK+/CJCKsRHs0sQjo+lJW2pps1BT1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
	b=H1Dj85vDlO45JJYYz9cJFZv+qKM35qW4uKsqo23/e0RTkvoCYLONTQBhUTsQFVbzliBD
	 6UzGyjxSuoVspRdfF32ukUzsYP8+I9JjCjx55quQmLEpOFhbGjoRrKECE2EVifPKkvnXo
	 aaBLwNfHsTU+BD5daQ0ICIGcnPivF3k5WcshodsOZr4KnVs93R+lRi7qswkSETgccHg1z
	 0JRU25BN8Lv+I9HaWQQN5C1LVfJ5Ld/849blYLEG/JwS7IxfpcHbLLziuVhaRvnGpLH8r
	 VKllm9te+VBrgmWFoDvc0+07LIst237JNCRdVVR4RPuLySVZl67hLQZOkO3JrxBSS5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb7t5Ijh;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B36606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B36606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb7t5Ijh
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ad5f20016so2012028eaf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650443; x=1797255243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
        b=Lb7t5IjhBl6+rxCts3/6G9Qx+tBXV7oJQIYO6gpVLfQGJeO36MPfuKWwwn6g2Or7A6
         245MgRThFqvvWZyTCeDl3AgfSIW71elPzRZfDgSmyp7hL4AnJm2O02l/hzkSVsWVLw9Z
         fRXYG/Hx8tuvWhQdxGfEPmpsqwboIax00KliWMYhiF3ONNsG1pCMhxW9Rei4V030oc7y
         HB0opGklO3KW9mzpEPa2fmOvpX+ThYkTecmqZcD993CExVT7zH+cEsdxRJHB+zjC84yN
         opp9cQwRFd3KniRwb7ls0hM604wqipf8FG0b/tDhPEXUUTXN+t9V1r8cmIoPeFNuQ+MP
         fcag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650443; x=1797255243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
        b=tHP3hP4e52cJgmTTKY3XkmIR/hNZeE7g/kFdvURK8c6AcC7nNktKGgKGMpiKPPqu2n
         AKRJoQuzDvmWFMf3dhAJLijfHbFY48m8OMcAoLJtFatXvpzJzJCeroScToX/29GTDrnR
         fuD3JCLj6ppFs8zspn18wUXW8hYWKzgODtxv6U0wtEdSN2hpEQoTk/7mYa9mBX48OdNY
         ybe/n427TRIr8M5W7ezsKHltGeW6PFATXRJNuWSBuwiDgb87BBe81PHBG42bUvdQF7wQ
         9ZYMhnl2e82UQq2CGk2RCfummoY0kfJCTwtQgVv4Yk0oMkxQOKstXDDDsfctUWi0mnu4
         LrBw==
X-Forwarded-Encrypted: i=1; AL+hErEXCv5n+I6uD1GZtF/5hvzVesKdFC9OosBnZ96egzWxg1LUaZFgPoxD0xC7KfcG8Mi0FmlVqjzfIURDyp2Z@vger.kernel.org
X-Gm-Message-State: APuU4Z++I83hFMXxuorUBfqJfL5tGbM9xvL3KtXUGev1NzOdIH7bKzYB
	NX029L/GACLoFDR40o7/dlvRC1xyWH1nGLjdL37q8tmv4K+9SS3PEVtR
X-Gm-Gg: AZFdTZd4DuVdWlVzwTg9/ICS5vcyN6Wr3GlsBTtMiLfXo69i5J4nB01j7NwexR/aRoI
	EoNAOJoLxSXOjgOhJIXvzSfUAEAJZbX9C/tTfcaiEjnFtASzsB2naJDSX4wcyUIk2Njn3p7OvcY
	YC2DpNiXqNiu+Dx5FZAOBOO5v8nCnTr4E9oAf5R+XVky+Yrlt747ODkfPijQMT+n7PGe4rvMgmD
	GyleOzF9HFrMWSknEgRknVo4Ti1jO4PuTr6qZuQtVbQfe3iL1owWAnJNk2pyTiCRM5PTlyf1FsH
	AnQfir9BiZG32v/1EGj9YNTeLKxrXWqlel1GS2sl7dfL0lwOnDDP4hfnI9VF2wSIK4dn7VvVx8x
	CyjyZBMT50BxpMniPkQ+ruB5QApswA3Ce8B6V7Up8Hk74CkkN7rYXn3rTc68haTg2egZvkz8woo
	gUfHBtpq+yC8UySnEj6PR0u/R1wtmfAGkt86y1iOG1dFUP8j5h5Bwa166ZqDE4JpzQTzegg2sdZ
	pmdNTK+uX4vgvWzY7XuGHsErOWEGqI40OFJq4vInJ3t9XxpICOLBwMEnKqbDYRXg6+1lLYOhvN7
	TKCVXTGl8pm5B6Wq0kEQzEN1LZP8dNghd2+IYonrWHmi0KWy
X-Received: by 2002:a05:6820:c7d0:b0:71b:e476:fcef with SMTP id 006d021491bc7-71bf208b252mr6090403eaf.47.1796650443206;
        Mon, 07 Dec 2026 05:34:03 -0800 (PST)
Received: from jeffmr (63-152-9-78.cdrr.qwest.net. [63.152.9.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm9534828eaf.1.2026.12.07.05.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:34:01 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
Date: Mon,  7 Dec 2026 07:33:39 -0600
Message-ID: <20261207133341.6866-1-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This adds a device tree for the HP OmniBook X 16-cp1 (board 8F46), a 16"
laptop with the 12-core Snapdragon X2 Elite (Mahua).

Tested with Ubuntu's 7.3-based linux-qcom-x1e
kernel. Everything listed in patch 2 works there, including suspend
(s2idle).

Notes:
- DisplayPort at HBR2 needs "phy: qualcomm: qmp-combo: update DP PHY PLL
  programming on Glymur" v6 [1] (tested with v5). Without it the stream
  runs at half rate and the monitor shows no picture. With it, about 1 in
  4 plug-ins still gives no picture; replugging fixes it.
- The GPU is enabled as in mahua.dtsi. Tested with the msm driver
  patch from "drm/msm: Mahua GPU support" [2].
- Audio needs a topology and UCM config for the "HP-OmniBook-X16" model,
  which are not upstream yet. The headphone jack (SDCA) is not described.

This series was written with the help of an AI coding assistant
(Claude): the device tree started from glymur-hp-elitebook-x-g2q.dts and
the laptop's ACPI tables. I went through the regulators against the
ACPI power votes for v3. I reviewed it and tested it on the laptop.

Earlier bring-up report: [3]

Changes in v7:
- Add the edp0_hot pinctrl state for the eDP HPD pin (gpio119) to
  &mdss_dp3, as on the other Glymur/Mahua laptops. The firmware already
  muxes the pin this way, so this only stops relying on it (reported by
  Sashiko)
- Keep dr_mode = "host" on &usb_2. Tested without it: the role switch
  comes up in device mode and nothing plugged into the USB-A port is
  enumerated (Konrad)
- Link to v6: https://lore.kernel.org/r/20261203192550.1426401-1-jeff.roach0@gmail.com

Changes in v6:
- Drop the data-lanes override and the mode-switch/orientation-switch
  deletes from usb_2_qmpphy, plain status = "okay" is enough. Tested:
  USB-A still runs at 5 Gbps, also after replug and suspend (Konrad)
- Keep dr_mode = "host" on &usb_2, nothing sets a USB role on the USB-A
  port (not tested without it)
- Rebase on current qcom for-next
- Link to v5: https://lore.kernel.org/r/20261114020509.632311-1-jeff.roach0@gmail.com

Changes in v5:
- Drop the &gpu and &gmu "disabled" overrides, mahua.dtsi now describes
  the Mahua GPU (reported by Sashiko)
- Drop refgen-supply from usb_2_qmpphy and use the common l4f1. The ACPI
  tables vote both l1c1 and l4f1 for this port, so they don't decide it
  (reported by Sashiko)
- Drop the stale regulator sentence from the commit message
- Link to v4: https://lore.kernel.org/r/20261110202445.14100-1-jeff.roach0@gmail.com

Changes in v4:
- Rebase on qcom for-next: drop the PMIC includes, &apps_rsc, &tcsr,
  the SMB2370 repeaters and the phy supplies that mahua.dtsi and
  glymur-cob.dtsi now provide, and use the new regulator labels
- vreg_l2f0 is now 944 mV from the common file (was 936 mV); tested
- Keep refgen-supply = <&vreg_l1c1> on usb_2_qmpphy, which matches the
  ACPI power votes on this laptop
- Move the pcie4 endpoint under &pcie4_port0, since glymur.dtsi no
  longer has pcie4_port0_ep
- Link to v3: https://lore.kernel.org/r/20261028191800.27829-1-jeff.roach0@gmail.com

Changes in v3:
- Set vreg_l1f_e1 to 904 mV (was 880 mV, copied from the EliteBook) to
  match the ACPI power votes on this laptop, rename it to
  vreg_l1f_e1_0p9 (Konrad)
- Add Acked-by to patch 1 (Krzysztof)
- Link to v2: https://lore.kernel.org/r/20261026154001.9323-1-jeff.roach0@gmail.com

Changes in v2:
- Add static data-lanes to usb_2_qmpphy so the PHY uses USB3-only mode
  (reported by Sashiko)
- Drop the Assisted-by tag, describe the tool use in the changelog
  instead (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20261024044650.9936-1-jeff.roach0@gmail.com

[1] https://lore.kernel.org/all/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20260925-mahua-gpu-v1-0-0fa0bfd8d315@oss.qualcomm.com/
[3] https://lore.kernel.org/all/CAAnD8Rb4ZZrHFWMJayabioB_8bOHh1mqZ5LCXZz0jTNGMA7UZQ@mail.gmail.com/

Jeff Roach (2):
  dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
  arm64: dts: qcom: Add HP OmniBook X 16-cp1

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/mahua-hp-omnibook-x16.dts   | 638 ++++++++++++++++++
 3 files changed, 640 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-x16.dts


base-commit: 1efdc78dced92081a648d823589ae975558deadd
-- 
2.55.0

