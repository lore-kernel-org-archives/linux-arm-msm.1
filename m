Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347398;
	b=KoPULmcS9HZeCUlGRxUSggtmBVgMXZaLkoYvH/KhHK4M5rsI+QyAJEIjPL/nBEWVCof7
	 odgjg9piCsPSMurQoJU+rR3kchnqIW28SRMYKg63Dz8bdM7U7S/q5OO4LQDg98MW4N8P/
	 a1qEm+EObBBDFiI09WOm+Ay6do4twrFGujTMThLWypWGZwnxLLpZ87xzbpJ48yrCkhVxY
	 xgRHahEwInPDs74e9iW0IBxeBkjg0r5Dil4p6Jw8tZV79LFgRZXWXdzI+7zeXfTTmDIwb
	 pLI0zXiZ5XYwwpQCnt07yiLZCk4MbjiLUyQO/K/93IQHTgel9k8tv2tdSi3WNJveUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=0m9bsjLm6DSAp1NvGi9Wz6DZuwxn+JBIOl/2yQYJV+A=;
	b=tnwPqf12tT/RHJCZ6RCnUkYBuHgIIR9TmdKI3fDrBAdD0MJhCIrF/7i7JGoXlkZuEOe+
	 9PH0qSyO18ruuuusJOJahLh5HsEIBI75kxRySYTMoGJ9Jzg8cXUi0R/4pgHOmySkSv3Fc
	 ZDAMT1mJNokLWmwKGCzl6vhQHJizJ7QAtjplzXywcTG85trdZEBaMM9b/4a3EnfKqJvBN
	 q2ZPDHuburL7eQhcHX3rmGHlW0e1hbpmV2/TSb/XA4kLA9tnUX2OwbPidUHoAII5XYmHi
	 rBm2M0CpAOtGRBCFStGzWyPcyEOaKCCKTUlb95RDvJMZe23omP79qABkkT7Ow8VJ3jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3KJ21Pd;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12F7606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3KJ21Pd
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c554563b826so174412166b.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347396; x=1797952196; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0m9bsjLm6DSAp1NvGi9Wz6DZuwxn+JBIOl/2yQYJV+A=;
        b=p3KJ21PdqWh7x3GCIa8K0Wg7sjfU823HlRg+MbwAWH0aplKmom9coFxkvaIc7pKf2A
         9GysGXEXE626eVJDSOcrq7wMMXIkE+QqdPFffc/Mz5WWlLdFaATMCmCvedMWmoRDeZLS
         yjCUawM0ohmJ9JNgP5x3bo5+XOJZVGeHfeU7sntZbYcKyK9umskmd87HyFcmStTzQgdu
         nn1wAoXAkX4iqXv4KsssoFGvh8GhLozCr/i5+Lx9qLCtODLIw28+fQYfiYkCOuI7B0hP
         JCQgW9TCZkTe85cZUfuXz1B12co+jzXxyuLILEtX4SYOBPcI6OM2KGwSm77TJ8A/b7KK
         XaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347396; x=1797952196;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0m9bsjLm6DSAp1NvGi9Wz6DZuwxn+JBIOl/2yQYJV+A=;
        b=iP6GvCOqXKZeo0R1caS/jkxA8VoZL6J/9x83GHPy0ozE8kE9nM068KKApesqDRp5vb
         aypt8bgL6pau3pJr9nDQVuQ3hlIiax3fEgqL8fotv08E9UfFQsnwc47k993Um2z1nTPv
         Z+YWaRLsZ34/aUQTrz2llZ0pyhhBhE39KM3DZyayOB+6B2vtBkI3+Bmhg3juZrS/1/P1
         2ATlWn6MfGFdDptXawfx6DUZttpNkvNMjG2gCBUeyNmd0wMcSeAK6U4sjeK1uoIMVbJJ
         ZtrUraJybRjpvL2JnwRR0TkzWsnhmKpdiVNY1HoT7fyzXck7eOVaXUWYkuTUqds6w5cD
         aEjw==
X-Forwarded-Encrypted: i=1; AL+hErHIxYdFfcoEgyj0yPt4+099Lm/hi18DwDLyNhX9nvg84sqnTMTEkP5AMP29qDnc/cxeRFsfg10NTTg+VCNA@vger.kernel.org
X-Gm-Message-State: AB4q+uH0V4A2OhWumINA3P9Ijad95yiohESv2EkH2OOz8ffquZGLTQRe
	VYGNJIl3abYMQ1Dl1P/lmE8YficILmwAsB7UpFV2whCiLtq9egC7F/Qa
X-Gm-Gg: AZFdTZcTv2fpNjSYmLXNW8ldQ05XjC3C+bLtmHXKkLq7me0lv1Ibj9n4FGhN4b68ZLh
	WPrkm+THATE+73+UMd4vip+0V+BbvZ170+lt+kbEUTRV7HlJVi7pcQigBtTJVpm9Ixs9fzf2c2u
	sJCQERF3yWF0hkioVcWrpphRGRApd+91tGDKugbJ4tnAMvKUy5RKQ4fAKTeJNUp71pvuzbdBypc
	8BaFS9jUuV7u+XooPEXn7BSgcGz8IVM6/e7yCT0cAY8k2XDh9/VK81zTeP28ptP2CWBYdhXmIjd
	xZjwQQkIjoENogzOWe9zooNGm3bGy1WN6FNs3lAtLe/PmKJBoQCpgSQud31xqfJDCGE8lIjm+iK
	vVj8yNDpwvgqYwRAMXtQcOcp/Td/BgGdPzanwZ0EFdG1U90J3aYrmRKM9lut7Tkqa+8YR81Zv+h
	JghXroteCZ0rPX4QJPNT48IzCeyOi87EvZ1/Sg0PVvsqx0oC4IU2oKtoH0uEKjtxRMS9AmkWXrm
	FA3pY+8d+9D0SxBZcImbVy9Ag3TkORI39fuSOvCmXZaM+XKTl3/b6tYTG/k3KGF06+V692JDnO+
	0Ly56vkj2EnHzlYj3uvQN1zRfi8A/VeiQTwzC8UdDd27SPjO4n7SEfGy03QvEQuuoq/k
X-Received: by 2002:a17:907:728d:b0:c56:5a5f:fa38 with SMTP id a640c23a62f3a-c565a6060a2mr186336166b.14.1797347395920;
        Tue, 15 Dec 2026 07:09:55 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d6bd9sm70364766b.82.2026.12.15.07.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:09:55 -0800 (PST)
Message-ID: <9c52174b169215a8db0b2fd4ac822e543b808814.1797346316.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:46 +0500
Subject: [PATCH v3 1/4] usb: typec: qcom-pmic-typec: keep the sink attached
 across a Hard Reset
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

A source answers a Hard Reset by taking VBUS down to vSafe0V and back
while staying attached. The Type-C block leaves the attached sink state
when VBUS goes away, so TCPM sees CC open in SNK_HARD_RESET_WAIT_VBUS,
moves to SNK_UNATTACHED and starts over with a cleared Hard Reset
counter. With a source that ignores the sink's messages after the reset
this never ends: VBUS cycles every 1.5 seconds.

Set EXIT_SNK_BASED_ON_CC, so the block leaves the sink state on a CC
detach only. The downstream driver sets it for the duration of a Hard
Reset. TCPM tracks VBUS itself through the vbus-change interrupt and
already handles VBUS loss in the other sink states, and an unplug still
opens CC first.

Seen on a Xiaomi Pad 6 (PM8150B) with an Apple 30W USB-C adapter, once
Hard Reset is actually sent as such.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7..97eb45259 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -670,8 +670,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		goto done;
 
-	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
-	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
+	/*
+	 * Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms.
+	 * Leave the attached sink state on CC detach only: a source drops
+	 * VBUS to vSafe0V during a Hard Reset without detaching, and TCPM
+	 * tracks VBUS through the vbus-change interrupt.
+	 */
+	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC |
+	       EXIT_SNK_BASED_ON_CC;
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
-- 
2.56.1
