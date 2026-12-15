Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349870;
	b=Zl3MjLmjbdQu/ey6K6CbHq3eveIt+zNMN7WFcYs3QOfO3ZpFYIVuQjsSbwECRGQEFt1h
	 6c30yfNPGdul6a0nlBQx5+USelV6IAV9XD4eyI/xxN6XxeQvY9CPmbGrv9Zwb2UJUSS1l
	 4hvyQb7BZgmChIy1an8N9xrBYXbYudgn0zdWig9q8hZsEssCEGCA+HCPR+O9+h78eKYL7
	 wPeFsA0pvAPZZUEiaDai+O550RR6ncotMSUWzCAeuD0Jtk4jw4QzLVjCmGud/sIylqoUk
	 UaiGr8QzdotQucO2P04WHyFJur4sGZGQ6vaV+iRRlvN0cb0vR77R46pySR+NKVQ2pJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hRiiN9ZD3OMXPzWzrB2XytROJX3OGsh+DAaOQVnJlOk=;
	b=MBaa38umoNbWEvLJDj7wq81V0bCgTizrd/oC+jPugULFtOXpZwEfwXs/6iHuTIxU72Qd
	 9WMfItAHi6nvaUt4Q9d1lQ8zVKmh0N9/x7YEunA5yQ1FlpIxgUKfxQmvqD9LaYbQJ2YD1
	 mPRF6GR0Xe0/bvcl7VmIhXGZfLE9nSG6bMK/4IGRY4m/sfvyNL3BKluSK8UfGonfeateQ
	 +pPZYl6sfzaBthIQwFuN4I52gYPeEt7doanP/6woImpl11IRtuNHepxRwLxlheHl9Y6wL
	 MvPT0K06vXwE94Ac3vqDk/pWG+Jav9w3yVEEld8M8QoIkRacfh8WuhrrFfYdMsE3Kug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tECl3TIv;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB8A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tECl3TIv
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so604895f8f.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349869; x=1797954669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hRiiN9ZD3OMXPzWzrB2XytROJX3OGsh+DAaOQVnJlOk=;
        b=tECl3TIv/yD8JsNhbHOkdd8LjyLHCrrKm7oRMGLPMAoxAldUxL+OyeiCTsCucX+wH4
         k70gops0QvA9+OckfgesWAv8aNfUe5VL4qK3mJLJV28fsp6PPk+mKSLkXLNyDeCAjjwD
         A+m9wDSbqZzBTfNTxu3M77KuqO2I7T+LJNEItCkkSRf45cplQa0/X9dk4laKOSX01LuK
         ieyz0p1oms/HcKE5KdM1Yb9FV+M7NwFdByIg5Ck8azJ8w69ygvptsK65x9b4WodPVtFd
         nhYDs2a8oFvL8/lIzEki5W3TknpgF6bk90dycHQoDjdUe95Crs+6afCd3HmdroIhIt09
         /eJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349869; x=1797954669;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRiiN9ZD3OMXPzWzrB2XytROJX3OGsh+DAaOQVnJlOk=;
        b=xClO2By2OctSsa/OmlDooLpBuLxdWQa1OIZqC6pt7oRyPU60L+IHxooZldzNeBVKen
         qDiGwC6CyIzyk3+yYr/HM5aFDOKbGBudmFA+HfwfLYC897LcQoKNk2Dq4OE2N9uKOQGL
         oq29fITU9e1RX/gNXdRst6PsU8qEaLxo/7o5iMZO/bWWszUccu9yLAZYqhklpalO+Jrr
         H4RNTNWwdJBYVSsAlU0X/Rexw9UX9/mSv2B8TaHfkSiRyJhSNr4X8NndGfS36Fp4ImMl
         VngskOt9geMxPOkh19XogZcYP68wjl3Cn/O5w9U9qfRHub99EFHK3/RWUSilUegebRZL
         FF8g==
X-Forwarded-Encrypted: i=1; AL+hErE55JC+/T+uqIGWdjWu/z+fBBJyFJB1RV7cZgkJy5OH5I5KE0F4Y4PnNxuqjOHI8n+27UPZbUhgCxBYpA3h@vger.kernel.org
X-Gm-Message-State: AB4q+uFffk6XWFfZ+C+tfulVESvFqR4cQMZQ4EWu4oI9FWAL3fAcAh3Z
	MDnTH3nHochQPQf5xNpHmg1W9noQ+p64JxTDyHB9jzY/d3e05ZqpGsvTAr2bN7UnnWo=
X-Gm-Gg: AZFdTZcfH0EZsGsGD8L0+zUL70fhcpS8cP7RMSVFwMhIkJ/lG07P/Nm1NfRJuOnZCRD
	tdkRn/ga39yymzrH9D1iQBDUwsr0i0O4NxIGkCQ4KttWJDbZnvmK2U2g7Ikig/KHvYmxJTJY0YY
	7aWGEtUDGLe3bxoNh27A0kgIboWKB3Zi2UCWsw+lV8MUjajnXdFMQaplGmmEza2nnx5+swOU/9v
	F18Bi8W31TlnD06X5zlhPBWRiMBC8KMAm4z7RdxdmeBGQmOULAnZb7Lc6H/cG8DWAMKHWICnjB7
	hT6z+OABMr545AIooH1FHvLqdyFGiTCQN3d7ymhZA1rs0HD7Iy6aEautL0vVtuvzML9P1s1MR0W
	7SisUCZg42HxxNde2Z3JHtyFWPVLvoHIquU1aDm/EFW0mmSeAr8nIDeG3jxiKB1JlbVIc8fK5bf
	zInOzkeDT2eLi5PrvWJQcXOhlGuUZunh/cHy9tEhMACvBv3nyi8eHYx5MAadATv8MNQVdW2F61d
	rBS/1xrxubFYF7hGTJ0NlTSBCNZR8qSQXQbhMKyHDssqJRkV8IcIOaKGN8wVjZwchqYKc693lOa
	+qkMKJc0EqPHcxGgxp5vT9ezpG4P7xtm+2IvRXn+ETy9CwNYpw==
X-Received: by 2002:a05:6000:25c3:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4e55b358fd7mr16256626f8f.34.1797349868191;
        Tue, 15 Dec 2026 07:51:08 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6ccesm4531068f8f.38.2026.12.15.07.51.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:51:07 -0800 (PST)
Message-ID: <63c69b15-e373-492e-9b16-3d43982b229a@linaro.org>
Date: Tue, 15 Dec 2026 15:51:06 +0000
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
Subject: Re: [PATCH v3 1/4] usb: typec: qcom-pmic-typec: keep the sink
 attached across a Hard Reset
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
 <9c52174b169215a8db0b2fd4ac822e543b808814.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <9c52174b169215a8db0b2fd4ac822e543b808814.1797346316.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 15:09, Vladislav Poplavskiy wrote:
> A source answers a Hard Reset by taking VBUS down to vSafe0V and back
> while staying attached. The Type-C block leaves the attached sink state

"leaves the attached sink state" is vague - also which Type-C block, 
this piece of code here ? In which case say qcom_pmic_typec_port leaves 
the attached sink state "active ?" "as it is ?"

Reading this sentence I don't know if the commit log is referring to the 
driver or the the TCPM subsystem or something in the TCPM subsystem 
representing the type-c port ? type-c block ?

> when VBUS goes away, so TCPM sees CC open in SNK_HARD_RESET_WAIT_VBUS,
> moves to SNK_UNATTACHED and starts over with a cleared Hard Reset
> counter. With a source that ignores the sink's messages after the reset
> this never ends: VBUS cycles every 1.5 seconds.
> 
> Set EXIT_SNK_BASED_ON_CC, so the block leaves the sink state on a CC
> detach only. The downstream driver sets it for the duration of a Hard
> Reset. TCPM tracks VBUS itself through the vbus-change interrupt and
> already handles VBUS loss in the other sink states, and an unplug still
> opens CC first.

This is a total LLMism - please give a clear description. I've had to 
read this over a few times to make sense of it i.e. read the code and 
then go back to the commit log to try to figure out what the commit log 
was saying, which is the inversion of what a commit log is supposed to 
do i.e. provide a driveby context which helps a poor dumb reviewer, review.

> Seen on a Xiaomi Pad 6 (PM8150B) with an Apple 30W USB-C adapter, once
> Hard Reset is actually sent as such.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7..97eb45259 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -670,8 +670,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
>   	if (ret)
>   		goto done;
>   
> -	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
> -	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
> +	/*
> +	 * Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms.
> +	 * Leave the attached sink state on CC detach only: a source drops
> +	 * VBUS to vSafe0V during a Hard Reset without detaching, and TCPM
> +	 * tracks VBUS through the vbus-change interrupt.
> +	 */

OK please don't let the LLM write this for you.

State a thing, state another thing, state another thing, then state 
another thing. A bunch of concatonated statements which are probably 
true but add more noise than signal.

"EXIT_SNK_BASED_ON_CC to flag xyz"

> +	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC |
> +	       EXIT_SNK_BASED_ON_CC;
>   	ret = regmap_update_bits(pmic_typec_port->regmap,
>   				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
>   				 mask, mask);

---
bod
