Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702620;
	b=aMcohgqU1JpK0k9ZZvsOgb7zuKszW714P3zskpf5JOpjgJk5mWw7I0jmdntZ7/QnlNzr
	 63+du2/xcXFpRk9J/cfxfe8aSisnwGQvXiZtCOyE7OXxC+u1hevp6/VG8+S1p4Nn3rhJN
	 D9NYGDt1KQE4z3SKN1FkxeG0LfyXm0phwPLPdp510kUQS02bqtLmnqizn0ttz1yv/DV7O
	 AXzmUSeBF+Nkc0ztGsH7pzZ+Fr9U+4D/BKVUcY40GC40iMMqhzCsbhRw1WhHBVBMYjeYP
	 ht/Hvuv4dBoq349/o1cYWFt+sRulKwtA0g72HSmwS49nrktVxnQR8akHUq35/mKVsfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vGNwGhNSVzqxPwFs+DM7daijJevjV+uumY1ghCg/ZxQ=;
	b=s/DJ0eVQXaXnpE4u7UJekK7VIqwOvrn5BpUh4LaCFXB74iPaO50OSDoBIJIuNz86QE1k
	 6XnL72UC7rzW38/p+XeMAJP9H2gNGMCZ4BjCfbxq0SwWUUXEbHyW0bPP2T8Epx63g917j
	 4ONP4EeUHKZGyn6yJWc2ChHAQU+ggePYpwV///wUp0rRozZS19N1owiUboBoSL/HUcsij
	 Z30939qxGKjMzHQfaSqa6YWjbXElqi+THkNucilqozA1PpfFOu2P7WB8A6tVUnEYraMtj
	 B3m9nEivQ9cDlBz1Cca9i7eIHgGOVCQ7Q5fKLo5D/xz+md1zPFpakyaHb588HkmFvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAud668S;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D7F606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 04:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAud668S
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da62357acso425141d50.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702619; x=1797307419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vGNwGhNSVzqxPwFs+DM7daijJevjV+uumY1ghCg/ZxQ=;
        b=OAud668Sl9YHhY+KpKcIH2qaIXT0HL/qHHyo0QfAP6OmWL3Gsr+lawvub/zczUg1RB
         SdOo5SjIH4Tr+T4sogecq+Eeox1DaepOrFjP+jy6+Yidjx+JyAYeuEy4AXwrhfVtEVx2
         GKEAqiQtyjUO0xClY6cu+E4P7oTwTWhRwTixJ0Hzqs/BNf1wtybQLfZWw42ikxZXJlLX
         fvyhxzLsNzMlwR5JuTysmynb7K/wsrf+5C8Dr+8Kv42urqwFikSG8Z1/gGLavx9Hgf8G
         dsLLfLS8zLqCSTtyNcaDLFiejxIMVdvVIA7GmixisP8AU3dkCVTwugj0+29EA27uKlLC
         skhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702619; x=1797307419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGNwGhNSVzqxPwFs+DM7daijJevjV+uumY1ghCg/ZxQ=;
        b=IAOSXTPgWxPPTtqrRmbg1N7wwLOeypoLIQ897eRYYe1mBdfzuB/bTnkPVmX/DtHd9b
         cxcvh6kkYJwRbbaogzahnC/lCAAik8AChjwdAyzraBI4zoIg1Es3jaEvHfx16GuEOmDo
         xEXZSXP+rsdXRRmoXEAT0o7KxrY7flhRX6BstRTRVW/G0x6s5WTPU6ef9jjQMAmr9leF
         f2OfqDqoQ8dA8FfkbE4YwIkKy6cYJ2JewlA/UBQ8DLeD5u2k1r0VhD82vdLW0c3hrOA2
         acczH3aqQsYiFqJKqGeRD37xVAXV5KHs9yVq4q437AIJeikuXJRjuIk8GZlsDw5jcn67
         XmZQ==
X-Forwarded-Encrypted: i=1; AL+hErHzekhJWiJ7kW4OOhGnuXYRyvaOP1KRBo1R5eFjbFkcqnwtf/FqLttCk4w149ygo7EwvRUkkjzFOXwdeccv@vger.kernel.org
X-Gm-Message-State: AB4q+uEo/YkN1okkvFhfSyrag9d4I9Z4Y5drWGOUsxYKg4hH4PZei/lb
	EioXY4rZjQ/ZY7eR5Q7trXh4T4tvDifsSkogMAYxfAAL0qplMWoGaWcp
X-Gm-Gg: AZFdTZeWK/lGZezFZM4UBqpT1yB74MgvLMXr2MZxtlzBRJtbSMryBq3+9P7ZtOmGopp
	5qVKPeGeXbMfILXcGdzUjpgH68u+ZEYLkta273haXopNJdvHRd0CIGdLJGKnFgigT4sfD+NYsyH
	+Xs0Kia8oMh3fSdTly/CEdhxw1MQV4tTqiQgsx92MzBLIww12Kyv6OV1LJ7f8NM3ad/CNDfse4c
	5MBSXHHU8mvf1U2R0JYkpSQ0u5kyGj0FFd4FHyVHBX4Yh86ceAbAQlKUUvhEvQpmvBLNLjwLA/q
	15hLuY/nMPD1m0Vygvtzxbd7ETgYy6zKSrXXXdbhzpZ0VkNMPl6n4YyQ9AwHUrauq+EZxLx7r4y
	BELUUbhj9lGbkp5a3ULm7aco2lma+j6qATQPASyyQjbwuyLyp90eydWHRwuVUoz+LAq7RmV8pcJ
	5G2LLfkDXDvXMYYVtRHNz12vTI5lPrwOXrQTigbga7idYzZeSh5JU2MsMvDoEZyYtrm7gN+oX1C
	uT0nVXxFKHVXnA3Iz/MzxwOFz7LXtz6qLu9oxUUgbWbjvqgaE5wcsXPBQxUZMbZSAZlWBoHWPM5
	8rt48r22CoqILXjkrzVCt5FVNxHjh32glUAflzIqHWcGJPO4VESUUfj3yDG4PZ1P+A1RsYMAhZU
	0EPlfYNjx/bU9Jim02xgW501HvJ5qt9OHYk0VfqhMFy4gS+ZWUPncIMAh/aLz
X-Received: by 2002:a05:690e:1242:b0:680:168a:99dc with SMTP id 956f58d0204a3-680168a9f62mr1063163d50.23.1796702619579;
        Mon, 07 Dec 2026 20:03:39 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm5691609d50.22.2026.12.07.20.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:03:38 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	arm-scmi@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	okerixx@gmail.com
Subject: [BUG] x1e80100: SCMI perf fast-channel level requests closer than ~500 us are lost; CPUs stay at the lowest OPP
Date: Mon,  7 Dec 2026 23:03:33 -0500
Message-ID: <20261208040333.303678-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

On a Microsoft Surface Laptop 7 15" (X1E-80-100), a CPU cluster sometimes
stays at its lowest OPP (710400 kHz) although the last PERF_LEVEL_SET the
kernel wrote to the fast channel asked for the highest one. Since the
governor's request does not change, nothing is written again, and the
cluster stays slow until the next change of request. It looks like the
firmware drops a level request that arrives shortly after the previous one.

Setup

  Kernel: 7.3.6 distribution kernel (Omarchy 7.3.6-43), not mainline. It
  carries the "cpufreq: scmi: boost" series from Qualcomm among other X1E
  patches. I can retest on mainline or linux-next if that helps.

  arm-scmi: SCMI Protocol v2.0 'Qualcomm:' Firmware version 0x20000
  Quirks enabled: perf_level_get_fc_force, clock_rates_triplet_out_of_spec

  scmi-cpufreq with fast switching, schedutil. The firmware reports no rate
  limit for the domains or the fast channels, so transition_delay_us is 0
  and schedutil/rate_limit_us ends up at 45 (cpuinfo_transition_latency is
  30000 ns).

How I measured it

  A user-space probe pinned to CPU 4 sleeps 5-100 ms, then spins for 3 ms
  counting loop iterations, and reads scaling_cur_freq before and after and
  cpuinfo_cur_freq after. A sample is "at the lowest step" when
  scaling_cur_freq was the same before and after, yet the loop ran at the
  speed of 550-850 MHz.

  Alongside, a trace of scmi:scmi_fc_call, power:cpu_frequency and
  power:cpu_idle (CPUs 4-7), trace clock mono, 123 s, uclamp.min 1024 on the
  probe so the request is the top OPP. Perf domain 1 is CPUs 4-7; it got
  36562 PERF_LEVEL_SET calls in that time.

Result of the trace

  2045 samples with a steady scaling_cur_freq; 180 at the lowest step.

  In all 180, the last PERF_LEVEL_SET for domain 1 before the spin was
  level 15 (4012800 kHz). In 178 of them the request before that was
  level 0 (710400 kHz). The fast-channel readback after the spin
  (PERF_LEVEL_GET) was level 0 in 175 of the 180.

  In the 1031 samples that ran at full speed, the readback was level 15 in
  1029.

  Rate of samples at the lowest step by the time between the last two
  PERF_LEVEL_SET calls before the spin (last one = level 15):

      0 -  100 us:   42 of  92  (46%)
    100 -  200 us:   69 of 382  (18%)
    200 -  500 us:   62 of 309  (20%)
    500 - 1000 us:    5 of 286  ( 2%)
   1000 - 2000 us:    1 of 340
       > 2000 us:     1 of 634

  One example (times relative to the start of the spin):

     -2496 us  PERF_LEVEL_SET domain 1 level 0   (from CPU 5, idle)
      -946 us  PERF_LEVEL_SET domain 1 level 15  (from CPU 6, idle)
      -586 us  PERF_LEVEL_SET domain 1 level 0   (from CPU 1, idle)
      -451 us  PERF_LEVEL_SET domain 1 level 15  (from CPU 4, idle)
         0     spin starts; runs 3 ms at about 700 MHz
     +3008 us  spin ends; PERF_LEVEL_GET reads level 0

Raising the governor's rate limit removes it

  Same probe without tracing, Performance profile, 2 x 60 s per setting:

    schedutil/rate_limit_us    samples at the lowest step
        45 (default)             35 of 1502  (2.3%)
       100                       36 of 1546  (2.3%)
       200                       17 of 1445  (1.2%)
       500                        1 of 1542  (0.1%)
      1000                        0 of 1322
      2000                        0 of 961

  It is independent of boost (same rate with cpufreq/boost at 0) and it also
  happens with lower caps on the request. Disabling the cpu-sleep-0 idle
  state reduces it to about a third; I do not know why.

  For a steady single-threaded load the effect can last the whole run: a
  pinned one-second "openssl speed" run now and then comes out at 18% of
  its normal result.

Question

  Is there a minimum interval the X1E firmware needs between fast-channel
  level writes? If so, should it be reported through the fast channel's
  rate limit, or does this want a quirk that sets one (500 us or more, from
  the numbers above) for this firmware?

  I use rate_limit_us = 1000 as a workaround. I am glad to test patches or
  to collect other traces; the raw trace (5 MB compressed) and the probe
  are available.

Thanks,
Felipe Infante de Castro

The measurements and this report were prepared with the help of an AI
assistant (Claude Fable 5.2); I ran everything on my own laptop.
