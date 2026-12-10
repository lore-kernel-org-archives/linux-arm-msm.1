Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871410;
	b=13377SUO/9teIFvT19xfuBykk0BC0P2NtpdKr6M83LK4L1UaeGalnN5as8tbVAGhgLtH
	 u0wWYzVdE36mlwOP15hIbvzqb4HnjRK6BnCG5XLEa0YFH1h8f5kibYK7Hj4t8tY9Gfqlb
	 6BlprQ0tR5FdqsgH9k+CTkx8enpT+pGa1YtqYkalLVsqOp5QJ+8nWQz1ugtL46MFsuDLx
	 lCQGrLKajVCZzb+Ic7AhRPdUBn0P2Du5/r+rehH1rPzU1RRnWEwK3eKU42wSOMiSvs+gC
	 J3yi0k4jJi/3tvGet6McsbOo9ZmGeVX8zfj9Va3luhQzsAWe6m9ZALoPYZlVmBTCtDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
	b=gAGusNvs/Nm/YeD/8+s0da8XyaLgabqPr+iXGVSpaNRcwzt/JJsvoa7StdM5E7wikg/V
	 EB+c3Musg+M0j5yw/v0qKB9txkPxDb7hFob4b5Jn02SHOh8iR5zdFUo6AyPGxIr5tyXK7
	 59DOliD7o4+vLKxwvCY0EfjmEGH7hzJvia+WEE1QLljiMqdKV9hfkX0MdZWBbU1A4x3/P
	 btPOLEFrpAka8bb01MzwiFe24Cmb2goTfdkupV398LiCv52KpvydyyGd1c74ifoiEGBnO
	 yJkojlJcj1PMKQGrdn2RxnX2aKIi7m6BRbuOZrnxxjuemyXuNgr4cKbR05boZ9ucPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB90606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB90606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso371262b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871410; x=1797476210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=QhWMEQNsdTCZPwNFW51peSM/vr0+JgE78JgTIfRMN7zy6yE3wCz/E1OWo0ZG2WWO95
         2hicgnqoCVBm7gmikpaHez3oW4GpgFdzWDmz1jvXrnsuMg5jmuGkXF7UMk1DI9isnTKA
         K08YnzTCchciMgH7aiezTdDXSn1WfcrrDR97kqEASKJjd+ZUe0izuFq/jCt94XF3mGtc
         c1AIE/jSgOnIrnJ394H616+fQi55yNmM12YV3lmCmyT2ovaz+8AwEsY5FTFV203L0aNE
         RHD9HwDt8oc96tbOOqTEVjkiin3sOdrCloEHyWwMjnlfTuK/vntW61whYCX8xc+I+o0L
         hZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871410; x=1797476210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=lJNpjtZSAO3zfZm+u+04fMMcBeXCtyDl7uzSieTiuYuBVjaAGRo5hP2ZDtgHieFI1q
         xoSrQFkh9xm2cLSOrEeYlTKOZjwbn2I8kVRm6yTaRUhHsL5fM/wNC4OZYYJXjLw2FEUC
         IB+Y/VZpGOpDE6DvhItw1iTZzrFDKeM6zB7M87qTjb0cqREgkJiGLL4VztRL/t/CBN9+
         cNROPKMX57M31lINHYmiw66g6XFKTnD37ySF5lDrC5JOey5yRTDK01aCgvK1MdT1vIP/
         CSblRIf94VdM8syrB562y6J5mWRlgFP9MpogRn2XW8YsLVJx8KZUsZxyMQdyVneJrgbq
         HNrQ==
X-Forwarded-Encrypted: i=1; AL+hErH/yrJV7rmdW8CLwWfGjaC/BUY1dxuAejIb3ZpqbVmCKvgyTTU1Gl+BUudwn19/qWfCwTISNBvNOg9WBH7j@vger.kernel.org
X-Gm-Message-State: AB4q+uHYDOmRRkyDLa2pi0dpz7MT4ySzErSOtA5vlX+1fm0dEemunRbz
	PUvRjc8aCy8ST6aWOUszgof7QMM+ZpHFyjxKN9nep6P33cP40KlJZ7ZV
X-Gm-Gg: AZFdTZcVVcdmgRoygKHQL738xvsYVsiKuKca8uTpi0ftIBQ7s8hY+GSFS4f7SvuJI+2
	J30qjYKe4BSnPdD8gvcNmZpMzrzJwqu7/XJnucqrchna58XbEt4TX7ocHwsxq21L4fxURmAz7Ks
	l8WIjGyvkoyi0SWj2JHU//lqMpgp0nAjXe/u6jjfkN8nVyJfMk7UgWsEc4ADTrsFXA5Ke0dXNPK
	qZ87Qfs9m4btU5Y6EN1JiIGrDfXi4MPG35AkifSlcDoh84xeMoTKa2nTAqFw/YfMlIYNLErUo6d
	1yY7LIhfsTIl1uuuHn85R0zEWhlHk7X2gsOShUSfjfqBZXwfJysJou9TJTV+a++47zpzhX5YMZa
	ZX07ksZXiwY8CkJacgukfx7X58klrjOJKCfgBypNe6GiwyLZzJVNMwLEV1sm18TSkrcm3Uqzexs
	Fs6mnl0EYn4KuyLpLFzXpyWqYxWzT82K7K4kbxLboMXQZ6iI30oWChYNmTiC2UaJTn0aI2zjgst
	r/3AbwXsZcdBt30E/AjZVd4cUIIoRL5mVMJPmJgTBinaO6SBncVBIHN78prrxykvjFddTH83vDq
	sFlOf5Pp94gwywDKDQvjH/FxcQEFsV0V
X-Received: by 2002:a17:90b:3c05:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b87f9342f7mr5245261a91.2.1796871409791;
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Fei Shao <fshao@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] HID: xiaomi-elish: support the detachable keyboard
Date: Thu, 10 Dec 2026 10:56:08 +0800
Message-ID: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Xiaomi Mi Pad 5 Pro keyboard cover connects through a pogo
connector to a board-level USB MCU, 3206:3ffc. The MCU stays
enumerated when the cover is removed, so a normal HID bind publishes
a keyboard that is not there and the desktop hides its on-screen
keyboard.

Power the MCU with onboard_usb_dev, then let a HID driver own the
four physical interfaces and publish native HID children only while
the cover is connected. Mouse and multitouch collections stay in the
descriptor. Detach waits for two valid replies a debounce interval
apart. Autosuspend is refused: runtime resume has been observed to
leave the MCU reporting a persistent TRX fault.

The USB binding describes the MCU supplies, the default pin state
and the optional notification interrupt. The board device tree
enables the USB 2.0 host and describes the shared GPIO127 supplies,
the GPIO155 pull-up and the GPIO83 interrupt.

On a Xiaomi Mi Pad 5 Pro running a 7.3 kernel, input appears only
while the cover is attached, the on-screen keyboard returns after
removal, and holding Shift across removal does not leave the modifier
stuck. System suspend of the MCU was not tested.

OpenAI Codex helped draft the commit messages, the HID driver, the
onboard USB device match, the MCU binding and the board DTS. The HID
work used USB reports captured from the MCU. The binding example was
checked with dt-schema.


Jianfeng Liu (4):
  dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
  HID: add support for the Xiaomi Elish detachable keyboard
  arm64: dts: qcom: sm8250-elish: describe the board keyboard MCU

 .../usb/xiaomi,elish-keyboard-mcu.yaml        |  69 +++
 MAINTAINERS                                   |   8 +
 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  |  69 +++
 drivers/hid/Kconfig                           |  12 +
 drivers/hid/Makefile                          |   1 +
 drivers/hid/hid-ids.h                         |   3 +
 drivers/hid/hid-quirks.c                      |   3 +
 drivers/hid/hid-xiaomi-elish.c                | 564 ++++++++++++++++++
 drivers/hid/hid-xiaomi-elish.h                | 104 ++++
 drivers/usb/misc/onboard_usb_dev.c            |   2 +
 drivers/usb/misc/onboard_usb_dev.h            |   6 +
 11 files changed, 841 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
 create mode 100644 drivers/hid/hid-xiaomi-elish.c
 create mode 100644 drivers/hid/hid-xiaomi-elish.h

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
branch: elish-keyboard-20261207

-- 
2.47.3

