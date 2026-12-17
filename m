Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527281;
	b=IqhG5rBkvtO6Q4tvK1y7+lJv9DdxiMkjEBIBinp1QY+gSrZGSYJWkdqRzLOxdeU5Whzc
	 MBZVaHzNXyydg3+lrRpZ3Y2T5Y0SPDoO5jZllmbT8eVeZTg8qNyQxSUB/R56V9VEJPg6+
	 qdocOtOAPNyK9DpF+txtKHdbRJmjS3/pbHQ4nuw3rhqhcSNDXCNCEKE02r5dtK7jbWJcI
	 7g2m5DbD+eI2+LTXQcz/lWTAQs0QKxfzCOZWgl05csPKWa4EGZorcnyEIBRz9OjhTboaX
	 xh4psZXg/4m8O3SxSdfTF9/YQMF0RrqEnbqU54pLp5oHx5VNDXkKwFID3rwSOZp10hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f81YPphxrNpaL5GZmLZr8+hoZUpiwjK3XSXW9qinEVA=;
	b=zJw9r4SZUvxYSkHu3ndr7S2ByARKjh1J5FkluL2hWv5FmYZcQ71jqw06TPg2oM5vVNS0
	 lpNLIOOtDBcso2tgfdl46sf7UL+72CdWQ5jHp7CQCebSb2HRxUYl1veKfBK8WZBDuq0WQ
	 xX41oFQD7EIlf28BKeNyHk4g7W1/Us42VUdbVNfOS+2XV70FC8oDP/4iiq4br9dmYc76k
	 YEKkvMgUs51YW9tIJ87+RVzhPr0C77gghEs/8cAdfKkk+/lzFjAclq1QH+eiQ+YIYJivc
	 8FDuw9kpthb4FFlobHBiOw9uoxOffzAVmaQdG5wo6fbLhINOWzQN4n7q/5XQBlZBb1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dzAo7yji;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5333B606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5333B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dzAo7yji
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e09aa5264so641809f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797527280; x=1798132080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f81YPphxrNpaL5GZmLZr8+hoZUpiwjK3XSXW9qinEVA=;
        b=dzAo7yjif9X7LdNVvdX8Ez391Q/xxQnyDI5SxdcChgc/c0WpGUERXbfzisTa8tuv7h
         GAt9TlYXPUjkgTBzjfuvygIkJxUVn5/PFZ1Y+4p8whhuANkQZFDcnbqdBxvJI0r8f+88
         0Cw9/XmCRtQpSgLvXLQ5+xpQLAL6FZtkrUaL21DI+aRSfdcQ/68Zs7qjQQi1PKcmrq7L
         d+cQQV0hRf4ZQjCHy+Vn9Ho0OOy4oo1HJe0qww37q1hsA6Wm/tXBgE7cXm6LOx0uAMGX
         cdVHc6a1P40dkF8knhaPprDGwbMUGpFG76icxkLKobyWJHr4hB5XqAFGoOpt2cvN4rO7
         SlOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527280; x=1798132080;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f81YPphxrNpaL5GZmLZr8+hoZUpiwjK3XSXW9qinEVA=;
        b=p90kRGy3cPX6HNs0Wu4xA4DB4yvKQnzFevGxITtARbxc6S8zSjDifVsLbKUxWlNK0P
         LWYF29OVFgycBAOODVJXcs7YmreAOoY+3Jbw/9bVFMG+Gb+iTN9gDTOPvFwfHRKTfuqa
         /hBxlE9hhHiEbvKmau5LeaiOeVqMdUEBbYFAApkHGa7JQOOewK22W/S6h/yiok1WfQK8
         yTaIfu7NCcoLUbp2aZMUXzIZ0y8BpbZSOCIbhaFdARCofUJLP1ej1aUmRRv/DOp4+imO
         iUlN3zvz6TVry0eQ1/g5EExyTiB5O+UVpWt5e7FXlrwAZ4IshAgitCN1BqQGwpkRQl6m
         azLQ==
X-Forwarded-Encrypted: i=1; AL+hErEUti7rIacYvfLXkNfD7SIQmwQBPD6c9s9ncFw5dF7H+ODhaIerG0vbhipgyRZb4pzTsvU7XN03x9widsha@vger.kernel.org
X-Gm-Message-State: AB4q+uH01S0swkj8PrwnvqXGuMx8pPrlu8uwk/+x0u27IStwN0aViryN
	bGrf+GEBL05XrESFd5+ERvLwElvZnjUQwGCnWCYFX4OWTLT7+8Vk0CutJa4oZ0SorEE=
X-Gm-Gg: AZFdTZck/sHA3vz13uI/YWVrADu5ICPOO4vOdyg4uGsIUG4FMLyFZNQa3QTHR93V+lO
	lyZLudC310DuiQ1ePMmnidUZE267xIe4tMlSqyOR0MtGwp6/XE8hhKlrQ2o2WwWzg0ZJDuaK2Hh
	uZ+BL+X+vYu7Ka4KVC5tq77K2oqjobeDbOEXbO6jHSZnn3rjaQfVVBk+uNG33tLLpn4SK6rVipT
	OWtmEBTKxT2de8xCgp8Vi9vL0zgaj08mqSJ7SD/66HqW28Lky2ke2+8L9PTWf37tbx3twxxhZlM
	uHo87LX/dgOLjsXO9boKtvi6vr/kqshfZR7Yn0jYBxlUfI+84btDrKceuZkaG8wTSXTxRj+RZV0
	tnKmv8+D1S35V6g2mNj9a+s9DyMEVeCzxj+Jz2o3K4dTV7OpCAz4o02pXR1SfiElmv4tzHVmKE4
	jG5mdkVxzlk6XcfP2SuY5E9UdBqHjdWFKkU6sLiXRWPmyS6lsp+QI07/ZjsdOcC1TiXOZcN0SCP
	xtBcDIiBuoHwe9j1qwac+RVI3wUfJTxW4XicLY1wpq4AF9JGBXPosH5IoIQNnWdcEuTPkOmoFD6
	SbycghtQV8RLFZZJCRli2kDsqZFBgWBaLjzYC14wmidd3eCKXLmq/a1zKnUY5NtY
X-Received: by 2002:a05:6000:2b86:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4ec1edca98amr2940613f8f.22.1797527279566;
        Thu, 17 Dec 2026 09:07:59 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm13318829f8f.0.2026.12.17.09.07.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:07:59 -0800 (PST)
Message-ID: <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>
Date: Thu, 17 Dec 2026 17:07:58 +0000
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
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
Content-Language: en-GB
In-Reply-To: <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 17/12/2026 17:04, Bryan O'Donoghue wrote:
> On 17/12/2026 11:58, Vladislav Poplavskiy wrote:
>> On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
>> hub. Before CC debounce completes, the PM8150B can report zero in
>> SNK_STATUS, which the driver interprets as default Rp.
>>
>> CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
>> check the PMIC's attach state and report open only if it indicates a
>> disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.
>>
>> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
>> Signed-off-by: Vladislav Poplavskiy<vladislav.poplavskiy2004@gmail.com>
>> ---
>> Changes since v1:
>> - Check TYPEC_ATTACH_DETACH_STATE instead of always reporting open
>>    when CC_ATTACHED is set and TYPEC_DEBOUNCE_DONE is clear.
>>
>> I tried handling or-rid-detect-change. With no cable attached it
>> fired about every 35 ms. Masking state machine changes stopped that,
>> but TCPM got stuck in SNK_DEBOUNCED on both attempts with the hub.
>> The PMIC reported debounce done with SNK_STATUS zero about 130 ms
>> before the PMIC reported Rd on cc-state-change. I kept the existing
>> IRQs.
>>
>> I tested this with the Hard Reset and wakeup series on the Xiaomi
>> Pad 6. The hub worked at boot and on three replugs covering both
>> orientations. On all four unplugs, register 0x1509 read 0x01 and
>> TCPM detached. After a sink-initiated Hard Reset, VBUS returned
>> after 0.85 s and the tablet negotiated 9 V at 2 A. None of these
>> tests took the new -EBUSY path.
>>
>> v1:https://lore.kernel.org/r/20261217064531.71725-1- 
>> vladislav.poplavskiy2004@gmail.com
>>
>>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |   13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/ 
>> drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> index d433fc3e7e56..ea2376e68154 100644
>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> @@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct 
>> tcpc_dev *tcpc,
>>       if (!attached)
>>           goto done;
>> +    if (!(misc & TYPEC_DEBOUNCE_DONE)) {
>> +        /* CC_ATTACHED can still be set after unplug. */
>> +        ret = regmap_read(pmic_typec_port->regmap,
>> +                  pmic_typec_port->base + 
>> TYPEC_STATE_MACHINE_STATUS_REG,
>> +                  &val);
>> +        if (ret)
>> +            return ret;
>> +        if (val & TYPEC_ATTACH_DETACH_STATE)
>> +            return -EBUSY;
>> +
>> +        goto done;
>> +    }
>> +
> 
> Why not move debouncing_cc to only flip false when TYPEC_DEBOUNCE_DONE 
> is true in the ISR ?
> 
> We can then drop the software workqueue and just have the hardware event 
> switch the value.
> 
> ---
> bod

In fact logically the debounce_cc flag and the workqueue should be 
unnecessary.

All we should have to do is interrogate the hardware status and report 
if TYPEC_DEBOUNCE_DONE is trust/false in-lieu of the existing software flag.

---
bod
