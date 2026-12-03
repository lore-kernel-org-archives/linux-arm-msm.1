Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305888;
	b=tgWZxndQojgGBhvNPxZvnZreHdJOk/N2KCw2T7Pz/KmC53mqCn29dk1UWe3VwASL31oe
	 9KdCPxXbPqcBLICe1hdgSt0Mow/H6UNCSuHe6ooVhqiJ67fEc6+jOMhdh41me50/kVCKq
	 UAEghrRFrIQBzaCTbqqs2bjq0JZiv7H4DoTwhfemon8ZPjwk3RI9qNoZq26g+z1uzU7SP
	 Pd5rpEBLfwuutFBLyk9YaUNiUErL6dgoRlgtEhZUhjqXMS9MpkM2Mi86vZ0wqskT5nyGP
	 gTSPrfkBEa94fI3iYpKqDjuvN+2/tS6UFJB9A8FQUJP/iqXLtgwUDFB8hiUomLB5ZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
	b=h0E4FRQAiv5kFwDIleob6ke5DeVBpxsLy1XEfClW9pUIvSpp+FiGy3iIQ8ihRO+8LH2k
	 3J0EXUfUsL4jgmZqmy+iazPsTa0RInSRKwvQBGmAsD5V6p5ao8Uk3bH9fENr2h21VyPfK
	 +FqI8mCcg99vlavR2OCbVN1A2a/1uF+sTxWfjIPQOaObjHarfL+b9aQYrRh1Lku18Hw8y
	 Oa1QtXwMklHlQrwcWz8hS0q1pLn0C1PqBNtZWcF72uLxNDa4KBnjST/nbnH3o4qhcqpph
	 LyBaQJZxYgZJ890WtQoAxdra2e0c2NUhhJqcwvaxBBXlQvz6pQYTboOVoxzzedieySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LtLCflmH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3048606A333
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3048606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LtLCflmH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso145540325e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305886; x=1796910686; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
        b=LtLCflmHsqYKasSfKJmufO9Kc70c8DKf3kI6Wxse7YAQA0yzXhywskLn7ycMaQ5wyA
         A9tQ5cKbbJaBcVyQFqEoI3UqdMyZGcCw/BPUWceXc+aL4xCHpSa51KKA7yuAPKv8l4EC
         Ndx+PYkW7gB6KR+FphnOZH8604Zte30Uaabcs+aqas45eAWLjvopluWPGSFIovbAlBKN
         RJRh8gY6NkIyhNoNxiWn4Ai9jYLIPfW73TJsbqLlBrifxCL/Aigw+k+mi0JzHKvWSX69
         SfWhY0h8lT6jt0lnM8FpOCArft81NGA2yDh0c7nOgikn17yZIMloNr57Gh2kF6gi5zvc
         TkVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305886; x=1796910686;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
        b=oRD1xGTbykGjQk/vSbRuHPYAJREFqDulO18OWdGa6LYMBn88c9Xms9YJaBvGzQZcJQ
         Y2eDGZT1p7xv693HluYZ9OWt/KfuPRxk5IwOeJe8KVpD/MAcD7RUZ9pTCGrQvwYABnXY
         P5JgUkuCjn/J8U/qrd8kmcp0q8U8SKuTNobXxVpWIzG/a3BKb2dDXpnqN+TijQNvCE56
         LIdoMQ85d/IGy2zkiXLshrbtHaMVI++YukxjbBo2z2cnxliGeIksYU4r/QIKYYlyaiNQ
         zTZUmTAf6nIyg0Oox3YUZ4Ec545aMDcheh5zCzvkg4PRe7f1j+dWOa4xOAtQWA5TXIM0
         5blw==
X-Forwarded-Encrypted: i=1; AL+hErFHQnt5IRNEzRGLChtyCN/CuEGmrG5FJr8UIjFr4pT3PKSADuOtkF6ZJhL1XswEYUUneY/Oym2tYqSjc2m4@vger.kernel.org
X-Gm-Message-State: APuU4Z9pfWbi2jv64A9o5psKVDw4IKMhVUNXd5Ws2lQ0/gCNJWe1amwf
	W8MEl0mnRl23h2lbx5NodEE3yyDVtv+sByhWxxRKfbIPesSU14VXM5bKv2L1MRQp+2U=
X-Gm-Gg: AZFdTZdPi9yfUhddLZv/8IfLxfrbZ3LfiKifrzaeT7EpHQUCEsUQbXOngYsDbSfvpoU
	oxAv9EbZSBg5kiu7kcVZT52NXlnG0NkNMfpmVs4srNDD7pu2DHnEuXT1sEMhpvd4/sNMVi5okp9
	/NNaXYAj7SafVx9dSPtZy2J82D6rGNdyy2q0y02KuBK+Ab6YXsh2CDpG0imNP2StxDw7hxDw0kW
	qYXa6Acu6lIkNNzdp7H0Omg2KKCC+G2BZYSh7U7C5rSFE7ExTdMVL4RBCOJlbQEkeB4bO6h2Ken
	bFsvOeTPdBOzfzg/JqNj8c2h8dushWq8F1tPZr/gbNvcbtXYTO2kemMqY1D+7xP9Uf/votonQ2s
	50fhvL44ZjGS6peM6uK/xfayUS0IryI1eCZS41mBsEn6iWv8KGMT7avXh3XlPsQfV0bEnxDR4kB
	Ww8Z4iWaZs8nDZDwt7Mvv/Bq9Id4kW210tIFoGqNT8gZSOQ8LfVhD2iIbPyF2iaHNe6+FHtiFYv
	uQ1yYpOrlQFjgK/xBP8pKTJcEcFAqKZLXnt0b03oqbJPtXrPUWE7jKHF/SltqQHe4lE556iAnP+
	pBCyuOo088n9KfSsvgP7FX8FN8bHAeiDcsX7ML4sMGLmpwJw
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr877160275e9.16.1796305886295;
        Thu, 03 Dec 2026 05:51:26 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm89880155e9.0.2026.12.03.05.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:51:25 -0800 (PST)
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
Cc: Alex Elder <elder@riscstar.com>, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org, 
 konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de, 
 gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
Date: Thu, 03 Dec 2026 14:51:24 +0100
Message-Id: <179630588443.3767986.11954138491151588195.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3284; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=6up20wntL7YVctkEeozkopSOIaV/xwus7cv2pL7X27o=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCxXfsGRUWN7p5zH0QF2A7aQczi0eh7HM5fg85x5PTq
 j/N/uvSUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIlEVjD809vRG72IZSffSYbP
 k3QUD3/yOJ+e+tVsLdP8TanmMfv1mhn+8K5PFBc3ZZordJNruU/65q0zny3c6BMXUPi0LX9rO0M
 dEwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
> 
> > Define a new auxiliary device driver that manages resets implemented
> > by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
> > device, which will bind to this driver.
> > 
> > The reset controller uses two registers to control a set of 13 resets
> > that can be asserted or deasserted.  Only a subset of the resets can
> > currently be managed.  The I2C and PCIE resets treated as CRITICAL,
> > meaning their state should never change (and any attempt to do so
> > results in a warning).
> > 
> > The MMIO region containing the two control registers is mapped by
> > the clock controller driver, and passed via the auxiliary device's
> > platform data.
> > 
> > The reset driver should normally be present whenever the TC9564 clock
> > driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
> > the reset driver's config option, RESET_TC9564.
> > 
> > Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> > Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> > Signed-off-by: Alex Elder <elder@riscstar.com>
> > ---
> > v4: - This is a new patch containing a new auxiliary driver for the
> >       reset device.  This code was previously included in the clock
> >       driver.
> >     - Checking for attempts to update "critical" resets is no longer
> >       done at assert/deassert time.  Instead, the reset controller
> >       defines a new fwnode_xlate callback to check it at "get" time.
> >     - The spinlock used to wrap read/modify/write updates to the
> >       reset control registers is now handled by guard().
> > 
> >  MAINTAINERS                  |   1 +
> >  drivers/clk/Kconfig          |   1 +
> >  drivers/reset/Kconfig        |   7 ++
> >  drivers/reset/Makefile       |   1 +
> >  drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
> >  5 files changed, 200 insertions(+)
> >  create mode 100644 drivers/reset/reset-tc9564.c
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index aa52ede9a1aa3..8fe319f72eace 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> >  M:	Alex Elder <elder@kernel.org>
> >  M:	Daniel Thompson <danielt@kernel.org>
> >  S:	Maintained
> > +F:	drivers/reset/reset-tc9564.c
> >  F:	include/dt-bindings/reset/toshiba,tc9564.h
> >  
> >  TOSHIBA WMI HOTKEYS DRIVER
> > diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> > index a3d89c55f17a5..c78c5a817adec 100644
> > --- a/drivers/clk/Kconfig
> > +++ b/drivers/clk/Kconfig
> > @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
> >  
> >  config COMMON_CLK_TC9564
> >  	tristate "Toshiba TC9564 clock support"
> > +	imply RESET_TC9564
> 
> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.

That was my suggestion Philipp. Both are Ok Kconfig wise
The idea with imply is both reference are on single side
Both Kconfig and driver string are on the clock side.

With default, the Kconfig ref in in reset while aux driver
reference is still in clock. It feels a little less neat to me

The reset needs to select the AUX BUS though

-- 
Jerome

