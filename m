Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=wbPiBgj2H3CfvIDpP7sYV4Mi1nSXD8THMV1zpC2x0AAcsCbPEfqwu0dd7z2YqiomqUqK
	 Md0g2MY3Cio72KcEAoijxOT7khqBfGV3ZgJHMhiXxxHM318i/Xf+YYjX1zXJwC09wprO/
	 UpYl06CSgyz5XyGLWz6ZD1yJFhPiN/6UzELeHzu8cbMX+31ZaYbAMKg8p9qzGjlfjRlqI
	 splBpxlm8yFpf4LpUbOOwiQDthPVTqrORuMV88ZdW0oLYSG0jDzQ8GdhwHMqYD/MkQp/G
	 EBme1w6z46GZzQaLlv63eqrgoGVshh/sKO3hHZYtlox1A2mGsTavaRk/flzPh6LrnPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=r9VRtusR/tRpOu4EfXRtKD+ALhl64SBSsAjaldTWUxU7EupvABYTsazP6YdlZAlgaG96
	 J7D9foJrPpRFLbBSfiZHFk8L4aL4MloiHH92+iwox2R682IH60ypCwpYKwRxA9QwQoVEl
	 eFBehuFrjtdOw4tpR4mm94lBaryg/8aMTQdk39ZcGqw8hJ9qY7ABM7xP0npAl98ZLo0Hg
	 jPvJoKcfVFj4UvpLHbzKqDHf453JZf/WtL/ypvoDCCjkEksynUGazWKEK9BRXqW6g4Dz2
	 G/+rGYTjeZQCHVKRttqqK84a5WrhpZ1Ov5PZsG9oXSnA6pAXM97H5Qk/TG67HcJCfzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0841606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0841606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so80228066b.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=dK82P8ENr2pv9YP/yxlkOPPkRaFj5CBIzoGrvLeDc/jVCmn+/reP3t/LX44juEsDNi
         ChtPF5Y+o2Z8ZYOd9GAgSa9d+bFWEowi0IXqmdcqTXqCMAKOKwYkWGaeDKbpHlUnZI54
         I9La2z1C8eXORhzPHxoPWbqgM0GOj9wLkTgq4ebecy8qjeEzR7qW16EB7+E3D4AGcDHM
         knGsnYH+jr0fUBiynVPmD2yd2gAlwlhUXaZKNZeD/xBOG5Ff7H/TkANIFLYyWSABWUjp
         S2BECEFS3Q6YJyVRuk7I9Qc/CTVHk4MFOveYTsBwi2IzrKJyZLsYZf/A18A93JFHoUAy
         Pg+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=8gzPnd7KoZewBrtkYS9dak4tcTnwddn3gWMenhxfR8w=;
        b=spyIpXwR/WLJc3II9tLsuSr5gXcBDFr3b3HbVw44fW835WCgsDL5mV2HCNOS0ZzTDH
         nAc9RLpovzJr8qvMBAMr+GnrFbSUGLV17+84FbV5EJd5kSu/z/9F1enlbNxX39nSLHEr
         Q+fxQHsmu8G/fgaDZj0mUVND/04t2u/BclYvNIoNtiCevJRH3JJsn9gOcrOVCceHrKEd
         MD6nedIZ61zm0hRPDAOjRqOIYr7EasrueHcHMIAYiznKMc21pFc1wb77IUtqX36fsmUt
         IqIsywqGYZyM/bdhmUCf+0MDhG7RB0wxdkhR4wWWgruyhsHC2cbA/JOTAdW+ljjOy4Lt
         nYFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=NADDQJKI637nSk0mD+1/7z60L5KcNf1g3Wkj+39aeZ2IQHtMz/sX1nCogabvIvelj4
         DNZNEZIxdDQLyOBjDyqvgjY4uajoU8Mu1TKOwsDyyGwo6LYy8VosrE6dYDTtx7j+DVZZ
         qyX4k9BgdPHt8scBwDfT6t0mZSM4x2fomW7hniiAI5qxOYoBbSGY3a1MKACWRcIM8aEc
         ODZpZqgMyW8eOkPKKUviwwmALD66jKlBY5zn6Hd923qOgvdtMxU9e3xeYlg0ICH5awaT
         BBdDY0I7g5P07QB4db87FbmetpWcb0FjkVGHUN4o22UA3SwSbJeejpJ2IcBsbSvvWo9G
         +5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=I5HPDrt5wZNXlb+06CLCevP7BmziJ0cR6X1wDqjSTDMAfUfRNJZxgxDejbnrNSEPhD
         RPfoI4XmdjFISIfpNM14fxl36GYpGlUfqHkGnMoJS5kvyw1zUsCiI6I0aipoqIZArAwr
         xcAtU52Egv0TKxzg1pKFOYJumExqs0hFs//K7Aw3xD2VvPDL6eGDS290IzwpshI+KEoW
         nlDBXUOgfIyyv4G1BimAydshdqDribq8qg62DBn2N9+m8zaADVdUlDO837G61f3AG3DE
         j1I6c8IF8z52fI+QfFiiNQC7UfJYEoIh5cg8qaccN8KenCwyiSGpCRDFF5l84xgUP1bH
         xlAQ==
X-Forwarded-Encrypted: i=1; AL+hErEIkYJBLEIrnWJw84QKOlgMzLuVKq0gS4s5i5HT0skLxWSiwwBhA3mZ+9bIh8QAirUksy1i6bth/UQEEbvY@vger.kernel.org
X-Gm-Message-State: AB4q+uFpxCC8fbH+uIyoH2mon7S+yFgQK9o/a2X+NU5UE4JerPeD9tTe
	oQGRMdF4ZzysoIusCs2ET/rh5eREq07TDTxVf08swLhmBbbDAorou6jSi1gZLukmRxQXHUEtYvr
	Jh+e+0N2XtW6HT2WCp6FTWP3fGTF6dCqvwr4QvumF4A==
X-Gm-Gg: AZFdTZddtSjjVQ4T1xdUhwR/dZmdlsLvPgwRoIcn2HKvFPe35u2FwSqjJFceBuFh9rd
	S0RvZjM2XsXjsQURylah8V8omnOSuETCtFp8/kv/kVwVUxRSGdt2sZmKWI4SJE0ell5r5hdHXvH
	SvY5suoNAmryVBC9stJyUXUM7gbtuBb5DqsNTiTz37c54e8YRDyrXQYOlbCsgA5wVnY4WAJ36pc
	L5WQAmjfwfZ1bYHMkyP9E1G3eBfaNMJPuisf+le9JAxB3O+mcJEWS/ET9rWIhoMouCW88sJ+Cjj
	eee+Vba+MdqNGn18eWnFOzqizhQkyGYA7A1MJnknlPivz8a1VbUUt3e1BLO+dCYboW70nvy0drr
	DaXuFqW+qBgbHw4fo/1mOBxzx5aG2AeK11NwFtn4nAVStq8EJQmeXx/kbxGwQN3Fp+s0uCvXcW8
	29ncH4FtiN5r6+9/A=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
