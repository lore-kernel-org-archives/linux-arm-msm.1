Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131321;
	b=AKyLnh/5NgbkGk8zUL7uOWL6oGpj08k1N4/hpIBjBFiSfQ+QGl3uUQ2V0PtKHHJST5JF
	 xsEIFJ/WGmJmJvmRQEnVjkgC+VX80aiX2FA/RXlxjSvumpu7TbLO5KdAcKNvLaZCNHe2i
	 2bRbhNcQ6/q+WLZmRMURFU0AGer+nVnWq8xrEFNxDga11aVGCaMjnxJnc/W/lHRHX1X3M
	 z5r5aWPs5/CHW4l8jJaAdjoBiA1LGjybnIw4hLu7Uqp1esA/BXExARqNeTC/XEtpTO9yr
	 8HHXr9VXqZMzJ2pyozVaT07UomHVT18wo6eXDFzFhqFEtAwpmm08/el5HT9w0k21sRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131321;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xF/8Gr04AHAopRtOPs1opi256bsj2riKRBVolmaqHY=;
	b=pPvN87XwxlyHX4klLjZz3SD8PFSNgW3we9dMbGcGBtD1aTBE04Tc/1leCt+5bg398GtL
	 D8HpCdx8VPEusKuig/aXa17QaYMc68Edsjt4RKc81tzFnNwdBDebit9RRQJWI2xJP5nYD
	 yb3G0Tv32db3PX9Jqfbd5ay2VsBMWlSanU4BCbyXUQXONMVTnkh1kdNJpecDFf+4ukn8L
	 TYVzowSllwDUl6wVtL4p2K5bpZ4nVxTM1cZMecK/2MaJgzg9ZB2zQqQMWWeIooKnD4brQ
	 10z6TVCFyPfgP5usnEPWG7TTQPEcfuMF1EsfFwYlrhi4piz0PGv7/VXu5MFTHdDMIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=gVDYcSoI;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41196606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41196606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=gVDYcSoI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1798131312; x=1798390512;
	bh=/xF/8Gr04AHAopRtOPs1opi256bsj2riKRBVolmaqHY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gVDYcSoI/DnCTCp/xInvsh9u/U9N8t11N4nvbsHKbtUVqXF1Sbsr9wAacTbsOGHUX
	 nc1GjcEzOgsX7TMJ7VWVbd+pqRiR0QiXUEOBrKpONmFUwlqH+kKSd+2/c6vuxXTk7X
	 6YNueOBZIOkmXZM8pAJDB6djh8HW/qfTfMpoTIUAVwrJKdjnRC+pZ/dgxpNynCKXWm
	 szpb0uS0D7TUSOI6o0Vf6djuFWD1Xl6I7NNOLJ4aPkQOIbrFQoYP7ULKD8CPKKLykb
	 /OPTSZT+YkdPaUMjR5FCbVtNbmsmgLv9CrKPGTvNVoDUy0oDsrPMzfJ1++J6bCvog8
	 DpuYp6lWSHcfQ==
X-Pm-Submission-Id: 4jwFNC579Gz2Sd43
From: "Beat M. Liechti" <beat@softbase.tech>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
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
	Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
Date: Thu, 24 Dec 2026 17:55:07 +0100
Message-ID: <20261224165507.17702-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech> <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech> <sashiko-outbox-279606@kernel.org> <20261219154003.33024-1-beat@softbase.tech> <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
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

On Thu, Dec 24, 2026 at 09:29:24AM -0500, Tyler Baker wrote:
> Since a DSPP is wired to its mixer, reserving it whenever the mixer has
> one lets modesets disable unused PCC and GC. Here are the main dpu_rm.c
> hunks on top of v4:
> [...]
> The rest is in dpu_crtc_check_mode_changed: check that num_mixers > 0
> and every mixer has a DSPP, not just the first. Feel free to fold this
> into v5, or I can send the full patch on top. Happy to test v5 here.

Hi Tyler,

Thanks a lot for reproducing this and for the fix.

I had a v5 ready that turned off the unreserved DSPPs in
_dpu_crtc_setup_cp_blocks(), but I prefer your approach. It is simpler,
and it also avoids the modeset for the first LUT or CTM when all mixers
have a DSPP.

I have folded it into v5, including the check of all mixers in
dpu_crtc_check_mode_changed(). It passes my tests on the T14s Gen 6
(X1E78100), including the leftover color case that failed with v4.

Is Suggested-by fine for you, or would you prefer Co-developed-by with
your Signed-off-by? I will send v5 once I know.

It would be great if you could test it on Eliza then.

Kind regards,
Beat
