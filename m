Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116546;
	b=N0JocmRx5+k4Skre16qPsW8ChO6DIP2CBe+dauwbLNP5WZOfuDkQaAcjhnVNi4rF41hU
	 ncaTXri0ForBIwToy3BgCmoLZuIC3kghrm9FnBNRFygQpqp+9yYsGND5pOfELHZ9Ofezi
	 24pc2u3FzBG4nkTAX2ww1aWQb/c95XOopY/iGx24vCCq0weD/NKla9OeDs9vh+L9MvlWs
	 yNq00vhFW+MC765ytHvsZw3Ql/hG9dVN5I8Tfs1gpp2ZDXMd6PGvzeecRn6juUNOHjJEK
	 SBcIYuY6vWlb3niO9afFMJwax/eIKuou2GCwHIBuDfrBJVN3ioBXlqHYmbSxo9+F6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
	b=DkNE3hvf6aSWLgFumwcRe4swdZq9Bo/Fs3C4ZfR3Lwiyab9OOVaO34XqesXjt4YxTdk6
	 8eVb8+RdDOfQ3jTRdZfEH9lVM+rExBPxzWJ51ZtJ3W5CGwXugL0qoafXNrBTqZSARdSxq
	 y+RHfRZNxE5kXZl0aUQHbxEuhxj9dJfsrGc1oY2Id9sw+SjLGnvUCzPLw+uMmv7VRq7bF
	 J/U5s/tBMZDdsDjong+N62qRoDt8MP30ybE2xrQZPY+N5DXWuGMsN/V1a/UvSBkPxHMNC
	 xo7mithYUkyLZr73/j/QkSwebx4jUUXeB5PlgebjIhv2PIZa87TBkVZdL8XX0trrZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76376606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76376606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so16051035e9.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797116545; x=1797721345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=pZSmFYGQrJoxJho6gmrYuA9S+hcAfOWZPwS3kFsQtt/dGoPSHp4OJx5G4fAJUBgKqM
         GfpwPidMYgXzISESMSsIh0FhL+NwAaULFA+CQL/JuCN1LYrW6aMGpdkVuuvMVDE48eYS
         na9zMjQ7j7xRjlXldZGola4RiW+i3mvFAOAA2rF0KfvuW2ocYXRXKrCYUS/08mHvwQsv
         t8Wim0K+LVAbdINMbfbhSOAA0vu2/The5VGBXzoytGgM0ik8lC9hF1DpMh3WVPYP+AvF
         +lpY9A4gm6W9H0aoiVPEcwTC5YLHxbazYkLTo+RUKA6ycLOv13cdr+Pa+DDFWgsHwI+C
         CdMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116545; x=1797721345;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=I8fG33vKNWnPx5GGjAgHs9JPnq/04NlgvIK4OzT5XsKL8P3BMF7/+Pz4JuhqvNoba9
         mCtHWfH9Vzb8v2OpEJU3U6pLJAmZ70BBS2643CxWva5+zyLxHSHe8dh4H5VDrqFO3a7U
         yKn5ItrsInGvMczbvhi//3I3WOwTRsDuvWIjiC22Mf54CCbBYhfWTGUULzjTPxvnOZq9
         dTgZeHlhIYY/JILBZeefDJCmsyfz/Ujv31cu4pTMBaWZJ9Q/KCZUkeqmGksqwSLtQsUe
         1k9MvRb0csai+tTuL9komuiGsPkTBZkQL8082BZ+ikBpEbnlER8GgcJ2XtZDfyLE1O3y
         pZkQ==
X-Forwarded-Encrypted: i=1; AL+hErFDmqQcBoBCH6Imxl+jpyWpeR/I021qE3ceLc405SZiFoyYqZeO4oPn87pBzWs28fyrvPqQo8GvbSrRT9h8@vger.kernel.org
X-Gm-Message-State: APuU4Z/5x99hziHDhu66KYL752Zp3rF9/3g+aQeNEY9LUgIDykfB3avV
	Ny+iqQqtSV0Uo3+6S0DAdGz6CY+qCj/B8Su3/8WDo+1qKRwksk0MBwXheadbgEdTC8/FGSY0Suw
	tuF72Zpw=
X-Gm-Gg: AZFdTZdafh5/9vwXJtMVoQsz0M2N7spln619ltmrJyGaCq2mFj1euRBF573yASyeJtH
	lW8HbENh3SnpsqAxbeiDl79ueOR2r9OTTiLeUm+A3Ny0Au2q7ATHKL99aOEA5iWv28ZzvWiHqSn
	ni8uSj1LiSsFxmRAylG/QBEGDPZyXqKCRgrHVwbasByFEgtnQb5MQDchc2CNVZ0/wf+GYgxCFEc
	A2Vb9NP0BjpH4sRlkxXLeMZdo5K66SgWkKpdDrzwQEKsH8HtP4FNPH3dneVivGcUGhAvkcECXfU
	J0VcYBYM5nXtthHmdLFd1Xo3w+jRGYFWJ+nvRVaj5w/9VthKEPWVc2CpuUAYhLwqqmmWFeulO5A
	0ZRchCnbdtQgelitwxuX55Kn3je60nEWzzADckyzf3N270aSM+Lwwi30IsGaK0E2Mf8dE0YTyJl
	KovuM+ATeFhLM1rc+EJYE4v6S5yzHzEcmC1lUExNef7Wsqnj5G9XPQl/CuVyhGXnYVRrUEmXE6i
	1vzBE5sCYez/kdYgaKwS/xpMrICAjcMdT2I29lFkZYaMRTUwuWbYJqhy80rPnEytkfgBbMdZDQI
	kPF++SG9A3BB8K+6Ajw7KYPYZeFZ9UBeUrREsRv3HA==
X-Received: by 2002:a05:600c:5247:b0:4bc:e426:9550 with SMTP id 5b1f17b1804b1-4bce426981fmr4428985e9.26.1797116544535;
        Sat, 12 Dec 2026 15:02:24 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2615adsm262799f8f.47.2026.12.12.15.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 15:02:23 -0800 (PST)
Message-ID: <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
Date: Sat, 12 Dec 2026 23:02:19 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:41, David Heidelberg wrote:
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).

What's the resolution you are running here ? Could you post your 
libcamera output ?

---
bod
