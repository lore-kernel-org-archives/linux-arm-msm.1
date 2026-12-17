Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517293;
	b=uapnknifHSQ456NJY+8b0lAznCjxcKns4zFOjUr2qBk4QQvelIx26AbpYv6vpHZxEqQf
	 hxYuEnG2XFbw39mxwbiGybLNt8LmvMdolTqV6Yvni/PT2b4pdbFRHtKqkdjA06CH3Oevb
	 jjW1KrwB1L5ifbTGP2bEUlSny1bkN+B1Shieho4iBMmbzFmfBx8iHnkLjBrX3zmtR5W0s
	 68/MeV56ryb4tXXileucGtuDrkjYsp+0CkM9UkTxlavDUzaAbsQA/8MMZ4XX48wU8YChv
	 BShkKQxTVU++q+fPfp/7FAcPfRUlPZiGWdYWV/0aVql0YZRr6x5ccZP5MLvecXvOLgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517293;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CBj30GP0N42Uf6/z8MSb2nsFcvTBSK0asQR+zJ4EZMQ=;
	b=AZE7r96iHKv+L9PIY4Lzub8qOqPdIshwF7zSpptbuLFM1T/vwMv3tqrwpUiUgzymfzdi
	 i2wmOmL5bCAXCejWdBZSrEFPDX3DHAnFWLsrrAe7Q0FRXzbK8Gtb53Gr0ix+TkPvlnLqV
	 R8sAHwwwBU10ReX+0EgJJmHr0/Ypwu1Ery/jCZ7cpUPE+jGaocwpz5A8EBkjknzD24qF0
	 sArDWKhX3CYhnVPabBxpL7v4/4qLBvX/NJ2HPh/jUrjLyq/UsT2Rzcd0NsIdSE+/lHT9h
	 wl3jFNCwdMyPhScdfQLugv3DsHuAQzj2bWhhgISrKUhBgFIYUYOoGLAM2CKvSU5TgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrIEPXLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B7629606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrIEPXLZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B49511F01566;
	Thu, 17 Dec 2026 14:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517293;
	bh=CBj30GP0N42Uf6/z8MSb2nsFcvTBSK0asQR+zJ4EZMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QrIEPXLZrfVlmTSzJafiHsJ7RHrh8TrcHuVbTP9CC+bo1THaRc95a00bc6s+ihMfO
	 vJICdzMswaEm0FFjIdUTQgmWTIHizyKAvt00z+EXDQBAG7CE5Ai+F7e5yR/eZVgbyd
	 WnX1X2hFV48F9sZl37vrHYIPYTXuVSaLcXC66w4pITl8NUSeXzDGascaj0eUX6XJJW
	 2UsBAMfuZbYUKrrk67KqFivyZEcTe9GPd0U/y+4+SQt3ZgpKaG4McAhhOw06gaigzO
	 F6yfWSR4tSULU2Aa4rF66ArGFjg1763QQGxjB4LQhnsiOmoenSTc7g7VPJZx9fNvyN
	 czYa9AjvyP9fA==
Date: Thu, 17 Dec 2026 15:21:26 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pd-mapper: add missing CDSP domains for Nord
Message-ID: <3ncg76ztw4agtocjmidmazbfpsefsn2wqdz2ldyqo7golq3bcz@tgjtubsgwm6s>
References: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
 <ayErJ8SGOK_i_N_j@QCOM-aGQu4IUr3Y>
 <fcffe7e7-0c83-469b-b04b-e8c315a52a00@oss.qualcomm.com>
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
In-Reply-To: <fcffe7e7-0c83-469b-b04b-e8c315a52a00@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 04:20:05PM +0530, Mohammad Rafi Shaik wrote:
> 
> 
> On 12/15/2026 5:27 PM, Shawn Guo wrote:
> > On Tue, Dec 15, 2026 at 10:53:52AM +0100, Bartosz Golaszewski wrote:
> > > Each of the four CDSPs on Nord runs in its own protection domain but only
> > > the first one is listed for Nord, so the locator doesn't report the
> > > domains of CDSP1, CDSP2 and CDSP3. Add them.
> > 
> > It seems to contradict with what commit log of 6efbc32fc895 ("soc: qcom:
> > pd-mapper: Add support for Nord") says:
> > 
> >    Nord also has four CDSPs, but they
> >    all share the same instance ID and root domain, so a single
> >    msm/cdsp/root_pd entry covers them.
> > 
> > Need Rafi to comment.
> 
> Yes, that's correct. All four CDSPs share the same instance ID and root
> domain.
> 
> There are no separate instance IDs for CDSP1...4.
> 

cdsp_dtb.mbn from upstream linux-firmware has four devicetrees for
domains: msm/cdsp/root_pd, msm/cdsp1/root_pd, msm/cdsp2/root_pd and
msm/cdsp3/root_pd with instance IDs: 76, 125, 126 and 127 respectively.

Am I getting something wrong?

Bart
