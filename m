Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243973;
	b=YY4MUzPMYcwgli4JSPGOf5W33OGeySTb8/qtOR54UGmnJdvqE0nw0dMYpcaML1wciEYf
	 lyHCr7l7elsy8H8bD0OcbZQtzUJb4bQSsRZKOcqFoJRUnIcgC8e9+3bHbPUJrws+Mvjxy
	 ArwFm+C0MbD0evQldg5IOARWm+nnwIUbWs50JH6haDpUj7J7oDOsyNTRbWvrq2IC/II1y
	 zUpi4nYEhD3ML2/ghxMI7MqTcQsl0aKYEqrFjmKyOcfeYjZABtO71DnPWfVBSW5bzaeex
	 SPYomDnpZobN724HItrvz+9I///nVUDioI4FflclPMRyiYkHKmlVmuFCEWtglB2eULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
	b=sbBtbZ2sp75x14xFpHzaUcz6Y1jFWyLXYlGSUoy07lAtPK0GGz983Y7XrxgBI6CjJLI0
	 YWMSxWE8Rtk95vNPzgeH31DQLOcukt5YIexhTsPmrRIfFpbwRMvxGO0szMoZZjpgOzI8H
	 2SPxdED97YD4v2qicFE7dq4tRn7hXCWrP6H5FGqycFcVhIYucZexOk6PzixX6xqs31jbN
	 WWU5JSwsxhwDBrsMUwxxodSJeVJLtH6niDrRZSYTKqskZ+n4OLWNgj57tMtbH2Q1L8zRA
	 uIVH9+qEqQWQ1bjocx192roC2wbVHoYyFwTnpVGd0BUIQEQYaN7TjTmx2neoUYZFFXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEBB606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEBB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so32258925e9.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797243972; x=1797848772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=dakUkIUFhl7zXukmZxVs8yiqQozBcNSImTtvfxBEtLLMZMVx3kZOb7+yhmoNUTHohK
         uPqf5j1h29hjxsaHoCcVB2IaCN3DXdpqRqpe4AyU7NWiHb95QjrqadOttfLD1hiAGuwF
         y80LekdyGbWwwMBUWrqHByTvo3wM/1Iogay1y0qJAg4kMtk0JAdrmSLpIQrAhzZ/hQMa
         awahF/Vpl7zStL1luQC1TMPvcnMkFI2powQwuXYYIoZI8H6liEnrND0faYqTMZ/sk0xH
         BTYpPytjyGOC2eRXfYhZ1JmmdAp7f6c4c4BAfKQdt3ULeqGnjSWXaORMdShkSSj+gxcL
         xPyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243972; x=1797848772;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=c4aqVHGYDIYu+hDi/AvtfmnJ8kAdt5mVUfae4WGYnArm/IB/DRlK6kiHiAhJbRGdPI
         77ZWDt4wWCbk4O9fibaENwW8I4n/o3lJOTKCMC6wUMEzSM86ydytLOKZP9RlQuVTr+Rv
         TX+kHDh+F+OgMn/LH6EdbjhQrD30oDABHweWWcikiyLHH4Wl/dxDoSv4Dp4+XftPE+4S
         F9pcarP7eH6DuPd3oY6uqf0mJYFt9dUxPEepicz/MHfeOZnxt9QZLIhnMxRqtePhz/xv
         ZQ3ncE1o2xzg+D45Zp8BTvx89onzYOlnGZ6NgV7mQWwsiA8laPFM+Ot6FHbdtCY2ySE6
         WdDA==
X-Forwarded-Encrypted: i=1; AL+hErFcwiysI5etotBk4ro6EIBpBM/gGpFCbJwXhAbGCV9MwWKpTwsMyT1cKs9eWOZEMnjHjFfBKIm1CBGxhbPm@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZqeLM3y9SS36M80LmTp5CHukz5q1MbrAahYSKCjvIqqvaPPOx
	iUvyrfF+xAl9UkjpzSZ3V/alM1Fd3v1kfjYIggc2aE2kpW6aXVjv38edQ6zNUCjd9WE=
X-Gm-Gg: AZFdTZcldQm6twm1xaC2sFtGLop8JA+F3/IZOv8vOSV4Xen9sJqs2DxT4l1T74jBLVe
	AOrEDuNdw2KtZDpMF8htf9Bbq//gk3BPt17dC9enyUQox24RiERoagngCyab67+VSetIAdbj2ph
	Mb90iMJgllFHxgZIV/n4qRxpwbzTggYcksp3YsDMBpSS7NIXANLTE+cv/eEQLjLdI9I+sYaWofI
	711lgcpDTqU/zbRKyrpMIpgd+rq+8gqNAbiOjql1rRWq3M8B0ea0T55xIM7i7NlmWNgN4lFMZjb
	mVo4GenCN6/WdC8WTi8l0PGsH2i/Mv1AYZVRPUur3zFvF+bRN7hQ6gK/dNjLKNm75CyzL7h+4GX
	4818Q56Zc/WpRRuZ8/apmtyldqjKtugywNrQPiH/1UpJny8ri0mKa6BcFKskk9ohY4aHl5aMycH
	ebrDhjC9KjWTBwpOtREXjnqLLwar/4O3gWM7D9I26mACMbcLViWTuDkOVFxvxMUZVkkOtXBSfII
	w3Uu3ijnSDqarh4IfWhguXuPV46iJQcxOmJTDibniLAcSU/FAYOLaPG95+c9MkYNYn8Oynv+oKG
	CDpzOP4V+1lu4sjGI6+tqMDhpGJB/8JDgpVcJWvGSeZZ9BrKpA6WBgkCZbximEk=
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr101969255e9.22.1797243971845;
        Mon, 14 Dec 2026 02:26:11 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm161805695e9.4.2026.12.14.02.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:26:10 -0800 (PST)
Message-ID: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
Date: Mon, 14 Dec 2026 10:26:06 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
> integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
> Because pm_clk_add() prepares branch clocks at probe time and
> pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
> stay prepared while CAMSS is idle or suspended.
> 
> On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
> clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
> across s2idle and blocks XO shutdown and deep sleep states.
> 
> Replace pm_clk with clk_bulk_prepare_enable() and
> clk_bulk_disable_unprepare() in camss_runtime_resume() and
> camss_runtime_suspend(), with a devm cleanup action and a
> devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
> back previously configured interconnect paths and disable the shared
> clocks if icc_set_bw() fails in camss_runtime_resume().

Just in terms of a patch this is a classic LLMism - too many things 
happening in one patch which should be separated into at least two, if 
not three.

You're trying to fix two regressions here - so each requires an 
individual patch and appropriate Fixes: Cc: stable etc.

---
bod
