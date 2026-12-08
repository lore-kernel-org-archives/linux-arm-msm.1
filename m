Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725800;
	b=QdY0pxxRhfRcddNV+drCyMjWjlugSPG1DcCQwWvkQ5oZnRs+DnL1kf7Xh5neIHIeoZpm
	 HU+7RuUUAbMMN/K2ydKkdgRDuycQmaRo02glIf8GLKEnJQwTJeDxbi5lKqkmI2vgOWDXa
	 5bsjzTxGgv7q2WLXS8ZmQeW4ZIDqy6ERhexGiBSnKFJWO99UEmDNX68cXVgOg2wIm9hQ/
	 xEeCOoFLH0OmTnP56V4FqU9y65YQJdKqv4jgZlrOYQx4LD5KkzkNlPQ39k3jJVahiTAKh
	 FXUwEjtYGTbntMWel4JurdzaX1wvUIcNyhzu9ENPtFLOhfbn+7xgCONBVXxJkqKYOgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725800;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=7CXXSJTNETr7NA8+9GxcXazVjf6ccQ0xhxszXoewgjI=;
	b=k7Ji+Qu1d6riUw2jLGTaQv9gjPoZT8lr4etZfMKcUOh+/1qX+OHFsBM9GCXLly96+iWK
	 HmVfsfpaOazxGOrzfrG7sC1aQV9wx8PZ52Z/w/43Cm19ZgEyipF1IphsvBGxgi0xkkmrw
	 7/YrtG3ZW4NawNm+2ksq8nKtFxzbklqoTZ2JS41dNH/I4H6iImNCGP7swmUrU/qA2pXdz
	 vbZbVydM6wMIwzIP3MI4cxtl35klBmZBx/LTAaLEteHntnkjD+Ci8H7KmzCP8kFbDp3h2
	 coD6IBdoB9+KUztjvS5Aqx3vnL012s+mMwcizVzp5muTppOr2fb/RDwKoGXxhtS2Yaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CAIHMZ7I;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33B9606A338
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33B9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CAIHMZ7I
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 59467C08C8D;
	Tue,  8 Dec 2026 10:30:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BDF3960259;
	Tue,  8 Dec 2026 10:29:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2AE511EA0C52;
	Tue, 08 Dec 2026 11:29:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7CXXSJTNETr7NA8+9GxcXazVjf6ccQ0xhxszXoewgjI=;
	b=CAIHMZ7Il/mJA5kG1/t140mCLK1qENK7PaoeYd9/5x5gt+ku1homgWUNAhd/pUcgappjRT
	MVjotSv9TUDlVK8BN5UVPE7/bs8zWetFNfqm+fxFMUWlxIj/utbfasc/I2Cb6+xp7+u+CR
	u5bHcf36rw/r38tlDHoCd4lrYq2qwNO2ntJtymoUYkT0LRZtGYQTRWwqCMn4skhM3MgEHS
	5CFXggXDLPmh2hz4e5dicgruWKZ9RUM7a8dpafxSmkV/d//eX3CRL1/gSsO8W2ULkDH6be
	HKpi4bBaqHb+nyd6Hil2Tod1ba0tuUuk/j2dWW8HDFH/UwBT6pj9/KymYNboOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  linux-arm-kernel@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Abhishek Sahu <absahu@codeaurora.org>,
  Andy Gross <agross@codeaurora.org>,  Archit Taneja
 <architt@codeaurora.org>,  Artem Bityutskiy
 <artem.bityutskiy@linux.intel.com>,  Bastian Hecht
 <hechtb@googlemail.com>,  Boris Brezillon <bbrezillon@kernel.org>,  Brian
 Norris <computersforpeace@gmail.com>,  David Woodhouse
 <David.Woodhouse@intel.com>,  Gabor Juhos <j4g8y7@gmail.com>,  Guennadi
 Liakhovetski <g.liakhovetski@gmx.de>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Hui-Ping Chen <hpchen0nvt@gmail.com>,  Kees
 Cook <kees+treewide@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-mips@vger.kernel.org,  linux-mtd@lists.infradead.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Md Sadre Alam <quic_mdalam@quicinc.com>,
  Paul Cercueil <paul@crapouillou.net>,  Richard Weinberger
 <richard@nod.at>,  Stephen Boyd <sboyd@codeaurora.org>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Vipin Kumar <vipin.kumar@st.com>,  Viresh
 Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org> (Lee Jones's message of
	"Mon, 7 Dec 2026 13:38:53 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:29:45 +0100
Message-ID: <87se086p5y.fsf@bootlin.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Lee,

On 07/12/2026 at 13:38:53 GMT, Lee Jones <lee@kernel.org> wrote:

> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Ingenic,
> Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
> grouped by driver.  The fixes cover ECC register offsets, return codes,
> and buffer bounds, raw read and bad-block error handling, command
> descriptor validation, DMA completion and unmap paths, and per-chip
> subpage buffer allocation.

Thanks for addressing those. I believe patches 2, 4, 5, 7, 8 are fine
(at least), there is a bit of rework required on the others so I'll let
you set up a v2 for that.

Thanks,
Miqu=C3=A8l
