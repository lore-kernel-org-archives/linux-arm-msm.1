Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785284;
	b=ZJoiNdl90OcZ/ZpuCeM7XphgimUVZcG7p9z4cNU1B13pbkOsPDWrCnO8kyqutl9EmXAy
	 PGR8Ba6PGwy39/YN/VBld7H7qxizpfKlbSa/hc4OTdjpyCAvHSk3l5Ha5AFxsFyJnlkP8
	 Tqcoi/FhC0rycnAxUsEVx/Y+T9EBSe7slGcoOv/CDZPRi6qS3vR/6KJmSpmYmHKsIzuTt
	 K6Hp2k7Hs9NSsO2iAFsmC4K9/+rTIh/b6r5UDcbNSeGKuqNTuzk7QCb6I7cqOOSgap2iE
	 x3mhpYv5TzKBSnb2dp0RDRL9sWTZ8HRTt245kZ09Bn1l7fEw/hRT9hpcny13hmal7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
	b=FJXBtZgGClLDzs8WpnqHY+4AOE8FMLbnxXJtgnmZYEXlkS5nWqMJAl60GBuZSSO97UT/
	 DahAyfmP6feJ8Fn7D2VLP2XUvEy4+6QtkaEiPqVZmNfvd3R00CSH7aVoe7KsEIPObnT05
	 8+RKViSmH2kWbSfNyGBf+l3+LB7PT0voNyVpezqCobmyTdWtXXcHkzEsJwnCEmCVmfix1
	 q//jtc3eyKtucV4//fWVBNrEwCe2wJpM5Peri+z3PB40Ugi0l3XdWVQDnnZf+/7c/tic3
	 J6VK5yKQOhJ8cAEkj47c2YvAfHQ8QnGGbIEH9KQynPANeXEBMwym8MSaB024OkQhMLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OjOMENO7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAF3606A332
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAF3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OjOMENO7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso6847815e9.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797785282; x=1798390082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
        b=OjOMENO7v4247y3Zz+KNFtH+j4EJqscck2UHOOFWLJ6UdUi/ewYiBwnsjVFdYwdqSU
         RIqoGMuuUKkJSYmWlADRlalwZok7weHZlvUYZwU+IBm4YjUGu3nNe0HSJk/Rv7zSUd4m
         VAEKFJ3hVTpUmaL3uz06uZBqL1lt4HF2GMxOjXaoc72FNpeR66E2cg3411thwr7Zi2Eq
         gxFmDK7ZOwSY4IHD3wtW2dXUGIsF9go26bWVGSUTFqv2evfqEkp/nD5lzUg4xwxacnqr
         GaQerOqY4yxbnjug889yn5+1niVxeSrAahUungMJ4xhptWbJPvZqVfllRQKgfMVN6DxB
         fJ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785282; x=1798390082;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
        b=b8/sUaEwqpPufiYM2tGOj64HXL0QxWtvpAawtvSjIcxYmPIsns5jdLDpca3VCrPNVH
         b7J8owF8n+SlwUL/D3RwIEDyjyN2p8PflKKcERaMc0BAGTaUDAMe3UGys/kwIJyjC11/
         INNoRkh2K6OqyDUrx7lo0+BoqLsGbm4gy5zKL1PMKhWXnO5jMaiHSCZBQ0VxVIvLO1/b
         PTiVyF8+J/OSYe/yX518BSCVcIVRY2yOcQAPCNno67AVgQMg9pFNSeNCgGqKfvdem8hj
         ++N/D/bveLT5ZkNik7PiUKNlkj0qWpiRi7tvZjUhBPsm2It5XSh1zQUQaZZ7kQPottlr
         e6wQ==
X-Forwarded-Encrypted: i=1; AL+hErHYV04dfzwefX9slh2PANgBi1bnX5KFBBOJBdKodGNv9WUuAFRMEGlhoaZpRg581edfcBTLDTI0XjXKJUPp@vger.kernel.org
X-Gm-Message-State: AB4q+uGnFpQMqUOfz4xZ5qn+Jvz0luMNmIN1UcNyFRemk7hHqXA3BGaB
	ycWoT8IDp156BMUo8NAbBnaZGtJZAx61F4Xf/p9hZl5qi6bXDpEthyQSeymMMzNUvQQ=
X-Gm-Gg: AZFdTZfsRcZINvEID43/bUaJ+GqS9hYHEufnwwU5Y+8O/JjmaRkySqAuphwJrQEO6oj
	fY29R/8Jp0lxiyEuap4A772SOdRh4dQPis2V0pnDm+Mm7zBEPJ1cAnNBiQYNDrzF3NwKTY6g1nk
	pisX+Slk+h7wBGp7DkhwRMQvKuVFGm6BjgdHzUcSvVLFAowObfrireyVj9hS3DyZuU0As6mA4N/
	ufCvaHtzGharJz+yPs8CettpjKVALVBsI40MAEVwdIsJJQ+biuSnCAyOLIwl/cywOwRqTakeuQe
	np/b+TDPjR8c07kN4Sztjngqyq087WMUo5VJTsXg6DS2tEAbB2eBmA8p3vAy914BpVdaEqC9yjD
	jRM3rXB7RMvDM88aAk5qf/KmuqGLhP0XP2w6R0Dc+eTjzfcpKzndPPuEPAjZ/9zrI5jLd9InCyR
	BnL/FthQ5N3NC52Z1rlTyt50Q4DanQiiY4XNohXlt+BRyhQ3qYYDO0yJW+gv/XbAWiKd9D/SVb8
	rw5HTLEJfXiwQBlk0pkPMIAedltlX5X2OPbPmvDjkImbrerTOKFHwxUPCv1OvpWvrgEoyJt8h3k
	IuJwY48+d9CYjbehpFuiwFDVv/alHLfJ3AELvQZRXb+BF5ysup5+u4s8tN2R
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr74269835e9.29.1797785282085;
        Sun, 20 Dec 2026 08:48:02 -0800 (PST)
Received: from [192.168.0.167] ([64.43.38.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm140406605e9.15.2026.12.20.08.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:48:01 -0800 (PST)
Message-ID: <3dbe9e50-7d17-46d3-a915-282cb114c27d@linaro.org>
Date: Sun, 20 Dec 2026 16:48:00 +0000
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
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
 <20261219160157.4153481-1-sashal@kernel.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261219160157.4153481-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 16:01, Sasha Levin wrote:
> Ping?
> 

I'll generate a supplementary PR to linux-media to pull in this fix 
which should then land after the main linux-media PR to Linus.

---
bod
