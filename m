Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527075;
	b=ui8XifNIFpvr0pLElUctHs9xx5X3AdyfryV+yKNtVJ1gnx+TP1FTPRmRof+o4vB1yZz9
	 9XsG5lNCc2UI2EvEPTmPwqWSG3+vCSE3VxHhK+eF4c5mPXSuZ/I17qR3V17vP67jXCV3i
	 zYzk9HO8F9STpoGXmXVjrW2V+Rx8Sh9pBtkvd4xSq63hj2UiTOOmbzEgQsqjI0eaRcDQa
	 fe68wZRXP12kidDPCLoGM5DxAIMvcHLHyJoPuM8wRVO6EcbYuUZdPl5l1WKxvRmkZVL3a
	 QWRsgARVDZKhmqCNuJ+XueEjlEAgbg41oPutvduJGz+cCv16JB2f9mpxGAHrbRiuDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UVA3qwj7vSku6gpII+3YJl1Bs/AU3eWyz/7FjZFqcwM=;
	b=MFi0G8QMDA3llWhBIc4BlG6d0ve6Pf00rr/YBGpNH46Na9/peuYuqq84crd9E/xOwwT8
	 tlwHBYrdfGF8zQC9X35t3mZ4r8HHgOQY3/7LavCGvQM/AMwJoH2+is/4fjiSdnPEdSBUQ
	 wKzEoQPK4lO4lVY9oqJIeChL5vbaaagoAEiGqriL6yvcOJt2ICCfwXsnYRedYBB39mKle
	 68lv7+7+y4I7Th5ywza1a+N203lBn/SFI8/ZJh8d9q/obK04tuvh7kUSv0lalfKtXmepk
	 xMi0X+3jFEoTnV8cE6JEkQREH89dTstShhsnxYQsapabDQ3fn08vcrI8bQ6NzjiWfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sNXVSRnI;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4DE606A843
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4DE606A843
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sNXVSRnI
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e09aa5264so639307f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797527073; x=1798131873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UVA3qwj7vSku6gpII+3YJl1Bs/AU3eWyz/7FjZFqcwM=;
        b=sNXVSRnIM7DjYnwadnYNlyPbVH3fXk5mzPjMwM8Is+OCuZLTue5QjS52y+CKlzAOei
         Dd5ko4mQDGpXCjybW8FRiO0t7P/yWxjOWWBm3HhuoFWUZCMl/bmE+bDuYVm5EZ9WS9R2
         ZNYHimwXh+fi6Rrn47hY/8+bYrFXACELfRl9mfocw9vz2l2rsAfbTtMsC++PXtU92uCZ
         C+/REEn32480p+Hx2EWSpsIJVW97cVfkh5PjAqoh9+H+UOpGaSl2iV1zV2zlko0azA5P
         YIccKlXXmrzF8J9AQeik9iKvHDT6TjzELH31hjB6Ga2xvCU1atnBgSsk8N4rpvBrz4ll
         IfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527073; x=1798131873;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVA3qwj7vSku6gpII+3YJl1Bs/AU3eWyz/7FjZFqcwM=;
        b=cUZNrenkC0EOvMFlCDWAsDFNwkyTjeiT0BxvUZUs8qjZv16vFkw1CsZDuJw1LlSSiV
         tuowoGut54eB+VCmZc+EDSflZIt9MaWOTcr4HgcO+d1wjQk9V9pCBdzEccfjVCErcazJ
         G4zTrDGRnbkrXcVJjzxWbM8dmi6RCWOcOfPmbxI7GtrWMgYgTIZ3x+i+E4UL9LT78vE6
         rXL8R0IZdlj7pKUAiC7jWfrP/kcfmlEjKDCa8JJK1Tgb3QlyGKMJbSqgOyaknbraVSLu
         dxyoqnHy4MNXrpfkdFGKJLfVygoPE6ePXu1p6c/03BTUGMejm4SQ0AhVnE6jtQQuptJf
         eTOQ==
X-Forwarded-Encrypted: i=1; AL+hErGneV5DWX+lRIXcUZxRLJeulFe6LGCnwQXMeEkZcHX57WYSYEJ+WWEx/5z39Y7hmd7J11Y0Fn3IogHpGg9G@vger.kernel.org
X-Gm-Message-State: AB4q+uEF9inys2eAG3Dim1eKI1ZYRz9a7ZEVs1hne3a2veXFSK66+MwX
	zb/cU3puO+MeodTsacpshuIiWKX+AgptReeiyYnQgswHSAtJxdyfmK2bsd+Prqf3EzU=
X-Gm-Gg: AZFdTZdJwh2VbV1J1SPZ89eDLwlHErbMP1Q1ZQuzE0+snqJRdKkAYUQSa+RXBTRc9za
	q7+Mvc3GsQXaYrif+PEL8aKuKjoUsq4R0FZAWXvD0O3ZeuYnfyHblULoWeYsdQE0Iw+sQMcB8KG
	CRP5nBl23Os5W3fbn1VVRX/mC4ZQmd7lfNfblrNomzJiYi+/uFSp62xA1ux+QVJ7y9X2PEJOrwh
	A/RrcnjSaDSPFD6hYqTe+wIBcGQgIBn3jIap6RxBYhUr7tmnU2akPGr2pWrJTKvrXs5TQEW93+I
	P168y98aHcbSTJNtjca7i7o/MBCoWsHCLSIsJ9/qJulmmH6KcwNeFvhaGrE3Lq9deoVDiSoSJYK
	Dt/sUXsaoq8PwFKBdRtBwomNrzKoeWh1pFJCiobTd4Vq0mJgd/5drhZghbbqnCEYgW8qjkz06nQ
	SxH1IuJbYQcfUXbBhM/0rfii1HkkdWQZiNDbqSyec/iBp49QvWDImM0ydA0UjmkrJLDmpl7ShHn
	YjoNyROx56sYSxhmL9J6Kfz5w0bh6uPx49VtDWs3SpnihdZLJM0j8s4EGdLE2JGEZLxxRY73I04
	NAOSm7DdIB1TWku+xfkoA++mCmmU7MUieGS1LNJZP3KHZ8uR/o2Lbf5aKk0PUJKN
X-Received: by 2002:a05:6000:611:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4ec1f1ab316mr4859035f8f.34.1797527072708;
        Thu, 17 Dec 2026 09:04:32 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm13935251f8f.24.2026.12.17.09.04.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:04:32 -0800 (PST)
Message-ID: <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
Date: Thu, 17 Dec 2026 17:04:31 +0000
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
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 11:58, Vladislav Poplavskiy wrote:
> On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
> hub. Before CC debounce completes, the PM8150B can report zero in
> SNK_STATUS, which the driver interprets as default Rp.
> 
> CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
> check the PMIC's attach state and report open only if it indicates a
> disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy<vladislav.poplavskiy2004@gmail.com>
> ---
> Changes since v1:
> - Check TYPEC_ATTACH_DETACH_STATE instead of always reporting open
>    when CC_ATTACHED is set and TYPEC_DEBOUNCE_DONE is clear.
> 
> I tried handling or-rid-detect-change. With no cable attached it
> fired about every 35 ms. Masking state machine changes stopped that,
> but TCPM got stuck in SNK_DEBOUNCED on both attempts with the hub.
> The PMIC reported debounce done with SNK_STATUS zero about 130 ms
> before the PMIC reported Rd on cc-state-change. I kept the existing
> IRQs.
> 
> I tested this with the Hard Reset and wakeup series on the Xiaomi
> Pad 6. The hub worked at boot and on three replugs covering both
> orientations. On all four unplugs, register 0x1509 read 0x01 and
> TCPM detached. After a sink-initiated Hard Reset, VBUS returned
> after 0.85 s and the tablet negotiated 9 V at 2 A. None of these
> tests took the new -EBUSY path.
> 
> v1:https://lore.kernel.org/r/20261217064531.71725-1- 
> vladislav.poplavskiy2004@gmail.com
> 
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |   13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7e56..ea2376e68154 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
>   	if (!attached)
>   		goto done;
>   
> +	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
> +		/* CC_ATTACHED can still be set after unplug. */
> +		ret = regmap_read(pmic_typec_port->regmap,
> +				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
> +				  &val);
> +		if (ret)
> +			return ret;
> +		if (val & TYPEC_ATTACH_DETACH_STATE)
> +			return -EBUSY;
> +
> +		goto done;
> +	}
> +

Why not move debouncing_cc to only flip false when TYPEC_DEBOUNCE_DONE 
is true in the ISR ?

We can then drop the software workqueue and just have the hardware event 
switch the value.

---
bod
