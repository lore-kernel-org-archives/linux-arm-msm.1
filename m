Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513567;
	b=lOxuYEIYgIUHFnF6BZ5CyeXdbCKn/oxu7XAVedcnVeS1S/ZzxOJw5lmfzj4y89dqRBdF
	 4yDs6WX2KaJ9R6K4lC3wFd/A1c7X8zDzjhY3r8vvTxr4mkJDz3jsi4Cm+ExEhjf7MrFIX
	 +06SUwwc4PurwY9fpnl5JY0PDZoiGvHOYC376Mt/P6Mo+p0CFiPlMi6HjaCtUa0KljBuT
	 mlDa9LGzmTmD2IhNvQM/C/ItQIoXljUzgnTxAmggcXZNOe85/WlhgvRD1yPyKdsN1ZYuJ
	 ZMUkdApQDRU1G1ZtoPS0QqcXAQKUHMfZ0S7lgwOuIBUG8Op2xDQeY+aYThI3FDkM7xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
	b=ELa1hpvLdIoldnzFHYc5W/5TmHHGV9qLezuCrscLkEgzEaZm8r/SgZOv1Eu5ecc+3Z8f
	 mCSsO9tZ/OtGtzBiSjuOvqnF8YKyWtV0OUmmV36Z3oAIbJdoX1+E94zOZRR3cGh7AodVt
	 LquLWvqi3sYhKn8VqPD2rCLBube1zVkozmPn03l+Q+lNj/oMhC0j3Xzgf71rtAwemxUNq
	 NMYYP07U73skXUZrER95NzZuT5n+PrJuj5Mx5yOx2/dW5BpPvWi3Wg4g4JeNDnBbR3M57
	 /pqvlf4c2IiurUvQMWhI/sdwuL3XasCiADQBAMxDo9CHEBn1AzmTdbtOxfOY65ME5HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugYeWfd2;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABEF606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 23:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ABEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugYeWfd2
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1491880a91.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 15:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513566; x=1797118366; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
        b=ugYeWfd2g6V8fW56SVIbl8R8QEtK8JsRb6jCxcrPcHUvG34tpc3BprL3JYZM/rCrjD
         tSRUJ9DPyaHwyuZWeUA4SCpfRiD3yO/1WPtA6knnRbdc8EEyGB2QTmMOTX/YEi98jvzA
         KBHJzDW79KcaCYIJMf0Eorl1wtMPyVYa76kI46mX6E31Lx2xzS2QFra4874EkVqWidlI
         CoRW8ncS58ljouHCT8L3057p0Wfrm5OiFhkRAK3YuygiRujDAiE+s+mb0uHHRv2341kO
         y4scvcfPzL64R47W8zoIdVDhL9vp1J2YT02aGOJtVpNlzn10su13We/fS2K/S/ykFpSV
         D+Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513566; x=1797118366;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
        b=XleaWnI6KubzEed80PybAVaQDgicNCUWNQb2GmsEmG5GfnvY7TAM3n/5TC6Zhfvp2+
         XZ07CKuEX6SStQyz8AXciQlyg7ALRnywiZWK9CM42btQMf+llHGiio6TaHvxqcH3ky6U
         uUEGZ27i7FW2bX6M0tqDyz3smaXrn69Dm70mPBYZJKJA8xUvu5a6AqNLSb1VVJhIDRAp
         efJ2ttMTUBJ7zryD0NE6SmxpxrjV+U3icfJOcFoZCuXD8sOyI2A2eoPxaaVvP455sKb7
         RfD6YvgWunOYFMMxwrlluxFS+qLzlFIPoplhuIHkdRM0OGUdLcjTwyz+nKxSzPZpqMfy
         UL3w==
X-Forwarded-Encrypted: i=1; AL+hErGtqHOcsvWicne57pylVvgX2j+0wWrmBaW+ACATotjftS7QBOkpGzD8PZxP61I2TMhDzldguQfeohrGAxxV@vger.kernel.org
X-Gm-Message-State: AB4q+uG5ToLq/ZX3nB+9r9NmCXaPD5FQA1bF+lupjCe11EGFn+Hh+DPp
	Zx4qYw9zG9IhqhN3o8jXH3bJU5EF/f264kjGJ+i7AFTKE9v2L+ZPDvoI
X-Gm-Gg: AZFdTZcKeplKzKOe2nZpjAUReKkg/qw5k7MMxkrLITRCCQR0D8b16Ip0xmhCy+nymwc
	JNAYf1VADRjDmc2lpY/TaWVVjHK7VDH9y58Dh/b+LYIfoItsaDZ288OgwZmEFa5RfVJ2rP6KjkP
	bZ8mgdlYJvb/ih6RcNHgxbuixIVyrcDA3PjtWrMAK0634PkRPh+x3f3akHAfdfvdvZbOSx0JJTC
	GHTvpuWbkpPTy7LNoTyuKHAMnfGGCQtzqhi4YqwxhDqqEM0yrdt3fKBfIYI2O6DxlO7NviCck84
	Pt+LEaemO3U1/8Vuwp2S1h0X0xOk2RGWtNVfGIREqtM0WpWGyMfNRsFMyU5KrDNWzt0RYhQaPv6
	M8V47kT03vjN6HqNVjJnfKoOJeJK8NCYVun+iX6Qnj8+CpnwnY4mMowdGT1CeKzzXoQ360t04Lv
	APeSlctHJ8nTEZUHAn1IEUCJT4Xrc6LeY2MTudTR+BXdqfkw/BRGRE65nfUyT+zKsbKQloxZ5F+
	R5LbGKy+mJKd8CvYL6IdgZ3PJ9f2CLV4KrfO4rWsWrrjw95UbZtPZDVGVQ7Vx2Oe6nhJCfxSpwY
	jRIsIIfhCd5Lwgth2GEVPPrNAdyS/UXGeIHnzDGoPY/blJRpgd1h2MO2pTFL3guUQpWfum6FgcJ
	IaFfWEMlH5jTTP5gMdw==
X-Received: by 2002:a17:90b:33c4:b0:3b4:a6ab:b841 with SMTP id 98e67ed59e1d1-3b5e0672658mr6075044a91.32.1796513566520;
        Sat, 05 Dec 2026 15:32:46 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1b2:7178:4a34:8170:1f5d:d8ac])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616632796sm3124422a91.1.2026.12.05.15.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:32:46 -0800 (PST)
Date: Sun, 06 Dec 2026 06:32:40 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261205233240.sk88R%mhudan21@gmail.com>
In-Reply-To: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

A reply I sent a couple of hours ago left my mailer without In-Reply-To,
so it reached the list outside this thread. For the archive, it is at:

  Message-ID: <20261205232510.MxJpT%mhudan21@gmail.com>
  https://lore.kernel.org/mhi/20261205232510.MxJpT%25mhudan21@gmail.com/

In short: the same downlink stall signature on a second IPQ5018 board, an
RG520N-EB on the generic modem_qcom_v1 table, where enlarging the IP_HW0
rings to 512 removed it with burst mode left enabled - and where debugfs
at the stall showed the doorbell had been rung and did cover the queued
buffers (wp ahead of rp, db >= wp), which does not match a cleared
db_mode. I could not reproduce the stall with the deeper ring either way,
so that board cannot separate the two mechanisms, and its link only ever
reached 25-35 Mbps. The untried combination, if you want it run, is a
128-entry ring with burst mode disabled.

Sorry for the stray mail.

Thanks,
Muhammad Huda Nugroho
