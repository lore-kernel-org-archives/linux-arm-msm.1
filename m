Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559552;
	b=OS1nP+GF+a8GfWD5Pg0P2TQG4hYixjhNKQdoFppS2NzsOFWc2E/MGy78mLfDAbNAZq7q
	 C109jJe9meMTbW4Alvlsvnau/Jy9+fVDrucBz4ddR3/484Ynm8H1wvyUQbcmKGqp/Lb+p
	 LiqMfUbsHBeqEX+NYkR0JWGzRGt7OUY/rCnY/+Vsp6ahi4UuEnh47ORTuI+eB4lDlbsTQ
	 wSQlZmIF9oZ1UHLRQD2atkvjwyGyoUfzG9B91yTznT5ngHatcmSc8icBc+3WLwTHHuxGd
	 6CQEbJ8p6wDCFP3qX6486f4fwbhGayGjUmgqZOATADffKyUwQFKRf81zTkizrTT+K1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
	b=qvoLLgLYvlhrpp8ur1PSRs85O5amwSXnj3Iue72RfthKVdNK944N2pvo+ijXAtSTpo71
	 1BsgjwBsA67nL186i8+68Oe9CHpu2Foy69xGgJBhihpeoarmh6MCCU+jt4FFmyilYajgg
	 jMVYd4EwH9Eh+YWaiSG0Q0pYd8xLhFn/Jk22+6LrIHV0YBC/9tIPdxFStCNW5TyUux085
	 aH9lsvLrnDljwJiuk0EMERXlglmBn/L5/9sBpxjuBvm2xy1MuIdtqociXzrAYB5YpC19j
	 0FnkEceGsQfgDX/PvdrHT/B+AwtI4Kx+zRa7v7R3MDbK/+DEeCCb7yCuGTBIy9x4OVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBEQSskc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE20D606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 12:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE20D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBEQSskc
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-677d35fd1d2so2363371d50.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 04:19:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559551; cv=none;
        d=google.com; s=arc-20260327;
        b=Bt/H+Xuq6TvyrXs1KkXbQdsSIRI0gfddVMW0jHd0vbHE61ZyXWniIPKS3dRNv766p3
         oe9T1wWW4aPkJCM+b1I67yvlpZ/WGm/PzKoIXvyArMQFK8bChj5/2NKa7I4laEipodGj
         XkvumecNfIdMgM3XWW9aQ1SYrfA8zOscVLvd2c87H4aiP9xqkCuSrOXQGE5AnBdSA4bw
         uGwUGCLQWLhaQ5FL5csvtprSCYnzaTl4x/Sy9rl9tCkjdpB+CyQnzgPVtkkhL/JEMqSw
         J1mlt+c0APoE2Tb6iQ6Dv77GiEaDEYIgqgm5fUE3jhLrwcULJfOUfQKVrEFsTzXOhZek
         8XVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        fh=+j1pbUdknb4AyG/MW2dLaXOjGtGySGrHv83Mcq/6FJg=;
        b=A6EgauHYv8TafVt/0D3HlL0XzF4DybjmNvstfq2SAXQaCmZm5L1JehoxFZC7sArSeL
         FhBnOtQCGDmZ2qcoca9I/3WYz4bsGTvGmf+BzSg+qUeh5oalVL4IPcfyUSjLLVfwTD8h
         n1xFtQrcJHkrR//abXFpYfLOVswrGkmfbgfd/rbNtzHt6EbZl+eDaGGWl6l5lC9BFgmK
         xW4oKuGxQ17LGuA2hujQzz5mUVnK82r/HyaZdG5zWpdZk0W2MgGQzxgn1PKWFDTtOJNb
         JKzCkiunR8lQo/CsxBgiYLSLJwb/QlFqk2A5FGJ4vd4+fLvpfX/yDbQlZFxLmn/k1zFf
         uwJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559551; x=1797164351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        b=QBEQSskc+PuNk5wHs+pYj9TfdLCFqd3GBig7PNg7y4LwKWJmnZxN6xRVHKzAhNP/2T
         5j+ByITxbxViznW5rJMLzWtrE5A15udivnXOxX26fLoZc/BTY6U23FKJcMM/uOHWsDcX
         RdLlYdqXAus1PaM3bQh6z+9TV7A4DqnBL4qZRzKMbd4HeAoE5SCUJ+luTcRfNo61z9k1
         j1JxC0ixAzUimCoZsTkYdEkEzVsBpLmX2gUm6cvH+rdkrFRyb8iC+AobV5r7p1gam6/f
         Jlwo/hrFPfXvVhpKh+s/ZKzEFRVJgDwFYgjAIRF6zA08jcAp48ozUsob7eYXh2BaGpFF
         hqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559551; x=1797164351;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        b=14YfEZ8/qsXJHZCOGAF10r0YnQXn5n3zqllB1/5U6wjNEcwUpeTYs0DBpyBuaYTDPv
         wrx+iZTC+3Fxj3r1y4YfTGUxTNc6+V1z8/wTSyjs73YTqt2Jx5imWWsEKiTU4BJ5mxMO
         UOnlM8sAhyVG6GWJIyPz8wHrymB62cJr7Us6Vhs+gYLBKxuCmzIoi+k2A70dU+7c3g3m
         HRxvyNPCp6c35AXuJ3PYmFp0wZ03R+ZeCzMzeGXmqVn0ocwCGlZE2L/6RPyMYHoPrbCf
         t2dUqoHhG56Ib4izxnynUfDedSpTgOcx1hLSpsXJJMkYjDkRReMLbZdEnDILdY+tKXe+
         0U+Q==
X-Forwarded-Encrypted: i=1; AL+hErFmnuyGPb7XbCDYTWnutlflepY4njBd3yPgIqQGXmEmmsjYRsLKrxX6nbHAh6jFuHjbn+NraE2Jyv8woJNw@vger.kernel.org
X-Gm-Message-State: AB4q+uHFoWfoO9MXeH0QGmp32lrenuTVy6ZDDIT1yFy9xcBONiq+v6aZ
	QV44zGp40Nj5drPJ3/ZofApSj8T/tXyM8DkOiqbE4fqPFi9y52rGrmNO9nmn+n8fBdUEi7STv/E
	lbjv6T0ultFXcJnlbirWLpb3tR5BqtrA=
X-Gm-Gg: AZFdTZd3sXxaKB94B1aKIApbAS9pQbgS60l35318UnIMWdjszVWT24Jl27AaDpI1reS
	YRvRYcwpfnKJn084CCDIZNEptuxdXeMUOL6GArrgHKC+J7dCiqfzBgGF/HpH2BZJbhntCWJTvfF
	FDPut6WVOMB9Jav8vVP2o35vl9huYXHJ0YHTfGKemcPjlUCsg5BYERWI4n+vX4McrSqhGvUnW0x
	q0wATL/RpbkXSRWg4M6LPT757bBnmm8i1EJahIEg8sGiSz5Ph78QDjnDb7FSj2aWnIcRRlwWYWR
	SPJ1SF/pv4+t8sd2d1eXt+4cE12Z0lmxsMDVtKwhEMssRkQybqDrJKNOQ+xkT1EHU0+DDs/xUf8
	CLCesMpc1lvCPMOg5MPiLyy96IrG1YJFrSTZQ
X-Received: by 2002:a05:690e:484e:b0:67b:fc8a:51b4 with SMTP id
 956f58d0204a3-67f7245fba1mr1829793d50.81.1796559551103; Sun, 06 Dec 2026
 04:19:11 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 04:19:10 -0800
From: Steve Meek <stevemeek82@gmail.com>
In-Reply-To: <20261205232510.MxJpT%mhudan21@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com> <20261205232510.MxJpT%mhudan21@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 04:19:10 -0800
X-Gm-Features: Aa3M54oQ4g7rLfd56bPunlkiwXQ9nb6OgNkOYLy5Pk-qwJhrcErcz3_PqzMqq5I
Message-ID: <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, manivannan.sadhasivam@oss.qualcomm.com, 
	jeff.hugo@oss.qualcomm.com, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

If you're up for running it, the test that proved it on the D50 was
ringing the doorbell by hand at the stall, without resetting anything.
If the downlink comes straight back, the device missed or ignored a
doorbell. If it doesn't, the device has stopped on its own side, which
would fit what your debugfs showed.

What I did, on a 128-entry ring build so it actually stalls:

1. Read CHDBOFF from BAR0 + 0x18. On the RM500Q-AE it was 0x300, so
   channel 101's doorbell is CHDBOFF + 8 * 101 = 0x628.
2. At the stall, take the channel 101 context wp from
   /sys/kernel/debug/mhi/<dev>/channels (the bus address, not the local
   pointer).
3. Write 0 to the high word (doorbell + 4) first, then the wp to the
   doorbell. I used a small mmio tool on resource0 of the modem's PCI
   device.

On the D50 the downlink came back immediately every time.

If that doesn't bring yours back, it might be worth doing the same for
the downlink event ring: ERDBOFF from BAR0 + 0x20, the ring's doorbell
at ERDBOFF + 8 * ring number, written with the event ring wp from the
events file. If that's what brings it back, the device had run out of
room to post completions rather than missing a channel doorbell.

And the 128-entry ring with burst mode off would still be good to run.
If that never stalls either, it points to modem_qcom_v1 wanting the
same change.

Thanks,
Steve
