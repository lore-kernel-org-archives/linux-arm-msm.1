Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074388;
	b=JG1Jm4egGl7hSDzFmTNXcbuXkWUHKK7rz/rVNH1ZC+jV8CobDNfAomLB0HUnYBLBSjS3
	 C3cnY8cfBGSmfOyUzkE6deoM4KTy9vywzJ4BNCs6CFuBBrx6wDh8I66JTh7+hlh3aq6Yy
	 MUg63UoJjUdNxbf9UhnbIs4eJyWnx4UYqnhRxOuMSo6ikJC7cYTqLwdwLKCuzw+FpSiGn
	 y+oSNskw4O97XdJW735ZdW4be/u6Y28ntAH0HYVr8GHL/GkrMMwlgF6ZZVcjvxFlm6C3k
	 S6qY72tfYUvQiD7Jz2V+v0xHfu8xltxtyjISjJYeWTzxc7DrLA4I2x8hukRjbIp4qqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc;
	bh=WQrENJ4OTvPgr/FHorRT71AlCxDbDwZVPpYqwmZEq74=;
	b=EcBNEwAh5pGrw9/VPxIUgRQXRjrd059c/jfe88oc6zxE0qZzEW842Dep9t0MD3bllSxV
	 6FDHfKuIunDCcByCpfmAoi1J/omTWnZqKE6byd1ptYKiieSdi3Kdb9qS3ExaiieFeabBZ
	 DXxRc/COra9TSLHXxRYZcAqsclmVEzoUK/udGhH5G0H39KapVcPn6t/RbBn9z/ctb5RXV
	 OVzsyIqM/eBxh0Liy6y1T3DMV57bhuctg1FWzI2nlQpKpepeqYA6wEmey+1RpHvVfGun9
	 NB/9ofVqTnBRGfmP3UPq6Wgqpj5vA67f1AZFYX8an9PWaZ1T7TdOmLlNZ2eBFLSHfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwBMmF76;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED934606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 11:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED934606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwBMmF76
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ccca948203aso602170a12.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074387; x=1797679187; darn=vger.kernel.org;
        h=cc:to:subject:date:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQrENJ4OTvPgr/FHorRT71AlCxDbDwZVPpYqwmZEq74=;
        b=LwBMmF76p6pcSxmjwk+xVvDFOMq92OQ6sYM5IH15s4yyoX1IGAqTBejj6NhU57uzMr
         3Da4npfdZgh8jdLndmImyWsBGEJMir5VGrqkdCGOPod9EhGGuRylRQfOPmlIApBfhjnn
         jEZRPMwnVJ6Mc26zb9sI8AFUzBwkivtMECkoauIxW8ILPKt+X01G0HPHtpm2XsxvGmqE
         qDm7pZQODdjp3lypg1MuPvhA4T3+f8YszTIz8Oaw2VVJFrSijgHEUgmI22x450NZhhmq
         fvW+JLNYZG29/scyMrY+JjrH03V2ExKnf2JnbsjAO5isij51W422iICqvz1//pLpU/rt
         PDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074387; x=1797679187;
        h=cc:to:subject:date:from:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQrENJ4OTvPgr/FHorRT71AlCxDbDwZVPpYqwmZEq74=;
        b=aA4niHE1zCx0yC96O0kYyYgldSlqlKMtk6oh4rl0QnpGXM1dAb+FWplgA1cIoSuMfU
         fcYHHly03McCOXYnmjn/QeNjiwRPonu3vSYsa9qUe+GuUfwpKs6jhyS0nl447Nv62dId
         9Wr79SgEYtnqAhu5uS+twNZVQNjXLmaeWvo2gUt0c4I5Ydps9nxQ+V7O/hLOtAIp91l7
         QIYeN/ml0l/shyF1UPnX7QktAkgcB7LpHmKRpIyWJkxuCTQopJ/AO0IvHvVMdmjRE8Ez
         wUqg0APMg14Ybcf8Rueh0yVhDc2+Kz5UC0Bp/aLbjDzJTUldMdV+cL0dsqzc0uUG5PIy
         QMJw==
X-Forwarded-Encrypted: i=1; AL+hErGkxvkOqE7h0nbMRvz5Aaj1QFSTjbGfLZoWUiaWeM0hk+OvBVNIVl/TpHvi29ewvks/wfB7K4H6skdsJ/O+@vger.kernel.org
X-Gm-Message-State: APuU4Z/SMzwjZRiHdLhN4tcFm3YvyPou5M9DTk9W1ZY4+1qULRJFCzCq
	5ip3e96mo/OlXNun31AOgZbxZVtXO7KiToHEEs6EMyf5NNUju0AoyAWE
X-Gm-Gg: AZFdTZeR/8ylLHEgPpXtNKRV9n4gyeaa8DUQ6YR7LDY3IFD6mhbd7R1Z1keY8SNaY34
	D0B4Lv4hY6yq/4hZHu5QjRIhKn0V/CT3+Kfudhe3jalXt65Slu/pdGc1LjXThI7dNUSSpaUoLli
	lHUq6Vh8CHK8wlCNVeOEDVnZbAoqkLS6ZjRU1MAqWRuEbii3oSS4fmyDzkX0E/9fLqJI5JBtVD7
	S98bNF8cbi4Pzb/uGwrOYZ4TEt0Ifi1aH46nAbIUwOHYEnKnrN36LLRtr3LOppAJR1URfto1eFk
	MD7JoTodxyKfn9zdq9pOgLLkvLaZP27KBLA/wkfCHQtqMZYpmRG/v/KjrRCIQpc0sTBjcxGtX9n
	QCMqk8uF8YQyvaBKpU2l7/54fmbB0+IPpAJYTHgCX3HJx8BhWF4fIKdLK2r8qwAZDXPvs9VYtIo
	4H9uX+mWzm7Zu5fa4znWtDL2haQuBv4BYgxlpc+XVUJHE6PCMVVoo/zJhSN012Hxl/tzozZdRyY
	7KO1tGYUIsV5LEUtTBCH2U114cTACM0Uoxpubpfv1vDwr9shRIMhe8kGhPEwgzXyPmukeI4C3VI
	ywZUjVskTR5Ci9gAZGSZxS7C+Aa4hm9YrZGxyBT0ZSXgrzHnINLDhzOJQBERF8ZJrX6p8iV7Zm6
	rInXt
X-Received: by 2002:a05:6a20:e211:b0:41d:a81b:11a5 with SMTP id adf61e73a8af0-422f445171fmr991890637.52.1797074387029;
        Sat, 12 Dec 2026 03:19:47 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195be3b29sm3373210a12.3.2026.12.12.03.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:19:46 -0800 (PST)
Message-ID: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:28 +0500
Subject: [PATCH v2 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery, support wakeup
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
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
resume with the power key. With 4/4 only (that build also carried
Neil's v3, which does not touch this path), TCPM sees the attach. The
adapter stays silent, two "Hard Resets" go out, the adapter never cycles
VBUS, and the port stays at 5V. With 1-4, the first Hard Reset cycles
VBUS and the port is at 9V 1.65 s after resume. With wakeup enabled, the
plug wakes the system and gets 9V right away.

The series is independent of Neil's "qcom-pmic-typec fixes" v3, which
handles the charger-attached-at-boot case by detaching on probe. It
applies on its own and was also tested together with it.

Based on next-20261210. Tested on a 7.3.8 based kernel (with and without
Neil's v3) on a Xiaomi Pad 6, with an Apple 30W adapter (fixed PDOs
5/9/15/20V), both directly and through a USB-C hub with PD pass-through:
- boot with the adapter attached;
- replug while awake;
- hub attach and detach;
- plug during suspend, with wakeup enabled and with it disabled.

Not tested: the source role, and PD sources other than these two. A
source-initiated Hard Reset (the adapter timing out on a late Request)
happened once during testing and recovered to 9V.

Changes in v2 (from the Sashiko review of v1):
- 3/4: reset the PHY only when RX goes from off to on, not on every
  set_pd_rx(true): TCPM also enables RX within a live session, e.g.
  after accepting a Soft_Reset. Keep the PD PHY interrupts disabled and
  reset_work flushed across the reset, and hand the RX buffer back
  before the interrupts are re-enabled. Retitled.
- 4/4: flush the CC debounce work before resyncing TCPM on resume, as
  get_cc() returns -EBUSY while it runs and TCPM drops the event. Hold
  the wakeup event for 5 s instead of 0, so CC debounce and contract
  negotiation complete under autosleep. Suspend and resume moved into
  port_suspend()/port_resume() of the port backend.
- Re-tested on the Xiaomi Pad 6: replug, hub attach/detach, plug during
  suspend with wakeup enabled (wakes, 9V) and disabled (resync, one Hard
  Reset, 9V 0.16 s after VBUS returns).

Link to v1: https://lore.kernel.org/r/cover.1796979655.git.vladislav.poplavskiy2004@gmail.com

Vladislav Poplavskiy (4):
  usb: typec: qcom-pmic-typec: keep the sink attached across a Hard
    Reset
  usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as Hard Reset
  usb: typec: qcom-pmic-typec: pdphy: reset the PHY for each PD session
  usb: typec: qcom-pmic-typec: support wakeup on attach and detach

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 25 +++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 57 +++++++++++++--
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 69 ++++++++++++++++++-
 4 files changed, 145 insertions(+), 8 deletions(-)
