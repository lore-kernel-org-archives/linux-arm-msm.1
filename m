Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657571;
	b=xbXJ5LpR3Az73ZMWyN5i98/vViL3Vhzc3ukEsnTDp9M46YUe5olyHNaUty9nofsBG8lp
	 xgjJSGBFK5Y6FhLib1eCsn3iMKcwi4AfnYeD4iQEtOOz61KZbTZ/hTgFcJYX5Te1faBe0
	 UeI+s4AM+gcHbLuL48xp23Fu+vPksf0eBf4YixavVC7Tt8pwhHG16r15cRgNIMwamabo4
	 Q34IoFMipKvcNyjmq2Z3wFtiGKLwXv/4wUScW0v1Ltdpi8fs/ryg2DwrLZubApYYP+17O
	 OznJo48QVzPciMRenPlRBbBkQcZ1CJGZLLdxVGS4hPbDG6W0FCYZ0o0wEFFleN5aLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:User-Agent:MIME-Version;
	bh=kc4N7uJXzPNwYxZ8LpVxmTTcRs0w3RD/T03d+/xdDFU=;
	b=Wqr6lDXq59BWai9Ww2p0/D/sAU/ZMPs+UmAGEgf8GZhOOyQS3uwbwsFnQx9WU9xhrlaB
	 sEcNvf/H9nHrnscJ6rY9Uek/sNabRMnaJ/zz/JI3GdVBWGCkX6d/z22g5syJWC6E+9EiT
	 hREXqBGr2fJ67uksSoB8aQUDgCPxgl0CYml2KC6kJimqJnQwff1cG4EHG/c8ijkHL49j5
	 uCGqPgJNw7Y74CarYhXCT50O01bKY/MZfd4yEjywH9bZ2SFPrY3+YBncuR/6s/zpvTLy7
	 L2GBpAQ4h71mYny8jSqPDrjbJIXh1lnpl/0LpHXUFHLoF4c+Nshaun9dAKYYs/GaLKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ndufresne.ca;
	spf=pass smtp.mailfrom=ndufresne.ca;
	dkim=pass header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P0uBC8c8;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E38606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E38606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P0uBC8c8
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f01d17b312so844623e0c.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1796657568; x=1797262368; darn=vger.kernel.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kc4N7uJXzPNwYxZ8LpVxmTTcRs0w3RD/T03d+/xdDFU=;
        b=P0uBC8c8PYRGZRKNgkMRtDjbabR/z/WKAplJ0JjuUePpGcUhhn0exKkYnifBS5ab0u
         YnpV4m2KVOsCtCZacJ0Vw8mMUKcLqH88JZ4es5G6keooDI8vKaK/8vnf1257FgodtLLJ
         xuzwobImnAgwkxAEd6a0R82nJsSd7sXRaqmUmLRsyPePQArn/A2aoyX28gsvCVhxqfWK
         Y9koht9/khwSaVTJI/pzTrUbjSoC+JhMvEdBr3qsVryhrWuJAPj+fnaBhTwozpaYFwo9
         bexNHMddyC4YO4JRXQTDnBct9uTZwkbHIpsM3hA4nzy0JLFTU0l7tN8LErD0RFTueh3h
         dCCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657568; x=1797262368;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc4N7uJXzPNwYxZ8LpVxmTTcRs0w3RD/T03d+/xdDFU=;
        b=Ep5C+33YulHSN75hjkeFo83cLUll+dgucDROmAdE/9q1CKsWWbpGdgy3I0bAlkThB0
         nve6HoN6ekkU+M5AMV/iVpy4F8qXuERPyvZkghtWJkDk6pqkbB4x7Qyrgiglond+Brws
         kOOjhua/EDROp+v7AAQ0QUHG+LhshsEyOUXkA5uCOhQbL1Vsv+mqW5uxC61SqSU1iPps
         sIbTb8fjYTLpu8mdftto3vKkOw0n3ibBttLoIr+rZ4PEyUWwkkR9JcgP87KtfmorZ0sa
         TZaRc4IHM8IizQ1sB9GvWFlbEK3M53FNEB3rOrkIAq1IaVzgnZTimg7F1Fsk69sdKxa4
         R4pg==
X-Forwarded-Encrypted: i=1; AL+hErG6I7LooP1H3/WIfg/PkY4bA8oK92aLXk9aF3AT0Ks/BYieqwcKLg9Npsjdmn1o+1dlQokgs746685aLB/9@vger.kernel.org
X-Gm-Message-State: AB4q+uEOX38P+z2wwN4ny3z2TNBKZ/7IdnoIEV9d6VurAz9HDyw1V2Fx
	eEr1mMx9GSFtHhbFW3oa6RjdipXdkIDMwn2IaXRE3plSvprds9bmTFcT/WVLjXYBx7w=
X-Gm-Gg: AZFdTZfLcioOdLvHvOSQNbUe0ODwIFDjfyR+6vJGlLktMmHMP8NwuRbsCA1tef1VS6H
	xjvoibnFRpeBuPvilCcoRc6V8Zsqc242zzdzhjzHGrivW99DZag2WZkJEY4Dg477TK2MwaDGesS
	i1+TW+btk2FNyb9DDSWiwj6VMZUi7nyBatEJxBuLTzfZXMby54kFKdJ7Zx1dTEA5JHCu0K2HiGs
	FPkjcEKHe/E2zTBGwTHw9veJVf3gLN3bqpkPCM7IHYnckKPty5BXR58hGmWEVl9luM+OJUS+FK1
	nTDnW40rSAFBz8kSqXtvlhSQzsc7M1T5HRV6dZBQCyecmGx+bmFtwW2EGWh5WacySouRar7MFkd
	dOjIfJkWdQ7vFFH5ZVz1MQE574SMzxvpHXY4TJ+O553+G+/0wh2H5VFzinTiDWKYYpcbxzZS8xR
	U6W7yqmrpsCiGzVB0g9JCeH7NQsyOFabUyzvBZj1tiMCJRjw4FLnFPRWTWfk3QNXapoEkpjLdOi
	HOeF/vR5o98FU/iG8IlNxsiWoqsGvPrbVWsAOSLoVRNcBllxZCpTksBJNLNla+uxURG0Edswwwe
	58qgZHqMgLbFASXiGxmg0+96UTPzpiZYOQRjhjKaewKsqrs1HpvH5AU=
X-Received: by 2002:a05:6122:1d46:b0:5f0:3ef8:6369 with SMTP id 71dfb90a1353d-5f03ef868eamr1700513e0c.9.1796657567739;
        Mon, 07 Dec 2026 07:32:47 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:8ec9::c41? ([2606:6d00:11:8ec9::c41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm7136412e0c.12.2026.12.07.07.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:46 -0800 (PST)
Message-ID: <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
Subject: Re: [PATCH 0/5] media: iris: sort out the 10-bit support on HFI Gen1
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Vikash Garodia	
 <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal	
 <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar
 <abhinav.kumar@linux.dev>,  Bryan O'Donoghue	 <bod@kernel.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil	
 <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 10:32:45 -0500
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
Autocrypt: addr=nicolas@ndufresne.ca; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-QpqBAf+uEw2nvH2z5W7n"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-QpqBAf+uEw2nvH2z5W7n
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le dimanche 06 d=C3=A9cembre 2026 =C3=A0 01:09 +0200, Dmitry Baryshkov a =
=C3=A9crit=C2=A0:
> Implement missing bits and pieces to properly handle P010, QC010C
> (P030+UBWC) and NV21 on HFI Gen1 platforms.=20
>=20
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> Dmitry Baryshkov (5):
>       media: iris: give the gen1 encoder the visible frame size
>       media: iris: decode 10-bit streams on HFI gen1 platforms
>       media: iris: add NV21 encoder input
>       media: iris: size the encoder buffers for 10-bit input
>       media: iris: encode from P010 and QC10C
>=20
>  drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     | 80 ++++++++++++++--=
---
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  8 ++
>  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 34 +++++++-
>  .../platform/qcom/iris/iris_hfi_gen2_command.c     | 38 ++++-----
>  drivers/media/platform/qcom/iris/iris_venc.c       | 91 ++++++++++++++++=
+-----
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 36 +++++----
>  7 files changed, 218 insertions(+), 73 deletions(-)
> ---
> base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> change-id: 20261125-b4-iris-gen1-10bit-fdf18085c4e6
> prerequisite-change-id: 20260708-iris-vp8-8130cdae989d:v2
> prerequisite-patch-id: 626f96eadaad3cbdbb42fb21afbb1bf84deb3c78
> prerequisite-patch-id: 4bf69def16b7dba300d296532d15e98e249d3a2e

[ . . . few hundred more ]

Seriously!? what is this based on?

Nicolas

--=-QpqBAf+uEw2nvH2z5W7n
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxbRngAKCRDZQZRRKWBy
9KLxAQDjwFMqgBgn/ltQen2vDc7gWFS3eVRwUD8U3T+LPin9cAD+OGimGtCbEYbT
LI1WvfzeDtOvoTTTbyUcpvPru1Cx9ww=
=iZfi
-----END PGP SIGNATURE-----

--=-QpqBAf+uEw2nvH2z5W7n--
