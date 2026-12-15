Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351686;
	b=kIEMGaXSTP1YXx1ketPjS57TKGVdP0IXn/ikWNhKF+XYjAXV0MW2BIaJRvD0uj7Acco4
	 uEpUF04Blcqc3/t25c/dNTikSRXTnBscKTHp6bqUd1IKxw4Q7rI8y9XxNKqWybsIUXDPP
	 7iMORuxChWq5VeTfQsRTPyP1hVG0PS+HCMBxt7S7S06ZPebfFK/Rcwtn1kd7XTGtdyY/Q
	 28c28PVaKd5kH6ECLDdzRpuNGBSW2U6Jl9pFEWX5BDYAuuC04IDhdynPX/uT7Rryd3WYH
	 fld+WQmXvzqBTtU0Ip1FZDHTub4mWYvpkQ/dQFyy8xLsiyupGj1Hvr+trzZFkFhvMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2bjVlt21xRlp3Yu+u34gMnndumGmh9ifMMw977+YnqU=;
	b=EXJaBZm6RiQB1cSgq3xrWUhsqpOaLxntH6FeZ9pNT9MFC0rjo3V4NNG2QPDErvQrBUTQ
	 5bOMMaqiYlpVmKV1tPGLniTgcKWB23PpHXZQL5uuuNQkBG2kIW5ms3X937IzR/nvnEWPY
	 ztzUzzljhk2aUl+dilDkj0kqYT2EnfnvrQWi7KEM/S/6z0IQfFax058RjYVzJcdMYJbiO
	 1OR2WdOFvx8y/EHZBYPS96m7uSCVFqqc7+a9jUBk2Zb/8xWM7vvOIeNlh0cJe4iB/eVFD
	 uJdGrA+XiIl/Z7f3eTkMeMiGJODJd8C6K4krpqjvkaEQ5iGhy2DtVS8g++kZ6iShACg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFROpxwl;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0FE606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0FE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFROpxwl
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so750993f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351684; x=1797956484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2bjVlt21xRlp3Yu+u34gMnndumGmh9ifMMw977+YnqU=;
        b=iFROpxwlrPIPWn4YtFunoM4r6eKGnr65QGeqNvm5rb3om8OpJR9CDPYJuymiKG2ti8
         nnRRI/iSBMur7qtXDHOL4kyiYuTVPJcRRuJjmeoxVksh0JN8isJ9sCDvEZuhaQdpJnkX
         85I4G6y/PPeTs2Pbq5SxLYK3Y5d36gg0AwDoVn6FXaXjTzIcTMr9RT8gksvZi6cQ8isa
         3NUxCwPv/9O4uVnwy0b16y/GLt0gxBb1C3qXGi4eZV1XW6VbF1AH+vTLHxRVELakjEMc
         b6nu+nMYJfwG91ZpafvZawUGTLiADubFSgU3ULiIE2zqtsSjQdtpv4YBHqASuZjDuVXK
         YVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351684; x=1797956484;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bjVlt21xRlp3Yu+u34gMnndumGmh9ifMMw977+YnqU=;
        b=pgujP0e5Qm6NUsZ3je7YwkaF+AHf9Kk/uqumIcYaxKIXsUUGk9SO8e8qEug+o0LH5r
         g7rO7FZBa0YxdJjyazsMsvrNZRX0JBR/CrgpBJ5h/+f6Uez1WZ7OFjlWY9AsLNkTsiuN
         BJ/Firh1ItMyUBI+YxJU9W6ksWwXL/ZK2TNBUHq0P+nZKiPT/01pdaPa104iwlB67K0K
         T1Apzrk2XLdPpf9dsGSnr+vuFapXIXgEu0n5N/tzYQnJgLApodgD/Mii795OoCn69+ek
         XnyKo+9/enOKY2Nv4+9N1WTv+qxbN2IuR+9VCHKkcO1dXhnS/Qs3eFkCr3uwyUwj2zsz
         uM/Q==
X-Forwarded-Encrypted: i=1; AL+hErEFORwh2QUjlHpGyT953F/F/xvo69WzxNtFLmHDLGU988hDChcOsUbQkTqixDg6IbFb2GCFtK/YWzEMX6Jz@vger.kernel.org
X-Gm-Message-State: AB4q+uF80C7FVbA4PX2NPk3l+UUEQn1drumYqzB2LhD87quUHRqiWVKB
	TIWHFwJKO2DTJ7XZxHIloitOF+ssbv5hF2imjeXrwNs53yOsmA3EWcO8DBPRdZMZCzc=
X-Gm-Gg: AZFdTZfllXlJJeYaOm0tVee/bUHY1MGHHrtvqwdkpfLi35cszs386+Gx1XEVVc9Q/S/
	fBand+7nJaQ4AiVQqHgBJCUiFhxYaLnV2S6fCCPnzhhEJunUYoSgxMGDGQNcBf3zBEW4TajPwuX
	0qsLVrLfuXExr5kS/f2ykmQgRHDShhVXgxXYgVcNpM+7Kug+sg7NnxuFjXNpJvUP71EdBkLAHBt
	IE/p0FSq1t8nRYtvtuK0ofIGRTmk9rKXOtWDxirw0n/qhexizKEiQgbtjLJWw52sCu2GdWC1eI5
	e15ZSNb7Anyiz9mcqwD3qKZHW2tVfkwD57YEuqDIlFKUdGwH38X355tSHq8tY60tKu2DOGn8aN8
	UTy7GGeMNFXbWNkcY6iYUSaabLFs0Gi7SpjKNcxICvdEOP/gHe5mNHab/RDHhKomM2QHFGhKaRU
	hzUvdaYI8/ssi6u04q7Aojtan4hxbbuqg56NMaUVUfKoRt/3GHtrrttqyLDS2fX8ChVx2TiioKl
	SXwuqQz2nSoW+K/8qylyJAeKUENqFKD8+KD+r4G2eV9lTzb2ubXlJKLIT0hgV6Cg1qSkmOTeFgp
	MYHp1ApS62u6fYALWYvI/eX2fCTRWQa2RWZcOf6UduLki6PbYmlrt0okBybxVZX6
X-Received: by 2002:a05:600c:c16a:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd8c058b2dmr48285555e9.0.1797351684179;
        Tue, 15 Dec 2026 08:21:24 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm1232015e9.2.2026.12.15.08.21.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:21:23 -0800 (PST)
Message-ID: <df89a6ec-0ee2-4604-a35a-fe0fca65c983@linaro.org>
Date: Tue, 15 Dec 2026 16:21:22 +0000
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
Subject: Re: [PATCH v3 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard
 Reset as Hard Reset
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
 <dedb194e606ff21520ac596c5c40e8fc29ddcd21.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <dedb194e606ff21520ac596c5c40e8fc29ddcd21.1797346316.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 15:09, Vladislav Poplavskiy wrote:
> qcom_pmic_typec_pdphy_pd_transmit_signal() selects frame type 1 for both
> TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET. Frame type 1 is Cable Reset
> (TX_CONTROL_FRAME_TYPE_CABLE_RESET, defined but unused); Hard Reset is
> frame type 0, which is also what the downstream qpnp-pdphy driver sends.

This paragraph just hurts my brain.

"qcom_pmic_typec_pdphy_pd_transmit_signal() is setting 
TX_CONTROL_FRAME_TYPE(1) aka TX_CONTROL_FRAME_TYPE_CABLE_RESET for both 
TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET.

That beaviour is incorrect only; TCPC_TX_CABLE_RESET should set 
TX_CONTROL_FRAME_TYPE_CABLE_RESET. The packet type for 
TCPC_TX_HARD_RESET is 0 therefore don't set any additional bits for 
TCPC_TX_HARD_RESET."

> Every Hard Reset therefore went out as a Cable Reset, which a source
> ignores: when SinkWaitCapTimer expired, the sink sent two "Hard Resets",
> gave up on PD and stayed at 5V. With an Apple 30W adapter on a Xiaomi
> Pad 6 (PM8150B) the adapter never cycled VBUS before this change (no
> vbus-change interrupt) and does after it.
This paragraph is fine.

> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 435e07659..07eedf280 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> @@ -199,8 +199,8 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
>   	else
>   		val |= TX_CONTROL_RETRY_COUNT(3);
>   
> -	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
> -		val |= TX_CONTROL_FRAME_TYPE(1);
> +	if (type == TCPC_TX_CABLE_RESET)
> +		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
>   
>   	ret = regmap_write(pmic_typec_pdphy->regmap,
>   			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);

---
bod
