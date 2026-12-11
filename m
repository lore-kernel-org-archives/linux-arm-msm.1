Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947996;
	b=aguxTn+MY883NyPN6jaaeiDaw+kSBb5MrSRnDfLu6zFb+s1quNTL0Fzazq8GFK+D2R+Y
	 ZWa1Ax8FsiKSBytWhYUrqPhg+yrNPEw0otpRx2RtLH3pyZPFzMpGvnNr850+xYNbAMI4b
	 Nvf6jLm79+QNsXEUe7aAIc518TsCfdHlKj6/lO6rM6K0yxDm0d3Xz32MhTLAx4n/+ZSUC
	 U0RXdS9uETftMRH5sEn/KnCWfTZMGtiNRTpkhVsfddxQI3SlyM/iDTR1956/qeEEUd7UL
	 QvKFkp44DOdeXn1C7Y9cotXrFF4vfxJ1+qkDVbHEXgf/7Y1whl0SyDK4YXApj2yDDjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
	b=RR85WQD4gmV8eehvXSirbDoc2lSdOwkQXb006CDcRpOzxbw27sAjkDrnC0v0h8t+Ysti
	 ALJYgz5vMIgHppD/GUYTX4ibosZlT4WhF50f7LC4SG/caj8FjQecPqkasHRLinWIPaEL5
	 vCbm0BS++USa5zlcbUFN59VJNpCpdt3Cu3NTWxPYq6eogjrHHMWpVg4qJ4pBRrIzq08nY
	 hsm2jP5zWUc01zDRjA6e6mi/s/jMqeuMy1xKwthqMWOGV3VEJcOTc6mj7LxA2zHvGJIJ7
	 8OLqDQ4A/aqd+S4DSEnajFA97Q03Rsf0l3YcaaymuQHkl3S+GDzgO8BRB2KtMveWrrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF73B606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF73B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so4217085e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796947994; x=1797552794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=rDEk2NxOvPqVtfUYhrWG3QmXtEkUtSVupaNjA7kMk6kTta8cfyCYzT6uN9awXo4R2x
         G1Q37Qo+3G//DriCrXUTUjoIzIohY8S9dZtJgXKjU5R/AYCm8ETfgIYQZCUyaDPKqPCC
         Cxlx+o9kG7FKNb2lk7ZJkW2WVj/jW8cMij0FDwYBXU+0F53hNx565DXCgs+mXiWJb4w5
         ZiclbMTzdfpYseDai784Uw9BgXOaMZIvwt+o46bKHBN14ny1gZUaRzkKR0rDKc9b+lMU
         /FqGo7qkTT4O943CJBIiFW+iZKn//hMXTVAEQ9e+BjoVXS5iTJ2hC/K9oBTT5CXCCtmo
         YQvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947994; x=1797552794;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=EQtPT3/T5Obt7f8YBtp8nj7FjRpAHWNnQVWMrJKTvdraj6r4PSVZjR0z5w20Wng9/8
         lE6uKeZguE04ve2Pvx4xw+Rt5/uoDx3jXWGwcRBiCdpRJ04xyKuU/qA47ANZluqEg8JJ
         FgdVvQd5H6UfsR7VhIHpBRltA51Dy1dm12ZBLhzY6KIt65VGYOCNM9bc5kUFvbJoq6UF
         3tQE7sZ/XY5DcqU/N+5kKPosvf/WzW1EUSr01eQviw3XrOfezqg8My+tZ7YRwgTLgDiM
         yPydsBe/oynKKF2l5k/n4JUJCMD7VBaYlV+oO5wFzt2yG72XYErtVp7LsmCiKCKrfBjn
         4BQQ==
X-Forwarded-Encrypted: i=1; AL+hErEevDE9C3N5KWmW7bSNY/xKHItIVhdxCvmFTA7QIfnXQl/6dpmTtnY5GrTxs9p0Q3n8D5nr6hyYI3I7C7Gg@vger.kernel.org
X-Gm-Message-State: APuU4Z+rY7YYKVLQxweGTSgudlp9NioPr7cmLcctxaIbJhwwYFQOhdUS
	7Odmk7Wc5fNM5uBhbe+Gr3sZ5p0JGRWg93AZZQQCcCw+kED2N9VAAallPLQwwK+0VWM=
X-Gm-Gg: AZFdTZf9nkJlGmQBvaCr3c4FamKXKtYMyK/lFOUaksMcruJ36VX3FPfMCbY1r6EoS47
	UWIfkwsq0D9S18NpbVB+56T4xm4HILcVNAneluvQGT251Ku9Dh0YaWrv/ZVODS+6uIrYNgfHqYJ
	seBrBypd0z4zssXKLyyysNFghO0QPhRPV/835gauI03b/rAD6fbgeOp0Eiu7gY5lWt9fnnXd2D4
	Ndw5Dy8/eILhlnIq4SCjh83lb4BOQHTM8BnLWJxPBlyYOUiKTyTa0tpTRRSQyuVBjZ3imKQg8HL
	5yHX5s7QsB+NCK7rI4ErQk4CNj3CilLNGZubK47k+lRDQD5fg19Qk4AU1SjtyGnUYPLq6o7pvF5
	gnKhW6DfPIuDYzaEREbAh2DB5j/5C/IF4JZX8bsg8liVwcwEILnnAG4+PFIKHzPCPCbtSdALxCo
	xKHaJGewhCw1JM+YohqMDW4VkhOtLTiVcG4pM8W9GQzyLqhAHEtZ9H9hiWv3VhA2s/Bq11PjX7y
	yfS0ShSAQu8k2XNqd6VmlyFNEzXbWpZFgapsYzCwUy/7R9x0XHbjcs7lnMiNOaDIshElcjqBq+8
	n6pdOHeUOTiikGeiLTCouLtAo97uh6k/B9QGuWsx
X-Received: by 2002:a05:600c:4f15:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bc279f9bf9mr16466205e9.8.1796947994170;
        Thu, 10 Dec 2026 16:13:14 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm5585895e9.14.2026.12.10.16.13.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:13:13 -0800 (PST)
Message-ID: <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
Date: Fri, 11 Dec 2026 00:13:12 +0000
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> If the firmware does not report ready in time, core init returns an
> error but leaves the core powered, with the firmware loaded and the
> queues allocated, and the state set to error. The next open only resets
> the state, and the one after that repeats the whole initialisation on
> top of the old one. The queue DMA buffers are leaked, clocks and power
> domains are enabled twice, and the firmware is loaded again while it is
> still running.
> 
> Deinitialise the core when the wait fails, so that the next open starts
> from a clean state.
> 
> Cc: stable@vger.kernel.org
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..e9b2c11f255ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
>   
>   	mutex_unlock(&core->lock);
>   
> -	return iris_wait_for_system_response(core);
> +	ret = iris_wait_for_system_response(core);
> +	if (ret)
> +		iris_core_deinit(core);
> +
> +	return ret;
>   
>   error_unload_fw:
>   	iris_fw_unload(core);
> 

The git log doesn't scan for me, in particular looking at the deinit() 
function, this will unload the firmware no ?

void iris_core_deinit(struct iris_core *core)
{
         int ret;

         ret = pm_runtime_resume_and_get(core->dev);

         mutex_lock(&core->lock);
         if (core->state != IRIS_CORE_DEINIT) {
                 iris_fw_unload(core);

                 if (!ret)
                         iris_vpu_power_off(core);

                 iris_hfi_queues_deinit(core);
                 core->state = IRIS_CORE_DEINIT;
         }
         mutex_unlock(&core->lock);

         if (!ret)
                 pm_runtime_put_sync(core->dev);
}

BTW it looks extremely dodgy to unlock the mutex resume and get lock the 
mutex and then deinit.

---
bod
