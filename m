Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231308;
	b=l4RVYep04bat4RuVCQtP8LU4KlA1qNdh80Hpoh3+mPtBZcfbfGiV6jqYgldnbSppG9iP
	 W4ZkDpYfsQPcQbGPyQrQoHwWH41mA8WyUWEIMbi/q5FbbBbQEXWXV7H8B1vr2cnVnL1TR
	 K5HrxdyM68A/bq68LuKyXG4pnMPDMjRK38kjB75pmp4jHMmtcVRwOGlM7g17dRq/RwVIe
	 Mj7NrXDikFctqbAN4dvmkOsUT1FNyDNZc6mnFJgRvYAXG59od1x2L1c3ppMprjT+8tnc1
	 +1EmzNp/9oqi7ZWxuwNc2YOJ16tnwbZhIRfy8Tt3AtHbTzOWBNITMzzlnuHZnP/jzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
	b=cHb1Q1uZMo104iBxvzEYForpCsE+lSTYLhwEl0DMPiu+mDgY40OvKYWC31LFjjASC1vf
	 kzToF1bNGw3Ts4xe8i+Mx0pBDhwgBFa9xvE/FJYZBsk4E8zUuHAwdeMmjLV1XTREtZmjc
	 9fwZrKIwz4T3q3Z1un5QeKPu1COdgPAFwfI2xohrK5m1B1BlYB79s+guGtnAZ28qg9ldk
	 019UwIL0WZ3TnbT6a2QL3Mgqw8e0IlSCLS/f+vkN7hphCu6XDGhCNYhWU8gWwTqq2lP0/
	 /3fSBFU+2U8/1qJdUE9YRhH93XmmIqFOkwAjrwXNRug0zHuUNbWTsZXTYNrnO9nIWhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDK8ulZx;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0351F606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0351F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDK8ulZx
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1264769a12.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 22:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797231307; x=1797836107; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
        b=KDK8ulZx4kmMH2nIKf+drttDMWW18pFmL+uujjKp4EAoxaBb4H0N1mPx4omM9aWxiy
         xSGgYhY0CSRFX0+ejrmu0VZNXXCAKtPCiXYOXJPQxAazR6gkULhtGb8ZReBzo3+xllYl
         g2896wQXXzcTw7hVtq1d+B0xjOJnysdmUBU2FXOKf+LPp+YGyN5LnoMAlPYHdclFw503
         oiWHIoWwM+V9cbJA0JO15xSJa75mEB5K4qirG1SPZ77Nw/KSiHrQoSAzC94Legig1xbL
         si8XaVwHL5I40Oc4ZWbcokwEUbkoOMTDYarpJJvE152cgn/nDku9yDSeWJd0x89ErvfM
         p7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231307; x=1797836107;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
        b=JYb7PvupPlyhSOVMCLNSDAg6wMetkIkef2R1lHiogn8LHgke6gTNPKlcQo+gWUFIDy
         BV+kUEa+I30pb3G6FPo5OxcmSzGtUNWKZxF4k7Ostx0kSwex6+gu28cohyV2FaE/lZBr
         +0fp6IiwSsC9bTP0M+UUNn2PD5TfJSa+0pT+BXnQf81fVSLSotvofU4Y60qZMt8tSzsG
         RsMS3tUyHiwK/7NbkYrlomdT7YRggb2W3mu/igI/0siel759H4y5VsvOBVx7QSKy9Sl4
         E9JCjLmG0Fz2X340irC4DwpXFohbEeQRleG00Gv1QgtQYfEJuljRtnPErd5eS+pGq8F1
         TZig==
X-Forwarded-Encrypted: i=1; AL+hErE41ZSwNP2xSJpxxYANUyfrv07c+FZc8B1ZfRIWXwDJnAUvYnzeyUsDcH0TGJJWRFHO6vfnapG4xwkbHoRM@vger.kernel.org
X-Gm-Message-State: AB4q+uGYh8XWo2dMV+TidV/kxWaSRbQXz7gTzgWwqNNBiJI/KCcqHqJD
	paK6fru85nz9Spr54neZvGvajmvTbAxbaCEL0m2vgOCxAgt7/rU2ZjevqgJCBgb+MQk=
X-Gm-Gg: AZFdTZeV1hVTJ+4b5mS2Grdgl66A9Nnj7QPzShaDnCutG8bnxbbU4Do2zahoUTeUiyG
	zxTHi5HfaxwSJufeDGBDy13ykO6QZ8kvswRIM5mOOJ/isrz/uauY3en2xtYNt6XZqCWLesX1JAF
	7svpt5MYVYV/F1uMoqtBVw2ug8422o6+lcJGhv0+IcIv2GW7o7p9HjLTMJHrSTTr/xYUevLIs6W
	kaA36dsshnPBq3Z1bnPY0oYvSxtwCwxyUrLSIe+f+MZ8i6m5YJ7cWX26kMM3fvTUASeULp4qGEQ
	AP6RqCRgTAlNa+rauUubS2M6B7AIXPGYISvtlONxkSc1yOx3pALDt8tkd7hC16DE9+ybtojZNPU
	qMgSlure6e8dEG1EdkPKLhIsX2Cp7wphPSLFSSX4CaH521G/G77Lk8Ha9vktfTODp5COFtqLyiu
	PB8z5+ovTSHSoseOavK9ESbBUqav4FSuCRMqsVqom/cxZBuLAZAqU6TTT9pG4PxXkS78q7iBB9F
	GG7dt8GXPVrFlDFnDo9oVuePCb93dmN3Xr8CbMbZmZT8B4UuEyndmQ7py0kco/G+hpeb9t9HlYH
	IUCJEHfLtXdHD9VeyFyKfyUSi6PLOcY=
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr4009665a91.35.1797231307178;
        Sun, 13 Dec 2026 22:55:07 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm15371329a91.9.2026.12.13.22.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:55:06 -0800 (PST)
Date: Mon, 14 Dec 2026 12:25:03 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: =?iso-8859-1?Q?Ram=F3n_Jes=FAs?= Miranda <ramonjesusmiranda@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] OPP: Don't let opp-level override the required OPP of
 the same domain
Message-ID: <ax-Sx1f9yqGH-Tjh@vireshk-B250M-D3H>
References: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>

On 10-12-26, 22:37, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since commit e130ca9d4873 ("pmdomain: core: Set the required dev for a
> required OPP during genpd attach"), a device with a single PM domain and
> required-opps in its OPP table is its own required device. _set_opp() then
> programs that PM domain twice: _set_required_opps() sets the level of the
> required OPP and _set_opp_level() sets the opp-level of the device's own
> OPP. Whichever runs last wins: the opp-level when scaling up, the required
> OPP when scaling down.
> 
> Before that series, _link_required_opps() handled this case itself: with a
> single genpd as required OPP it copied the required OPP's level into
> opp->level and warned if the DT also had an opp-level, since both would
> end up in dev_pm_domain_set_performance_state() for the same device. That
> code went away in commit 0880d087c98a ("OPP: Drop redundant code in
> _link_required_opps()"), and nothing replaced the "required OPP wins"
> rule.
> 
> That became visible when the Qualcomm PCIe OPP tables got an opp-level that
> holds the link generation (1-4), which pcie-qcom only uses as a lookup key
> (sm8450, sm8550, sm8650 and x1e80100, plus the hamoa pcie4/5/6a tables in
> linux-next). After link training the GDSC of the controller is left at
> performance state 1-4 instead of the RPMh corner from required-opps, so
> the controller has no effective vote on CX.
> 
> Seen on X1E80100 (Microsoft Surface Pro 11): pm_genpd_summary showed 4 for
> gcc_pcie_6a_gdsc (NVMe, 16 GT/s x4) and 3 for gcc_pcie_4_gdsc (Wi-Fi,
> 8 GT/s x2). CX only stayed at its corner because of other voters: with the
> two USB controllers runtime suspended it dropped from NOM to SVS with the
> NVMe link still at 16 GT/s. With this change the GDSCs report the levels of
> their required OPPs (256 and 128; the DT of that kernel asks for NOM at
> 16 GT/s on pcie6a) and CX stays at NOM with USB suspended.
> 
> Skip _set_opp_level() when the device is one of its own required devices,
> as the required OPP already sets the performance state of that domain.
> This restores the old behaviour without touching the DTs. Devices that
> use opp-level without required-opps are not affected.
> 
> The problem was found, and this patch and changelog were written, with an
> AI coding assistant (Claude, Anthropic) while debugging the CX corner on
> that machine; the measurements above come from the device.
> 
> Fixes: e130ca9d4873 ("pmdomain: core: Set the required dev for a required OPP during genpd attach")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Lets see if Ulf has some comments on this.

-- 
viresh
