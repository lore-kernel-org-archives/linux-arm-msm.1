Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204139;
	b=yKNkccQmIccRzYxB1hnMHbhMlPh9W9zpu7UCp0sqHzX2NaFeBdqcEsrhnQ1AnaEDNFqn
	 38NERw2lInC506Ey6WyLUfzMWgbx/UNM9cIvtN9/PQlz/q3Lah8Oino6m52ACoK/Lvb1U
	 zWTWVtfPCSqd43/16QY2Mk9EaLZghLRgG2v6YZjQIZzhbW54bSqnK8LgUpSGrzLf4SwnM
	 Y9D3Zcf5ttM3k0mLPPStcuAV6/nYomoFIDTfsLflhie7jG3AE5P1FM5KF+IcaANAO/Rx+
	 Ze0rMS1iAf3P4KTy/aP5SG0NVMzZePu7ounINa0L98vxvL8In4GNNes9cnyp07pMlHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
	b=xg2DToyGRY+7UneIV3tZsffecWnXDLFGqx7ndOD+ua1Je5RzjhbwYA1ZvzJaFijmUKti
	 QvZ9GAPE8PdDd5iyBfKmDe97e4y++6hV9DI57igvRD6vyyIjg6j5fY9RRYKYcm4CY5BjM
	 1dU4kIR64EhSMmLyrSRnjJS1C7ycHgfZuwN0ulucUvY+TfLIEMHEmWH+pIUV7vHezEoP3
	 7RYXkB71cAx+aItFNkvzHueEP2ACjltbMH1KOQOU1eiF1++FVBDSeNDhI6eNriudA9TW2
	 3MQymOwjixvbCjAMe/yw+YgJ/yKtpxhBvgcOykd3N7kN9lUsNCXwv8RpyjffDdCKPrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfhCPIH0;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C43A606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 23:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C43A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfhCPIH0
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so201745a12.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 15:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204139; x=1797808939; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
        b=bfhCPIH03qZlH/7+LjUKBhAKn2hCjY7hrQ4s71NmnHS7fDXSu90az7hwmZ3Cu+C9nz
         nQmtZ4J+GVePG92zUsL67hXQzFXpr46OIqLl/q63pq2hYJeDAjaCuV/KLFXVv4sr70R6
         W3V8LLl8vGl6B/AQ6hUlwYuL0nCuk8XaU9uMntpcJONN85Bj1et6R0ttd6URbmTL6MdD
         lH+VaLZDuFPxU0lZ6XhOFxM4H3hozPd0Hma4+EGhq86ITNg0dQV0In9IcyXohd6Ps2cg
         +/neuXEsh57mNV8jVyhZgUVlg9Tm0wLOnvA8PuQnEl/6xfwdznsFBST5BYKyISHKrMkV
         410w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204139; x=1797808939;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
        b=ltnU6bQ1v7ymeVI5JP9Wjwh8bsqYuiZMttqso4y55GqOcXxxOQJUFJfXEGs7yP8Ho1
         VgJOIF+BXMj3AlcMizNqhb0bp5us69JpJI+5TzbH9brglrBAjAWSVuJ4GU0sgPV9iaOD
         CWHpFvpnvq6T6PpCshJRObpeRFi2yw+wGAvSZ70r2vuFw9+p/ra8xhBrYvCAFtsDqSAQ
         dxgkzIkTCcLe68XtUSBDC96E8jN8yDRzpscJ77TZStzs2I56vAylaLqWsoUIz9YKqVDc
         3Cd7lrLUiVe5s2FIP0/4WID7hHu/f6+EPLAWiTNOenY+wcihX2J2IefyGX/qUVUxMUe2
         CH2g==
X-Forwarded-Encrypted: i=1; AL+hErHhFDhL9HSZZMQZeM2SBk3+uUmenyIaotwFlu2W1YsGJZ5BmH4br89jhJbPZqZYZ3OtEzRMBo4/r5grraYl@vger.kernel.org
X-Gm-Message-State: APuU4Z+Jhg2XtSQ4DaIVMNSh8znhnmSk7GVjbc/WHp00dxEUePmnSh5H
	euYyg6tfc0Fvv1CX3LuofdpWMNgS93rflSs/9eaj225VsHxEbAI2MBy9
X-Gm-Gg: AZFdTZc1+/l5EuoU84GWxqAz6+B6RCN54ASdRj6KPp3O2QZleCP/lvhPclyFtgGk3Nb
	451rnt7SORmT3QLhwV6YM4A7wEO5rBE1mm3kKKnGoMZf3jQ+KoAmLx98UAPKL2TAoy6O6VvUEcM
	9EvwlFHn5pyI7q2OX2awSQwLYL4OV0PCnH14Yz2B9COEpZ3+C5aYscNUarinTDmQlBN5ArZbbZC
	mOwCvTvHqNSEFcohT9g2uI4jSklka4S9s81XGL1+vbc9XClDkn2iPwEkPeBoIaR4VkZY2EwpRWB
	fJJpHI7ldnKBF3HSE/57XiudHDydD0mGPVOlmi/QkgduaurNM9uSGRQPZkocPm+kjOUiTe0RxLg
	D3ZVOt2HD2Irovg9rAhklpAkIL2+L8s7bhTOXYSiPHvBYOO0zo1mllZhpsEVppiel5iu2ytjvG7
	xWVbYd0cQPJhAyiHtatqHMKHPThfL+38YE7O32gTXEP900NsBMsuJuEiCBVPZuL5lYZ7nIsPieP
	oNG28LQFwTTBZhQC1wKaUrf9Fjs7CUZh8ole5LUVK1Z3Z+m4ibuKNY0l/2ZNaSmqRm7dIvilbLY
	39+xItARe5xTd0Js74aiCLFKGnVj80hmXPDoJIK8AZipdWnpuTmiLDiuQNplOFhoIvoLs/FdhjH
	mg5JFt+W9hTNo02Mn0fE=
X-Received: by 2002:a05:6a21:e10f:b0:3fa:f6c0:3304 with SMTP id adf61e73a8af0-42340b2cb49mr3783333637.16.1797204138520;
        Sun, 13 Dec 2026 15:22:18 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:158:7bfb:5e53:be36:4fe4:d14d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e769sm1767772a12.4.2026.12.13.15.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:22:18 -0800 (PST)
Date: Mon, 14 Dec 2026 06:22:10 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261213232210.DWr8d%mhudan21@gmail.com>
In-Reply-To: <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

Hi Steve,

I ran both of the doorbell probes you asked for on the IPQ5018 /
RG520N-EB board, on a 128-entry IP_HW0 ring with burst mode on. Short
answer: the stall reproduces, and neither doorbell brings the downlink
back. It is not the db_mode wedge you found on the RM500Q-AE.

Numbers first, because the stall has become rare here: roughly 65 GB of
sustained single-stream downlink across two days produced four stall
events, every one of which cleared on its own after about 40 s. In
October the same configuration wedged after 30-43k packets and needed a
modem reset. Rate is not a simple trigger either - the cleanest runs
were also the fastest.

State at the stall, consistent across the three instrumented captures.
These registers are from the last one:

  IP_HW0(101)   rp 0x100424135f0  wp 0x424131d0  db 0x42413260
  event ring 5  rp 0x42475ae0     wp 0x42475ad0  db 0x42475ad0
  M0 / Device Active / MISSION MODE
  nothing in dmesg - no AER, no SSR, no SYSERR

db covers wp on the uplink hardware channel too (in an earlier capture
IP_HW0(100) had db exactly equal to wp).

db covers wp on both hardware channels, so the host had rung the
doorbell for everything it had posted. The DL event ring is empty - host
rp one element past device wp - and its doorbell already holds that same
value, so the device was not short of room to post completions either.
That is the opposite of the D50 picture, where the last doorbell covered
a single buffer with db_mode cleared.

Probe 1, the channel doorbell. Written by hand with the context wp,
upper word first then lower: nothing in 15 s, and zero DL event-ring
interrupts in 18 s (IRQ 45 normally runs at ~140/s here). A trickle of
94 packets arrived at second 11 of the following window, which is the
freeze starting to clear, not the doorbell working.

Probe 2, the DL event ring doorbell. Nothing in 15 s either, with the
link verified still frozen immediately before and after the write.

So no host-side doorbell restarts this. The device stops on its own and
comes back on its own.

One methodological note, because it nearly cost me the right answer and
it would bite anyone repeating this. My first event-ring capture looked
like a cure: the downlink came back 3 s after the write, and DL event
interrupts went from +0 over 18 s to +197 over 3 s, with the event ring
advancing by exactly those 197 events. Very convincing - except the
write had landed about 50 s into a freeze that self-clears at about 40
s. When I re-ran with the event-ring doorbell poked 3 s after detection
instead, far from that window, the same register did nothing at all for
15 s. The revival was the self-recovery landing inside my poke window.
If you test this on the D50, it is worth poking early and keeping an
untouched control, because at 40 s the coincidence is easy to collect
and hard to see.

Two details worth passing on. The channel doorbell registers read back
zero on this device even when everything is healthy - with traffic
flowing, CHDB(101) read 0x00000000 while the host's own db_val was
0x431797f0 - so a zero read at a stall is not evidence that the write
was lost. And the MHI endpoint here runtime-suspends 2 s after the
downlink goes quiet (autosuspend_delay_ms=2000), so by the time any
probe runs, the device has already been through M3 and back to M0.
mhi_pm_m0_transition() rings every event ring doorbell on that resume,
and it did not restart the downlink either, which I cannot explain yet.

I have not run the 128-entry ring with burst mode off. With four events
per ~65 GB a clean soak would not mean much on its own, and I would
rather not report it than report it thin.

Thanks,
Muhammad Huda Nugroho
