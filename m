Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552657;
	b=1baaswzLt3jrRK8TaXW2tzHJwOPOv9dH1Z8hU9R7EtKCn5+bc4J+ezV3jhddclAPTm3P
	 ewEsdI21Ne0wV9LLD/cwkXtWd4fjkW3NQPjgAL088cSSz0BhIi9IeQXNBurxTIPZ0SrLb
	 FxJzJVFtyUxDsA8eV5oPRKXYodiwThSnbVMLCEUicIAtwvub8mRgQwjCR6GaxXizimbuM
	 xggBTYxMgJ1IsGeZCQDuBbSxt1YDGhJMClJ4wWnJVM+prnihEOw6FGEKaYtCuZqcjlwkl
	 b/eaAp2ScCP9YNaa8ZfeUwgn/avx5llxri9SgrLxcVvU7ocgfXc/7fPykJKhUxwmwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=v8Y7f4Yp1mr0jHKW5Hr21TzbRm96rNvdmVjzobhi8eY=;
	b=Fqd8TxFgkfb8UvSM5uReWUTknmOliem5gnLeEcJ90bUmTOlusxOuYgtT9LuTkgKWNEN8
	 /IOBJ815Zef1SKuOx6QoLD6u1LGGPn1Y/B9c1Ax/Pr8g3f4722865I3KCnmElBjIQ80PY
	 8oNkfR9bSZSnr8MfnRK567K9L72knKrnhDUe45LiwmeMhI9k860pgVydH+8a+DAUQ/xCu
	 bBJKET7z1AgBSxZpofpPr3R2AhFO5JnZNgdwMMcab/FesJULExvwtcRuZSKA/D3WVYi7i
	 FRQ02UN6CaF072KlWlzaUTr2NRQvflxTCnpHXPU4NAK7WOGW5/4rFHVRMq8W5JgNswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TaNVa5LG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212A7606A6A7
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 212A7606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TaNVa5LG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1045905e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797552655; x=1798157455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8Y7f4Yp1mr0jHKW5Hr21TzbRm96rNvdmVjzobhi8eY=;
        b=TaNVa5LG8rMHhcIAuV8iB2M9XuEyJ2fVmzhjnFiaZPt9VRHvAp8EUdq+2GRfulUe2o
         kCRYnc3VjKXGRVWCTcLr66XcYYRdPjg/wqfn/r3kGrKphTrI2PBC3axtD222ST1QhOJL
         YPx2VDGmlHvkiYFBf5zWKu59PimbjdOz56Y1PN0mjyP0ONwiVBok5jutysHBc1L+AgVV
         1lmhot9lwT62P8gp371bsnEUFnsLvQaVyvBsIpeCUJN81G8+42o17ML6vcVv2LJ2A3na
         0rw8j1VWEPFeNmW5Q1DFz13hy7r2TnakY49yBt+mpkZj5L0/k9YNTSv3qP0PkrXdavJf
         30zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552655; x=1798157455;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8Y7f4Yp1mr0jHKW5Hr21TzbRm96rNvdmVjzobhi8eY=;
        b=INVG1lq4rvCEozSh7X45Vui4nEqhmRTutboXU/O5jdGYJWUToBtd7vKurw/TTE1Kqv
         8qEXLo5Wv4oSSztT+4Bcedc6Axow4TZQ6F2hoq/aVpN/be0Ll0C0cwGEsMlOHW66KUnb
         vhU9pwnQZvuXzEhqx3DDS3AM1rCz4iyqPAGcxkS8ra++Ufz8F0TGGAVu4SDSvKrc4pZ+
         rc8bQsGmZwDhE1ffHCbhf7cv0pAmkFl9mUR/AyQccOplbdyLkj/z8uYOiWk/QpA9zvAZ
         vO6g3FgEz69gIGXeqf8agmeVYtgU2smg9K7ciiCnXCWiMknNVS55/TDPdk1KzMFDlAWk
         Z0GA==
X-Forwarded-Encrypted: i=1; AL+hErEaqvo6cQviOfJ9gACgyLgnyzVQEUxpp7MBwk8fSaibmqzzUOjDbnnlx66B35ibesow6Q5iMkkN+7LMtaDH@vger.kernel.org
X-Gm-Message-State: AB4q+uG7E+/52OgHc7RM8VfKGfG1QqrMIMz6/UJ1/B1G4jP9A39m8s06
	ED+6bnqUd+dO1kRtpdWKdcXhwQCPQ95BQTzKYwOf/jCIop4GTo2+6MdZ5tF0OUVKDoQ=
X-Gm-Gg: AZFdTZdNpB/B+cbgn1Ytsnih7rc+ozSsLzx4kZsCJl/Rhd19IZFU0wbImnOB9TTXbR5
	Z4TnqkyKo1OSQRmcELPp5HcstSGuOm6QMoB6n1eZPoOgp9wOFZZqCoflcEqOo9/ijMTsyA7NpAb
	SrGiFP9+8p06lrKWU2Fa8uDcQkTRrA2iysMkvZC5yMmNvoYJGnbQKcuOyZQQlP/zUbm7t9+z7YH
	e5pPFsEtcbYyuTvtDSvCf7CkpreTnnvFm11jc4pVDzJdLp3M5xhxhx0pz3C1vGC9idqV0ZKbR7E
	9yvGC6CDuI/RHcfNDZUTBvM4H9pteGWJocmd9qQ6iyVEWiRuAyv8GF6Plz8za7M2LOA8efA8gLO
	xf3aid+SiwFi89frDA4PWjAfeYA2o754DNnPLALdOTRvmpEd1YGs2Hn3AQtc6j2HKC1GUkG3knY
	RTxBeuWadLQUfJfXv4pYKRkrKJFukvEAdY0tE5+IHqRDU3Jk0alOlwi6egK0Qzjj3mrzUk4cPcd
	kD96xBsXypjxTdOPtTLOenubZqHDA7R9lNNGJJkAbY3rt0ovj3KeHLW++mmfHPXyXp6dR8alvKy
	l4t21vv9nKTotdWaQo3LIfLCvVQSEuX2Ab0EFHafV+tLHQPy9mYcgKTGDaKxygGM
X-Received: by 2002:a7b:c441:0:b0:4bc:231a:e655 with SMTP id 5b1f17b1804b1-4bd98fec3bamr77710155e9.5.1797552655431;
        Thu, 17 Dec 2026 16:10:55 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm15047370f8f.43.2026.12.17.16.10.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:10:53 -0800 (PST)
Message-ID: <e437ea05-a3fc-44ae-a981-b88f66dc6ed7@linaro.org>
Date: Fri, 18 Dec 2026 00:10:52 +0000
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
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
Content-Language: en-GB
In-Reply-To: <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 18/12/2026 00:07, Bryan O'Donoghue wrote:
> +       regmap_read(pmic_typec_port->regmap,
> +                   pmic_typec_port->base + TYPEC_MISC_STATUS_REG,
> +                   &legacy_cable_stat);

Sorry yeah just threw that into an editor you get the idea - pull out 
the status regs on vbus or cc change - lets see if we can make sense of 
what's going on.

---
bod
