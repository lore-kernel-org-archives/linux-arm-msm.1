Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855143;
	b=EISv9CO3l1Gs4QkmjE1khzFejQ62zw0Iu+e/NdPHans7nI7DQa0k0zRNtOZ7CPab66FP
	 w6kiE2Dg8FrcA6v3ax8VB1v9F8e9sQ6b9EoVB9RKy2Sro2haeL5+zcQxlfjbeJzMw3VJ8
	 eBwgg20c1TvjivjopLVgfAifLFh6hcLGd4Az8RIi3Zu36jITH2YNkrLJchzkmYTg9Xihg
	 0Gqq1ECcV3GFNzVOKm450TrIEDSvZqLQ7HID/PkM59D0xaka68XC8l0yWtiBnys6b+5Fp
	 ED9Weqg/vMuL/oa8xHxDJf1zf/TnIdUxDZCABpnrqZ6tDsC53oC+MCsJzXKchC7h4sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
	b=tHS3C4zKaqY62FO5L6rqCvbE1jc7Hv6YVCTSeYJ2BahhmdzDgNXt9ihhz2rQ4uKpbUZy
	 r5tjiphRzWbe9vyYFWeTw/Jf8zXKBLjdfuNC9vhgvqZOoeHtoCy2eeYpkcfBPbJisJjM9
	 JaD9rW2QEL2ydPlkj3ip+F9SYZXBZ+gdCXn293wR1r/6Ojlgw2BdZk98cUosoNpUlxUDc
	 chylGIV/25wXqtzeRW0qP5KvzqKbL6kqHSYHV50XcdNi8fYzZeUijYWYQzKbu4+lT40PE
	 Wyth9c0epaViHh3WMxA/ft6W3s7k2YIxSvbePXO9wsc7CGRuIs+DqLlEoeZNbTKWKUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72FB606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b51871c5c4so431987b3.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855142; cv=none;
        d=google.com; s=arc-20260327;
        b=cfMivbTtVjUN7UmvXsL4GwEt7HXR9JnlPfTO8x+uVopt+EgYy0qB5WlUwlbzVeW4Fu
         McNlKD8whv+njju2X26F541ZDmNJUKIX3FC9aZca4Z+m0hRj2EJ4dY7X33cmnlPYCjUW
         MByzt4q6oTdFoLZkpMXO+zWhoKJeD2/hiIzHKq4wtfyIIJ5NLo4go6+xZ6zggrxdqMgJ
         Xhs6GbLGhrofMImtoUSW5Q0ibdDyMgKsWn3Of28opN3z6bOqit2Qs7deT3Bs8Qv4Y7xc
         bqFTqCIIkWpgwj2yTXJhOG5ltcuTbdUANTSF4bsqPJRzQkKceooS63ApXRweHiUywq2a
         rNBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        fh=htchIRxdCaIs3LR3K3frVwDftLWfgB9Lah7O4ZR2CtY=;
        b=BZeNJ0GLa0v/IwLdTW0WBAXhDKgyewA/GvM0hA/fW5SmNl7xOpLMtxoVy1LY4y1CB6
         ymIFIk4UpLitw95OCdH8d+URJnn3qFKaem6jaUp5ZOV+bPl3KAiFnu9NS7XJ17cxrHeG
         Q4b4JPYCJKekUudJHeAFJbWV59Z7bV7B+yAhet5Lm/rjq1JRFVxQN2YGqiadcxoMgDRP
         2UjzDapGYYEW8pP7+e+3xyqkEUWWPpHd6SDCJ7TsYL+oh18rOacO2K/GYalg+fRyNGAS
         MpOxXRrrgkAETq90t/qxDA2tJhmfG3dClv22a7AHydIwFxsVjsZfQ+fsjCkAPAnfgbq9
         k/OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855142; x=1798459942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=It7DZgxPcoOfpPQ/pN7OJYC1Qnv5QXWKWHy0FI5r03WFWIhMtqHd1kojZMWjTrONBw
         7s8uCIZcRbQwuvkAirHFEuOe/X5gpMMcxDOjDHt6H6HoO9PdbvnhRQLobaXg21WgePdu
         gUh2RJushW5UqxwBxA3uuJLk7poCAcmX1ttMDm6CYftEjdwVkXvcnCF18EXjIiLzHp9o
         EWLv1rVF/okUWvloGiH6L0VuJZx8qFds8TXnPTQIwzCtPEjQZBEudKNhBEV97cruVBe9
         2551r+lIxHnx8y/jkNAs8IRCUu/gdwA8D1T7LwxQk9B+NY0bpznTMOcx8rqT1UhCZtXP
         QFhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855142; x=1798459942;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=WgURX5ADZ1+l8jx9Rrfg3EfzUjn4hVp3dUZSgQr8m7A5EIfW8Ds0D29fmnMBVXn48K
         +nbWGvKWGlw/VcTU29yOpwEZKqqFT84YzVbcCoLXWNSVsCrDrv+XVDtFIbEcjODT6STU
         ifOch7dUJEMPAeJL5valKwYzYua8HOtO3bmu5JXZkr+THDhBbg+IhHMXst6+lLOVwpQo
         aczSvcEwxFWOSDYiZikGI0b1sCdSxzoQcwDg0KziKpBWVJvB7fcsYjbVcdQVmLi5B8Ma
         mAnP00Tv1VaO43mrVM2qWYtIM11IpkYha3vexFfjQZyduLDMpCqc2n+muRBqWRHxIQ8z
         LqTQ==
X-Forwarded-Encrypted: i=1; AL+hErFYT4vqbNfwEifFcMrZZzRoTMUwqe6MlF/nxx+2yxDcNkNU3NXWkMCsdk1WLaMDKzXc2AgRdtUiay3zW0vi@vger.kernel.org
X-Gm-Message-State: AB4q+uHeAHfnY1iAjgihKnaErkMnFhkDvuHMys48u5GUyVOrNon1wDi6
	W57Yz67K8lx0bYoYED2/GcpedmXQVMyzlO1H61rfMwb5SdRTGqcyb9Bo0AqY12LpgEZvOGLFjE/
	RMl61W0A17hlG/Dx3ewss13qgpDob9MM=
X-Gm-Gg: AZFdTZdWbdCTL6mka9ZpZPpnsbYlUCTuj12cQA6UodUFUfeyKKlDix2H/mGUa30rq7a
	t4dH9CPrwaXizuD6DGbcy0c0Fpcng7MK/nRSN4/s14r7+6h2LGBPO6YBHlp8k7UYXaIBsS2wzK7
	VquHyo6GMhtQgB6PN+7AfVP1pNwRd/hZVC50+hqfyV97h8p2bDd1CE4HXUZ4gE+hL2jJrJKYqyZ
	+QyvJQzMCq6fKZTM8Q73thMizbR2P9hwwTVS/7+NxdbJyiy7HURpe2f7L/yjxgLErwAGABVKEAJ
	UiNqVIou8vsfk3U4s92MQ5AT0N/JG71o5c35hSMOu3wNMSrdlLGWFrbPWqPM8UuPd1+IQVw4KWK
	P9Rn4AOWKJvan7eHlzE9RVR5LE+GvTEWCFSxXxpJq2z0mUfjiYWb8EPkUk07TIK+K0uurRbESDr
	o/WJp3hvSLY9oeCCYpuzfzpl7zfpOaRpniWGBaUpEzgLBlD300us5n+2x66bhMdavMgvQ+p6ybu
	rhemu28UqjnyrR2J3PtsA==
X-Received: by 2002:a05:690c:6983:b0:8b8:ec8d:67b8 with SMTP id
 00721157ae682-8b8ec8d6922mr20109247b3.6.1797855141866; Mon, 21 Dec 2026
 04:12:21 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
In-Reply-To: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 13:12:10 +0100
X-Gm-Features: Aa3M54od2th2m2ZroZGurv6d4Eqa7Y4QfkxvztROfwCShR81viE7GSn1-5-HmKc
Message-ID: <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/1/26 10:34 PM, Robert Marko wrote:
> > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> >
> > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > calibration fuses, map OPPs to voltage corners, and handle CPR
> > interrupts to adjust the supply voltage. Expose the corners as power
> > domain performance states for CPU frequency scaling.
> >
> > Keep controller and SoC parameters in descriptors, including callbacks
> > for SoC-specific OPP selection and array power mux control.
> >
> > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > Dybcio.
> >
> > [Konrad: rebase, a whole lot of cleanup/fixes]
> > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> >
> > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
>
> Dmitry picked this up in parallel - can you rebase IPQ support atop
> that?

Hi, I saw the series, it should be possible to use that as a base
instead, but it's going to need to wait until after Christmas.
I am worried that it's going to stall again as it's quite a huge patch series.

Regards,
Robert
>
> https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
>
> Konrad
