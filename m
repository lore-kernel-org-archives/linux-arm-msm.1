Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545554;
	b=V/wSR2QnJdaOlY9Qcr2DaajaRLPNx5UyqAYtXZR5UGYNaxumfGOLV/H4S/8t4jZQDa5U
	 42pRCwxOt02Q2c8x4PAnUGwFyH9Lu7rUKvEVLBUg++OA6JjjwRldDKALlbtchDeiBAzen
	 I9nzl1g+wZijMaSBI6ZCodpvk+1MTMrIEKq8klvdHCiqjSEG+/vOmlpsd7bVlK7zFL8/J
	 DCJAsUwx+aX1V/HkULnpf+vbgfzM0+V7zWpGhK8QvC0hfMQuH2G7aamTbHa6fHqrspEnY
	 2fmVlf4bspeP+ZvMR5tQKCnkKePcOBX+gbiePwtPZMEyZkh8rBlfzSGB82ScAahCl0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZtkvDBPhICJoxn5BgBbBU82DJ2EAGPAnfhy9ZO67E+Q=;
	b=Eu707a18dliDBY1cuLVIpEP9ZuIVwFhCdXYLaf39t3q3HfmeWqZ2sYopbCLJNqfp7r/0
	 B5VeORncgp6fl0Swwe5vFyoO3DcBfiRW4fIhVGxMzc2vtzJSAVNTWlF+ZRIKnITePAopH
	 +JN+Us2SajBI7CixMLlKiDVIoLqUJzG0n12KnZ+dfkeARxbf6Q1iHk2yboiA7pcel9JVp
	 2YRoJ1rm/jgCVePA10zBHkaVlTBKfUvObcKkh6nk9BlGbNms6nuv3ruvufML2fYZ1CHlX
	 YTjO98oiFLCSKV9gRsvPkmxPE7neLYUnf0YTTjThbqQ98/eHUSdwW4Rfg4xuMZ40ckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6ZuU1Ct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45238606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6ZuU1Ct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6661F000DA;
	Tue, 29 Dec 2026 11:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545554;
	bh=ZtkvDBPhICJoxn5BgBbBU82DJ2EAGPAnfhy9ZO67E+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6ZuU1Ct4hdqN3ywTnf+7de5YEOx6PomcO3Bi/o3LsCy8igA998Qv6rES6c7AIOED
	 iyYFDBq0T7Bmig4GsznQKcGHtW5LAImChlW14jxXuKKZxlZIMs5VQf6gfkq/62FHOi
	 Orj+g+3gNt8lbFHklDEEnkvZ5WapXXZxaBMEOqBmjBWpIAywa/wht/PaP235D7altf
	 pKSK+UCpJ6sDCVBiqtth9J7c/xWO/6rqka5mURmt3rn1FIUrPxh+5ZW1TNw8i9mANJ
	 nFuDqlWW66niaa9IdypxYejf2hddeFp/u1nRajquQFMqTrxoiRWkXYTvVi0LjlqiBj
	 ozcUuCSLuo/fA==
Message-ID: <sashiko-outbox-291474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] soc: qcom: qmi: Don't decode beyond the end of a
 message
Reply-To: sashiko-reviews@lists.linux.dev
To: "Philipp Weber" <kernel@phwe.de>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261229114547.322819-3-kernel@phwe.de>
References: <20261229114547.322819-1-kernel@phwe.de>
 <20261229114547.322819-3-kernel@phwe.de>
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
Date: Tue, 29 Dec 2026 11:59:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: qcom: qmi: unratelimited pr_err() in qmi_decode()
  enables log flooding
- [Low] soc: qcom: qmi: misleading err_short log in
  qmi_decode_string_elem()
--

commit 6c1df56896b6005ec812ba55d7125de18a02a040
Author: Philipp Weber <kernel@phwe.de>

soc: qcom: qmi: Don't decode beyond the end of a message

This commit adds bounds checks in qmi_decode() and
qmi_decode_string_elem() so TLV headers, array and string lengths, and
element payloads are validated against the remaining message length.

> diff --git a/drivers/soc/qcom/qmi_encdec.c b/drivers/soc/qcom/qmi_encdec.c
> index 28ce6f130b6ac..109196bcab784 100644
> --- a/drivers/soc/qcom/qmi_encdec.c
> +++ b/drivers/soc/qcom/qmi_encdec.c
> @@ -630,6 +630,8 @@ static int qmi_decode_string_elem(const struct qmi_el=
em_info *ei_array,
>  	} else {
>  		string_len_sz =3D temp_ei->elem_len <=3D U8_MAX ?
>  				sizeof(u8) : sizeof(u16);
> +		if (string_len_sz > tlv_len)
> +			goto err_short;
>  		if (string_len_sz =3D=3D sizeof(u8)) {
>  			rc =3D qmi_decode_basic_elem(&val8, buf_src,
>  						   1, string_len_sz);
> @@ -650,10 +652,8 @@ static int qmi_decode_string_elem(const struct qmi_e=
lem_info *ei_array,
>  		pr_err("%s: String len %d >=3D Max Len %d\n",
>  		       __func__, string_len, temp_ei->elem_len);
>  		return -ETOOSMALL;
> -	} else if (string_len > tlv_len) {
> -		pr_err("%s: String len %d > Input Buffer Len %d\n",
> -		       __func__, string_len, tlv_len);
> -		return -EFAULT;
> +	} else if (string_len > tlv_len - string_len_sz) {
> +		goto err_short;
>  	}
> =20
>  	rc =3D qmi_decode_basic_elem(buf_dst, buf_src + decoded_bytes,
> @@ -664,6 +664,11 @@ static int qmi_decode_string_elem(const struct qmi_e=
lem_info *ei_array,
>  	decoded_bytes +=3D rc;
> =20
>  	return decoded_bytes;
> +
> +err_short:
> +	pr_err("%s: String len %d > Input Buffer Len %d\n",
> +	       __func__, string_len, tlv_len);
> +	return -EFAULT;
>  }

[Severity: Low]
Will err_short log contradictory lengths on both paths?

When string_len_sz > tlv_len jumps to err_short, string_len is still 0,
printing e.g. "String len 0 > Input Buffer Len 1".

When string_len > tlv_len - string_len_sz fails for a nested string,
logging raw tlv_len instead of tlv_len - string_len_sz can also print a
false inequality such as "String len 4 > Input Buffer Len 5".

[ ... ]

> @@ -828,6 +845,10 @@ static int qmi_decode(const struct qmi_elem_info *ei=
_array, void *out_c_struct,
>  	}
> =20
>  	return decoded_bytes;
> +
> +err_short:
> +	pr_err("%s: Element ends after the message\n", __func__);
> +	return -EFAULT;
>  }

[Severity: Medium]
Can an unprivileged user flood the kernel log through this pr_err()?

A local process can send repeated truncated AF_QIPCRTR messages to a
kernel QMI handle via qmi_invoke_handler() -> qmi_decode_message(),
hitting err_short here and in qmi_decode_string_elem() on every packet.
Using pr_err_ratelimited() would prevent log flooding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229114547.3228=
19-1-kernel@phwe.de?part=3D2
