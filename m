Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149370;
	b=3nRNSHBioyNqrCUO0V8qXAJ1yfoVDtBzoKYmdZjjcI1vPOBXdybkCplpX4cpQtl7NsNd
	 oHsOESaHoCxFci0t58vI7qOaDWIeHu/6/JKkip0i+7nsedCwwXgJ/9nuZtvN4V1gDbg8D
	 iQ3YgHjFkh+72YLezageyKQ5LBxrN7Gsk2RSkotGc6u4LWpZbgEBo01IuWauQt1WzIvV9
	 0XBeWRXFURlv0pY1KyrgOJO05PH85OM9kUnqtqWq/gETOOPszjLtI+BQ5kanyhNLlVIUJ
	 gR1JHAlEH9eYCqtkeRpxpDIqtEMDYKNj2wrbcRaVfHvjhMw1HQLXfPrFmipdb/keDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
	b=Ns6J7LPHFKwRLyaC5jobVnwMsrwoOXzwbyaCeeq1eKdlJQW6tnw6P8F4D97Lo7/ifXYM
	 FBPXS+sSx1ueqxXCEoOfOuUnVv/daqvMBf9ct9Ni4nGifJB3WX4lMb1blY1riihRsrSdO
	 2o5ymIbSrkjY8GAr7ezyCCdfjgKeG5IhokX7i9z2rBaHtGjvfLgQEHuqri8pJn3k8WW6a
	 DTbmGzRlAFuyteHFoX7A+z7xlP4z6zK/yp/tYEy7HidXNNDUmjRLg516A04rcSnix+9gW
	 NnZQODFzQKEiVzHM2aR/aLcUM/Mzgjk6w369m7RMzfmfoezYSkzf0LlnDjJhb0C4+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaoHUMq5;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCB9606A32C
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 18:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCB9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaoHUMq5
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5364042eecfso144906651cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149369; x=1796754169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
        b=SaoHUMq58wJqWTvqEsWFDsiBvsZNHI/WNuxQzdGa38GG84rDEZdsZMkzmXxtsTH7hL
         JYzGQxG8qks3JK4GgtF86s0NE5Uf2cKXl7E1lB4RsKdLin99ev3TbkMy3ZIcIqSl5e4m
         bV0apXjOu6slJUAeUpv9UhC5ayTSYMoKP5kRWyE+HvwPvAdXOOyTsrUORH/D69WlRohV
         vHaqXp877eKzAd9YwBe8C9NNO3ZO4+8US2Lho97UDes8WfmlZZToysw+QhMdC17Vo9QD
         gnVTnKINUz7OfyT+X868uMYHCkUpNgmPpEFOdX2JRalqM8FI5WeFrNA2ij87Xkj3OFyy
         4alA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149369; x=1796754169;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
        b=YeCxgSc1Npi18HorDTd17RHXsLuHfoYE18XmDFwJ+POmNirZ6HEHkK7gN8HTSK6W7y
         2duNovMWVKDcdrT12j++Gvrln0eDZb0CQJ31M4r3bcG86DkctCp1nR/rqGPOEp30mT2y
         bHK57A1yzr2UGGJGZKw/wdVyMbtOeU1Qda4P1igjrAVXN99JHyb3NzVc3aP6Yn+5GxWi
         gGJX4yp6iKapa8SfUVRA+Tsg5cX7Pcx2qpj5mAw2cGJmzgk8MVtgJoN+0S6yie7wwFuI
         462l6JjJ6wjPP/dyq0VEvczNnhZnPxKtgd3FmHF2boN3tPxSiBp9HdF6VWSSgjHAFo4r
         lnag==
X-Forwarded-Encrypted: i=1; AL+hErE2zq58DypV6b3KAoHGRZW/VijmEBgxfdUBq4OzIDkPIR9Tck2ETm8D+xsBm3B/iH5AWQ6o8BlNE/WHdARJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8FhkhFa8M06nNHs69bmIBujD1tcpVpu/lXTWVRRyuec3bdG+oo
	5yhxvEHN0sa+k784UHFKAUZFZgZCiBf2QtzYAz1jj/pSv2ASrx7ncAIy
X-Gm-Gg: AZFdTZcO/1MjB1O8NUPgmTGqKT3tvl68Q9FEm48bUEi8av/xqdTnFhtNIE+Uz+9sl5b
	MC0VE3a7YGfUxrZsO3zbn8XeRHYRdaRyGfJVAG4mUIrmkvWz4w0c+t0vgzxSqX3f12NmhnyCRq7
	otfBmLTTLpOR9QJ9krPM53ltx9RgbIq4kwcvmnHv4Wze4bODCLOG4M+KlvUBSg31aiCcePUDca3
	36qKkgv1vmK+/u8py/yNr8m75gGeqDhUYUhPiqKdrCAXB4LLqfdYTnVolh3xarOTzDQUNj3eX4q
	batSxRkSR0MkE6jhfpF2Qfrc9fANviqEWOgfasa7ta2sHDpJp9xpuxYX/nXpg4RYGAV9Pk/E0z1
	+YZbSNG2LFuKqmwPpyCocvyueijDAza0PmNYP/lXIleqRxKWg8d36fF7i2DwuhFPZNwAb3aSHrl
	f+4rqcTH7jygdrmcuo5feEPi31XPAz/acFsB9r735UmwTKlEiK5wmcxG2ykw+afu1nxt3AK0pRd
	pjceG8b0LiCTTMqBx+b/wI2QQlBKo/9vinDhY38nhxf0EJGOeh1c4bkLADoqQ57JSke1Vswp+Li
	4/fVVArEtTC51yBu3oPOKXVExDlTdSpd7396nBK+c95/coxtvBG6AbkxDwzooJ8na15GGqT9hhM
	497j3sBOHGyMn2pW/tCyMeTkUhM2GNFXoFafqaGc7SwGQjW+ZFr0=
X-Received: by 2002:a05:622a:2609:b0:55d:6ac2:ceef with SMTP id d75a77b69052e-55d768a3013mr717896641cf.2.1796149369213;
        Tue, 01 Dec 2026 10:22:49 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm316128391cf.9.2026.12.01.10.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:48 -0800 (PST)
Message-ID: <9fb61775-edd9-4571-a09b-65d7345e9cf2@gmail.com>
Date: Tue, 1 Dec 2026 13:22:47 -0500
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
Subject: Re: [PATCH RFC] bus: mhi: host: pci_generic: Add MBIM-mode config for
 generic SDX65
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, daleyo@gmail.com
References: <20261011-mhi-sdx65-mbim-rfc-v1-1-8089b4d33d5b@gmail.com>
 <179614425365.121678.10359650275079684909.b4-reply@b4>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <179614425365.121678.10359650275079684909.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 11:57 AM, Manivannan Sadhasivam wrote:
> On 2026-10-11 22:35 -0400, Haipeng Lin wrote:
>> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
>> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
>> firmware it ships with for Windows.

[...]

>>
> 
> We've seen similar issues with Quectel modems [1] [2] as the FW advertises
> generic Qcom IDs but implement the vendor specific config. I'm curious which
> OEM modem you've got on this machine.
> 
> But anyhow, since we started seeing these issues more often now and the OEMs are
> not willing to update the firmware, I'm reluctantly willing to have one more
> matching table for these weirdos. But that matching table should be based on
> DMI, not devicetree. Since almost all laptops are supporting DMI, a DMI match
> table would benefit both DT and ACPI host machines.
> 
> Please let me know if you can spin up a patch for that, otherwise I'll do it
> myself.
> 
> - Mani
> 
> [1] https://lore.kernel.org/mhi/ywase3lkm5iimrzyin5grb3hr36zedsvzs3p2z6z2q6532g3cq@25ibqnpmanvo
> [2] https://lore.kernel.org/mhi/20240708082132.GA5745@thinkpad

Hi Mani,

Thank you for your comment. I can make a v4 using DMI match (I did a
quick test and it could work on my Surface Pro 11 5G).

The BHI OEM PK hash on my device is
  349f6c9a 166f99e7 8b26bbd5 da9c77c4 8f9c9041 cc86e4b2
  baddb71a a8ee3be3 9ed8e04c a85789cb c14d8227 b725ee07

It is the built-in module of the Microsoft Surface Pro 11 (Snapdragon)
5G. Not sure if the Intel variants use the same modem so I will leave
those out of the DMI match patch.

Windows ships and updates the modem firmware (260519-DE-2268f6b-00197)
and over MBIM it reports manufacturer "generic" and model "0".

Thanks,
Haipeng
