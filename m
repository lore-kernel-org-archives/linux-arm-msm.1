Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655089;
	b=YIzkT0A4+0NAzIY4gGTmme03d0GT8AAfWQsT3lPLgddAxVrLCfizMAubU6aLtOHS2Z2x
	 PWioaug92a7l2ijEvSwF6l7lTn0R4zTnntWTuTBcsxGdswTffkPs8PMbCzJcqhSj1y8Qt
	 KF2/5rTuVDB6FKONd+wYKg2tuzGzUE+cZIOphRyyHRoUotW/xAaypKXgt9hukMMtljipZ
	 d3aCIv9Mh39d1xS2psvHhPmt8fNhDm1+QdUqBLvVGjnRkV3T0JsM6CxPRzUkizeLEEyxg
	 x5HIoJfNIgL2sg6rlCni1s67YW8R+qADaxbLvswnhGD/u5wk4RmIBEDsuKqMY6+yfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
	b=2QH/N4O6w8OpCkb9pNu4VSzj0Q16IfXvxWkQkvyxmfKTt5AcMxA37PuJd9YIaw4BpKGN
	 GfcmXxyO5jDIwXvc9VLjEEBu/kjATuwjeCevVI6CgkD/Dr5jn7/1eRlGmM6gdWl+fmMTB
	 7+/tYMqsU1bxsdDuyGecBg3i8nf3ptD+WM2jnaAghqBS2W71Zhy49HB74ePEsQ2Pu1anq
	 kuNNUT4YhUjp16jci4jh+nQanRR9u47gmNymy6Sco09a61upWvm51jiG2E757KXwwhfuH
	 BATeEM5abJIn5DF8a3HB7Jotoafw+j+YIOsjMuiAmE/1fi/p9pIDePY+oSC9l6N0gtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eoRGy+TL;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19595606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 14:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19595606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eoRGy+TL
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949680e6d83so300626085a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 06:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796655087; x=1797259887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
        b=eoRGy+TLy7r3hRB/JtbVAhXgzOLLmP50W8YPiqqij/eoWG6unoAmhBINrHxqBHYBkk
         IodQW0kI3I724R2QuuVoPjSwCwT76Ye7nLSJEtGgm2B5QBXeOag0CSG576djMPTC9EEQ
         EO/LvCiKrxHbd+uz+rHdEnbW5OpjjzqnrRLcU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655087; x=1797259887;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
        b=xMZ2KxwMgn8QOXmoOs/87GtGT4t4C5S31iGlLz6oUfzxcbixh5YJO97alknqcjBZKL
         tM3aQnWnWvQmVXUw+j4rH9ZynN6mD/1LCirnpW/cyjzz7BCpB3EByTDlVlRNkIAOVP3m
         8iiq8gal6vvKV6aasaXQSn74P9uFry7XP5lO9OFed/VZS34ftpPYjtfRX8ckwuNtCh+0
         1bDVvB/n05PE5KPYDaRfWwfuwGVuXShoGXpAvANPYLRlKHq9VD5mGr8Au8z4RYyaYnRn
         tRkaDhb/opnb1p+k5/PXDHt6rvZZ10974IMYw2pku5n3P/DB+ebNcoKkiSJ1IMXhztP1
         cR9g==
X-Forwarded-Encrypted: i=1; AL+hErFfJFWxWZWSXwL8F4X+8PJdQb7SZdCmAxJG0FoNpTWNRwlSkL9YvHB6/WPrpIVKZo4bDT32IV3RE95s37ff@vger.kernel.org
X-Gm-Message-State: APuU4Z+htrkBE9hRNwaa3XcCkXnsVl5dq2XC57+wxMye8CxKVMqloC1J
	bPcNzMb64duQflk82aCR6DNsagbEa3COF/BdL5g/BOMSKpkvedIa7W52vIr0dFViAA==
X-Gm-Gg: AZFdTZdfQ9+LIGhWyEKu85VB/OoCfH+RzlfZIqwVZqXzeUGA5pew7jxDiqYPQOeJ9UI
	6eDd/n/7hg94FQKdlJ0t6sAAd28/suRHiWkwGcVxBqiMv+Ry/Cqt3TTKXbx4XqxpQmrIX4YRVTb
	ynPQ/HhrVy0ehy7rFn5Zcn6d+RwO0mdE46CslqTWTjQrDRRqkRCmBOgl15DIqEDRs5LS95Z1wCN
	ipVuHPwC4UIIgt8mNWhB33ch2fdi6QwKZGy3Ho80zowjKjEbBJotDjnCJa8jU6o5ZdtlDIEWKgb
	HnqH2yb2PU7YrxX9J+WQ+7j46LK+wNEiHo7ig3YRGJMkxtkyp92eQeTEs/XBu9OqrhazE7tHkXr
	HDBgHijNMY41n6G+xVuB00tQDeXUjWiJZAQcIEd2OA5JRjoJ4nfI/K9pFwKvn/572SI9bjNk7Vf
	HGTZUiWGvDJlozGAXI0UQAhRg9pz/12eMKjARpbEBH6yDyZwRQeqNokQ+/gsiNaj6bijXyzkFEp
	Yys5sLeY2ROipQz6/L5ovHb0fbZG1n1Um2kbf841cUb79HOVVzB24WN7XoGkRISlz9iDhB0TJGr
	Hc5cDweOnzZMMZsDxQYUUjewcg==
X-Received: by 2002:a05:620a:2586:b0:949:c60b:7b5a with SMTP id af79cd13be357-94a82df9013mr1506586085a.52.1796655086882;
        Mon, 07 Dec 2026 06:51:26 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id af79cd13be357-94a7f4eb49csm937164585a.30.2026.12.07.06.51.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:51:26 -0800 (PST)
Message-ID: <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
Date: Mon, 7 Dec 2026 08:51:24 -0600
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Robert IJtsma <robertijtsma@gmail.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 7:18 AM, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
>>> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
>>> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
>>> (matching the existing gpu_mem deletion).
>>
>> Why though?

Do you guys have a policy that states that unused memory regions
should remain defined even if unused?  (It doesn't matter to me;
I'm just curious.  I think the definition *exists* and the memory
is unused whether or not it says that in devicetree.)  Keeping
it defined is probably a good way to ensure nobody else tries to
use it.

>> In parallel, I found that the GPU mem region should be the same too
>> (i.e. undeleted)
> 
> Only because sc8180x-primus.dts currently defines adsp_mem as
> <0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
> 0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

That sounds like an error.  Shouldn't both of those regions be
carved out of the adsp_mem region somehow?  How does ADSP use
them?

					-Alex

> Would you prefer that I mark ipa_fw_mem status = "disabled" by default in
> sc8180x.dtsi (so boards enabling &ipa also enable &ipa_fw_mem, leaving
> sc8180x-primus.dts untouched), or simply drop the sc8180x-primus.dts hunk
> in v5 if primus's adsp_mem size is being fixed alongside gpu_mem?
> 
> Best regards,
> Robert

