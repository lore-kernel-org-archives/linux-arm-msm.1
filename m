Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856988;
	b=SwW4MTs7OXYpSawyRdOvbmiX8fd2IQZFEFcN2g0qob7iTUNUCjE+C7JjxxwMjsPn9hy7
	 uuiWBwDLmS2Jj0q0by8GGfYzCK52Yu26lRHTfUUVs5QwUgEmhndGO6TdLoRSMq+jv7CVG
	 l5i5rx/B6G1ml31ZH8E9yX/RXNHZCrGZXWPl7DgJnMzvp/wIdG2Lb2vskBesFr8i2x51J
	 xtPbvubNfYlXI+tay0dGwZVbSlmH353QM5RBiYK592NVYwuhmkQWxZ6BHCCFJTWaPkHx6
	 DztKRjQQzmjVXrqakCtF++r4omJg68NDUiYh3qrAAVCVSdj0FeioHFPCcGGkP52aqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
	b=4Nau+S7qzscXM8J+xI+D6nIQFcWOynWQ3Awp5nKCwybvWdAK4nzYNWwuAsTKVhM5XOnE
	 ZSgu//9TBc5T4A5X5MdgjUcFJeFdbFAKgtiVn5xPpkBnAVZ6qn2SLUh4gHiokzvUu+b4c
	 UynJzDk7GSBaXMOyfGfDLiePIn34cedY6NeiQ83moKBbEm8Pb6OoA7l5Yo26niPmg9sWH
	 jaR6tvRIJNIpE9fYJVT8RLWkyJlvimX6OSRybDaqC2pLmRdrzgeNvaDbSV+WPgH5rspah
	 7KXPXdiuG7xihvS5UGN4U89B82GfJoQu+gZOQorR8sy/FYYgk8IBsyw97CAXQ9cAR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ImTd1dq3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DCE606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DCE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ImTd1dq3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3166273f8f.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797856986; x=1798461786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
        b=ImTd1dq3I5wTj1SI0DauhCDFPnXsg+QjvYVl1zMLabFKWRyRLN+p9WMXjiZ7tvxbf3
         01je7fppynhR3Pq63Jh/qir/t7QGg0zjxhXspWmkbaam/euJstpeNRQ3KwSI88uPMhAF
         tAPAp8A/HQcgEpqGKkBqOruAOEwPQXfvhRr2Bq3bDKIPEa4xiT42HWjgN8xXgFdO2kz+
         +YthR2x8+uJRZy+Ov/BkipOvK7BS6gYU9+5Usc5O6veasE+tadtWpYTdNiz/EuwZOloq
         WtEctWBwiyVBe1ZJDN5C1FR4LeijMsDKaEB9JdGsBusyv90KyWVbXBIirhYcx0MpwE7K
         y97A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856986; x=1798461786;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
        b=YFGNuXTlchvTW8WBnZAvCSMpH28sqFqqGi7q4pk596GSJK6aDfBxQGxngyhI4GPQT3
         GAbdvkQZpTtDMEjv/CEdB4bSVSPBJZ+KvPoe6I1IHyalDwZSTLGCG1yT6Nt0xDPct8Fg
         cDSP7U6gd43RwZS8/gLqUw3XvLGTISeR435+/my72RyLntpyEOHHoCLiL9VYhP9Evf7G
         q5g/wvcltGrpKvp9o6t1oaKcHk/7UoAbhEtsFSmTV6+pDXymzS+lgMDVbe/9mAJWL+i+
         sXPtLKlehFEFLDIuZLvLcm5azxBqUQzw6tC5dz485Ha05KSgojLjOb7TT49b90Ndkcqf
         LKpw==
X-Gm-Message-State: AB4q+uHWiYN9WWVVyWA5lYY7afAwQ4X5pliFEGSwgrNuWvXD4Qf0pFY2
	LX5Bc6a6zhCqJ5LMHq7HM52SZqNNsL1KGCf5FUAJhbG2w0EUEd2Pi2LdAtAclWYPL7M=
X-Gm-Gg: AZFdTZfcfQYuzVI9mtXFvbrSao09+X1VV4cca1hlTTT0XBQKhQpVHsmu4Vwuez2doVu
	JUkJdLonVZBRjHtMolsIVW0YhXd+j32CNqLMXT3+3HwzAk5mgnil8eBflPymgPp1VM+KwpMzQCL
	8eBnNB3peKRh21reMiPAaz7a7X80/ZOvI2t/1rtcphmLZxhWfcW6N96jztcv88AuTM4cV8cReny
	oCJcu8+9GWXesYENkiFPgctxxfj4ogxe2zmRBNtQ1wUU6BG4NKixAqxLsaUy4WyjsTDqyFHwqyo
	h4Pqh6a2Tn9axGmGSm1KHe3yWRvu7KogutGb8Xpy7oe+Fh0zLWlE/7KnBwwxvFIB7GgcUjYcVHU
	wMrOtddvnb/fzZthLbZyTWT95t9Biji1NZHj6cvECQHVmvYznJ3FUwqhrBAKaSkq6+LIwRpoSDz
	XfZMzExafaX80Qo0hNvhEy/mqSGsVkbecWx2ObAUpqz/N6Jn5Dxssm+zS1GNL+SXBY4UncOyf/2
	iJ9Q+TOAwQcFaiBugnURihMDX5JYLlFubjCkE3P/Pqp0jSMJyIJ+FM8z5t2BkZYONeqoil1hUO6
	HxcG8BQy7IEk6YNhQp+kBcixXAaGXl6IEhlBWr3hRmVKRnqOQpgeKK7PrRjvJw==
X-Received: by 2002:a5d:5849:0:b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4ef71653de8mr9983414f8f.2.1797856986243;
        Mon, 21 Dec 2026 04:43:06 -0800 (PST)
Received: from [192.168.0.167] ([64.43.146.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm15995571f8f.44.2026.12.21.04.43.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:43:05 -0800 (PST)
Message-ID: <707e595b-ce25-4751-a591-4833a87d84bc@linaro.org>
Date: Mon, 21 Dec 2026 12:43:04 +0000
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
Subject: Re: [PATCH 2/9] arm64: dts: qcom: hawi: Add CCI definitions for Hawi
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <Mdtv3yGVJjY3p3pXn48x6R7G7SEPsWpmbzHxZoO8oL4HYqvqZQ-4P_5taIopYcEw3xFza08R8xwhhtuwZQDn0g==@protonmail.internalid>
 <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 12:08, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Qualcomm Hawi SoC has three Camera Control Interface (CCI). Each
> controller contains two I2C hosts.
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
