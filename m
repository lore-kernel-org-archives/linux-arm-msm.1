Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941569;
	b=XVJeCFvzXAnYR7BBmyOUu6UNpnBrf/DrRse+bHOCa+Le2Jl4kRGTyadhYUQ3NcKKVHcx
	 7S2qELAoK3IQI7nhG1D5ebQ+enhuDE7PalNLCj8/9yZs5TKkWw//i0CQZUfoFdtwjoc8q
	 gZ0Jcme1HA79QRHSs7In0rICoSvqkhW9LDxW3hQLItJK6hWQf8viFDCISkq07Vq7EHJdT
	 AKzxy6G+OI2YnTbicTyXfrDHrvuFzg84cjZ7yh22s1giSLBH35qQsSdxJ0gJjWRbT3B8N
	 KEPCJe2jHgmQeLC6aCrMXDq6VcG7SNoUgci2RGgx05w7sJca8o08t+oJlkHbTsAF3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
	b=VPwg7F0cmKx8+ULIgrHSvbNCJY7pDlqMHF2iIlodZQlewslOf/fP97YTSOoI92FO8uaH
	 xrjzlS3bZjVTDK5XvlsdfGSV4o2HP0mIsxBp1Kce30mLWw7tSe0Py8veHdhgQPzDgssME
	 TKr0AYrbip0d691BfC1Pba1J+gaH8MNaW4YNG5DgDbcAlZEQe5KT/5k6E7nmx2huMX4NK
	 CHIZsTpVZaMumCH7vmbfQJBHaJB23R78Ou05EN8rQPZv1nR8jdj9g8F0flYpPrFApSxWs
	 eAmaeDeywH6PwKIjsWaX/y1Yy6+9DmBVr1NPwbhYmjpFhQ/+XeJtf86PJFQWBUjaAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B8wN1Skp;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC8B606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B8wN1Skp
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso196222f8f.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941567; x=1797546367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
        b=B8wN1SkpaC8TD5mRbc4/Pku1kxCiNQVZgUGDTdTaEeJpIupIqAPgWOhFU+6WD1iRUb
         64V8YTyAcSBm51aXwagl4RrDdypXHXnbn5M6UZoV+vwejsc9DXIuC6PlISo8KMtnJm+g
         o8BbPiX5S+VLf0UiHyUt4qcvLhpMV2ZAn+Fv0x9VWPdWRSC4yf1BaaQ8bbsAh/Lg0172
         fUqMsc5MfpgLsrQaL0aCu3pmlBymmOp33fTVcS6/8rytrIwXnZ9xj2Cpbq6/oJm/axGp
         MWc0qXNkS7qTjwmbch38nYwpSLfoBIBajTtZV8EZj3pCU0FTqP+eL9/Noz2bwGWKiTna
         jaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941567; x=1797546367;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
        b=SIJeQ+GwF7Wo/m0SA5YW6Qh/qixKcB6U8wyYA6VdbKSKPOMdMlXAN24P+3v8fdjx/4
         ohk2+8sPHcd7W/TvK+wyV6YASWDj9oA8zUv+vUYtEbPAmqNUYE/4t4msZgKvRfFvJA16
         H2B4e0zlzNQTHJ2tXtztwC+SmI7xqi2VpefyRXvfALUxwhg/8cLrgFi1fhn3udeDlTKe
         lnGPmnKa7aGnEofue7t72d3fImJ7tor71WjECOqEGgZ+YPd+VuURRKmYREaWkrdvitWI
         XjQsut2YsRKF+JRTFtnUcDDZJNwymYlOO0wzZx0sYpf1kPk0FhH4WO7S3O+54bJ3cS7U
         hMJw==
X-Forwarded-Encrypted: i=1; AL+hErHujhI1YuejpFZDGtdABx9a4IA7/syDvfnuRCJXrpw/Bw7osHWNww/EmUf7x0zSjVaLvEpA3O52JL7BkLue@vger.kernel.org
X-Gm-Message-State: AB4q+uE/TnGCx3tpCcQ0iAx3+9ml7rLCnLZkNwNhwHhyuL6/BS+TuNNj
	NbKHnTujaFT83GDhTOoi6eDJNymwqvHligrUbr2mdM2Ej+0rraZU1v6QfKqDPB3lgZI=
X-Gm-Gg: AZFdTZd8X5HjOlmvLHV4zXTv/mLGXGRLflyiqQ77lRmyEvIAqH+mczV100hZI/Pd1g/
	uUpUEjXsTZPCNoDnSor5kYBcwLKDaGaiFOkfmjNPpKbM+q1BKRvfwi2llmKXhW/sH3YXmdEatJd
	wWzHqKIciFBZVNl2TcN6bJ70lJ2zkOTU7rydMZBidqHVgTMOyQ3at+w1i0gYs2dxByPJyo78xGy
	9y3XZzQj+UOt59FbUTOHVmAJJ2NEmtCfaXq+XEPSg52KRhjIeGjIk3YCFUGZGAFUmpXeDTLK1sZ
	4RJaZtoVS6uEZhmkvTk+4IPvsr3sRgUeYTcTpn3BuXRb7ZiRaBmHvXFGz37+d+wGhMLG5szNH52
	ulxqK6YyQlXJQMSzULKQjVclmhvLx75QzBh94+C2LA+ME0UwluakvMGkYGXm00EyfHl/+0TB7Zu
	fwTEWMsBLYxO+cb3qe4DfUhBitjBQ/gtako0aYHzqJjcbkJ2NV7UJR8eTaRyhd4z6FTx6sPWJLo
	QZ7kDOumDr+4NfdTsrCiGimhy9v1H0KBYpscHrtulwTQx8ga2PxqF2GUUhhSRAuIYVL3Xhvv4d6
	P2aanVmgcqZD7jz4odETuXlla1uG394Lc8dLdv3Z
X-Received: by 2002:a05:6000:2c0c:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e33ed50aa8mr994564f8f.30.1796941566733;
        Thu, 10 Dec 2026 14:26:06 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm1119660f8f.57.2026.12.10.14.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:26:06 -0800 (PST)
Message-ID: <c03b125c-c8e6-443c-9c1a-361bf420e939@linaro.org>
Date: Thu, 10 Dec 2026 22:26:05 +0000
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
Subject: Re: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start
 of frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> Buffers are stamped from the write master done interrupt, once the frame
> has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> the time the first data byte was captured. Use the SOF time the CSID
> already computes instead, handed to the VFE the same way as the SOF
> sequence number. Hardware without SOF tracking keeps using the buf done
> time.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
