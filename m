Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928945;
	b=A9afAowFOgqkAGUz6uHQlLAhKqlLeks0UYqegJJPcd6G6901UQJoAw+oabLiQGSxmViA
	 8oy3PXoj2uRfGwrfOSGg9VO0gyML07Ae9ycuJeLaJJlyKvbJmwv5uu/btplHqtek9M7Z9
	 mYTJR8isNy7vo7egVxXAb72L9OIBbUwKpOEHtE2W5sMAVbSfUUU/9wYoW7/lNXXI6NxIt
	 5ipeOkTDRQ59paz40R4jAREQkYGvDIAsHcrFyRDavI3JJc4Z6weKWV+msF1vgI9mpqNJh
	 tQXF3CEE8gA+O0OOahYDG/DrbFQRcilUsAEXuaFsE51aCEY5uOESLwhW+nTRU9C1cNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sdd19ItPiSEO0h3Jn3sAa3mxSA8uXUKImQ+vUf/T9vg=;
	b=XBp28skjSWIB7c91fhE29Vr8o39gg3E8ZWLNiaGStMJmprMJXaBqq5bd1ANODqQ9n4/e
	 f+IstUz5IBeodLB2ynlOBI5Po8sBPYnyirK2I5rlWuLZLVlPxOtmyaaGZgFkbcH4/4cP6
	 xQ9V9ul+ZSJuhf46EaasEKNgQjpru+4vl6TNtIjBcu3kK5v+tdKxnjvHLb651Sn+hi5TA
	 d/nL+N/mZJJesP5vvgnXeOhU+y2AFVUTGX1gZCeAPGzEryiNKx09Me8ZJ75kF6cgCU5IU
	 uHIRDJrYX7LW0zWM9AUOj2Ba+L0bfvOH654mg0LXZoaMTAD9cMuAx4CLBJ5diUGOWYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pni392b1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0428606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pni392b1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4C01F000D9;
	Tue, 22 Dec 2026 08:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928945;
	bh=sdd19ItPiSEO0h3Jn3sAa3mxSA8uXUKImQ+vUf/T9vg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pni392b11m/HVsBHgCAqvNaP9c9PxPJf/BqP7DJPHsOnpULIaAIL9nNS4ptSLjeUL
	 GC/5P1Qj2SiKSRAt7adV+3aOgXT+Prmkxs42mcN5oEHDH0xENeJ0TfkJWTiJC7o1SI
	 sDyrKak9yVpQVL+TbvV/UeEa0iK13UI7gguAWVl7rwrITAa1I41b1RBGUSqWW7v6XV
	 xiOliBIdU9N86VBq2ei2Rjs+j2vZthAH0wexijO+pxXZlI75v+R4X/q/koTJZS8+f5
	 NvF9r/Z5Lcg0T2+NP5JW8/FJDHOnYmwpjWFj5XeaV1p82i2vRW37Go+EpT2cp79rvd
	 9D8qYoG8xP+Fg==
Message-ID: <sashiko-outbox-284012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cpufreq: qcom-hw: Fix reported frequency when not
 throttled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
References: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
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
Date: Tue, 22 Dec 2026 08:42:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cpufreq: qcom-hw: missing release-acquire ordering for
  data->policy
--

commit 96ff0411fb2c96ce2ffad8305209e95459c40806
Author: Alexandre Rapaille <alexandre@rapaille.org>

cpufreq: qcom-hw: Fix reported frequency when not throttled

This commit clamps the frequency reported by __qcom_cpufreq_hw_get() on OSM
platforms to the lower of the LMh limit and the requested LUT frequency, and
moves the data->policy assignment in qcom_cpufreq_hw_cpu_init() after
qcom_cpufreq_hw_read_lut() populates policy->freq_table.

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index 2f731ec31774d..d2aead3e1a400 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c

[ ... ]

> @@ -572,7 +579,6 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_po=
licy *policy)
> =20
>  	policy->driver_data =3D data;
>  	policy->dvfs_possible_from_any_cpu =3D true;
> -	data->policy =3D policy;
> =20
>  	ret =3D qcom_cpufreq_hw_read_lut(cpu_dev, policy);
>  	if (ret) {
> @@ -580,6 +586,9 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_po=
licy *policy)
>  		return ret;
>  	}
> =20
> +	/* The CPU clock reads freq_table through this */
> +	data->policy =3D policy;

[Severity: Medium]
Does publishing data->policy here need smp_store_release() paired with
smp_load_acquire() in qcom_cpufreq_hw_recalc_rate()?

qcom_cpufreq_hw_driver_probe() registers data->cpu_clk and exposes the clock
provider before cpufreq_register_driver() runs qcom_cpufreq_hw_cpu_init().
A concurrent clk_get_rate() can therefore run qcom_cpufreq_hw_recalc_rate()
with no lock shared with init:

CPU0                                CPU1
qcom_cpufreq_hw_cpu_init()
  qcom_cpufreq_hw_read_lut()
    policy->freq_table =3D table;
  data->policy =3D policy;            qcom_cpufreq_hw_recalc_rate()
                                      __qcom_cpufreq_hw_get(data->policy)
                                        qcom_cpufreq_get_freq(policy)
                                          policy->freq_table[index]
                                            <-- NULL deref or stale entry

On weakly ordered ARM64 hardware, CPU1 can observe the non-NULL data->policy
before the stores to policy->driver_data, policy->freq_table, and its
entries become visible.  With __qcom_cpufreq_hw_get() now calling
qcom_cpufreq_get_freq() on OSM platforms, that can cause a NULL pointer
dereference on policy->freq_table or return an uninitialized entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-cpufreq-lm=
h-limit-v1-1-d9702a795417@rapaille.org?part=3D1
