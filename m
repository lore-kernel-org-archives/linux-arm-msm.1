Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038616;
	b=DOjHP4oFDHfM5UqW/yPXi3Bc5jPIZIbKX3A48iWuXWaHEhqA8PFYvln9fxOgmamyIikN
	 BMnyqrFIdDeIVqY6eor4YxpzyKdyf8g3NpPQjW4721CJ3Zs6sFElxL2rg6B2SmfqwEJr9
	 fXXSc92DF26fBxzOzN0+fpwAzkvXu8XFzv6tiyk7vb9Q6NOjGB9cPtiaGy59If1wtAI9u
	 7pI4DT/Rak76MNRk9vsBsaa0HAB/YBKxOyCPT7swq/NlNXMijO4qLTqB96nlODsx3iHC3
	 RUzwvc+c5LUPwfSeGGNnylNfgn9ZjDvsPso6dtNoskDgU+pd0IicbhhW0ehqCLNgWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
	b=HaCy8TXQ8y89J0hCfe+UD0AGtOcBL0SAR4pNmsP6Gh4SyJlBMvx7+37UNoqmfJ8lim5D
	 xeZyAU5JHNUYk9xw2v7tJp02yUbVJbaWzGNL66hX+OO0XT/R33v5M//3V4wnXqbefwIn2
	 fbjis41hcxLlA1fPctg/mW4/xkEfMQBZ9/t/rz+IT+5L1rqwTOkvsDGvAqVP2YPvnE7mT
	 yP8sNMj6J/qqfjMU+iSu9/fTXgS1LB9B7ZCoBcuOlKT+1waMIEP7qVKa0xU4JJ+T4FmHw
	 yoNxUAm2MfVU+/kKsl9lhHFnWJ6Az5NU6mi6BsXrXg6O0Fjl/AxpmqyianCX5ker3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F691606A68F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F691606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so70955075e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796038614; x=1796643414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=A+mWuGbDASlzie8GA6dU2lhlX7gW9v0P+KF+v+e51TkuqZWEu1FFCBU9dD26LggQKc
         nJfjRBY96dm43w9kHuiwXDoJKW22wdYzq91QAjZRD9pwtEGeSoisDxhLKkVYKwWug4Vh
         YPnC8bgh2dHdggODOdyKWzRrjA4T5a5AWbIwebY2Kg2G7zK3R41wiz0hGIoyCcSG1a9X
         GtVvptCFwNdnEjgEkddn5+p3swM72DDDFHEZkEj77nQKISnTw70nYdztVlHsJAB2l8Vn
         xBudalaj2qST5ZfcIam3biTp3/8AUr8ZBO8Zd6gJKN0EtbXgaKYNa+Yb/tZPcDQXGTeN
         vuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038614; x=1796643414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=IvEM5f9V7J6Bo0JuWHhdD96nbnknbTzKl/s9WqdSvUtcI3wFVuM09pMEeVYtqnnIUL
         KKiILQNivAYVcxlr/Q1NVMTPMSeBFnfJCLISxFQLwVRoF6eAXMzzjX4qTPg1gDmewA7W
         tXNmeHWkP7zqIlRIkuAR80O3R0qyYsUP42diJV/iqHUQUsTR4NC3INBeNgDD+3tShRf3
         rBAi+TU49tbiUixRBDCgcNf8z6clS0PaFnxR/m7BcRg1VmaKcOaUDSWWJXB/yvXC+5Kq
         fLjkKgKjiA+hKeb2HgrqQdaVE1007WDGcaiSTZ5LFogELZi6IZSKR0ovu5cx3mXJH48p
         m+IQ==
X-Forwarded-Encrypted: i=1; AL+hErG1HuinlNmh4sh049WRwQyJw6AdnM0lZWSidb0s+aY5LZXa2wITr2FW+6dY4+qimf5naCRU9XeRFyJqSsEU@vger.kernel.org
X-Gm-Message-State: APuU4Z/uCgZ+vggdLHnalbCyhKtKpblbGlWG3BDGJ2zrMVyQ2fCxbLyv
	GgB96Ed7DUOE7Jqx+/rlh6XgAhYcETkgVBdpYPmqcfaEyXSIsW2IBZ4nHBZfPAwQI2Y=
X-Gm-Gg: AZFdTZcrfzElRwawbJFjNiqTeaZf+MmsHgLkd6bWYG8nVNyoOkWdu6y5SqIhSt+Fp1e
	/bWvB1qCn57wdXgSFqz0LiAyjkPBU3hAQ8kiIKJTeQ2ccPImJQjnixZ4mYWuBT6MEilH75fMGdh
	PE9/hpotc7GgSOLPqcqp/hFFL18dCYFLLSBzvN//GKx1cMtR6T1y8aF8g8GzbRVv4WJw+A5WptL
	53hIIoteVgyum+EsUMvvOlGq1MnAP763FnubE7MLpouI1UfvK7/7upDyxjoLWrjjL7jRNeAcLeh
	G0CazWXswxfaMzU/GuUMKf80m9Hj2aQcaHJnPVc/CiTupMDxt6/7lh7O6KYH9I9t7X3AXaEE2bv
	cWwACopdttaE8PqKDx2OSls0BD0Da4M9FAwL1p+WB25o4ApvXDFZowqD0cKnjRvkKw1VXK547/8
	EHP/r/iQ9BdanFZ8ytiE9RHG2Vhov6TifBLhgWyRcG7+YsyAubYwc4SX3EjD757Kvu1HzW5W1j4
	5k7b8JL9yWm9J5a/n9XfPHtbEs623uKaqFMa3zNrbY9xR4M58O4UYub4e40Hc07jy+LI5JRX+Pf
	10Pz19sO/5QElFYN/2q0VDUuPmO/4+kMzDCTbcgOXJ7USIjiOdevqIgPvJ+Rs0nS1PXNXDznHAU
	0T/kQf/+cDFPocyo=
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr707595735e9.21.1796038613837;
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab65cb42absm63730491f8f.1.2026.11.30.03.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Date: Mon, 30 Nov 2026 12:36:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: david@ixit.cz, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1fLOwUFsNHaanb@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>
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
	protocol="application/pgp-signature"; boundary="udh3pwhezvgxghlo"
Content-Disposition: inline
In-Reply-To: <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>


--udh3pwhezvgxghlo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

[dropped David Collins from Cc:, the email address doesn't exist]

Hello,

On Mon, Nov 30, 2026 at 01:36:27PM +0300, Alexey Minnekhanov wrote:
> On 11/30/26 03:13, David Heidelberg via B4 Relay wrote:
> > [.. 2136 lines quoted unmodified (I hope) ...]
>=20
> Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru> # on PM660

Please trim mails to a relevant part and don't make every reader scroll
several screens down just to notice your tested-by tag.

Thanks
Uwe

--udh3pwhezvgxghlo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNX9EACgkQj4D7WH0S
/k4hzQf9FhepQxtQmxB4UXyJ3iBVl3mdGVXKptvHjnwKETjSMblPGWAloQpdgi13
KrVQOOKLmM7jp9xzyQW6mdjO3L35ic4f4uDIJrCwNBkdaeg6w/JomcN7P+rOH0Re
1rdfYGYjLQNY1dYy/2MW+CHAIE+0hvY/1WvzRkKUTpQHhYtazp8ij3kQaz7E1vx4
imGkwvZCMdqlgAKYmM7rP1f4Bn5c+oU7c3E7XPApiH6/0AK8Au3PAq1XaEZ2Sta+
ZxRJzA9povvc5pg8lgMuRRXl7+89pOUuOQ3X4LzHDYS6B9EuWkWQcGfsmDZ76+ji
lT67C/zjNUHfKKgiwpF1UZy01oVYvw==
=+H60
-----END PGP SIGNATURE-----

--udh3pwhezvgxghlo--
