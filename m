Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012581;
	b=NVXSAUfwA7GQzLfxUM3Efw+Y3fgHQLy68h6liwNIq0Mw2cSOKB1qYZ13UO9arNP9QpSr
	 0C8wNHrkBxPnCSA831adx9RPdHRrRczrGzV+eb69/veqoGWzMY15oPS5ATJU8kQOZJOIQ
	 lNebXhSjVIpY/wC/mfVczmBC+voguvEoupBOgHumnsQh8q5DEE1NyPWiQPmD4JYfeXlls
	 mYUccRdLlCWPHBne1DZLJXt+ZlFHYmGkAqdjAEGXc6wHdEDEvkaCgY67pxRKwcYr8uSQr
	 M6z8oW9CNQ+qbLcCdQw0Acf1zoWwYCUBiqQ30uTV3a4wyVOIeFt4x4JSm14PwwENEwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
	b=5UCiWf0hgJ3Rb9+LP25o3c67EnFJ5jK2feTNqh3bVR986+3URfO1Xs/qggdE4IT7UmqA
	 3llwaoJgUXQn/A79jlpRTF7mjdl2GrvqhD//YYqBiVeO3WRDQ68L55ySYDNOxx8htQm2C
	 fDyQ18kg8eMyA1151usMz9IvUbyy/RIJOlUc6v5q3kkVFyu7nDH0bS7zPE6HvSyIvJldh
	 ory5r7IZN7cz6iM8qBBo1d2uB7yze0tdaIcRcONdLIZLaADPLfJGyNdH++BNU3ZQLpEtz
	 nulWJ3L4nz7Grq3oPkNs+gD8Nv8L0fp+4Wli+9lDKaL0rkoE2Fg5tNpDPU4OfE5hv6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D638B606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D638B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so2138893a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012579; cv=none;
        d=google.com; s=arc-20260327;
        b=k/l6U8Osv44tQ5q58mgJlxzIOrRQQtLsgHjDnvbAlQ8HgjzVIhDv1wv9cpVuhxiL01
         XcO1ZabyoRnLVfEhqSiYBtnG0aaT4NP7VLkX4FnW4+iuQjV0huBd3de2sb8I1R1/uDsF
         SKuHel1YXtP+WyDRg5ayFHJNpM9xUzzV+hZEm2NHaeSbetxonqNxn+ZeycdSOYTGxzGv
         PXGrH+am6y8dzt7uPXTf2dkvAJ3bJsOO98I9PJTVQe6emNezNuPPP/DWpTb2i+RMiAa0
         WFDJMu/Pxhv47JvTN48UD/aFdyuOXrj4oXLl0jrEArvLpN6HLoAb6s9fPeVAnyTnSVYx
         idxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        fh=n7yD2QIYl7ul+Y5SM3O0ASuHfgppP8URC3WlrFZ4h88=;
        b=r6L6hhrz3dFl66NCE9Bho/TRXMeVPINiL6AdeX11coNIJ66EzOIQYcc0xGtf4RvbJj
         rMJdjCadKJ1ALHdP1Dnpz5K8RCiPP+Qk2Cden/sXDUwgWdndEHQsifzq6CD3/phHkEdh
         yxrvkEORit5aWCmZuk5UNS0pXK32djnYYNSKupnY1px6njZYpkIxGFwinOQ69FXTxl50
         xq1SjibK3qYtpAHxsS1xcUMCffN9B6k9abtxChFTtyYQr0TffJw75ZGAoB8lmXjiLQsM
         2yb2+RZN2nsIG5cBMWtN7Vy01ImPH5TFIJDALDUhHVV9DY57cQWxEoQueAnkWWLKjV7G
         VhsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012579; x=1798617379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=q+ADebsLwBK6zFff2/9Uq8wnvP8OIME+QisWaWUH56ho25CgiPlb5TWAG18NlLaeAr
         +ua8IoZaOxazxXnCWBcGnESvSpgaSMs4F89rLopwPwhLNIP98CUc6wDS8ki+fiznuDpq
         VhvVJAuVwUbf2m7QoVyf/XEFaktBVTjaVHNlz1SoIC7kXR0OqUbnTd5RuxAwx0dLyDPx
         dwsoo+LHMvzMBeydkfvMvHP/Mdr/HlD/YVNTeNTLHu6oItSg0Uv+MIuhy+bCYhdbnx0g
         Nuw3UDi1bgPlOtCk/0ubgjUqxFf934+GPF+EtOU0mJc1remNYBtNkXD/GKxm6eMkEp1l
         QMxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012579; x=1798617379;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=jv+yX4DS0TxceyKDh/SUghhUF66U1KW1J96/wZhl7VcZl6wueXrFKsdO5FxNC1WT7Z
         XKfNDpaj/x1ORIvgThznkFOl9+U3FhMT9xpdLuEAYRwMNsbH+rQyHeRvnEGwZ78BCDtq
         IMgKlpKTDA2LnuVkgtXKMCZCeKuBwpJb7rkcn0uuMOGfiMRaNeypHmO713zMxQxms4QY
         TfXXzgIitHu1gMLY0wUdlnL4dqENS8Nzd6ivYfYZpn248Cd7gVa2FZL1cQJ8GlQ4XOgS
         5yodzz5hMbXA7sx41UQakl0L7F0B7tZP4d5nFNIxwRWAKcHxksnxTYBVTLuMz9fIdTfw
         +8eQ==
X-Forwarded-Encrypted: i=1; AL+hErH7QG9YkfC88hjrpA/J+VylUGse9lDZ7G13tFWg47ZiA91/Pug9r97c7QxPw985n1kuv6UFJr2Yjek5EUEr@vger.kernel.org
X-Gm-Message-State: AB4q+uFe6nmMUFf7UYI2TM6CdqiH/AfePqWdq5UwibKe77d8Ns8hY/km
	uBzxlBzfreclLTQOFsR+Qyv/88JJF9ZHU2jiDvMtsJhWyZJAGUlx7wWC714q3KGUthHpJMhlkJV
	3uJBdstC9gH1UI/pVB9Pc8BgPRtlMteyG9hUSfHI=
X-Gm-Gg: AZFdTZfa45p/ImlwsBjx18LNsM1ZFWoY/2JfWqVIwK/QpoRxoyyUkwsl7Ub7wl8TcUJ
	qBQIkUkCVfGnL3kEI0VYSrPGYy12Loi20M7beog2bRv2dPI0j9AX19B3J3TcBRzlaiwZkpRWcBf
	Z5uq5ggI+9EkMQZ6TNMhqZmy1ECAJqFGCUjFxh3mberXEXzNoiHFNWZgXcZqCJSOBaoMbi/38Mj
	BWvg5Ha8jXbtDnNsfWhLIc5v7gqwHsvjbXIeq5M5icOd1uWuVJmmQhBD22O4cEWpBLK160a2LBt
	t42EG6cI483I3AmD6OAsnznMGTuotQwY1v9WX812NsOPJNNXeoTVJiq4b9arejeRyjciOoq6KDF
	rf2pca1PsvoTLztYrkWmSkaqNo6JNnVAoYzM/68a10yz3ck0T4txEBkdOJYqg7WerjhHVXmmIWD
	GsonoUvDL8MxszDPL8tvw9m/mF/pWhjLU74/7rTcBkX6ixuPYvJBiDnxiP28irWeAA/T03Pr4ug
	eM2UtGKBYbtxrdB6sP+4fv/Dr438g9dWgzM54Jtz5q3a9uvUBuaEiLOSpx0gnetnJLu2m5ANkEy
	PUPYMw==
X-Received: by 2002:a05:6402:1d4e:b0:6d1:98ef:50ee with SMTP id
 4fb4d7f45d1cf-6d2ffda386cmr2948420a12.34.1798012579186; Tue, 22 Dec 2026
 23:56:19 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:56:16 +0900
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:56:16 +0900
X-Gm-Features: Aa3M54rBp2iDbxdQM28SqBrLXMSsxoMZG2LAfiG4A9_01zRc02k7_dp74wUK6OI
Message-ID: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
Subject: [PATCH v3 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

Changes in v3:
 - Resend the whole series with a MIME-safe client: in v2, patch 1/2
   arrived with its "diff --git" line wrapped by the mail client and
   2/2 never reached the list. No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

v2 was prepared with the help of an AI coding assistant; the submitter
reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
