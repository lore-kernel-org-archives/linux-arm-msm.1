Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122036;
	b=t05atCN9422XWmEPr/hWHrtPaEulxIM9Fui8FqMHwoNPjyRmmim+RSorgxMu92qZxlYw
	 4LMmKF2I/fTwSvOh1O/mUSxMEtuZzZEml2I07nnLsMWEgP04vczaa+qxxTu/CH4JAxyqw
	 2baKr8EORUacJMAobgNL7xj7RGLfGkjhdCmjnU7hv12ZkFr0EmjKXJ1JZiw2AKlgjcqif
	 zqQ9L6/XfEkwUsa8yUaujQ4CpGjNQZIbIqF1o1b4xRnJj8opTwrDWB3zYpAN4tzCKWhfs
	 6kw+1yORwOzc+2NyfhhlcleDh+XW3S652tOreJFhKVomPbauQTdT/yAjuhrwDCadvfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pGgvp0dMWR2bWphWczW/t+vb9MkVakZZJt0CfB+VtAA=;
	b=wY3ZhVvBho9nuQGqkUCv3cwJZWe6SWzN8arbOOEVjQwu3uBq+gJy4E4xJ6qxOsM5F9VE
	 uVdZbRRbpOTIs3G4hOlsgtBJ4/yoMyutAJWZCqImR867D0q4dIdsCv1ptT4rw9mBjC7fO
	 pU3A7dKxtbs1qbLlK/gw2R9AsnhfiFjd51sJIcScjxPnUn7vZcYvZjzxxqPbNdrHRAJx3
	 AHYsZM8XzbxVKKz++LP5KefyW+WbrfbUlpfrlZUlbPJ0SIhKO8fkFPNEffrOw+QwBon7R
	 48aZyMNKMUnG1mq53JnNcW8iVUfN7vxJ7zH0NcAxvU5RdtqZAd0QDCs0ARG6hk9QW2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtaWJImX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCC2606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtaWJImX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43EBA1F000D9;
	Thu, 24 Dec 2026 14:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122036;
	bh=pGgvp0dMWR2bWphWczW/t+vb9MkVakZZJt0CfB+VtAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YtaWJImXx+DD/IZq4ZNqS6688TTTau+4r82m54BLvFjJ28f5QOuicquB/x7oRmN/B
	 TgQ7bJ1p4Z7hhsJ9cNpGB23Dbhy/ILPW3KiYag1Bjcs6XTZxS+eafAtI5qvKUp2pIo
	 hFb+4a0HSJYYG1Xq4u9hIS2ZBVTpfLaZeooE8CgU1NJOegGEFTdNePC+oltrS4D1GW
	 ubdS5D5nA10tKqepRv7R7jDuvT3o0b95OxTcMmGdMJZH7/y2l7m+o1MgPYMIFGyroc
	 RB05ElRbNlfQSU8DQZdHzRAZxdEfuohZUNZhLz+A7ID9ftA7MMy2SCNUz4n8FQgdO1
	 BFePilxLPdNyw==
Message-ID: <sashiko-outbox-287421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] i2c: qup: skip qup_i2c_resume if device is runtime
 suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261224-b4-i2c-qup-resume-clk-leak-v1-1-2fe332e4c0fb@proton.me>
References: <20261224-b4-i2c-qup-resume-clk-leak-v1-1-2fe332e4c0fb@proton.me>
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
Date: Thu, 24 Dec 2026 14:20:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: qup: qup_i2c_resume() pm_runtime_suspended() check still
  leaks clocks
--

commit b3eb364b26d988462fa426bbc402a4c44301779d
Author: Devon Openheim <devopenm@proton.me>

i2c: qup: skip qup_i2c_resume if device is runtime suspended

This patch adds a pm_runtime_suspended() check to qup_i2c_resume() so it
returns early without enabling clocks when the device is already runtime
suspended.

> diff --git a/drivers/i2c/busses/i2c-qup.c b/drivers/i2c/busses/i2c-qup.c
> index 731bce9f9a923..998a0580c00c2 100644
> --- a/drivers/i2c/busses/i2c-qup.c
> +++ b/drivers/i2c/busses/i2c-qup.c
> @@ -2000,6 +2000,9 @@ static int qup_i2c_resume(struct device *device)
>  {
>  	int ret;
> =20
> +	if (pm_runtime_suspended(device))
> +		return 0;
> +
>  	ret =3D qup_i2c_pm_resume_runtime(device);

[Severity: Medium]
Can qup_i2c_resume() still leak a clock enable/prepare reference on
qup->clk and qup->pclk here?

qup_i2c_suspend() does not disable runtime PM and the driver does not
call i2c_mark_adapter_suspended().  Runtime PM stays enabled until
device_suspend_late() and is re-enabled in device_resume_early() before
qup_i2c_resume() runs.

If an I2C transfer enters qup_i2c_xfer_v2() in either window (for example
from a consumer resume_early callback):

CPU0                              CPU1
device_resume_early()
  pm_runtime_enable(dev)
                                  qup_i2c_xfer_v2()
                                    pm_runtime_get_sync()
                                      rpm_resume()
                                        status =3D RPM_RESUMING
                                        qup_i2c_enable_clocks() (0 -> 1)
qup_i2c_resume()
  pm_runtime_suspended() -> false
  qup_i2c_enable_clocks()         <-- clock refcount leak (1 -> 2)

Because device_prepare() holds a pm_runtime_get_noresume() reference until
device_complete(), pm_runtime_put_autosuspend() cannot runtime-suspend the
device again.  qup_i2c_resume() then enables the clocks a second time,
permanently leaking a refcount and pinning parent XO/bus clocks on.

Switching to SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
pm_runtime_force_resume), as done in b08c9857aa1f ("i2c: qcom-cci: drop
custom suspend/resume and rely on runtime PM helpers"), disables runtime
PM across system sleep and also avoids waking idle devices on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-i2c-qup=
-resume-clk-leak-v1-1-2fe332e4c0fb@proton.me?part=3D1
