Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513117;
	b=UshHbHBjSVNHoOeUmOXkPjra+R10yCaMQEw6g2ud9lDB9j3Qvr4quSgiXlKeeA1/AgUw
	 301bM1namBqle0OLEp+Kw9oRX0rWPI/aTAvpT+KE+CnXUt3qjLBCGC4BwrK3ZTAAvxxmM
	 lUk3pa6cA0xi3m9cB/hqQfvk6+gDI+kWz3dcSQWmu5CLD+adgnZzfXdkvfqlb1B1o/zcj
	 SUCoFPv1doX9MAu3+GyJOYP93B+8gqGneVCn8cueQgx9Lo6oEwlXbPMAIKCf94q0LJGxV
	 2cvym3VWBcDD391NOeCwtIIdXCURKwY6cvCxrUjSqDn9whRz93pJf8lJMvJzbVXeDhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:User-Agent;
	bh=h1GGWBKiRK8k/8yS8I/Ebmgiy0mLTgZ25avWy3Tmj30=;
	b=0/Onvkf3X5WXHbMDzzM+5XV3eX1Y8+Vx/EK4BZCGiyirz/rh1F4Sc2LBkFtuz0LCpdsi
	 eg08QIlEExEh1fAGrz2eDyTpm2tznveqq5YXOS8cAgFfyCOozZJvVKFnA5AdxegnGz1VI
	 ERTBoRxY9lgj/U/nADxtxhJNN2/JlwvvrVkyMt3VsLNDBL9aDw+zsRe/ULhFjy9KgGHuC
	 m9BS6z5rKMSGaS06outSleLV1Ls1lBkPXPDwKZFc1oQz8COTK83moxoqkJzjFx+aMiJJu
	 mCoW2ZjWMYjXsWQ8+ogRGTEsWP9SLGaRPadinvqgHE2duczdHtt8pXLu4nkCxMuNqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAZZX67W;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68ADB606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 23:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68ADB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAZZX67W
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1746453a91.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 15:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513117; x=1797117917; darn=vger.kernel.org;
        h=user-agent:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h1GGWBKiRK8k/8yS8I/Ebmgiy0mLTgZ25avWy3Tmj30=;
        b=uAZZX67W0D7ZfR3JSO11nyY6MgWlgKzYbuKQ9YHXfRpGTTdFAhwlqn3f/1Lfd0xyJH
         E7sUAGOlQb0O3PjeeTQ6g0T3rD+T2Y+CdRjeBczlyAVE2Dex9YM3ImX2QCxcuBbtLruv
         IesMaPNiwwNJ3JvjFs/JLTmgPMXQW+7ydgx9FFvd1NGjG27TAwOljveqNf50czHKTWjM
         l1oox5/ZQt/yTWIoFDVYYxUMf80cGnpXtpuZtPisk5L4fgFOpCSgBKr2dH4oJEK72Vlz
         memdvmbXc/OHQOh40Bu/9mLUuKmZexX7/85mGzrNB2MEzrXzlmFgCAiPlu63P45pndwt
         MQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513117; x=1797117917;
        h=user-agent:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1GGWBKiRK8k/8yS8I/Ebmgiy0mLTgZ25avWy3Tmj30=;
        b=w9ZLP69/ZPXEUC6iOV1fv91sdoxQdhUy9e8Sv1S0gGnPraftijpU9BehScOaPngeln
         dkS+5jPx6w+HQ7p6OvpOUs9M8jI5bk7y2Jk6MzzOfxol/yQG+FEM44GxwcYVS5KNKLUZ
         mIQEhB9VCoH24OWjmdC7o2I8ClWNlhn7OBYvAKWfspA7fNyl2AxQp9o7Q03MowyU+Wpo
         Wt0rd1PYFZYSh1l3uGqtxOLHS1/B2JNfIZ47Eyl3WRDQEAlX31EA+HUgwFIdnO+tLcCQ
         DO71r5JWv4Ww9YlcWCyLnZTUS2Dh6+QFglFEvwJuKDhAmyUJoiXbXWzpnN1J1WXnBnrD
         2umw==
X-Forwarded-Encrypted: i=1; AL+hErGiRLDt3L4ErkszfjEpM7xXDBd1MxejJjr407SgwXu3hLpdWm2Vz/tYD4hqgjNGBhaPDaeOeRdR3apQWGHE@vger.kernel.org
X-Gm-Message-State: AB4q+uHqkMSkg2WQf0PpEW/uCHJ0mDG3IFaAbd/8QHGLRLMNP0jBnu1c
	XGigbD7Tp0obMWysalZs4n3tm2rlYCW50QC6gqplu+Qt9MzRoHaWlvdA
X-Gm-Gg: AZFdTZfZc7/Zj/e6I3TqCH8noLXbNXBlIboKE1GlizXgGVYQrVzXpWKhJ4k/lijhh1Y
	dkclSQhpIqA7O3MYcZJN0oZVS+CfR6dUfjKRK+IYMQuKhMtZb6kxWTy2tlxUBCSY/A7CceyuaBh
	9MmR6kKT5iM20ZqCTbPZ/CUZz2puk7hUZmsSR5qlriQsCau6xcr8cuLtxH1nf2NrCvJzXmUrFIE
	VDSYwzt6J+GbgOuiqb7/KBHBQe9dvHVbZMRqFjtbhIVL9DMXR1gAmIfWOSDJUq6uHNjwq4d9ICL
	yRZlQbcGpWHRVWRgO+CjJVsxB/nlNj3mj2szyIdwhXY4IUAoHSklp1tiFamgAbXgM16fBTOQLcF
	DzXDnonyDs7VuLNhWNyspP+gIpZXXjCabmvLO073b0jNp8LjFqHyBKJN8l4JLQQYHDjCHqiPvKw
	jITfGGnqFEPQ+twGUZee/jQyOPr87viDGo66DfFdj4FgmlPvMtdOcsX79lAsCrxFs/httMDaSq9
	Xy96q2J3Z5S4xzwuzor1geohfrXnGDvnJM0E2pH2oA+0Tu2EnCtv7BAAlU1CHnCq+g/+4qlFjBF
	0729Ak0orBKKeQkGFKc7Hjaa3RPrnqnOQ6l7gV+kHfNChbloRbr+M+GiywsoxCpyDgcJQD8SD5S
	kJRPTaH3BeNB+ETZpbw==
X-Received: by 2002:a17:90b:5306:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b5e063169cmr3678152a91.20.1796513116615;
        Sat, 05 Dec 2026 15:25:16 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1b2:7178:4a34:8170:1f5d:d8ac])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm10181768a91.16.2026.12.05.15.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:25:15 -0800 (PST)
Date: Sun, 06 Dec 2026 06:25:10 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: stevemeek82@gmail.com
Cc: manivannan.sadhasivam@oss.qualcomm.com, jeff.hugo@oss.qualcomm.com,
 mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261205232510.MxJpT%mhudan21@gmail.com>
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

A datapoint from another IPQ5018 board with a different Quectel modem,
because the signature you describe is the one I spent a while chasing.

The board is a whitelabel IPQ5018 CPE (QDM530) with a Quectel RG520N-EB
(SDX6x) on PCIe/MHI. It enumerates as the plain 17cb:0308, so it falls
through to the generic modem_qcom_v1 table rather than em1xx, and it runs
mhi_net + rmnet/QMAP on 6.18.60 (OpenWrt/ImmortalWrt), two Cortex-A53 at
1 GHz doing NAT, routing and Wi-Fi at the same time.

The failure reads the same as yours: under sustained downlink the rmnet
rx counter freezes mid-transfer while tx keeps rising, the link and the
registration stay up, the MHI state stays M0, nothing appears in the log,
and only a modem reset or a reboot brings the downlink back. It wedged
after 30-43k rmnet packets, a few tens of MB.

Where my evidence differs from yours is the doorbell. At the stall,
debugfs showed that the host's doorbell had been rung and did cover the
queued buffers: on IP_HW0(101) the write pointer was ~56 elements ahead
of the read pointer with db >= wp, while the dedicated DL event ring had
its read pointer caught up to its write pointer and the MSI for it had
gone silent. That does not match a cleared db_mode the device never asked
to leave - unless the doorbell I was looking at was written after the
device had already stopped. It is a single sample taken after the fact, so
I cannot time the two against each other, and I would not claim it rules
your mechanism out.

What fixed it here was ring depth: IP_HW0 UL/DL 128 -> 512 in
modem_qcom_v1, which Mani applied as cc3a63ee69b3. With doorbell burst
mode left enabled, that alone carried 648 MB of sustained downlink,
450,768 rmnet packets at ~2.0k packets/s, with rx_err, rx_drop and
rx_fifo all zero, where the unpatched driver wedged an order of magnitude
earlier.

I also ran your knob, since I had suspected the same thing you found:
burst mode disabled on the two hardware channels, on top of the 512-entry
ring, same load script. 648 MB and zero freeze as well - indistinguishable
from the ring change on its own. With the deeper ring I was never able to
reproduce the wedge with burst mode either on or off, so this board cannot
separate the two mechanisms. It only says the deeper ring was sufficient at
the rate I can reach.

That rate is the caveat. This cell gives me 25-35 Mbps, with QMAP
aggregating ~13 rmnet packets per MHI transfer. Your 16-stream, 135 Mbps
regime is well past anything I have measured, so if the lost handshake is
driven by how fast the ring drains, my runs would not have seen it.

If it would help decide whether the generic modem_qcom_v1 table wants
burst mode off as well, I am happy to run whatever you would like on this
board: burst on/off against a 128 or 512 ring in any combination, plus the
debugfs snapshot at the stall. The combination I never tried is the
interesting one - 128-entry ring with burst mode disabled - because that is
what would show whether turning burst mode off is enough on its own, or
whether the two are the same window seen from different sides.

Thanks,
Muhammad Huda Nugroho
