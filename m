Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627807;
	b=C/MbU3wGK5o4O2ZAtfYODS+dSBuHA5vD5c1lHOZAuZIjg1EY0Xf+2MSgYZqf6eU4lpRJ
	 TfRt+pWxT+KdGQIsqYP8nKus729UZoZWbR1XPlPk7FKMGwKroLjy+rnOMEkgL7sQ7x9Iv
	 GdZfqnk47Su0Ahmhlf4ST8vaRXe/S8f5dyuatrkGojudp7pcvr/UuwWHayTsq9FPVDkDz
	 6HL452t1hMhD6O8R0Wh76ErxkSRkaGFxliJ36h4m3uvbMY7gZLPxxaW6mhp5DbPceQZ8w
	 i9HE8HLDKrH/ttd2sOewIXoaaXU532nqzBinaTw++d4LL6ApVO9EfvEJcJCxujtjKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=id7XM8n1YoekHJEZlnhOZ1r5kChMWDgFNOFmMAu7ZTw=;
	b=Tv5+EyCzYjqSilnVRdrx2GrEtJncIJQ4EWIJy0eJ+/sDRe2a6HPA7Xm7hcJX1w8xPEDh
	 EBv4mXnTroy2HA7OqEcy3h0oAAIcFyU4TO7RB7rqjad456yK8IHWcayeqhrmXemetICWm
	 7bK43uDRXDxc6nWi9tmbM6TUgiylBwGSyQ4LAHEv2EYVZ6q8fB6dJ+zWsiM9hnuCarbm0
	 FbtVbJl3IYi09u80Mskrk/kW8VDqZ8a1qTH9Vc58/pASnr9OY+Tu8gUIP+az6uUe5iq5n
	 lyuz+NNMjTlkPlSr/PB5hhQS1M/jkOYURR2YvVLp3GHxIjg86zMJfSnk3mb7klnkEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCBwy3wv;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0413606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0413606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCBwy3wv
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559e9bf774so883943866b.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627805; x=1799232605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=id7XM8n1YoekHJEZlnhOZ1r5kChMWDgFNOFmMAu7ZTw=;
        b=eCBwy3wvXInUWkO2aBQkxTWKVpeM4RToEXhEZB0KmoBlSDtMTZi6LNmPnWNbxtFnzw
         eqyy16rjgipDc3Z355AKuASNMq3nBOM75cpkJ2+MzlYf/2Qf/NIcit/2wDHtoQWHhCkC
         LIaIMNUQuy5jtNLOY8wU+uC+5TTcTc+BRzDernzuTsGem0z3Kh5q8GT8kDhEOTqQRenu
         4qNqa1gMgQ24+0TZBKKx1d0WPVhCEW4xTmEUXmk2AJKBPozWPRHrVLdlSra/gKxzpCmx
         DkQwe/u64TwHdyDGyKJGiiQwZv6NNUsWIPsiMynqwMvHZ2nFLS/riBIqgMZ4883rbXBs
         iJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627805; x=1799232605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id7XM8n1YoekHJEZlnhOZ1r5kChMWDgFNOFmMAu7ZTw=;
        b=2O39ZbPSrgTX5XNLufn5ckpObkem8ocjxruWmT5TnQHJBhAJZfwc4f9Wp+cKfv3rGY
         pZH0dBjuucmNnKkeB2OuSf8hHKlRphhIz2sU6ajz00mEnZ8W7IadTwjgmny9ue8XkD0T
         c7qrjY3aAw8saHU49ZwQqGg7+SjklmjeHFxTLjwQ/uid2Y5fjDRJ2H/N1yIi3vOpLwbN
         vXfhzucwIA7R7abmeR46CoddTl/3oCLHbYuNIHCQS599rxXmklRBYKp3VFXF5waACzb7
         Bqpirv7F9v+Z7WdnZd1KjnehjHj8yEOdxnwa4ynEjdl8sXFYXxu6c8yGHX2gcnA5MEk9
         Tvkw==
X-Forwarded-Encrypted: i=1; AL+hErGpPCCYK0MCF/CZPA/01TwxpmjC9aU+jSnjKdjEBYiY/lLdPi1tWC+6m043xf3swJzIssDGMrybBKPctWi9@vger.kernel.org
X-Gm-Message-State: AB4q+uGypgILZVid9bB8M9oROoyyNes6vxJnmYLDgvObhtfwq8VLl0NG
	NUa9lOa9N+s2F9yaZVENLDkILCzh/bSyN7SG4sfVZFpGXj3/nV+HMh4m
X-Gm-Gg: AZFdTZcDTykOMtpEB68D5plZ734epLiTOsLRLrwZipvfNYo1HSQfPoiDi6KMNUUyt5P
	tvdAv08gN6QlNP3q6GPuEBrpxq1pbMLauueoF46SgmjcnQnSpkXrSdzbuetKABaVilseABjKGQk
	YH1bolwdNJX7n9ttYT+4zFtO4LGiW+V8JK2dLmfeX0+4kjWnhlc+49fUBWMGMLPHhLH7554VvWl
	9oInYg+ZKY9YkyIvO56svqiGnCwgRhYQCec0pQkl159CHD32k4BB0hEVDlUzASiz8rgX6XvXQFm
	x1spSmWj+Jo//v38TwVPzNaxr1bzqBW2+5hxT9R4kQeqlGYozNW4/4zDxF/u3OyNLH6t9xyAF30
	Aw4QzmggD1+m1q80okwXuPhAM4TdQNCYcz9/uq7NBIenGXG+MMVn01z1WdTLzODOfRrTqlytA5w
	Ena3TLWJzHVI57I0rNSihM7KUF8bbHAoNg66aL+e5fJBm+o/qqoYBcHiaBgfTJnheXInWNOVirR
	qQ/jDvQy/2zock65ZRYCL8Sui69lTtUPJ9LG6E1OX+n9sdstxNKeUzPzDL4jBHRdq9SIDY+Xi+G
	kL3ajKyh7oxeT3qct9umCIsIUKzDF5eHTR0OJZTMImDau2dnS529FVwDgzmjcnpYIIT8Fdbf1X5
	F4Fbqxg==
X-Received: by 2002:a17:907:3f1b:b0:c56:b7ff:10ac with SMTP id a640c23a62f3a-c59ea7d0c4fmr1591609966b.14.1798627804851;
        Wed, 30 Dec 2026 02:50:04 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a52df1104sm327548366b.2.2026.12.30.02.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:04 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 0/6] usb: typec: qcom-pmic-typec: fix charger detach and Hard Reset recovery
Date: Wed, 30 Dec 2026 15:49:54 +0500
Message-ID: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If I plug a charger into a suspended Xiaomi Pad 6, it sometimes stays
at 5 V until I unplug it and try again. When TCPM tries to recover, the
PM8150B sends a Cable Reset instead of a Hard Reset.

Patches 1 and 2 are the CC debounce fixes from v3. Patches 3 and 4
fix Hard Reset. Patch 5 starts the PHY before enabling port IRQs.
Patch 6 ties PHY enablement to RX.

I tested on a Xiaomi Pad 6 running 7.3.8 with Rakesh Kota's wakeup
patch and Neil Armstrong's PHY stop and port detach patches. The
latter force a 200 ms disconnect at probe.

Without patches 1 and 2, the driver reported default Rp on both
charger unplugs during suspend. On one unplug, VBUS went low but
sysfs still showed a partner and 9 V four seconds after resume.

With all six patches, the Apple 30 W adapter negotiated 9 V on all
four plugs during suspend. TCPM detected all four unplugs.
I also built the driver after each patch on next-20261214.

To test recovery, I dropped one Accept message from the adapter in each
of eight redetections. In four runs TCPM sent two Hard Resets each. The
adapter cycled VBUS every time and TCPM didn't see a detach. In the
other four, TCPM recovered with Soft Resets. All eight ended at 9 V.

I forced 16 charger redetections through port_type. Each time I
saw a CC handler run after I sampled DEBOUNCE_DONE set. All 32
get_cc() calls returned zero, so this didn't exercise -EBUSY.
I haven't repeated this test with a hub.

Changes since v5:
- 1/6, 2/6: New here, unchanged from the CC debounce series v3.
- 3/6, 4/6: No change.
- 5/6: Say in the log how the port interrupts reach TCPM
  (Bryan O'Donoghue).
- 6/6: Don't change the return value of reset_off() (Bryan O'Donoghue).
- Drop the wakeup patch. Rakesh Kota's series covers it:
  https://lore.kernel.org/r/20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com
  I needed a three-way merge to apply his 2/2 on top.

v5: https://lore.kernel.org/r/20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com
CC debounce v3: https://lore.kernel.org/r/20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com

Vladislav Poplavskiy (6):
      usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
      usb: typec: qcom-pmic-typec: drop the software CC debounce
      usb: typec: qcom-pmic-typec: keep the sink attached during Hard Reset
      usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
      usb: typec: qcom-pmic-typec: start the PD PHY before the port
      usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 15 ++--
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 56 ++++++--------
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 74 ++++++-------------
 3 files changed, 55 insertions(+), 90 deletions(-)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.50.1
