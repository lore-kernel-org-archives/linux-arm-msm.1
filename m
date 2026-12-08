Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771884;
	b=yOWC4HgW26yk0B032GZFObatBjTTjrWz+egRGm6g6V7/SQunHJlenFivw+BphZA2q4BP
	 xLbI41/SXPGd44d2D5Efj3Xa07oC0zb8lCYvXVtad7D9FYXur4xmDPbjVR7tjNp05yaf+
	 8A5f/EJdmjd6SAExoJTE1rQPyghd9nRoWkING4lT7UeCZPwcjZQjJSin9GyGrQfk3Fg+t
	 7TrMewvK+lh9b7j25/nr4GTpQz9om09nWmzkdC8HiVR6WZDHzSFOqzlAIvhwzguLxbnec
	 /fMf6kGpGCMQktuzmdT6Ed/GOFPwtudXhTsTn0GJxkC+h8RikWA7wcHlv4O7Yik8Y2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
	b=HWYbhMKDPJj7ulDKHVAK0vVjc5Sj3TnBQ3nUzTTVo8Oabx+MyXLHctzK0tkCPlt1xOfP
	 veRNeyRFnSCtSHFXD3xJ9XYvfLuG0K/aVyiKjVqF9/Zcikfkq3HsnxI85NTRReqVJUW9+
	 Rtml/5B7V0+GCx/64J3y4wjq6djHFM97r6j8VjJQ447uoBm6uX+mhDqlIwvXUv5OQpTRJ
	 wMXpPsMjTs1yFmyRRQRqBPhYag3Qu0wKOH6/oWPxtWta4Pj0F14ckR4ynv6tU0aDOblul
	 pjhaf8yr1GQ2W2oTz0b9xRWbsoUPgwQC5x9m4tNQOep31/ggyWZxdRzBQmBA24jKcFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XAFy1Oxp;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02335606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 23:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02335606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XAFy1Oxp
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3af959b569aso305431fa.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 15:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796771882; x=1797376682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
        b=XAFy1OxpDJIPEsqPjsmOX017eaF/X6Sxomdp/B0r70XLYqBBoZ3EAchG4ZY5TYk88h
         5FX0xRWqWxW6XAboDWEEoDqf7dG6arLVjipVFMvkmxTqRkcPfXaOaD324CkDGSUOyS/S
         grTUf5Vr8uoqXMTwk/FcwgVQlubHU4OgyClS4q5An8afQ2fsXXwzxIFBaiKjmEV/vJmF
         Vd/shaOj8WjBFZk8vNLV1REsh3rmCdcB2AUps94mz4To1KYpZEU9p+oEb7ntMXZxEqOw
         Wo6KEAmRFKXqUDG8m1o6q9fXndRUbK/aK03SxZvdrVZ6B0ArFn7ajJBfU3Aodt+D10X9
         aFEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771882; x=1797376682;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
        b=JxffEQtnEVDCI5iGaX2geD+E5IUBwMS13DUCs+MAoI15DPwTrbi3zca3sKSlNoQIMD
         4RUAQYIB2pizv/VF3f2DirmlYbstAOzVjA3tw8CNERzdKfuv/auZRCI09JUisMP81acd
         nFU16+pb6fms7ABoDEyrQTFfgXPLEjw+SUo+KxouzLZhke9XTSVxQd1lQKy7slKdVwwS
         byrCJTVHzLYH3BRS29CoGXc6Y1AH5lrWRnaIsU14jpHObSAAFTCLq6fpMGSqBiLt5SFi
         64qb3HcABOv4as15c9IAJcLjPR5pnx+e55tGTwTKl34E4icIEaHmDjf4bT2HmPpeD1FY
         QWDQ==
X-Gm-Message-State: AB4q+uG3k66IHftRgDpa5LZemro6i76sjRDX8rXfe2RB8pos/75sz6aD
	nlrNnUHgLCq81fskfCMRt5l+6lyniK0GW1vsgDAdY1q5Kv+GkrCZhCL6hfqp3sxBF0M=
X-Gm-Gg: AZFdTZe5Fh+agtZ8VDOHnlq5pbBQ1XA1B8iQVzA94+JkPKKAbqBB5B68Hqe8xYSTbrV
	aMmxSAH3GncT2f0eUWRQKpDHxX7l0/FdDSvQqYb6vDCLcSeIdbm3UDqciPi+4r8AEWyLpR5a38P
	DUNQBri+YOyX/zUjGvREoVxz6u+RvHPeRbIU76lMr9P0dDIPPkNH+ybrjCYlJk/Wl8LhU9zUlyR
	KuMHepJFvEJCQSHOETzeNq/72+krYPWJ9csMcnVKNVjBRTSEAG9/ouwg1OSmpoC8tatW3069+GV
	GTxwdnn7aC3i/vfElBUqXl4yB8fkE9/WjQnGCkSXLUT6ga9qyBBdOAeopXvhJStNENhagMvNU3H
	OsA/3ofFngCRAl3MuPkif1FKRmpT0k0DZlHJ0jJa9Wk9IgpuW91MW+qL7aELbdoR+ALA9DLd2tA
	8Gi7xgWOfp1EhZlYDk6QQSUPC93kjG/Bl2gEvAe1p06CB7x3tVimbgcILMKI74qaEjkAokCzmMs
	ubxRC1HVnFXOVuQcqQgE/46D4H3WbrMNieCzJ6KlKO8TkA3qaSGcRCndbKCk/OKTol8l6tp1pUs
	DdL7+IK581cUPBhtoQQ8ktDkQf4owR2LKGqwVRUmCmDELWaQnA04okGf1pgCjoFtmZJ8EPMvWW4
	zBYP81QPjwLLjOSvXkUzrWzexAlA=
X-Received: by 2002:a05:651c:e0cd:10b0:3ac:ddd5:55ee with SMTP id 38308e7fff4ca-3b0446b3a3dmr1414071fa.2.1796771882150;
        Tue, 08 Dec 2026 15:18:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045850edcsm977541fa.15.2026.12.08.15.18.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:18:01 -0800 (PST)
Message-ID: <6d351d63-f2f5-4b11-9c11-d995bdaf93a8@linaro.org>
Date: Wed, 9 Dec 2026 01:18:00 +0200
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
Subject: Re: [PATCH v4 09/10] arm64: dts: qcom: purwa-iot-evk-camera-og0va1b:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Enable the OmniVision OG0VA1B monochrome sensor via CCI on the
> Purwa IoT EVK.
> 
> The sensor is connected to CCI0 bus 0 at I2C address 0x60, and
> streams over a single D-PHY data lane on CSIPHY0. MCLK0 (GPIO96)
> provides the 19.2MHz clock and GPIO109 drives the reset line.
> AVDD and DOVDD are supplied from PM8010 L7M and L4M.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
