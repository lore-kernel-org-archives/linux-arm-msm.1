Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074412;
	b=Wzay/mhNslCB+yMPw4kMmLhfidNi+tUSpUt0IiD3u/uA5t8vFOPczpax9svFIhYSJXG9
	 JxVBdpvxXboKHjlWZuvGmhBJE6DTOYjLWJ6w7KJCpggQjebeLCeQDhSTh1I7ZSHy7I0+Y
	 2SDhsvUi4Z2p3sEYRFpaXrzN2jWRt1YK44SHAtNYjNmYkVpH2IUokaaqnS8umAb3pSWF4
	 4egIMij0JwaXvDJjlMTprT2FrqeUhI2q0L8j5cDqaRroI2OrEF/77rSQ+o/M1YoZkECHz
	 WrVbC2eKTJCVPt77yqd4sWw4AdIP7aA2lUIkXBGUdIxbyYpGb1EZL4IUmKGYaz3JMgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
	b=3I2mtTwbI71nXYdSITbFkDHyNwq2jIilRi6icCN07MZPOQkm+7k+nuPAvw4yPpjOjzi0
	 +0eAwht0pZe4aX29tOYnrIE4iufDXrRf/kld4CkSvenOEmBK8L+PTNtmpCgeumOHc9yd2
	 zuBjtEZSIUjJ9VpZMUs+uokysW3nmNcYRsouwZiBdXLOcCwMjc4y7UIJvZzJI4rNxnD/Z
	 fAipP6+3UXTVMqpLeitkFX6uQDTFaiw9s5gGb3cELzuhxzl/O7u0WmY9H6EVOAxAEjlFw
	 /Zo4C15+A+dtr4R93rko9o5ChVNfydphLerGG8eD2i/z+4mLcXm9FGEdezBwzWha0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrEo2Z3U;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F6B606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 11:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrEo2Z3U
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1108186b3a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074411; x=1797679211; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=YrEo2Z3U5urYYmeTj0J8dl2iGw0jAKm0bTWVEqQk5XMmC33JkgztcsAufrW0GObIoY
         omEa9bM0dqtS/Mh4mu9cc1WPiPS6k2+9pl1cu7AqopwUDyl5hDD9iisxHZH8KfmBGACg
         tgx/8rCNBTtpHeZnH/MnZGsS1IbUgGc28mX97XQrptyci/xq+EcOEb1V7TQk2hPVwj8N
         32jl/ns9YW8JpNKk3u0Kq75HbL2eiLDr9az4AOsO2HkQFY3lZUIkPnMDAN92X8L+ar9g
         ImLFpSpQxtZ9sgA+k4pA4aTWJCBTsq55C5XpWsfAX7QaWHTC8o3nxVsdtRd7pEmXkGZ9
         BvqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074411; x=1797679211;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=AyHUg2lu9iNL3zbxNX8nwlRaNl6zo/q5K0YK/ixKeU86JtBPQDQVhJIJry94UbidpQ
         f/D2Oy/j9Xww83WSpc1uOMQdSxgL9/a5LL63/hYt0DPDAKuS0oZVbifMe+yf20MJZWz/
         tnJ5n1Z+5sd0OBbHcrgWnVw5r/rKnWLyv/4Ovatsl6ClsFYfTBOsb5CiZec3HGr81tmv
         FUlvQ6U02OF6zgqcKrFZR2yCfwTkAW19bkUxIIBEcSBPcmo1Pi8PxcyJNYEEHTdN61bU
         cVzBJzeEwBMs/R+prpnymSfZLTsJegbUdBLurxXY4m+SsCjAv7VyzgEyZij5NQURqymc
         ritw==
X-Forwarded-Encrypted: i=1; AL+hErEyWDm3S4hqCoV/4Bz3cOluZtZE2jqcqumb/ZmW8b5s7FVf9hm6ccbFsh4b0l5P2IeslklI5ITjszJKpne9@vger.kernel.org
X-Gm-Message-State: AB4q+uGgqOfKM86oa6Y8UJEWDjZH12WqocEvK1zuv/BhIw7fu05HK8E4
	D+1ZGxHETh98zFIqp86+cgfi3hHml/pvpe5K4Nhpohm6SmOUYgTHWjgB
X-Gm-Gg: AZFdTZcPHrF0w5DdJfC8wGJdRynBNxfXpevCHo1f2QkIZJ4uI6sDGgKLqW3Hnp5+5nX
	O9U6Bx/485MM85qxNQFdwsfpxRqqRm25/pW+U38teRyavZ22j2E67iPEds1ceXNOuaqcI97ep1m
	qda3HvbXfkXUT5ZNYySVXn1I0cfIda7Y2a7D9MFbXO3QjBc3TxMa1jnX66JYGP/f7ACbj7QKe9Q
	k6nvL5ioZCrujY4pzARYXKYPbnfAvZ2aITdVeswHUV6OTXN/tgilBVYuCUKe3bHr4Wx+LmJDIgU
	AujcT2AnrXadOY8ufbUp6y7VjNZlcQZwXYlA0AZb61XSsVPQn0ncUW51OTIsnlH8gvRiXmdnKtz
	rrJQhHMZK6A/DtHX6kyiz8CPmOw2ifufK2K9NGO5MX+JLrYV9H4iuqlfiFHRuJy8sqN9Rtiuq6C
	P+Goq06XjmNpgnUZO1Ijmdgcs4ivT8wK9ZBf43f0nqwf/8cspHvoMlbSKUaMqICO0KPpmwpm60v
	5Q+5Ah6DKbsmva05ja8uUjiqXY9IezMHtCEeHi/eyOHNmBjrowXuEiemSBfkAYsH/l0/LG24d0W
	ZLmOfFcFyZj3STTWKh4i91KJXSvH+ZtoUdKFCXiJdg5BG4g4ouZZnwnhMUo=
X-Received: by 2002:a17:90b:384e:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3b8ea025ba0mr385598a91.55.1797074410545;
        Sat, 12 Dec 2026 03:20:10 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm8141140a91.0.2026.12.12.03.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:20:10 -0800 (PST)
Message-ID: <58ccc345f46ca77b3fb875dcc3e83833b9cf63b0.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:29 +0500
Subject: [PATCH v2 1/4] usb: typec: qcom-pmic-typec: keep the sink attached
 across a Hard Reset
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
index d433fc3..97eb452 100644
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
