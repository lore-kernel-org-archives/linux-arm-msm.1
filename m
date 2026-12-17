Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489891;
	b=x4Ka852KVkrWgOnhxDJIwwH4Wy2jJMOUwvN9+iS1ceoC4oqCzUilA6BDL878SsxopcEk
	 y98bZ+FEfZ8ZNslRWKKxRv1PGPQJ1Tf0ROz7ZdcOXu0zM2rdJu/6X2NbVkaHoRRaAv2n5
	 SCbu2+tylogEua2N495hXwQA+Zj+w9J8MxxScBraIdft2CS3EF3SONGPS4wXCbzfwgO5X
	 yQ358V4rDuJ8a4ckeTi3GnggD3nvXcznynNYPR8pqUYng8yu/uOzP93EYwjCynw6KKvRO
	 6YUCRGHsl279G4kAUCK7Rpa0h1E3d+zwIcMa6xhK1xjvrWaCgkWebJ9o+uFLVeYtQQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GmjMxm8Ob4um5dHOtQZ0QZBxcpHmLvaUCfa3si6uHa8=;
	b=AN/XkoyognBFu4a1RXbTtdkYQF3TSLwj8OaxDQ5GMSui1UZLyALQWEQCaHmLkt0IoDc2
	 M1ompguWMOCfs4IVFZXsoynYTxj8RgGS1cx/9fmYQ6yOw2hACtuQ1DIqkdZHSrwLgTqYZ
	 GoWLL+RowbU0c+mUyisBgM69QmpiRPsbIkL33odhuYQatiDz3IZIkegWjCJ38kTnP2gGw
	 gqHViea7TQbPnYSByaL5PatyZAeao3oNu+UpgB4jKpbAsGHgTqR1Xai8K5WCE1UbGAWbs
	 gOcLzdTS+HD+cGX7Yb3QrN3Tl+9zKAwhKFmGTjqU0G3M1Wj+H8E4L0Qdob9Kzbx0I1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ysTH/Uak";
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39190606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39190606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysTH/Uak
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55f19d45cf4so5765121cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489890; x=1798094690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GmjMxm8Ob4um5dHOtQZ0QZBxcpHmLvaUCfa3si6uHa8=;
        b=ysTH/Uak5xpZbOC7Xis725LwbH6//tmCVVJ6t87jMUQqoQqB0h0anPG8KKHloTYY1R
         FepYfWPV31xlO+RdGBdcuaUgFLmZOg0OunmqDkULr9ZBr9RjyIiQZwCsMdXUABgSrqu8
         S3w7aNaBavNmfImKbFIMXHdU1sXcxatyERpHvxKnfBHlShShGvMm4MSeKDCbZRwnIA3R
         +wHBU8k3r70AQvADyp/MkKjX2NdCXhEXssSozABxPvCJHfM5/ou6GOawrEX8FK11F/vz
         AeEX6SOcEv43hpy5G7PLTPWFSSWF4F43l+JN1gSC+LdiKZdJA8PbLhOyW5TEYq15yYrj
         Um3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489890; x=1798094690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GmjMxm8Ob4um5dHOtQZ0QZBxcpHmLvaUCfa3si6uHa8=;
        b=RbxpCZvtIdhV9BR3V5SZpZo3AGNKanAh8qJafPNt36Nxmf7GCU2Ie3oI9mFxxZSqAp
         ojQqx4xQLjsYwRLVP7zgZFJvepsj9qHre6SPuWnPzq8Wj+wjc3+l9d1KXFM4k9Cs9gCi
         buWEf1BJpMPsVAW+18ke3A2EK+L/fiSIONmtUH+0mRmZ4zQuDCr81g+l0xw59+cdcP7D
         wD7jYTuJMRgqbT7RlCHe5190rYFGQAo4gAZ0mNOyJBjhwgFApTpQZm7zsEoR5jA4mJcL
         uXLFpkRAIuuLBMZLFZnpyKOT0WL8+ZPr3b8GF0o6MR40qbPCPs0On/wbDTYxfXfHnqKn
         GVPA==
X-Forwarded-Encrypted: i=1; AL+hErHbBM73pGfpIcUKeN6fBeelGAVRYw1iFA6Exn6P0/BsgnPKBtLLy4f+jDpKm1RBYlgfrXTWQvU9BqitjgeQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEytauENtd53L1NTgp/WPU+MundHQrHLNbsnqoEpkkXol083dV8
	9DqKw2H842/5OFSCbdkY/BimKRK0+wuSTM4Y6TMnF7WWWBAweGkplVoP
X-Gm-Gg: AZFdTZc+C5COn1DZ8x8+6uPXb0Zuh1eMRfBpf0l1pITygnncgHIqaVP90t+I3fNGRu8
	5oZdDnPW2yAkP7CcjE5feGP1QAINtlwjB7jQcXCjEV3yRdpSxw7unOF0TChddzUjiX+UpherbBU
	+nfbccf+RvYWgiwq6OnBkX3C+Ds+fd9rkOOiD0rJmNgQ5Ee3G9zbzU41LOrsNFJJGlM3w+Gqr+T
	tgxZJU9v3c6x0T71D4Ua0WQ1T+V7a9jbsOXFTK8RIv49xkjh+ClyFUoSl85j4qayIEO7oHZP8kE
	EJ21u1GQAT3vWUD9KhwmmvOqvtC9/r/LFRocyr4NvA/8YpxurDDXc7z6420ze6G8H287MVKElFY
	+oo2ijjrzPgekBOuS2SOhgFqVHx3MG8BbOgKj+RHhgfX25a5ZyhYq7g4JsGdTBPdvRkXGu/leJr
	24UO3ih6dshWJyE18lERHXwZoSQX7EZF+0QvPQhFvy1ak1vuf6OuOtsjc21adBH5JrLt4m2pA9f
	J7M7Yvy22SCKBy6yk74rzCUTSvSHFX34kV7UHaddQij9JlEJ/xjf2U1DX5vi3QwH3Ms+IfBv7Og
	6516uhc74ZOl325o50anqfyjf5EuS0KWrAQVYk1n7KhPyVmYjvA3ip4+k/2AgaordJxmMCRHU1O
	gJDcdB+g=
X-Received: by 2002:a05:622a:58c8:b0:560:4ad7:caa with SMTP id d75a77b69052e-56050a7eb2cmr10936651cf.22.1797489890159;
        Wed, 16 Dec 2026 22:44:50 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm37542336d6.15.2026.12.16.22.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:44:49 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery and support wakeup
Date: Thu, 17 Dec 2026 11:44:37 +0500
Message-ID: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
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

If I plug a charger into a suspended Xiaomi Pad 6, it sometimes
stays at 5 V until I unplug it and try again. When TCPM tries to
recover, the PM8150B sends a Cable Reset instead of a Hard Reset.

When I fixed just the frame type, each drop in VBUS looked like an
unplug and TCPM started over. The first patch fixes that before
the second changes the frame type. The third restores reception
after a reset. The last handles cable changes during suspend and
leaves wakeup off by default.

Changes since v3:
- 1/4: Explain why TCPM sees a detach and shorten the comment
  (Bryan O'Donoghue).
- 2/4: Clarify the frame types (Bryan O'Donoghue). No code change.
- 3/4: Reset the PHY on the next RX enable even if disable failed.
  Mask the PHY interrupts during reset and unmask them before
  opening the frame filter.
- 4/4: Consume pending CC changes on resume, use explicit locking
  and clean up the wakeup source on unbind.

I tested a cold boot and a cable flip with this series alone on a
Xiaomi Pad 6. The Apple 30 W adapter negotiated 9 V at 2 A both
times. An unpowered hub could leave the port stuck in SNK_DEBOUNCED.

For the remaining tests I also applied the CC debounce fix I am sending
separately. Plugging or unplugging the charger woke the tablet with
wakeup enabled. With wakeup disabled, I plugged it in during s2idle
and woke the tablet with the power button. TCPM sent a Hard Reset.
VBUS returned after 860 ms and the port reached 9 V at 2 A without
a detach. The tablet kept 9 V across five suspend cycles
with the RTC set to wake it each time.

Sashiko reported issues with RX, interrupts, debounce and wakeup.

v3: https://lore.kernel.org/r/cover.1797346316.git.vladislav.poplavskiy2004@gmail.com
v2: https://lore.kernel.org/r/cover.1796989190.git.vladislav.poplavskiy2004@gmail.com
v1: https://lore.kernel.org/r/cover.1796979655.git.vladislav.poplavskiy2004@gmail.com
