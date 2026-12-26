Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286094;
	b=Xw76l16oS4qOCSfeV8bSTtz+CCBuSDGfYVflbLmn9UxwYCPNzL4my2EFqTb/ZtVRaNP2
	 5i4rP6OdtvarVmwxxxlIO78jNeNsmyhY4cqdUH1lhh4sDbRVVtZ/PkhQZ8A0UQd+3gOrs
	 fpZDxrjG65TZdBGCdFq2pL+x7bgCgTFv+R6l+h66vbSf/lZ2gnMPL/YG7Xb5C+oEBhbQF
	 ZofjL5PTjuXc0E36xPxgD2OSoePLcDMTD41VxXV6LASpXIk8tpxNTOnh4zkIspkDd18xx
	 GQGFloe0k3h14kPVgn3/pJUmOQjLVPDcDK5tHQdREszHYwjVXD+0sdI/yife0WnGvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pMhppbpXvz0oEHu9pM3GNMzSNAqRrwMmDGD6CFB1et8=;
	b=JQY0KDan7SYWTjN8ZvQxoEvwTl9ZErowAiRoKdZpTCcXsn5XkFgWCLWoeg4/CsH9+FlU
	 65dar6neDwVeQHOFbKjuQ95jb0XUsySdll6bbYn/lb1HftoWWqQyPRRDv64AkTs/2YIwU
	 KkWZbYwOHIGakkYdp08kxfRfpa6Sdl+IoD87gTEfOE+yMh4wnBEK20jcTIVQpW8mgmp3u
	 tWvIUtmro6zZlH96s23bU6ii5cc28gujKqkAEdNdX4iLg6kxG813v4La3Mhy4EeqVi7Fg
	 Q+saX1E7FBDI0LCHk8WzQa4i8oeVQTIUcnazTXQ9TLTXWYchxhDlooeffcaQ+SESSBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieUmbvl2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D7D606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieUmbvl2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37191F000D9;
	Sat, 26 Dec 2026 11:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286094;
	bh=pMhppbpXvz0oEHu9pM3GNMzSNAqRrwMmDGD6CFB1et8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ieUmbvl2lVX+lzaYNaeyHXXMUnCeoU+Y2ltMCZ2SRDeCYnR8WkClVwNQcQjNZoLGf
	 sPAB8dAA6Ccmah5F38ApsnHGZM+V5YsJCzYYDyZNuNvIINPDnO69k2+ZPJ78+kGYM9
	 mdDaubm7j9R57f3GUbEw9eLpQU0fl/D4tFOhGSpGtf3xlP8Jgsg2HsmGqYIRGsnUrT
	 zxFAjoggIHkOltmW2mydJqKCyYjBTAmLI56Dgg5nwnszwBShnyXZG2cbrgTdnD5Wza
	 9p1HPYYAivHUONJBVfpIjY9rRVAOXyEU0Qa7HiV3gJcsdr8PeDjiHV39N1yJfe0Kls
	 DYU69JPi9VwLQ==
Message-ID: <sashiko-outbox-288870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] bus: mhi: host: Validate channel event ring indices
 and count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-bus-mhi-host-bounds-v1-1-d08d61eb9237@gmail.com>
References: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
 <20261226-bus-mhi-host-bounds-v1-1-d08d61eb9237@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:54:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bus: mhi: host: missing Fixes trailer for event ring validation
  fix
--

commit 169818e5a4baf1bc995333b845c852701ff03816
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> bus: mhi: host: Validate channel event ring indices and count
>
> parse_config() calls parse_ch_cfg() before parse_ev_cfg(), and neither
> function validates config->num_events or ch_cfg->event_ring against
> config->num_events.
>
> If a controller configuration specifies an event_ring index greater than
> or equal to num_events, later code such as mhi_register_controller(),
> mhi_probe(), and mhi_reset_chan() indexes mhi_cntrl->mhi_event[] (and
> er_ctxt[]) out of bounds. Similarly, if num_events is zero,
> kzalloc_objs() returns ZERO_SIZE_PTR and mhi_register_controller()
> dereferences it even for unconfigured channels. Because num is signed
> int (assigned from u32 config->num_events), checking num <=3D 0 also
> guards against values above INT_MAX wrapping negative.
>
> Reject num <=3D 0 in parse_ev_cfg() and validate
> ch_cfg->event_ring < config->num_events for all channels in
> parse_ch_cfg(). Offload channels cannot be exempted because
> mhi_register_controller() and mhi_probe() index
> mhi_event[mhi_chan->er_index] unconditionally.
>
> All in-tree MHI controller configurations audited (pci_generic, ath11k,
> ath12k/wifi7, qaic) have non-zero num_events and event_ring < num_events.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes missing event ring validation in parse_ev_cfg() and
parse_ch_cfg().  Should this include:

  Fixes: 0cbf260820fa ("bus: mhi: core: Add support for registering MHI con=
trollers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-bus-mhi-ho=
st-bounds-v1-0-d08d61eb9237@gmail.com?part=3D1
