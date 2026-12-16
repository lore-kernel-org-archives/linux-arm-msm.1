Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425615;
	b=YQe/kxGClGYCEwDQAmgtGwPasLR8f4HU4sXAw5J4Bksiqm+XWssHch01ZfHr/rdBzIf9
	 9hnKzAgh9k6CuqfixbjZZDEtTG1XOOvMaO70av+RGmk2vRGeICyXM0Tv3HLPrZi+7uNQE
	 kHYrQs3Ftu/cSF3vXCQcot4HEntdy848kRsTLByDPcElUpd6onedUHc+IQsWcvlac9/Mh
	 dD+pCplTLfOkrFzv2ufdK2IjG7563TRU3OUKvksiMFz7F3OwWWCt3G/OX0gnrLQY/Qy6P
	 Mk0WKvAHuI+lkA7VQRiqtsLi6QYIocbwdZOCpUxDY4oH/cr+/wp5DLdVEmyAmQ7q5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fypJul9W3nx++8+8GEBFwqfEzOTd7naGHkrITsq44fI=;
	b=NM/5RyUSQIpXdgFDT8Mbucs/yOE5XKFzVGiNEP3Jj5xZbJwP2SsWojC6MaX7zUOvVWi0
	 PYZRAyHw/HYPvAbTdAh05pgNIEBVS7E86vKttFhFejR7h5lZR9kpg3cZ1q9ycLGEY10Er
	 TFvapmZdUeeo7YNSd05chHSBIYK3ld/l47UbdF/mNCg29t8AsuhtipDUHELWcdwescBuX
	 rIq4QNb0MSHAaF+S5sqik71dENUHoUB2F3HglICn8RvyOv3UmtcyewnvvJlqyUIzVLPnv
	 4vDwchjcbnHvOx/zIcLmob4qbBPg290XwOPpOQbtIekzkwDtP4oN60sNKRXVP3tHU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="H74/0Hnk";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B38F606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B38F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H74/0Hnk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1564555f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797425613; x=1798030413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fypJul9W3nx++8+8GEBFwqfEzOTd7naGHkrITsq44fI=;
        b=H74/0Hnkhp/e2ep4IASDx9H4s7qeQjyiIxGlcaJ3z1a6/0iAhkQmal52CQ3L4zgccQ
         yHPeDL/j8sM6C8AVcMJRLPFx6fSqZ3tflDrH2gGS0RGI+KdjeQHk3iBfD8lWXRV0W3Y+
         7Q82d4PL0DCjApbN0lnwVS6KuuAFeDzP770qBki+z6t+tOU5ZqmgyPblsyu14N+xiJqy
         6m5jD/350iDKmtYiRd4poJk0T2KlDlGC+0CBVp07LCoVENzFV7zlw+AYJUFWjLZO1BKP
         qyJvZKfEe3soWZ0KO3VQC/pD8wwWD2XLbEDeslN5bP70+KD7+C1FHAfLtxcp1LnrZEh3
         G5NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425613; x=1798030413;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fypJul9W3nx++8+8GEBFwqfEzOTd7naGHkrITsq44fI=;
        b=GT1uPGQQyV7H19URoV832omOrXS2KElBP56gDkXxgjkLroEuwnIaSJhFVtKbeKSkmL
         wPQp9gXdr8P6tLMHi3UcMKngdc8eUV/72SVOueoHA0gifhViGIbq7O+XuCGwEY8IqIPt
         s2oQkftXYq1GxmpjpZ3LSMNBKRhqPH5pnSZ4XFzMTBbmCCcgznq1Ch3mcd20nAntWRw/
         lzv9NAKA+bA+wnd/j3yrqJ9y7XJlCM70iEPBndL8N5xApMCMA8yozHX/sGoC2wX8Z6JZ
         DjRSiXftDSC64D5ADRMTl1GlZz2VKOyOPmOHaeEnVQpTQPURnvFnJbXH5hrASNog2nUP
         K/mQ==
X-Forwarded-Encrypted: i=1; AL+hErGtzwwArjTkmOhgTkYMLkQIvasS4RrRw+9E8bPKgbgDdfsjd5nt9YoINJeO0K0IPRW06G+VD03lP5lb4vPV@vger.kernel.org
X-Gm-Message-State: AB4q+uEP23K1ASwd8MwHzBHVGn3Yf94cWzLLTScsGQ7xcmk7sZdPnPdW
	rXKnynf0alnU2UM7ukQ6BTmQzs/zF85vx/8mbT33VhjGCP0vlZbCAwWhgxd5zKh+8LI=
X-Gm-Gg: AZFdTZdCgweKyaMgJIkbT3M0ROKmfsRve7kzcEPXeD17R90dO5Tg+LLH35+k8tnyhTx
	yFfwbMcTfrKIoqb3H+Y19KyNSUbRo+3mKmPYJdPmxrwGRVj2obMRm7elsxB+OXG/Mh3IWdOZVRX
	XvNI7IE+NEcS3fOGqX5XySN/nxYMKVhlKW+U2eZeemQ2rkqOiHYfiTDHrED9uevOEsO8vkXu95+
	qoDbBrBFD35KChJxjVzi1yXMIj6NDX8nQkTC/Z5JsrzLv/wMi1ThgZ/twvY2tDiCtATOfYY8X8u
	x6D0G3ow70QXH4Aeeh9JImjdSissLXPnEOmzb44Tgb92/32k1N8AI0xDvNBanKg6Ta8cO6D6xZH
	aU53dLCXqkTmVWAFbH9SuGtK+USTkMsQ3ye8tqWUPteXgRAKy38YT5b5YQv6fOPA0GZtuAtGTwg
	3Di+Gz9lwIyWhtyVpXuxqPW5Mbn7e2UqnllOC2l8FxJGBmmc57/Ptxg5XJd1VTI5gtLMvjoGGgK
	O6AjNVkd3GDjQeKJqx61Kxob91NJgOvh3CaJ/8Oqj1Xc5X8/esaw6qoOIMv9cxVjj20tGAzNmvu
	5a0f2z6oI6tPeXHl7ze+JZn1+hoJ5iCJjgzjRfVFdeftgamRUGmCY392nDA5HQ==
X-Received: by 2002:a5d:5e08:0:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4ea7a97c8camr4512665f8f.1.1797425612680;
        Wed, 16 Dec 2026 04:53:32 -0800 (PST)
Received: from [192.168.0.167] ([109.76.4.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm5674924f8f.22.2026.12.16.04.53.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:53:31 -0800 (PST)
Message-ID: <cf95ba46-20fc-40c2-bb0d-db7a2b5ad849@linaro.org>
Date: Wed, 16 Dec 2026 12:53:31 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Do not use legacy CSIPHY mode without
 hw_ops
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 08:47, Wenmeng Liu wrote:
> When no endpoint is found, e.g. when only the TPG is used,
> camss_detect_legacy_phy() selects the legacy CSIPHY mode whenever
> CSIPHY resources are provided. On platforms whose CSIPHY resources
> have no legacy hw_ops, msm_csiphy_subdev_init_legacy() then
> dereferences the NULL hw_ops.
> 
> Only allow the legacy mode when the CSIPHY resources provide hw_ops.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/camss/camss.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index 189f4bada15a0c0ae49ce2b39b10268369e1c824..e767be52d5057dcb66684586439d6faddaa72fa0 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -5369,8 +5369,9 @@ static void camss_detect_legacy_phy(struct camss *camss)
>   	struct device_node *remote;
>   	struct device_node *ep;
>   
> -	/* Legacy CSIPHY description implies the provided CSIPHY resources */
> -	camss->legacy_phy = !!camss->res->csiphy_res;
> +	/* Legacy CSIPHY mode needs CSIPHY resources with hw_ops */
> +	camss->legacy_phy = camss->res->csiphy_res &&
> +			    camss->res->csiphy_res[0].csiphy.hw_ops;
>   	if (!camss->legacy_phy)
>   		goto done;
>   
> 
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-tpg-fix-b1869aaafb25
> 
> Best regards,

I'll add the appropriate Fixes:

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
