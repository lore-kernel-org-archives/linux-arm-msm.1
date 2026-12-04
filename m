Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401728;
	b=Zxrldn975hIppoMMZCyakoMcEfmgjva0BkmRwBAddp8qLfJmeSa+0VDY/woCzwVS0pMV
	 +rcPkyHJGpnnCR4dA2DortRcKF1wTakga28kXrZ7NiQOHOytXre3LMpJan4eYB2W6RHjL
	 H7VGH3oJcOBjgo7UGupoZDtZc9WXhRYuFV9lL6kwI4RQuNJwbnnZw/jB9zZtEyxCLNP03
	 QfTYCkcw2fauCoYuH9fwxoXVVD7cA+OQJgV130FmEgT8pLa0nhLRcuese4qnOWDaSmR9L
	 gH9AlUMx5dcHLAuS0qGbOSVRwDkM/4BUA8M1Bp2Tl2qVelDjhObAa0gjIBqxLAsOUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
	b=RLfNzIIx5wZdi0joXHJUYXAAN5uiyY0gsYUU3Oh21G8xVpp85KySWdJU5081ELh5wduW
	 ZAjO+1iYt9Zfzw3DrsSj9deo766sIhVx5uUHMOiEiI9qXHRyTqsegQTrArpdLKvzgWasW
	 qMIccPLU/HOZAjJm/xdxmzQPpiSe+et8j1/RfFs7VQST0+gZIMao+ue9n81St+J/xJYAE
	 Sjh8b36PjVyOVLFwNlHovv5HrtdIdQphS4Vm+xvnLMlcDDTT/Xvva8kf2n4ZT4XEvPUZF
	 31BmBJTORvhY6GQEQ8svgp+q26EMoEzO7hBSPBBhOAWbbjs2pzvvlY/o3OBPocSBulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE5C606A33C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 16:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE5C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4b94bb43008so150982b6e.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 08:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796401726; x=1797006526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=JhgDve+T09ZtXbiNsJ1gUe3fovf19CaXrOmElka46fxFpQnqNClX8hPsy5zQ+LeqFh
         GoqCgF3xvA6EK1PMZiPotsDJRXOlutT2AhlYrzejlrKhGjGEduGP6k34Jvbk2jB4rdGC
         mqX9sfMwI+fHFvaNtfNQ7+QScIMPR5mNFYHQ/GjsN5Qr1tqaLcyYpf57Q20yO/tb7SzQ
         /54tqn3Lp3YCg82pOSBgQnYdGDTD1U1ujCRsUkM3EPfAaHRsXVJ+s7uDNwbkR8DZDp8z
         M/nGcUFqYx6GVDW41gLr8lbWvMLJtItv1Peu/n9WAmv9MMnkVx6RlFQZ4N9uwH+lAPA3
         ERPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401726; x=1797006526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=VAoebfftC0QS/oTA/0zoJgYG9cQ3k0Pdl8Lsn53uYb2yYluhylvazFg2DnXVCZZ3eJ
         dfTtOCyUOlad9gBznGrFUY7nRCC/4eTIiAU9uLhWVRKJwpelQdkyswqE+voZZZNQ8ssB
         ZSz/VnuOEIOrDUvel5eMGN/wMEp69xbw7tnqxeNXnp9QrJ/PB7GIf45lFwgRoOqIxLQI
         0w5REfB8E/MLgdUKYgwmh0L9vxa1cKsN8spS9Jb8dHRTowAtln0bNeFhwEnY8BvSkTDp
         cvky6lXF3l31/SHQW/jvFpEzN2aDZTd5mvwPtyoRttq5l9MLlJSzHinqFFqhqEKLGEDE
         fcIQ==
X-Forwarded-Encrypted: i=1; AL+hErHvFYMw7FxEat3ih5Tq9zQ4HCBlBRKyfEvLWDtFdvEYPNfyGmLdPwa/0UTFwEYOIifEfDHRoQii45nzZNh8@vger.kernel.org
X-Gm-Message-State: APuU4Z+DNY80jqODM/N+GmRC52PFuEex4Y2497OeazABpUgjmVE1BC7C
	bW2uO6l2wy0wsJDUdDngk75pUPCSWt6pxXxPJ2jSrkP1k/PAxL18z6ZAOUfj1aL3vFw=
X-Gm-Gg: AZFdTZef6OUmS5638Dve04qaIWE7wqYQPNNi5GczB6aRQwDA63ywTGK5/+bcuafbHQx
	O636M5DyMRNZAXxIO1d9lU7Xy9aWR5Dmw4jD1dwJgmn77SeJzVvRS6HqboOETZm5ZoZ3C2A8NKM
	5GXnAwIRvCVK9YhvlvQlxV+d1r9WcYhh69LqjDERzWK36fm/drIhO3z8XhHFt8GGn87QZM0zs3e
	O9YCCS2XkvCGape83KaLENjR38NhJ86qsyAjXib2BjZt0F/8/YLooz+MpW5K0TDoO8nwyjm8NOP
	m6bI1kVyPCwjcLZ6Q5JgDk0VZYuidShYfSeh4eaa84jLSH6398Cof4T3WN6A5MT4Ij4Mjhb6QNA
	8u5OxeEWSxLRUlqkqrVB4d32IWC7x5WmyXXM+olvGqopsEK0ZoCGY8cneKKAxy7idH5PbsQ/wx5
	K9NaENkraknUxQu0pO1b1phYQayvlYgBTOguhSFEKocbBQmoS8XxFV9Jr6108mHL7RiX1/b/TJl
	XErH1mKUG2mOosOoqguNAjC9HiLa6oHKclQ3/mGdcbjqykEnf3ksFeNakI4mTTvcZz+cwEfnfx6
	ScVaLmmsHMnE5JV0zjAQpemtkgz9Vz0=
X-Received: by 2002:a05:6808:5396:b0:4e5:2f2e:45b4 with SMTP id 5614622812f47-57f20740688mr2514489b6e.21.1796401726082;
        Fri, 04 Dec 2026 08:28:46 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f11csm1799336fac.4.2026.12.04.08.28.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:28:45 -0800 (PST)
Message-ID: <55bd0749-28ac-4dc8-8cd1-ccdc954001a7@riscstar.com>
Date: Fri, 4 Dec 2026 10:28:44 -0600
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
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: Rob Herring <robh@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <20261204131625.GA2353294-robh@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261204131625.GA2353294-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 7:16 AM, Rob Herring wrote:
> On Tue, Dec 01, 2026 at 10:08:06AM -0600, Alex Elder wrote:
>> Define the binding for the clock and reset controller present in the
>> Toshiba TC9564 SoC.
>>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v4: - Reset IDs are now defined in a separate header file
>>      - Clock and reset ID symbols now have a "TC9564_" prefix.
>>      - A missing space in a guard #endif has been added
>>
>>   .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>>   MAINTAINERS                                   | 15 ++++
>>   include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>>   include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>>   4 files changed, 139 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>>   create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>>   create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
>>
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 0000000000000..0f55d18c61193
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> @@ -0,0 +1,74 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 Clock and Reset Controllers
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Alex Elder <elder@kernel.org>
>> +  - Daniel Thompson <danielt@kernel.org>
>> +
>> +description:
> 
> Paragraphs need '>' modifier to be preserved.

I will add that.

> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Thank you very much.

					-Alex
