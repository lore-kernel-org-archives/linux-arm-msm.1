Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451047;
	b=fXp7c1fiJYafw08wuekW7VEISI7E54UqkhVdcxWzQAcbj6iExQ9ZbZgyTyGPclmqvYcz
	 l3CXNgTpGIgKcjeKz8Pj2Xm1I4TSMqzWuNL4+T+wwUOd0HRtOPupnI4mZP8pODpDkmD1+
	 lpeoKnJuNpJr2zJGn8C9vfs+HmcUvA8YJ9QEsE8RPPmCt7iIJM6c2Op7H3hWiuQqpgv7J
	 7TM7e6MMq9xY6JGEtm9d97dsnd2RpZcYdmnUkv5WVbbuygLGm1s/vy9abDeb1Mn9q8Pz6
	 TtgiMccOvx9AM1+yGzgXMTLLQ2UEXGREOQ2hsMtlh3gElhMLkgyqswIVdJTfAQO4Rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
	b=oBnVk0R15yWPkQygJIw/lsXFQBp8QoDT4zBFJIbw4SbGb7Hfz8iVJvSCgK3dREKwH4t2
	 6mmqPjC1kevqw1WliQvGn1+RBeT1fi0xMxDAfTHSHNQSkdhT2AN/JQExKsy/H1gJpv0ee
	 9QFuELnQLh9STLEgCCfeMC2jG4Fw2SQobFI+oH1KM4njloWasm+Z722HavF04shzY1yRL
	 zvng3PQd98Creyran16IAoocaZ/N7Aj2hkRhZFILhiv5SU1sxmksyL7TycQSp8ywN/1Ni
	 P7Hdqcj5oz8s9EFjROS40JCn7w8JskieVJk6Vxv0l7VlSu3tify8jzWJ8KUM9DrMo2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9C8606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9C8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so42834315e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 01:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798451045; x=1799055845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=Rqk3shHkkfducgqO3OuthjGcnzYUSaFLffqdPGgdXYQ/3pI2LztcfR4cU2Ax5jXVCQ
         xJlIH/wr5E2La52DxTZ2K28btALzkr+6aIj6914yk+C+TLLntVfUvgtbHmmDzZxHQADt
         gWg1OxEztA99XzRRjeubN6iBohz3HyxTK/PM2uVLEX5sETKjDI1LRhLnMRXP2jkF1ATQ
         YjcuQJAzBI1KOWdXZgxABCi/+ChRZ0nAEJWbI4adZIuWtZS9EbccycvkKyfCKKvOj52b
         JT/QUSXCafskDhowbG478h34EAbo7djrYQ8fWvj1oh956MPlCIhXjXX5yznfhpKJyGGB
         0h1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451045; x=1799055845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=nLgzXl9SILoUhxqD3+i2Tsp5D9Yk6hfZmvYH4auuR8Yu8GmYxmqFu8+qxKyZc9nxnX
         8Ok02HWrxwaic6hAjdX9QIseZ8lsjUPLy+jzAQaFQw0jqQ/2oevGN62GiNgSltPU3Lfm
         quaitdu28gzTc6PDauz5AD3AtlUJD3BD9NOIOxX+JvNJ2aiqRQRLcevdndHqDod49glT
         jDmiBD3u1Va8BetsVmVZOmb5oqFjqH+vmUpm7cjqWEtDtVsFQuM8zM6T4u5YJICGveYB
         J8g1o2OnraIb+e7BBx9Hqp/9qxIBeoW4o2tjJtGUpiAvL5Evf3oCTg0jhJroTiWeBaZJ
         YuEA==
X-Forwarded-Encrypted: i=1; AL+hErHkhGVLXmmWPxaMp+r+0cl4GW26mehoKP3yFNsEc1snzKiVOK4XWDkeAOFj2bHjNXT3+HoKXW/Ac8IbV8Qw@vger.kernel.org
X-Gm-Message-State: AB4q+uHw+O7uDNCnvCXInMNg/8mdM1ygk59/KOlwKBgGALPSilHsVgFS
	6uWp22Id1I9dNxVmNPANHhCA4ePAfnfTwu4cHbl44N9CZu9hHlZXh3GqdhUHaO/fGGw=
X-Gm-Gg: AZFdTZeCa0c/WzIg0yt+wHCgDdau+fV5WaigNfBjbyjq4VXfN+hKP7PPniTOQyEV2Ix
	4cgLTur24uI7DAZjWHpIYvID/ynlIIJHE+CVrQJsko15zlOs7pgfv5Ccs7CEbRYOfCYNHDiv5CL
	JCWqmh7XFSyhz0YAb/XDUr/Cf/aQfThnG5r+ttgfnr2E39Tg1JMhRyNpsfS4c25JHV4/9kdzB9/
	VRAA6svmKMRnrehbaNQeTXJV6g4UGdJyJcdC2Lj7aeasZ65WHzCqjLLVC7or8rmZ/v8WqBgXaFk
	xs2IgpJZtyqRIoGEUYhzpYiOMxtcmUBdOXnDqPITq2Nq8DBgW+A6Mb306TJWQZ9Ux1fZyQwISXu
	0n91V6q8obOcoHyLpjE8YHTldawSWj0vLPR2ccTdHEFUFr7VsRk674BcRFASnTEqDKTed7kR39Z
	s2GibuwsFPN3fR8BdHquLWwraj+eCTYMWbjvc8d5m+1vxhG7IgFvKyLCyYTB7k5G0zhThB9EGlU
	EdYX9AF/tdcA6+QFMJYIF79i029Mwk84GBTglU5u7Vdx12aXo3sHtcD+glvCETO7pO+xmmKSnoK
	KkMzn3biaQN35SkrFvwe5B9P5R6Cd8OS2i4WFG+zu9y7FR5n8kVaR5gjb1IxvlSmMSDpD0B68iL
	tkg==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr311274375e9.18.1798451044606;
        Mon, 28 Dec 2026 01:44:04 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm540522925e9.1.2026.12.28.01.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:44:03 -0800 (PST)
Date: Mon, 28 Dec 2026 10:44:02 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Adrian Nguyen <thenguyen1024@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Casey Connolly <casey.connolly@linaro.org>
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
Message-ID: <azIud9Ccb2UKJh0f@monoceros>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
 <20261226123826.63923-3-thenguyen1024@gmail.com>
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
	protocol="application/pgp-signature"; boundary="p5mlxbs4z4f2fktr"
Content-Disposition: inline
In-Reply-To: <20261226123826.63923-3-thenguyen1024@gmail.com>


--p5mlxbs4z4f2fktr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
MIME-Version: 1.0

Hello,

On Sat, Dec 26, 2026 at 07:38:26PM +0700, Adrian Nguyen wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. All the *_device_id
you're using here are already provided by <linux/i2c.h> with less build
dependencies.

Thanks
Uwe

--p5mlxbs4z4f2fktr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyL18ACgkQj4D7WH0S
/k6t1AgApeGGLBffEC6zLJrKbx1lp1kRZpFpS0PW2JIksMu8/Zi6MU6VDGMm0dnE
wV9nJPFoYmy7kGcJ+oWwV8vTlLS9f0VtvvhBcPqeqWMBIe8X7p0pkdYjYVsREsEY
GVjk/aN5YdAlfgftJgDAkUPCOwdMHj3BZsIrYaSZfDY8/5p3HArjj7y/faGsdX5K
xpl/t+Vv+hMFw8rDJviqHH5mbRrbcD+IWHDE9Ql4h+By3D8TacrAazyMdXJVoe//
2g1ihx5tyUsxqN7ruAkfu921N6cmamsmmPGGMCGphcwi2Z6sA1LO2KGwH6kereoV
9B36JhhiUzMI630mDes8ZuoObO73pA==
=72Vl
-----END PGP SIGNATURE-----

--p5mlxbs4z4f2fktr--
