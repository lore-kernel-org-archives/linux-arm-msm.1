Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802309;
	b=uiqQFn3eTirzi/DIb5MU+jop3xLSeq5LPRT4SSFTpSNGcqUv8WXY5VlFj4TQ9263rwII
	 M/ImTUdgFPoSDdNUg6xXaaXxv0PXwfLWPhCBVYc+hIAlw6jDXkuzzKmQh2OdyONTg8JO4
	 hrCCugoJ1b18Q+fGwSLYG8j9sImAiMR1rNjDXJmT0r3ttYKFULZ1J9eSK+cjHBimoGYfV
	 jagwS6FiYP49EtRKRyqRwEsG7vxEIz1slaNZgzjB67EVD2Js4RM4lxq5MuhsRCGzpT6e8
	 QYJUex4cIpSl576Jb4b6LlxVvXm5PqKepZekq8cFRk8Vp6xWX7RF5nES/cz+sBgCfwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
	b=42XeFTmABE+pHcs1/ceeOGim8W6WVGh4mv92EYTqmnQcr12+kYVzNpiaYKLty949N5E6
	 05n9Litux9UlrvFVq7pr9IZaUK9hdIcFMDDr1mAlEXpBuyqYUFDQzuGOH2KqCFOS67iZI
	 y69xNQBmmvNFmpbvUFgFHY3sGKSslkt4+Hj9EmBOyy5cQUJeXHREB3VhJ80Co5dZQJK/Q
	 H1gSRhyXeYw0i2AQH6PRT2pqgDJQw5og4CuzeQujWEblETitfGqYhqCxnMj2F7qH9UI6/
	 u/58+Kq01Bf/MBRQEUtplM+MrXZLc77TeIdMaxReo0hMPJJaMZkNIlwmKwDzXkt6dQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B5D606A33E
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B5D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c526cd606f0so74961866b.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802308; x=1797407108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=uhcLBjGQOQOhECJ70LQnNA7FDX99X/Edqxvo7f0h2j9UuSfpWMqTgtuN+jvN8Z4kT6
         xLkocl17l7tp2ft5s44+NyF6mcAl2SDwWO/Xl6EnQRo2g5daIbOF//dE3Zo/S95JOlsR
         EyQMWfCSViS8aP6coSWLNSFDhOm3UdKu9eI08untRvyXt693SOj8G+KDfixeu2P2CthQ
         x1s4BqVFRSeeEg+kXZLyKJi3IioBgVe8ygkWBlaSiPptJdQvn1gPTRdoVFV0k0ZHtVYk
         afwV4+y8swiO41fBL7408b4IKlBYSdINwSh1AsEwncQgxY2Rq7nDXiQCcp+GZXTk8vy/
         KqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802308; x=1797407108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=D4zASLlfEIs4aMO0de+e+eQZwNSV8Tz+Lyk86nt255jdAAxZiAmruK86g5KoiBxybJ
         yiM4stshCIWOadAeEyCz1+OLWPKx4KSyVx+/NPyuyW4FfHurQCk3YWEKyTGg0+nghrEB
         iMVoiH7OkmjSPe2FGTkqeWnRKUtYMj/NFGZ7XvA0r2N3VHJgxZGmshctPiXJ734vXubD
         I5w0UNtoLLgMNPfMgh+pi6sr16CxxC5K+2W9d8itvsEd1jSqHJtckCdabUfiSYYKKam4
         7QuXFLFuRLqe4B9fGPobZ8vC3brQiFrxHxSCGhmgvkVbaldwQ/Lql2F9w96KdlPmPYVm
         9vXg==
X-Forwarded-Encrypted: i=1; AL+hErHzyQbXzdEoW/f64PwbJ/0zJGOQ4l7YUspnQai5klVYbAgIrACaOs4HREkcYx/FrQkuQ7hFVUEACfsSfUjT@vger.kernel.org
X-Gm-Message-State: APuU4Z/b5JlB1lYjZkAu6TV3mZ0RjoGRG6Lx81ZgfqmyBezc2KA8fgD1
	V10CyxWk+7dYxWrM+2GEw5J1/76bPeS5aB4LFDVGgIKRcbhmWy9LZJoY
X-Gm-Gg: AZFdTZdJ/FZljrXRfoffMaAcvJYJa7onBRU+HYKTR4MuPi1hQh8q7D04G2yrbsYG8w2
	KaTq0iVSRZkDg8hAy6CDQ7RBB25cXuPm+ob7WVCYz8fXK4rpj1KsTAHnwNWgzXuSdnA8ZpDVAQn
	bVDVuofOCynMfTcXyWuxgPqoFxlkwtKS35gSgMttMKJ7/6jMBDh1liv+yvgt/XONTHBp0y3OJOy
	cZ2XJtSQ5Z2/ieKzkJebYFTEfBdXQuRe28BXD3sE6Y22+yf9I6GHb58u4UvnVrV79bVYJhhWGwb
	IkDSHogB0yWOpwqxWM3ZdC6iowdLsQQ/vHIkHsEksjWbvtBHx2HF8QPAzf2gYyRTU3J0NTyiCIg
	w3G/auGg5P8Gi0DKQ0CFOD1/hz9PcCIaRXGyeZ2BAmkDMF/N2Orvmro6R+2Xm1Qi5pfLvtRt4HE
	yr5naAyK84rVGZekZYshTIAPdYoHl6bvDAwtgpG6Q7LGGKjDrtT9GtiOwALzC7BWBv9TV3xXHY5
	2YtLbxa3d9dXXA+c9kZzRl8HGswweORUvRlgkt46T08QFxbmYKBx7TS/punBG49zxkmvqjIw6cy
	KpXN/lIjP4aCgKBCLDYOsz3yZuslY1xiIhIRT/Pt28/SP6F3Mp0IS3bs8j6Dq6WLQYsejjbE
X-Received: by 2002:a17:907:3118:b0:c34:1ed:54d9 with SMTP id a640c23a62f3a-c55960f5070mr103425166b.4.1796802307614;
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Received: from [192.168.1.152] ([95.27.158.110])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7bfcsm56517866b.14.2026.12.08.23.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Message-ID: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
Date: Wed, 9 Dec 2026 10:44:58 +0300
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
To: devnull+fabricioakio.gmail.com@kernel.org
Cc: abelvesa@kernel.org, alexeymin@minlexx.ru, andersson@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org, fabricioakio@gmail.com,
 konradybcio@kernel.org, krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 lumag@kernel.org, martin.botka1@gmail.com, mathieu.poirier@linaro.org,
 robh@kernel.org
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
Content-Language: ru-RU, en-US
From: Nickolay Goppen <goppennick2004@gmail.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I've already added this in my series

https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

