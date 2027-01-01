Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791692;
	b=YZF7NwydqGJz5wo0/USG3rInwLDzCGUpSkRG8f1s+T4YfMeglUSuzAGo2YsZGrxEyeGy
	 ap3rKFhVTK+OGOhiFxa9b1ZoW5K7Jr3kv4vADyEQzWlgZCMcp0PIRdJJ49bAWgKOFaWd7
	 6zoqcp8UpVpWIq1aZ8wL3Z0bG6kHrjBhJ3MhiyKjH2C3RGtNm0l9RYLs1NZYOVI8Wng2F
	 5fF1VDeOhLEGbNgS/I8MLUduXDQU4W9z31EtT916L2uNDPVBraumGU8933AuVbL6OpPYV
	 +SCYy7iNVdfZpr+Vd9ggPPxXxIZzKs3AChRJGNXT89dXtOpKsHkaIY5ftmxkvpko/aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X7iozzGOX7IhJKo6vo+yy+Gm/J9FAYbBgEZliZXXtsY=;
	b=NqphgpkpcDJ7Mt6g1+Olxn/kSrLkzzAsCy3+L1xdOGgwQhGy/Dn1NcsXi9kQ88GAiD+l
	 w/VVXA76jTz4hpRRvIOjM4JzEjzCiJWxjF8eo1GxFl6sgr0vHUGZ8/2W+cllVfG9R4V7Y
	 KpVpGu5VFojgGQX70zCpe/szsAjnP5zQvaYeNvIR1C9L/hriHcDIMO6OS5XfTK28a9sbt
	 3Ys4SSfgt+c6yv/AcjmJQuk6LmZs0UGSSvLrC9LNxPoa1rx17GDr452Dc9LjuRd4ukzXh
	 WHXzzlcpRGY1O2O1jLzwOTVOohcnUzJrrO2XQBGxR70pN9XT5f4x2O9ER7LqFHO/CPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEwufNlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D1C606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 08:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEwufNlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B28D1F000C4;
	Fri,  1 Jan 2027 08:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791691;
	bh=X7iozzGOX7IhJKo6vo+yy+Gm/J9FAYbBgEZliZXXtsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cEwufNlx8hTVqR4k7VFnd726ww2VyR5P4agxHrzcTMdjD8XoCC2ZXB1CnGf2HzN6R
	 gCD1cgoC0Qc52MtX8icBj9GR1wKJuIQN2ZQrD/RfF6KnB0UXPSC1S+Gs7ygK+IbI6f
	 ewQZrQ1FbqXD+VdB8P/mCkyxIA4oyLopHN0DHH3c5BjfULVjVUaJouwz+dcCuhW7g+
	 b/JtLQvfyF6IH+xoycvpJpqOpX40RFjxzXD1Spx2FiMeO/Aiawy7D0TNCi44BQ6Zed
	 DN/gjwj8yui91sO6YttlrE2ke2HD5d7cnefxnku7NM7P9zV7l/o763Dtisoyw5NIgU
	 eE+kWyUOhGEHA==
Message-ID: <sashiko-outbox-294569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cpufreq: qcom-hw: Mark LMh IRQ unavailable if request
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20270101074556.268-1-liu1298662399@gmail.com>
References: <20270101074556.268-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:21:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cpufreq: data race on data->throttle_irq in
  qcom_cpufreq_hw_lmh_init()
--

commit 06fa4e11dc9a2748575f75fa7d4ba98533320633
Author: Jiawen Liu <liu1298662399@gmail.com>

cpufreq: qcom-hw: Mark LMh IRQ unavailable if request fails

This commit resets data->throttle_irq to -ENXIO when request_threaded_irq()
fails in qcom_cpufreq_hw_lmh_init(), preventing later cpufreq callbacks from
treating the unowned IRQ as installed.

Link: https://lore.kernel.org/r/ff263bb6-1e0b-4cd8-a1c3-82ee162427bf@oss.qu=
alcomm.com

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index 3f420677f5c2f..cc3c5a3f0ae48 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -525,6 +525,7 @@ static int qcom_cpufreq_hw_lmh_init(struct cpufreq_po=
licy *policy, int index)
>  				   IRQF_ONESHOT | IRQF_NO_AUTOEN, data->irq_name, data);
>  	if (ret) {
>  		dev_err(&pdev->dev, "Error registering %s: %d\n", data->irq_name, ret);
> +		data->throttle_irq =3D -ENXIO;
>  		return 0;
>  	}

[Severity: Low]
Can this store to data->throttle_irq race with __qcom_cpufreq_hw_get()?

qcom_cpufreq_hw_driver_probe() exposes data->cpu_clk before calling
cpufreq_register_driver(), and qcom_cpufreq_hw_cpu_init() sets data->policy
before qcom_cpufreq_hw_lmh_init() runs.  A concurrent clk_get_rate() reads
data->throttle_irq without holding policy->rwsem or throttle_lock:

CPU0                                   CPU1
qcom_cpufreq_hw_cpu_init()
  data->policy =3D policy;
  qcom_cpufreq_hw_lmh_init()
    data->throttle_irq =3D
      platform_get_irq_optional(...);
    request_threaded_irq(...) -> err
    data->throttle_irq =3D -ENXIO;       qcom_cpufreq_hw_recalc_rate()
                                         __qcom_cpufreq_hw_get()
                                           if (data->throttle_irq >=3D 0)
                                             <-- data race

This causes a data race on data->throttle_irq and briefly exposes the
unowned IRQ number so a concurrent clk_get_rate() caller can take
qcom_lmh_get_throttle_freq() instead of the LUT frequency path.

Keeping the candidate IRQ in a local variable and writing data->throttle_irq
only after request_threaded_irq() succeeds (initialized to -ENXIO before
setting data->policy, using WRITE_ONCE()/READ_ONCE()) avoids both the data
race and the transient exposure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074556.268-=
1-liu1298662399@gmail.com?part=3D1
