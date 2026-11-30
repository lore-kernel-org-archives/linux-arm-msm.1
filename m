Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024710;
	b=peS5R7tsrRLq4VYSu5azlOyhpwuquQEvkD5CeSadk4mHhx5z5nga7f3T1o2P0obdfDZc
	 gEA3RORxfX/lhwaETUcRLKpWppwZ3hQjlnOeAdn4c7xG/T0aLs/2wdv3qAw+PLglagi6/
	 8r67MPLrOb2NbT6MJwbCcsqwONyrQuk0cfqxPOVQ7JOmIa77o3b6oVJ6xvbpS/cakHbyq
	 j7+kTeVGTceXpjuDS8YlaQlIgo8B7qXyZAQuG//jlvrK1EXC5/ZJk/ie6xK6mUneJxVEh
	 89jDp4t/7/ebhyIvp7oSW9D3DTOXweXKQj+tz33cxXb0SVhDvtltHlnjzKoQ/YdSbZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LooA4Wm/X3+WXekOUfzhALkYK06TWDsAvUekNKnO7is=;
	b=0+pXCtmbe3MqqOGHPipnGuTWUHtFJSObOm8M2EQegroBvFo9AfxxSBTFmUHUGshACjCg
	 u/O5SAf7Y0LJ3TPczIqvw8QghHMWa2FKq+POnIvhNeCpnwfegf6h+535Mj4Z9SxcEQLmN
	 9KwMxp8gdlTGddqcKHUUEQNB5l6DJ1wI01De6DSWQu66wTB/vmkZntyHVXjMR9xutrS+J
	 JPkPiy4d5eMkgOoWiD+XfsWdehZv2x/cBNaNXxN/JKUxw3OykFRBHDxqdSxpr7RLS+0cH
	 YnA2RYxKUTdqqFeJthQB4t8zESm0T9ys76XTOe4glROQ5u6InwNI/773NEfaaaZJ/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZIU/ymMx";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE48606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE48606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIU/ymMx
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f020d0169eso49470085ad.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024709; x=1796629509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LooA4Wm/X3+WXekOUfzhALkYK06TWDsAvUekNKnO7is=;
        b=ZIU/ymMxARBnUnBagf6q1zZv2zGGHUhr+0xnyBSh9qUdqB5TjOL2NcF0KAeKw7lL1O
         NtiG3u+MRft16xDjNnnyQlPC69xqnTQldKUBSijg69zacmqOwp5V4DGNkxNXHs2S0l33
         8DN9oZXK4w7zd3WWbH8MxjCdzIbbYtsB1kOVOKqe5kK24xEtXsixSBrIQyEyWBlc2Eb3
         jCQSVbSzfSedHtfVNsLtzoxwaln2S1HZ7Hx1MmhTgq24IL6cpNtfzptYsbFWELebsCPq
         z098DYpipW8jYSW0iZChJyps2feEmdOXO8Dzrk73ZybcmrUH8PAFBj0urixa9TTHkI9f
         13vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024709; x=1796629509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LooA4Wm/X3+WXekOUfzhALkYK06TWDsAvUekNKnO7is=;
        b=g958nXMqUt+k0ETAJ+8KBwUL+DAUvl68jhcoLFeeDtcBrDtf2g6iYGlUi+xkkusVNX
         16NV02oOM9deGaCZcgYhpA9IVrFJ8c/urGAsiyASbcLi5WFCqxSMl2ukFy3P7lpFCvod
         DccJRBvnK/BLbswnMpLd6hYxiKO8i22R1l/Tk/2ft2YWqCnDfEu0bPOtp9cOW9amc0Wx
         cXA91omUnv/I2GD1aNx0VFSdipb53G5Pc+ojEocRFrOkZ8FwqFxShW1ta2M5NndhNQQ9
         ipscQpaChhtI5LCjWvSIx4G9BtoSHVfBKm8Nqc+BI9ZO0diabEXromVPXik4NFPunAWY
         phLA==
X-Forwarded-Encrypted: i=1; AL+hErGDadsTv2dECRXEVTG5PuZP9SfPo0I8AeZa2rvZjgjjNCFect9y0nMDUXjonWJKfVDKuPKvXOVAIZ0VJqNI@vger.kernel.org
X-Gm-Message-State: APuU4Z9p/zzyM+WTOxUCxvB7r+/qqrqRIw7ZWJhSYF8iWAdXHMQDAYFy
	0+SjQgnuwTUpgN3rvjwz3/EXn1mstuc3yo1nfBjdML36GTDHO0VbBFW3
X-Gm-Gg: AZFdTZc0BdlQsXdThriG36gDNDFmZMTtb88c37zcaP8O1z+OE3sWyuvy2/4k+4QMv98
	6K1rAdce/tupf6Ztf04bEhtcyZhJioAib+yKQkybEbhGN4ihVOvUXXFueHD/UPTELMD0KNi7mIB
	J5o1fMUt/TkOSM1dRudT+1iNODiNf3rTWw+UppWL6iAjaFChBKzTJQQAV7ilRLToD5wOE/bPDoT
	Q9NBr9Qk6G9ObjT27kQQchdh09Zb2iDJgm8oR+KxolnUOjNT1IDHzRbZoMfGjOx+zwleBVG6wWu
	O93L/4mbQ0Bdp3aHTHshWw3ytCx1urKIXYZTmNM/I5f22r2N4dxgpy6o25chfoC9jKaMHhexsCe
	U5w0WZlADEU7AHEXyLRP/5ROCNNJG9oLHeRAlScM9pkLpEIJkp70AWpcBdLq//VBFmWMiGqglHd
	WDPF5d+BaldoUhPBPTDLEah2sv407WebJKIkXM24H5iuUuFgY/ETDoxOWqTSOMBYr+gEGZJZRAX
	QH0S1D7wcaFCgx3aOKvbW1T5ymGZuzWEeo6kCYvuKpIEiprpmn+IIZWKTnsX5jNKcoSiVh2KB5L
	DO4U7F+Q9FyjCabYotNyIEagZXK+a0em3sw8omotCxI6Diw50M9MweZ9kEvaU7qVt3nwqVhOXR8
	vYA==
X-Received: by 2002:a17:902:e845:b0:2e9:5714:6087 with SMTP id d9443c01a7336-2f03ef58f10mr358509675ad.5.1796024708718;
        Sun, 29 Nov 2026 23:45:08 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:08 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 0/4] ASoC: codecs: handle component match allocation failures
Date: Mon, 30 Nov 2026 15:44:58 +0800
Message-ID: <20261130074502.98224-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

I found the same low-memory error handling bug in four Qualcomm codec
drivers. component_match_add_release() can store ERR_PTR(-ENOMEM) in
the match pointer. The current code keeps parsing DAI links and later
passes the error pointer to component_master_add_with_match(), which can
fail badly instead of returning cleanly.

Each patch checks for the allocation failure immediately, drops the OF
node reference acquired for the current link, clears the match pointer,
and propagates the error.

AI assistance disclosure: I found the bugs. Codex modified the code.
I reviewed the changes.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

Zhiqi Zhang (4):
  ASoC: codecs: pm4125: check component match allocation
  ASoC: codecs: wcd937x: check component match allocation
  ASoC: codecs: wcd938x: check component match allocation
  ASoC: codecs: wcd939x: check component match allocation

 sound/soc/codecs/pm4125.c  | 13 +++++++++++++
 sound/soc/codecs/wcd937x.c | 13 +++++++++++++
 sound/soc/codecs/wcd938x.c | 13 +++++++++++++
 sound/soc/codecs/wcd939x.c | 13 +++++++++++++
 4 files changed, 52 insertions(+)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.54.0 (Apple Git-157)

