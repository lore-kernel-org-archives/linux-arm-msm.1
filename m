Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314716;
	b=t1dLcMLTlMn+iyjQ6AKaBPtY7Vf8q9uop09oIYv1yocZey+SsBn+aBeQJ1PS7P9Xu8Il
	 j8u5W7bm7RLlGX+peum0BGXT4g/SpnsVNP2O01cwJqKjimJ4lmO14xejfEQOs7pm9bwMN
	 VWH1TX3AHxNZ6qQOFwhJ+dctH01qsWyg/P/pfFd8aZq95fJVPI9Txjsro7NksxOTcTu/g
	 2k76DeuZhFMEqVMqYAFEsh9MPeqYpaxvsELTUM7ifQgnbpWbj3tsUHrg0JEko5b4m6xrt
	 Rm5x/RgcK/wyEKI8SjgpnB4GgPjr96FNnW9Y+i16xEVvFQSNPX9m0SfMFPgIv1D3Y+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8nOF/NHEW4PLxUnnBWFr5OweSVG320SVnWlusxDqalc=;
	b=fAD6HMcQLSlG+4gbdBO7kFXr3J8/sYZZ8FRLu1lwhh57PSfRBJVde2XnU4EmH+vaGvQi
	 l+MqPUHMYWHikGxZMORko/GaBRH7IydpEk/S/RAxf2DPuk1dcMWcM6tk2buTS8y5b03Nl
	 CsdBrLPxLV679MPLYq3xihONtZVGBfsGETjIitdWsRWksOngVPtYQ7leet3I55VEPd+el
	 BwBbn6qTmMA/DAAGnkl5D10gfiBLEpWkoA9ca39YBzKL1Ut+z5lmm5Kz35t0GOtrntivD
	 TH2h6Bej0Jhw0opGt+m3+EdYkVFJrZ8cSn5Ij6+LT17wkFX9iyc3GHSyrG+TKSRImmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=exWGV2dP;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94481606A334
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94481606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=exWGV2dP
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525857cddcso3531366b.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796314715; x=1796919515; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8nOF/NHEW4PLxUnnBWFr5OweSVG320SVnWlusxDqalc=;
        b=exWGV2dP3HOCRnKl8KJJoArKUYvvra4dGDAedSAA2jbet2If5QMNrbSw/q7hIJEUdt
         ka8lVq/4p1dF5QIQI82TpmCx3cVOCwDlLaIKGwawLghfnw1NqD7aHeXIR66nfS8UQ7mv
         FDu1DPB00CZz5JbkvsXrUe5qYEYD2oPNGPvWOrOSNGE9o1ud/BCwqPx4tCT3l8uZ/Ixw
         pdjoiPHrSC742j1B/6/O+KYGmXJ+JJVC2kbScQ7eo5JTujkwD1shUh9U+x1x7fQlj0bh
         4V7v5b/EZbLOux8FZgxQnHR+l5dRBLzM8J2WSSII/7y8Ea/nVGr94uu1+dYu1yEoO+Rb
         ioUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314715; x=1796919515;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nOF/NHEW4PLxUnnBWFr5OweSVG320SVnWlusxDqalc=;
        b=YHCz4DsOgFt4LPw1AuqX13bcVZmHB4VKn6XU/gBH887TTzm7L9Sv/UEwEfAbzwWkg5
         pL6l4oeh8idtBr5EWKWd58Ffi33vycqdBV8YH4IzJz8UrpdrUJiz230FHjM/4qixAXA9
         kkqIW6k7ZyWQ39LkNnw95AwR9A5CK5pdSIH/xnErWKm8hvymBv+9AzYGEb1Caz5G4/fs
         KQLXkfyiDwHG938WVETayjsaSkSsGXtyyL+QQL/18Ga1jmkIMrBUsHMjge5IbfnL0By/
         hpBNR+jSM0FIGf5V5l095rHAsOaxqPT1akRU0GxX9iJEzOkICjZbt8N1KCU2Rak61iwk
         eatg==
X-Forwarded-Encrypted: i=1; AL+hErHuJ+g10CxYW30Tdgoea6iPjCZSBqMsrdVMIZT6WFxJHfAV1d5YkY1vWmKxtbctfXT5zbApqUZUvg1DE2NV@vger.kernel.org
X-Gm-Message-State: APuU4Z/biKYSqroocqwT+93ENB+HGSTgaiw4tXmtqxHjjN2FNPzvqr4p
	3GIu6TBMbtMziPhWs2Fkw4pXm9Z2An3vRIhqluzCbDq6SimEgg4M8wwUV2Hi58tfNCI=
X-Gm-Gg: AZFdTZdKnjm5s0dDxNDICTAxB30PErWevRu/0AFqKEVZd7o70rAEyFegufj9mN33egb
	hgsUT1aZJBETGjA7pQIgLI1U78p7BM3ORoZtWtX3rGuXwpn/vSPsrw9OLO2uLkb3SEzxOEz2fk8
	dYjiK21K9qj9Y433jKRX67bB6n0KZoIQf1DWTKAZAyPMPKprlGrG05Qdi6eSMDXYd9iyQM11CWl
	HgSsxiAMpzR1l4KoP+FJ+Gdxwtlox1icQOEMIXGCON/3yaiVFIb/sSUB4aOxaokHMRlBRo1JTRp
	/ZTE2wp4NVlJelVpRbfDEwyfYcTTwwNjxI9n9hCOe0w6B4lgSuhh436D8QVlCafqdxNV2WUqHYS
	6Brq+2eT30n6xeqcDrNFmQfBoKXpR5z+t2ZrihnDzlcK/ZCPWLFzmLIT3UwHHBOk1eFctYTXY67
	kf+sF1eqMFtzVX6NjCNA/goxG55MpmNMGgRjqPJ4bS4Ocw8x6wScjc45Owog65LWL2k4auO1TQm
	1ARNv4K2f3d5oGoMIheSoq0jKC1808wNxnOE20btTVvh5j0IZG6pgO65IdpSFbGiFIlGt7nc7bH
	9EISUITHnprFpgoLwxNsVhfVKjiBoPIrd7MVVvpOUJxQgLSA
X-Received: by 2002:a17:906:eb15:b0:c24:4128:c19f with SMTP id a640c23a62f3a-c513a5ed086mr2687193966b.11.1796314712620;
        Thu, 03 Dec 2026 08:18:32 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afecbb5sm1470591466b.71.2026.12.03.08.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:18:32 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Alex Elder <elder@riscstar.com>, 
 sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
 <179630588443.3767986.11954138491151588195.b4-reply@b4>
 <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
Date: Thu, 03 Dec 2026 17:18:31 +0100
Message-Id: <179631471105.3767986.8257648807787287380.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3996; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Pfl+Ftp+cD6RTiMWGGKBeOzl5ZTYC/6wvq+Va/h+n+A=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC08KnbAmP/249b25p3tyNsy4/02wqv+wuqsX249RzZ
 rt/9vbRHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIzgeMDLd/TpFx6dp1TD1A
 MoWzlyvL9d5G5obSVQ1Fyw/dVvnUPInhr/AStU/dJiKR2dELm/9GtFbvipwfXGM9vTCuKeS54+u
 TLAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 15:56 +0100, Philipp Zabel wrote:
> On Do, 2026-12-03 at 14:51 +0100, Jerome Brunet wrote:
> > On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
> > > On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
> > > 
> > > > Define a new auxiliary device driver that manages resets implemented
> > > > by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
> > > > device, which will bind to this driver.
> > > > 
> > > > The reset controller uses two registers to control a set of 13 resets
> > > > that can be asserted or deasserted.  Only a subset of the resets can
> > > > currently be managed.  The I2C and PCIE resets treated as CRITICAL,
> > > > meaning their state should never change (and any attempt to do so
> > > > results in a warning).
> > > > 
> > > > The MMIO region containing the two control registers is mapped by
> > > > the clock controller driver, and passed via the auxiliary device's
> > > > platform data.
> > > > 
> > > > The reset driver should normally be present whenever the TC9564 clock
> > > > driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
> > > > the reset driver's config option, RESET_TC9564.
> > > > 
> > > > Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> > > > Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> > > > Signed-off-by: Alex Elder <elder@riscstar.com>
> > > > ---
> > > > v4: - This is a new patch containing a new auxiliary driver for the
> > > >       reset device.  This code was previously included in the clock
> > > >       driver.
> > > >     - Checking for attempts to update "critical" resets is no longer
> > > >       done at assert/deassert time.  Instead, the reset controller
> > > >       defines a new fwnode_xlate callback to check it at "get" time.
> > > >     - The spinlock used to wrap read/modify/write updates to the
> > > >       reset control registers is now handled by guard().
> > > > 
> > > >  MAINTAINERS                  |   1 +
> > > >  drivers/clk/Kconfig          |   1 +
> > > >  drivers/reset/Kconfig        |   7 ++
> > > >  drivers/reset/Makefile       |   1 +
> > > >  drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
> > > >  5 files changed, 200 insertions(+)
> > > >  create mode 100644 drivers/reset/reset-tc9564.c
> > > > 
> > > > diff --git a/MAINTAINERS b/MAINTAINERS
> > > > index aa52ede9a1aa3..8fe319f72eace 100644
> > > > --- a/MAINTAINERS
> > > > +++ b/MAINTAINERS
> > > > @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> > > >  M:	Alex Elder <elder@kernel.org>
> > > >  M:	Daniel Thompson <danielt@kernel.org>
> > > >  S:	Maintained
> > > > +F:	drivers/reset/reset-tc9564.c
> > > >  F:	include/dt-bindings/reset/toshiba,tc9564.h
> > > >  
> > > >  TOSHIBA WMI HOTKEYS DRIVER
> > > > diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> > > > index a3d89c55f17a5..c78c5a817adec 100644
> > > > --- a/drivers/clk/Kconfig
> > > > +++ b/drivers/clk/Kconfig
> > > > @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
> > > >  
> > > >  config COMMON_CLK_TC9564
> > > >  	tristate "Toshiba TC9564 clock support"
> > > > +	imply RESET_TC9564
> > > 
> > > I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.
> > 
> > That was my suggestion Philipp. Both are Ok Kconfig wise
> > The idea with imply is both reference are on single side
> > Both Kconfig and driver string are on the clock side.
> > 
> > With default, the Kconfig ref in in reset while aux driver
> > reference is still in clock. It feels a little less neat to me
> 
> If you're fine with this, I won't object. I just got triggered by the
> optics of a "reset:" patch touching drivers/clk/Kconfig. Because of the
> shared dependency on patch 1, I expect this patch to go through the
> clock tree anyway.

The reset patch shouldn't have touched the clock part, if the order
had be been right, as I pointed on the cover ;)

-- 
Jerome

