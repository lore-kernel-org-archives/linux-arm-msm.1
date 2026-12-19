Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693329;
	b=qtrc2Qq0dg7DPnBdJ6/YeVBqQcx1V467kezf26rR8DvxYDGh2KSoF1jCApHX3XDGDgdV
	 49pBFih9SdTqXKzex1LoZgpSU/sgU0FVzmTI3a4V6OZtamFYWCsxALYMcRpOfHQBZecRc
	 GQngz0IJ/ODKzLWe12fUxKPPq2mD1BFck563pPHGMdWMKcl7ZdquTizuDT5EFYsPuoXw/
	 P/w8c1zBnUKGAnj7P7vBc9460WPxlDvUy386eYTL1j9U17fqzUo3BYVYlBEZ9zQ30mTC7
	 94zQGyHrlDs/NMtPuYIcRb+GpQPd9w06wIzqEcceVnmGQ+2vP9v+P7XW6nu1o4UUctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693329;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RORARrEZjI62H3VBcrcfDr034cl2GzXEMern+J27CQg=;
	b=Gq4YPqzH3lPQgWxnq8jbCXAD8ExwZ3lRZm16qEav16S3QQOinonM+q1ggFdeOskB34zD
	 sbNpd1400hCzSZUX8MefxU5YaPNsgzUtLutmLD2NdAm7cx+IIkWgu9D2TEnq7FeWFGKGK
	 GFsnVRzJzGAEYbJhMiPRlBKUnvxtWswo2brpPaUpEj9xGKInNsXtYoJbK4deLjs9Hb3mm
	 e3IeymZ1jFGtJIGApXHr9bIs6KY8aETLLI/dcWKHmSa6Fp45CqDhGgcp5rn91F+P98bEi
	 n7IHyUCvf/S3PGDADJxXU+19MwEGYZQkNrnB74Z4oNuS7oLiAJWXFDMo816rS8aPwqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=kfdwiHOt;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE495606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 15:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE495606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=kfdwiHOt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797693326; x=1797952526;
	bh=RORARrEZjI62H3VBcrcfDr034cl2GzXEMern+J27CQg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kfdwiHOt9R/RxmSY1zhVLFDTCw34jXHiyq7NkKvWqg7JfmWxA+0tFWZTeeg/iFpd9
	 EgG3oPwu65By5zKtTNavRjsFMf81iDEohQQKhMO4YsEUEYNurxmgTPrNk61cvFiVCI
	 u9QKJ5KoKWCc/HP8zQS+wPGr8d4Zd0L4y8lrb5c06HeVD/st/ClLIo9trVYr1BGy21
	 PyjFYQ2ltylRJywEpTMYenBFgXgx5lQueP/2vNToXZZpubk9p9q4ofGs9aHN+IHMlW
	 dIpToN1FPdI42HBnN4e/faCscC7zwkDHphAzdvhlWpmkCWgQg2yuwl/B3oFhLTgjc+
	 0WDUTzg0Vh3JA==
X-Pm-Submission-Id: 4js7PP0T7rz2ScNj
From: "Beat M. Liechti" <beat@softbase.tech>
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Sat, 19 Dec 2026 16:15:20 +0100
Message-ID: <20261219151520.13363-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
References: <20261211065643.14520-1-beat@softbase.tech> <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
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

Hi Vladislav,

thank you for testing, and for the detailed report. The CRTC state on
ctl_0 with the encoder still flushing ctl_1 is the swap this series
fixes, and it is good to have it confirmed on SM8250.

I have just sent v4, with you in Cc:
https://lore.kernel.org/r/20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech

It clears stale mixer state on resource assignment and bases the modeset
check on whether DSPPs are reserved. As that check changed, I carried
your Tested-by only on the msm_atomic_check() patch. If you have time to
repeat the test on v4, ideally with Night Light off/on as well, that
would be very welcome.

Kind regards,
Beat
