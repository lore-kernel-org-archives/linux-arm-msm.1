Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958751;
	b=YoREMKLPVb3x6x1U5jvT+rb1JZ3gupopqyyWzaIQHHGqGyXc4FG6B7f88lbdxZYilmZZ
	 VrUvznAYN7VsjeVixZBof2KM5jPeVvPM9fbUSWELw/iRA2ADVLauJKq4RJSr996pdAr3H
	 q9YHu6WMlhuCHahE2bzfG0fH7jW5mpI76MtRMH0u/oek9jfFf5WOC+0x9ddx8Kb6txn+w
	 IcUBnw40wzjwr0gM6KnEz9922EiuLQSGLInMLBMdV11Ec54OSfpl4ot9fsHxRK8SFl8xE
	 hkZJw0Pn1/mGBRsm/CwQ/hsrrx10hUYli6kGfl4BZ8z0ZMslih/Sa7NBegGMyBzanmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
	b=KsBJ4yGVFIpb+CPIS1+Pqz9v3hIyEeNxV6cyC+LhAp7ip08lYD0c0Yi6gyQmit3CNRQV
	 O2N2Z/ieybucpI2p9fvvWjLq6vpQZVaRWAj7/+6S6umiknrGwn5tXDfsPdrnLPX8zrqKw
	 s0OGDhJ8e1Cnha7woMolAcn4u6Yykwnj6z0EPHdkNqRXrYAWxKgks35TK3H578lmsYFw9
	 OlcAVNuCoHDa17NnOgQZkUzerRxKXqSGddvM1EDNetFMHeLL+niLemqahaUoYstdBSgLc
	 xwUHt//+gHZ/pU0PQsREFyOwVxCg6sxMwKBWK2hCx02iSWXqkW/+HFrBQxvKEZSRing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHoEJBIB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17169606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17169606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHoEJBIB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so9513995e9.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797958749; x=1798563549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
        b=eHoEJBIBBqUocEStW5ZZ/AuwUS9fZF0A+B2/0pEZX3XFKWtkqbFz54ZKNFHIKgHIxh
         x15m0wQ8MuAsfuurDxqpnvFecw0FX9gKfQdl2QSyUQK78+uM+PWCJGxI2gonN4i5QnrW
         K8PXkyN5P5X80ck4FT1H03qiSnjj9FDyRtHuwLjexDKJh5VaOnpsgLQegGktWpOZ2jGJ
         +A3uOzlfySgFGfpnhQhkxEBc6MV87wioYdD0lLTqmC13HvViVk4ce/lkLJFXUcBLWxL1
         l8HuJx6Ms64uETW5Jhvfp9sRqmEQyw/mXAfU3O00j12zReqwAbZr8ylcp1BQmnj9xqzq
         pLVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958749; x=1798563549;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
        b=ui0YvDloq5dWFb32fZY+bLxm5EOFL3OQLTBDNhFCMj7yN2nTNFjQekBF7oYoQ1x0uc
         Deov+8/AVooqlFqgkbdNUu08sKf7mm70n5jtXsx7ZYLitrPpkwVCHAd/9LVzHOVs35Ot
         GAKkztozbKWZkcvDIMm5NogB265WZyLjJSQ2ePjPtuysjOtF3InsXgiF63K5/g5PlTTc
         sPPc6ON4ishNBXDUfeMDOTaklR/1Cg2bJrTnBcxaO8Mte4378EL8GJEcHa63PGGKHvJu
         KPs9h2aNwZJFIIidRGAoh2z/3vZJK52wq8SKfyJfv7zhhMIaUZKTyoejQNGXUt65VYmz
         bh5g==
X-Forwarded-Encrypted: i=1; AL+hErHoGTXzj1wijD/1DiZPiuhgjGH+NWYP82tJs80MYwi8QDOOtt0O+n2ADdQPJeM50F304z15Zb6M2F4m0zy3@vger.kernel.org
X-Gm-Message-State: AB4q+uHlAMlNFZxwoVONW1n1oS2+v+zyskd7pdWpBpmybtImTGhXwPLr
	eXlIcVxWqblqVxyGmG1HIjmD5nFWJ7QmIc+OSGTcrMb7bJ87UZ6JSeNipOo/KzsT7pU=
X-Gm-Gg: AZFdTZc4mrs23lE8SBNfcGHBD6JMqdNyNIJwuf5k7NoF5DiMuJe0Ko6LvqRKEmqT5yD
	AVQ5WU1UVsnEuFmt89pZvtqH11bWb2w0LxEzZThNhprsBldUOpX/8eIKJ9ahqwgxn9IKS3wWW7k
	4SB5YSML8zdHpA2AuQETfAG1+BMVL3aC/8UZQavfaHS3rKQX4+uNGOYDSXlgpH+At16pdCYqQvm
	Nij4uaE3eGe5hpPMRYNn7lTfvH00GvmPtI2ZAoH1AWGXG8JitGpGfMtYhLtnOHHAPdlLh6ca+vF
	3Wpgv4zMzUmSUP1iUWfn+lofrYVXHWtjtYd0BkDGWZ/EWutCLirfO8OJeIrmy1etBKLqXnRKTZz
	o+JFYSXjM1fHJNlPQG3rjUz5qI1I9GKn4u3bhdXIE4QTiMRjIVIo8hK+87yGR+3/50JDn+uNAv5
	xe84w8iGekyo1Lpg5xsw8ZybGlmfkIa3/+fanv41JFSzuEqCooVLUU8NoGN/bKrdYC6XIifoTCo
	tcDEVJOLbSc62ohFcVON/4zrlv4Rshj6gpX8LikQIPNWopkeyRtgD9CpOzqQ83PSAQGFo40OPF9
	dWnENVP5uMKh5aZy7WO62IvKAfAAlMPsn18cLmYgvnlShxdDM/dEEAS0VNhwRw==
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdcf8b9323mr51601755e9.6.1797958749336;
        Tue, 22 Dec 2026 08:59:09 -0800 (PST)
Received: from [192.168.0.163] ([51.37.215.50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm229193085e9.3.2026.12.22.08.59.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:59:08 -0800 (PST)
Message-ID: <8fc847e2-d48c-463d-abdb-9815774e8952@linaro.org>
Date: Tue, 22 Dec 2026 16:59:07 +0000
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
Subject: Re: [PATCH v2 1/2] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
 <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 13:41, Loic Poulain wrote:
> __video_try_fmt() unconditionally clamps the requested frame height to
> CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
> nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
> lines.
> 
> A line-based node can therefore accept a height of up to 8191 lines
> with buffers only sized for 4096 lines. As pix_mp->height is later used
> to program the VFE write master, the hardware can DMA past the end of
> the buffer and corrupt memory.
> 
> Compute the maximum height once, based on the node type, and use it for
> both the height and the sizeimage clamping.
> 
> Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
> Cc: stable@vger.kernel.org
> Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
