Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208987;
	b=ZdJJtQwP0ht0qLAYZJy3s3H411n1TsajTeDGavt3tNNR195OoCsMDt8R1clOV+Np+IYI
	 PhrB3o6X9fvInoiOlCUdCPgvqBaAnnf0s5tcuSuVvntPwSRC+LeaNXQ2JoS2Ck6KN59iF
	 qi2J1mX6tYcPm5Gb+k1GZoY7Qzwje1M+luGAbJNdelycynZesQDl4qzubDsmjBzcvHkJQ
	 DDJSxxJA7NzWRcTlqNBmy7FKIj8K2KjSiUtoRjQtfWXmvVFI7yJ+dcIA7sB/SE6hBnFVV
	 J2cDG0REJken+t1L8efLTSt4b1/ZSlW08ZxlzDDv8ceSUaUZAzNFkVS4Gw6mOZYQYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WO9k20GygvHViKsYqvIF8nPQDObuvV3kDa1Do6TT5kQ=;
	b=Uz7j6kaELsw3KEdhK2CTDdENZYpaYCCbBQK5+oYFVOiRxsR7qy09V/YOJUluT4tSFhxq
	 iMLSO7odBkolYJsnhBli94idjj6a7zHGta9ZsqpDOc3NmxZvj6IiFl/tEhCqzPoD2pn2M
	 2l2XAE1OcRoUZ8nkQzC0pwHRut6+d7PVk5rXnDPiIAzIBWoVMIAucYKrRw1VUzOGHnLpS
	 Uj0wbrsHljySzqelIsrnOOmacdReJHuC9KooGJqSE48rm0p7h4BLoDLUxuM7UayFu856L
	 8A+rMLxQw3jFX1PHV+lPhFFE0pKxgqb0ZaqYMDVz+pOSQTS5LMWC3xx2QtEAaQSvJYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epqlgom4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DEE606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epqlgom4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D128F1F000D9;
	Fri, 25 Dec 2026 14:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208987;
	bh=WO9k20GygvHViKsYqvIF8nPQDObuvV3kDa1Do6TT5kQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=epqlgom4rsCkNuKdjd0rQKv0Mo6ghRDEbycbjseN1bqFY5VrOYNk7SuXGZgma/CTQ
	 upaA1LBOugTlWExxjhoSpTE8vLRYIR2PH+vRtysxvZSFNS84yywS9nC/Kt8B15CVya
	 p7joNlFaScCoNf/nuWrhYs+flHrZvfVg6+AjOL6kr0r8KPASxs0LDDZ1IdYZquwrQL
	 UJE+x5+jOGLbr1ykXl9RbS0onnoi8GDWmjWlFlFOf4aHPcfrCCdcyON2726p2Mi4Qd
	 kb2G5qa3Gcir8v1ypdkhFDwYRLkZfqt+kRSaBXFpC0UFYr6lNNGHYKbTGYSlpU0y7Q
	 DsXhpnYZX1DUg==
Message-ID: <sashiko-outbox-288312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] phy: qcom: qmp-combo: reuse
 qmp_combo_reconfigure_phy() in typec_switch_set()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liviu Nicoara" <lnicoara@thinkoid.org>
Cc: linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261225141507.27527-3-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
 <20261225141507.27527-3-lnicoara@thinkoid.org>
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
Date: Fri, 25 Dec 2026 14:29:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom-qmp-combo: inaccurate Fixes trailer points to
  896277138c13
--

commit 881ba38092c87d9ffbdc57774775a2eee12bb746
Author: Liviu Nicoara <lnicoara@thinkoid.org>

> phy: qcom: qmp-combo: reuse qmp_combo_reconfigure_phy() in typec_switch_s=
et()
>
> qmp_combo_typec_switch_set() duplicates the teardown and re-init sequence
> of qmp_combo_reconfigure_phy(), but unconditionally calls
> qmp_combo_usb_power_on(qmp->usb_phy) whenever usb_init_count or
> usb4_init_count is non-zero, without checking qmp->qmpphy_mode !=3D
> QMPPHY_MODE_DP_ONLY.
>
> When a Type-C cable is flipped 180 degrees after a 4-lane DisplayPort
> session, qmp_combo_typec_switch_set() runs before
> qmp_combo_typec_mux_set() while qmp->qmpphy_mode is still
> QMPPHY_MODE_DP_ONLY. Calling qmp_combo_usb_power_on() on a DP-only PHY
> always times out polling PHYSTATUS ("phy initialization timed-out").
>
> Reuse qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode) in
> qmp_combo_typec_switch_set() so orientation changes follow the same
> DP-only and DP power-down handling as mode switches.
>
> Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to chang=
e the QMPPHY_MODE")
> Assisted-by: LLM
> Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>

[Severity: Low]
Should the Fixes tag point to 89563a152973 ("phy: qualcomm: qmp-combo: Add
preliminary USB4 support") instead?

Commit 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change
the QMPPHY_MODE") decremented qmp->usb_init_count on entering
QMPPHY_MODE_DP_ONLY and predates qmp_combo_reconfigure_phy().

Commit 89563a152973 ("phy: qualcomm: qmp-combo: Add preliminary USB4
support") removed that decrement and added the QMPPHY_MODE_DP_ONLY guard
only in qmp_combo_reconfigure_phy(), leaving qmp_combo_typec_switch_set()
unguarded.

Pointing to the earlier commit also steers stable backports to kernels
without qmp_combo_reconfigure_phy().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225141507.2752=
7-1-lnicoara@thinkoid.org?part=3D2
