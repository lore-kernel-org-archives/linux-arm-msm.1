Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954242;
	b=esb0oK0E+tm2sRE2fsu9yJ4Pio3/55j00CRYierCIHc46sogiYHEAvpNfJCYFgM7gnJ5
	 af93tw5K++Gk46FXeuN8GQrUH6BgXMpVRnf0XosHwQCWsMh/t/zW+UWCXlHqLK4JBcykr
	 aUR9di5EzCHuW0kyskCs9nRHiz1wHSnc0LqVO4Ig1oD2/Onp0Mr35qfAJagR8B7wR/Oxl
	 C33KOp+uBJ1xL1wQclKcUflUnKu4mf714nrZ2OrwVvLmtmoUiHd0QB15WF8st1L4WOgE8
	 vmbLHgnDETEMgCPUzlBCAPYF/a83mur4aP6q736VcogjQlEcXa4Qdqgp81ZM3SXeAKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
	b=Ic62hW1L99qDABX9EOPNmnjG4SOJ0dx5YCzMAWxI+gXrReJfSlXU6AUjUTJGcmBWFlpc
	 WP5tGxbOfKcH7Oz/YOJ6i1H1skbc8b5MEbqH5QFIMebGGXOJ2LwBIuiU3Zv/aMgBsl+Jb
	 4WAnQN8esyCtkErMrJ09H30w2Tsagkuq+4kB3MaF/VPF/CZxIeF/5lXATLCRjG3b7tS1N
	 WeKvesGlVcs/lkHE/gs1QE3wvPWf4WK493lHLA/ha3JN9BLgIuKWFU3HVcx/lNAueXOAW
	 c/+dI6pgXaRnfhV13uphYhh5war/kGwf1fci0aalRuBCgOGQILgF81oa1dn4ODfg10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkWfBi7z;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C49E606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C49E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkWfBi7z
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so546070a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954241; x=1798559041; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
        b=tkWfBi7zNSxEi++F4xaPLOx7gGYpzrSlPDWZ8orsFX/Y7ASyISQdP1nJoX4gB8AFx7
         o+VTnJuOeJXpVB6g8XR1p3L6vK+eZVfuzsReES8kGAKWYKlIVAVX66rqD7pAR65K/rYB
         4fvOzivcxEa8V/pyzEtZ7IKsoJKlDlbvNp2VPMyrejBoG2Lnfms41Xmz5WUvK8U+vEz0
         e4WPsfrw4WjUXQLJmjbMMKdteVFA9Macj0JOROY122LAsaWxVAm9Htx+T2s+4urx1O+a
         TaBSSjcK/chjQ4LFVjeYoXizFsbcc5wEXnQHn8T31l+GLA6btNavISAIY8pSqsppTI2R
         kMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954241; x=1798559041;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
        b=muKAwukx6rg+pCLluc0KAff7bNxCBIr3V36X6DTHs8SImJAhesXxHrc0DQFJ2CCZ9u
         bJzZZCZz5v+iJbxIaOwxMGJ8tXgjzeGKKMdzaJldGOVZfWWrftd+7whNOE+J1bTtlTKR
         ixNnk45DsUQyZ+VdFfX9uN+/lop7ETJacdmSs99m+s50YO4KPWeNSoWWw6DnJEe0F9Im
         nGUeBy4k9nezjikE+1CIPLgGSwW9ylbjDcyVDRgEe5jt9Qs86c2nGga6INRkDl/enT36
         AoaiV1rzhj3Pg/IBWXRS46e0yvWaQ6OSdMNJ1ClZF5ItQSkhWjYpZa3OJKfUxnvLrdkt
         cLRw==
X-Forwarded-Encrypted: i=1; AL+hErGWxbobqjnFQmabztZ04BVectSHh/0Gg8OwrXpQg50Jh/NYZTHCWtmc7VZFmEdtJyKCwtipB2K7t2WQZva0@vger.kernel.org
X-Gm-Message-State: AB4q+uHf3frjYQbGrxdePu6/B7MG0oMe94DoQtBUgHgsTJ51oUNvFrk7
	k63imHfgLwUt7yyWcHWC5MQTt9WrH0SBbmB1lww7gyHuEFb5xe0G1uoNvfMaKJiwwZM=
X-Gm-Gg: AZFdTZdzOhXx7YlT5w0zq4rl+NIEWe5zGfvIH8YyZs87p6Q/R82AJJ7M/FkcFrcbk4f
	qkRWYGCpilvuW3cWgn3r3IfMrcHIBEiV5Ozo7RHTJeFPyhnvHBjnjMZfPcJEp2c5K3UNO+34nVi
	Te1t1CedeWcGuj1JgU1y5SdGNm4eR9VeBzpAz/yG2Gz18Gq/9EcD9s7Qj9sSdzXGSWYNpOM8dRu
	i3NO8jg3IVpCtxwCmuqJux8VBK8CDghYx+tsc4Cy4reKHaEXM+e8uNBDfztpyTrzVLBGNlu80R0
	jXEIFbdUKHmzSLIoLRzuApzherVmm4CK65XaKEdxJwrUu8EUMiK8HG8QPwoJXelqMr5PkHDMQrS
	NB63oJtZKrG8OveDwDQz9sNw7ps7tMJwN6jP0HCrkLZq+PB/LR2/5hu/gRzxcFXAdi9JJSQqrZd
	i1oABZL9I3eHLwGlitgQqT0/n6Oc+O8d2pk5gm2HZmKk52jJxEO0BRbDuxw/J+Jv2Y8Ejt0tSh4
	8/fTggBoCG7CkgbNd+aGes8rdue4R+rY0pZ9JIjc4ctwTolGClpHa016dYvmKvYbLwCWsEoGMs6
	gXrRPK4T4UNpz6du4DfA+XSLTjhvNUISQdbIeq/NNFGGuVdjAJDDIA4n4Hd0V9LkutIhVnRP0F/
	oyqXOrGY60XwYS5cTzOKDE5JsfKo3wjQSE/qIOtE=
X-Received: by 2002:a17:90b:2f4b:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3bbbb7c652fmr2659622a91.38.1797954241164;
        Tue, 22 Dec 2026 07:44:01 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8696489b3a.52.2026.12.22.07.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:44:00 -0800 (PST)
Date: Tue, 22 Dec 2026 22:43:55 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261222154355.dE-Fo%mhudan21@gmail.com>
In-Reply-To: <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
 <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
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

Answering your question about October, and closing out the AT suggestion,
because this board turns out not to be able to run it.

On what changed. I can rule out two things and I have to admit one.

The kernel is not it: both periods ran 6.18 (6.18.44 and 6.18.54 behaved
identically back then, which is why I had already crossed the kernel off).
Receive steering is not it either, which is the one I had money on, since
the wedge-era runs and the recent ones differ there: rps_cpus=2 carried
2.7 GB and 1.5M packets clean, far past the old 30-43k-packet wedge point,
and rps_cpus=0 carried the rest.

The modem firmware is not it either, and I can say that with more
confidence than I expected to: ATI reported RG520NEBDFR03A04M4G on 10
October, AT+QGMR had reported the same build a month before that, and QMI
reports the same string today. So the same firmware was running on both
sides of the behaviour change, and both of the two things you suggested
might have moved - the kernel and the modem firmware - did not.

What did move is the userspace connection manager, including a send-path
fix for the kernel's qrtr_tx_wait blocking qsend. Before that fix the
manager could hang in sendto() on QRTR, and my notes from late October
record it doing exactly that on this board - though during a different
failure, one where the modem had dropped off PCIe entirely, so I cannot
claim it was also happening during the downlink wedges. If it was, part of
why they looked unrecoverable would have been the manager being stuck
rather than the modem, and "needed a modem reset" could have become "clears
itself" without the modem's behaviour changing at all. I offer that as the
leading candidate, not as something I have shown.

One correction before it misleads anyone, including me. I nearly reported
AT-over-DUN going mute as another thing that changed since October. It is
not: my own notes already had it measured at essentially 100% timeout on
2026-10-15, for exactly AT+QENG="servingcell" and AT+QCAINFO. It was
already broken then, so it is no evidence of a change.

On getting AT across a stall. I cannot, and the reasons are structural
rather than bad luck, so they are worth recording for anyone with this
hardware:

  - AT over the MHI DUN channel is dead, as above. Today it is worse than
    in October: the uplink TREs are not even consumed. At rest the channel
    shows rp pinned at base with ~13 queued transfers and db covering wp.
    The connection manager's own AT path times out identically, so it is
    not two readers fighting over the port.

  - The modem's own packet counters are structurally unavailable on this
    datapath. The hardware channels run rmnet/QMAP, and with IPA
    accelerating that path the WDS per-call counters stay at zero forever,
    so the manager falls back to the kernel netdev and labels the figures
    as such. A raw WDS Get Packet Statistics is refused outright with
    InvalidOperation. Whatever this board can tell me about downlink, it
    is telling me from the host side of MHI, which is the side your
    question is trying to look past.

  - adb into the modem is impossible while the modem is running. The
    IPQ5018 has a single combo PCIe/USB3 PHY shared between the pcie1
    controller and USB SuperSpeed, selected by a TCSR mux. This board's DT
    disables USB so the PHY stays with pcie1; enabling USB flips the mux
    and the modem never trains. So the one bus that would carry the
    modem's own AT and DIAG ports can only be brought up by taking the
    modem off PCIe first.

What I can still read over QMI is the serving-cell half of what you
suggested: band, EARFCN, PCI, TAC, bandwidth, timing advance, neighbours,
the carrier-aggregation layout and the data-service RAT. That covers
AT+QENG="servingcell" and AT+QCAINFO in substance, just not through AT.

I did try the one instrument that was left, DIAG over MHI, since it still
enumerates with USB disabled. It opens and then goes the same way as AT.

The host side is fine: open() returns at once, both DIAG channels go from
disabled to enabled with rings allocated, and the device acknowledges the
channel start, so the modem accepts the channel. But a DIAG request queued
on the uplink channel is never consumed - the write pointer advances by the
one descriptor, the doorbell covers it, and the read pointer stays at base
through more than ten seconds. Nothing comes back on the downlink channel
either, with fifteen buffers posted and its read pointer never moving.
Frame correctness is not the issue here: consumption happens in the MHI
transport before anything parses a DIAG frame, so an unconsumed descriptor
means the device-side client never read it at all.

That makes three channels with the same signature - DUN uplink, DIAG
uplink, and the hardware downlink channel at a stall. All enabled on both
sides, all with the host's descriptors queued and the doorbell rung, and
the device consuming none of them, while QMI over QRTR on its own channels
works perfectly throughout. My guess, and it is only that, is that the
modem's own userspace bridges the non-QMI pipes to its USB side rather than
to MHI - in October I found an AT bridge on the modem wired that way - so
with this board's USB host disabled there is nothing attached to the far
end of either pipe. Checking that needs a shell inside the modem, which
needs USB, which needs the modem off PCIe. It closes on itself.

You are right about M3, for the record: the endpoint here autosuspends two
seconds after the downlink goes quiet, so every probe I ran was on a device
that had already been through M3 and back.

The practical limit is quota. This board is a test unit rather than a
household router, on a personal SIM, and at four events per ~65 GB a stall
costs roughly 16 GB to catch. I am not going to buy that without a reason,
so unless the serving-cell data alone would tell you something I am
treating your thread as closed from my side. If it would, say so and I will
find the quota. Your patch stands on the D50's
evidence and mine stands on ring size matching Qualcomm's own driver;
neither is waiting on the other.

Thanks for the careful reading throughout. The self-recovery warning cost
me a day and your confirmation that the D50 never self-recovers is what
told me it was mine alone.

Thanks,
Muhammad Huda Nugroho
