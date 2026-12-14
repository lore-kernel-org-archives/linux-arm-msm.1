Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247223;
	b=XscKu6k6nuvdEll12lD4TDvpC+Mah9hF81yNVmEkAHEp21ijeUY0WjQQFRT9aIMZCI4e
	 9UzXjj2DHvsu3+2Xl7C9C7XPShGaqtV/BZy5UPuj6mA9JysCl/fQUr1nRkMU0XWgM/vaj
	 EEGZqMdkhQp9aDEPgOUtDQqcbfIrMWIBDWRpPu/ZZ2/2IzLGBuR8pel6KlRZHYCXE/s4h
	 QWU7oqGDa/vC2H4PQoc1UQmdcAMXu/08MsKieMy/hgGHnohRJcK4xE66YWPwMbc6J0Xza
	 zmEnK0GEDBpF7Dsg04y6JRQBnhl2HeO2BY+aKkw0toxjWNbtEG97z8higtzYNLXi+rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
	b=zxSijBFi9AAXYNGf1CO4qRFvVtpGQ8zxxznx+LIbTYsGUQGFA3LBTzA5+EM7obqEOkXe
	 E58AJxfUJVLP7phv0dgtdeZX8Mq5eKXIKWWhoLOSBC+5CvtV/IflBQYlubgRS3+XiVq0Y
	 jpV8qirw7rXIKzn2GJScwus2KF5OTgjH5yI4z/nNpM4WwxA8sg7ZB+fN0y3sXxiow71DQ
	 71FnzcnZrX8Ya/Qjkyf1AMy7BIggF8+xOlmQWzYOnyThHZN64YnJbXUHcZAx0UaN9BtHF
	 Bjjswtx+DiAk1Mr0sWoXSz5YRkRWyMZSGK7kkAaNv/xIf0MBAescXkqyci8lWfBZMVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNMKlX1n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307C9606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307C9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNMKlX1n
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-675617e81f9so2739594d50.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247222; cv=none;
        d=google.com; s=arc-20260327;
        b=fRduUky0gryJXFQEygqP7cTtrgvxcx6LLOQQ+fshH+Piv/kR1lqofNxrI4NcdCqKmb
         BT4EHy90CBAjC5N/WB3k/2TTzOvOpDcFLPwPPbENjl3xah9O39BwMrQBdUVz1piApGYj
         vT3xTce2ENPtCCbAy9p1xZNTsIkeHuwoQXtgXHjrazkqlHFtGsY7/BvJgX6xp/lqIn1J
         AnhS6m/FXtFhYAzv0Nu5a7G9WCHnBMsDHT59a2mtOy4NwXKMP1s7bkQDe5CU8Jx30167
         u2GcYRDaQxesVYyxsec6wN26VHxr3Q7+GR5SRS83VQSuOtfsqYmobWit6H3atfT0WW+Q
         I32g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        fh=EiDEiiX1Tuf7czsaV9gOJjs9DXOtWPXmKk3tmNzOc9E=;
        b=HXWBh08/otLz2vVw+ghDHVZOCcm3vcQ8ThUJXZudnFicilm+CCZfv3qYrc4Mt50ptp
         fNcAw8j7RprqN65YNc9wj+cXNVZp1TYK7hqur2wlZzrEtP4G2ab6kbNzal8gt6ng+YHe
         cOeIhqjfQUoBagrD+bKhOjgjx6ewMIK4BgZawWWNdQhp7tHFGSstCbLA9bmPx+TO2P2d
         CxkRJTcgCq9YwByGrazORqv9wQHJcb4vP6ubAZpymPyIZU1LLxSYF2Mi6S7oQPoOCsYc
         de83mYCIyj8M7Lr9LPE17iFAP+Wy2zsOOOeym4KkLEZYMKi9FfMnF+uBVa7HRRjjO8Kw
         jb/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247222; x=1797852022; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        b=iNMKlX1nZrPrT4qVkouqxYtwm3LsWep4+82AKHcYl7bgJkzR1eXVFMKZjL+x0Xl6HS
         MVvjkpK2zbg8NnWoh1rW7b3mXGAP9aEp6fV3h6NPLRdteC9jocRZKG9EHzMYcV554605
         n7tZ/J6LztGGmjKHBcYgPD5WnHeW2PRIPqSobM/8Ep3ojB56YouEJwF2FCFOEH+JkIxW
         Uih6sRaiOLWgBVP2GgucQMyuIbcMdo7tNpuNskWWj1FIkQUVO+XajO+8fhLns2C+JjmY
         oyEzW0YzrORurHeXEvPRZZDO1E+PPvcDvrOLNSeljBPp8MLig/OsEKT7oqQtpTJtLsOj
         gUEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247222; x=1797852022;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        b=jrvdhs1TDRBD+Esi4kXeFlOvY5/Zq85U8RmUJqAMuW/yqUKVD+fgEMhvIWKe/n4t6Y
         5ahmjVLmv10pJFLfu13WbQQDrDQ3Xi7YHsm8Q+DGC139z25vl8/++lG6GW7gbtzWhihz
         wipc6jXu3Bo91dF/j4xnOdzOYAMRa8XIe6/QPJ92dldhU5T3ldwc3szl/60NJ1RYy8b6
         W2OH0Au0IKBLMQDaXnMrezVN03Uq3Z2eyhztqq0MjXGjw+OvCZe3vThAfO2RzhFhKQv6
         UviFhUvCJWNwATmK6PfZ3QIjLKBBZOy8dmIlPneoMiefT3qeaBVjYqYf0CjAhC9/bdPa
         YV3w==
X-Forwarded-Encrypted: i=1; AL+hErHG5vFXdaQwxe2P2e1HnodxlwXsgQTAl0+8KUugVtJMBYIm4lMa6gw1Viyx/WiSvP23ols39L9hHlZocYwf@vger.kernel.org
X-Gm-Message-State: AB4q+uFy/cM5BQGMhHCb6ZqPJUEPYb+/UtqEk0qEs5fNiuQR4YSoOALJ
	ub15fzUr9klZSonkevwdlNbucrY4G7TFUZJThyqE5OLZxn8OmTGTJI7H2WaUFsjirmVJe5U/CzF
	VofHz9e1ePu8hkc2ff5ky3a0Q7yGGsvw=
X-Gm-Gg: AZFdTZcFICv9yMWxBqopd0S6E8N4fiKY1IK31uDracUBZIPLx80KiFjcgFmnb1c2CfV
	IJjGxFFIUeR+x3AeUcLzJCaZjeXtKHZvNz72kVkZ8Bn1eX+GUaZ9QYswTd0rApgmjB5kAHWz3w+
	UKR7RusYO4X3dUn2NIvZ+6/q9mVLriugqnVqTluC10d5k7P1heIDW7ICyepL+vC5VC9BjwRvl5G
	NlezoR9edesiPotjQtNqB/s2FIKnzgbesCFquHJNmUEi2R4tejCJ2A6JKQq0Qg4ggCwQm6I5kfl
	imAa/p7Az155c7uyxpoP/gaSrO1qh8ghguda9xOgnwvYe6R0hoPRyeblankHBDQSyGWYx69xeGx
	6UME40esBVifYmRFTfjBCkavRFPmCFp/lYFDHs8FNNE5BZo0AH497/naN
X-Received: by 2002:a05:690e:4007:b0:67d:ba3f:a9a6 with SMTP id
 956f58d0204a3-680644a6098mr2764387d50.21.1797247222072; Mon, 14 Dec 2026
 03:20:22 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 03:20:21 -0800
From: Steve Meek <stevemeek82@gmail.com>
In-Reply-To: <20261213232210.DWr8d%mhudan21@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com> <20261213232210.DWr8d%mhudan21@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:20:21 -0800
X-Gm-Features: Aa3M54rmkVJ7jvyBTLpzsrQ_uCMgaiUaUjwOJ5Pa1ocwZI5kxhamJlPIWVoN2jQ
Message-ID: <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

Thanks for running both of those, and for the self-recovery warning in
particular.

I think your board has a different failure from the D50's. Your captures
are the opposite of mine: db covers wp on both hardware channels, the DL
event ring is empty with its doorbell already at that value, and neither
doorbell restarts it. On the D50 the last doorbell on channel 101
covered a single buffer with db_mode cleared, and writing that doorbell
by hand brought the downlink back immediately, every time. Your device
has stopped on its own side. Mine had not.

On the coincidence window: the D50 never self-recovers, not once during
testing. Left alone it stayed dead until a reboot, through waits far
longer than 40s, and a manual doorbell brought it back in under a
second. There is no self-clearing window on this board for the write to
have landed in. Your point stands for anyone testing a board that
recovers on its own.

The thing I am most curious about yours is what changed between October
and now. A wedge that needed a modem reset after 30-43k packets and a
freeze that clears itself after about 40s do not sound like the same
bug. If the modem firmware or the kernel moved in between, the 512-entry
ring was measured against the October failure, and what you are catching
this week may have nothing to do with ring depth. Potentially worth
pinning down before anyone reads the ring change as a fix for these
captures.

Two differences between the boards that may matter. The D50 runs MBIM
over the two hardware channels rather than rmnet/QMAP, and I tested with
PCIe port PM disabled, which keeps any M3 cycle out of my picture
entirely. Your endpoint has been through M3 and back before any probe
runs. That mhi_pm_m0_transition() rings every event ring doorbell on
that resume and still does not restart your downlink fits everything
else in your captures: the device is simply not waiting on a doorbell.

Given that, I would stop looking at the host. Around 40s with nothing in
dmesg and nothing wrong in the rings, to me, suggests something on the
modem's own side recovering on a timer. If you can get AT access while
it is frozen, AT+QENG="servingcell" and AT+QCAINFO across a stall would
say whether it lines up with a reselection or an RLF recovery on the air
interface, and the modem's own packet counters would say whether the
device still thinks it is receiving. If it is counting downlinks that
never reach the host, the fault occurs between the modem's data path and
MHI rather than in either.

I would agree on the soak. Four events per 65 GB would not settle
anything either way. On the evidence available, I would not push burst
mode off into modem_qcom_v1. Whatever is stalling your board is not the
lost doorbell handshake, therefore turning burst mode off there would be
a change with no mechanism behind it.

Thanks,
Steve
