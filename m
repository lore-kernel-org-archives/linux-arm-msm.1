Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043446;
	b=yzRk9ntN7MNevDe74weCeZlxJ71PbCa/b92A1jtjGj+OMEughI9yOx1+k3TuT3ZwOtv/
	 EgMFp5PP6OmLdxKe/TauDZzEaN08IStO8PF06Imb+3KfSILU7TfXOKNkqxHRc1V/DkQqH
	 e62FwGOlGH1OZ7kl4diiDGVeRyJVrv+zB46nYjP6Vy/NJYNpXQ8mxlhCHEPmssqp6+jv5
	 K20y0M7GIdto+6VfRIefi5pB6xyp6f2YTawwjNUQ5HDsnKwjmjP/yUeXHJnfBgVovW4/1
	 T3WL00XrDgPxzE6uS5kcHcH5XOpBRpaf9G9sLz1nCsehgsHfNlyyHrIYoHHUZS03EKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=G7O6qz2B+GPtKeJziEzA3evA8ibVS0yU2nMdJysIQb4=;
	b=RZotDm1BLKQPW5s4vF5+XCwUYkDZ9q8Y6oc2pROpZEQ9o7R0+00UKf4txhUk9IPxpQOj
	 /dlA4vzryhJXwDipAS1kwKTXG902X9jXhbUDCBA1rJoK6RRlsxWjwsiRDHjFYJHPB9L9g
	 z9LMIPmY1QC2QCH/GRpdZ6gPacoHswfP0pyo2SbMVcbe9zM4xwrS9bwyansW+oV0EG7dA
	 eeJgDhWXQSU9+DHw5cgDRqcquDYEaW7+e0ZCfqcP5lJKm4xETeqvEaYyOo0x/QOdI6a2U
	 ubDNqEe223BFvArSzPOITcOY9wgTm3wQxrkxy/fblm6SpHRp7TIrCIL/Y7t+O4GDIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UVO4tHgl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E94E606A68F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E94E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UVO4tHgl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so133034525e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043445; x=1796648245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7O6qz2B+GPtKeJziEzA3evA8ibVS0yU2nMdJysIQb4=;
        b=UVO4tHglkJYFzzBIVyQY6Y2v0uVW40TPar7SrLrVsVfqt5reRpcHWg6ubjLnAlhOo6
         daMXRel+oji164zQeZEwqkyYwJ7wdpE1/+Ht5+OduPQsoW8cDIzGZaBry64JZwhy9fTT
         wqJWeFmNW88JSWhUt/3UL+XRy+j6KA5d0uo14N4PAWcN7Pfikppk0nId5PgVxI38Qgqj
         lIr3Yu5+YoWsw0JsHxehegKv85/qHL401BCXQjNuk4tvHFL48fc2r9oZfKDh4pO4/LQE
         Y/C/MOK0TSPH1Qg3i+qacqTaDFUWS1F7yLZrcYDDIeQR1i/s3mQv2Wbcka3+uFw1Nz+F
         2toA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043445; x=1796648245;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7O6qz2B+GPtKeJziEzA3evA8ibVS0yU2nMdJysIQb4=;
        b=dAod6grqhWFBEv+/oQL+W2FXNyb7h5kJManSV1KLm1y/27z1cVupyBapstyQq6JxKW
         ktc6Vp4pdA9YGiFSmJuQd4SVChydPrSd7bcNFizJc6kRsrLIjW5aBmxEB9qxgk4MwC0h
         i0+kOYUFTokMhEAKdnB3tysw8BWVtqsbsxku5nbYWTo6joR2cEIV9O/cfXGkRTukJUuC
         qH0psvcYZ1aq+B+dHD4G8STnkPyJJxsk3TA3RZsTUyLkuQHO8YdwyzuNvHcKCDluRtv8
         8uGYuwZDd3qeEDwPvCOELxzMUj/5jvUwS5fSPGv1VFqgMfyQC12ygsqwerRDgiY60pm3
         fOXw==
X-Gm-Message-State: APuU4Z/V2a36LRx86nYI1b+FjkQAQNsBtmQF506zUFceOlfmzpUFbP4j
	AK9q1GbfK50cECA8ZgHCG01axQQAiBKLysvhuuClqf4ftgu1rNQyYgE8X40KGcr3qdg=
X-Gm-Gg: AZFdTZdkB35aZLMWCK2lx8nphGZcL6nveUTDtKvHaqkZ7dWs8NdHy8LJvUz+Xupu/Jc
	NOHwkYhLFSAbnk5A5tTgjSBmj4oaMNi4K40y9mfyYMY7Qf9wfyZcAcwBVDyh85GhnA8ySv3Yv9e
	8QAqBGBZirxUl5j/mlwLfUwKbvDr9pu7ox7Ta61pFiRYSM8DyLqBKrfJYjCnnXeAGWi4Zr4MKsu
	rJhZk4IKUJiDjQc1CduZhe29Yxle3rp5l6KoNV2ZbkPFC7RRfWQTypiOpXEQyPInf2B2Wtw7TpP
	t1WBndZuGjanlEnUgJ9uXYETEJ1PypKaSlSgymvQmraNLKF/D2yQeVU4N+wOofMUsrqzYiQBlzN
	16X4jxJklBry3qeCHgMvIbr5b06vc7vWLD7O2GB/n/B07Je/hlvWIXnacHzOK6Qk/6eB+BA1YBw
	UEVEQXlXsbh0En1yejVBKA1s0HmAiypmurLncl5ZOzITeZpjIa4zAZTrIsYsEqFwpm37RInCPFo
	nMGLeki7r0a1krU2PSneCa68UJUUiKMjCOAT/sHu0+DQhq5IvWvsn60825KD2eOSYEd5+bxsVJj
	4nYGKgmH5l9ZJUbYQV1Ejr/3mvApsRm+S6X4DjHbJr0=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr714235495e9.15.1796043444653;
        Mon, 30 Nov 2026 04:57:24 -0800 (PST)
Received: from [192.168.0.167] ([109.78.87.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm921488755e9.10.2026.11.30.04.57.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:57:24 -0800 (PST)
Message-ID: <a2cc4fe3-ae83-4f77-8f28-e38a4ec66417@linaro.org>
Date: Mon, 30 Nov 2026 12:57:23 +0000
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
Subject: Re: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: switch to SNK_ONLY
 before DISABLE when disabling port
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Guenter Roeck <linux@roeck-us.net>,
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-3-6fede9a69f6f@linaro.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261125-topic-tcpm-qcom-fixes-v2-3-6fede9a69f6f@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 25/11/2026 11:04, Neil Armstrong wrote:
> Disabling it straight from DRP mode can trigger an over-voltage fault on
> the VBUS boost, so switch it first to sink only mode for 2ms, then present
> neither Rp nor Rd, so a connected partner detects a detach in a safe way.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index 710acdb9689b..f125ac722e8b 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -705,6 +705,16 @@ static void qcom_pmic_typec_port_disable(struct pmic_typec *tcpm)
>   {
>   	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
>   
> +	/*
> +	 * Disabling the Type-C block straight from DRP mode can trigger
> +	 * a VBUS boost over-voltage fault, so go through sink only mode first.
> +	 */
> +	regmap_write(pmic_typec_port->regmap,
> +		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
> +		     EN_SNK_ONLY);
> +
> +	usleep_range(2000, 3000);
> +
>   	/* Present neither Rp nor Rd, so a connected partner detects a detach */
>   	regmap_write(pmic_typec_port->regmap,
>   		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
> 

Needs a Fixes:

Then add

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
