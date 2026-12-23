Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011430;
	b=iltjT/yPIBpz6a/JsIYBOyfuUGGkWF9TgN6XPFH3SUT0106ai9DcaVAHzfA20tsTIQme
	 X4s6elv1mHfMY+4qnCx1E9oyiHC+BlDtZZ8ivs8duh74CBbEyzQB7dpEm3bcQJUsEOgDI
	 63emgO2v+dY5hqNfPdpTisQo8pM7f1A7r0fkQ8Hy/aQWgIE4a8QGdlrLscJ2LOKHCQ6m1
	 qSdYZhFGDWqDB7tbnBOvSeAsZO6XxI2FTkXo1eX01wKhDo+SkNIeTZmq5vmPKpYXiZLRG
	 LvzmcsSRVTBIILt6t8c4z2IX2Xrn2hqNXQdB1HfZdlgoZD38/LkH9pTZu5rSAfAXhFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
	b=gB4ICHqBiJEU4O0VrZwBytqUrXQttqyR86gIerfaIuR8iqPr26ZaYTJ57dualD25W92r
	 jumOHP7olezPJ74/94MU2u/+0lA607McN3WcbwoHW4EzHWQceFKG7A3ADS22/aIXgEaTH
	 OLdTG0Cn5+zKPHDUOUKGAlwzuCIymyRhYedeMmDqI0vN7f6cIxQYtLH6BHoRNLlxI8JEv
	 Wk88gdwMOV/hnIzZF6Z4B68LwDyiXaoB6bYyAGze6pAyy2miq6Ud/Ud4GQJu/a3rgJoCA
	 LZ4c9fpIgFZvdlApHMVqG8J/pUGtgSaiuhF6NaWkMa8lw/2a3HxnH9UNUMjZ+Cfwtmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA66606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2258266c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798011429; x=1798616229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=b678aEXJBnMuBYM1n12+pfF63jjgdkDIuZmaeQdsT9y2leg0dR6goPeqLbqMBS4x9g
         JjwXI5aSup7CNXLlzTOcdfgrOCPyGaZTwVmB8NVJad/evyEeCY0MS94uxiaYeKchOzJc
         5OhI9LlytWxkFSgq13qNdcI5CuDPXyEa4Rn97e77NtgEtTdLBaBVTM2bDyqxGXuvrOw0
         omKOd8pxaZgfULP4u8vmNU0lAlkrpc4F+rJxVoFJ7BuM5bn/QpgtDzBgnZU1vlqeQ+lS
         aUmiqqF7puPzANSmScKfioBThQjFIpn2IBFk5NAFmQ7RPaQHzMLaxvd4pBsRSwQOi1px
         A2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011429; x=1798616229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=kWdw5GXuCsqsn2KsQPpAcS5Q6Fzchui9LwEh7AsU18+xL96QvlOC1dKxPAtNRzHCr1
         IEPfJJG6GS1pF5w6AMpMDgciYbcekFKGlsOTlIJs1uPGlj8uiV/LUvSLJH10JtQskCRK
         EzltlYpC+Q0fURs0CmXPo7/aC+dslf4EfvkR2p5p8bIt+pzvyb2u7Ef3MELlVu69WFcp
         zBUYpKfqw0JbYrDXUzPHNNYFYIhTDecz1pK/p5KJQGRtedpen/o0glWSWdckik2iid65
         5fiGq1CJHRpDy9KzX/9TkjNFN5hH59LyPUYowF3XQXWYqP1QCTe7UjBGYCMir0LBWs/o
         MSmA==
X-Forwarded-Encrypted: i=1; AL+hErFc9qa5jowweVZHuPKIimx0AQtsBOK5Zb3L4RwWjb0BdrZr8SIbU+MbH6NOTrSHki2EaAvGpZijeD3tQQSE@vger.kernel.org
X-Gm-Message-State: AB4q+uGhQPRKvZiOZT5sKUVuBLrsbE7H+I6U/N6wNf4BDsITE0tjpZcg
	rsNBmGJgzXhI5e4C2oq2LmpwJq+AXgD7jqMG3qpXaP9/oVcc3itJzLCiDWrNCHfM248=
X-Gm-Gg: AZFdTZfDs/BXko54MUQwFMDVMASNVnC1dTRF3WnTafNl0AIrqDWQ7UbyHBJvrmhXd1V
	w/nAiN3p1FttE8ihTD58RJXSkWp4jd3U5M+zy8C/Aa2zuoMOV//xTSLue8RF4aEgyTgvZfEm6uI
	pbynHhqw5vN+oR0Hun7h94VdcYBqmzcy8uVr/pM2ULfHpNH44zNfhX5+HppxdueLMdCwRpv9vG+
	Y+gE4uYUH6LxsyfkH4SFuKJf6lybTgB2GmDFdC7IPUKlWLEHz8Oxh/qCRV4nVgbClOQZ2+91qgV
	lcFqz7I55qGZpxQQ/6EqjGeaj3tL30k9PBPxvsyhh+ALIPcxyMPB6IwZZgHtQmXF84A4hjzUDK2
	5xDepENdhNuNKqTK2/twxnVlsVb7YSYv0JH3vbQwC1rWv1c1si59QM4nlnJp+eHgkIFPpnNAvVl
	UbnakpX8z9idw0VIQ/LoJapcPAur9PL+LqcTUR6ujyPKMRoImG8zCnuuQOvhVSIo14uB1in79Xl
	xwi8OWSS5GJcjMszvQQ1Bna4JYRW1sf1+J9rt1/b4YvPlIE426tfzFnXHrIDWp4eNv5y24wT/TN
	BB3w8rf6mqJMliCPAwwmFS3B0Swb/uyU2zP+4uf4Po2dDQXPXaE5
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1c9b7db193fmr4352520c88.23.1798011429005;
        Tue, 22 Dec 2026 23:37:09 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm42225304c88.10.2026.12.22.23.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:37:08 -0800 (PST)
Date: Wed, 23 Dec 2026 13:07:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Robert Marko <robimarko@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
	ilia.lin@kernel.org, rafael@kernel.org,
	zhongqiu.han@oss.qualcomm.com, ulfh@kernel.org, lgirdwood@gmail.com,
	broonie@kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Message-ID: <ayt6ITnkqgUsJtr0@vireshk-B250M-D3H>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-4-robimarko@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222191825.1086039-4-robimarko@gmail.com>

On 22-12-26, 20:17, Robert Marko wrote:
> Attach the CPR power domain while setting up the IPQ8074 CPU OPP
> configuration. The existing SoC ID filter keeps AC and HK frequencies
> separate while both speed grades receive CPR voltage control.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> index 3f933a434526..74abb3f47081 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
>  
>  static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
>  	.get_version = qcom_cpufreq_ipq8074_name_version,
> +	.pd_names = (const char *[]) { "cpr" },
> +	.num_pd_names = 1,
>  };
>  
>  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
