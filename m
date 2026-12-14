Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262417;
	b=Kx4iqo9l1m+ULJxm1D5LgyW6ZGuTG8206hZzOrPWX7ICwd7rwzbnUFOhNLKKVvszyqID
	 4DqHKkWsv9fMUtJFDppyHg5DoIVD8bn2qJupr3FnvrON+qsL17CaAZhWOZ9d2+Kmjnc4W
	 Vkv1q6/4w34Rgur5VSc1yLXVx4oGS8uex771Gfta8NFeGrWyKAKLM8SZOVt3LD384qFBi
	 k/8jZk+sHSXgzIhUV57DuhGnadE/9/jA9tOKlemzWpCeeRS9tfslujDUVwPP9U2Iw/oTO
	 XgGmuQUo1nTxOD2gZGx2p+zqIsmKGy5V8KIoWQ9RA9kZUfx7/TEr2M/zUQzeL1J/YNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
	b=k1C+knGy/6sgxHN0nuPWjHFstmjacFmcDdilfe4T7jnxNxLlIbhWcWrym/RWUMjp7cy8
	 i90LsgZn/y4NKGXQpa716PhmSngzfWbwBhQK71fk5C4OMk5Dm7zkJ0/+O6kOG8cMT65W0
	 ngakxbF1ned2lu8JosjJJA9a86a/EDVH/FoU+LMfRdl9GkPvYaUA8tcmmE4Oi9kR/pYag
	 mGXLsSv4qVhkcOCJGWjqR/h7ZLHq6KMOBbZGfUMqgqQxSBd6yvIYCjJ2DXbaNs2r3KWcQ
	 FplbXYWMwO6fMtPaCR7TRdwdVVh9v2MLgH4sW32Najy4S4V0g6pYhPop4yADx00aUFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aLiMofx4;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CCF606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CCF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aLiMofx4
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27855395e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797262415; x=1797867215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
        b=aLiMofx49miJY6pbErkye4njdAQLSvMKK86uE7ReqrtzEa20/zQp74PgY40AmiggcY
         3c2Ppj+xlfw2PAukbrWWM8dtjYfix2CMa/cBaRs7sd225TeWEVG+ExSFESzOEGl7BKEL
         VTPnJICMA10IcoZcik0mZScH3y90Di8583ru2m0lQhN7eHhcHuLIs2UwVqplnlAuRMi6
         +NzYeRbObuWO5jFIk4DKp1LAGShXz7kQF8NhgoSYEyIF4JkR9TMc22uGFCoOUigZaSwp
         uik9qFiqjuCo9fHylmqrUtE6gHV55b4SI6BNUYJb4qzxpavUeuuQA9in4uqODQ2IfKEE
         IH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262415; x=1797867215;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
        b=z/lAsEeuwbJtidFC9VACSWn6ou1GxQd788/QwB0mJF/FvM+f22AVYoJXTyicuQjq5r
         8LYb/2Y3wIxE9UZhdd9O8X33nXtfwYwn47SKWfs/wUzLNuz81eGlfwOusjDD/ubtVA4S
         U0CqhVp8Ao5f0HZyNycR8f4S31YZP2/IckpDX9fE5NshaOwIYVqM9hQCO3eAjLzVahZX
         YT4OQGJro/stIOCnUysxm6TGqLuddlemrxrK14jdgz4unJkp6F1/IiJMgGXYzVuBCT25
         JKpCgEFDM0T/WKvtunWuyEFHfGDvMdQeA3xQY9gPj43JJiBCbo3/U1UdzuUylRp39sI2
         nWyg==
X-Forwarded-Encrypted: i=1; AL+hErEK5/bKke4N0X8AbGzLFWNC3XZMRSR7ulBnJqD8Ucfg+4kx9CNsEsmpBOV5M1COYvuASMfn8Aw+2GHKaNv1@vger.kernel.org
X-Gm-Message-State: APuU4Z/UJflnZw6ou3WYLgw+2AquHzOq7NiNmMGrTGL35/jNUcuJbX1E
	qH3WEqbYvsttKP3szGG6okLLrD7UhuzSB494yczC9LejJRLn426O0j8x1CPIds5UxAE=
X-Gm-Gg: AZFdTZcBo1wnErP0o1Oirz+DSd5e6wSjTlO+Be9f8H/NsihNZdipZEOE0CeHyU7YQ9Z
	j4wfm5kDekb04HXkqTLmJbJrQcsc8m4TTydW0ns687pANg18DlBmXgqWlal1kwcx4Q1r9aDuUSw
	2F9fVrSksk1o+q5QlzMYZohRIMbjq4WVBhU20/rpLNz5hdjst7JMYBhSZ9oJctRNHNC1/ddGA7w
	KPMGOGx4uJvakK46COVI/F3GinwxX4fbWBbkpiiGcqAda1W86K7LD4P+Jf2z2+YCJKUxAQs+CFe
	n42+UtZLUB7hXLo7s9lYI0JLi+jjEmz/pEw43ML7MdYGl8bIUC0DTpSHgWhCGZrwRGO7/84VkpC
	xI745QgBPemXoQ3gUKcp5wUczUCOBXVP7J/eGqxdMbImtkLasoZJjhj1Ef84iOlHuVg5TqVDt8y
	rZXv5yOG0Zjb0ENEeUa8pOf6c8NgfGKoukIb2G3igjFNMn+VKr8YrQOHZJSzoaSoFm4pz6qjs6u
	rKQPkx8BWfs+Clkpq2CBa5ybBeU1DP2mPOPYPnqmo+3FDfXJBcY4CY++6C+Y11cvYrZcZnc1EJb
	n1tWCwM8Ze5XpTarQT88tFZKHq3Czl3x5s7gcBzLTo8siqchoBbCJFueSOkO7bs=
X-Received: by 2002:a05:600c:a11b:b0:4bc:549a:d4b with SMTP id 5b1f17b1804b1-4bc549a0fe6mr79871415e9.14.1797262414842;
        Mon, 14 Dec 2026 07:33:34 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89709469sm6449855e9.2.2026.12.14.07.33.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:33:34 -0800 (PST)
Message-ID: <8d4971c2-370a-45a5-8d31-f951aaef3d1f@linaro.org>
Date: Mon, 14 Dec 2026 15:33:31 +0000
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
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, bod@kernel.org,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
 <068091e6-1b7e-4ff7-bcb8-c032ee7a5af3@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <068091e6-1b7e-4ff7-bcb8-c032ee7a5af3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 14/12/2026 15:01, Vijay Kumar Tumati wrote:
>> +    camss->has_iommu = of_property_present(dev->of_node, "iommus");
> Should we rely on iommu_get_domain_for_dev() -> IOMMU_DOMAIN_DMA 
> instead, in case the system disabled IOMMU using kernel configs like 
> iommu.passthrough=1 although the camss Device has iommus.

Sigh, I should have just reverted the other patch outright.

You're right simply having the IOMMU in the DT doesn't imply its used. 
I'll V3 this.

I was really hoping to fix this before -rc7 but too late.

---
bod
