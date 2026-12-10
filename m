Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941644;
	b=xyzPMc1vDL1SubgTY5ucZ69FLrTQ9+XiMV23boP1zHwEGcilJM1qmTq4CQj7L7OdivLM
	 +nNLB6GPNyAIstgaP+xQxgRzEkSpdP+5JUmmJ4DeMwSMsVTXln4txSnvB19c438mHxbsi
	 DPZe9BZsFmbWhUeWX7arnODh9VWiJb0+oH4s+Kmfc/qyOH4XUPiJ4r8NLjE8KmBZeN3wB
	 MVqJyA1qaqaA9KhO4QN47bE8PLGnyqD0SwE7hFaQosAfOANm9OsRdqzhA3VfPSz/95w1i
	 NlxvTlkS7sxTCTIxYBRPps23ChRXJRKZVvlI1NpoEeISr5AGxyDc0Pqti/cN4O+t1GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
	b=2xAPDwMh5NjJkqhIEWXZiaOXBvMxE9J2XZymembJ/5V9ytkGsdvVCx3CaotgPmhoCz6O
	 ss8FLW0+z4u+vFslEDizgyHr3z9FTEIjHUY+S+Ld61ar4/6wrB4m0COY33TDtTqax962M
	 KAWwFlqPwU67xFky8usALbz+g4r4771EB0E5QJRLEP0D5Nkq6oaoFEE9RChLhEc5kV3j8
	 cpVRatzrogVpYZdwj15Qi9bPWxVqCROnEi3bz3Jh8xcf+9j6l/NE2FJdOQp6oW/zkg+hZ
	 Bg7G6jHwInr9KD080lnsyCL+lrbFY9+M8rFMXjgXAUdM+mXYDLvN/s6nk7Et/OoZqEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eXT5hbOw;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C50C606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C50C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eXT5hbOw
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so116554f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941642; x=1797546442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
        b=eXT5hbOwRRd2N/bQpuBCsLYtMQs1kejpyrk+QqSlh1k82b4wCTDPNuHVzKbW8HsHuD
         RpIJq+V4vN7+OHyzmvI79cseUSmvRXDF1S08gmcG91SfpZFG8+d1ZS58KWxdjhYGWKCr
         FdsRJ5B+ULEa3m/0/mhB83JYCYdmAMeat8tZYIMawa7VNyBfyufexR4UvB0swrUgpnpz
         BtD6srjpCBL16fRhXPWdblisnfQn9d3m2l6W6+bb1+JGVRas71EQLAbpV5XJTZyaeYd8
         qEiTa+XkjLlS/wIEaxeV5WviH9WRs4e3hlWQFieqvaIKkVwUlWOOQ7RhFqppCK9s4R84
         ZluQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941642; x=1797546442;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
        b=HApc9rr92UFFbii3AUJcrsP1dlsVdszaAj+im237ggJbuC5EoNHmyiIBUrvbZ9jmyz
         8gyK7e+JEYDTs2NWXjutnamTd4rwPlNKDECv10R80VicUyEzrJJsGjgXwhf+yQW6z+jS
         mIZ3KUrdB9XAz2Kq1LGVBp40MkiwXzmey42clikeIJph9GJkSNZV/xuFOHvsmkaXe3rE
         vIDNAVLfm5oHsNOdCanB2F0e69oaWNThEMA4pkVSSkeWjvEvrZMEjyy+VzD054fXGvD6
         /YhlGb1cmm86zf1vYrNxpe/mjJUftUVC4cue688IlixEhVyokTGfxyLX/1pFlGIA5Ycb
         Gwfg==
X-Forwarded-Encrypted: i=1; AL+hErFi3OlCO8xL4YdW30rH0TN79qRgmMJHAWr9W1qG1m7Mmk6H463/67YBeZhSjrn6he+ecpOITxBi71hi9Uw/@vger.kernel.org
X-Gm-Message-State: AB4q+uE52+NnMNpdvc6xT3lmEZBlQE/UhW62njasXA0+6apxpgIODFBH
	Mpmsvj8HSfzHFQUfrxhECJ/d/YcuGNcV6HTPw4pUGwUMD6zUIs4MOsEylw8Ss88qYUs=
X-Gm-Gg: AZFdTZcbW/XmPJGTPsMXeTphSGc8Vp7pAw0G/UoJpUNUeHXJZ6dzWBzQ2TXrYNpa9Ex
	2pvnm9sgdVkzBl+aJZA5z4tPFfxi91KetWFAyjwHWVvmTxbboCRFm6mUuTQBt7yi2//Z0J4UhPA
	i5PDANxFglnuCPFS+F3dz+Yt1o873jceOyUi3zZjkscROo4gI2DjcVAr/5439ABIjOZPgtcHvnq
	H5crIiTd6SaQiYF8ljkQ4bhyY6Sm5GdPwdlzSgNP0HgD2jbtQ7jmccLkZECER7DnJeayEX01btu
	mjs/IoBnl2kqDhTw096dBnM0ANwiy+JrUqYNc9FOeurKRItXpvnmRXJYi3Na25wn01XdyXLgiYH
	Ep7pBMuUGIbSBsukXBQ7KTs8RaN5al+M2haUEgaN3eTiKJHczRtiQlQMPXzDEkkwGpHrs7j+nH9
	tu4t8M9oI9hsOmK1PYH407PZtVXTk2O2N6+KWfryW/vBDsFy+8Bk/90AUj0pfoTvZMA0L0eA6cj
	Wr9ZNnffbW/kDU45AV7VyOkt6k/5xPSY68fPQBe6pKRf205obgovQXgbujboxTxSGl+S4ycGY0r
	cE+AAOS4d4L+4egcAHRph+JH4TWDKfI8oHHWh3F/2YV3EuEqEO4rdrJTxGQ6lic=
X-Received: by 2002:adf:e002:0:10b0:4a7:ed95:7c9f with SMTP id ffacd0b85a97d-4e33f8db6damr687031f8f.22.1796941641800;
        Thu, 10 Dec 2026 14:27:21 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm1410275f8f.36.2026.12.10.14.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:27:21 -0800 (PST)
Message-ID: <244e5656-b761-45f1-9fc2-8f595f59ba0e@linaro.org>
Date: Thu, 10 Dec 2026 22:27:20 +0000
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
Subject: Re: [PATCH v4 09/14] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> On the SoCs whose CSID can track the start of frame, the buffer
> timestamp is taken when the reception of the frame begins, not once it
> has been written out to memory. Show this to userspace with the
> V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
> offer, it is defined as the start of the exposure, which on a rolling
> shutter sensor precedes the start of the readout by the exposure time
> of the first row.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
