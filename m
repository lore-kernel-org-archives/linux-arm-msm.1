Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355600;
	b=jp0pTfO8+cI3lAcveMd2grysLVnkS06Q3EcqkO2MQG2UGwfTcVdzvZmDugfbH1DIfUT9
	 Hr3icL7Lic8/0FASXDymEitIhADUxRVLmEaHcOBuxr/Y/Ovi4doLzQeLKHr7rDfzQEtQW
	 Afx2FMlU4B8DM68LGJ/nOzec1gPyiu5Pze2bMQ41iiCCKRJ6Zu1LXJUB63NlRIeSzDGvy
	 MghYkzYJq1MxyPNcf1fdJ/WuzvIILat01uP3SKc2cFQmsLyAcXHoHYleU9KDpNMpLvslA
	 3wigM5bN/R8zG4m2iBKTZbhV+IOWAclj81SLpf6/7EA709lSyZhR5Etvo3ItRX1l9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355600;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rXOZmUISTr85x2M63Xwr87LG6r7u2JQQc9ohODcfm/c=;
	b=MK7/LcAAxE+aMV62fBvYD74s7LUq+CRCDzaEfCgv5e3PrePiLhTmR4DND+dU7Fy3+6OF
	 XbwGEzLKhGbagvT+yd7IZFHGTXK8tTc3b6WuSbrq1WSfqVr1gx8y9jFo0rgxq8Goo6vTQ
	 lds0O/ZvcWXfIo7OlahN+XzNGd3qta7E6ZeOegbMx/AoQGq0P7VAPPyMGdHMAjt1behwd
	 khdbqUeJ1E9MJZK11iV3VcivEA3pdujcHIJwrpAHtrx9Hn1Fvh4KNqvhKVfzzTYn477e8
	 B7nmKOb1XA5A0nhQSx3wcYsjvX3uLy1SC1G4jaVgHg1srl/4P21leMPpZTXqbKmizVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ImR2RbJA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2obmW8Ob;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73565606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73565606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ImR2RbJA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2obmW8Ob
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AC5DE7A00D9
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:26:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 12:26:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797355599; x=1797441999; bh=rXOZmUISTr
	85x2M63Xwr87LG6r7u2JQQc9ohODcfm/c=; b=ImR2RbJAcBZWT4k95epc4K+d5G
	M0Lj/96mMsYVhuId0UaN3h6IBcKy2JWmElVmF+BDBJKKkpCANUKUVL2/bTQxqfvX
	3dtaBlV3h1lvBSCNSZNKxD8Cy0N8j7VL8mZqeVTzfCS9kbIIeYWGnVQgPjsPwQzl
	B33GvYDzCzAzCZDcfo8yXLMnTX0+IY20IHBTZqfWZ05ZDTi7PYub1Hn1PL0oAFmI
	+fnq1T7jV7SIoG2iQpWhm0Cql1AxG6V+PZW2Iy81byyDijVocVwPdBhyGTi6xA9s
	xxEick6PKUrieK4KFRQKxxPWPWuuz3D0xZrHYgn+G+SbBr6EyC4LLlvNihfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797355599; x=1797441999; bh=rXOZmUISTr85x2M63Xwr87LG6r7u2JQQc9o
	hODcfm/c=; b=2obmW8Obl/Zp/DyMWMt/9J4jXQD6X+rsWUFxgjqF1bO8U9SzcGR
	/92T+MMIONVmOC3TGLmAUhzyy8iJA+kxU3diej53Helurs5WF1lvp88yrDFeOo6j
	l4Ps1kuDTTo5pUCXgCYsWEDd6lnxL8Vnzq7o2DJgkGLnBQ83Ex7yEKGbTxjwM7Va
	q7myC5aWcguMfQkxWXrDxKNkxwAmfZbBECxxVEAhNvVKbPVleUCw3jJbJwq8hcgI
	s4DWDRKizcuWgVOWfOTISSvpBIWuMN3KkOIXGc/hPRC6FF7rXg/k7+m0xrxeRRQr
	CztltEB/9gwsfBfpzhETBUBbGXP6Wbt1bYA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797355599; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:bV3juhezxmzyiBqxdXUjFz4EfL1NAzFSpjo3RMXypbz9B50
	+bi045iFe+H3/Z/65vrx7axk0J+nIhIspdy5Kpq3HFdepXgB4WI0WgBkfwTAnLeF
	XCQGati/u3ebEKMTg8NVDzNnPpaL9RN2zqboDh8aUlAUT+0MqdHW9Jv0N1WQHfhb
	DZCSZoqo2WhgyfGtUpuGWqG/u8lFS7cg++FITagEQjqSZhsjrVSaQSNTyO7bHsXq
	wgvCSoBa80EwXi9wl0eyD2GogxJvB91ZXTuBleziS2Ve0kbIGRWqUPG9fef5GrdT
	VSDOdGLQoi+3KY03LNKqFOsqOFCyvXVufnhDMbA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZV7kGGpT8T7Knz3DgypGm2I2+TSwbaMcP4RoUwkzQxk=:rXOZmUISTr85x2M63Xwr87LG6r7u2JQQc9ohODcfm/c=;
X-ME-Sender: <xms:Tngha6U1X80PEprY_GlG5bgVnGxyFawAfuEQJ69B6UUKj09ZXlDgfA>
    <xme:Tngha5L1i7jymPv61ITNfd6mvcvKWD6qx0R6MWVkVRi3SRov4jvAYYGQCyMljE3We
    tGb9cQRLxsnrr1ioevoLkAIURjaNegKtdHJDPRLgAXbeVA8Wp0>
X-ME-Received: <xmr:TnghayCQ7tc0paLZ2uzOO-3Jfj6FKsDE8bqQcL3QtFXNj1y7BzdAPA-VCCokhFk7qeO19nmMLlnnbKxO-JJna5Aa>
X-ME-Proxy-Cause: dmFkZTFQP3YQ28g2O214HoqjEzZn2LpiOp2UUcAWBM/AIzSFIUrfSSwMoMuI7CbLhNdzp9
    NLAcBvrKBKvzZKeiCvAmSMlB4Z7v66jawMqUTjY3VQPNhESvQjp/ubZVdQhBIPKYbxq2iT
    JLSD5VTtTf0Hc8nHK92+pdD4ZkzUna4/B8OEibw1cIzXshA02Ct+7RLc6gY3sXvhT2G/+1
    8PSp1A8zQPDoJ/R4ApGMofLF1466nOHgsuV7S+CUr1Bn0Kl8pPgHKjlys6nuXNsk0s5wsf
    dQ2NfkcpAPlsyHB6RXtryQ/i21kSEtduqt/xTMEZ58M/ptvLTVuMQ9HoVFSnhVP0bayWpX
    ziFIbetdpycQqRGw9A1eP2149XSYTrDGJbtpOx1WU+LypfuhcEbE4rJbSmPW9QqBSM0o+v
    gwjGdTcNtK36RRdFVwkjpF2GBjPePfyYLdQBvxcOTmT3rzwQfkVi0BoO0orAherdU7xDaP
    dwoUzCZeMjt3gpqmRTRyu7U0Ic+i4vfZtLZ4PdDBVr7LYrDVkD1lHnwhLCCIyXUohqJZTj
    zJ9b6a6ao/S4gUKvgfF/HEG4XlkuW39rEeSyvCxpYOk9HZ5vqV7lBc19lXTzLMs9EK1lWx
    x7Eha4s9I7qdPLeb/P1Cff0/wPaoPGrcGdjJkG9vfaG8qP5LwNbKh59q4BrA
X-ME-Proxy: <xmx:TnghaxfTHPH2NFfpVmFBEZ3g6YWLIaDaSjh0X7bm97FZw58SAP3P0w>
    <xmx:Tngha526oJu-NasS7K5mUnWyQdFF0ZymgbpzBwYaTdxgFbC8_SL_iA>
    <xmx:Tnghawg5duveWuFw1yOTFOiWbCNBodbyaXe_sLbueIoo-qMk1PwApg>
    <xmx:Tngha6l0-sRsvfVxv5tlLVTwK-8FareGXoGSk1rr7UoI4VG8kTjZLg>
    <xmx:T3ghaxD0wr4fiySgzZ0CXmSPnPdtmwekfz97_damv5fsRKz2vXEmZQts>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 12:26:38 -0500 (EST)
Date: Tue, 15 Dec 2026 18:13:23 +0100
From: Greg KH <greg@kroah.com>
To: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: clarify event buffer handling
Message-ID: <2026121559-situated-engorge-d8a9@gregkh>
References: <20261215170053.276787-1-mahendrareddy0435@gmail.com>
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
In-Reply-To: <20261215170053.276787-1-mahendrareddy0435@gmail.com>

On Tue, Dec 15, 2026 at 10:30:53PM +0530, Mahendra Reddy Cheemalamarri wrote:
> Document that 4-byte event processing and ring-wrap behaviour.
> The current gadget driver does not use Event Data TRBs.

Are you just throwing a LLM at the FIXME entries?

Please do not do that.

greg k-h
