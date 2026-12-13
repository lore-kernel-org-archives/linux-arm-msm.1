Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129689;
	b=4QcufEA+td+QQDE4fcjRpylpzubXYiPJ9LlEIRPhpcCR9fdqjeZkZOzgxRUzEBSpxILL
	 L2k/A6vTS0tnqGKILW+B0TIOpHe1BlgW1tWtG5yVaJznRFnBCduY8DLuYxVSX4JSpKlwD
	 VkwPC5xL27Nbp+9/GhRGwPPPF0RRHexdHE1Bx/Ef6Aj2Ym22uj89tMcuMHIfgAghiODgg
	 zWH/8dMGan7oZn/69NYryo9YIj0NjNefwrdnaw8Vp9lnNoNsvBsEUnVIFrg1ji9Bxymld
	 AWCTCeZDK8DVXUqwwQgTQki+2SqCmGHxtm8m0Erg4TwZ/bfisyojcIqQBsPzvl6AoEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
	b=qPZAJjVtTb/C//TVP/vheAnm/g4ZOD2XwRTD7rulfFJeZ0mcgtNlLWqSdsO3sLySnS9S
	 WacPWd80EhKY4Glro2lK4PR6DD+ADbKSKwpoezscR+xMS6H0P1PnNbhl90Ybv1fzvHoG8
	 UmW87os10rI9TFzSj8IHuQYZ9wufpxS1GF1iSj30omen+SoM63dfMF+834OraRH78LGA7
	 /XJDiRHDFqzw9JQrk4q+rpNankdQ6R6LVKokpnwZG6Ehq60ZG7iIicQzD1A23NQIB4DeG
	 FejrqVgTxFpg3SZm+RjggfeBslDx6iKc3aLMjE0IDBhtH4KtQ38VLmahIs3B7CRKrUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vin5oGDR;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9B3606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vin5oGDR
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5581468eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129688; x=1797734488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
        b=Vin5oGDRZj5LiLcDk3WiIUyAX14FdcH0M9x26RQHy6OgUmo/ClrxUj3CJ8mIzQG28+
         HwYUBxOtEvZ0yRV5mcUpx6S/PZhP94oihh4HfReewPP69yhQQD6XcUCnRRmNKnMerX3e
         NgO4YEuiHTnuox2f28GSYJibetpy+9VN5SctEc55FJ6ZlfLG7ciCOCjIjF3Q0QwSLXEv
         WFf9ZACdCLHMNu9/W9KbQp8AHel44bJEsLX6isIneC8Q3Htqnl9pc2LSZpKH/Fnba23L
         a4KVtNcpPTrwpkh8Zn28u/ELQPSPDVVS2uHo8vUgaf6zgaHAzgPCnywmdFJbTMHuhK/x
         cEdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129688; x=1797734488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
        b=Xf1YbtQiT5F8lEAfZgHTOPlLqKVIRZs3mnQyVglvcxJreC9Q+0OuEJoyWgO715tkMG
         xmH5BOIopEACBIavJ1syMT1Er1j4hRsNof9cLkOd9Ai3R7OInSthiCOlZT3XF+Gi67H2
         prLXQiCdHJFOu9Vz1C27uN2emkOTELsC/IW9PHnZKuogAFenj/nEbW0q1KJrdSbMAdXw
         5Yujnt2AH2ksqL8ChYUZOblMPJFOXH4a1BiTWKnhghe4//mUWDJuvEG4jd4EZ88RvT/u
         JqFiQ+hZ5Se3Aj9GH4vjhj+YN/gyUcisv7ei7fALHdJ+CfpQMgqmwPBGngwKINu2pm3Z
         6CmA==
X-Forwarded-Encrypted: i=1; AL+hErFN4KCEhfbWE7x1d0zrlVhvjkNofElnP1C0n5rq97MWPgYcGN3Mtby8FjHX3eADFvoScDj77N8OLiKKdz/O@vger.kernel.org
X-Gm-Message-State: AB4q+uEPMtvJ7UOPtGRgB/NB5L4hzP+tH0/DnFV6VlDuzxkrC1BasFwY
	e052cwdWL4XEySZ+8qpbMMsPLn5YAUdDxTl7YWk/UVL8YExQ0OhuW1Xm
X-Gm-Gg: AZFdTZdQJXaDcg4dd1Dn9SiQIog1ycCUBOIrwhXnAvJykYwyJHJIyZhmzcWUhhKtX4x
	kABdoP1u+gzbdoEGmkEtff4g5DiDpXWkkaxI8XNEEMEzkUetZFbdWxhhYLz87JuTvDU9mif/kV1
	l1w3I/fieqxT2SukNhI5FsCOJfE8QYRqPptIOjgJwsstRSzl/MKUjiiycHl1DXBC10JOlJ00n9s
	b6s1kGw0mgp8kJDL3rj08nw12Lhky1JGHgfxsVopFfdJ/HhBTcGms8D3+k3VQ7zkPHRLSaF6dTQ
	tnaWMaP6NrIWq3WE10malgAsv5YZC008TilMcsSuijbOfuk8tW6ee/vowXqBtY6xlSTG6WCAzOQ
	RcaqYMPrEZEqZOjJCVHvOPdC6i3hmuSSes3gEVpNT2X6P6wqVs8gvX97w5624NcvbPaCVp/s0Vm
	j72geZffhL+fp2/J8vQos0M7oGm65oKaMLRjZONhWl+/Vb28aRTkrmgkvqR5vxQFdCdz7CxgjJq
	jGwnsTBdGEVeYWBTHE7TDDH9arQSryvDb5X7nz59+a+YL/rzAgNj5dGlnxHpEpAwdpkyVAK1X/K
	4zFC01PWt/Kbsvx1JFmUqV4xMB3U80MQ7gl/MOvwCshFlRp611ofvmxUPgqINkcBJgCRq2BoeSD
	tg4cKp9WYsJeK3biSkAqR+k8cqWpVh/uETG1fj2wJT6esEy6rMbWSixIqPo6JwA==
X-Received: by 2002:a05:7301:380b:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-389fc803ef9mr2274159eec.2.1797129688493;
        Sat, 12 Dec 2026 18:41:28 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm22174030eec.6.2026.12.12.18.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:41:27 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: mani@kernel.org
Cc: jeff.hugo@oss.qualcomm.com,
	slark_xiao@163.com,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: bus: mhi: host: pci_generic: DW5930e does not come back from D3cold on a Latitude 9420
Date: Sun, 13 Dec 2026 11:41:24 +0900
Message-ID: <20261213024124.3949740-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axafv71RtE4Yt4Aq@debian>
References: <20261106141605.2918662-1-sammiee5311@gmail.com> <axafv71RtE4Yt4Aq@debian>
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

Hi Mani,

On Mon, Dec 07, 2026 at 12:07:27PM +0000, Manivannan Sadhasivam wrote:
> 2f4ddf2bd1ba ACPI: scan: Stop calling acpi_bus_init_power() early
> 5636eebb7bb1 ACPI: PM: Drop parent state update from acpi_device_get_power()
>
> Try reverting them separately and see if it helps. If not, then I'd suggest
> running git bisect to find the real culprit.

Thanks for the pointers. I tried both on v7.4-rc6. Reverting
2f4ddf2bd1ba (together with its fix b91ad39f29ce, which conflicts
otherwise) or 5636eebb7bb1 does not change anything. The first resume
still fails with -22, and the loop repeats about every 58 seconds.

I then looked for a good kernel to start a bisect from, and found none.
Mainline 6.1.193, 6.6.164 and 6.12.121 fail too. On these kernels the
first resume from D3cold after boot works, and the second one fails.
It starts with the same "Unable to change power state from D3cold to
D0, device inaccessible", and about 20 seconds later:

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: M3->M0
  mhi-pci-generic 0000:a5:00.0: failed to resume device: -5

The recovery then brings the modem back, it runtime suspends again,
and the failure repeats about every 80 seconds.

The 6.1 kernel runs without DMA remapping and logs no DMAR faults, but
it fails the same way. So the DMAR faults look like a result of the
failure, not its cause.

So this does not look like a regression. It looks like the modem does
not fully come back from D3cold on this machine, as you said. I will
take it to the PCI and ACPI side next, unless you would like me to try
something on the MHI side first.

Tested on the same Latitude 9420, with Claude Code's help.

Best regards,
HyeongJun An
