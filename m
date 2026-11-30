Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043481;
	b=J3NzSOkOdh0B6z3Lrhfo4bp0BxiR4+3IHsDW2BjlFaRTJo2R9sKXrhCSAN3+0aIQbwto
	 deb5zUe9PaAEBSRYtjTqupBso2zMnKZS93TFdLPMVrYDJVD7GmJhSsaT+3BSzTBKttWOb
	 2LJfL+rREs85oqvBYVukeKz1Xi/f+c0ut7M5O/BwocbpqxXwxe0hherNZPtqLtv9KaEVI
	 dThgXSEXedIYEcIzhj/blWzZgnWR7mn6MbFu+ujzP6XXRjbs/bqmiTEe3B/DPiPP6UGJ7
	 O0/dVXozqr7ZOuUXrQqZVUx2+SERUYQRzrEDjZmYposWIq+RD1Cu4/1VUyVZmeDOo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rqob6+KgtfXwzlePLtlpSPsmJrsggF0mcIs7xw3L/64=;
	b=ByNR2xtL5g5iEqr0MiRfgNzHkvjNbsGHTVXncD7SQGkSYQaD0zN4SJlfkoUxG/8G4YdE
	 Ff+dlBe2P1JJg74KScr2oVRB2uiluSSy4Rx8p6YXsjBz3+jfG0aNdLrv5wCRbdbm7II6F
	 MDWm1e05XEXZJjSx2Orlkc95gIXpshWinlK+WBUuusJuWUp2hfBj8Wp+KVs5fUNdbklvo
	 XpZqcyFW9V3LxUuR5du8BTZlApnW6tjcr6Mv0Gt36ayLnlCQjfC5/Ac2c30HNrzK6+nQu
	 xNUmTYrFzNIOAObIhMff/seYPWwcF5HrIbuSNn7QapJ6XoIICJkGUo05DgDjshordqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="kz/X2QuF";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC00606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC00606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kz/X2QuF
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso96179135e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043479; x=1796648279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqob6+KgtfXwzlePLtlpSPsmJrsggF0mcIs7xw3L/64=;
        b=kz/X2QuFosNR9xo+2HG6rcHus1Ppp70eeeFCwFkMhApGHi6bWNOMdUgOLDkFxldygV
         G9LahwW3H5HhcmActGTdK8HHJIQ+wVx8SgfbOVLJwWDeHSu2rX9p8B7/ybAu8xkrb8+1
         5NCB0+Q9rPcpq+UK+wkxlOROtGMPizepEwBMEzTMYeMJcgpGTtlrgMm75smT+luKpcR3
         JeV+Jjgl2275n2jFQm+0z8KsUWmYFFviYN6vhyvhBGHM1LpHLbLGLonMZmZF4MiEJS+0
         MRR1aiMtp2ebcgKtIKiYaz1IYp68pcAEBsO4jpWWm/VcP4M2nPEompi/KwFez4bCC/RR
         yR+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043479; x=1796648279;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqob6+KgtfXwzlePLtlpSPsmJrsggF0mcIs7xw3L/64=;
        b=wuXwkUxut4ac0/6VigRXagF/Hja9nuFjtV8W3Fsgr5PakZkVicbhi3VsSlfYo6QpwO
         GnpKpNUov28YWVGZEqZUlFkSfOnJHoA8yRngoMCzHC3lhcU29yNiMTGQYijCS9F6WRhC
         /o0T+NJPDN46pB/o6Hlr67Clu1nXxR4p0hpbbYVIjUb9+6CCvadqUODw+FX6fkk+zoli
         6D/EiAQgOH/eoo/aHsf2wxzqbo0qWhDhag9jT+9NVs5tAfv05jy95SYFpImDUg03gG1m
         l5Tzc21W8iL1Jz0gMZhB24fWasVc1U5ksA5TJQBIF3bKktvcNFuVRGT2PVWNzPHsvgsQ
         gWAg==
X-Gm-Message-State: APuU4Z+Rj534oa0AoZIGxYrZy6e44etXwZFx/ZUfZvh6ddBtmYJOYO7Q
	ltIof5fBQ9te55opAtyGC1svmLEu1tdTOxWsFPDg0KAguBtnGz+wdd/lRa3pMZtENkc=
X-Gm-Gg: AZFdTZdhuAjQmzf76ffYDpvIHbh1ip8R06og0J+FdFtC5N4ijlfYKWgswZlD9QbpAGm
	1MBXqo4Kuowcvha7p4y+fbN8wTh7drc9HMN0zYpo5fdhXZoR84lTzFAQCtsobURWi51vqg0snqR
	HolMq60q/Mj2/Ub93k4Y37ngobpgsFBHq6WoxItPvqqcCAUTWqwyOCOBvPXgXUl70mS6EOjJZe1
	XPnvra9KalMMw1Cj4eKZNPNelBwr+EkhjoN2hdxql67Tbx5JhSn7n19079sbMKR4JbbMo6r7YsP
	1cFCqaj+40l7Qxfs49Lgq6JqQGRpWS3OQPKN0qrUW1mqS5yw90vWS+Er9DS7gxG47FHTUP4tw7u
	ovw0D3IbYyHsP8N25xS9IyvpEoI8yqUCdik/4L61kjILWYOEwy1OWDcJvgQV7rYBVppwwxs2/Pt
	TQWQ+v9z36GYQo3xhB5WqUfeQeOY0VD6NftHyMK/cw9CHJ/bB7mhVLVta7YBX/voDmW8BOtYjv8
	GF5U516PTykNiCqJSK/SXheawdU/vsbP7jn9QSnn3qsBq0Gpe5/3yYxE4y3Oq1/eQVpRDxPaiYv
	QvYiFy4WcWAsuG11MGND+AuZplcXnrIRBVe2kjrXVH3Lv4As7VjObJoSrS4AgYw=
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr766716155e9.9.1796043479048;
        Mon, 30 Nov 2026 04:57:59 -0800 (PST)
Received: from [192.168.0.167] ([109.78.87.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm633536115e9.0.2026.11.30.04.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:57:58 -0800 (PST)
Message-ID: <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
Date: Mon, 30 Nov 2026 12:57:57 +0000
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
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: detach the port on
 probe
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Guenter Roeck <linux@roeck-us.net>,
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 25/11/2026 11:04, Neil Armstrong wrote:
> The Type-C block may have been left attached by the bootloader, force a
> detach longer than tPDDebounce so the partner and TCPM start from a known
> state.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index f125ac722e8b..a33903fedfb7 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -803,6 +803,17 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
>   	tcpm->port_stop = qcom_pmic_typec_port_stop;
>   	tcpm->port_disable = qcom_pmic_typec_port_disable;
>   
> +	/*
> +	 * The Type-C block may have been left attached by the bootloader,
> +	 * force a detach longer than tPDDebounce so the partner and TCPM
> +	 * start from a known state.
> +	 */
> +	regmap_write(pmic_typec_port->regmap,
> +		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
> +		     TYPEC_DISABLE_CMD);
> +
> +	msleep(200);
> +
>   	return 0;
>   }
>   
> 

+Fixes:

Then

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
