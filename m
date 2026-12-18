Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552467;
	b=SUIou33XWpUq8unKaIDkg/de51GR8toHH7ODftqUjk+FiHoAIY7+/RgKfpLTSpFcfv6x
	 TXPKhnaDkfkUotJeOYP0igX7yuh8z521H+5uAP9Q6d2dsHKxxwgyJ6zOByXFBK41zFVKG
	 06WE7YH7mjUstnGP5KDzS3iTs0uL7jV0OaVeqABrjVsGRFNcR6LLSg5myrZzgPrCg6TfU
	 TfM32IxfJfJGjEVNAl8I+N/g1BXk2a4H4t8BcXtRv5XLf+w1KDcB3StAFCT62W9ECs6xC
	 VMcPEEZhevylPMl1tFvXBoNiAfbDCXUcZJQYmKNzNN8ky30XsrbXd+R+X/c4Pg7n44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p3Nd2w5Lip8EcROY51cu7HNVjb4rN1TXcq13dS1Hlfg=;
	b=PENtOacaleBUYgsaU4n7JrrFlyWhg7WKhAKiLnTNTWTq4pQhRTreC0N6BgQZHP+h5+TD
	 mkxDwMDa8jHYrb+DVD72oGgr6TJdoBtUyarq/Cptbky7/qKGVJ3PRWwTzPrzKBhuh8Pxi
	 zHkogZqUoM+aTIUV7kyK0jC/JaxqiezwWNaeUhn7R8rC1QebR2CIK7zBPKP3SavsAXYfs
	 RDxtHMFHFQ4QyJGykhRgBRWb26mxz6nmtjvdUvlY2Rg3NC9sAywsDjVkJK2xPEtkjfgen
	 swVX4lzjgsSDdJmJ4jPV6tEZ0c2CRDAzkGN65BFpKxs+iLYEnV3jaGTJk+rGMESPrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xSJlhVe6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF869606A323
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF869606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xSJlhVe6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so74369f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797552465; x=1798157265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3Nd2w5Lip8EcROY51cu7HNVjb4rN1TXcq13dS1Hlfg=;
        b=xSJlhVe6YimFB+EGbqHn7pw3MG1TcrlG/yGjq211/KP2Z7fUxX/j8itQ3avwuaVXXc
         CzSxsccbPEC+Xb6L0DZ//cB6hlDX/2eeSFmMVV/0cCGUEQDZcil0rFVLgjbWFNNyLV9V
         nI37mDkfoqCuMTFf3rV+aXLkfF0kzTnaZ5pUqkwxVfk6TahUQuja3UYcgNozsvICyK6s
         eYXVQNwcyo34jBG43LiWHQ3gE8DZ6cWeAkQf72/yY/zBlqeGKqEdqqroW6R9v7wnchVq
         Nt5dmq3NJV+0e58ZkODmF2RYAkzA7pTXDzhsWmtRC1SwBofZo+PGx42poGOMtpP35jUY
         S/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552465; x=1798157265;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3Nd2w5Lip8EcROY51cu7HNVjb4rN1TXcq13dS1Hlfg=;
        b=Q2UpTqcNk5d2YYxloddRBL13hFmEoQ+JDU0RvBCeKPaZWEkp5BH8bO3bKTMyf4GAlP
         XYUKoyZJmdsnY7SDySVQ/gadHEziLkXI66Q0p464eBM94pfWsYT1uJMOrFRso2sWikm2
         SHgiMbEafhpRU2RU17wr8XWO1kvmA1F7cEYpAwBVlAfcjSUglVHoaw4M02ahlUAslX7w
         zNMcDNsLSbo+SZKIPof/oEv/3+pumIHG3or5BxW19WeK0h2G0jdUTteI52w0JRPQROXJ
         cCn1ap98pqlyzX/EG/lIqyqmw3Sy+TIJ6ykrTYcWWLsP3SA9sbfbuGOvWP00EGpp4ywg
         DzJA==
X-Forwarded-Encrypted: i=1; AL+hErE+/Bk2xKGTGG5Xe7eMiz+py2NvFrKWnDUxnEaJlHUyTfbyo2UiuWBWGgf1OVMUtZSHzTug/LFIAFtoibxo@vger.kernel.org
X-Gm-Message-State: AB4q+uGItqvpUqtCPput1t1SnN57EFy0zolBjMEye/NjmL0oH5QNHkRP
	n/upJYfRzOwXIuqQQvOBF37hFufTvItt0MVtONoSR6s25VyBesb+zffDehjz/9pJ1UA=
X-Gm-Gg: AZFdTZd9nftZRZQGJLr+2xfif0owF9DANyWSkLD75wiSSEIw51gwMfVFRpw7mbY/Olt
	/xdtcMVdadzNDdFZi6OLeV8Ne+1kMFdl0Wi1NzSPVNHjDY7n1LKTxgfOrB27JVh9BPEpAs96GAD
	e+cSmTVMi4zUcrn/IzACJWzyMk00RpkDjufLXLWlBliyVT4xEM7TyywJebSplJV452QbwFIQfm1
	6cYy5eSR1wL99m6Teg4ohq3m4dKJDhuKrwqm+D+HYfmERKtnxNpkQO3OLmnMCE+8nk8iOF3Z4zx
	an1Od70Wxvrzgyhpjz9DSrhhBc8gMjxH0jsRQ5VQMP4R+8M5B0Fsh3UcUiIGcHUrMdj5HQAKGlj
	pbOCP8YtQXN1jCoEsH1NSUGvC6Yxi7c8ZoJv9CJZD/4bjRVWAYB3WoWzKPws43253zqh+TrTnkd
	nENK41DAA3ih9f7E14kWSXabm0OaJ/zzsBbBwhkMEA39ClxBI8kXMVjYcal+QI7MQm2LabosN2W
	anlqT3ykya7bEDZLVIodA0tIWbeuYseQwVfkPFzsIDCsIHuFN34nwowiv+fCyVHyYmYsKgx/5bl
	eY6hANPkDKdmdT8z9wnhFTqB0Q8I6qqo3ULgv1OCJPK9Epvmq4RT8uTHNkDyHWnQ
X-Received: by 2002:a05:6000:4518:b0:492:820d:1e with SMTP id ffacd0b85a97d-4ec1e7ff0d3mr4194927f8f.11.1797552465173;
        Thu, 17 Dec 2026 16:07:45 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm15034604f8f.43.2026.12.17.16.07.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:07:43 -0800 (PST)
Message-ID: <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
Date: Fri, 18 Dec 2026 00:07:42 +0000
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

This statement doesn't make sense - while debouncing_cc == true we 
report -EBUSY.

=>

Debounce did complete but hardware has other ideas about that.

Does the unpatched driver show

"unexpected snk status 00"

> CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
> check the PMIC's attach state and report open only if it indicates a
> disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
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
> v1: https://lore.kernel.org/r/20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com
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

What I don't think is right or trust is having two methods of 
determining the debounce state.

>   	if (misc & SNK_SRC_MODE) {
>   		ret = regmap_read(pmic_typec_port->regmap,
>   				  pmic_typec_port->base + TYPEC_SRC_STATUS_REG,

Do you have a protocol analyser ?

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c 
b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d3523435f3e01..7ff684cd49fb9 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -2,7 +2,7 @@
  /*
   * Copyright (c) 2023, Linaro Ltd. All rights reserved.
   */
-
+#define DEBUG
  #include <linux/delay.h>
  #include <linux/err.h>
  #include <linux/interrupt.h>
@@ -232,6 +232,42 @@ static void qcom_pmic_typec_port_cc_debounce(struct 
work_struct *work)
         dev_dbg(pmic_typec_port->dev, "Debounce cc complete\n");
  }

+static void dump_status(const char *pfx, struct pmic_typec_port 
*pmic_typec_port)
+{
+       u32 misc_stat, snk_stat, src_stat;
+       u32 state_machine_stat, sm_stat;
+       u32 legacy_cable_stat, typec_u_usb_stat;
+
+       int ret;
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_SNK_STATUS_REG,
+                   &snk_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_SRC_STATUS_REG,
+                   &src_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
+                   &state_machine_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_SM_STATUS_REG,
+                   &sm_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_MISC_STATUS_REG,
+                   &legacy_cable_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + LEGACY_CABLE_STATUS_REG,
+                   &typec_u_usb_stat);
+
+       dev_dbg(pmic_typec_port->dev, "%s snk %08x src %08x machine %08x 
sm %08x cable %08x typec_usb %08x\n",
+               pfx, snk_stat, src_stat, state_machine_stat, sm_stat, 
legacy_cable_stat, typec_u_usb_stat);
+}
+
  static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
  {
         struct pmic_typec_port_irq_data *irq_data = dev_id;
@@ -264,11 +300,15 @@ static irqreturn_t pmic_typec_port_isr(int irq, 
void *dev_id)
  done:
         spin_unlock_irqrestore(&pmic_typec_port->lock, flags);

-       if (vbus_change)
+       if (vbus_change) {
+               dump_status("vbus", pmic_typec_port);
                 tcpm_vbus_change(pmic_typec_port->tcpm_port);
+       }

-       if (cc_change)
+       if (cc_change) {
+               dump_status("cc_change", pmic_typec_port);
                 tcpm_cc_change(pmic_typec_port->tcpm_port);
+       }

         return IRQ_HANDLED;
  }

---
bod
