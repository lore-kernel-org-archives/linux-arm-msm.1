Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347392;
	b=kJG6sAolWbVlDrOMWd9DenIB2MGv5fZo+z3pu7Xyz+XLXGeL8bSE6HmW1he54E7gyqwQ
	 QIS95zWjBV4czoitAhec+9s1tWMgflqmcOFrYQ36WOweqKmV/60f0vrPZwfj26qAOXzdu
	 TC+Zm0kW9wCl8YC55B9CNE0oz4Q6v/ORXClPE3cnx+NTL2aJ9+FhUCeCokpOtIi7BiBqN
	 4Bl/IG6oh5uK/Vw9EPrqQiyQchEwtCb92Q+EQR0qj3zSMbixyPh30X1KBPeExOkhWDo/i
	 PsdN7LK7wuDcuOWyxiwnvFzonpUKNdUL1Q3qJL01g9GeQhOX/TJ3h/rV1B29CiQwGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc;
	bh=Yak0bQlFjD6m26yF7w/sYS5xYyhAsdOmZhSfXNZ/0nk=;
	b=DNxo/Wcmsay6MxxoN3fGALtLKUg0OGcBiQUjF8Ag3fVTkRwYT39dF3xfKcP0NtzDODcc
	 dPUGgLFHsV6sj540iTgTU8o4+RAViUmU0zRdrNV5rppt+Cr33aqV9BOk6jlitX55mQfi+
	 tQ2lu8U4WnqT1YZWZ0euLzT0aBEF6O4CvIzWrQQLkV1l42o2YAP2dYiDgbfFSj1hLMRVy
	 EXTqykKQVCfCrfj7qaIputdU/KkiPt8RucmZae0eYYtERnf0IhaDpjLo5irDM7dYfudhx
	 uBGZXMiveW8Zk/JZzrDoKQwjNLtDHx6OtBOQulOMuR/blj6yGe29F5UmR0rBxUnIKTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOhuDrpg;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A42606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOhuDrpg
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so166260466b.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347390; x=1797952190; darn=vger.kernel.org;
        h=cc:to:subject:date:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yak0bQlFjD6m26yF7w/sYS5xYyhAsdOmZhSfXNZ/0nk=;
        b=gOhuDrpg1EGRuPAXS7ASgtrSQA7eP4CA2I2A64j3b2LQRsub27fYjafPitvB6LmdLK
         L1FKDP+KLod8wh/yfLsZN1wpBeYKJufG6reAkyVIEs0yI3wGSS+IKlt+LDlOcakOIeYy
         F7jSE2jmrdRMN7uylSnCjznHIzURiycCkSwHkL9mWRMl20n5yOdEx0m5gmTWgBRmY5OM
         Tq6zh8MLH6aDyjrZ1TingflHUrDHQ6AFGqT7WRaNjDBwSsWQjTVyljGcidAJQbXQRahg
         s33Xmv14aJcXQNoQAuIxigfe3mbTFfagwnMmwjepEygCIHqH1v3JtK4S/Tqjtdvwuesr
         JGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347390; x=1797952190;
        h=cc:to:subject:date:from:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yak0bQlFjD6m26yF7w/sYS5xYyhAsdOmZhSfXNZ/0nk=;
        b=g4jCDWjlMz7OMZAIcGTXTPl05t1UcBBLJFeATzTn8Nytu+q+iqZ7azuTDkdrsi+PKe
         w6f/NFiInk6pooyiyGgKzh5eiLEClVFaIjGXj/1HuEoBDTOWdN6p9xtZvL1LGV8PaTWp
         Ig6xlIf9IC4SLKGTP+jYKMqM1O07fWOQWpqe2Ihzq3fRsJAQdZJuLitdxm6OKEDdu8aX
         apllef6hAoQcdV4zqr6hyfYoFxuKsI/kdnpf6h2nmyY0W/iNyTOSYOpnLyLbBnhW+Is2
         BU90Y4wLazmtKS+zoI42Stn/9GDYr65CcxOYzIhYpbZKaQL0PlFZgwlerp0SmpLruc1p
         HV0g==
X-Forwarded-Encrypted: i=1; AL+hErH+2WeXEOiRDFo3BYugbMOpiweOcTodejqlhtMBzM/myz3l9ksvX4jcEB9yk9J1uynpfQoqmAVZWxEryUCq@vger.kernel.org
X-Gm-Message-State: AB4q+uGmDjH9bYL0a3eYUQDVhFv2k1Z6w/bbmY7r0KFkYxm4nDqQAMIM
	/XzIzP6iE15X0vpWD5SpmLQDUanVHYBFEJeSQyNJ1eHUCtrHb3pdR3cW
X-Gm-Gg: AZFdTZe0w/4cVt1HHfAn/muRZPDVWZ/S2Ozg4AXTwc7oqHvxzh9DZD+0HyATZb/17aa
	IZUPn/FXBDPN6OOBjRHbXTpi6bj6yQR5i8JqENvHxfLRszFXGNd0WnjQjKBRHCiv9SpG7Wawb1e
	j6SfFn5e6NdQjfbDnjU+EN8MIBGN25S8TKTNEzxOkuHOhqIuk/T1grI3AnMHIaJG/WW1c/Le5dp
	Bsjx+uqIREiaDlKXbP+6Ixf/mBhCI41Qs9352no86ho6f3PFvUmBERFkeGP5zKcQhQ1TfjMo+KG
	RUGqyRzQdDGUewljUcsa9KZ/dLj2uCj59ZK7cGIfyzUn+vCSedQ3Ulo8jMbRTPIYjq6ulQGTVyF
	VCNFG4mwlErr9TDGuLjnh8uxCZfJqMxFvQYRRRa+f/QdCZSIzioSbaPR/v5+lzey+iIeZURakrT
	9fUHBTFK1n72uNJX+adr4WtIB+Kv7FD/Fjvm4A6vHKXWBPCnVlPjP7jXF1g5nBJknKS/oLSPGsD
	9+7rONdZ2dP80Yq5A3e2Nop5OYbQvlZ/JgluKUw1Wm8eYFm/V4JhW+q4ErbcZA22p/OADul+7Gr
	gJ2nRCsP2MEvBk6wQUUVq5s1Kh88MuhAMO91WjKjeFieRJ20IxW3rOkmW61Paxcy2nAOGbsf2Wj
	s1YwGyXFieJG2sA==
X-Received: by 2002:a17:906:518a:20b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c565714a20dmr133494066b.29.1797347389662;
        Tue, 15 Dec 2026 07:09:49 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm70470166b.33.2026.12.15.07.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:09:49 -0800 (PST)
Message-ID: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:45 +0500
Subject: [PATCH v3 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery, support wakeup
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
    Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On a Xiaomi Pad 6 (SM8250, PM8150B), when a USB PD source's first
Source_Capabilities are missed, the contract is never made: the port
stays at 5V until the cable is replugged. Three bugs in the recovery
path cause that. A fourth change keeps a charger plugged in during
suspend from going unnoticed.

1/4 The Type-C block leaves the sink state when VBUS drops, so to TCPM a
    Hard Reset looks like a detach, and it clears its Hard Reset counter.
    Set EXIT_SNK_BASED_ON_CC. This patch comes first, because with 2/4
    alone a source that answers the Hard Reset makes the port loop
    forever (seen: 47 VBUS cycles in about 70 s).
2/4 Hard Reset is sent with the Cable Reset frame type, so the source
    ignores it.
3/4 After such a Hard Reset the PD PHY receives nothing until it is
    reset. Reset it when TCPM turns RX on for a new session, as the
    downstream driver does on every attach.
4/4 spmi-pmic-arb masks and clears non-wakeup interrupts across suspend,
    so an attach or detach during suspend is lost. Make the port wakeup
    capable (off by default), and resync CC and VBUS on resume.

Main reproducer: port wakeup disabled, charger plugged in during s2idle,
resume with the power key. With 4/4 only, TCPM sees the attach, the
adapter stays silent, two "Hard Resets" go out, the adapter never cycles
VBUS, and the port stays at 5V. With 1-4, the first Hard Reset cycles
VBUS and the port is at 9V 0.18 s after VBUS returns.

The series is independent of Neil's "qcom-pmic-typec fixes" v3, which
handles the charger-attached-at-boot case by detaching on probe. It
applies on its own and was also tested together with it.

Based on next-20261214, built with W=1. v3 was tested on a 7.3.8 based
kernel with Neil's v3 on a Xiaomi Pad 6, with a Steam Deck 45W adapter
(fixed PDOs 5/9/15/20V), directly and through a USB-C hub with PD
pass-through:
- boot with the adapter attached: 9V 2.3 s after boot;
- replug while awake: 9V 0.47 s after attach;
- hub attach: 9V 0.52 s, data role swap to host, hub enumerates;
- plug during suspend with wakeup enabled: wakes, 9V 0.59 s after VBUS;
- plug during suspend with wakeup disabled, resume with the power key:
  one Hard Reset, 9V 0.18 s after VBUS returns;
- unplug during suspend: detach seen on resume;
- five suspend/resume cycles with the adapter attached: 9V kept, no
  Hard Reset.
v2 was tested the same way with an Apple 30W adapter.

Not tested: the source role, PD sources other than these, and boards
with an I2C Type-C mux.

Changes in v3:
- 2/4: drop the frame type comment (Konrad). Collect Konrad's
  Reviewed-by.
- 3/4 (Sashiko): serialize RX requests with PHY start and stop, so TCPM
  cannot reset an unpowered PHY during probe or remove; remember RX
  requests made before start; hand the RX buffer to the PHY before the
  frame filter is enabled.
- 4/4 (Sashiko): defer port IRQ notifications while suspended and let
  resume notify TCPM, so a wake IRQ cannot start mux transfers before
  early resume; instead of flushing the CC debounce work, keep a CC
  change that arrives while debouncing pending and replay it when the
  debounce ends.
- Rebased on next-20261214, re-tested on hardware.

Changes in v2:
- 3/4: reset the PHY only when RX goes from off to on; keep the PD PHY
  interrupts disabled and reset_work flushed across the reset.
- 4/4: flush the CC debounce work before resyncing on resume; hold the
  wakeup event for 5 s.

v2: https://lore.kernel.org/r/cover.1796989190.git.vladislav.poplavskiy2004@gmail.com
v1: https://lore.kernel.org/r/cover.1796979655.git.vladislav.poplavskiy2004@gmail.com

Vladislav Poplavskiy (4):
  usb: typec: qcom-pmic-typec: keep the sink attached across a Hard
    Reset
  usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as Hard Reset
  usb: typec: qcom-pmic-typec: pdphy: reset the PHY for each PD session
  usb: typec: qcom-pmic-typec: support wakeup on attach and detach

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c |  25 ++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |   2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   |  89 ++++++++++--
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 132 +++++++++++++++---
 4 files changed, 214 insertions(+), 34 deletions(-)


base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
-- 
2.56.1
