Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320773;
	b=0Baubc0k5t8hF+zptcuPJNuuznFFpewL7QHL0H65D2ixOuOBD9PKrL+yZIsM9xKPlkK8
	 7iN2zPTNyOsvMRHX34Du7u3/BEbLG38owlyTRnBal/tY75WH2hQ0SQf4AUydzE4MBHhIQ
	 lI4tVJ1/UytS2gAFtSWKl7laUpB7dzhfYZMdDALOb7eFsBIRQ0gc24hW67KNrjjnZIHcG
	 5mbibOL+zLOdOVvScmrp5dfX4HRERR7ERvW59V87bZCroDzwjomo/Q0pz2a2NRs68umKN
	 v5Asce7sj2HpaKBklgBCJE4z3PkzyMTSt3zgp0kAMJS8tVCi2Wnp+ezx2knNCjq1i3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
	b=MschpqTNWUAa5XM6gD90w95NB5NzaT5SojqOyYYxym7jQA3o0SqxhT4ddGkWOFlXdc6z
	 OmxzgeKXFIcr0vmwmJQNt65CGOJZWUCXmdScroKYXjC056y7Yg3YeITBLHozfU3ErOpNq
	 QEAtZzAxKuo1Ou/qnam2u7BaYN4hJkc1Vux6VoqMqqHV/Tc4XlGg9M1txQr4DL9fekVe0
	 nodTVPlEOolzy7piW2D5kGgIR0CjE8CL2T5ITmLao0c95NA7rSTzGIeLqsbbvBwru7m53
	 FiCRv/7zDjy7zuWzAPjKWuhyJZrsuoR4GYCazOSGuIUAhSghU9SaoG2O6H8Qosy4V7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5aTMauJo;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57743606A68B
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 17:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57743606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5aTMauJo
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-833e671ee9fso119294a34.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796320772; x=1796925572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
        b=5aTMauJoF3Bin7m8DNuGzox/CGZoqxO29j5FTfzPwdHTbFXfEpf4BNl5IVLsa5c3PG
         UiaskIr7GmjEiF3J/v6Zn0kYbyVCe7ty1N+NQ7wvBDG4vAlbv8P0Vq5qcwcXlmZL8C2y
         G9szsx1BIFf6+574cAGVJkdp9MmtWs6SO1e1qmSsHzmAwjbspMHPMHqgVV7Fr7NNGf3a
         fQLyt9S/bHOS+/8Ee4/uM+8sK6BfaZbRfUJ0WzA0oZUdvngbBjwQh1GOXvkRBh1uvKkY
         92GljMT6HCb6eoBFrETQDSVC98PpY1bRibwumuMtZ+8PO7OrbDKbV09ywjGksp7s8zrO
         BOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320772; x=1796925572;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
        b=KwGiFaQNeHssfvoZ7QQQPzhfDhr1z91TURWCjLAdVigIQcdZeyKxtV3hNPXKqgFTyb
         SApyM2t1XZAYgF2OhVSa4anLl4oOtcMKtUNXw8t0YKdi4jYRbYpWdb/pCdGjfa0yY/RO
         d5UsLxF1qJ6ib/IepS9EFwVI7wDLo/rr27H2Vmn+KFy0j5scE0tbidaFp3B+929KrK0m
         qLNHo2B6bRzvwpOhTvN7FwMFgvlSc+M5waFFIKNZh6xEsQaeVyAA3bFlZ2r7E1nh2TUT
         OckKU2xCLBHzNy6iu17quVTUN/5vUXJMi2/vwQjGgFKshhLb/q0G7WWuF1LYNPBXdH1l
         uo4A==
X-Forwarded-Encrypted: i=1; AL+hErFKEVL8G0fkA59O9YUmI9ng9baC1s0/IwhHhD97Yl72VA0ttMZK8e4QmELJ8st1bBFrpidRBDQitc50sjKZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8PGm4t70Y+cw/QtBWaC1tq75DleF71y5ffeGyDSaSBLRYfDupW
	k33Z9tRM5HCnMwWzP4G3j31dALMy+NK9ss1cKuIhx5Ff4xh/gbjBctuyZUrL6xLSsXc=
X-Gm-Gg: AZFdTZfhCLxt+pMdybEOqnakiJztB/YCvnKHto8nTQeiH071HcyRM4jFdXFdqenPBEJ
	ghTlQ7U6nwRv83oSLvElvDPCxcSHx0BzxxkppKWnJ5InImNL/HKBFPsKCkp6OxidKJuo0jDn7k5
	iqDs1rEwXZIsaV2S/cL87sznUMUHSGVUpjZFtgdMnz1VKkVOt0TwBtJZ50phC4bws03XAOSrtFy
	3+QU+Yr4/+WZ2aZN6URpRrc8LIl0u9c8mClw58+ZtahFe7p/PUJGd+3ufZ5JhT6rhDRQd4YXn5J
	WuO30+qMebSbNLoj7qSmO8slSPYVgesIJLWoegBpb8ZodPq1A1xJHt45Br8okGsUHlRyPrCQ2Bi
	lY2XDw1OxwmIKY7AgJRIlmMZOdIvtWPGrX23FGoI3LdpIybbj27kv3kmIpc3QjtYtfLpjqwn6wj
	UmX0riquyofVR9Phq1YXEKwleOz50zJruVJX8srVXVsNdKFryihm/5ZGvWcU6l49xPgnX5zScQ2
	SaKw2HQOtiV7eo7Jls6yqAf9uz1VCQsJBguzR3ss68kOD5hIhwlrQOChwrdNhT4jEGmDWJKcu+h
	noN6qc9ypoCZUebUKJ9Z/J2veshkKVs=
X-Received: by 2002:a05:6830:2b13:b0:862:b4c2:d173 with SMTP id 46e09a7af769-863159c5830mr43952041a34.31.1796320772308;
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690f53dsm32831942a34.19.2026.12.03.09.59.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Message-ID: <a09adc5d-2c1e-4257-99f1-ed8c8c1cccb7@riscstar.com>
Date: Thu, 3 Dec 2026 11:59:30 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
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
 <20261201160810.2422466-3-elder@riscstar.com>
 <179630594987.3767986.3213089189763552642.b4-review@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630594987.3767986.3213089189763552642.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:52 AM, Jerome Brunet wrote:
>> +static const struct fixed_init fixed_init[] = {
>> +	[TC9564_CLK_312_5M] = {
>> +		.name = "312.5MHz",
>> +		.div = 4,
>> +	},
>> +	[TC9564_CLK_250M] = {
>> +		.name = "250MHz",
>> +		.div = 5,
>> +	},
>> +	[TC9564_CLK_125M] = {
>> +		.name = "125MHz",
>> +		.div = 10,
>> +	},
>> +	[TC9564_CLK_62_5M] = {
>> +		.name = "62.5MHz",
>> +		.div = 20,
> I've already commented on way to make a onecell here
> If you need to iterate per type, keep those table
> just add
> 		.id = <TC9564_WHATEVER_IT_IS_DT_BINDINGS>
> 
> and fill the right index of the provider table with it

Each fixed clock has a unique rate.

The gate clocks, each of which has a fixed clock as parent,
looks up its parent's clk_hw pointer by scanning the
registered fixed clocks and finding the one that has the
rate they want.

I therefore no longer define special IDs for the fixed clocks
(like TC9564_CLK_250M).  The fixed clock initialization array
is not indexed, and entries do not need to specify an ID.

If we someday get a clock tree that indicates the clocks
are derived another way, this can be change.

					-Alex
