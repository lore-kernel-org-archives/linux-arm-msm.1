Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315346;
	b=iTJfM8MofvpE3JIDMEANea3KKGM4mvNKPf3qdgxvgp/KvJr+zuxkAmZuYeJl756Gs5VR
	 8Mafzn+SdU8Gj9/KigFpuGsYkga4sYSsAU2P8V5GwVUXSjwVIC5xE0+5XPVceWYNq4fUm
	 ewWlrIiVEZbSRG3Bws+pLGdVxm+yRBM9Wcxjqg0RHuNdX95Mm37G9XcF/GMAyaZqQ/3P5
	 as3SL+SQ1n4WvG2yrlTkKloPSEe1tO76d3hJYd2nRbME+i/9acsVDiDxQ32wStItfJXwC
	 vpDxBBJU4M93inVNgRehXX0yEfVW+Xb0fgsthJyJLSOVKlMw8El5Po5Zzp0myQx9rKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
	b=rvldCjazI6qkzL4qof/5Sc1rrynMOcOZIQPvgp5TvFdZVyfoSen+eRAzd8ZlOnhQKRz1
	 SBEv2Tvt9H+GbLQU3d0d3ZW4nKCDPuLSQEMtxW2A1FwCNkGn1hDGG9hpP4VLbQ1OO38Tk
	 1c59SdDNhR8loRmP1N6Mt7gRcPpb5c8/yVPFxTmy3eJAUtNFpVlaM0smJbfG/RHlh2HOB
	 3xGqA6/bAFQU58Hf+VQJnPjgEF7jjTk3kQZEpwgA9NiCjyyWSb565B0TSq5Sr7PFe3Wa0
	 zhd4VEDNT/76L3FIrGJRr5mZoKPothSltYNKLVULT4L1KfVTpTfEy8x9z+zoUMUEWAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA98606A334
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA98606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4a76f63b243so906568fac.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315345; x=1796920145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=d8cu7FkYF2biEOxsKnhvYf6RGBPXqnFI49KlT9aYUjFUnsBIOwaWm7IBDK6Rim7msz
         M3gYcmbfyYVhDRxyslC7gl+qUs6W/DGehb4+sdIBF5QKV+kq2nDn4WSXWV0kb+iJDbtU
         dIzWCiNfK+gyTKWNpfpqPIqytvP78cALMgk6xapp7lp0Jfs/ru0K6BONaGlPCGysFvyo
         0ASTh+zfcL8d6DFNhWojpKPqV8VelSoobci1ErZ7VJEJsCK8iNLnqpRsKdFUIj4/6D8a
         ddABxl3Q3hUZ8q7uPs/ySbutEWbdZVt/E/cxtKSrxDlRJhSOHx3zhHeBkkDZiw6wLA9Z
         vhCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315345; x=1796920145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=WidP/ERqw9xmz+Uyzt2BeFPWcJqEQYiLWtG8CVpC8SdeK22GNUPwG0qE+6c88Jac5b
         jeIBM/5UkU2/QnMboiUwUDN9duhtGiTj9Pe9EUFDCnMLtkCchpaFXVCv/1SENOIShFkA
         3WphhPin4CdB25UclXAdeqwp0+5+07oL1NwulszcTpymMUR8HKZx99jy25w+MZZPjzvj
         KlJBLmuKCI0PcdLASahGg7DyD3cmprko1hR/jxEGA2UunCZaUGk26e91YwqfWgqN+m/Y
         EjD9bPiB9nsje27PQwUrModU1Kkf9V3a8gnjTSwHB3SA2eF2BS1faSegjbUFoJmw9YlH
         ZkzQ==
X-Forwarded-Encrypted: i=1; AL+hErFdmwWVMk1DBleDYmcHXY1b/pOQqziv2ZWt78RijaeKiMxtz4eo26dbGKKQW+6nRt2PaY2WGH7C7Nf+hmV4@vger.kernel.org
X-Gm-Message-State: APuU4Z9mJeusHMUxgmwhTLdtWiaj5Qkh9l5uSQGnqhR9dZZ741iu0DC9
	vLUHZIHLWEyy/d8t/iA+M6gG+0aKtXrUQnRXU6wiuOTT70jdMLpragwl2z95upZpwrw=
X-Gm-Gg: AZFdTZckTu0tM3va7BI9apZFANmtom3wc1mhgfVlm9y009Px3hewsT8zTh4OOp5Fg1T
	qgx8gPN3/Oar/ACGBdwKMRJ8rzLKo5GoXkvlNIdFgol6yZURZV8Dp4M3KDvB6b5SgmRMeuDsUJ4
	AHOTWEK1y6zPaEZxoHZXSPQD+MHMtm5QycxmdN176tXMItxgBBWB9V9SNwKO5+4am0cxKFK4s9H
	gaIhOsRx2TTN4mEEI1yKGByDeE7xLO4I9txOOd3R5A51DMvbpgP+2iTMarUtniihFnpWHJgh3WI
	Aq1QGNePJG6YugegJioDhIcrupczcPrq2uAwH567kMqhAILX3uvolJdz5LVtxD5+N2cp3oiy5mB
	y86MOfcwZk5oqc4PT1IVsFotXh10iMVMVDBGwWgxbTpw+FUvmVi4Cd6K1YyXd9taWudvAYupJmj
	yW6CaHn7O2OM5vFlRhtGr7kNwG0baxqwHgNY6IvbXSSD6QojNncPBO9xX7UbX3AJqN9R/WotUaI
	Au4ajzoJsSxk7EaHqdm477bwB9sfM7jT2NafWCFjlK4t8PThHq6Ve8e5mUyhvmcJ/z9XGdLO1mI
	13AZ1V6cGjPlVO9OnkroF+ewmsswUU0=
X-Received: by 2002:a05:6820:1343:b0:716:ab86:59f6 with SMTP id 006d021491bc7-71bdf4ea39cmr1448070eaf.8.1796315345391;
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Message-ID: <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:03 -0600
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
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
 <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 10:15 AM, Jerome Brunet wrote:
>> In response to patch 3 in that series, you asked:
>>
>>     Could you explain why clock PCIe and I2C that where critical
>>     in the previous version have been left out ? they are not critical
>>     anymore ?
> That question was about clocks. I honestly have no idea what a critical
> reset might be. I can only tell that providing an ID just to error out
> on it is odd.
> 
>> I explained (as I did above) that I omitted unused clocks, but agreed
>> to add these back again based on your comment.
>>
> The ID I commented on above is not a clock

OK.  So certainly on the resets, I will simply not
define the PCIE and I2C reset IDs, which means they
cannot ever get asserted.

On the clocks, I think I'd like to omit their definition
as well, rather than mark them CLK_IS_CRITICAL.  But
you suggested indicating they were critical might be
better.

Either way is fine with me, but omitting them ends up
being simpler.  Which do you prefer?

					-Alex
