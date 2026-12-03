Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313571;
	b=E36eCjDiEh7FXehPlQPssivxzre8jNeSz4D023yDTye/bETp6DqXb3EHYdbNOdHUxViN
	 /fYpMFKImGg8a2Cofd8RW6qoG3XFowWuFsRExZal8ypGo56fIXiyZrBRlRvKIwPV5A408
	 bxyfOB7RtsFycNvENs2LhJ6X/fE2NSZ3RbEPS7oEdpaR+H89/5aTp4JECNvoaesCtitD1
	 4PyEvCJ3OGvUHJKU2mWHG2D9S7dUoe7lgn/AChbURsE94sgPABDmSiixsQAJn0SZTeAk4
	 a+FwHc5nGSCPTeFiDiVZtDPkc2pwDSHnZqnv4Y0pAEOIeWy2v3OgE8zGOvPXOoOPxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
	b=lvCsomUWQ1GFJD1lCNyeCfof8tAJRFYpqNuBS7hc2POTzWr9+KncPvxUY/L/Eu80qit7
	 fE/CTiCtUuB38eHUq4Ul6jGXIpGnRRsMnG9ifnFq+gssthzj8sJZcfw6LOxvTKIe2+DdF
	 SNxj9nV/c4f5S9JYc+ENItOufwqOwTxyRgFxaP+1igQFe5R3yMO2Lp0FJpW1tmAhQAiwa
	 kHUj/jvZ0khK7+mFs5yoHb2pd28CnwqK/vK46xPkHOis3a3oYY26Nl2SxY8ZKF1LzxGwS
	 G6G0sRXfPRiDXNOnbFyd0QTdkZlLaxciyCIP2qICfUTyt7k4xTaXK0DucFhUjAx0PYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=W1E7K+le;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED79606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 15:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED79606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=W1E7K+le
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-845788309b4so9493a34.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313570; x=1796918370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
        b=W1E7K+le/28plAJJOlflXHQGVLLkTfBgY0ViPvSbaqalDQBk1Evxg2SskxeQllf4ZO
         AyE0Pk0wtbkGZRLjvlkfQNsIWM2uyKx72gJ0tM9gy7SPimCGeuX6D5q0IkqVOCiCG+wE
         ASEVdS9QdyRWZatkRtGk3SBmDSiskDfcJ010XRMIVsa+MpgC4UVkCLDoiDIQ/odR9IKF
         5JERv0V2+MFNtP45kIwVakaqleTdi87FUgk6rW81FuMnt2H+xdK18ZzCGeeSb5G9Xz2l
         j0ifYuTJm/qxzkSmHxOuibs2XaxeoU5no8VKr/mRootI1i/rVPNgM9COO0iABYSQngpp
         gRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313570; x=1796918370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
        b=kPqdBzTPzwUKbtA1fhXIia6tbylYSQmIzR2/PjuETpQGTOU7/yd0Zg2iULSvlEhPVC
         y9nU+eZnqFMbUYTo77bkaN3OAPssNrl+V0zjWfHFCfQdUitR9SCsbUQfZPQjHEN0id47
         DJqbt4FwWIP2iA6KNjUwCkwW4Cf4M50UOR4X3IHyvBBpqY1Vs8Qt3ALQW6jboMMcC9v7
         rXkaejNNCieZ4OcmoJsi1IE/eMXlSGI6y8ty05GdGCYxZlQpRCbgGVPaA1Ep6wRs4nSb
         VHtEWpuU0reiYY29XG1IrC53KBO1nw80A88/GOm/euoRpsyeTbTVhu1L/az838IgXi6o
         csUA==
X-Forwarded-Encrypted: i=1; AL+hErEMpUJfPpzFmD2miOelNI3DSv2RdjsbhVu/8w2uYxZk4EVgyiYSgqzVCqtyIwQESEDK2uAt6+Pp2ORcD6vF@vger.kernel.org
X-Gm-Message-State: APuU4Z91oS1qKkRsfnrLw4BOqIeevs4IWsuTSQBSmg6jWosywy7cZQ5S
	M/cE8aMRspHTs/9l2/e24dZcw3x37er/6TAdG1HpWjiw6Klxaa9PdSL6dxusOyAsWLI=
X-Gm-Gg: AZFdTZdfR9gY0UrC+YfmAhjQMtYRfrpBPWS8QiiluiykgvEQprUCBZcPvAya3AXCHwW
	gG30bXDF2dW6zzsMIusnFuYOl661OPT8ClASCB4iMGShdcaKD9s54/e/jMb5OA5S8rlCnQpyBE4
	1R8ZAcVXFageYh2D1D6mCwTql4CgGGVe0x4VQbow2gOsPLA8xdcHITFAJYGG+Vg3VHdN308yiZt
	IeTAypR4I2NjfkGRkZEx+BhnMLFM5qrGY2NxcOSzk9QOnjGbYBQMY5UDcbqpAsG7E8niM1Ig82q
	oQuJENAKEcGRqkJN28GNaGCW6gkDWOYauJBCDkIX2jhVUU1ifj1lvV/klmj482U8AutQAg3ud5Z
	N/e+tqKiYKMS3hTUMSRl/e2owvbRrYK6K4azgwO19vRwdgL4zQMImSt3q1S76AOVd3RW8fINIVj
	kvKh44sUYpcWNSlXDpHfdd1EE2Dj1JXYGhUPj5B1T3uBFuAZx9fvuF/EgZyI5ZPRw9b8zWf1+XZ
	Xbp7H0vRTa8jzkoHn86nFhUMytlGpD3uM/n95aI2O1emPeXoFNoQ88p6Lxy72TOqkQSWlGW94se
	A6RhoK57qNH3rmYw0dp/6VyevzEapps=
X-Received: by 2002:a05:6830:2e07:b0:862:ef64:cbe with SMTP id 46e09a7af769-86315ae393cmr63790285a34.31.1796313570464;
        Thu, 03 Dec 2026 07:59:30 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:30 -0800 (PST)
Message-ID: <3c272e50-2cc2-4b75-99c7-c4efc02d8201@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:28 -0600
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
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
To: Jerome Brunet <jbrunet@baylibre.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
 <179630588443.3767986.11954138491151588195.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630588443.3767986.11954138491151588195.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:51 AM, Jerome Brunet wrote:
> On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
>> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
>>
>>> Define a new auxiliary device driver that manages resets implemented
>>> by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
>>> device, which will bind to this driver.
>>>
>>> The reset controller uses two registers to control a set of 13 resets
>>> that can be asserted or deasserted.  Only a subset of the resets can
>>> currently be managed.  The I2C and PCIE resets treated as CRITICAL,
>>> meaning their state should never change (and any attempt to do so
>>> results in a warning).
>>>
>>> The MMIO region containing the two control registers is mapped by
>>> the clock controller driver, and passed via the auxiliary device's
>>> platform data.
>>>
>>> The reset driver should normally be present whenever the TC9564 clock
>>> driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
>>> the reset driver's config option, RESET_TC9564.
>>>
>>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>>> Signed-off-by: Alex Elder <elder@riscstar.com>
>>> ---
>>> v4: - This is a new patch containing a new auxiliary driver for the
>>>        reset device.  This code was previously included in the clock
>>>        driver.
>>>      - Checking for attempts to update "critical" resets is no longer
>>>        done at assert/deassert time.  Instead, the reset controller
>>>        defines a new fwnode_xlate callback to check it at "get" time.
>>>      - The spinlock used to wrap read/modify/write updates to the
>>>        reset control registers is now handled by guard().
>>>
>>>   MAINTAINERS                  |   1 +
>>>   drivers/clk/Kconfig          |   1 +
>>>   drivers/reset/Kconfig        |   7 ++
>>>   drivers/reset/Makefile       |   1 +
>>>   drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
>>>   5 files changed, 200 insertions(+)
>>>   create mode 100644 drivers/reset/reset-tc9564.c
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index aa52ede9a1aa3..8fe319f72eace 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>>>   M:	Alex Elder <elder@kernel.org>
>>>   M:	Daniel Thompson <danielt@kernel.org>
>>>   S:	Maintained
>>> +F:	drivers/reset/reset-tc9564.c
>>>   F:	include/dt-bindings/reset/toshiba,tc9564.h
>>>   
>>>   TOSHIBA WMI HOTKEYS DRIVER
>>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>>> index a3d89c55f17a5..c78c5a817adec 100644
>>> --- a/drivers/clk/Kconfig
>>> +++ b/drivers/clk/Kconfig
>>> @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
>>>   
>>>   config COMMON_CLK_TC9564
>>>   	tristate "Toshiba TC9564 clock support"
>>> +	imply RESET_TC9564
>>
>> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.
> 
> That was my suggestion Philipp. Both are Ok Kconfig wise
> The idea with imply is both reference are on single side
> Both Kconfig and driver string are on the clock side.

Are you saying that it's because the clock driver incorporates
the name of the reset driver, so the clock driver config is
the one whose Kconfig should imply that the reset driver gets
enabled?

> With default, the Kconfig ref in in reset while aux driver
> reference is still in clock. It feels a little less neat to me

So just to be crystal clear... you're saying you prefer the
"imply" rather than doing what Philipp suggested above.

> The reset needs to select the AUX BUS though
Yes, that was pointed out by Sashiko earlier, for both clock
and reset.  (I built with defconfig for arm64, arm, riscv,
loongarch, arc, and mips, and *all* of them already had
AUXILIARY_BUS enabled, so this problem was not flagged.)

					-Alex
