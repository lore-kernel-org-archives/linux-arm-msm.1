Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204180;
	b=W5ajR822kkij3HlsWyIWncgnWQ8YUyj4aDAgdpB/xPcHArnDKhsSMPOww2UeB8wWMwX2
	 sLodsNgJCr/nQPTabqDzJyV2K1AovjpEtXvx85cLaIycxPp/eMgVStTwtwNuVDezfOlFp
	 Sg4gvkq75d8nTXyy9dplYdFRaw0bpPltg8ZA1/zXg/UNb3JreX+3kog9abI4wFSN6wHhR
	 mSmq1/tUSxB/0APcm6H623ugoIP8mBAmMJsDR1jpnaSaQA2WENpcIZ0JvBgqf7dcJ9OiM
	 gDzuBvicCvDq/+GsFSormpRMwXBMrPFkf83V3YpMx7pimevq83JN+iju2TpKZ21zP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
	b=1EPs2BsUiQIDaAeJDX8b7wiKenUjnd0sIUiAuAcftICII3YWt/TaqpySeHU3b6ZNea0c
	 2ShtCwtOnJ5rbWdSDp0nPOUvMivQ9Gn0JvP7MLjmcUhdHGtzllIrr9JE7AbYHWMNDNM6D
	 mqLzi2SeVtugiBMuvA7nkRiRZFPHd/lduMbQj98hITl64JA7w5CetRGQy0wQSumN3sEUH
	 ce5ONSGfnii+iW1/slFKEtMseIzRpHq4oZXcCJanbt33l58aJfO3u9CfGE1Es6dDNwMyL
	 YsTDak7O6KOha5mso9OzkJAWp5ntYsUBcOgPHMrFeiFRGUJCJMdh4XekKQDWZ2JUn/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQsl2oW+;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5784D606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 23:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5784D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQsl2oW+
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b877050391so1362159a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 15:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204180; x=1797808980; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
        b=SQsl2oW+ja/iAuEiHC4F7TeNaeGi0aPmNyAgYzUCX5D9w8T5MpayN1DkPZnVYZCgWz
         Mz8H6GIfrobIYWQ3wExuZpDnnWkzX0PYhkZSC4j47PkcNLtv+EyWm2WssyJJf210yvnL
         xyqzmFxvambWU1PsIvKQ08+fWjr2aW6aVBhv8ipWyrxR/adswzGXLNEyBztvWvw889bQ
         t+u8z/WJ2Bl8UIC5XArb+o3nTiL9L87JBhG1PNXsOtbA8enIFWyHB1XCbX1ihXw4B1Rl
         yYyEq/eTgS9gSldwEcMzWcFVqlvRVTV6O32Bf+ieTDybpkrdKwbcX42CGastWIQEIMRi
         WccA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204180; x=1797808980;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
        b=O/1bpLaaWw0MpJoetQx2yoD0T3C8SD+BJOd4TTV7mobEJqiwE7LpoSsLDg79+JwAra
         mMAKTaazGLc6n4/hPE5XpXjSjipRns8oda2RHzEJmTdOFRrgrDXKA/rYr3fN2CDdDII4
         VqxomIi4vYoOvMAyrtGCEJoVrCqdTzUWRufb5diowXyXP1wqTsSN5yB+hvSwbcTf019P
         HFRxfa3UNt18Vq9uz1aItwIiaWQMwwTiugyx1qpMCYH79pP6fCrtPcj16Q6hvuVTXvwN
         H3zn+2uYa8PD4j4XbuKMhDqPEyMA4oSHDSe/crDluOKdYCVZirfes7+Z+b7RNzptdfyd
         nTwg==
X-Forwarded-Encrypted: i=1; AL+hErHEgJWIgySY7PORcscSznIWxJ4MEKWtdt3jjq4wpc4Tr0asu5enQ1rOP4I5GWitn2N5ydJOk/SYJNEAlMXi@vger.kernel.org
X-Gm-Message-State: AB4q+uEqQdsH9RjPy4LRz37ATsdDtlaB95NzTb4nqd8RxAenKSZX64eY
	tI+AUPs30S0SyZXahK3aVVC3YiIV1qpRyeNRSV7TBuDLy7YULsMP2nyc
X-Gm-Gg: AZFdTZcHlJGCCNBXbUSZwQa5iHDyPyPe/iF0Zga//8zc914ucN9ZlLzIcQpkta3O51E
	JhKRuls39ethpWGyPEQB6uILL8WC2PUo7MMrT0zUsDy47E6mBCq2X3OGxxDrXLmjit6wCRetxkq
	aUDj5N0DzQiLtncB2+BOlgG9pe/iSWUXwNnUgzQZo1hAx2W9X1NPHgqKFHc7NnKlwuiOFlnFEjP
	nSTrAXSgK+31i5p3eTuf98sBurAFj7p9+Kn2dg5rCCo1ctJxFJK3PWIOdC4zJ0qzIquMnfJ0qsV
	MlNPyafYysuOBHUeLvidGoxl+PbkA9fa9TyZDnswnbOjVtSdUvVstchMTnZdmGpMzv5aL0WKhL5
	ffiaCF0lJ0VkJcRqpRzsQYIAO8ZU67Z4MSM+fQ6qIsEGFEIwH4lFXDVBB6a6k0z8ZC70RyacLt8
	2TbhpaKnMB/0Itwj2kgJzxmTs/sq0yGjji5QIVze4oHbkSskCqCwMXoezUuojeScy01N7cNTKaX
	EUiO8yWcv0ixfVvzlvs2SmukCyRK9q7WqyKYrt2pcntOaNv7oXENayKpitVjffWbPhukVEwUURS
	37bvbsYVxZXrutvtu+tsfMXUI8loWOFVehEyhNSocIK2lLAB7W9MWm6RrR4qLyNoso3TXIa3qU7
	APG8ci0b1fpfQ0Hl/onfc1gNu4lSqtCBf4p7At+hd
X-Received: by 2002:a17:90b:4ace:b0:3b3:b636:5643 with SMTP id 98e67ed59e1d1-3b8dcda692dmr3260853a91.8.1797204179649;
        Sun, 13 Dec 2026 15:22:59 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:158:7bfb:5e53:be36:4fe4:d14d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea457508f3sm1908038b3a.56.2026.12.13.15.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:22:59 -0800 (PST)
Date: Mon, 14 Dec 2026 06:22:54 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Enlarge the generic
 Qualcomm IP_HW0 rings to 512
Message-ID: <20261213232254.lW0-w%mhudan21@gmail.com>
In-Reply-To: <20261129175239.Kyoce%mhudan21@gmail.com>
References: <20261129175239.Kyoce%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

Hi Mani, Greg,

A correction to the evidence behind this patch, while it is still in
char-misc-next and before it reaches a release. Nothing here is false,
but the causal claim in the commit message is weaker than it reads, and
I would rather say so myself.

The message says the 128-descriptor IP_HW0 ring "wedged after 30-43k
packets, a few tens of MB", and "nothing short of a modem reset recovers
it".

Over the last two days I ran the unpatched 128-descriptor configuration
on the same board again, deliberately, to answer a separate question on
Steve Meek's RM500Q-AE burst-mode thread. It no longer behaves that way.
Roughly 65 GB of sustained single-stream downlink produced four downlink
freezes, every one of which cleared on its own in about 40 s. No hard
wedge, and no modem reset was needed at any point. The old wedge used to
appear within a few tens of MB; individual clean runs now reach 6.3 GB
and 4.5M packets with no freeze at all.

I also checked the obvious host-side variable. Receive steering was the
main suspect, since the wedge-era runs and the recent ones differ there.
It does not account for it: rps_cpus=2 ran 2.7 GB and 1.5M packets
clean, far past the old 30-43k-packet wedge point, and rps_cpus=0 ran
the rest. Both settings now survive well beyond where it used to fail.

So something about this board or the network changed between October and
now, and I have not identified it. What that means for the patch is that
the before/after comparison spans more than this one-line change, and
the "it wedged, then it did not" reading is not as isolated as my
wording suggests.

I am not asking for a revert, and I do not think the change is wrong.
512 is what Qualcomm's own out-of-tree pcie_mhi driver uses, two
profiles in the same file already use it for channels 100 and 101, and
the cost is ~27 KiB per channel. The deeper ring is defensible on those
grounds alone. But if you would rather amend the message, drop the
causal sentences, or hold it, that is your call and I will not be put
out by it.

For completeness, on the separate question: the stall this board still
shows is not the db_mode wedge Steve found. At the freeze, db covers wp
on both hardware channels, the DL event ring is empty with its doorbell
already holding that value, and neither the channel nor the event-ring
doorbell written by hand restarts the downlink. Details are in my reply
on that thread.

Thanks,
Muhammad Huda Nugroho
