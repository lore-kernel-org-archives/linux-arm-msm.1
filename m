Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218982;
	b=PPBl9H/mG9BXpHZDBdl6lxpyAqqA4EQO1sgPzx1XhvPdqQY3nWBtiLQHqoHe6Rk+nwXQ
	 4bGAqs0vdO745wkQCi7Acqjvl2lN0b8IJlMrasD0XMN+u1A67eOhzCTma3OQ+XptdywzW
	 luMAzh5jqKtjGP83O/1mfeKhC24ruO8Sx6hlJDk+Xcnzqeejh9S2zDp5if3qGQkH635rw
	 FXdlTsMuakGo2QPzuGjAUxn1wogjZhMeOSXFJORTEXp0gzLgNljANt3EhT/szpHFc3M2s
	 70BoDbFv4s/FfQSXcRK7tvFS9CHZf3sEntwDl7QSBeyErbBZ/uMof3PLhJLv2ID1Lqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
	b=tqh+T0CeHFIpJGgEeNbqW8e3z6Yzg3c3C0GTMJmpoYrU545TLjolhqM+SWuV3swzjpLp
	 iKolUAJpP5B8WgRS981f9gRcdP1e8hrzfWDdQ1gjQ80PofvUgJzIvVFMYAtaXU6pcsfEm
	 jLwa9GXu/ULAv6QaYS2GR/9y0uH4x9JQ7OOm+dhHL5AXpZBkgL4c3SSr03NvkXOrkpb/O
	 yiTL9QqnZf3Q5h2gvVf705BdcZcl7ecjfuBwY2wa7+pkDL+9WCzT6ID17wQkQ0QG4dXzs
	 FXCWqQlDgzVsKJsI0vj1Os54Qh9ZLpKHl1JQ29+jn11nouHm8S+Lq2rVi1Gu3+1bXUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="adUpz4r/";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA96606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA96606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adUpz4r/
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a18d15c4cso756345eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 19:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218981; x=1797823781; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=adUpz4r/FgaGFdzPu+8CYpJXN+tkuUHJUZ9dBKxkcomceJ7P9lvPT0OICABuXnzepJ
         W0BjerABskYt7HHTEhLbF1FWibAsSxwwtJEHWRpw9uJXKrjjcth1CYgLeL40wUwbUXvs
         Zl7mA/HGq9MjTlbGCP7ysMXXSrsE2hdH+FACVpUg+y4QM+qvjSplBwvwvhJK93ZCISxK
         nlpttc6Cm2TrADyYT4qZ9kC9mGlrIkyQYXXK/flhjaaFbXNL8/zBT11uSL+hXXh7lSNI
         wjsG+JiL29mCM5CV6Zn1UkEeHWAdI8Dt379ghXzviDxIaehTr9+dtu6u/RfEJ1sC09yk
         85/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218981; x=1797823781;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=hrUGr56uQi7ndY7IbPTal4fvzzaY7h+JECOipNrtpjC1ALPzpLF134ivTh/5tnilnm
         bRwZk2TKfeGu3AH/fFzDEGk5gZmguROkecJyFwvQWxt8NKzvR415fAT+/1XTRRHoUyAV
         uoN549e/9VTLsBiwxaQRQsUBlr6fPbc1+0ChC18/v71dUJHIkPctwMPu1W5TP06eHzTH
         5eB7+kB2rjCH8cBpm3BAJ7D0YakCPS0pfJD+aQPvsCGdD1PaDxo7BTsK+lfBMF3KNcLa
         3hpBBMFbCDmnYa3E04UwM5agdkGX2Z8wFjUpcP3lW4A8nyTxKRUUZdT/BMukTS22T7/n
         a98g==
X-Forwarded-Encrypted: i=1; AL+hErHXxUiIwOSd4kTxk6j9O5AsxRMfvKWZw7R801d2xMZz1w5DknJRon+gsQSVo/DlZln0lM1g0MduR1hDAOB8@vger.kernel.org
X-Gm-Message-State: AB4q+uFtxpQEz3e4i1EcCcpMyvKdXYe6vbpR3hn/RlepgCqqfmN6nT/b
	YkVkceE99ZEuHzvdI3gxPOIN21RZhOB+tZu0lQMFCXVuqgYsLTL2US/U
X-Gm-Gg: AZFdTZcX0MxtmtXzqTj5UGPxqbIASAiwQEtcYvz72TV+92xDCt73K7Qc1O2gF4J/EAe
	P0JadNaekO6e0/Q2dRwSNAkgKgckM0Zfk7D9oudgTmuUh56RDUzygT0xryXLzPdpCRJ/Ibcu1uo
	ibo7M9XryCHC13KJSp/aHH2aQjfbbZMzZS/eifde249Azg0sh52wInS28ssCPfmh4aOsgzru3FC
	LrvhUqt2s+qws157XDfHOI5lBqZWK0j3Hg3ConaWg1vujSqfMO0aksXPh0qLCxRjl2CiwnKWHSB
	07FSOtVrmE2xCnXF6eLZyNSbCY3Y2QCfauqEwb6HJN6SVS+AadpN//OAXsW+ESBHrNHq2/kFA8m
	XAPX0S870BFq+mxXJmHv1bAOlry2vJ1BopBEmJK90meiT5FZ8XVUuQEhaUjAjcqI5yj6HIe+n1e
	L3cu2Xknc0pZ7svYNaQ4D1aQRpzp9p+zIKY2vDGnCUZ9HvZ8Sd75laLvC3Odght++MM/d2/Nr53
	hBPMpIFvn8rKUuyhMhP/1oVH7Otb/o4m56/PIufAd7Xb9/45SRdgAALgqbSy5oZsDSYDqse+4aP
	AGiThwNNRwpIL6GxUcqQROj/2QJgcm7b0SbjCsXgDfPxDacTwyeDGk3HfZOBqP2Q8Z8u
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr7600831eec.38.1797218981314;
        Sun, 13 Dec 2026 19:29:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm26598971eec.7.2026.12.13.19.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:29:39 -0800 (PST)
Date: Sun, 13 Dec 2026 19:29:39 -0800
Message-ID: <5e37b9c6194e0ad82890e401e72f5e85@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Job Noorman <job@noorman.info>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: himax_hx83112b - Add HX83112A support
In-Reply-To: <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
References: <20260821-fp4-hx83112a-v1-0-474941bd8860@fairphone.com> <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Luca,

On Fri, Aug 21, 2026 at 09:12:19AM +0200, Luca Weiss wrote:
> The HX83112A touch controller works nearly identical to other supported
> chips, we just need a small dance before we can start using the
> touchscreen.
>
> For that a new 'init' callback is introduced to facilitate that.
>
> Assisted-by: Gemini:gemini-3.1-pro
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
...
> +static int hx83112a_init(struct himax_ts_data *ts)
> +{
> +	int error;
> +	u32 buf[2];
> +
> +	/*
> +	 * By default, the chip boots into safe mode. We clear the FW ISR
> +	 * register and perform a second hardware reset to boot normally.
> +	 */
> +	buf[0] = 0x9000005c;
> +	buf[1] = 0x00000000;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	himax_reset(ts);
> +
> +	/* Give the MCU time to reload firmware */
> +	msleep(100);
> +
> +	/* Enable the touch algorithm */
> +	buf[0] = 0x1000748c;
> +	buf[1] = 0xa55aa55a;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}

Could you please add a small himax_bus_write() helper alongside
himax_bus_read() and define symbolic names for these register addresses
and the magic value?

Also, does the controller stay powered across system suspend, or does it
need this init sequence again on resume?

Thanks.

-- 
Dmitry
