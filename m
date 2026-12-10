Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908587;
	b=Yh+ka6EszA2/3hvCF0A7VIO2LXfbPIalLPg4hynJ43p83EQDIz81bnEeNUR+5XkCPyYS
	 jbXNA5V2SkvkZGseOV9az/uGWpou/iDrZWVIuFXozsEXnsaVESlThxxXLSpE/Q+lS9Ka9
	 2Is0ExI8mP/hKV4Q0BzzkYKI2y2m8nM/43Tz/Bw/O9NjAjgNfnMNPeEin7CLGSqicWJKA
	 98o+junxaYHRhMM3Csi/1JBlozZA6qdE23k/QTeqyJHl75+aelyTQi9UJGRpFFj2FO9SW
	 w6m0GOo0ZBpv0m/S5QEtLdreYVmj1/OOVM9U2gWOCPeDCQ0FGZWWtlZShtUeuQn8s2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S00C7dC6el2REvTGozEE7cHZktHzdsSXrauYUWTyQGo=;
	b=r86KpPn3CeEUZUEpp+WPBm05Q2/+N3EV4rBEfQKbaUkv97K5IVVd5FUESfYrCAG7cu5e
	 37yzvi8n/KZUT/V9+SOVQl3CRcbPslHijR7kQlARgF71LOCBlrkB/tXqbaqtTgoXtX7fa
	 hWMPfPlelkAJUObkm4QuwIuQnLTvRXutHc74qCjNZSPfH9KFWBiMoCqCsz46V0rgMN7i+
	 9kcwuoaZRkVZy2OQGC6+PuYml8dAzVRI03GFVZS9UYZ+3uNVlWoax44TahdF9Qb98bNr5
	 6oH49OVZiFIKBMireHWbwrhWeGLBY1pdGP8ZsuqUbSvFaGcg5A3xZSseRlw0BH8TXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3pZ4AZ8;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9541D606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9541D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3pZ4AZ8
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso15959835e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908585; x=1797513385; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S00C7dC6el2REvTGozEE7cHZktHzdsSXrauYUWTyQGo=;
        b=S3pZ4AZ8y2n/W16it6QcYkYEJh0xp3BsTz7PRX+mRT//DP7tYVKq5EbAyivXxOp67x
         nXZS3yS8geefPhuyUXgcL2u/3sUfHDsWozbfjsfehkwLhkBWhx64All3BwLQhcPm8Igx
         7i46GhjEu9CwsRGVvUtRAyYwmVAux/Pl3T+4x0XjVLDCl4HMm//wJG2iAPM/97qLxtF7
         oS6UsdZXWz57tjp1MeUV9r2uik3DEuWS+HTZ/F5FraGas7IIIu91Is0VIJ4uCu69SWC6
         2V1cInZfHSn2Nz5UNZc1YtMNniEOoXc/KeiyyiqRro80jIk5sPT43sjOHIq+TnAitPtU
         eZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908585; x=1797513385;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S00C7dC6el2REvTGozEE7cHZktHzdsSXrauYUWTyQGo=;
        b=f0Ltpotj+tdNTfhauSd/vz6RlK0XfGm1Rq25gAAz5LlvTplwadj5PzyYXUEzs9QxSY
         wRndg1sPceJ1fFxWh/h4S7u2DCHMfjbcxzQeqL0nWoRxrRmSGBmiq2q7971xYmKblvLO
         QSx94rZRfiSjIpbwViUdT09qByJpWT9CB5dkZf5BMmfhBiUSE1mXoI5PoJPmp75loawT
         fEtYQlv7Ve/srfEmwu4GBqSsiMxs3ESUYERMZWHtVmeU3Oy33rtIldT+wQTlyOfCh7HJ
         KluViowcJ2hk+sMAirmG1QWKmhEc3oHOHn12M+kIE+93v1FM3Bkyg2m/lZeo84gBc/yh
         HAZA==
X-Forwarded-Encrypted: i=1; AL+hErHQ9wmb9NugoXVuUOb8tUsYgOAoZ0LMCNjTZPMJKj1nO63WlJRE9pxyK0kxpCym/aRi1XjPx3WaRUimbKBh@vger.kernel.org
X-Gm-Message-State: APuU4Z+BT47+9osc85tSax7eNLDiIRtaJgYZ8AxIVA+qKeVB3Uq68vIq
	0pqyTI1u46BKftdujM7A5ddYB9qaJEhL/nBH6+ZlYpaRqt48P2vabvOZ
X-Gm-Gg: AZFdTZcx1l7dB8cxCp5+yA5fagQLyXrtoUl4vyX2V7xF37FHfNcWU96jD1ujbZIJkOr
	WGWPtqAAsYSNz07HSKvH7/rE0FjPm8m4L6Et3bimvtG24/qYRE5Zx/BaHLBMJ9sSyoQ1YPdT8n5
	H5SnIzlbg3i1T4i0JArc+pBKSiQ4tJzZ4D+hB0ZTUsVfOQIQlIA2lIl7Vog62wduyT7OhUSQo16
	x4svCHk0JvGuvO7EDPlnJHJcDJ61xCP8jAmBI+C0VltpvUwEAlWruK66Sx4gO17HmIBpMFlOahJ
	41z1ArFM/D4fHR9bdeUs0gXzxXZRtpLiUk2fMkaKHnOBWAccFDOai/XsOV4kjc13/hAS4QxcU5j
	uEoVNEkRkGfSEuEcUGtuyDcOdJ7AosNjyFgJQKA4kRVy1kl8kvBdnmyrIZm6GmmfrfD9TZp3LJY
	TO68/9imAiXF6cq1S4iKx7hoLmMPSfjN4ygL1HJQ8LsFZdU8nLEvhZjADn0Ne2Ve+XJdco1ZmWA
	pvsmkLlcBF4cbq577MpRl9RnFtVHCmOzUQcB7xvCysAPZ/N9pGwxDeBVs0ZZVo3N9InYYPK0aQC
	EWEZLqjjCYQqZhSt2ZhpfFSvViLhGry/eWkEOtvbPnlzD2CXu/GHJyEZ+8M6mIN3C9recDXLoQE
	4n7R9oyBoEHESAIOr
X-Received: by 2002:a05:600c:3553:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc0ed2841dmr124153355e9.28.1796908584924;
        Thu, 10 Dec 2026 05:16:24 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm50578045e9.13.2026.12.10.05.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:16:24 -0800 (PST)
Message-ID: <6b1aa628.971debba.dc309.130f@mx.google.com>
X-Google-Original-Message-ID: <axqmJZKlIA-gSeAB@Ansuel-XPS.>
Date: Thu, 10 Dec 2026 14:16:22 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andersson@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com, quic_srichara@quicinc.com,
	abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org, konrad.dybcio@oss.qualcomm.com
Subject: Re: [PATCH v2 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free
 on unbind
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 09:08:41PM +0800, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Use devm_of_clk_add_hw_provider() to remove the provider before
> unregistering the mux.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>

> ---
>  drivers/clk/qcom/kpss-xcc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/kpss-xcc.c b/drivers/clk/qcom/kpss-xcc.c
> index 97bfb21a5e5e..60d95c33e4ee 100644
> --- a/drivers/clk/qcom/kpss-xcc.c
> +++ b/drivers/clk/qcom/kpss-xcc.c
> @@ -57,7 +57,7 @@ static int kpss_xcc_driver_probe(struct platform_device *pdev)
>  	if (IS_ERR(hw))
>  		return PTR_ERR(hw);
>  
> -	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_simple_get, hw);
> +	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, hw);
>  }
>  
>  static struct platform_driver kpss_xcc_driver = {

-- 
	Ansuel
