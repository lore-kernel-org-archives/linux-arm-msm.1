Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959895;
	b=XFIUa3hYSrvbJzodUX8CK4Qj6ar1V74SqGSO6axcMXtIBMB2L8CwanLkJ+QCK98lIQNG
	 IzJZ5wnwYAmgjuciBbS/uinJxUc9qDiGTXMg9Blm/yoG7j0x1Lpw0YIJ4t6aEr4uhzQU8
	 WYQzrnJwsuNS/l4vxT2xt/8+HNx7eav6pwoKgYHXOjjXN0L1IIBL2ayoCuXv/Emy7umyt
	 ucuPHzY1bo3+r/9wUJqZ02vuDcGwCt4nx5QJA693VCycTd2evtUDCx4Z3jR/FW9a/hOhX
	 o6IBBRACgIZPxduvGBK6e0scm13g1GTowuAMJJVde6YJjq4iPPxQvNnHDUZhhsQ6FHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k/k+SiSJzo4/SsF4Z47KNLRA4d36TMrrnlpsk23diVQ=;
	b=sE5ubKldeUU3+sXcgdqXTI4RBagWufqqSHMicxvhv3VYinkZZsK76UTcOIEcpmLz3cET
	 q+0JF9M5sb7Edj4O8HJhLxbNPlngKr8Cxq84geOT2NKuNYOwPyXa0xJwMb8V9AQejqsjC
	 f62+vXuG+VXs/6P3gKp3kQXYJTZhtKb0j3NLlJmENKLVI08REolIXldaUaiUxucqnIFJK
	 FdTEyUJiWdWZV2lkRDn4ksLtSh0jhPrGN+jWUg/i/BZb1a+ZtRhXDrW3gcffTjWO6N4Zb
	 xsVr1sUfJVK/ea7PtcRixA4/8QCL9jn1E2Ru4l/U7Vse+OBaVyeD6ukikCDE0xHXliw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DVBC/7Qx";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788B0606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVBC/7Qx
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so97471225e9.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959894; x=1796564694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/k+SiSJzo4/SsF4Z47KNLRA4d36TMrrnlpsk23diVQ=;
        b=DVBC/7QxQkK/i4h6Q13ncA6VUfcQnjOOjEp7IfLc7MeAlNhB7kZ3nEDP+QZKRRBvv9
         MllK2vIlU5wdynZFgQbVkZ6qWA2TIsDcCi17dYrSHDYxMguIdo5d1lWx+HcX5skZrg4l
         BxJ8O0x18kxpQ5uCTLg70A72LC1knMom9bvyW4YW8sl6PTo5JMaFfHOHA3X9a7klZUX9
         xp/6ASLNpy0oYSKc8hRmTPvRJhmmbk2jJxykAVfPltwm9wY1quJVW5JK95ZDgsqejnqV
         OKXJ3GxJFQBxvC5pNE9iWGa9rlssJeFInblXgOA7FcrGiyMPFt0YDW6Y+bDzfD6hUuoB
         Rclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959894; x=1796564694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/k+SiSJzo4/SsF4Z47KNLRA4d36TMrrnlpsk23diVQ=;
        b=n5YoBH0vuUJvwnlpKxJTycg/9meUpHXHk5r4XCPscBTl/Dsqqzdo0MlgeFywm5OoI6
         gAeLZwf0xzAcaOfcxUAVQ5UDtwHo1VoyEiD+7OMelA1Ccj1gVOzPDGwaNPTjUbTyDHyH
         nrbdRJDPt5nMG9Ao6zL8D/glQiSFAYuLlRfycL1+eWmVLtage7CjodJaRWWwUOMD7war
         dR0juLoNa93IP+sHuC3qQmINeJ4ixF9/XaAqPdhw4P0achRMcRSGlDLbY5yqlPB/kuN9
         yQNUeDNuvHjz/JulMm3mqNVjeOjA2CJimc5BroW07by5plTaRrfV0ioZ54MKbWa1174s
         R+Jw==
X-Forwarded-Encrypted: i=1; AL+hErFeLVyj1W/s/M48eh5vYoip9SSWbC+Zapi/zjcRaIzldHl3xCC18X7ostQo6SIwBnPWYwExApZIMz9Rjq5k@vger.kernel.org
X-Gm-Message-State: APuU4Z++75OKCUI2ruwlUpWe/drMVzc6Rdyh8EGH+etTMkS5nXl1rptd
	WDAbTOOG+YpKkDc3+KWMsgoAGotKr9sL59FeXiIvazpyfmRLO7q/6fet
X-Gm-Gg: AZFdTZdOFhubKZbu6l7CZCS2w5IfwEDBSW4UUQ7Uwx+2hqIjjyHc0bw1EXq6xvZ7XAt
	YO2EucLSgVaWYj71pCarZk/K5VB7Ltb3mFXgU4eTVOCZR7fHxRpRXqaWcLhSvcU2wTzGiywsP1f
	uB9AOMoUDi87E4K1Aetoa/zfRO1OjvEx5bdAbW1N03BsIhGoq3WT+hZ45ZlKdMK2wJ3g4Tff3Rz
	FRpqYh4EA/4+alTzgOau49K/opcXlQu1/ZeX3OaF3ebMURH+NwQo3SSY2aeeEwbexo4vqAFZAY5
	SdqThHmL21S8HivBkTufNNV1CaHu5w2TJfwrnstNuF58tWzRvEMSXeAjQmFcqc/XBIyKcWOgqoI
	+fAbyCGxgf0lU38Vl0ekHyNDe2bF35W/ErfW1HiRudichZE7zIRk+S5WNitIKVhdhYh4mTbh0/B
	gBVswMgWA06nARz9WwbRUAs7FLQRsjI9vHLqJ8H6o8EXln68xr1U6BCh3xW01V36ZAFm2CEI3aN
	ZlvTrBtvekejO+zAdiyzLxdKYH2/GE9U3o6WvCublg0XieCq+vs0A/uJGC5Hm5nesFqf6LGgdPG
	ieHGw0qSQj8GGRVXURqhqOT0Jz0Y1h2d5DSZa7IU82takujtXWNq1MhJe8P95dKEn/KFzBcq5rc
	8
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr665202505e9.24.1795959893666;
        Sun, 29 Nov 2026 05:44:53 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm700139325e9.9.2026.11.29.05.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:44:53 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/5] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Sun, 29 Nov 2026 15:44:36 +0200
Message-ID: <20261129134442.579-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The GLINK interrupt is not suspended, so PMIC GLINK clients get
notifications while devices are suspended, and the work they schedule
can use those devices. This was hit on X Elite with a PS8830 retimer
[1], on SM8850 with an FSA4480 switch [2] and on SM8750, where dwc3-qcom
accesses registers with the clocks off and the SoC resets [3]. Commit
c7c56b6ec077 ("soc: qcom: pmic_glink: Fix device access from worker
during suspend") fixed the altmode client as a stop-gap, and left the
queueing and filtering of the notifications in pmic_glink for later.

- Patch 1 makes ucsi_glink notice a restart of the remote that happened
  before its work ran; with patch 2, DOWN and UP can arrive back to back.
- Patch 2 passes the notifications and the changes of the service state
  on from system_freezable_wq, which is frozen while devices are
  suspended. RFC v1 queued them from ->prepare() to ->complete().
- Patch 3 reports wakeup events, for the clients whose device may
  wake up the system.
- Patch 4 enables wakeup for ucsi_glink, as proposed in [4].
- Patch 5 makes qcom_battmgr wakeup capable for charger changes,
  with wakeup disabled by default.

Patches 4 and 5 depend on patch 3, so the series would best go through
the Qualcomm SoC tree. It is based on next-20261127.

Not covered: pmic_glink does not wait for the work that a client queues
for a notification, so work queued right before a suspend can still
overlap the suspend of devices.

Two observations of Joonhoe Kim on RFC v1 are not addressed, as they are
the same without the series: a DisplayPort plug wakes up the system only
after 26 s, and the DP controller resumes before the held back altmode
notification reaches it.

The PMIC GIO [5] and RTC [6] series also touch pmic_glink.c. With
this series, notifications for their clients are held back as well.

Tested on the OnePlus Pad 3 (SM8750), with the patches ported to a 7.3-rc5
based tree, debug prints added and the dwc3 fix [3] left out, pulling or
plugging the cable while in s2idle:
- with the series: unplug 6 times, plug 4 times, no reset. No notification
  was passed on before the tasks were restarted. One of the unplugs was
  done with the UCSI wakeup disabled, and did not wake up the system.
- without it: unplug 3 times, plug 2 times, reset every time. No reset in
  3 sleeps with the cable left alone.

A restart of the remote was only simulated, by queueing DOWN and UP back
to back while awake: ucsi_glink registered anew 15 times out of 15, and
missed 4 of 5 without patch 1. A real one could not be tested, stopping
the ADSP resets the SoC in this setup, without the series as well.

Joonhoe, I dropped your Tested-by, as the queueing is new. Could you
check this version?

Changes since RFC v1:
- Drop RFC, shorten the descriptions (Sebastian)
- Always deliver from system_freezable_wq, with the service state in the
  same queue, instead of switching the queueing on and off from the pm
  callbacks, which also covers the Sashiko findings on that patch
- New patch 1, for ucsi_glink
- Drop the Tested-by of Joonhoe Kim, as the queueing changed
- Report wakeup events through a wakeup source of pmic_glink, kept active
  until the queue has been passed on (Sashiko)
- qcom_battmgr: only for the SM8350 and SM8550 firmware (Sashiko)
- Rebase on the qcom_battmgr use-after-free fix
- Link to RFC v1: https://lore.kernel.org/all/20261022164151.592-1-tvlad744@gmail.com/

An AI assistant (Claude) helped with the analysis, the patches and the
descriptions.

[1] https://lore.kernel.org/all/20250205-ucsi-schedule-conn-worker-on-freezable-wq-v1-1-107d1356b77b@linaro.org/
[2] https://lore.kernel.org/all/20261020132432.998-1-26rote@gmail.com/
[3] https://lore.kernel.org/all/20261111090122.134-1-tvlad744@gmail.com/
[4] https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/
[5] https://lore.kernel.org/all/20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com/
[6] https://lore.kernel.org/all/20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com/

Vladyslav Tymoshchuk (5):
  usb: typec: ucsi: glink: Handle a restart of the remote before the
    work runs
  soc: qcom: pmic_glink: Deliver notifications from a freezable
    workqueue
  soc: qcom: pmic_glink: Report wakeup events on behalf of clients
  usb: typec: ucsi: glink: Wake up the system on connector changes
  power: supply: qcom_battmgr: Allow charger changes to wake up the
    system

 drivers/power/supply/qcom_battmgr.c |  22 +++
 drivers/soc/qcom/pmic_glink.c       | 272 +++++++++++++++++++++++++---
 drivers/usb/typec/ucsi/ucsi_glink.c |  21 ++-
 include/linux/soc/qcom/pmic_glink.h |   2 +
 4 files changed, 290 insertions(+), 27 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
