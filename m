Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908531;
	b=YqmoVVR0lM/Oa6A9JLakPLJbI5gJL4bMwZU80SHfw3u3E+POqdkAu/S0FX7D5ZbBAK5/
	 NtkH1RJpwFe4fPDRxaj4CtSLP/534C+r8QIMnZbxOm8O++Z8olPRqPE6Crmv8khTfo108
	 lBIIt50cmyoI+uA1f5xs37UPofPR7CZ/RdMW+ebCtNndFB84dTBxf4VCNO9NQ/2BQJhex
	 aiOVVE83xwsjqveSc7e3WbLxytdFPyD5En3JL4ca69wHiWhdWIsysO7jZZd4NFlheXVPS
	 KlIJdJdSEaHPlvg5gjL2ZLIwLyBHrU0pwbesBzFYXZWQCSyKCIanjHen/DJ5o8REYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pms4NQd3AYrMiVsyoqjtSb9wUwunT99sACIdVw+hv7s=;
	b=g8WOErrslFvVwCayJYAhUgj5ePh/HpfuzxKUUZO0EXk02uw+mbHfx1b6XX3rNzzIdpJP
	 xY2dWzWv90j2lYjdy7Husnbsgd3a0qWfnUQt947VqrCtIMzxvzK+rbM0/CMHSZxEuhny+
	 OzCLOL/HZABjJZQG7QvWRz2V73wF8OmF63X3b8E8Kw30j0mxCmvW8FohpEEA3c7aAqVju
	 eZs0rgIU5e5dRcg9ZOwKySQidBjkbNrsmT1aMNO0LmS/Na471U+b9lSgLUD8QEDQIGG5k
	 2LU6BqZ+h0dLYhqzRvUw0TPEjYU/ILBHI8LdUdhoNaIeAL/xxGrCU+eDqCpoY8GJ+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNgdqVl4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDC1606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDC1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNgdqVl4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so4434445e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908529; x=1797513329; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pms4NQd3AYrMiVsyoqjtSb9wUwunT99sACIdVw+hv7s=;
        b=TNgdqVl4awqyG597FZkyPvSQOfus8V5yR3g+9eHL2+5oOS3K+cwBF6Yq+lqQ3kVGxG
         oUZ3HRUjUpk4EknK9800+JlVKpg2lIDOJijzJKAOxPjDZWQGdoU4t5LeDL5O+nDcK5Wg
         IuZzKyHxkmZsK6SBvjZFhAuxFOmBRhfW7kW+/euyUGihjrOB4JLXeSK4gCXFlAo/cGze
         ycs0ntnbn5ICwATyNYXvYqzgVxlQHDafm0uz6VphOvIVQDAT8aAeKG401igNoma9slRo
         SKRnOfkge+spMs6auVzkle8R0ipkk9qSIkFnKbFgGJOqNWdWxnjUkx7oYoWqHAbhBroR
         GiDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908529; x=1797513329;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pms4NQd3AYrMiVsyoqjtSb9wUwunT99sACIdVw+hv7s=;
        b=vphoIzI3msBlxCdOopaV85Kb/PrY9bKgRmZyysZGwcp6I/A38IbfqmLFx6wAhSkE8B
         mXUKGyDYulsgcBFTran3yuqRubVQkNpYWeNKeiMgxvVdgv2HuxnOeX5cAFvXuoDFG5Ae
         7nDiMg21LXV2yJ+Uw7JQbOY5yfdOWgITuN6DXG3j766825h0mNXXnje8z1HirshHrvTC
         fpczx4DeBtcAc+FfaC6XLg4E49IOZE5yI2oFVpcBxs+BM1UNHkCqOdZFa1zBZCqOd4cm
         VNLlZFcgO3PQZ6PO+nj3MBbC7KBW5iebcPlF7KZagogDhdLKDNvoYwimNJCkGTg1DIdJ
         FXXw==
X-Forwarded-Encrypted: i=1; AL+hErFpzFK/q6GNjI9IuCj5ychi7VA3STUshJFAR3aR8YF/to2abxbgpgDebaA7U6TINKS8eFDFzYNSaMDu4D6P@vger.kernel.org
X-Gm-Message-State: APuU4Z+y8iiwtjNV0NQhrjCBh7qLEmHbePytzAZwz+/T7XSGYdQA6l8Q
	J+nDu36IbkAEpZloMoaenAFjcgm5b8KX3L8O8Z32oF+v+vKir1c1oox+
X-Gm-Gg: AZFdTZeGOQMGbiGv+XAYOvhMMz5dk3jovgEBRqJ8KFfMlYtEkjhLAB5El4G2ao3WQFm
	xlkUKlwSbtrYoGgc4ed7K6xFiiv6uc4Sav+P3+SgCkZVkEYj6zXTgxk6pdEsLOVTTI19kCb2aHU
	EU0H8AGjfRann4EuvqPkWaXScbPqWRSv29mjybP1h19KYxXFx6vxWOtBsyOeCuHK2bTVwpKjKjJ
	mCA4IuA1BxO5rQUSfu7zVGF+O9cKjqcvwkI8pTkR0i4sFCN1uRKeSv2AbJVbBo2frCChjSf3dFm
	D260SouG0f8Xfd66yUUhG7bv6MFtKM3RIkLGusBx7VoaL2aQSYRsH2Xnd7ijlvGiIoBhZ8dnpTo
	8q0tVzznOKNdxdkJa2+Ta8goa/fDZAiVZK51qqiC8dy8IQccaROuyX7JgaAbezv73ymillNpIhn
	1CpbTkVIgbymbMr+8uUUbZNO/nVqGrNiJ1MBhnSVVNWd0Y3fEMzdnx2vFcK6EoENu4FKA1F3BsX
	6cMa/d+HLZoBZ6CRAy/cGLhrwPExIJa3FkqmHjcp5aNJGqbhBgWWZCwrMH2iTWwV2LhfW8QD7Hw
	hubU04NGEACMVNGaztEQmn97F3AZDSj+qVRQITLnDaxFl563FVhhggUPAJodp3CNw7lginOv70k
	sW66PafmRJNB0tF33
X-Received: by 2002:a05:600c:4694:b0:4bb:f078:9a47 with SMTP id 5b1f17b1804b1-4bc0ed114f1mr109693205e9.17.1796908529388;
        Thu, 10 Dec 2026 05:15:29 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm32334075e9.2.2026.12.10.05.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:15:28 -0800 (PST)
Message-ID: <6b1aa5f0.69d44364.126c7.7fca@mx.google.com>
X-Google-Original-Message-ID: <axql7tnBmedDygZe@Ansuel-XPS.>
Date: Thu, 10 Dec 2026 14:15:26 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andersson@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com, quic_srichara@quicinc.com,
	abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org, konrad.dybcio@oss.qualcomm.com
Subject: Re: [PATCH v2 2/2] clk: qcom: krait-cc: Remove the OF clock provider
 on unbind
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-3-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210130842.210774-3-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 09:08:42PM +0800, Guangshuo Li wrote:
> The Krait clock provider looks up clocks in a devm-allocated array.
> Unbinding the driver frees the array while the provider can still
> access it.
> 
> Return the clock hardware from krait_of_get() and use managed provider
> registration so the provider is removed before the array is freed.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: bb5c4a85051e ("clk: qcom: Add Krait clock controller driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/qcom/krait-cc.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/clk/qcom/krait-cc.c b/drivers/clk/qcom/krait-cc.c
> index 37fe990ef6b8..9ab552abc2f2 100644
> --- a/drivers/clk/qcom/krait-cc.c
> +++ b/drivers/clk/qcom/krait-cc.c
> @@ -323,7 +323,7 @@ static struct clk_hw *krait_add_clks(struct device *dev, int id, bool unique_aux
>  	return pri_mux;
>  }
>  
> -static struct clk *krait_of_get(struct of_phandle_args *clkspec, void *data)
> +static struct clk_hw *krait_of_get(struct of_phandle_args *clkspec, void *data)
>  {
>  	unsigned int idx = clkspec->args[0];
>  	struct clk **clks = data;
> @@ -333,7 +333,7 @@ static struct clk *krait_of_get(struct of_phandle_args *clkspec, void *data)
>  		return ERR_PTR(-EINVAL);
>  	}
>  
> -	return clks[idx] ? : ERR_PTR(-ENODEV);
> +	return clks[idx] ? __clk_get_hw(clks[idx]) : ERR_PTR(-ENODEV);
>  }
>

Instead of doing this switcheroo, lets allocate a clk_hw directly and
change the clk_set_rate and prepare enable to use the clk (from clk_hw)
locally.

The functions that creates the clocks already return clk_hw.
  
>  static const struct of_device_id krait_cc_match_table[] = {
> @@ -429,9 +429,7 @@ static int krait_cc_probe(struct platform_device *pdev)
>  		pr_info("CPU%d @ %lu KHz\n", cpu, clk_get_rate(clk) / 1000);
>  	}
>  
> -	of_clk_add_provider(dev->of_node, krait_of_get, clks);
> -
> -	return 0;
> +	return devm_of_clk_add_hw_provider(dev, krait_of_get, clks);
>  }
>  
>  static struct platform_driver krait_cc_driver = {

-- 
	Ansuel
