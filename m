Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030934;
	b=V3xKnydrCMjB8hH0Hpfrrmgkqt199QUuJHUUNueaL4qeLTamQNb/RAS5lVOdMhYBjLjv
	 Pw6Cglwp7XMu6CeBW1rvYBnekDqJDAW/kS7+s2ll+hskcCq2CLJ1rB2mJpGkeFW/t0sKK
	 Cl6VGu3Ynr3Don8spUHy+JLSfu3ONiWm2UnIDy859Lxt5xrqmxdtGpBY9m9WPXNj3NSLb
	 S2oAsOSEz+LUZa65GoPvrLlDrYRw884F1cqMavJhWJAD5HIB4U2FwPBG+YQT/S8KQvxie
	 G11S3QEXsBEh6Jt3u9GvqnU7qkbEY/oJkK2k+L26DajqKVc/p8YRNYP/9VPkuJ8RsNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
	b=rAjdfhUTO2PpPh2gjWPVGtTV5osqejLXSGgCACMWc6KURgTxTZZz5l4kRTy716oNJ/Lb
	 2FAmg0r41sycvRz+m3qBvAc8Au0PSYW46kEQyuYFB9QkPLRka48tzdHvxWmIQCxnBKCay
	 QnQ8otX0bxOo0p6LaUHMYbrSD3n+34T1M/jxld5dchbhLelf/gNei1TwT/RGz27sKzKPC
	 McsDs/SJQa90dLwzj3KCxSWx60ypUM5Q6hJQcedrWbV2tTLk4cDvnAJl7GXv0nnIgijmC
	 y3/l4HgbTKv9NimgVbHu2BzB5/KsAUfh0W0B6Zm/oKKIF7fX7c+n9HpDYpLWRn37sDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/pD3KYm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE331606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 23:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE331606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/pD3KYm
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0621eec70so14047695ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030933; cv=none;
        d=google.com; s=arc-20260327;
        b=opFghDS+aNY/EMhj2OlFofeB5eAPhvXAlsO7agbd8SoXuTYj7Xa0ytsgtRRtxdOGAw
         gvslfZXK8kkJKBDJzIRZjA8RuEBo/0poqhh9Y7Wk0gVEDnEwec4ERpOwOxYB3VPEHg7R
         ZOvktl0Apw3+/RIBHAY+0Ji+Du//M/0Kz3LW0jGbRjDQYI6twvShZxjWIY2i+ZN0WuuP
         9hB0A10OUY1tVRsyO3PA49p1uX65DlKO8dMoSKaTRgTNN9mj4lWEvcKb6PAy18LA6PD4
         RfUzlutqZXaBFcs2Sk6v5EcebKLFhH8splx5HCU/oRoKolm6z9n5EeHHp1+DK2nBT5AG
         v8Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        fh=OsVlg1PEiIYw8bKEITRp4j/x0T8gogtsGhg4uCRIf9w=;
        b=J1rWsZKUIb/qyOdESoPr09YTJ0xymsZwygN3zURdJOJVy12/WMqn/Y7Ls5f7fjGUqD
         +/7Lb47vVb4FGfZhzuDc1+9Dsy2L5DfVoM7gsk25i0gjGuu2cZ4dfhqwXNtGyHWxMyU1
         y7ek1dxnsmUhreJ5IuzmyjqO+4PM4ApHt5CDBtY2thkvNohi9IBOTcgZRo8lE3grzDcd
         1Rryo1fyYwj/jc+/AM5YmzWCdutx/5LcvvIdNOMbiBbT51H6dr+AF2DN9oFa8K/gHTnb
         //CIavIzYBX7d6/kXY5Tp5IizwF0v9Com3nXg2VQZ9ffqHYGjt0LBeSvQxjFOUp48Q+D
         eOgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030933; x=1797635733; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        b=V/pD3KYmh/CJg/R2BEFTOEwWvKCL1BXe432xd+Kvryfws94/NRH35duqoAgw2uBHOy
         vrfww7UUPo4b9e8jKkb8Q59Zr2PUn/zx8wf/d+quMbZNSpZ4Fn7Mhvm53cMqqqRB1xr4
         FUbqwRZjcN7qLAiLih3KCLt+r6gOabsbFRwsYo6jkiprT+gnYuyEARgenuhJJMC5IexQ
         d3D2ZeeJgzmlzvfYdFfbX5caZTJI6ZI4kSVFpYIk82HGJ5g/TvAg/RqD9SaCmA4B+1wI
         clqvoQxPRdmgsIvzQkucq+9iFRHZd94kKws0Obw5Nrlu4PaYiLbWMq+X0lsVcEaOS+Gg
         Ew3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030933; x=1797635733;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        b=mnBATx3vPWdT+7KQJ5Ej6M+ptnXFi2V+IyG1w2sN8Ajm7VLpJG+VKsPCvsER6nLIQQ
         /WbRuFo460OVMXPPW49KZNbm4gMbkFywhlWnzhwZl743vwRCU2xf0JutlA1zvjDU7une
         wYTLwguUL9Cy7X57vpjcqPznuQ7EKF2vbretuEDqmR3o+Z84WT4w6x7oLDA3vXplAtQx
         VyEEGBYTDXkjjKdne3WIjCH0l2EMDMWRnByyjiMWxcRtxzpk+7/+3HgNsvrwLumL9dj9
         0C7AJFIi7j3uQ3AwapKNM/gDGMfXmZMfMF2i4NlAO+tUxuOz9UL7flAvjeDejQy4z9rn
         c4QQ==
X-Forwarded-Encrypted: i=1; AL+hErGDOhr2kzPjjPl7GGRJLPwyYVw+iaXd1AsTTK9Yi4U5odZCeaS2skkiGb6QDV3T4GNJjWqFUmO3wvap9iLE@vger.kernel.org
X-Gm-Message-State: AB4q+uFQbHZNgVGw9IhirPcnrasSqGQ+aSjfLAS7s/dA3PXnX1yudrQY
	jQbGua01yWhufMa6oaSRxUQIXEKVLHXI9dEvSg4f83NqBlQ9Kw/IcqsqcW4kiq5LAchqqv1egQm
	gVvzNYFOZJgtvScAocqDv36EzWEffCGU=
X-Gm-Gg: AZFdTZcGGsHjWbzR5BYzJxuOGwKDTwsIyFon++Qx9wCL13cHZx2k4sFrOCE+lodmnFV
	FPlins1pg03GO5b+sF05933RapV5H0NqRo7Ogh6LpsHo2+05sTxHEXaRT2m1C7yQCnOLF2Ru8KU
	ZRjVtdWSMTYaJttSXdswN+uytYEu9IHVTOKmSouEV26eTiTgu2ZJInHceDN/F9Jz41iPSvBl/KO
	l/qdDNkzjNcy3pIN5lbp5TexdreqtUbCe4E/8QkTfPgHoaR2uy1Dszhc3cxfnr9RU+TW8s4BlEF
	zK09X23VXnyhiwmIo/ldUtwgQ1ZIs0+47SfG9oiaV3Wr5p+l+QdHtJYvMhuYE+QKwbKOFD43zah
	IL2mmCBRZj6VMKmhB5CAjc/LKRcGVgDpv4pr/GU6C15MJjYr8pvfmcOGl47IaatOEYFAjxupey+
	+2F79n2aNorVR0RoCivxp8FSEZ1j7IGLSFsa4GLZoqZPEB6a4Vd3dFsALyNM8CvG9xMf3YQ07L7
	cDKiNGXbUYTTJsq0QuDQIHKCWj/IxJswAdJysq/aXFTrKb6uVl+JtOobhk9AadIqMvqxJ7FX/i/
	pz5Mu19elbvgtGHllRxFGK1U72sCL18cFJVsm59X
X-Received: by 2002:a17:903:985:b0:2f0:313b:3fa0 with SMTP id
 d9443c01a7336-2f49f55aa3amr1046255ad.45.1797030932978; Fri, 11 Dec 2026
 15:15:32 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 23:15:31 +0000
In-Reply-To: <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
References: <20261110173354.41274-1-jesse.casco@gmail.com> <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jesse Casco <jesse.casco@gmail.com>
Date: Fri, 11 Dec 2026 23:15:31 +0000
X-Gm-Features: Aa3M54rM_6qSaJ2e-tTnTsxdrHY6nZWefxKdich89XKvG7qHL_bsfR3YPvtPb34
Message-ID: <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com>
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration fails
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Jesse Casco <jesse.casco@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Abel Vesa <abelvesa@kernel.org>, Herman van Hazendonk <github.com@herrie.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-arm-msm@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 05:05:02PM +0100, Konrad Dybcio wrote:
> Do you think we could introduce a devm_pm_genpd_init() instead?

Yes, though provider and subdomain removal still have to run ahead of
pm_genpd_remove(), and a new pmdomain helper wouldn't be suitable for
stable. Happy to send that as a follow-up if you want this fix in
first, or I can spin a v2 with devm_pm_genpd_init() instead.
