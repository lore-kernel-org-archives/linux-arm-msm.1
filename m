Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943725;
	b=sSfOmFeLmgYWgSnmtAeH/4NKlNYXOP6FVmaxIWN8tfiEnewRS+W8dM2X+Ns5P14puY5z
	 A2g2jyclx+0tbq1wKsEOYhpwIZe+kitPvwL7WHNyV8lSmNVrqHo/If2VKgNuHPOF1sZil
	 Y8CB9QlAe2Q5NwWx5LUI4VFVjBkfaT3ySpu6cCMOFOgPKJJE8dlGW4elJtRKv2v2seIY4
	 9ea6UNGj0CqKZwQA2Wry7L4+rZL2p3skuUBrnK85ClVcRwXVHzwSeB6C6rNGNnG90zxG1
	 6mJ/Sdmpwk/JAtLnTnZ7ZKL8f9aybG/nuJ7JZ9mjNW6qxjn5S9pe3Pg10JtZHTziU/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JTDP7/qTDB/C52WVOe1v/2R8tibZ5gXu8OJGeSKirl8=;
	b=TvWuHY2+hRYAgT7iMbMGkYKTOFyKdY0BBuPd1Bln+684tdwlNziW6WVDIA164KnY0Zv2
	 aBkAnx2AxKV4dcILeEcznO75MjK4uKDCAOy50FLVUQerIlv4a1uU/704QEqbd4U0MLsRJ
	 1e3X8K7WRv1dvcD8USmtvr2KLWNTx3LXKvQRnfFe4unxUGagabB8myqDVyTRVHqUYRaua
	 8/2jgR8zxWQCfXmLtUUbwgc/KT2MDVumvBfBrvS1ujDzD1NeD1jJ/hQQme/sAkuA42LGC
	 6X1ljXuyCGlSS6mBWk8Rjw9Fp2JPxG80/7OQ7K0P2y2u5t8T1HliajsHYJImtENG/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGa14asy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D084606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGa14asy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBDE71F000D9;
	Tue, 22 Dec 2026 12:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943725;
	bh=JTDP7/qTDB/C52WVOe1v/2R8tibZ5gXu8OJGeSKirl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GGa14asyAa6478IyWTCIqIKEyPQrA/VRLyIZqgSb8aKMmjIsOVDubVWN7tDndGeXP
	 kjyzIiPTJPe10PDth0W8ZRfVILTFKGjFR9a5kslYfIw/txPfaneOaIHAh7iI9Mm9vw
	 PLc2iXdOG92KXmsAVg+aw16FXl7zkqc79n8nRRTzngjWwzEBzIa+jZI9gK6CZOOopN
	 uwHNFyrbyB9VROssM80ttaJFyBVIH3iLUuzgQSvwKRFJutZXHKIMYbbfRU+uXRdVrl
	 2Kyq9Ap3x3LMkfJIdMD4IBy/DwzD9tHc+n80C41s2LcHIqjUhJb8s+wFy098S3s1fh
	 uuCK2pj17MQcQ==
Message-ID: <sashiko-outbox-284303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] media: venus: venc: hold a runtime PM reference
 while queueing buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-venus-venc-v1-3-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
 <20261222-venus-venc-v1-3-4ead6eabb812@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 12:48:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: venus: commit message falsely claims decoder helper was
  removed
--

commit ab9d6538673c0c16dd4fb93f624705c5b17b5394
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

media: venus: venc: hold a runtime PM reference while queueing buffers

This commit replaces venc_pm_get_put() with venc_pm_get() and venc_pm_put()
around buffer queueing in venc_vb2_buf_queue() and removes the unused
venc_pm_get_put() helper.

> The decoder had the same helper, and on MSM8996 that race silently
> reset the SoC.

[Severity: Low]
Is the past tense here accurate?  vdec_pm_get_put() is still defined in
drivers/media/platform/qcom/venus/vdec.c and called from
vdec_stop_streaming() and vdec_vb2_buf_queue().  If a companion decoder fix
is missing or ordered later, this sentence should probably be updated so it
does not imply the decoder helper has already been removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-venus-venc=
-v1-0-4ead6eabb812@oss.qualcomm.com?part=3D3
