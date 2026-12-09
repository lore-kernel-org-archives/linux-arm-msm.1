Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844589;
	b=EP+gd0FotaJy5sJ72Q46HZoGMc7RlCD2zqGEOYpgWDHM4Sz5b4xKFPa++WOUltAVhlPI
	 CVX45EPZ3IxJ3+m/RHwe6xQy54YXmmUTraJNaBZSdWYP+Vc4Hk2iq+4s8wh1HGaQZa4xl
	 ZdwGMBtWHFQC/TkGT2/5YFVweOp4PKSrrcFGpKqGstp32yQM4Dyd053X/5KSedngoJJxs
	 1cFnl6unpW7r2PMwfnbeLEACl5AVOD8v9+3N97mvbMymMp871MJBC9yWUD/3Kc+tL+Lq+
	 WKg6xf7SV+kn0ufCdnk7TVRjWnArzmT8dmGOo6GKntk236PqaGCc2RZSNLKgxwtDPgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
	b=Lt7emZqnI/louYzAi6hHlfVmL78on9+K81k/RITzSsYpMn3gR8FaTt320zftnZkQzcxs
	 ZYjMjlu19LMYb6eVgM+bZTvza2L0PrrIXoUwO+3am0FPJ2vOkx7e0lsvobcv/0+4YpWXu
	 KDigIdwtwVLlCj6cyAGevPJX4Unx/JAK4RjHQFwV+lO5MxO4s3yGuEw3yzeZDsQy+jcBv
	 3Flvi5k78fNYrMFatCNoZI2/uqx54IlAplt17ZBCwQ5jMpP0jWDhjk09WZDF9MsDhITAL
	 1LTz6/Rymr6Vf5Yi2mKf4SN1gb6GwlcIFSrpM5mrdOkiDejM6rYMf+2NoiTW9ahLqOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE01606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4a85c656c58so891614fac.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796844588; x=1797449388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=7UHAXOiZLWlUXp//abrEDaFrHzpYvavXtvnpFfhkH2IyAFHYWqKoYVY4RALweGmTN8
         sOI6qmAREYkXpGHwErXrwtLKcMwLIbWhHwKaW5AAkUjomm/LWJVQJw+00NyO6nnpxV7L
         1c6x8SnW8mQa75tRf4mZoCthUIDthqnr4h7kYg1ipGS9IA+gKsmh3EGhsGIDPXAjftl2
         5m6KKbxnuignBxX2Ty2IfLTptLV2p/XEVoDPsGVN2B1TsjdpHP3r8KRGyyXF9xOsEZ8m
         6iPNoOvE6B8sNR9zuQhi3CTD3d9ReLoWNqsTGXwE5KWnNc92dBpjGxhMLb3SB7fNIeUM
         eocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844588; x=1797449388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=B9WVz54Khw/nfnfk807HtuapOhivT94+MuAQK9Not/UHDlGtA4+4UAxEWLZYW3FGdT
         YYd4a2kMrxJexEJs/B7cmM1GBBTs/fkDY6T7orIxm8UATBNTrqSGwOFlCKsr9FcJauvA
         R95hWDOfgrzjw+64h/W+A/7vRM4zoKbygwD4dMKvzIuuUG65TStndnuI3dD8zJot94yR
         8AzNx/A9Jf+SW9Sy3A9SkFkMduOJnjWhWReqgxxssmTnK1JYtOxPiwwQAWF07KRJE39q
         bzaJ2+UNS30rk5cKYrRne856ZDb1bnBCCHJPydD1BiXXdwcDrlxj6hAcbFwpWKYaz0Tj
         Q/FA==
X-Forwarded-Encrypted: i=1; AL+hErEq80wrQ74odC7OQVzeSrTwetyWbcaBg94wFwHNezLVRLtyC/p2eojpO1xBUW+/o76BF3l/i7uaShrRhxxw@vger.kernel.org
X-Gm-Message-State: APuU4Z/xh9nFJtXllgpEU+ks8Oav036rrD/4zWL12PmZveeRhF4dB7sf
	LcrcCN7Mb54Jhe6LhT2n1H9IlvcY6KyZD4VzoYBy5FemLE6sL7WxN5QdjNZHli8QxVk=
X-Gm-Gg: AZFdTZc2q8bDjkyq7aCNnk2RLVAnTSgmZyaptfOaksFRPyPql6nOmmPcxO2kpbmJEp2
	h2RMU25DBjk0dDjGiCXeqBelWP6ou5NW4VFPOkUK4kagU+pzeaO3DOHMye9wTQuLHVU/m4G+vAd
	d4pFUYLg5mTfdnoWzEjtzTRTpSPyLlMU1usTAlhCDFZG8mI6r58EBOpP+9Gs/G8YF592TUrFpMt
	A2Ei32IkB1fd6trnwSBiM9AX/D+VjTrLfTbD1W7WCQYcodKjmTALOgbFd4wUEm89HWc4Lfx3pl6
	UjBHFInXl7XsgLzNc6WAvpQgfAU48O50levFfTvnJh268+bu7BbibvLQODttuLeAi5JcLcDjBMh
	kzFMtgx4oXTVYRO9qSr2Pt07h3UWPhIrhK+UyU+YlG3PFwl1tpV8RE0MROic0a4+RvR4qlYIAFb
	wulxsxadDS960DU2GVpy03k1HDA6eL7eVZ+h7V8KzSNYhl8wc9+Bh50+AHjb2wCZfsP3hSqt3Lz
	5U1ht4ZPbnXyiLZFQBZyNOsoT4E0vvDD0BIkl1t0/7oxpLcn6m2XbCawcbevlS6Ss3u8oH4ePCg
	GMrOe8FetVEDa2y1uegVv+lPiUhRoZk=
X-Received: by 2002:a05:6808:5389:b0:576:4595:983a with SMTP id 5614622812f47-57f93e731d0mr3068904b6e.28.1796844588429;
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d1b27sm2281818b6e.16.2026.12.09.11.29.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Message-ID: <28ab04f1-8d0a-407b-b4b4-a472412c8654@riscstar.com>
Date: Wed, 9 Dec 2026 13:29:46 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Bjorn Andersson <andersson@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com> <axmnPHSb35fUwQDH@zenbook>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axmnPHSb35fUwQDH@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:10 PM, Bjorn Andersson wrote:
> On Wed, Dec 09, 2026 at 08:18:36AM -0600, Alex Elder wrote:
> [..]
>> +static void reset_adev_id_free(void *data)
>> +{
>> +	unsigned int id = (unsigned int)data;
> 
> drivers/clk/clk-tc9564.c:233:27: error: cast from pointer to integer of different size [-Werror=pointer-to-int-cast]

Yes, Sashiko reported that as well and somehow I missed seeing
these in the log.

It's an easy fix, and I'm going to send it, but I already
sent v6 and v7 back-to-back today so I'm waiting until
tomorrow to try again...

Thanks.

					-Alex

> 
>> +
>> +	ida_free(&reset_ids, id);
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device; called by probe */
>> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
>> +{
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	int ret;
>> +	int id;
>> +
>> +	aux_data = devm_kzalloc_obj(dev, *aux_data);
>> +	if (!aux_data)
>> +		return -ENOMEM;
>> +	aux_data->regs = regs;
>> +
>> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
>> +	if (id < 0)
>> +		return dev_err_probe(dev, id, "failed to get reset id\n");
>> +
>> +	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> 
> drivers/clk/clk-tc9564.c:255:65: error: cast to pointer from integer of different size [-Werror=int-to-pointer-cast]
> 
> You're looking for "unsigned long" in both cases.
> 
> Regards,
> Bjorn

