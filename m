Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798331604;
	b=roCMU1qk7vMlCx+kc69RosSDLuQPS4HB5Alw/UqX+2H1m2oNjE/wbfPsa/awE4n1pnkw
	 5NyE+aWOudBrwNAx0S5Tmu6EEmCiKpaidQQ+AYI/IjWnLY78ZFphrtBbymGNgiSDSXuZm
	 ZArEXC5K7eKrhiEx1ShfWViyZX5B4x7dBeLKIrZyi2ZGj/IKV+Xa2SeA5Uq3+YqpSktTK
	 fufqoHsqvN384uCn/h02oFIsjD4yATAmGE2DhwwvyJq1Sl2NuQ5SPluZYmDYmSkBL8YEk
	 HXBGVivPlIqy4tCv35J+6OVX6ielPA0FX6OYqCSXn9DFuoNJVOb32+WNnqprE9sNe9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
	b=3xzgsu4ZcJn0M5If6GcK3Simqb9884ubwlCoonuqZ21qIR5adDTd/m5ZQBZRWIVnNKr4
	 7feDAwW5J3PAhyOLXacIF6T/tnraVlfQn2ahXIG7AFYonf+pkXVbO/nKQZbUkuysFO20b
	 UUyH3DrpMDohtuL+4Acria/833lEWC3ttkwYsqn5YYdSnbv1iqTiKlNtzjO1Ef1zBu2Px
	 H0sWppDBoF1QCpzuAVWSb2z9G57hXuBzeIZB5LkZYeRDJoUIbFgEKr1MAh+rOyOc7rbqO
	 +vQgMrIKpWBbOvkqWgiGmHNjG0XxWwdf+Cgq5o4fS4NtrG+du4U/oNixOjwGuKqpzkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qPPTx/A8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A91606A324
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A91606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPPTx/A8
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5ae7750edso3279765e87.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 16:33:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798331602; cv=none;
        d=google.com; s=arc-20260327;
        b=VSWa29qNnVFH/OB1uABz6lVFLlPV+DfffbWYSHC11tUMP7XcQayyBl63kqSiasVU4E
         fTW0DDkYDsBNB7mwysFSnmuaxwLv/Bya9nYPWify1W1N/TOWEUcx7zocG5CdePhDUcRf
         KWQgvsiirpUloomlxrraOMO7Sd/BTH4PrIeUcYf9WsZKUset7vLeh6G6GajkHQrRolQA
         frFck+GNEWal4RfyD6spG0lmsAKuGvrM+Qud21tGL1U3V33zxKZPMzVsD86V0SAjffnb
         Y5BOaxSQExiQCQVVl5pKKlHmAp8i2Z2KWz1xRaSUbtgu6sZuOJXSA9Y3N+JIFywrmN3l
         tQOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        fh=l9fR3zHYuJosZN5SKgdIRRuwca+NklEk+qpZn7WyVAg=;
        b=h1l9oH0bXejtj3GrI4nQQ3flr1N3kX1WxvJX/9LCF7AAEs8vx1TDlCHjdzgR+jaSo3
         3es5Z3w2uvLnx5sx6Yx4hKbHwoSNZv2M319yKN/jkgrE5q6QDavSVlEHPM/jnaKfAvcK
         Ke0sVetmUw36UBtI1JEQtBLcOfBjiYfEicHivmkJAlGJmqhdBudXPOQPJzpY5TJGAIaR
         XSYCTamA6buquWLiN6ci0lLoDOp9dnghHOmFsnygiQXFprnofc5qYtDYfYCVew9cO0wK
         4nGhdO0TFjlKYzx7xydblcvTaCVWsDac/ygswKUXe6TQl6wf0dwolr5PV2e2E46e1DZL
         OaDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798331602; x=1798936402; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        b=qPPTx/A8O82Zq5XHoSEMXMHjmC2gF1BbaCwm8gPYcz47XEu5b93mb41+cqCqa6USIo
         uztQ9smPFo85EWtHtmGV/JQHtT59guk4Bro2BzcwEsc8O6yYq1Jvs1MkfIIeIDev5vmd
         T+vdvsBP8DMSvNGAZzNVdaPp0AX8XV63i7l/zS0lfIewYmg/1B/0vj5rdgBYk2iEr67j
         WQTNMo8Uicg+8/L+Tm/wLaQ03I6gtkkZTLGhBO2UzqFnDWVH6bhtzD6ezK8HpPPswrLQ
         3lv7GJkyUnqFOzVYoS3/+FLDvnXPKjJMl/sLKhb7xGAfUn9aZu1AzV3hBf8cDuNhs1WG
         8gBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331602; x=1798936402;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        b=mQJf0vpswYNLjrEGw/Vm2Hsdwp8qlXxTQByxXTFpV5LaWZ2yWlkajKwHmNYGGIa5RV
         hE4udgw4SUZIj6NceItsCaCBhEsk9NjoFTQ2nGsKHLnnj/Ly170axWZXN545gzOKdW4F
         2DNisDD2nRzwP39h1boPCngXiE/CnzLWydbHHG1U2YhEPj7uVrvG2K0os2tSq4rjSXe9
         w9m8a64jyQE4MQiR9SwiN9XWq59JPucII3o/miWi4cDuFj8Xy80uL2/YYPkI4fU09QZL
         64hstv4jNyQ0iJ8uz3GBMUPI1hNabyt7qaanU4r4fuq8SuXrx00cfa8/L83vQRjFfK9y
         ogdg==
X-Forwarded-Encrypted: i=1; AL+hErGfjAJOJdaIF7VZsFqQHO9yqYCbL4/gfPfOaRnOS626rxz8XQ/qYYGFWR3HXXW7xwi4ybDgIlPq3PwDj7JC@vger.kernel.org
X-Gm-Message-State: AB4q+uHnltyigHP5vPH39cC32M8khY//i4QLMHINOv0UvsvrZe0/TYHL
	PGOc4cGqBsX0ngZUyvGRWzS9iKmRoFozrpqyZIxYLRG/rsj6O7fqCIcKCR40lbLXT6dl/osJYep
	zloptcMXJu08btcP3uWUYE1vtf8KJR9ZpOKOiXo8=
X-Gm-Gg: AZFdTZeNitekCWhzGs0XWp2qx4mm1bxtAG2c40KHDR6ntyAYmMfzBqedkk1ARtdrgnh
	sW55Y4OLEVSRzkxu6/9eUymmf01QUOnnOsyVz911tS8VMTfA9G1cCwijSVTXCFMguqrWFT9zToZ
	sUg9EuE+7NYQ/01bUn1dLUBbRhMNsPxLTVQS4IPUGHXgI6K/gzps/Rv+ExEw1JsISheok6Ev2ro
	0294F3QMJ/JMLcyMfVwFVKAU0gQNf3OPzPoYkNi25TJ+GX5QFV4QAxc6p2mDIuSg9M2ZUnmDDrB
	kxKOqFzZRQshX5PH5wFEh3BpZ4DJboWU8xFQ4SPNBoDR21AxO5g79n0AK5rFyI4/N/ArmzeoII1
	s/tKZxFKL8Mm/Srk5h2Uv7GvCnMEiW4/DYS7gZsy1bwYb9s2MT/Cv794EPx56eRshrR4Ii/20sI
	2VtgKaiY0d046aCX2x/3Oi4RlOR3Z+y3X8SNuUA9/oOQNwZQGfCA==
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:306e with SMTP id
 2adb3069b0e04-5c5ccbe324dmr2241303e87.2.1798331602055; Sat, 26 Dec 2026
 16:33:22 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Pino M." <piinostudios@gmail.com>
Date: Sun, 27 Dec 2026 01:33:11 +0100
X-Gm-Features: Aa3M54pBETIq1TLXaQooKAoctqQ8jsB49ZSqGfDHYtrerErwnG4FiwEYungSRd4
Message-ID: <CAMSbv=78da4TBE-Sjn8wS-b+fNtrPFnRNWbQ9-Zc1GpO1c24TQ@mail.gmail.com>
Subject: [REGRESSION] i2c: qcom-geni: 02d9f7b8324d breaks I2C-HID
 keyboard/touchpad probe on Honor MagicBook Art 14 (X1E80100)
To: andi.shyti@kernel.org, aniket.randive@oss.qualcomm.com
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Aniket, Andi,

I just updated my Honor MagicBook Art 14 Snapdragon (X1E80100) from
7.2.11 to 7.4.0-59.fc46.aarch64 and lost both the internal I2C-HID
keyboard (a84000.i2c, 1-003a) and touchpad (b84000.i2c, 2-005d).

Both time out during i2c_hid_probe_address() with -110:

 geni_i2c a84000.i2c: len:1, slv-addr:0x3a, RD/WR:1
 geni_i2c a84000.i2c: I2C TXN timed out
 i2c_hid_of 1-003a: nothing at this address: -110

Looking at the qcom_geni_i2c tracepoints, the 1-byte probe read hits
the new 300 ms floor from commit 02d9f7b8324d ("i2c: qcom-geni: Add
dynamic transfer timeout based on transfer length and frequency"),
while the device actually answers after ~496 ms:

 i2cget-6833 [009] ..... 524.783092: geni_i2c_bus_setup: a84000.i2c:
clk_freq=400000 clk_div=2 t_high=5 t_low=11 t_cycle=22
 i2cget-6833 [009] d..1. 525.091211: geni_i2c_err: a84000.i2c:
err=-110 msg=I2C TXN timed out
 <idle>-0    [000] d.h2. 525.279880: geni_i2c_irq: a84000.i2c:
m_stat=0x08000091 rx_st=0x90000001 dm_tx=0x00000000 dm_rx=0x00000000

Setting I2C_TIMEOUT back to 1000 ms via ioctl on /dev/i2c-1 and
/dev/i2c-2 fixes both immediately.

I also opened a Bugzilla entry with the full details:
https://bugzilla.kernel.org/show_bug.cgi?id=222489

Thanks!

#regzbot introduced: 02d9f7b8324d3a09b01c9a4c0ab0e6846e6691dc
#regzbot link: https://bugzilla.kernel.org/show_bug.cgi?id=222489
