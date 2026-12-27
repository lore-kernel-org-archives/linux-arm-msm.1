Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384606;
	b=PGDIWiFdijdMYPk5SVFRzBUzGGjWSCk80GhMWeeJu+oTTr9QapCjcm7OgE22Y+reE+P0
	 BWYPbT42uhaPGSj4R6GmuZo+BTiI4tNxqpCZQMLQTZyHa5IallNcjjMIB0qslW8b8dy8M
	 OK25N/njrGJS/83xGIfyLJv3SgI2LhW3r0s8TZj1IfLJPPeLpsR9ipVjhCNRR//ERyvhH
	 aFWgSVlS2HRtIBcLKRKXM/GEgXnUpXd608T5cq/l2izoyNawhXDrKheNBgt2nNEtOMELp
	 qxQb5C+9xWWvo6xAbK4xme4rOtNl2oKEZjO51N8nOrhGvLWQs4vG8GF4cG/FiBHKFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y8W10h1Gn5w0J6D618T+zYPe9SGKaTJXDp+C8R5nxtQ=;
	b=dHarQVOlFuRrORlTiIwAgra/eXMGPcCVeZGj8+AZxDJiNp3MLyKsA9i09F/jM/tnGSVe
	 T16EOHxv+lRk/YAXC4RI+hekE4vTdB1OeG4kKefu7EvDtZkWTmkABa9IVh9tTjHSwwdmA
	 H0C43TxRTBAOacIXC7e6HUn9NndB3+fuCgmEv2CvAkLETepeMMl9TzXI7zqeL0xN544pr
	 qAW6kZ7ZI+o/7fp1PmrSEnOYbPaA5UodpXABHDuFKzME0qDElDcJoWtFWUxOUpeJSq6cW
	 l7zClk0GDbnx1chyHuVUtst8dkf1BWpCVh6+wgZKCmxOIQrhlczo32QCzCMuIcglQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXjMVS10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D8B606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 15:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXjMVS10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE571F000D9;
	Sun, 27 Dec 2026 15:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384605;
	bh=y8W10h1Gn5w0J6D618T+zYPe9SGKaTJXDp+C8R5nxtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GXjMVS10co9vdUVHWK9lEl9zjovvri+xODJ8YuTxsbCvcrtkRNRlLmkmj2oKIDyCF
	 2KhHd8E47XIzy5uZJ4K88Xii4la/xIu0zZiB3XEMuZ4EfbbtJm2ibg9BIi+DpTVeVP
	 REBMKfjB23Zakf6BFqJDtuRKocj+AP0O1aG9iXghKj3sL94kDBM47IDZ/XrMFrA0iB
	 hYjtPoDOuZZR3WpaqOe4iRIIlw5ZxQMtO7ZQPBlZMJN8RD5mTwNOYYE6nwSIgD2xhG
	 MmVU/3E+FJHefqFIU7BlxhyzpaCBVu1zl2Yy8u+uufHgcfNcjMLGpMvyR1twlWt1Pf
	 bw1hUtGDKAtRg==
Message-ID: <sashiko-outbox-289636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: iris: only allocate the IBC buffer for AV1
 decode
Reply-To: sashiko-reviews@lists.linux.dev
To: Zeknes <zeknes@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261227151023.1259410-1-zeknes@163.com>
References: <20261227151023.1259410-1-zeknes@163.com>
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
Date: Sun, 27 Dec 2026 15:16:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: iris: commit message references nonexistent
  iris_hfi_gen2_no_av1_data
--

commit ef3bf772c3ec6b9957ed1053b76e371253caa938
Author: Zeknes <zeknes@163.com>

media: iris: only allocate the IBC buffer for AV1 decode

This commit returns 0 from iris_vpu_dec_partial_size() for codecs other than
V4L2_PIX_FMT_AV1 so non-AV1 decode sessions skip allocating the AV1 IBC
buffer.

> The HFI Gen2 decoder input internal buffer table
> (sm8550_dec_ip_int_buf_tbl) includes BUF_PARTIAL for every codec,
> including platforms using iris_hfi_gen2_no_av1_data.

[Severity: Low]
Should iris_hfi_gen2_no_av1_data be iris_hfi_milos_data?  There is no
iris_hfi_gen2_no_av1_data in drivers/media/platform/qcom/iris/; the non-AV1
firmware data table sharing sm8550_dec_ip_int_buf_tbl in iris_hfi_gen2.c is
iris_hfi_milos_data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227151023.1259=
410-1-zeknes@163.com?part=3D1
