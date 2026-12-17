Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508758;
	b=V3fsu5NYBqf14xV6zgoimsvlY0khcPEAKEF3axtT00UD0/t9K1pSHKKo9i1yO+T4DOlw
	 LoyU7cluvmA57+8LJ3URUJCQBt1M45CigZtbeb//Bh8yQQ4un9QMwF3o5gH/xpjoXVpk7
	 gyAWPRXdnrpLbdSxTWPgBVaJor6Sw5K36NHDx5dy3fztXbwUj2qmkZ1pY8AhU9xiHokTy
	 EWhxduQqhFIe7pgvVRtYKFm0VECLk1CbE9GrWTwjEa33h2ZZO+nJb1LbmHmRVtLwt+MHI
	 WFFzCbv2gK98Uk9B9lZxdK48NJUyZRNj8s5J74W/4JsCoNUBnLrSi9cpHIi21gua5zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5btgTy49wfn42HnDDxK+7sqYBywQ9ASbTl9AVl2xXjs=;
	b=NLmu5LLCRuamhQ25zsieh0Lfl4L2CWaGl90ApOvl4uEMGfsd5KmLrL2fszZl70CtxUqw
	 xzMZ0LIpJtpctH2jdLXfss84nC7wswsz2tVgK7mhushnkIu8FzpqC+xgTR6xfED4YkaXj
	 P/xymA/SFOYC0hCPgSlLhlKOAhgC5MaAvP5m9rginoMbHfH6zEv/VUlZii32J+XzwYP2+
	 iYetTp4HYhxLWwZZtt6RGfdIJZLMiXxJ22HPDpGdDvHoTxG2f+00XaGcfbcRpUVPmDwIL
	 FSqvOHDRQ5nRhERHar+15zo/FJINEafixubfEfiIWJb8XY2hvBcZ3ZaBH1EyyA4UFNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeQepAXJ;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD6E606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD6E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeQepAXJ
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b0803169eso76968585a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508757; x=1798113557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5btgTy49wfn42HnDDxK+7sqYBywQ9ASbTl9AVl2xXjs=;
        b=FeQepAXJKJTmaIKZDYBjsoEUaNP2VtXAOrN8lj/34P0ham6Us+opqHV1ytqwFXVIoG
         b5Zg8GpkVkeIeAldE3Xj3uHs3r6u+CgURkMU0Am4GvRktHQ3ekPeGnKfebloZOZRV26A
         nybfV9i3I6h4YHlEQYPR7pnBiZnl3HUhZu+0llOfSPjPpmVyX3lkCXa/2N9RDXfr/rpW
         sa+RbGx5hD5f0ZCEYEPpfsBPCUul/FPn8ml5R82OElGfuZ63nW+bZTeSQiflQKgUFeEa
         cT6HA+4X3uJEPVhrsxRAReiPIOFJNeZFworDZPWJoG+K4K242S6Y5T0xrWyWGVzud6C0
         y4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508757; x=1798113557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5btgTy49wfn42HnDDxK+7sqYBywQ9ASbTl9AVl2xXjs=;
        b=C2mKsDxxKp7+bj6qWQGBWu4gNYQB5TIcujxObUeTXIEh2DYumj42bYt7VZS+G5sAT6
         nbllV3yPbks1F7Aq8jdwg2u2KhHyR5erQBfKyj8tTJyJdFmiZEYPRvP49D3+SjGuBx/y
         l1spPs/BRfPY0ggp2DQeTrmaapXmMBnFsf1nVQWR8yHEYOVangF0u/88VRMONfKSOKwl
         La6B6g00nQvs85p/aNvawyJlri/afj1br+KKyy5NNEKxDRAcN48GhV/gKy0EstfkJg4h
         Q/ynAYhCi80nEV6N3nFpd+Jz2mSN+mURX2zmlUietTSfbS41OzDYgy03xLqAHScmUTHi
         ExgQ==
X-Forwarded-Encrypted: i=1; AL+hErHlsA6cNaChytW7YIOHuIhJXZ6KFqSeIqro/KQcv2o07YUAawH82smSqQ0R6KAJcsXQAVfuB2uPdWAe212W@vger.kernel.org
X-Gm-Message-State: AB4q+uEp7/QfN36lqHu0L8AHALtmBi0a0R970HV4jC50a+kGgyBXET5T
	9SqFpxIknaP97vi0Rcj9HBmIm9Mo/NCiO8zwi748gjUJLp0e3yxHGIJ8
X-Gm-Gg: AZFdTZcoh39fpahGcBXk9veMCTtf5/A5K7o3iWbPMu2daBpS8NTDxtH/Ixh0JC/N8w4
	bnUtV974z626iKOAictLvYHR3TgOn1YX3uj+FBgnycJ7uypohievPoJ2QBq5tpol6owbusDHoW2
	2Ijw3ou4rqxXGM5xbOh0ce1SSWYobUGOV/MDWYjpFqpRcsppcxyqhcEFnqAM0x8VRAIKS+/26pc
	3wfsTbamDJAD/95ogfdM3m7gEONqo9GnXl9Cz57qBUWZ70VmTq3JIIXjwYMnZdJHuzj1XbdjGLZ
	34QwDPtxxmPa2tf/Kc20qz15DnI+kEYmxcHS9LfjxKCsUsfTdXknuoTYxMJsOBvJKQbvnYVuwRN
	QM8avFOEmDQ1Fc+2Xdi8x7ade2eLzuknDMeZFocwHxIdoKXOd6PME2yH4d00NANLs/yFTtKK3Wp
	SBQ4XHZmqzFUcvDm+YEzgKhx+lXS5MU/GnExQUXAFG6ALxTWMW5BHt05nniSOgCKHqr7nuN80hR
	k6UvXz8sos91HzMt01zvMPrdHuCVm4whSDIgTMsIc//8JI33Xk+YUc3ESQHDbq0faGjOgvFSgLN
	rhOMDqyv18+R69Pf2NeBqtzCZQ66RJAu2BQSri497yaBY6P5tTm7w0uUqjKnB0CcZyALdd1kEsN
	/xOeZ5xSqWSadmh3b+OlC1yya/SMM1A==
X-Received: by 2002:a05:620a:40cd:b0:944:192:85ef with SMTP id af79cd13be357-94f10f576cdmr275682885a.22.1797508757077;
        Thu, 17 Dec 2026 03:59:17 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3fafsm42699356d6.13.2026.12.17.03.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:59:16 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Thu, 17 Dec 2026 16:58:26 +0500
Message-ID: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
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

On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
hub. Before CC debounce completes, the PM8150B can report zero in
SNK_STATUS, which the driver interprets as default Rp.

CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
check the PMIC's attach state and report open only if it indicates a
disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
Changes since v1:
- Check TYPEC_ATTACH_DETACH_STATE instead of always reporting open
  when CC_ATTACHED is set and TYPEC_DEBOUNCE_DONE is clear.

I tried handling or-rid-detect-change. With no cable attached it
fired about every 35 ms. Masking state machine changes stopped that,
but TCPM got stuck in SNK_DEBOUNCED on both attempts with the hub.
The PMIC reported debounce done with SNK_STATUS zero about 130 ms
before the PMIC reported Rd on cc-state-change. I kept the existing
IRQs.

I tested this with the Hard Reset and wakeup series on the Xiaomi
Pad 6. The hub worked at boot and on three replugs covering both
orientations. On all four unplugs, register 0x1509 read 0x01 and
TCPM detached. After a sink-initiated Hard Reset, VBUS returned
after 0.85 s and the tablet negotiated 9 V at 2 A. None of these
tests took the new -EBUSY path.

v1: https://lore.kernel.org/r/20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |   13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..ea2376e68154 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	if (!attached)
 		goto done;
 
+	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
+		/* CC_ATTACHED can still be set after unplug. */
+		ret = regmap_read(pmic_typec_port->regmap,
+				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
+				  &val);
+		if (ret)
+			return ret;
+		if (val & TYPEC_ATTACH_DETACH_STATE)
+			return -EBUSY;
+
+		goto done;
+	}
+
 	if (misc & SNK_SRC_MODE) {
 		ret = regmap_read(pmic_typec_port->regmap,
 				  pmic_typec_port->base + TYPEC_SRC_STATUS_REG,
