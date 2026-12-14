Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284110;
	b=e60JM3n2A7X80WBe/jBoRUZ4Jpolpw+eC670TOYys3TVIYVpYhctsgxc26ZcyyBI1pDt
	 8PAg8mPHggfIGjyxtK7qgwdB9dtMJTm9nNZmmyRaEeaGT5Ovgz9iw0ecQv+V7lAw3paan
	 NusRaADwKJxMmGhkF7EsHnuYjlwt55tERtrj3niB6iuhLEbwOvLXzos6AiqTDkfNr6hVY
	 lmRD+xeNx5pbI6qXOicZpLgAmv9gnQxKJ+8gBuEaXdMdIRXyO8JzLGgoU/1XtbRNFpOIv
	 Gaa65buwEJUtBk+/OvSHNtWaA4VYiCglqfI1/vHX7xoWMAUqX4EJhTQVWk5+kFz1PeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
	b=k/Ml5YVpgPBzTlbnuDkTiboLJJKrXVifuYGudvK3i7jLM+uALEZwvjUEfwdEtAwJhSx7
	 odpMOAsmRBOxkJ7uHDH8b6N737ljA02r5mm7xkcSQmPhaWUDHN6Boeowt7AdQ5CRe9wT3
	 jTDCS54pvOWgAQ1tCXwKqgx/+1fBVV00gEm5HTKtS3Sk30TLgaEVHH/PUK8RIQGuSCLkc
	 wbHN0E13d4D7bLc/YNWrEelb0VUqfhj2xQe5u4tnc/mHHFrCt7/ZV+hx4mNwSG/kBxRAG
	 aKT+edTNZSLTNcNDOVGWDGNuRSP5X7RvWkFCBDFnoioI07QU/2YkU6tErmleBN8iYDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lUH2u/6E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D797A606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D797A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUH2u/6E
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b049886bb1so621121fa.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:35:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284108; cv=none;
        d=google.com; s=arc-20260327;
        b=KuMk36criUVrXFLRWag2PqqDJYDubHOZEjHpySQ/4JDJx22R4CvC2FeUkT8ZsZvioh
         HIpUOGKi9pI5SlGfD9xEDcgygRHl/SGJnADqxH2LLQ4i/B8ZwOGBbqIBAwDfNMjk8rJm
         HQ0HJUlwbsD0juZQu/ENmkrLpfc4t9PI2x/VwbHpFb+0pVFhh0d+iMD83d5GlZxFf2Lq
         SzBHHxEGkJgJMe5FpXHClJFvLBX6lK8uEMlVmCGcwMXHz+6xlPfUfrjywHgHRaxQ4efT
         DzqdM4AW0Ow+qCut1mKvJEPwm0JK7cI4Pi3xRA/LbpGE2yIktqiRPkONS/DlNclUta5Y
         ACag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        fh=ZA4o7eWqVkfKTBq1girjssnCxARNLg869LsRe9IYYFM=;
        b=P9Bw3PYnkvZXD29gTUMuo9gebzaE80D67ia9Ge6db0IjU8RjDMKUddghz4RQPgvVzK
         dN+2L5F4vOuFfPeZC4L7/qFRYB3EoI7U9+gKojs2zljgp31P6Yi7uETp2f5XjezBtphp
         hwMzltb/4/84iUMJyNGplget42uOaRbfB3sn6obz9kiki6U7Aq8uyBnFpBvgUnQb3F9K
         hxKLL4jgHhwEpzQZZwnksiAn/lwAuvoaxHrH9oKSDsUZFdfM9AHByn9Loqtyg4gVJDrM
         ClCLZV2MQoVBwl5Dc+o/QUFaGYL2kIS72cn7gF5d4j2NCZ/E7MG27ziU69IUaWMCPwg/
         cV1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284108; x=1797888908; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        b=lUH2u/6EgzuyoDZEKtORzVE47SlTL7FvplZVxlrM1AwWHyD7LOncsNXro0u87z8/dS
         6YvfV+UT3FiN3KvQwP+A62KaJjWwd/UUOgyby7Hx6kOvrnQW/AMz5BC+DBF4IxU0TXsU
         pIrzIbiiIHemZgakxTru6px925A+p9uD9JwavvhQ7jW0++ceAYst7K2s9iniB7hVIwrf
         LWdvkPVx99C1LE9exHAWmwE78nbvti6x/ow2fRdBpFn+U6OAJN3Ya8yBtzL7JH5vw6yh
         fAzDvvjh+VQBhgB6Xfsg3dwfimkYGp8P4+sB35Bw66eIKqNJLJGZpw3jgaJ1Fe++EFBx
         fg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284108; x=1797888908;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        b=PtoU/23TTTx3NJILU15QoHKT6XWVJtSLd9t68XqG8GmCXeuXIqpCwwvzYxwRXgovOI
         u1nWlXAZyRjlkCJn5HQdX/1MAvuZ9E4f9mDJWe8rqAb2/UhYWPj04XsPxTdabRmw5GbJ
         VFFAS9TruSt7B0hYaiXa1WxPkGY14zaaKm/LGtc8Kf+Gh1Pvl2pB5prJqAPmFtV2GwNQ
         BrVMxlw91kewfQSCdeF0hu15hf1bBY33l1b/BIETUfEwsWJfVyz8b/2JeXSZZqU3ij2J
         pHmszL5pBPHEN5X5rv0lo+wn/5/Z07qfqYVfAhaNHAsFukMO3ANynvgrvxKI1xGlDf0T
         TSdA==
X-Forwarded-Encrypted: i=1; AL+hErGjXj20h7s/VxNClsh7CvXEcBdvt09PzRwqlwT07RNEDzAGHoewhOpfdstDF3KR7RXg3kJ8zVh6lQVgyQdF@vger.kernel.org
X-Gm-Message-State: AB4q+uG13cnrou4kLho+b4EQr+9Mr6eMcLB90BH1cPYR00pylhnou9jo
	J8/CiOcVT8+jZXuMeKc902mzAkpI95toU3oK7E70BqUMygcopSQflcpJTuvdbR9LLiJGY0JiJ2o
	kYXHZu30wq13tNmUla6WTBoHBndoGGno=
X-Gm-Gg: AZFdTZdNpE3BTh6wxDZQPtW9HWgaXTcQlLvpcQ8vepSkrNiDLo3C3hm9Wt7u8MgEYVD
	NjKFw1TfJttJLPjvN7R0oMrWhLPSNn1ovgowFpbUWEPnFGn8ai6GHFSv/PvvRd3tb4jRQ6WEGT4
	yn1pPjg52I+/LnCEODFy/Mo9mjwyjVfufmjhUnbLSgeLoieT0pDogkN4+/UQz4ET8dlazrQXpP6
	o+GKmJLqOZwev+JFVs0vC9ymo7HgAhTMJVUv7CyVyO++uVcLkaKiulKobDnQ7tRPxrj9tjKxOcb
	bfFfA52KY7/iOZpsrn347TYKCZL5AxidGT2cSVZJq3Z9kfISmub/bOi27sRYcXY5w0QtgtBAPv9
	WJbEIZCyUU5fiCGencdovBzuFVQzNwP5dz5/WCbHJAjIkj8N3v1NZXYlLM8mlxxar2r8gukaDYm
	Zpmn/QPuYJGPyPxIT6UtDGgRsR6BspYVhIbUIeHC8=
X-Received: by 2002:a2e:9a0d:0:b0:3b0:2b04:e3e2 with SMTP id
 38308e7fff4ca-3b871bf3c55mr1324551fa.3.1797284107722; Mon, 14 Dec 2026
 13:35:07 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 16:35:06 -0500
In-Reply-To: <179681961181.3148.6741049814710989823@kernel.org>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-2-07c845ffa369@gmail.com> <179681961181.3148.6741049814710989823@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 16:35:06 -0500
X-Gm-Features: Aa3M54qJosA-HIa5wA1dHAZob5naxa602NXheHUxeKUyZE84Q2LwMbK70lZPrz8
Message-ID: <CAPcTEm8WOLc7T7ruztF_wrS5woq5kwiaCyfxWnDX+zV=4r=X=w@mail.gmail.com>
Subject: Re: [PATCH net-next 2/3] net: ipa: clean up IPA v4.1 configuration
 data style
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, elder@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:33:31PM +0000, netdev-bot+sashiko@kernel.org wrote:
> With the designated initializer removed, limits[2] is zero-filled. For
> HPS_DMARS, X_MAX_LIM in SRC_RSRC_GRP_23_RSRC_TYPE drops from 63 to 0, so
> the register value changes from 0x3f003f00 to 0x3f000000.
> ...
> Should this entry be kept? If the change is intended, could the commit
> message describe the change to the register value?

Dropping IPA_RSRC_GROUP_SRC_UNUSED_2 from IPA_RESOURCE_TYPE_SRC_HPS_DMARS
was intentional (suggested by Alex Elder during review of the initial
SC8180X series, as source group 2 is unused and allocates 0 packet
contexts, descriptor lists, descriptor buffers, and ACK entries), so
programming SRC_RSRC_GRP_23_RSRC_TYPE for HPS_DMARS as 0x3f000000 rather
than 0x3f003f00 is expected.

However, you are right that it should not be folded into a style-cleanup
commit. I will split it into a separate patch with an explicit commit
message in v2.
