Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972638;
	b=B6wBkImBcV+eSTMwlGttD8SUpeqdTa77XGUVYfW0zAnoWol3RxKWHnGH07OpJHWXbS9m
	 SCO2u1wyBVR668YS3nZdk6mV7pf7Tz14KvfS9nu9BhGH8dRK7XEOpcBqnVJENMdZB350/
	 P2QGgpixM1bwmORrrIRHZkV0ovLJFkZW5gGOfyL7v9xlHfbq7tgrahgbkgPaBlLyA7cZc
	 hUJZ3bW13EXkMn+VOEBzWC18LNhP0uKUtfNI7cOT/FjPaIpfP5G4OGInqGH/Tradoa35w
	 fGuEsGEqzlNicZ6YOZgRaKfbYvwgcmQDaqOUal4JFV447Tf8cHvoRq4AtIzV8bWQ1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
	b=fEIvqwVmFH62hCH6rU720xZY++t2lmk+SPx4Jk1PP72AkvqExlC+QrKu3yX1QsodHcJC
	 N9Op5clkRY/VpBc2xzjq1L2jjAQtW3YOMx0WWhSoKgu0z7tdzimU7/Rx0+tyoodEC2Gkk
	 We113/5UhYft/ZJX4JiyBpaV6H850AvhTdFZjb+Oi8+5C+xhJwOpFZD3iY1gnOvHcd0sJ
	 usEUKwo5QEM4zpKEJT7UD30axxVeD4A5gJTiIkLTQDc+0kXPJ0WOMIwrPA0U8GCA3Yzsv
	 uTxc6jYHVTJASluQ2Vc9Eml4kolWOZ6K76bYoKOXpqA9woobrYmBS2NoJePFmefDcfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AEE606A337
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AEE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6817885e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=npyWqR67qv3vF0i7djuurDb6QcSbyDrIfHMM8MqyMXGPgG3Ns9hBp76rjnY/xoNrxO
         XkRaULsNAZf8IRtD5JozGi1q1ZYgTteWKW2JRYaASIXc2NnI5liu9axZwUr5gyL+Z6qO
         DMDHenG30EKdXTjwEZukErmTNUB0oW2hUp07Hpo0TH6y1f3oF7t47e+fFjfWQ3IT2HKs
         Wyjl/z5B2gJV7Ox3aFI+ZO9Q6LHaWIjgN4s7e5uIHgnvRj9pwzjY4pXL8NPaNc/ydn8h
         wnqwiDA5I0SSmO/XTpsyRGFJZcA5fqtQuBVcwak9x5AQ7sfvhecbMlWAeHZghheVPnL2
         atRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=06qjzMJRwX3RntS/1aeUVtVI37bdej0/keNQUKIsQ/6hwLzwCfTZrXApRIKumZ6f10
         xTb+L9FPf7nkcGSwTb7gWVH/whm/eh6711NxYQLZZTY0m65RM6IxagBtPGLEo925Cf01
         syMSH2gGrV923Ma3TKi/RcyA5aEJqfhD38781lZjvKjL8rXXLELkCPmBgzg2tLnKoEqQ
         NPXu9m+fs7GZpq8YrDTlsDsdcULJggQDlAb5ZN0nPEQ/JFMuQQWk+NnuA6xB/kbEt82r
         4J82cle3j/7Wd6nXuNJXJlvV9GMWzXQuSybVYjcmPdTRNXxDU1atluG1wMGWmiJayyDP
         a69w==
X-Forwarded-Encrypted: i=1; AL+hErErsPqFrv80yyNFOC6Rqq9LJT7q7g9y7DvfoA0FN7N+X4DvxvVRiBwjrBBQiy4AQZrCMPIsxRkbLoIU0y68@vger.kernel.org
X-Gm-Message-State: AB4q+uFYBKrkvTJM8c8nF4Ic2nZBFyxpY1lXV11lg2JF+h+5qM2NQcHU
	WNNQdtFxgrwyORkj+w7kBpPU3W+8eYbtmoIPjsgk3BfEOhZZGce7adkQPa5e+amxB3U=
X-Gm-Gg: AZFdTZcGd5ayS0swfsg8Xj/3yhAtYK8zo38XgfWoXhA1jpU+P6EeIkoy4yWf/Ag4TRB
	ovU3Iz7CRkKnUbMtnDuYvyyFsttzrn3W6SePYM2N/1PeISzlMTYDsGNIlbsrHxJb/Qvl7rnnYyR
	Zjj2E597cy1BWTZZKxUO/Hxf/N1AuWC4WNuR+6IZFpDp6XTxnwcF5Ky5/gVjJFG+40/ktzM8ful
	46x40Q0uE4QGIOQOhGr9Wpe2KuzYmk0cTjKkg26nzUuXQwhC/PO7s6krkqyydgD36Pe3sgk28mM
	aH4K17RjvXpxOMH0ZI8TlvU97T7pThGBtt6fRTk3urtvFn7GklAiuqTZ3P2zjc7uFvPJaCogabp
	vGBufgx9aTaSS1PPdWxpa0WEajRaYrWJB0Zrf3ZXpUBU1P/us8bop/UfV9YUGn7lgGIxNNIu4ag
	kU49I1YQANJ7VBU8xZKq15i9yLdwYf+jG/cZr5Xdg0M8HQcHrrxIfssqxwPEbNq2N1weaC7i2J4
	D00aCDpP/bLH2r2g8ctudGn7abTmPosNTJ1sAKUN4/anPzOBJ050JZ3kuGvLxjradVXZLBSY/vS
	0k4zTJxMqGJZ22e0xAOEBb416HgbAEaQvuFTH8aXyBMeH8W6GYDk0H4=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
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
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--
