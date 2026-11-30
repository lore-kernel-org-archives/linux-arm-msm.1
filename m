Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064450;
	b=2eDaMfufGk6cRqC54J8Jax24KrCZTw91EqQ7ZuWtoxCrJeL1kw6bKomZSNfSqWoxUOgH
	 CwaNhsJsXq3vs4JM6bRJYs5m9qzZ80JCX7+YguQVRWvWaKU0b33Nzo1wlj3SdNFGZh07x
	 M3pgtNIWF5Ksc2VAbMLfK4zpkmVgw8/RRInXCPTKzoLNJXxtKcrHcmd1hsI0MbyVapzCO
	 TRMzgG/rO5ZuBallOzenAcDNvKbKSQqpCYgHSQrl+RkX9V9Vsm46hro0g8ESCnMOhNd5F
	 DSCNTdhaWm8mHePPbo7w1nKQEoVo46QTdselOkTjzlGhBDRH5ij8kozjHGXaL29YxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2OkRvUz1M1Ei3/qR9JHaOsu0xbvcQMz6lcUBl9pO7qI=;
	b=SjMKnzZgsiVOv8lgKQk4Hb/HjQ2TOVP4wHVzwdRoszJgGOqQIhwV5xj67Wpjzu6IW90S
	 Gf06UlpZpgfgMsjjZYKlmC6WTMjzGUyN4uzYOvc2urjKaN2oiGTaOQN2rfgAGXwyZz3fO
	 SNAznUzJYUamBW/d9bzdsHaM9ua3LFq0xdR6pogGKDR2qNXK2PdPm7v1ozEaKVfOhvF8s
	 w2R3ElpiQAZ4MNFK6W9Zjn7S2T8WBlkGJY0I0smRecJUCWTOlZdIxrjJQn9tUNPFz6CGQ
	 RiV4EjdoEt/XJjNWDtlz5bGlLKqzwa4pT10P0+GPkl6RC26wPqt7XhrEy1sdW1By6Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uHzQUn4w;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58088606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58088606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uHzQUn4w
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so4903013a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796064449; x=1796669249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OkRvUz1M1Ei3/qR9JHaOsu0xbvcQMz6lcUBl9pO7qI=;
        b=uHzQUn4wp6gBWpcGQrboeY8qAsG3BckADaLhmuRTT1mMAWYirnKCALxXM3hDgBwVBj
         26zUb2sD6gCfVe2Mfp3rTosufrZ+xIKRzpNRROGMtXSUdNXPCSUiUYt6sh7DwLrSViGa
         XaoM593paMD6IqOa7AlwY5u4Jzgx2ir4ITSEbDVJe0T6EAG1LL7uVhC3OOCXphPh90HJ
         JvGYC/0aauQ8Xgt1eGnVmbVSTt8v1mebzSA0YwjYKKeN+y+Yuxj93YqxJOAiYsDJBnTY
         GcxIxIg7X2tKhWBYwLBKS0S1PpEeYl1yNVLpfj8SDmXewehNWSbJpx6Wr0dPKYmeYH7t
         qBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064449; x=1796669249;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OkRvUz1M1Ei3/qR9JHaOsu0xbvcQMz6lcUBl9pO7qI=;
        b=ulJ08D8v8AKcrbmxXpKCs7Qtytnf6MrualCg/HJWbTzCwn6P81Bbv7QjclkHqv9zEg
         xPPlEvRmrNRjzOPF6zkQ3sLIFSnOP8LF41hDq3qr7Q4f5+owp6mkeOy6zdYhI/gsYPCU
         U54n0efh9HrcTNVhbXrPw+Nv6SXMfGR9LY90qhYgiEH3dxAweHwIgDudRwvXCsP1DeZj
         QP2ATgszGUq//hlz7rOC+S2yYPcOh0UN0cyYKHKXNVLblCundaRfNNjRdzJf/9OnwgCM
         Fy9STP3T1+ph24fG6mNndjzSLlfwsZNRh7W5ix1fRW7lKTP2XrDgAX/5v9Zli73QK91L
         4qrg==
X-Forwarded-Encrypted: i=1; AL+hErFo75eL2iSQM6wRf+TORNrtvii5z4wi4JbWDrDLHpDEdGyYL3W8LzAxrTugR9BnaqU4D8Efp8XYEup4JJsz@vger.kernel.org
X-Gm-Message-State: APuU4Z+cSLyQlczUxXflK2qIetN5qmgRfXtL9tBUJYGFU2mTzU88jKXO
	TTIzcP+acLODKeEthuH3yogxYuRCbiKztk0TtDMff9lskmdzzFxnI27xZWmBT/aMVAM=
X-Gm-Gg: AZFdTZdON6gmU0iqPtxJ2EOMbIgCtkPOLwLZzl3CgB5xnsCB7JmZ5jQchl8W9jAd6MD
	jPj2BpcNsWFNGkod/gvcbCSMviq2uSw2GBJaKuQYSn8DKCNvCsu7yuTVOcM5c47ie22uPykZ+hi
	ns5lrJwabKOS+CvigMfR3Jub134unPnHIxsrSTXtVnZ7yP/onkSjeIIpa2cRG0Oyrl83Gp48K3L
	2A2k6gi0fC635JSbyKiUe7top6gu2Lch6vTwN5mLXOov4fGFO0hIGZLT/BXXOex7OXgEa7bnMz4
	x0lCd4zfjcIxrBtGUmsiiSUt3ls/wxRuhNm8ONGnuKgRD1VpIqunfVoixh1DyaxIfZG5M0hpNBK
	Zh1oGiQA7kOuTuSWNTk/kref9L9eWjFErRIUUIZbJ+3b65OHQiCweC7ouA1xlZpPHokd4beNDNx
	8GRcDuGvRcULui9scbTeOsBqqfTyZH3i+J0qMjoAcrgeyAPTW4JJuseI6LakZNq/TaQyndLnanw
	WU1J0KBMDXTP/0k7WbuFbXuGWIMtuGJU8lSNNfq600kpdwi7UQATv4OhotRC2N7MlWEITFUSEVG
	wCTaEOqtI4CTHD91YH4UDcYekldyiiMC
X-Received: by 2002:a17:90b:388c:b0:3b0:a378:1cf with SMTP id 98e67ed59e1d1-3b41c9b2d39mr35355722a91.22.1796064448623;
        Mon, 30 Nov 2026 10:47:28 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm53305254a91.0.2026.11.30.10.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:47:28 -0800 (PST)
Message-ID: <c427f0a9-aeb7-4942-91a3-85d74ac6dfce@riscstar.com>
Date: Mon, 30 Nov 2026 12:47:25 -0600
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
From: Alex Elder <elder@riscstar.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261125202141.1288493-1-elder@riscstar.com>
 <20261125202141.1288493-2-elder@riscstar.com>
 <179580249573.2809466.11034484697919897942.b4-review@b4>
Content-Language: en-US
In-Reply-To: <179580249573.2809466.11034484697919897942.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 12:01 PM, Jerome Brunet wrote:
>> Define the binding for the clock and reset controller that present in
>> the Toshiba TC9564 SoC.
>>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v3: - Added Lorenzo's Reviewed-by
>>      - Changed to @kernel.org e-mails for Daniel and me
>>      - Only the gated clock IDs are now published in "toshiba,tc9564.h";
>>        the PLL and internal fixed clocks are implemented and accessed
>>        only within "clk-tc9564.c"
>>
>>   .../bindings/clock/toshiba,tc9564-clock.yaml  | 73 +++++++++++++++++++
>>   MAINTAINERS                                   |  8 ++
>>   include/dt-bindings/clock/toshiba,tc9564.h    | 40 ++++++++++
>>   3 files changed, 121 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>>   create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>>
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 000000000000..026ed949f0f0
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> @@ -0,0 +1,73 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 Clock and Reset Controller
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Alex Elder <elder@kernel.org>
>> +  - Daniel Thompson <danielt@kernel.org>
>> +
>> +description:
>> +  The Toshiba TC9564 is an SoC accessed by a host system through the
>> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
>> +  an embedded PCIe endpoint that provides access to various peripherals
>> +  within the SoC via its BARs.  These peripherals include a simple
>> +  controller to gate internal clocks, and a reset controller.
>> +
>> +  The TC9564 chip has a single input clock.  Internally that clock is
>> +  multiplied by a PLL, and the PLL signal is divided internally into
>> +  a set of fixed rate, always-on clocks.
>> +
>> +  The clock controller exposes a set of simple gated clocks, which are
>> +  controlled by two registers.  Each is derived from one of the internal
>> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
>> +  the chip, but support for enabling and disabling only a subset of them
>> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
>> +  to make it clear that they should never be disabled.
>> +
>> +  The reset controller uses two other registers to control a set of 13
>> +  resets that can be asserted or deasserted.  Here too, only a subset
>> +  of the resets can currently be managed, and the I2C and PCIE resets
>> +  are treated as critical.
>> +
>> +  Clock and reset IDs are defined <dt-bindings/clock/toshiba,tc9564.h>.
>> +
>> +properties:
>> +  compatible:
>> +    items:
>> +      - const: toshiba,tc9564-clock
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  "#clock-cells":
>> +    const: 1
>> +
>> +  "#reset-cells":
>> +    const: 1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - "#clock-cells"
>> +  - "#reset-cells"
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    clock-controller@1004 {
>> +        compatible = "toshiba,tc9564-clock";
>> +        reg = <0x1004 0x10>;
>> +        clocks = <&tc9564_xo_board>;
>> +        #clock-cells = <1>;
>> +        #reset-cells = <1>;
>> +    };
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 93abbb315065..4d1f4cbfd731 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -28332,6 +28332,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
>>   F:	drivers/media/i2c/tc358743*
>>   F:	include/media/i2c/tc358743.h
>>   
>> +TOSHIBA TC9564 CLOCK/RESET CONTROLLER DRIVER
>> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +M:	Alex Elder <elder@kernel.org>
>> +M:	Daniel Thompson <danielt@kernel.org>
>> +S:	Maintained
>> +F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> +F:	include/dt-bindings/clock/toshiba,tc9564.h
>> +
>>   TOSHIBA TC9564 PCI DRIVER
>>   M:	Alex Elder <elder@kernel.org>
>>   M:	Daniel Thompson <danielt@kernel.org>
>> diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
>> new file mode 100644
>> index 000000000000..7de8c8165199
>> --- /dev/null
>> +++ b/include/dt-bindings/clock/toshiba,tc9564.h
>> @@ -0,0 +1,40 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
>> +
>> +/*
>> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
>> + */
>> +
>> +#ifndef __CLOCK_TOSHIBA_TC9564_H__
>> +#define __CLOCK_TOSHIBA_TC9564_H__
>> +
>> +/* Clock IDs */
>> +
>> +#define CLOCK_I2C		0	/* critical */
> 
> Name seems a touch too generic.
> If everybody named clock this way, we would be very likely to get collision
> in the DTS.
> 
> suggest TC9564_CLK_XXX

OK, I'll follow that pattern, and will use TC9564_RST_XXX
for the resets.

>> +#define CLOCK_PCIE		1	/* critical */
>> +#define CLOCK_MSIGEN		2
>> +
>> +#define CLOCK_MAC0_TX		3
>> +#define CLOCK_MAC0_RX		4
>> +#define CLOCK_MAC0_125M		5
>> +#define CLOCK_MAC0_ALL		6
>> +
>> +#define CLOCK_MAC1_TX		7
>> +#define CLOCK_MAC1_RX		8
>> +#define CLOCK_MAC1_125M		9
>> +#define CLOCK_MAC1_ALL		10
>> +
>> +/* Reset IDs */
>> +
>> +#define RESET_I2C		0	/* critical */
>> +#define RESET_PCIE		1	/* critical */
>> +#define RESET_MSIGEN		2
>> +
>> +#define RESET_MAC0_MAC		3
>> +#define RESET_MAC0_PMA		4
>> +#define RESET_MAC0_XPCS		5
>> +
>> +#define RESET_MAC1_MAC		6
>> +#define RESET_MAC1_PMA		7
>> +#define RESET_MAC1_XPCS		8
> 
> Those ids do not belong in include/dt-bindings/clock/

I only combined them because I saw other examples of headers
under include/dt-bindings that combined both clocks and resets.

But I'll create a separate include/dt-bindings/reset header file
to contain the reset IDs.

> 
>> +
>> +#endif /* __CLOCK_TOSHIBA_TC9564_H__*/
> 
> Nit: missing space before the closing */ in the comment.

Good catch, I'll fix that too.

Thanks.

					-Alex
