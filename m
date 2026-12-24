Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136954;
	b=I4DISG7L5lXml1ZFGuV2EgwVc/zezCu6tWHuMB0lTp1DgvgYgDzKpYkWrCMfO1u6GnTG
	 hWOny0uMWr5jlA9TStC+V35Qgr97p3yoch8nOQEes3QN9s53gpwC0JOuXNE1zTtnAMnvj
	 s21zVpx1nW1HndC3+Jxi7rxsUUghgClKCWkC1hDGZ3Ti9FzE+UnvM/BKIyRiqYeULXPKK
	 uzNUV5G05hkr+9nuLC00Gpzh8NSIRtKJqjBiOYcclSSno6zAcfVF8rgQ/a/nJbp09o74G
	 wNCvgL6LLC6FdhHuWZKnL91T/2eb7CDZSILu5dF9uP+fuTYbAWJGtRLEp4YOcQSGBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136954;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VyLS34RJloFaZ2ibYB/zQYhAGKZ6G8Hi+kka7yptP1I=;
	b=oSnmL4zDWmUrkNmTuhfRqKq97HjovrY/54GEIDOW3+yWReEUeWjSCeecTE9Egg9HP6+h
	 zXmDtznsfEFyOWFHciIjKG/Ph2f1186k6RzhlNHADDeFfvl/oathj0pMalisPQ94bZAfy
	 U7vTfPFd1ffpfgiAWGd//BV1ka889LE68nzx94ZEJ/Z/jy7A85RLTc1rSL7dHvOZGMzEa
	 /wcAqXdt1IgZ6ZRk0AuR9POpquHxzHFkiQDx/tL6xn1dFplitcQwimzeE7cxYhXCAx2QT
	 Au9yK19s9DLUxpiyoNF/3TbUiZbboZqZYNc1tmBWudfoPrkor1+nFhYnwMmb6N0Ke6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=b0R5yzOZ;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE77B606A324
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE77B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=b0R5yzOZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1798136951; x=1798396151;
	bh=VyLS34RJloFaZ2ibYB/zQYhAGKZ6G8Hi+kka7yptP1I=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=b0R5yzOZal8RRTI/iVjrKR5blTHM6u4YdmPG9QZXL8428PTUhCMvjnWnw6Zw+jkQP
	 HYY6UliSycBGPX2ng4fTeTaWGxHNPobFF9F0t8qUy5FEYkZGiNBEPdN8LqZY4O8Zhg
	 BvgQmOvn/RCiGbxFSfY1Uh3BzV2WhzJkN8mBVJjV1lvhKllwMX/vwJMZ28avCIGsZH
	 uvOP6S0CrRkW/jVBhu9yBQ/NWfihPI+bsa9hsXaKHzNOOPJNsHhdEbMOf91PeiiOPO
	 +Ggmtt0ciifLl/lFX2t7HjDRis7aIvIhAunC3U0pOVAnuMJZtHIkjr1/fSLtWvDjBG
	 DwUcf6G0lMV+A==
X-Pm-Submission-Id: 4jwHSj2nZWz1DF7h
From: "Beat M. Liechti" <beat@softbase.tech>
To: Zhongyuan Zhang <zhongyuan026@gmail.com>,
	Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Subject: Re: [PATCH v5 0/4] drm/msm: fix CTL/LM swap on color management changes
Date: Thu, 24 Dec 2026 19:29:08 +0100
Message-ID: <20261224182908.94099-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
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

Hi Zhongyuan, hi Vladislav,

v5 is out now, so if you have time, I would be glad if you could test it
on your devices.

Zhongyuan: the DSPPs are now always reserved together with their mixers,
so KWin's Night Light commits should no longer be rejected on mixers
that have a DSPP. It would be great to know if that works on your
device.

No hurry, enjoy the holidays!

Kind regards,
Beat
