Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031227;
	b=lIBlMsaK6hLSELsABAMHzCYyFQSJ8xmhlg+Mb2s8NAG5QdqyspKyNYu0e8lBChQ6bNEs
	 54aSXfbbg+RuZLLRIrQNVIpplkrilxlZSVZtKm6Vr7OJmCo5ndzi4Qcv1rk/9FDgX2oEE
	 ZVEIG50Q0e/bRUfZkJTDU/9zgfgUPgYVnaxWJzm6H3AqfyHNcd8KhwxsDeFcJ8dPcUDnv
	 GN4R7QME0JNHK1dPK769Q8QvJQL1zUXfpqZuNq5nwzjBQvnev9BlrE7/CD8Mil8YooXV2
	 CaEy2RSTuLE655yfO/B+tQeeU/VK6fyL8msmceMqFs2isI8AOYhGu6dXCV1rEDR0hXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
	b=P5bIay5bVJvYF8SZ8Eh+yTtV6YjZis9ztIhTdut2AGCGWn+1BiE9QMgpPQ2sRR+QOJC9
	 yCHzf6X7Z906MH4whZMlcgAdSEfHnfOqafUW2YTP31Cxf5LVZzluLrcy6EZPYlAzeUjkB
	 nmIKK4tG0ZMiYSE+8B9ICA/dqNC1naG4mUSK8Eir9cRMCiiOR04AV9+/18Hh1WuTWNEM4
	 RW4f2ePuMUrhK5OqV+BF0b+jN5wfcJpZC8pBjoNRR93kbFtd/ICmxdn64DoM2nYlEROiV
	 jHbW+bIt9yfcI0Zi5RwwkEY/k/KmPQNLpygNRbyJhBuqL5xrxTdlqW4n7Wl3wH/KTvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C046D606A698
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C046D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso101966985e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031222; x=1796636022; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=cbNOetncd2auqo09tA0f0FkxacsV4IF+/IV8AHq1TOD1sy8Q0r10BnUeYwbJPktzcB
         X6ChX8FhDsx/eE/nZilByN8CqWHKCNa5sfknRPj8ouD06Plt1FPWbWTqNnqmU4O6GlMt
         gsfs/TDrxFuOwAq/VQn0NaNr7svaH6P548DhlDuh8g6IA3AzoGLzn0mwdMx7EJzjachw
         qt3rr4oNyv+btJ56DtregX/aTm1pLiyaY+TEiFiEV3/c5W1tsnvwBzJA3XAxzFg/tGUq
         R4fzYc80eoZJnIGyoAuyY3FwCoO0DiwgIR0hOclrlSVl6L4bDLk1C2kcy85wo9GDhD4Z
         fmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031222; x=1796636022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=ALyOCEGcjBe1Fz4Yk0mXUHVGUW0m8NJxrsnCU/FfY++5cMcOK9M/oqJqr/zg7Yc3mw
         NqnhOjYX3FCrwmf/sMpUUfVBbzNccqgETZRMO2D/37G4R41yjmjqYcdlB+BK3wgTJl85
         ArlfyAqTbxGoQbOdUgjZIJh2eonqPG/Q9CYySw0pkDsoimRDkVvXGNQUidCZS0PPRrwD
         qcUSsDOcD55vUyf8VQVkkPr6RwQs27t5ykzKoCYPUWZTi0RGw4lpb3EuMSxN/p7/UY0l
         VpB+t3IBQcL9maSibC/uMw5BGCcMkuQxNQqbyIKZHQfnmOxrIfvkZ2TF863IZK9P/9uP
         VyWw==
X-Forwarded-Encrypted: i=1; AL+hErFlxG6/HzPSi9VuEkBs6JOATFH6NKwE5dgV30oTPTfQJMRjYhUcIKQgYp0Unasrn6Ci+5bA3OzO/yq281xc@vger.kernel.org
X-Gm-Message-State: APuU4Z9CUzdDXGe77E7MaYuy+9t/AqJaX3bC1QImK787yE2q8aIMgRrk
	6JlwvA3w3YGtBtsI64cRet4r8GuW0HmQOuLMA2B7aQIgxJqPiqCMt1DfAghWIyeuEXg=
X-Gm-Gg: AZFdTZd69gG1tZiFbtS6fI4rvGT/wIi9LBSDgu+dlEDwyso2h067t7rYQlq+GhRQO8F
	oCG/EYhKmTiax/fIXwbAShUJx9Z4CE/uChtqxCV+WPp8IGAJfvw2QCF76+4AgK33wfPRiPgEybM
	jPmOBdYdxO80NQbSHGVf3iDsjkL1QVMWbGAU8SbvKZtbGOsQuepw6pci0uFmKMD0ff2bTjrZgeO
	91qok2Waib8f2Hf/Wd3/ODhE4+FalK2Gng2MK98ZlOjvdSKdyrLsrLu83D+2s/jDLjv9eAPV6l6
	poJ2Mw/0HJAgdTmuqXRGIATLOtB2S9Xj6KSXiFao/3CgiZ15pe8GFJz0NHPVdHIvUz+l9DcLTqZ
	vxXj/FKTKNrrHm+vZRZXghDxOFNzM++2ATyS3oZXc/btm2P6pziIZtkRpEgkf3aygZXvIh/zyly
	qWb6raAOMd4ZGMg6rXIMPdSU96196xBPsGG6Qv5xmKOxewp4RqDCAFfVLDb/Wj6EA3B+AMX5Js9
	/M0LD1tRdc9lz1KgPKWKDE6faerJB0vR3C5E+2fJ5fJSkbvckjEUZO0MPQZmw5XPxXxvwYfovCu
	Yv8vq3mDmZLUsHdteKpfcJF7rzwRklrHSSyfmDswnbbOdt5Y98W/NK8qmBk4SJrnyzwclpOW8dg
	TAexHvOnX1x4Nu4SdWZVUyaw+KyTmm3+eZEUN
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr669690545e9.17.1796031222076;
        Mon, 30 Nov 2026 01:33:42 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989e3sm64820371f8f.52.2026.11.30.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:41 -0800 (PST)
Date: Mon, 30 Nov 2026 10:33:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, David Collins <david.collins@oss.qualcomm.com>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1BmxXL1y-JYj7X@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6gqmpodsjyzi4grg"
Content-Disposition: inline
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>


--6gqmpodsjyzi4grg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id without the
unneeded transitive includes that <linux/mod_devicetable.h> has. So
please drop the latter to reduce build dependencies in your driver (and
to not interfer with my quest to remove <linux/mod_devicetable.h>).

> [...]
> +static void pmi8998_haptics_shutdown(struct platform_device *pdev)
> +{
> +	struct pmi8998_haptics *haptics = platform_get_drvdata(pdev);
> +
> +	pmi8998_haptics_stop_all(haptics);
> +}

Is this really needed? If yes a comment describing why would be awesome.

> [...]
> +static struct platform_driver pmi8998_haptics_driver = {
> +	.probe		= pmi8998_haptics_probe,
> +	.shutdown	= pmi8998_haptics_shutdown,
> +	.driver		= {
> +		.name	= "qcom-pmi8998-haptics",
> +		.pm	= pm_sleep_ptr(&pmi8998_haptics_pm_ops),
> +		.of_match_table = pmi8998_haptics_match_table,

I'm not a fan of aligning the = in such initializers, because it tends
so be broken by later patches (or they have to touch more lines than
necessary to reinstate the alignment). Sometimes the alignment is even
broken from the start ...

If you ask me, just use a single space before the =.

> +	},
> +};

Best regards
Uwe

--6gqmpodsjyzi4grg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQvEACgkQj4D7WH0S
/k4q9QgAtXTt/n345SjxFP7FNSYEFuRlMGc+BkBt8SCg0GvpUoAKj6sPgUpSrqBO
aFhW7wKBaAbqxYonmb9i+0JjvpNTZ+DP0xjrWqxez9V0W85i2o489RCNf668wKQ5
fknVMXNZK3K6JK8UFaM0xKdRS44BClOc/ewz+fsrgWtFUCseoKmYLTZuVMjxqyWL
YQ2xKQDvLOzVHHtLTzoEb84fkj4bspslrSf84LPvlF7QuodvjWM1iAK3p9XCSTIt
SEQ2CAqCdF95T5V2cR+eMfzNUHR435JMcWu3Yq6iYfsJDP0V7X4lhXZ39AIFo+Es
BuSiaCCJ6TTKu804w8asiSrDWFUu+g==
=VWAU
-----END PGP SIGNATURE-----

--6gqmpodsjyzi4grg--
