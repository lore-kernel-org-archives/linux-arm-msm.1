Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018312;
	b=ow+FXZwUoFV1dz6NXPOoNL8RauO1bez0u3BJocilaprK101y09Q6+KTNhTDDuAy5z+YH
	 Nc6zRLQDWIR1E3ItZNjhaecIB5KtuYLQnFtocrdAUOLJ+faj56JeCTs2pbR+oqdT4fmgR
	 2hbc1I3TbK5JB/fti9T6bCEnijEcHE5r24E7q/Khy/Qdu04J4G30EiX5Mh1EU+m4aNMTw
	 pICjW2YSTIMQd1qpDje7Z0bfY4Vzs18FFCZtT/n2LxmLjiK9BTcfumRb5EoTYqtcr676U
	 1od/waFfqcvVwsahXeCF3RHipPK5upQNt3E9/dwXP/s2IuAVwJggBNY0eQdAdg+wA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
	b=zT6+bFV3km9M7hnqbaXbl+t2Y7GDjn83zrv9Q9JVuf389oMe3xPp8IOOjKPZyfQm4bTt
	 E6QUKUFTEfaPCpe6Fx8kf1CKRL90GMr30G7UPGYz4nvykrtrma8HNQIWf+lZph8EQdErO
	 YEniaACXQ6eVk/QyWCNz1NOx2Z5GFJCSvCHb3XQcH3pL5sxj7tOnf9ibrrF/TO23+PrEw
	 NKcjglaAHPJ0DDWODjD2bdAiBqphCms0GkgZGLL4yvMjxkJ7eUnZ1VAkbMPRdM/d2pfcA
	 2sh0uKSL5gT8XAnadHIwZYH4dFrLEQGVhRhbI/Elx2d7xba6wzIEy0oeE+3Vf++vzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D63606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D63606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso12589605e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018310; x=1798623110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=iSOWY2gQFB7jxs630Y5qydRSW8rljXAz+m8bVYJPZXXixzm6hYKBFIXonumFdeh36u
         eejs/VhMuPtKd0p9HmreWy4awvRQUgecHMmRttXkwKQA6BZyGW/ERgoZWoRDrunXqDqN
         VRGXxqSqDboddcohzZuc2mRFVqIpo8kwa1OTQGgm5kmgXH/xJgF/aCi/RHHj959E7wBG
         wive01R6Ddt46igR2D6gORyHSrcokXcRkmWSCpZAhdOEZHMB+VUPBCc+IhPISzrT9t+F
         0oee7bB/bkE2n8bP55N8uXz4YaBj5aY3ChIY10yptPDkEolkFOA+v2HywUPTmCARjSsU
         VWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018310; x=1798623110;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=Uz0woLTjbnqP7eYDPn1UWBowYaqddBhwmSUDTPX9G3ukXEOJBQ2mXdAAaVaS1GIyj0
         XCvzzZDLpV7Sb4vT43PMeOx+AHtWr9jxHsWb7HbcQ/kD4B/e4+T2yqLvwDI467rGzo6y
         4w2Kkasuf6V3Y80t+MF2TIqlpkPUanm9dz9YiuOaZXu4ZYV/BqhIqvw+SxBdvW4H0V6J
         3rVXj0mjwV89kEMF6wTuiFUyXPNAJj34xA9ExXy0QJaW93BRLeqn6vb6VrMd8apYHaYs
         z/OArKuuZBHxJnM+WLBxx4f0wQsn50AyRWVCwmFnTROyH4mwCixEIqQFURLte/hAeL4f
         k9Iw==
X-Forwarded-Encrypted: i=1; AL+hErGRzXyLS3BymzUusTtg0vC+2kLFf6x2/0fYky5KizIL42sVJqM7fE89dne189ue1iHkkKnXkuNgK1AxVWVb@vger.kernel.org
X-Gm-Message-State: AB4q+uEGSCUFMZ1zKJ8ETIRwL1OzkpsFIi78nzgG4F696GpyAjvYF5NB
	goTmlt72qiARw5sK9XKS0MpDA1XxkafCr1pe5OuICzB0r12zLppC3re4
X-Gm-Gg: AZFdTZeiA45PZqng148+On0CFwdrewtb2EvXQ4rBLEEEtUKUlo0NMWuhwa1u2+B+7e8
	tswskN836FatYN91w9/ah5myLTHXaqM2WOv1fg+uSvXd3s0G+Ekp1GI2Mp3d2aI0YiRRwfrqBN/
	NKvUPsS0TovjcoCV6qzT0QEgArb7NnLHoouDVc1G4z58DV1c/6OUHsd5674aGRbRJL+jpow+pXy
	w0C0fDu5sE4zL3aN7+lNyLDWTAYDApqwPSoCFCoIKLY6GdaqNeoDn8xBiags8HFGzMeuwk71DDe
	ZJp3VvdoHJN7Ce2gCMnN65quARpb9JloWhkflBgQc4iLV9pu32cnP4yzjgEnpMaRYexxuYHd2m4
	pjzNt8v5s/awP1kDxM1lkBgYt3OinwsWr7LOMf9t7jEDU2GlONsxaZc/JWS9CM21fuiwLsQ+bhE
	T80KeidDLTm1KxjiGfLqk//IqRwki1sEMdkr6DiSM2MOXy+X5jhpf4u3gYrtq0ZjZpZTS06SUHN
	P/UctFtrfyMCutJY8AiYmhXX+SMDCQohWFMaZtx0IQ411V1vOvMXeVZGCsZE8DYseLcmMbzpPOx
	7g0KZ6nm1j24aYajkZ7+QqbQtJv0SOAxKThUzxCfp6TG0m4wW2n4eoE2e4t40K0HcV7KHO/LEdo
	Vh3BBM9wHxDCZhlYORxIv8tlwhsJlwd14iPsAqj84CYDCSgZJBdnYmTIQznCULSCIujsSqkOUNC
	oSRfUHNyX6X9u9NogQPXuX0DdDf0vePMd9J4YmxYASBMUZW6A3EjvcafzvaggM0R13HBOWZIUrD
	2vharbcccQ0Rw5lv8Q=
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdcf8be5cemr88322505e9.10.1798018309940;
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.17491054554636592651@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] Add OPLUS OTG VBUS quirk support
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on linux-next next-20261221.

Changes in v5:
 - Address the sashiko-bot review of v4:
   - Handle NOTIF_OTG_ENABLE/DISABLE only on the OPLUS-compatible quirk;
     other firmware keeps the unknown-notification log.
   - Serialize the OPLUS setup: enable_worker holds battmgr->lock across
     the notification request, USB_OTG_AP_ENABLE and the initial VBUS
     replay, and otg_worker waits for a setup-done flag.
   - In otg_worker, recheck service_up and read otg_enable under
     battmgr->lock. Bail out of setup if requesting notifications or
     enabling the AP fails.
   - Track a pending-notification flag, clear cached OTG state when the
     service goes down, and replay VBUS only after an actual notification
     from the current service session.
   - Disable OTG VBUS and AP enable in release_client().

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - Patch 2/2 applies (0001+0002) and compiles against next-20261221
   (qcom_battmgr.o, clang 23.1.5); checkpatch reports 0 errors and
   0 warnings for both patches.
 - The quirk itself was previously validated on a OnePlus 11 (SM8550,
   salami) running mainline 7.3.0-rc5: with an OTG adapter and a USB mass
   storage device attached, the port switched to host mode and xHCI
   enumerated 058f:6387 (usb-storage, sdg); unplugging it returned the
   gadget side.
 - The locking, state tracking and teardown changes added in v5 have not
   been tested on hardware; only compile and checkpatch were run on them.

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |   1 +
 drivers/power/supply/qcom_battmgr.c           | 120 +++++++++++++++++-
 2 files changed, 117 insertions(+), 4 deletions(-)

-- 
2.56.1


