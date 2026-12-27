Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376082;
	b=3B0KqdxeuZZIBdiQ+Kw2EkYJYUXsq3D4mmO9VQaLd4IW2nFoqHdNVJAeILOyDQoEixA7
	 jV1xSRliJPV5Yo01zi9fymsIAlM9I1cTJWKRuN3jWk7OHvb9Y0ayCvBd0Wt9bFPtrVlA5
	 O/3UGUG50i5MLRz3HPSv8aGnmSzMCVWMM8UqNTfH4h/bYMEobIgu3uwBok18gnidXiwnM
	 FeVFKuxDqibhokXYaQllEuHca84NHqkTQsm1+LtJuo2M1uy8zU4YbD3ml9VDtuLcmREJX
	 ryYE8tasvjvtVMbTKUFbVfBXtIiMMHkKYSVJNBOdzWEb4kTA7qhE/NPFbae8Bb+eH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
	b=HdrnmD2SSbVl1PlZ/smSae69PfqrjM5rl0e9B45kmhx5tOKMciUviAmrYssYlntVfMe/
	 G/Nvpcl7W+vZDCDJ9LAu1pSSio3Ekf+Qi3CoWthqiMGw+s4wbJYDO00QVcRpgFz5vJHKZ
	 XgoPmWIgSEhCKa8QTZMeM3hfIG3Tx6PO23NCmI90HKil1v23iTV2BMPP1YVimexo11xYR
	 bdnb+PZgkWKyhvWPWPmWfk5kqnH1qtCFTS4/zX2UHMz5Hl0Wq+6kLhsAWo3tIZwCceFnQ
	 VQ0Ydxa8Ys+iB3vdNX3aEOiEP+8GyTtWrOA7yf/jUnjXsWX4V3roSYYCcusQFodFJlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Diy8JUaT;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC8C606A320
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC8C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Diy8JUaT
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7679974eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376081; x=1798980881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
        b=Diy8JUaT9DdGP/n92bFLFs9Ad6vSnAR5k2TUPfttSrdzSynA76csK+qaGA/33piJ9r
         v8iW3Bhd5FwLJfWhtvmE8suSNbArQnoqrKW36mfS0OclqaKB3cm2NcqfEHkWRpPGhsz+
         Z9jAiZB0SPHK+8ihpc2r7RcKVXmaOYqocOAusZ01YCDkiOsMvm7xeQPXPbFZZHihS/9a
         Zmq7kDuWD9pmhX0OruLsqzH60E32eCze6aV4pul/UCYp56g0z5ERVXx/UX8hXSDDvuQz
         E8BEXyADanxAMS/nAv++PeA/5Rs0Klwek0oembWJTJUYkiVOVN2egMGKd6Pn+O26I6Th
         3FBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376081; x=1798980881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
        b=YIepkQruAgcbVUyUldFhWybv4zHMbNt7qjvEJHZ7oKr4+W+s3e/xASHL5Ezjn2bQzz
         i6sVdiDDIo94i9GplWrr70HFiFCW4zlhQARcbRdnYkv9Td4NeQY2NgQ85Xsp57Rsd/fC
         X4CYwLQKteIBZ6WHzNtpKCxfF7L5QEBxEhCpsYgZULqZvLmV0hD3jI7eaaUnZeCTLLyf
         VmDK2mgOSX4D/WxcbEBOeA9s6eBJ6X2OUGRFcQRfVOahdjZ0sAHzIIX5h4fdoHverD7O
         JAR36qkg5CzqCj3kfBU7+jOXmYcLoPp4+7xrNe30VNv4p7aWl8w4UomWzXAR8tNP520f
         aj9Q==
X-Forwarded-Encrypted: i=1; AL+hErFwlsPJ0mNpInNFrbeVMBuZvByMUzQClCi5/SyHUpUBGIIp663R2sSnSzC4ctbU4aVOZosN2CGVqVILRHjJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFsliphkPEdRk9II6XH6jiLrXJmdewCphdSTxtR8ExvuT3kZq2W
	It3HBkiqOsC3IREpQ9SOfFNUDUyoUdJFdFjseKC6vUt3MuyW28cTuwmk
X-Gm-Gg: AZFdTZeeCNnqEDavz4wkx+iZQ34KqgeK9Jc/umiYElh8UsTPPnz4r38sNQ/gKG8CZbP
	BOZUBprMl03TnO5a1lALENTuk2os5ce//ntvns+rpGaNIJm4JtgqdIJJEUE6ktQY+hL3aHDA42s
	SQQ6D1OWKliuWTnjpo3lZtbPyUCiJiAHGM6gslra2CQwbUSKdk2euFCb0X1AIbOWfbNc3OqCLHj
	+hyB3fS0FIwOBIiaqiGf5VzHzR5LX3+xwnM1SUNcKryHy0M0LdlV8AEGBAQ8QTgVi4IjA0Iktdh
	eWfk7z5TmvTb+uivssuMJEJS9Rqxc/2mOPHaIQLt+jefAr/NZhYxcwlk/o/3BGaVcATmVTVUAlb
	d3CET87hpQthAYL00lOxMNMlkEbR5GCUDgHB4EK0JzfwH2GrYR5Do0068w8UCAyd2sDdcAg2lOO
	0bErSr30q2QdWW9HZjdqZAQ61R9MJDXzBMJt26Aq4pB7ptDEOFhnUFGh0RVqIQAp8NjlyE/67fO
	eDkMaDlvhfVZq82sPFwKRR5RcGj/btG5DJVeg/GrDIysML/xeEuszHL8w/F846kXBT/zA+Zzft1
	1q/5La9RGRMLH6OZId97ig032OTgd9YiBa9xVezVpzR7lA45I7FJ96fXf/Zxyp+bekk9i6Uj3bU
	tcSisn+nMJhHj04DChfKODABQ2wLhwZ7Dkj9oW81v6JbM64HE0pSnz7iCGHIu7IT0sjM6eJ4gsj
	0PPLEGlxcsmyJ6yY+/ir26j9kJEGsBMmc=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2963:b845 with SMTP id 5a478bee46e88-38d2963bdafmr8295158eec.31.1798376080535;
        Sun, 27 Dec 2026 04:54:40 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:40 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] arm64: dts: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:28 +0530
Message-ID: <20261227125433.396-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

This adds the HP OmniBook 5 Laptop 16-bf1xxx, a 16" laptop with the
Snapdragon X2 Elite X2E84100 (Mahua).

Tested on next-20261221 with [1] and [2]: it boots to the desktop with
the panel, GPU, keyboard, touchpad, lid switch, battery, Wi-Fi, NVMe,
camera, speakers and microphones, and with USB storage on the USB-A
port and behind a hub on both USB-C ports. Touch input, plugging the
charger and suspend (s2idle) were tested on a 7.4-based Qualcomm
integration kernel with the same nodes for these parts, not on linux-next.
The version that ran on linux-next still had wakeup-event-action on the
lid switch and qcom,uefi-rtc-info on the RTC; both are gone since.

Runtime dependencies, none of them needed to build:
- The panel runs at 2 lanes and 2.7 Gb/s and stays dark without the eDP
  PHY update [1].
- Lid events need the PDC mapping fix [2].
- DisplayPort over USB-C needs the DP PHY series [3]. Without it the link
  trains, but the monitor shows no picture. I have not tested linux-next
  with it.

Known problem: on linux-next, a full-speed USB device plugged directly
into a port does not enumerate. It works behind a hub, and directly on the
integration kernel, so this looks like the PHY or repeater drivers and
not the device tree.

Not described yet: the embedded controller (driver under review [4]),
Bluetooth, the headset jack and the video codec. The RTC is described, but
HP's firmware provides no variable for its offset, so it does not keep the
time.

The panel binding in patch 3 is for the display maintainers.

This series was written with the help of an AI coding assistant,
from the laptop's ACPI tables and Windows drivers. I reviewed it and
tested it on the laptop.

[1] https://lore.kernel.org/r/20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com
[3] https://lore.kernel.org/r/20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com
[4] https://lore.kernel.org/r/20261216215233.1962-1-theflyingrahul@gmail.com

Rahul Pon (4):
  dt-bindings: arm: qcom: Add HP OmniBook 5 16
  firmware: qcom: scm: Allow QSEECOM on HP OmniBook 5 16
  dt-bindings: display: panel: samsung,atna33xc20: Document ATNA60KJ02
  arm64: dts: qcom: Add HP OmniBook 5 16

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../display/panel/samsung,atna33xc20.yaml     |   2 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts   | 609 ++++++++++++++++++
 drivers/firmware/qcom/qcom_scm.c              |   1 +
 5 files changed, 614 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: ece1045d15b14976b5969e11fca4b4d0d15b95e0
prerequisite-patch-id: 52091e5667909d30bd861a83f75782cf8fbb4ef6
prerequisite-patch-id: aad106ef5434bb75f4489379406f735c7399880c
-- 
2.53.0

