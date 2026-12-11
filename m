Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980021;
	b=5T1N0BXD8MBJD/c4TtquRfLq4MCirMW9ZLSbb0ypGFG8CEZnj9lttxQu9HclwiGtJl4s
	 U6I0cq8i72eElYDvoFF6cwD89AZwMAU4SGHuzMrWj2urENd2TZtOJqFp+0OYDiVyVj3Ye
	 OueOv2pJn4tFdc0T19DyDSst8xQtDeKH+NFGMoC+zH1oJCfVxXxz3HeMD63bGzy68LVjZ
	 4YidZTsi9ScGbSuO7t3z/lPvWb0rBcXAOd9wleO5OofZvulhQSgW9KAsFUZw4t6xwGnNt
	 waGkC76N+LfXKy+UddYNhjf5Mdw19SCv6+OIApgI4kZzKwILKlElAn3keIOEu3IWRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc;
	bh=AvbSG8ciTfuSSg83g5thIrrXeJHnl6W0+d+rCBXCXmM=;
	b=AvrXV/5na4cbdswO6BmUBc1eiJ0f+q2U/MR6mU0JVUy8VRC/3mxUv5G1UR/lnmPnrBuq
	 snUm701CTMLi7mjKqlqwoeuvTOmMuc3Cl+QQzEejBl/dgAJmaYyngOAsgvQKi9eBsaMLo
	 eVHLvbrKXO8vN0tVmDZQk8o+ft0ci7XKWqoI+DKggRm/4+5lQF/6xG8gVA5A2mUQc+ztz
	 Yqziee/m/hdmRM6ECQFdmjklG44GbjHGDvIbjk012UotwzVDLAG1hCkQmRwy2pH996hiR
	 eWMUKc+EBWZYhGGk9hTZBoQLb8RDtEdtBJDVFJdR1XQRKd5azaxEwtK2XohsC28jRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DM4rDtJM;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E16A606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E16A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DM4rDtJM
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso620274a12.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980019; x=1797584819; darn=vger.kernel.org;
        h=cc:to:subject:date:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvbSG8ciTfuSSg83g5thIrrXeJHnl6W0+d+rCBXCXmM=;
        b=DM4rDtJMrS62y2B3x4arb7YV0itg4kzbiZhWtwcLfOQXYBaOUuAtXxb2MYNL69jxFg
         9JiiThd3hvzOQ6hv3cfCiLY9vnsZ68mn1S0qvN1G8b1lTvLZJ3ZHLB+hRJzt7Zi5ySG4
         7Hjs4IKt41a+ogXLcc2K7U/WcILc7tJM4LAsoALQ6yllqXHdv0JInrk2UA3SWzY5CIfi
         BObkpK9CZsuQj0v/flFo6mJeQTtpM6H9UtNqDaNfGkpywAFl/hAfnqM/Z91yxAikQ+gZ
         Q3expV1vnH51NpMgCjop6SQlPC3EJ0I5Ip62Pq3LRbp+S1Q9LI7CeUuFeNHXCT+FHLKG
         opZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980019; x=1797584819;
        h=cc:to:subject:date:from:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvbSG8ciTfuSSg83g5thIrrXeJHnl6W0+d+rCBXCXmM=;
        b=bl0mis8czVfUWc/VN7Mw4ZgmoifJNFU1eJkRwBOKKNa957qLcs/ISshwr3Z4CwwPgD
         FlxYWcgxeP9bqb0xKGPfENZI/VwlseSPULd8dwjJtUW/u0nnrCziu7m8a0CWiA84i408
         tYxu8Io3F3QLNAz6pCeOuU1o8XvN6olWsb/TOuu7ARrN9mXSsgk2a7ysi6oUArsBkqO4
         22dDd4gvXtDHobK4NDz4Fe6nwFOulbB4+ir7amnXMD/XwjPQEJgS1LwizgRLdjrtmNNb
         wOIvFtLiiQkUz7wbVvkSWr/fdCr5QeoKhcz6RPu2pb8RfDQjmKFjNK32h48du0LU9n1D
         7kAQ==
X-Forwarded-Encrypted: i=1; AL+hErHD8cUc8SY9lKS4hZIguojeDwUoB5KT9Pyg86qD5VMbbGw7c8x9nmiw3El7WRL9W3sy2ZVJK94DV9XfZsOw@vger.kernel.org
X-Gm-Message-State: AB4q+uFX6ydx7ICyktNTDaSfgYlbllaX7zxzMKFFgjTnOlcHt2m5fckj
	T6CpHoKZifGxYYz7PGon0O+BHERsaZScACZ0IuhRMS0bWoi6I0+AlMYx
X-Gm-Gg: AZFdTZf3sNFoRLUrhyWubKpQ2oS8r5PLg33Mpozz0JjC9WerbLZ//5tI3d+mYArNLqe
	FX8ZTEGSt8ksN2JoTeTVan/0auUaeIfMjOCae8l/R8WNpiC6Zl/T1VqHAbuGxE55juhOZBLHyLt
	5ARgrhAkR17vd0qggdSwlYtBpch280M/3XdsEHaU3nR/SoWk3d6N/AqvF5JHS/K3gyUIMrBgiWx
	tqGf4KUuAQI8PLEgQYEghc3K4pUkVjPNtAUyENzoJfEvZ0bx/Dd5X5M+j4Xy0DIcfvXDXRX7jPf
	8l3B9vCAglC31Xi0C8kEVxgWrrhnScS+OQktXV4RoWiS6X7qGdJVF/pjeDIIey+UIZfhvsxqZMw
	6jWI8cYg2h/oj9LXecKxuHyS4kHoCEwcS9H8MTJ6R0atV46tnsTUaIHXxS1ZYpoGTgGQ0rGR9QK
	CGK/h5vPpO81bm9KdkrMr3DA6Krl4HaNfXkfW8lUYDF2GmG72/plBQ+OlZX83bR8vbwhGARaqKh
	fUiFOOLl+vedKe62GqD2/S0arFLLa+dRKy8CQW5Diqpv+T6VqByoMfewmB6GnuQL5UbBD0Avqt3
	rW6HJwH2u0f6eeZblyxSmhGl7RCXBwqdzpJCGGYE+oo3WvyW98B4amXFZEKL
X-Received: by 2002:a05:6402:2810:b0:6b6:e6a9:bf45 with SMTP id 4fb4d7f45d1cf-6c168d61b23mr1399183a12.5.1796980018839;
        Fri, 11 Dec 2026 01:06:58 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a3c9f8sm521199a12.28.2026.12.11.01.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:06:58 -0800 (PST)
Message-ID: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:55 +0000
Subject: [PATCH 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery, support wakeup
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
    reset. Reset it whenever TCPM enables RX, as the downstream driver
    does on every attach.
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

Vladislav Poplavskiy (4):
  usb: typec: qcom-pmic-typec: keep the sink attached across a Hard
    Reset
  usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as Hard Reset
  usb: typec: qcom-pmic-typec: pdphy: reset the PHY when enabling RX
  usb: typec: qcom-pmic-typec: support wakeup on attach and detach

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 34 ++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  1 +
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 18 ++++++++--
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 36 +++++++++++++++++--
 4 files changed, 84 insertions(+), 5 deletions(-)
