Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908528;
	b=RVHIX4Prd5QRQu7c+wlLxCfdoiX4q9ogtUb23yKmu42ksBUT4FOEHGDyFV5uDmVJ2mB8
	 /bKLdnkB3YZ5mtNsxdN9r/+p1cpuOztx2fuF45h4EVg/TFxF0zl9b3NcmArKaGa6ItlI+
	 SqYukGYnlQMzqk2N9+D3V4xyatXLs1hSlbIqzG84CgnxeR3fbeUoTcDaYvgaqEAI3ml3o
	 3f0UABYxbcIau/yHu3j5oNvjIcmbe4CmNg34Y+4t/clYKMMKelrL5pOnb2fgd/MRM7Nx3
	 6AgIat9+9FYiTx6W6Uiw5eVOE3QbY01PLDPKif5FAeJ2lrkaCuN53xQw8y/a9LOTmRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
	b=jcOGqLf2zSRROdOvFYATRXCmxMe0ZJ9uRXTIveV/NqlTfNwC0cperl2Mp+eHPwdoNKII
	 Ck7On+epfHhTORM1fwxBzuYwSOOSV7Zv1TWCFsOKqpYjN+H0yCsIuL7tlIsSsnezzy1cz
	 2tKteALGHNMXujpHruYZ2ltwbNH6zYUqDhRV3I3v89qnm2HVCn+IOtiWJpViF0sMdRllY
	 gJ28IEsbfWn2wZ5UZqGtUUOEAawCh6FYfcyeXDCIvzF0Xu/FPbA+Pj0axO2K4n3Pi/frC
	 kxDowC5vpWONGqD26R86cUN1IpOz7vPmQdQH1m8tqE0WqTjsBr7MuwVi+v2HmJIT9iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVyJhImy;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF4F606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF4F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVyJhImy
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c95320a9fso33370585a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797908527; x=1798513327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
        b=fVyJhImy8boMIQLkP3Leq/UiChmq25zdB+sC9y//lYMKA6uGdIWtR7AdmVprqQgyJP
         WiOk+sJOBbgeKkM8gsS+ei1rXTZDRRLDnOl/+LrSLHbwDdTuNa0GxdaF3Bzfwczt99vi
         aVbD2ACo9JwYHhR9OX2FSS5HU3XnigvZKjucHAI+SXSS3YffKfJmK9hpjG/GWMdhwAK7
         5JgGobOFUCL6ilwpYUMN+oXdL1A6D98CvMUPPhB/jxoLodCP+gmSc3/0CAA9Qqaew025
         S27RJOOzG4kjRI5cxDFDEDWIrsHjiWJWiWrXQJtqlCCMFU+OCoXjD9g6SwTzc8oY81uL
         qHBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908527; x=1798513327;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
        b=xQlp5xSCZM7RAUMqEEekiHrQXVbwcW90zzL8xTe0E/qJZZVBPk24bV5XyHz3TgdGuA
         KmX9LlE6WGMbLBBGkEB8AXykTdFxENDeS7YeZ2C8hYaBUFFeXKVwrqDPxViP4XSEom2a
         Gf4JtOkNCtQvayH8lh8ewJ1EJUPPKfz38Qv9JZ4tnEibH/qX2Af+qPtqer0v35tV/shj
         XEA5SAKWPBW0MRvcrP0zhTK3+2EZRS098cVX3p3+HsPKVLXiTutPoy92IU1Sc57iliN1
         Z/x05E4ci1ywjdFpeTVpAmeaN34CNRcddUhUt3O0aJYAmirD0PyDmf4+Q1+WaUMh51UG
         /TJQ==
X-Forwarded-Encrypted: i=1; AL+hErHNWuQHD3gOR+qX4MK/ztLRUkIc44AzVjWvJ5D05dHUELuqPYJ4YqDwI3WWVbdgHKB90rilG0INLsaTT563@vger.kernel.org
X-Gm-Message-State: AB4q+uEHPHckMfubemXQ4b2OpXELyoyd3BSCqn+CKFeGQRhLqyTRIsRV
	qL6HA9AeMbSMHYWd49gKHhQMtpVkEh70WO6sDLpMidPNg9UqPU8wLhZh
X-Gm-Gg: AZFdTZcYp6cnuSPR1Y7hbYdaw2ad7bkPYf/A9DAvVZ7r0lP95mAJeB5uRdMNiw0VJ6A
	Fkjiys2S9Ecmd0CAQLGootbkU16IGNHCAMf5N5KvvcIklXFp6xiOr44l5VI/Q9Glci+raFnE9hh
	inF4rUVE/PV0yJqpaQoNIgIQUe/W89062mh91EDbPy0exWJD3tjJp7jIOof+cq2Hm6047uuenXV
	FpQLyxZB4MSCB1iPUYhrnbNqujoIz+BKOjUQw3mALJqIf6BSpaSb+goSlZXLs82qTZlRAKkW0CK
	su928ZC5p/QEhjj8MUB1TWcBggrZcD0UrEJYgHWaRzQrzmk8DiipdxLVhccpHoVd/c3y8ffREYS
	55+1LzjukGs1NlUCj/9pDGIWKqQCp1rRsNwnYgmTtvd9bRFm3Us1ma5CGk2LucYpM7JBDkM8W5P
	qQOfyTGDMqWRb36A3ZAM8M3nO0oWnqsxX9Jg36S0TisdJUa+VtQdt54lD3qLNtJ/kTAShxe6Th7
	MRTSlkyB+9wzOXRlx/34QsBjLRQklAuYxzhKZehy4EVECkMtQWgaVxhYe/3C75e9IjuI6tWW0Oz
	Ps9cUF//7Rhplfkag22SEP18OpeFvPo1SQ/jOExtWy8I0l64K/D7hbZ2poloraVKlqkPWIvtlJt
	i42yJzN9xaF6W/tSqwegjQs0WHhc/jTYnNURtcaR8z24XVZw9USyQxmBTXH6/Z/7pnFz6Su+aSQ
	==
X-Received: by 2002:a05:620a:7301:20b0:94a:10ce:64b4 with SMTP id af79cd13be357-95627c1ed59mr77162885a.7.1797908526599;
        Mon, 21 Dec 2026 19:02:06 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm29502016d6.23.2026.12.21.19.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 19:02:06 -0800 (PST)
Message-ID: <c76f866e-aae3-4e17-900b-528ae0cccf19@gmail.com>
Date: Mon, 21 Dec 2026 22:02:05 -0500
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and
 OLED)
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Dale Whinham <daleyo@gmail.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
 <20261207-sp11-5g-dt-v1-2-d42a76be08b5@gmail.com>
 <20261221-petite-icy-ibis-dd0e9e@quoll>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261221-petite-icy-ibis-dd0e9e@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 5:23 AM, Krzysztof Kozlowski wrote:
> On Mon, Dec 07, 2026 at 08:33:01PM -0500, Haipeng Lin wrote:
>> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
>> new file mode 100644
>> index 000000000000..dd34e7abf320
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
>> @@ -0,0 +1,13 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
>> + */
>> +
>> +#include "x1e80100-microsoft-denali-oled.dts"
>> +#include "x1-microsoft-denali-5g.dtsi"
> 
> I don't think this is manageable - final DTS is consisting of completely
> three independent paths: SoC DTSI, Denali DTSI and now this Denali 5G
> DTSI. This should be still maximum two, especially that "Denali 5G" is
> not a separate component, which would justify mapping hardware to DTSI.
> 
> Best regards,
> Krzysztof

Thank you for your feedback. v2 drops the x1-microsoft-denali-5g.dtsi
and instead the modem regulator, pcie5 supplies, and pins are now
described in x1-microsoft-denali.dtsi with status = "disabled";
(for vreg_wwan explicitly in the denali dtsi, others inherited from SoC)
and only enable in the 5G board files.

Link to v2: 
https://lore.kernel.org/lkml/20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com

Best,
Haipeng
