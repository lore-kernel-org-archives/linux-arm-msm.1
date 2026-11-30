Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053052;
	b=gopwrVqqCi48ansDeFaqQvwYtxUBiJiIYEV3A0w5Vzjfx7+yR/xV2N/IvVGOiCmDwpvN
	 on2zStLBYck7eTJkCrdJLCzlj5ibEuLzyLrQ9vLjkKswQ4SZICg1o/WcIha5ds2PaqkY2
	 uM1hY/0vi2d4JqjDTQqZW8rpJu1f0gAopnIGdwb2I6PFps89959wlzBqWCuYCDpkFQ/JU
	 wq9kf9JdrnOEF+rtP4pujbvTleI1ya55+PoLvrAvRyzz1Dvzhcj6pmKg/whJN7AufFAvV
	 kTF6jaRjN58bvJAySwu851Emch2QhvrYDd3f3Q0RK/z4j1D2F2/RwNCbR2bHcoRxKHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
	b=IwiPX72CC5l0W0m5WCtcb77jFpXtJ7xYGbhMrt+qrTpMg1VeWVNvbkWrzCnw0dpkiVfn
	 x2FBkKTByvIgIDK/Z/cn0GoSgJef49GtZg0/VZH2djCxHf39qtycoDjGLgzNdq8qT0bej
	 CUwEVMiI8VdfOn2GE+jhQBgqoIGDno+a/37S+KHopvj6PenvI5/yXzEMjOjCfTKfdmwcM
	 ZeQYjK0nYJQDbTEEJ6hmOdA3W8cak/42/NPOwW1JbZqlHpWf6hPZ9EIJJS7mZBL/NVJ3O
	 2/Bg8P9zQvAx68AEJ/F5Fq5KosuPHyYZ2RqdMrYe3ggBQ4mKI7ZMP3gZm18Bfjzpz1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vABdmpbK;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A127606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A127606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vABdmpbK
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so13496833a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796053049; x=1796657849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
        b=vABdmpbKjPE9zeXHzQQA1lq0yO8MHCFYs1ySO37yKQOM7pm+AP1yQLVNkPIF5CK17G
         3a6KJMmauF3egJQX4yZnenNUCFDnCpYadIHLNGecXSltWfqatkhzEzpc4uL5bc11kSHU
         CDygrh/tB5wFll58I4UzmnstUUyBn45m5JHWimtuhzmvBG4+o++6Th/Lx+zuJ2KNSh0k
         qjw1WrQc2+72y/Bb3b7T52R8Ax1SZESfCATxvSAHNz7N/4YR1YC42HYnp3rFNpEe/xkN
         2XLrNh7zyzc/fPaH3064d9Iqm0m/zoosVywSS4T1wleSFrLRkECOQ/BnDuNMCPQMphCo
         6cJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053049; x=1796657849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
        b=QggIfGV33gBmcwMQgZC8Kl+9lcCH9ZrfrruBtjUmWPOg/O+w4QOs76COskkZAhC6UJ
         kgmRD+2tjJMMCQ4Xkj0o66oLpLLGioQiXQXv4wnygbOg0sbi2b3l16N3l77EqrkgF4Tb
         av+xUctGijPMZD/QlSdqdOTnHr8yyd5GFNEMXoMKyvHMKog3hq7mQYcTuvthXdOzNDlf
         3WfcL5El9VCG/0UuZ6x4s72cdjU1Qe+2QZjRBoKryhL3o2HipPe6jzOCyq+nUfpZak6H
         N0EHLvCyPSA8BP5tn7DByLhFps9yTc+I6CehJ57hDEvvRXL9oH0jKAzI2fkkxlyeBIE8
         gLlg==
X-Forwarded-Encrypted: i=1; AL+hErHQkeRE6muf+EHYMAxCqYzBh9TwEaq2503PjIXLw6J4BDPI5dy5Kl/Xs9A5BPY8RLTCHwjRVz6ijDgHpMrw@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZR47W0U7uJQIc1RRXsqQknCXQ6GiOys9J05+Gwwfboh0twIXk
	KohQA1ate9MEwNZ05iZbsIPlxsmpn5sjxzdf5548gh6WDx9hxLUbhV44GUXGUVIKsxQ=
X-Gm-Gg: AZFdTZdJ+zAPzWxvmP7GMGaIrq7kKq9TdEDMNaeFGJkJktDj+r/m1OHCu4j5eKfsJkT
	wjx96mvOgb+G6yYluF98KK8/YntyASCk1JM0mNQb7l9DwSPl0MyIAUhS0mVyj1jHqdhjuOlaErS
	1GpDhmmsR+Dymk9q6P0ll+pJ/yCa/AVhic/y2ExURWf5vUNpagUuMQ3A0EUyFHAfwVWBItPKvi6
	33L9iPpCKjF8VbbFS53GGyAaPyhszeXQYRHdpeQrgGMqvNF7lMBjLs+OxYaS/jFw+Sn6Qs4py1y
	iaBF3Qx3kSI81GCpHjoaa4QAseIU1UwxGkmbZnM4IE8uq/m6aLwIPHT/+bpg/8fIibgXdMybjSv
	mRiOppQHVsTRXTKju3Zzy7S+O2k5uDcle6UQvlp+rQ01MGJAXxmxqXm6cB/mCYZMl2mlrx6EenM
	BHPxusWLc+o48+PuW5f1tX8q3Abx7fmzL4/iDsbnHazoIDfDYQZt3RqGtcFuBXpiU4LA60NarzE
	bZBpvuTQldBRgFq+VlVhC8RieROTBFZfjk/AbYydOlltsx1akvKLcq2StYir0EfV6acWBig1sYL
	PFhWk0i+/4IumgIs9FdQcWEbB0b28otj6mt6z3T5Pn20D2nsBDmimpGqDWOoeElLXKll0vlGZtl
	bsOsSzit9B1zEPXjdYQaRBVq0nlIUvM15/z7XaGUwZWonobQ=
X-Received: by 2002:aa7:d34a:0:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6ba1fb13207mr17174256a12.12.1796053049429;
        Mon, 30 Nov 2026 07:37:29 -0800 (PST)
Received: from [172.16.220.224] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba9b131d3bsm11573175a12.34.2026.11.30.07.37.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:37:29 -0800 (PST)
Message-ID: <0cbd841d-dbc0-4937-b9fe-9f6316cc48d3@fairphone.com>
Date: Mon, 30 Nov 2026 16:37:28 +0100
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
Subject: Re: [PATCH v4 1/3] dt-bindings: media: i2c: dw9800: Redocument
 DW9800K
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Andr=C3=A9_Apitzsch?=
 <git@apitzsch.eu>, Luca Weiss <luca.weiss@fairphone.com>,
 Daniel Scally <dan.scally@ideasonboard.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261119-b4-dw9800k_cleanup-v4-0-df26c431595e@fairphone.com>
 <20261119-b4-dw9800k_cleanup-v4-1-df26c431595e@fairphone.com>
 <20261121-judicious-vengeful-ant-f9bcb1@quoll>
Content-Language: en-US
From: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
In-Reply-To: <20261121-judicious-vengeful-ant-f9bcb1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krzysztof,
On 11/21/26 11:43, Krzysztof Kozlowski wrote:
> On Thu, Nov 19, 2026 at 10:51:23AM +0100, Griffin Kroah-Hartman wrote:
>> The DW9800K's properties are too different to justify sharing the same
>> bindings file as the dw9719, Create a separate bindings documentation
>> for the Dongwoon Anatech DW9800K with its updated properties.
>>
>> More specifically:
>>
>> The DW9800K did not share the SAC1 and SAC6 modes
>> that the DW9719 used.
>>
>> Description of vcm-prescale does not match the calculations labeled in
>> the DW9800K datasheet for how clock diving rate is computed.
>>
>> New property timing-control introduced to offer more fine-tuned dividing
>> options available to the DW9800K.
>>
>> Signed-off-by: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
>> ---
>>   .../bindings/media/i2c/dongwoon,dw9719.yaml        |  1 -
>>   .../bindings/media/i2c/dongwoon,dw9800k.yaml       | 91 ++++++++++++++++++++++
>>   2 files changed, 91 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> index 8e8d62436e0d0c4f9af9e52262b23881abd37cec..38db0764c0f70ad49295dcddc182b7e100a68b29 100644
>> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> @@ -21,7 +21,6 @@ properties:
>>         - dongwoon,dw9718s
>>         - dongwoon,dw9719
>>         - dongwoon,dw9761
>> -      - dongwoon,dw9800k
>>   
>>     reg:
>>       maxItems: 1
>> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..99f3b506cf12c63ddef1e3d18fd59179a5e7800c
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml
>> @@ -0,0 +1,91 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/i2c/dongwoon,dw9800k.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Dongwoon Anatech DW9800K Bi-Direction Voice Coil Motor (Bi-VCM) Controller
>> +
>> +maintainers:
>> +  - Luca Weiss <luca.weiss@fairphone.com>
>> +  - Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
>> +
>> +description:
>> +  The Dongwoon DW9800K is a single 10-bit digital-to-analog converter with
>> +  +-130 mA output current sink capability, designed for linear control of
>> +  bi-directional voice coil motors (Bi-VCM) in camera lenses. This chip
>> +  provides a Smart Actuator Control (SAC) mode intended for minimizing
>> +  mechanical vibration.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - dongwoon,dw9800k
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  vdd-supply:
>> +    description: VDD power supply, can range from 2.3V to 4.8V
>> +
>> +  dongwoon,sac-mode:
>> +    description: >
>> +      Slew Rate Control mode to use: direct, LSC (Linear Slope Control) or
>> +      SAC2-SAC5 (Smart Actuator Control).
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    enum:
>> +      - 0 # Direct mode
>> +      - 1 # LSC mode
>> +      - 2 # SAC2 mode (operation time# 0.48 x Tvib)
>> +      - 3 # SAC3 mode (operation time# 0.72 x Tvib)
>> +      - 4 # SAC4 mode (operation time# 1.20 x Tvib)
>> +      - 5 # SAC5 mode (operation time# 1.64 x Tvib)
> 
> That's ABI break, although you explained the reasons, but ABI was
> released and I think this can easily support older ABI while fixing
> things: simply use old values without SAC1 and SAC6.
> OTOH, how did DTS work with value =2 (so SAC1) and =7 (SAC6)?
> 
> 
>> +    default: 3
>> +
>> +  dongwoon,vcm-prescale:
>> +    description:
>> +      Indication of VCM internal clock dividing rate select, as one multiple
>> +      factor to calculate VCM ring periodic time Tvib.
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    enum:
>> +      - 0 #  Dividing Rate -  2
>> +      - 1 #  Dividing Rate -  1
>> +      - 2 #  Dividing Rate -  1/2
>> +      - 3 #  Dividing Rate -  1/4
>> +      - 4 #  Dividing Rate -  8
>> +      - 5 #  Dividing Rate -  4
>> +    default: 1
>> +
>> +  dongwoon,timing-control:
>> +    description:
>> +      In LSC mode (252 + value * 4) * divider value in microseconds
>> +      In SAC mode (6.3 + value * 0.1) * divider value in milliseconds
> 
> This should use property units, so microseconds.
> 
> Best regards,
> Krzysztof

I dont have time to finish the next revision yet, but is this updated
bindings more in line with your perspective?

   dongwoon,sac-scheme:
     description: >
       Slew Rate Control mode to use: direct, LSC (Linear Slope Control) or
       SAC2-SAC5 (Smart Actuator Control).
     $ref: /schemas/types.yaml#/definitions/string
     enum:
       - direct
       - lsc  # (operation time# Tvib)
       - sac2 # (operation time# 0.48 x Tvib)
       - sac3 # (operation time# 0.72 x Tvib)
       - sac4 # (operation time# 1.20 x Tvib)
       - sac5 # (operation time# 1.64 x Tvib)

   dongwoon,vibration-period-us:
     description:
       Vibration period of the actuator (Tvib).
     minimum: 1575
     maximum: 100800

Thanks,
Griffin
