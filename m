Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346074;
	b=H/6fh9ItrZuqD8EFcybrVyKgamymn62GTVp8RWIMQ4jDGLjWGZ5KzFSPu7JzdaQ+MZYF
	 5NKHRrUN+jjSroFVPjxHAPmamrFTLODHP4JV6p8cwHk40SaEaDtC4Xe2ltCPUPYUBXs9I
	 VDe8lFApDmLrN4lak5rUg7l1aeoL5Lw087UrtY17pYnPQ4yGQxggxMjTYh4eKkpbagcDv
	 dLPJI69ua5yZQdZubSMKkmxcY1d4gCRI0OluMBqv/2jO8/FEfqqfB/6AdAA5tvCub8gDb
	 E6cObq9PNgsICk0/y01oXKjhrrso8tC4EsFvOpM9+vmreeW0eMAbpQPHLaVdoKmcwVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
	b=JqX+Cbf2cp+pnk5c6lsRmXB34B7kNP6iIGsUsyHaUsGm4vbwQw8KVyCn/YKZgV4K9BLg
	 BKbDYRiPDHdPub9xEJNU5B5zbVKHm2KTBfJD2byC1zRjqCjkYcOMf5K1DGdQ6px3NWUSQ
	 unLouwmHl2uvdu3N1ibzmVUWrd8gfvrG9ZkD+M5zoO1Nr38/rNXG+00jC+OJUyaGujwIf
	 ZZDaUktJW5KwJ7V/qKf6sO79thZTsd0eXjXq+84BC2d2SYTbnCcbZVlw4jA/W9wSBbpJ4
	 Lhr63TryD2LnrTIL6iMD4epLVEM5v7mDWuuy8Zlt3+F6O8Pl/1fr0hesr8hBeEEqRPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2avsysA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1751606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1751606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2avsysA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so659092f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797346072; x=1797950872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
        b=o2avsysACzSlsQzYR0APupj3SaH4CdznFdv0SgzAwhsbq89UJsAdoLZ+VHm+W3KjFd
         mempJ1gACwHGeyNev6O6pyaQ+K5N+2uv9ZR+G2I6p81YHgqJVpcgsdIp4atnrGADjadP
         vSkNb//NVFjPAf0yXcTpHNlPLjffNRU6ReyUDlMMxr5pW9jxjesfu+npyV6hXLAXQJWP
         vi6KtFp3yZtFCYrHqKsSPVsJHDIv9AtmIa6JC8wEQAIR7BmvgyoyKJX6Bvm1v/N4Xad0
         twALwEBbO1xBRpql48emVPsTGGNBwdlJAEM3R3tTMdSi612JI9wGrGKOFimUfhaZPhPX
         3cjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346072; x=1797950872;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
        b=NbXXfA9YbksbJ2QB+tf5kS8hTz30Vhgtmh1mAQ65IKfa8vHFxZHDh8UaUDr1q80vCo
         LaZbQJVHKJZwmLWF8ygBuqSDW+0HfOkto45TAKRdXJZxkefvWcotLQP227gtmq/KrLUS
         Rx6VJUtRVyvFihx52N/uArx3NzLUe71a0k1qSJs+l3s0ZwMiEEYTRDBur9BXdY0nnE4N
         1Fxd0mgABrK3nRevcJT2KpRIEsIAu8YT+2us2OnJCwRJGltDU8Nb7bvXIHvTSvWwoX7h
         zW/bqb+0YjmCCuIfadpehHEmyu0vxXepzDjcuvHpfN8R+wYmYARozQq/bGtGayaIR2WK
         RPnA==
X-Forwarded-Encrypted: i=1; AL+hErF45ex6mGxagmxVMEN2TMjGs3Gc2920kYiPJk7kSeOPmBJmeHC4+CT08fA3/wUeWN0a49gFvV58hnh/ZEWP@vger.kernel.org
X-Gm-Message-State: AB4q+uExXe1IkUQtL611rsFFzkjgTixfi6eALlMBq/TwdbW+WkY5wM81
	CMOiUDOg+ZKj7c0Rj1NqVWZy39DM5j5L6XTUnvoR6BqbqE1LxclYVcPEfSZANFQXdF8=
X-Gm-Gg: AZFdTZf/1I5p8+w754NolWLoVerj1ZP8uiQoaEumHGRkvJ99snRE+aqooWldhAFp4Lm
	wznejDyiI9VetDQNq3FQxWNhsxccrOs/uB/V49yEmpa4+6gmHPL88A6uCeEdVFaQBbpIHKKG1hx
	Whr+IeXXX1iZh+wXaERS3N12qyprQ8V1TM+GiApUDuxvr6f5sABMswzlLo7U4Oxlvcaj6UTdOTW
	O7Ur8Xwaa+F6gRcy4SyP0mKB4NfkcSx+eAPaT3QAKvRoC0XJz59DfXiEtiAYlMQSFyijtXbpnB5
	/7OUFMx+7+aLVHGH7oJAlEED/WOmfKOdmABPH/lb4ZxlhNh1rp3fXUeI1/OXx/jhz8QmzLOOoN7
	ZAVIG9sIPOZIGjzRLX7naCk72vLUMZ0OUTkSL8FGDFAYm5QcD8SO2MMaDGfUvcoJRnrYWHkw6l7
	L+G4wwsrphfQO9oxLZmdeuZ5XdJpyZyPr0ZwCNMFPTdmp4ktEd5qnYxp3JKOs6/yeS/1utZ1rfI
	GBYKhCKume60vAPhSRHmPyGWI+HO1TdrhEOMbkDdV8k3iDN66dyySnNkzlnkTHw83O4Wv05LPMz
	UtRmqjLPCGtnL5UG7xpTh3nz8g40yXqksaMt0ym0xiEMvb4ErBNCqcgE9bXGMEAW
X-Received: by 2002:a05:6000:4545:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4e9256e9c35mr3339537f8f.36.1797346071933;
        Tue, 15 Dec 2026 06:47:51 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29526esm3929730f8f.47.2026.12.15.06.47.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:47:51 -0800 (PST)
Message-ID: <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
Date: Tue, 15 Dec 2026 14:47:50 +0000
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
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> When icc_set_bw() fails in camss_runtime_resume(), bandwidth votes on
> earlier paths stay active. Runtime PM leaves the device suspended and
> skips camss_runtime_suspend(), so nothing clears them.
> 
> Clear the earlier interconnect paths in reverse order before removing
> the CPU latency QoS request and returning the error.
> 
> Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration support")

That's not the correct fixes tag.

> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/camss/camss.c | 14 ++++++++++----
>   1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index 189f4bada..f0125792e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6528,13 +6528,19 @@ static int __maybe_unused camss_runtime_resume(struct device *dev)
>   		ret = icc_set_bw(camss->icc_path[i],
>   				 icc_res[i].icc_bw_tbl.avg,
>   				 icc_res[i].icc_bw_tbl.peak);
> -		if (ret) {
> -			cpu_latency_qos_remove_request(&camss->cpu_latency);
> -			return ret;
> -		}
> +		if (ret)
> +			goto err_icc_set_bw;
>   	}
>   
>   	return 0;
> +
> +err_icc_set_bw:
> +	while (i--)
> +		icc_set_bw(camss->icc_path[i], 0, 0);
> +
> +	cpu_latency_qos_remove_request(&camss->cpu_latency);
> +
> +	return ret;
>   }
>   
>   static const struct dev_pm_ops camss_pm_ops = {
> 

Once remediated.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
