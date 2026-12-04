Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391440;
	b=mw4EuSaB0kj6vVEXynwfi3PI8jjCORBDHDMr5EbLYKNFek74tFZpbqnVP7SBZsJRCDAn
	 p8HRvC90fCsgyEHq22+5knABuRSMa++qeDzKIH6NMbmA/d+TSE1saW420Y/IEZl5wmuOK
	 N4KArzils3R2//Ngqto76Ok5pG7bSXp+MOk5Q6DRQU6ffBQes+eZy3fS0oHawYlu0566k
	 AymL37UObi9vlTMoov8L3zz/zjJlHeoc8GJ8E0Y0MWONAttE70fE3qLUsO8NQHZq2nTrR
	 NHXAXU32/GthUXi9HtG8qZS9jBtw07lWfaPQVhB1jj+ogayE3iNWl82Bi811/P/DIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KhGHzvH3bn+aNsCOGVV+py9jw2l2WCV7ga5rtEUXUXw=;
	b=CINp2uiMahw3chekr1kVPVk9IfT2SYDYqoQlNFpZMUz9qTbJ3HNZJp+u/2r87yiHgb+1
	 fXrFfam5YIKkUaZuYfKdxg5Gzi9wOH7EQSmx5XLGY9pL9Bb9giTsl43UZy4Z1BJgLBUKq
	 ou2e4UOV5m9AA3BL3p360pzKDmVobHFNNwCCU5+YCjpow0Wak+roGbxQZfICAzI2GtrIh
	 W4S6v7WS/yvOt8sC0Z3Pxlbt7glWM72/4DADTewuL7U8Y7jJ9w5Svcx49eOiHUHV+egWD
	 cEJ3EjZ5PUL3Hms2vTmUyZJBBdfE+/iIaO3xmVqSVl5QU5XgjXBvoY2PmxuTpPizDYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=k7VjucHj;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17693606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17693606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=k7VjucHj
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70b875f6f1fso533055eaf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796391439; x=1796996239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KhGHzvH3bn+aNsCOGVV+py9jw2l2WCV7ga5rtEUXUXw=;
        b=k7VjucHjzrRH/B+eTrLkiXKZxmuVDtEZaQ1r9am8EBYNietxVWGq1qPgVsnlYapmkM
         17M1UfLJslTo9NmcN0Md/6OQ0bnzlLdiithrT0fQKBZ0WY0w5Lqdw9CuEXszE+a1VN5K
         BOgHKked6ygiXCppEyk8Bbdcg1v3BRSXXJDfzSKu2QxMJrwQGye+xZLz0pSaLs/FT5j+
         K0ZU3D+/bT/QFjHufcjMXv8cWgFHDoGjFl/x/D/tFjZUIJ5oXyvT88Qw5V8+mOL5BCTy
         BlkAAf2mU46hqjnNXKHw87KrOBddLgSxC9pOTUuk21jJk2uFB9p/Y3L4CI5XA9x9xThz
         5wTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391439; x=1796996239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhGHzvH3bn+aNsCOGVV+py9jw2l2WCV7ga5rtEUXUXw=;
        b=MzY9ppbg/SJ1dPgHclpWdAN1sKU4cq/nLPe719srWvETiJw/vlqawsnQD/R0wyXDuh
         XA0pxfswxrXQ4biqBE0XcnbzFKEZYd3Q2Qa6lQZWhvi9Fv9POvvad7hcoeeTrlD6vw/7
         1FoBIJTff1E4lcv+5CUfXUOgA5twvg99+CcjivXa4njSOWg5RChGwsUy36t09qqBvePI
         vqtVSAv6K8ltPx0f0A/vE/4EhIbEr4VbrDdd/+a31mfT0z35RrFyljF1Eyq3BKMmqkP+
         xKX6lVzYVWS9ZyHBloCBm+T9iizb4rHCWzj5TuLNyzElzSKtNcFLCfAgK/yHu/fk2wTp
         XVPQ==
X-Forwarded-Encrypted: i=1; AL+hErEYF8JoyoLmjCpXPQmFTYvUJ6qfshwEC1MbtDBs+6VCWnKzhgPwYm6wfEls9U5IiJD5paEpuLItkXafejvL@vger.kernel.org
X-Gm-Message-State: APuU4Z+ppbVqtLp7t4g0yE/wBbLx6j+Rq+Rp1E98RtxW/saABkiADZeV
	//xTJz74JwYQ9lbcajRv8PvYB6LM+7u6px8Rgj2fiSTTz1VLuEe+I4M43m57hP0KDK0=
X-Gm-Gg: AZFdTZeMB81Fa0CWV+XWaC5l1O+BNMsj6N3acSvIT59LVVpAPmcjQdAkAySGD338D1N
	cnVyhavWRecn6d91Vpzyb04EZQSBy0JPIw7PI9qJC+6B1oTeaa+JIQLSc2894gS2TUM8mhsHkzo
	8tNol9jJS8rhBQ21fvYt2lpi5PfDcLckDZk7ih5uLx/y7RmBf0YByjqip+w0oFqOtRhUzHH9a9b
	SRxJ8WKuc4awc1kkowRP5RxwH7aCs/T9xkqI/zIOnnM5lDOgy21y+9sLEfpZx9UAYp87bbvdTpQ
	PUoWTlUrRMOyJGfO4AsLbXaXELFKHQaeBZDyanSFd7wJRPwJ5tyUrNKPj/r4oy/kwxsByE/m9Pf
	kd2C/kcb91UuCKhCVMa0B+02Pnl4jEI67rjLM31tEqVUgei7KYYrwN7B7/JfU8OkW9GeP0rJYAd
	Vy6gkqBNKu49+oARFHabdZtEbyo9QV/XQsMjw2KrG1j1YJk2uc6CDsiNxgdH13PtRZws/TeZhO6
	b46E3EvouLIjFZ0nIpVF0rU8ZKOEucDlmnVkEcLzurOFtuySgA1Pm5SShVoH306oIcVCMX9Araj
	fnc9uohu4gpaNxQZFfVgsmAvbMC3PKs=
X-Received: by 2002:a05:6820:8592:20b0:71a:df61:2ec with SMTP id 006d021491bc7-71bf21b6768mr1205299eaf.90.1796391438919;
        Fri, 04 Dec 2026 05:37:18 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e76bdsm2145525a34.8.2026.12.04.05.37.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:37:18 -0800 (PST)
Message-ID: <70717fcc-59a5-4029-92d7-42617160c757@riscstar.com>
Date: Fri, 4 Dec 2026 07:37:16 -0600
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
Subject: Re: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-3-elder@riscstar.com> <axKLBbXWC7FjG9Ns@lore-desk>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axKLBbXWC7FjG9Ns@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 3:42 AM, Lorenzo Bianconi wrote:
>> Define a new auxiliary device driver that manages resets implemented
>> by the Toshiba TC9564 SoC.  The TC9564 clock driver will create the
>> reset device, which will bind to this driver.
>>
>> The reset controller uses two registers to control a set of 13 resets
>> that can be asserted or deasserted.  Only a subset of the resets can
>> currently be managed.
>>
>> The MMIO region containing the two control registers is mapped by
>> the clock controller driver, and passed via the auxiliary device's
>> platform data.
>>
>> Some common definitions are added to <linux/soc/qcom/tc9563.h> to
>> specify the interface between the clock and reset drivers.
>>
>> Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v5: - Code related to the I2C and PCIE resets (including code that
>>        warned if they were used) has been removed.
>>      - The Kconfig now selects AUXILIARY_BUS
>>      - Philipp's Reviewed-by tag has been added.
>>
>>   MAINTAINERS                     |   1 +
>>   drivers/reset/Kconfig           |   8 ++
>>   drivers/reset/Makefile          |   1 +
>>   drivers/reset/reset-tc9564.c    | 165 ++++++++++++++++++++++++++++++++
>>   include/linux/soc/qcom/tc9563.h |   9 ++
>>   5 files changed, 184 insertions(+)
>>   create mode 100644 drivers/reset/reset-tc9564.c
>>


. . .

>> diff --git a/include/linux/soc/qcom/tc9563.h b/include/linux/soc/qcom/tc9563.h
>> index 086f37a40d801..f778ce9ae2e7c 100644
>> --- a/include/linux/soc/qcom/tc9563.h
>> +++ b/include/linux/soc/qcom/tc9563.h
>> @@ -16,4 +16,13 @@
>>   #define TC9563_GPIO_CONFIG		TC9563_GPIO_EN0_OFFSET
>>   #define TC9563_RESET_GPIO		TC9563_GPIO_OUT0_OFFSET
>>   
>> +/* Name of the clock driver and the reset auxiliary device it creates */
>> +#define TC9564_CLK_MODNAME	"clk_tc9564"
>> +#define TC9564_RESET_DEV_NAME	"tc9564-reset"
>> +
>> +/* Platform data passed to the TC9564 reset auxiliary driver */
>> +struct tc9564_aux_data {
>> +	void __iomem *regs;
> 
> nit: I guess we do not really need it.

I'm not sure what you mean here.  The mapped registers pointer
is required by the auxiliary reset driver, so we need to pass
it via platform data.


If what you're saying is that we could just pass the pointer
alone, rather than a structure that *contains* the pointer,
that is technically true.  (And I think that's what you're
saying.)

The reason I did it this way is that assigning an __iomem
tagged pointer to a simple void pointer (like the platform
data) produces a "sparse" warning:

   warning: incorrect type in assignment (different address spaces)

That happens in the clock driver (when setting the platform
data) and in the auxiliary reset driver (when getting it
from the platform data).  I didn't like that, so I enclosed
it in a structure to avoid the problem.

I *would* prefer to just pass the mapped pointer.  But even if
I try to cast away the warning with (void *) we get a different
warning from "sparse":

   warning: cast removes address space '__iomem' of expression

I think the __iomem tag has value and putting it inside a
structure preserves it (and avoids these warnings).  So
that's how I did it.

Unless there are other objections I'd like to keep it this way.

Thanks.

					-Ales


> Regards,
> Lorenzo
> 
>> +};
>> +
>>   #endif /* __QCOM_TC9563_H */
>> -- 
>> 2.53.0
>>

