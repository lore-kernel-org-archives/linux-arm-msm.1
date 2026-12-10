Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944672;
	b=wv+GQICrYKjM/HGrMjLA3q5SqT7LWI+oH8AAVrQLbo2uyrLeaNaaIrb3TwQYrSqJ156u
	 f6qf1S20CUZEbnEX0D5kNC93L8/J6+nmUzVAKCrVfyua9iMLZKJllPt+MtullNK0M9bjz
	 ufuIlxhMmyBAivZKq8UOKEO6sFwlYZk5V5ku5b51lO/s4BL3dk1rtV1pg6IG9izlc/Y9k
	 G0UwRmwk7CxoMN43a8RpHtOi5ZArb+1/BeWLZaH3TLuJGXakSxuXJPDfNRLfKZpWsJF1Y
	 QgHWbHolZ9fDzgMuItLucnW+2VFyC3A33NFR3mdMeEDXjreGvoSQCbcaEHbxG4NmGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944672;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
	b=VxizaPEBiU4Rs8BLtO+WfdI6R8iKUDS2wYnyMcLF1slGCPjzekv6Cwqmx9HSgEhi0oeD
	 RkBmvuECRNTGVwLs2+ZM5P3K45D+tmRZvDG3y1sGlp9/pYIRo/7aUhJrm9RxAfUzb3PVb
	 tLmavKEw7hHV5xizb/bI0Eju4oA95/iZqGg7tqYZfUzY9A9QHuc2vvskq8PVVZMG6naH2
	 5/kwEzwC71iyOHLRLa4QghLII5287PqtV/fwrPKAcPoeoaLxIfWqtmeO9IA2ngcpCpqMy
	 96Vg5i6ca7rpfGSshtTK71rJe6MvIlO69O4UZPKY3jv/8lgs2AlPwccNHEzK2aRD+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iu+UX8u5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PIPVQkwC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B03606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iu+UX8u5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PIPVQkwC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796944670;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
	b=iu+UX8u58aXTnz6UcHF+oPVAXThUwi8XIj9tHUnELHK5rjP15NUNUhEU3qXtQzLmLz/5ac
	MT6TNILu7vQ6jzr3xB3kB4w3XiINKN91Y7fKHoH99ae7HImPTO1uoNPb9mspIYbxQoT82O
	qtmG7tRRhFYWXx9nQ9BN0tFeIby+2BE=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-587-JWB-W-ozPSqmejhOnVOyMA-1; Thu, 10 Dec 2026 23:17:49 +0000
X-MC-Unique: JWB-W-ozPSqmejhOnVOyMA-1
X-Mimecast-MFC-AGG-ID: JWB-W-ozPSqmejhOnVOyMA_1796944669
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso14139885a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796944669; x=1797549469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
        b=PIPVQkwCzJUicxWINyBlywli1lX3PPLyne//3mpmEPsGi+KFwpMsG0KC7az6SWkPAp
         SYTecj3jthhLDSkxex7fY+8MZ65nFX6b3TJy2nNYJL2IJjGDT710JSgLl4uRON2fWF5c
         hMkuz47Sc1LkRTDrxT+OHwyc/LOjmBfsQzqNmxri4wPkKha0g/u826iWFcHVou/L+p6l
         0zAP3M6P68drwz0bklJfDVlG5SPIq/dW1tMeVS9zqoU5J0PZedRCaWwo2efEslPWrBKq
         4U3uBud1rxw7eBKrv5GPN1KLeulFTS/k1c9jB91apQu2piy9f2f+FO7bNTX8UbUQ/fiB
         YXUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944669; x=1797549469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
        b=nJDynBbziP+KgiVOuNcWikLY5IcHXum+5K3+6uM3adWwa8geBnSqwW97K1N8Y2rsle
         14IODtV54K4SfjgCVxAXW8GKeVUB4bXFAfsSGNU8q7+yHPWuSfJcGzsbb+k9DwF01gAi
         A9iMNjLRozPd/8mCZ+Tu1JON8L4WRodtMfhTlwTj4trK5qaN/BgW/GKkoTmO9GGGfRJ0
         0TUXFusu7XjR+zAL4ya6dSeI5Uaoedn9/3yZnjnpT3Cfjdubl+2NNPuu8vN7GLU37NTH
         kFhEyfpNRc2X98Q+0mUi6wyjEDQ0/cczicDALpMAxabpdCmYfI7h3w5AZtvjrM1r+Wk1
         DpKQ==
X-Forwarded-Encrypted: i=1; AL+hErEI2WhtF39OT1S7VpSkK/rVkbTc3v6S+b2LWmL/Zj0tImg0iCBasVAX/SWmyFQlVjhx7LN+4L9RzwVuAGLp@vger.kernel.org
X-Gm-Message-State: APuU4Z+xvSEwQ0v2SWjo7gNRZ9KMps53Vi15Ik7mF+YP5zTYGXkdRTng
	ez8OuTf42QJc6Lspndm0I2DDwUAOJ4gy9D/iML3ps6C1yKlSMgifTkUcgMX0e5sHIO8f6v3t8ag
	fqawObKCdsfUza442OMqFUIRFno42j6BsUfckNQRtIR2GZq1npQp2/AeQbWOJW9W5wCw=
X-Gm-Gg: AZFdTZdSp0ttvAO0qR8gpMWUtTCtbkAkEcRInXfl5lMSOXAIpPVOq6nRgx6mOrpbpM8
	6twiIy2Sx31SLrySgTlMBWaQB7EIFvGp/95XApc39aDNH0ohOoOq5mxQxIsQlPeo1g+myd6XyY2
	Gim/Q4sS/7EjfY817SFwPMxDHV+iWr5ZXnMnnoKZUD1n5LhFnTjyehocII62gAfBKnxejdqz4cq
	4Bh0bzZ9huxJ8h3CHUg5huV2lFQDKAj7NtEmNlukI2b5iBoqQn3Ni3SDZnpohpXUD4s1NsUNqSh
	384YKLayBfY41NnGUJobmck0AhY+/oWpi/V9aeS0IcdJUOLuk80JYPgGcGA5GQ2gOwkaqOhIGby
	Cc64nK9qan/N2RxQBfXuWX0Aq8Ce7KJ2o/KEmoSCo7R6TTX+6t+9Os2/VGgqOxAmp0IgcG/mlNQ
	0hSormcnPPPdWkbs7UXFo=
X-Received: by 2002:a05:620a:1991:b0:949:6f45:8244 with SMTP id af79cd13be357-94ae63c0ea2mr137302085a.40.1796944668922;
        Thu, 10 Dec 2026 15:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:1991:b0:949:6f45:8244 with SMTP id af79cd13be357-94ae63c0ea2mr137298485a.40.1796944668242;
        Thu, 10 Dec 2026 15:17:48 -0800 (PST)
Received: from localhost (pool-96-230-193-249.bstnma.fios.verizon.net. [96.230.193.249])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f3232sm78146685a.37.2026.12.10.15.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:17:47 -0800 (PST)
Date: Thu, 10 Dec 2026 18:17:46 -0500
From: Eric Chanudet <echanude@redhat.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
Message-ID: <axsxIFFo-llZoLsH@echanude.csb>
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>

On Sat, Dec 05, 2026 at 11:39:58PM +0800, Xilin Wu wrote:
> When the SoC leaves its deepest system low power state (CX collapse and
> AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
> QoS and safety registers of the aggregate NoC, including those of the
> PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
> every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
> (PCI0) and its configuration path (CN1), so these writes hit an
> unclocked NoC: a fatal NoC error, the secure watchdog expires and the
> board is reset by PS_HOLD during s2idle.
> 
> Mark both BCMs keepalive. They then get a minimal vote in the active and
> wake sets but none in the sleep set, so the NoCs are clocked again when
> the firmware runs on wakeup, without keeping the SoC out of CX collapse.
> 
> Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> Fixes: 2cc0e7454c78 ("PCI: qcom: Add D3cold support")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---

Reproduced the crash on resume with master (15e8f9651c20), on the x13s.
Applying this patch fixed it.

Tested-by: Eric Chanudet <echanude@redhat.com> # sc8280xp-lenovo-thinkpad-x13s

-- 
Eric Chanudet
