Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855018;
	b=zl9wdBlvUq37nzxaJNUWAvIU4eBu9Er5Z379LBYUoljMGPR/DaYKR92lou0yppKDcFkw
	 4KRVHGfI0eedf1N/eQWMguFr9tEtu7i+Eg1wPfxb9YKNJmvshNI8f23vz1YrN1K9ylrxJ
	 sJ+OYfIZFacjxt45iLXhkxk1oINIkO65JGHfKuV0Ivg82OV5yDZsIBAKkRz3JltYWuUFa
	 NvUodGsp87NXr72Htbfq7NBHSKbS45bCiPIs0pfwefupmKlyAsFQmHgpz+rBqYYBp2fEc
	 MDdQizYpcuNk/KTALQz52zoPR9TU8nGdYFZe2kyyNdB+Y+Py/VXyWngk0iNQq6mSLFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
	b=hQicIReVluRJkysJHKoMshWaA75FZVW/zuFhEqmV9K89a7cse1gDmwLcWXrfNUHyOg38
	 0QuuK1wpZuD4ofgfOFTWDYRWKNoYT/cZEvYqJdo1x5PPltptoXo/tnFDyM4dlaPdBm85a
	 wI58DFmHX9A4RBtG8RFgY8QAjKYMkrwfxrWLNpM1u0vyuMD3hRgruDU+1MNAPhn8Iaop2
	 IXXVsz86Z/2D+vP/ggyGSYpueZ2UJji9xqLCm0D/6NZ1m5hIc4xm0d8avQd5dVZBFrtl5
	 7Pyr8Kbr/hTUb3VAKVMk0cz62q3kruUtXHSiS1RDEk+7aQJYmTcowhCZ0+TBjK8WIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wNV+ChAt;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EF9606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EF9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wNV+ChAt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso10308945e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796855015; x=1797459815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
        b=wNV+ChAt/NZGvbyAoQZJiGPll0lZrljUp0k76Bh1KgE/mLzbyIwSfJWnzPlkuhgpzl
         ZTVZisPXFPbeB+TBGWvZFm0DaogyYeYFigTExDjfcc0Oiz4q0ESimxySM06r8TQFr8HS
         iGnJLDzIj/OujAv8Sm4t3a2N+kdpabRV41MVF34xfQlmEyseSFvvhefHmbVtY1FOL49+
         Oz0yZqOqw70YCoe5IOkp7740A/gQibiJ1A8LX8A8rIITZ33eKrSjHAxkr7ROISSnzdlv
         MnvIeNH8I5B4A9d0WDmovNpU2H0pXXylSD52WLgymeD71W7mPny7jV2k0m37IrPk5NYF
         8jIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855015; x=1797459815;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
        b=p957qoPqi2qWCoZ3kxXPlBNt8KH7lIScH+IGtNX6ubjDGV3Ke1r6UQa35ltj8ErMW9
         ZEzJWLQf8fwm0us4U49hY9JiRW4i7cVkHMPkQk9Q5rMyQrN4Psi5PdPM62HXzspwihPY
         LW3Fxxtcm+Bh/JKArNTtttqjBBQbebBOYm4uGvM8q/Sno0OMsOR69LV+iZeQ6jaNmLRj
         VyTUIJNKV+PPmfXVJe8qHlVPVNT185GzSF1blWlKgs02l9X3V7rH0YYKXjs1MFU/4bPq
         7lMVqQiU2MCEDXY9R/Cwtf4n1zTZT36x79xJeZtVVmxWUk8xtjbP3pUbi6doOjRX9ZCv
         bo1Q==
X-Forwarded-Encrypted: i=1; AL+hErE0UtrKWjQ+cbeKmAIV2TdMvKK5yiXpD220HZc/G+ZzRyxA/HmU0F4Xc6YM9E+UoyAx67BNKfSi2oZdI9wx@vger.kernel.org
X-Gm-Message-State: APuU4Z9pqVjvG9q2d4NDeWd39V0+INEmdebN3S+bMCl+i3H2MiK0oMDQ
	zV4ADeHR9wwm/BVUbhYjX7np/oulgxBS7XJvW9B0+tEG6doK7up2hhwi1tfgu39JL8s=
X-Gm-Gg: AZFdTZcA1PS4IKhX2EaDPHU441wXui5ieuqROutMAV78zzXOODTVNeo++zs4XFf2Pv6
	U6/6FvuqDNxVEaIhYZg8pmcRq3ny8kL8MGwXst2eSh6qnNUAjNevOkYeGA6HP0PtyQxWp8b05r5
	tLoUJw84MwAKb6ng1g6BWYMlB34nsaaiJzeAjsyQ/deqgJjQzgHsb7KC6YZ8/Mhp4D1Zz/BiHVA
	fZsLsN3AsxE5l6f5vREupluJHsQHkMA43V5R6Ejnk17Yn9MFr46dyjDirAAXFgogemMFP3PjoIc
	wM6sLrHIYGYwNNE/IRfheDoooJQBSeHKQlsjoZmg/dw/1ywXqXDqobOg+W12i549x6q3JYUjhqY
	+KTM3dc20shBbCSwk1BmLP/2q9HvIJoFaeGyew/jTPIIli214cBRJaKeO0v8XKW+tPmv5q8lDoo
	LBkTjkfIQIo5e6X5/KaDAOdT2rVQmz67A0/thR6eupPlmE3khwTloB+zwEdsU/OsQlb6JH6Cx1p
	wftMLRCGcE0upqPpm7jWeI65CbBYRi3CJuZa00D9u5sVB3sPbs8u4W3/V25TpD7G7XUTpo7VpTw
	UU+lbak1VsY4Q/Fd6N+/3ZPMcVwUVy9wGxwCigXGOw==
X-Received: by 2002:a05:600c:1e22:b0:4bb:e7b4:31e5 with SMTP id 5b1f17b1804b1-4bc0ed3bbfdmr73783975e9.9.1796855014806;
        Wed, 09 Dec 2026 14:23:34 -0800 (PST)
Received: from [192.168.0.167] ([109.77.105.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm5716735e9.2.2026.12.09.14.23.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 14:23:34 -0800 (PST)
Message-ID: <cd7d1ec2-79bb-4f1b-bfa7-3490b4f3756d@linaro.org>
Date: Wed, 9 Dec 2026 22:23:32 +0000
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
Subject: Re: [PATCH 1/5] media: iris: give the gen1 encoder the visible frame
 size
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <-_DfkPJ5NFejYj3Qot4m1VZI8zhsas87Z9dTRc6kkHojOZZZ9cQBsVNeviTnZ5D31cBaxN-zWmGDnS9lx6vDzA==@protonmail.internalid>
 <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 23:09, Dmitry Baryshkov wrote:
> On HFI gen1 the encoder input and output resolutions are set to the
> aligned format sizes, so a 1280x720 stream comes out as 1280x736 even
> after userspace crops it to 720 lines with S_SELECTION: the firmware
> encodes the whole aligned buffer, padding included. Formats whose
> aligned height differs from the output alignment break completely: the
> firmware does not scale up, and with a 720-line QC10C input against a
> 736-line output it returns empty bitstream buffers.
> 
> Pass the cropped frame size, limited to the raw size, as the input
> resolution, and the same size as the output resolution unless scaling
> was requested, as the venus driver does for the same firmware
> interface. The padded layout is already described to the firmware by
> the plane stride and scanlines.
> 
> Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
> Signed-off-by: Dmitry Baryshkov<dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
