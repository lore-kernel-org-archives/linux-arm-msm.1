Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457964;
	b=N7Xlitqo4vLp/o7kBKH6AZYbiP1h+Ot4LDpE3XQJBMRjsMbWicmkYMBygeb38mlM6FQd
	 /Wr4IHZVWvsFyzzYpKm9AgPmnP3KfzPthdE0goC9ncPFX1rvUi2+SKBumlN6TN5h/hoQV
	 i8DrgunLSUMX+wa3Q0dHlh0KBQb1D7LvhUo3JAG0lZ7rrEQD9GtpUuDll9XEE4A8uCrWv
	 DY1UiWwcAtW+jCzroDSPcTRNugs7pVfyGwhvcNVvG9anya3aMY82AgjxpAlbtm7JYsyLo
	 80XKaZQ5g1T43OZwwRqMl4LfpoVtROF8GwDStMoKIgUiM6KUWe3RtFvT6WBdiRMnLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
	b=iUs8PAM4t6x/qjCZB9EieJ/CQAlHOMhvaU+U4/JXJQEHJ8Zn7quxMZano0iLGkmwgbm0
	 u44C9d7DDoz9ITSTZ+SZxR90Ih9oNB6Lm7kKC+cDrPUlFG9W+Sb74kPqvA4BMcuoLbK9z
	 ie7krgEV/GEQqo4eJ/Z2FrS8HkSABSoSZ56IPXcqMZBR/CH6aFnjyKa5MIacl4nrI8H5q
	 poukvryVpbz4DDkm6SmedSzrJJfq5URXkRHAC/m+G9TqA9XcpJ0GtCGZbL0gZzNZqhoLM
	 jHHmpo5kCgQBN2bMpCJknAUkHM7FSGhkDMiwdPx3saMM0Oil1UI2U79TxzLGtFZ4qDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E8D606A32A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E8D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4f5bf835dso753645ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457963; x=1798062763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=ZqV1rtKikBt19Gr1qy/65IowjFbdS2uPU0JtqIOBsMI/wqgcou9PIGnXOwwyy2naQk
         st1lXW7U1GKlhhCr6F3g6T3vbzSUWl9sCQa3FVNZcsxwNE10yiPBXrn0y1Y98XgAIoxF
         hvWblBmXWXBIdma+KMNtNVgYB3dPa4MYSYB65gL1zS7wfT1bzOF7TF17tl0f+Fuk2LlX
         Gbd1M+M4DyQ6Rm94GErUUKbwhwB74gGnGU68r+kZ/hOX+EfdEZa6DLaia/hpGYYdZH8q
         ystP1Qs6GvKVFJa33W76cK2gxF12jx6Gli+ghgZ9pDtppcE7MexJus5tV8DHOKMTTHms
         BBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457963; x=1798062763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=2o7rX9CxbvuEK8TbHqMePOIrYXSfnJdzPbISharYSm8oP7btv+rSQl/OYv0N0MMxZG
         ncjPW9CZ89xTUlBd5pjiEDxsDG2wY0MVZMGVvDe0DvuMnJqejVzolO05M2AcDAo5fNMg
         d2wSwWGULxAz4wm5PPNywKg2TijZPGBmW6o/8vMD0NlP4RcGEu9viGW79gdEQm89I1wX
         Ndqn5ctrIKjZWqiJjyd8yTboUmnYX3iD721ExPtBKvAfl74kdqh8h404PFgF4v2cX0z3
         LaKqLffbBKFkvXbP8s/UUitWPTOVCMzoT30oGyDd07X29YJiwMjwRYdtMwnHxfAOK7BM
         1lyw==
X-Forwarded-Encrypted: i=1; AL+hErEu1IJPoE83XieqMd9w91gYwYDDjkcAZtvSwcWbCEpbQtQV4YIp2dfe5LCoABY7C7VPFYqpyaHPexL8oiDy@vger.kernel.org
X-Gm-Message-State: AB4q+uFD1iyGKWhKsE/1risXACMT8mQH6e2mCX0060hp2W9X/QsEfHDY
	qsnNLgdAUswK4dlrdd0eO3OUDZoyhQu0E7vSVc/btz2YSKH8J6p69ZY5
X-Gm-Gg: AZFdTZcAUkgmeToGhpsy2InD0Lg91zUIk9KjmBWPVPxgadwqc+OlsAygkPcuX0kSEdu
	WNgfoaN3d8NNmqHTKbFWlNssxGGh5rBC+iYoIkgay/HY5rbe4RpzLmZRvlj1M8+0MpBShu8XfGx
	HoHsFLCMb9g0ezy6eakhj1ZGkJfTpEltAvswfXy2FV2+jEmrO8rl2QcKmp95AEVvQ1b77JQpipl
	Tb38RgMlEDHJEDHHWSMBZC3EujQP6z+NnPLeAnItyM+B6Kq1HcQgcJOmIbe8VuBzV1Sk8CJRXSk
	m/YapgP3J1pM/2NlHJPvl04+/QMlMTMgHEU6nZqWC8O+5i5XGa6BqYS0JvJwI+brStc/nZAHWre
	4FrDWGe7AvlecgCVioA3G/DoP/OAtDv1TqbSjHrLY2ZJxby04XxvVgME7rtzJUIDEGf05iOMX+z
	7HhqqdvOMtXtf5xNWd3Ie6dfqvLi/SEuuj7ZeoNbbB6GC0tm/emvPPinMkjPRYef0ftqMGFKtkZ
	SIgGj94o2+5UJ/85EerUdb7VR8kor/I3Wb5bD11ISp7eONzZd8CAuYhbzPdoT+iSQ+GpI6MOkih
	tCTifqhVEzhJ4se0ARwC6BHmRZowTWD0LewXGBaksBdl/5Thcn4ocLZZ0Xy3rJo+L5Nu4wWfYqF
	NQVepYT4WQ809nivQJgMDlxvfnTUDTksrt05TRpPY42ZT38DSB43Z/P9tEVu0uOT6fy+iyWrM/E
	R52uOnYYtm
X-Received: by 2002:a17:903:32c7:b0:2e8:4f3f:60dd with SMTP id d9443c01a7336-2f51f299a64mr33231215ad.37.1797457963372;
        Wed, 16 Dec 2026 13:52:43 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:42 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform: arm64: HP OmniBook 5 16 embedded controller
Date: Thu, 17 Dec 2026 03:22:31 +0530
Message-ID: <20261216215233.1962-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

This series adds a binding and a driver for the embedded controller of
the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the Snapdragon X2
Plus/Elite SoC.

The EC sits on I2C at 0x76 and takes commands through a mailbox. Its
protocol and its command and event codes follow HP's ACPI methods on
this laptop. The driver exposes the fan speed and four thermistors
through hwmon (the thermistors can also serve as thermal sensors for
skin temperature zones), the mute and mic mute LEDs, the keyboard
backlight level as a read-only LED and its timeout, the function-key
lock, and the F9 and F11 hotkeys, which only the EC reports. On suspend
and resume it tells the EC what HP's modern standby _DSM tells it.

The hwmon device is registered from the platform driver, as the other
EC drivers in drivers/platform/arm64/ do.

The board device tree that uses this binding will follow in a separate
series to the Qualcomm maintainers.

I would like this to make 7.5 if it is not too late; the ABI entries
say 7.5 and can move to 7.6 if it is.

Testing: the driver has run on the laptop daily since late September,
on Qualcomm's qcom-next, including suspend and resume. The board device
tree with the EC node passes dtbs_check against this binding.

Changes in v2:
- dt-bindings: describe the EC's event interrupt, make it required and
  add it to the example
- Drop the kbd_backlight_level attribute; register the level as a
  read-only platform::kbd_backlight LED with LED_BRIGHT_HW_CHANGED,
  notified on the EC's keyboard backlight events
- Read the LED state through a named mask instead of "& 1"
- Explain in a comment why commands without a reply do not read the
  reply buffer, as HP's ACPI does not
- Add a read-only fn_lock attribute, notified when Left Shift+Fn
  switches the mode inside the EC
- Add suspend and resume: display off and standby entry, then standby
  exit and display on, as HP's modern standby _DSM; retry the standby
  exit, since the first transfer after wake-up can fail
- Retry the event read and clear in the interrupt handler: the EC holds
  its event line until the event is cleared
- Link to v1: https://lore.kernel.org/r/20261109104914.1534-1-theflyingrahul@gmail.com

Rahul Pon (2):
  dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
  platform: arm64: Add HP OmniBook 5 16 embedded controller driver

 .../ABI/testing/sysfs-driver-hp-omnibook-5-ec |  26 +
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           |  54 ++
 MAINTAINERS                                   |   8 +
 drivers/platform/arm64/Kconfig                |  17 +
 drivers/platform/arm64/Makefile               |   1 +
 drivers/platform/arm64/hp-omnibook-5-ec.c     | 555 ++++++++++++++++++
 6 files changed, 661 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hp-omnibook-5-ec
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
 create mode 100644 drivers/platform/arm64/hp-omnibook-5-ec.c


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

