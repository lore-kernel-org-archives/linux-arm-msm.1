Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501660;
	b=fjhukvnKjEkEmEoZjXmoOTvsFGJ/hmvzhWcDTe8R018nfVlpQd34nasxqMSxb2Mz8nba
	 jJTHRxzGxHE9v3+zQt8k8afDvrArpRYB8wn+B5J4t0ptHihf3jzBjqxC+uxcRxLvDVgmw
	 daHPKWJUFT1uDPZXLiFkQGv+7D/prnJf8EH4/TOBkIWJqkEw4z/4XG2k9I2GZQ5hWd+V9
	 y8DbYZXL/Al3fXE5pT6+3E1XyyQKBufyEU+dpL0UfrgPEZGS0s3a7GHfaMFryjcXMpbXF
	 ya+rxEB+DsL0jsoTP/74GtVNGwHURbp/lzk4rsDT6XELoJJVGBhciB5VtNT0UjF/wjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WRYX4oYePkUm+7YJse302uPrl7RCGDQE8jFRobALxA0=;
	b=M+mcrSc7K763u6/wOgeyF6ZqEdOn7ygMDYB3iAYKLhdyzsw/q5K7lm29rFhJOzqfRkv2
	 ZwH04X85wbH6yqCkbLgTLl/g+fjViCpr/6EdsBz2RQYi3MfB41OliUY8yHQS5E2OKQ32z
	 ikEd6lADXyU87IUjz9RVH9GeS7vdIYMANFMeWtm5KLNmn18VhztCjZdeVpJSwWNWXtbGA
	 FJ/MF3ZkqvbfQBUr4JIr6FmS0u5j167dGcuk5Zk77e01RkrGwaJ5PuwWdxVAsURGSF1xp
	 k0CXubCWnYIrCOllQegUa7FFVhQH0HhPDEZuTMQk+Hch3H7iJ60K6WZSibsO57jRVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7xUKYGk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81589606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81589606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7xUKYGk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so4330255e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501659; x=1798106459; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WRYX4oYePkUm+7YJse302uPrl7RCGDQE8jFRobALxA0=;
        b=X7xUKYGkV5ZHaHSfDmysAgSyjAFh2062ZubQuuU4Ul8SxHrC79B4ITCX4uwG2G8GSM
         P1Qeq8cfVytN9jZi1xayWryrTZejf0JEatl1fQ4VtKtpd4pTJvVv54N3EuD3Tt5wtC3z
         CHEacwz/J1tlj9iksi24GU4eduDkfW9JyNwNR7HHd95ljwkSaG67wbCWa/38NTkguJcl
         gtE/NGKbelSY7C3PaSTip4LdrW+OLy3O1k+3v1ytRnur0pAcXdq2quVL4Pwxbaoa/M8n
         Np7ClPL5mvo9vUt5rEbspbXgaOXIMi9IsqnwSRNxVfkcHWurtPr5Lm2cPuLUY5DKBvIm
         0Edg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501659; x=1798106459;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WRYX4oYePkUm+7YJse302uPrl7RCGDQE8jFRobALxA0=;
        b=MQbHYH6PrO+QneSbNNofiM02JNgvmA+pxjQblFpz/qG3SJUOkbWIxxopnvEuBkiNMW
         S6oRbNYPsJ+7/KwSIEWHamIsIlEUZ7QrUfNvmoRFqsMyVPYeDimgNk5K3BWO2qBrYk4q
         mJT6R3fl1o0wyxHjsGHyImwPZm29t9wyD2HHcAlLUAffYpHBzzfHnSOubCS5FYemygfx
         eEQCzeN2aqY1r+At3w+xdj2yFvEFqTa97NefvUSoW4nlcdb5PUPXt90O/eBlz8EYurRQ
         5pQS1zUpCmRCLP/1zrE9hqdl2ILgP6NnMLb3MxKCAiqIrlMG/dwxlUROrZq1XwfllRhl
         4zXQ==
X-Forwarded-Encrypted: i=1; AL+hErE57fUtnS0gK7p9A+BxdkfbrkhFNL2Jtq4aeS0e+S6+MTabXj+39veN+qN4LxHIOxR6SGwU1NIAqy61KbaR@vger.kernel.org
X-Gm-Message-State: AB4q+uE5kzHHWlbakwRgJsT1cL2QQni6V6qcDIfLwwl1FVOI5+vdfT5B
	GPWuzuRqHdCVj/wlvX/ztSEAzSpAf9yaxjMD9Yo0Xni3oIvQKR4V5lQaMVGj/yUuPfA=
X-Gm-Gg: AZFdTZfnIR7AxSMNNpsvWw88u83Sk3+kU4yLn1CIMXo2keL5DjZ4u1Mk4gSxJKBYR9G
	InWQo6sSbagKKpEPvOFEkhuWbiLBarPZCcbZC1LjOGsVyt164X/1/NPM7IyiOVmtKG/Dj3w7y7d
	o5ULI8jJnL4o3GaNin7tSt84qzhv17Ndo1ZoS31nQUujTYeNr6UcpSI1Aywjmb5cJSUYRwnHxDm
	EKvhj5KpGGZ2/7Q4H3oFH4liAc+oNQ7OH+OcClpQ4tkHTYv9LiLYgBQO/BxsJr4n7pSTKBYeoSO
	oWTKa9/AN3iptdwa7kbZWZC9suZ2JJle1WCKZbwCRRXU74mmTi0tw7GHve2SZl3meGquQMOX5g2
	d4whmcNCgsvSv6hcai9ebba6MHvR5PofZoASK/eye+G/6c47DCF6mSHlacIgiqpa/hyCCqoLeSh
	raR9X0Ajf5kUSoAMwMz9K24Zxa1pt0754Z7GfQ5nuhIjXMFLNd27R6WObjQKJUTDnEzK6acYlPY
	ATcO/gDKiYJ8zbvch13ZYyiEMXmTuWbxvSyikVk7QmEEcxK4kutthV/hbWGVuBkp6sHBgf18rTV
	YTdmdHxYslyNPmquvGcCXeHMCNNImwBrsy1ojUg8WnwPUZ5xG9VbmfeWoAVVtA==
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr17319965e9.28.1797501658166;
        Thu, 17 Dec 2026 02:00:58 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm11618124f8f.30.2026.12.17.02.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:00:57 -0800 (PST)
Date: Thu, 17 Dec 2026 11:00:52 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before
 probe has finished
Message-ID: <ayOy1PRglNF94bO6@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com>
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
In-Reply-To: <20261210112606.345505-1-gabin278@gmail.com>

On Thu, Dec 10, 2026 at 01:26:06PM +0200, Andrey Derkach wrote:
> The rpmsg core opens the channel before it calls qcom_smd_qrtr_probe(),
> and probe sets the driver data only after qrtr_endpoint_register(). A
> packet that arrives in between finds no driver data, and the callback
> returns -EAGAIN. SMD delivers such a packet again later, but GLINK
> ignores the return value, so the packet is lost. GLINK can also drop
> such a packet even earlier; that is fixed in a separate GLINK patch.
> 
> The first packet the modem sends is its QRTR HELLO. If it is lost, our
> name service never tells the modem about TFTP or the service locator.
> The modem then never loads its WLAN firmware and crashes 40 seconds
> later ("fatal error without message"). On two sdm636 phones (Lenovo S5
> Pro, Xiaomi Redmi Note 5 Pro), where udev loads qrtr-smd when the modem
> opens the channel, the HELLO is lost on some boots, here or in GLINK.
> With a 50 ms delay added to probe it is lost here on every boot. When
> qrtr-smd is built in or already loaded, probe runs in the GLINK worker,
> which answers the modem's request for a receive buffer only after probe,
> so nothing can arrive early.
> 
> Keep the packets that arrive during probe in a device resource and pass
> them on once the endpoint is registered. The driver data is set only
> when no held packet is left, so a packet that arrives in the meantime
> is held behind the others, and all of them go out before any packet
> that arrives later. If probe fails or the driver is unbound, the driver
> core frees whatever is still held.
> 
> On SMD such a packet is now held too, instead of being left in the FIFO
> for SMD to deliver again. At most 32 packets are held: usually only the
> remote's HELLO and a few NEW_SERVER messages arrive during probe, and
> with the 50 ms delay no more than 3 were held. Once 32 are held, the
> callback returns -EAGAIN as before, so SMD leaves the packet in its FIFO
> and reads it again after probe, and GLINK drops it. A packet with a
> length of zero or less is not held; it is dropped as an invalid packet.
> 
> Probe passes the held packets on under the lock, with interrupts
> disabled, as the SMD and GLINK interrupt handlers do, and sets the
> driver data in the same section once none is left. If a packet can't be
> passed on for lack of memory, probe drops the lock, sleeps for a moment
> and tries again, as SMD would have done. It sleeps at most 9 times in
> all; after that, a packet that still fails is dropped with a warning.
> While the lock is held nothing new can be held, so probe is done after
> at most 10 rounds of at most 32 packets. A packet that qrtr refuses is
> not tried again, but it is counted as dropped too.
> 
> Fixes: 5052de8deff5 ("soc: qcom: smd: Transition client drivers from smd to rpmsg")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>

Can you try this patch instead and see if that also fixes the issue?
https://github.com/stephan-gh/linux/commit/b274fc33d037aead6eba87643ccf7173eed64e90
(you also need the two commits before that in the branch)

I believe it addresses the same issue, but it's a lot simpler and
doesn't require holding packets in a queue. There were some things I
wanted to verify before submitting it and I never got to it sadly. I'm
not 100% sure about the lock ordering there.

Thanks,
Stephan
