Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473256;
	b=FfdMI6mHpPN5BcXeQXcSVq682a3Xy66yUBbv/eZbP4XEwBUyzQlqO7zcMkAO78o7MB8E
	 UTfeB/fc0fWWk5fO5r+6JHOikcXpgBPD+RxsROpTwXK1CpOQ4L0NYuN6rJwbWka3DoPuP
	 XybH6ewc0sJqiub/qCMKCPQsgE46fWozElVyReW4YOhgwACnAGLYsx0LB0fH7NqtjazRu
	 ftcih46Cdn5rDAzLFnF5VWPTtXWxoxQnN/sxuACKZh0KWBxwOQ+eigguiFpeCLUUOukAH
	 1JpQVZfe/eddcN20p36S2Wf1Kyqtb7atynkvZIqYKsyIxQTY2pjcRT9N22bEZneMl4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473256;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xYEQ1W8fNLRD0UvEgF/NyAprndmNBaAejPaIc2mZAI8=;
	b=qeKvywl+vjr+B3iije25+Hp0baDT95EGEATOpiNW/zJEmNjfw6yp+dlxK7Yx6rn2QFp8
	 6bDMIkwKX2De7JkTZJUA/tOrNzbfurOC0a8XAytqnD978COTxO3C7Ik6xBNdd6v53XIZM
	 dmpQ6RJwvutgbo4d7Ip5zc1bwFxC9Q/od55ysBZP84I3nq3PEABEDgeWR++UyKvCXL9PX
	 nHeux9r9jd+t1h5hG4egSrZ6env60QGNg3fbk+w7Y+krLGgMpx2ft55wNfj+n0ShMe1mC
	 QcwdYC8+1Ue2ys88pQdwWC082SL7r/eSl1FiZKl/3PaPfOl9f7UNc7VIfd7drER+RZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQuGfQOS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D350606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 15:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQuGfQOS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3E51F000D9;
	Mon, 28 Dec 2026 15:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473256;
	bh=xYEQ1W8fNLRD0UvEgF/NyAprndmNBaAejPaIc2mZAI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OQuGfQOSpm3Xe9fWTGZubqBWjsbpnq2/PhvIdY/Yxh2Ojt1LmWaTI7ymDQs1O0uH8
	 JRTJ8yuHM7/P90I6dk8BUsYB9ogfrCXoN/lC6XaF49XG1fCm6+ECYHgHwiSPbECGl7
	 n1pesm1H6Bl1Nh/zFTu1+UQBI7hilwi6hmjHUzWJiNj9qtVY9UvzBnFohYqFURtF/p
	 oWPb2QWbx4PqQbePDvG5qRbEqY1iWCkASpdixh75aMTsyfNgTKjmAdDpYgtyr7Eb/g
	 ycA11PVV65kMSXr8CH9R5UJgsjanYQXj4qdeXW6jxhumSH43rrWVvckw1etd5lAUuu
	 iIJ8Esb6jBBWA==
Message-ID: <sashiko-outbox-290591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-pcie: Fix the second lane PCS writes of
 the SDX65
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261228-qmp-pcie-sdx65-lane1-v1-1-979e4642cf00@gmail.com>
References: <20261228-qmp-pcie-sdx65-lane1-v1-1-979e4642cf00@gmail.com>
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
Date: Mon, 28 Dec 2026 15:54:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom: qmp-pcie: switch SDX65 to v5_20 offsets instead of
  editing v6_20
--

commit 70226cb7d6c58581d5ad3e9db5c2c54832e23057
Author: Christopher Griffin <christophergriffin05@gmail.com>

phy: qcom: qmp-pcie: Fix the second lane PCS writes of the SDX65

This commit adds the .pcs_lane1 offset to qmp_pcie_offsets_v6_20 so that
the SDX65 PHY writes its second-lane PCS registers at 0x1e24 and 0x1e28
instead of 0x24 and 0x28.

> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualc=
omm/phy-qcom-qmp-pcie.c
> index 85c04c5067439..089bc48f8a64e 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> @@ -4231,6 +4231,7 @@ static const struct qmp_pcie_offsets qmp_pcie_offse=
ts_v6_20 =3D {
>  	.serdes		=3D 0x1000,
>  	.pcs		=3D 0x1200,
>  	.pcs_misc	=3D 0x1400,
> +	.pcs_lane1	=3D 0x1e00,
>  	.tx		=3D 0x0000,
>  	.rx		=3D 0x0200,
>  	.tx2		=3D 0x0800,

[Severity: Low]
Should sdx65_qmp_pciephy_cfg switch its .offsets field to
&qmp_pcie_offsets_v5_20 instead of adding .pcs_lane1 to
qmp_pcie_offsets_v6_20?

SDX65 uses a QMP v5.20 PHY, and qmp_pcie_offsets_v5_20 already defines
.pcs_lane1 =3D 0x1e00 along with identical offsets for every other block.
None of the QMP v6.20 PHYs define a pcs_lane1 table or register
definitions in phy-qcom-qmp-pcs-pcie-v6_20.h.

Because pcs_lane1 offsets vary across QMP versions (0x1400 on v5 versus
0x1e00 on v5.20), adding an unverified 0x1e00 to qmp_pcie_offsets_v6_20
duplicates qmp_pcie_offsets_v5_20 and risks misprogramming if a future
QMP v6.20 PHY adds a pcs_lane1 table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qmp-pcie-s=
dx65-lane1-v1-1-979e4642cf00@gmail.com?part=3D1
