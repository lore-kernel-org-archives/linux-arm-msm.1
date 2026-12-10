Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941489;
	b=gpmhAUopbQIL3dwph0k6OJ7BCXx2+cfhp3gmowffUG2PE/6JC5pLzAoNwMr+waZjmI1I
	 HQYJ0rodddlbzRCX8Ra3g/lx33TQOas1iWoSDb30rNAWwcoOzb522zdffCq1LkJsLXWO4
	 Sj8NXUAC274tPhP9rZMjg7mYnW8sRG0ywJrBAoH/5cz0FQPjYATgmXwqPenaEe2cPe50Q
	 AJv/zHDCnEZTDuFgr5Z19Vu9i669XoQaa3Cnc8RWzd/IQIX7HHxfkyfvkfHvb/BKRoYhO
	 0SwKR+kAywgXbU/ZZDDXFs9pGoJHZcf/JyhwVZ86GhrZT+3D9DPbeNUmrZ1VUb3iPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
	b=m9vdHKQikQqxAahGCYJpB30Ozoio6McjWnZDSEqTTPJk9sjW6fFw75JUD5vSskEqo/u8
	 VHMiryTvNerSvrkObTTp90EGYQTYG5uKUNJ+jZZetiaNqaZoZH/VK9MlN081+8G4xusP5
	 lUpt2cfHsJY+0Eg9xHKDY3NX3565czzM7mSSeWc1zPBO6frE+N46WOKmK2l4IlZKpbU0w
	 40M29WUc2HYkv4ID0RXRLlxIPUQ9+W8oCPniP5Z/d4UTAXCBY1MJ3snZGP1eRQGTF4zzT
	 iVI/kf7N7tZcKMTKPNqj33A+PV3X+2dZxoNudwrKjApEclOOU096OuF90BDGN9MGnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oo9Q4UIp;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3586A606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3586A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oo9Q4UIp
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a42b34e930so182551f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941487; x=1797546287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
        b=oo9Q4UIpPiynWMrJvVXfBvCcqIx8HenSl6cDCC4jwVWRmmZe3o7YAUgfB9bGazdP2D
         nOf+07CiAUgIcVPrM4+hRMe9Ly9xHkgCA4nhg9qobWsHBFDt438YjJwdtaMAYx/jIfsm
         DfNfBt2gPKu3nFojLGOXl1WYZU4Knxk2VZLw49ozg2oN4ox3ZIA0nKGOVAMliRPczvv/
         X13rVZbwKbsKGKC0udxVuWvQvgp6Luk0vajXiKI7TEawUjDrRFkIWDl887oIQxbwTX9q
         +mF5EhapP7J36R/jlVfts6jZzvqPp0nPPKNFDVGZjBNvuOuPpz3ir/2HMsAdLO1cJi6I
         q3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941487; x=1797546287;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
        b=YpjF7XJnNURBCwGKi9jW9ctj33SZ0VwFMHWG78aDM8yImPbDpmoTjD1kpeeuGqaqNq
         ubg4QzBDQgj019qq0BQt/RWJ6YecOGY3TTuY6QEB//BP24SMiAjrCiCLXv8Fw6NE1Yrx
         QEu9ZfeTookgzZVH6TKwt0Iz9U7sjyNwmV3n6QUaeIf3PCATTtCxojUGBpbhnZpLG44I
         mYTzFmmtcvHP5b95wAHDCdZV1crBAlg4tZVeisH4B1zvrs9eBUGu1u1XS2Ifb8JstTVb
         IxDlaEwioRXP+dlSzWI8MHIR6SK639uh0TT95WR7YlOfe691WacUIXFOTcQQjJEghyka
         lr9w==
X-Forwarded-Encrypted: i=1; AL+hErEt3mmqmzkS/a6FRtKGt0p0qfdLiBUHub+LyY0rsDbGJxlj0s4ZtcuyMDGWCPCHJk9Rgum8YPdwzmOsCYK+@vger.kernel.org
X-Gm-Message-State: APuU4Z/loqHNrnieinLklM/lHS6OFHAwc3OAECZ98pFUr5EwRVKZBYcY
	NUyTWWkHHZg9to8iRM83Gih0LrRb04edR5KndjBe6WGtu+2a2PkFDjMQ+JVWWUcFJt8=
X-Gm-Gg: AZFdTZe7r6iOC1beaX0QweGupoV/o3Y+9bIY+WI8cSlBOdFm7NkpajbBQC8zgTc+aw9
	g4Z8LlM29YktgrFjEHMNTirb8NdcN5OJw3HIPCVazqCQOJotPowESzt4S4yJaIwbcjjKkrMwPDr
	oFEKpZMskqoULsI4Z+rdWlixzVlnGKFa9fDDvt3/91vXc+VmBBClbcTPTscxXNCaUZ7OmbXGHOy
	oLa1/SpJWrbrCUJZUdTGJ9NBAdE0AAJogvxHNljTjRTusYZeUBqgFHGlbvxnyJ06I3uUafAo9o5
	R4ekyzx7t6JRzpeCDz5VbEdDYMU2YM5SAHiQIqfjbfFrw1D/5GDOaAJnyBkWGK/eGymcZig+PjU
	Oiji1kUBM6QK4g0Qr+PSuFqUtUkHpICLzQg69O5KUJLykHG9s0w2Mp1NZJBWLO1llKFHNfJi/lv
	Fu+TAhXWhfWMsCZ/Aa+rTPWWNFqw/CZTU+47FrYhPwFEYRVGz7QUm5pYgna/H9pKxdVm5jOGaw0
	NEBOh3VVHhuVwfchMpfvzistRpmJXEUrsvNddQTvuIaDVuDgowiXMDgz/xrFQjka2GdVCHQkveo
	OSdyeVRQp+K1EpLkJgSy7AQam8A4MMht6EwIy3ZE
X-Received: by 2002:a05:600c:6995:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc27a450b5mr12502415e9.7.1796941487576;
        Thu, 10 Dec 2026 14:24:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm1213197f8f.16.2026.12.10.14.24.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:24:47 -0800 (PST)
Message-ID: <27a8580c-99f8-418b-ab60-190f2e64706f@linaro.org>
Date: Thu, 10 Dec 2026 22:24:46 +0000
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
Subject: Re: [PATCH v4 07/14] media: qcom: camss: csid-gen3: Report the
 hardware SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
> on every start of frame. Implement the sof_ts operation so that the
> value is used for the frame sync event and the buffer timestamp, instead
> of the time at which the interrupt happened to be serviced.
> 
> The register pair is latched, not free running, so the two halves belong
> to the same SOF whatever the read order.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
