Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783440;
	b=cytr0odS/Fr6R9iXRXVajRZcs5Nbpi4vSxGWZpruAVCGEGO+GjaM0erZvRJzvgZihxYz
	 Ta2l/coAofaaarcUmCmqfcBbpkyruiwCXHDWXhZLRESZ4Xrj34m4cB9USKjrPGD8pfRER
	 ctRV9QN1pVsnQcxd+pSNZrVbgzu3an9SoH+2T67BfqJzbeNjZnNBnTWNvyXaJFoQs2SL4
	 2lOfINTWbMCkJ+kt5AY+Bgcwd1mjT6F/RByUzwxoiwVWtEhogQb5tSWKwfr69CsRrXjMH
	 YVkoqrJYO4tc5raV8Hc9ISaB817Ske7/UgyRVQ+h4dbjIxieMtIiG6C71kMkD0/wDrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
	b=ydTCCY+Sh2XS56TV31Vsoqc3XxKDUdWlZljuoKfx+b8TFTfLEMs63/cNvmYm8zao5WwK
	 nKvHtGQCFnCRl2SXY8qgqjy12XGg9pa0BnloNMUcy3fC4O619gyONGtaeJC8AnO3wG7CT
	 e6SubIQmcfHQ9RteqQmvqApT1S8Jdf+XbtHVw1SJiZhdpLnrD9VJ2JF+Puod3Z0BP0g2h
	 RtrbWvBsmAI3FPlK7kwGlN21ldUKu9o855BcAy4rYxzIipA3IT+jaz245VfHPEAQnrMPX
	 I4bIWkYRy0g+jR3kitwz5A954ruyldpf2PxGCpPyCeSr32aodj44UCV94w2rZaDO6yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1jrWHcn;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343A4606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1jrWHcn
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so1633275e9.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783438; x=1798388238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
        b=J1jrWHcnmahZCnKkoQqtlGxb5KEqJoQ2gtWRKQzU/yfP6pounxWstoHaf7SMpU35+P
         18sWzmC4JpMgDbJ2on++39mCp7jK2fMX9e1zBWvo0Gp7ntQRl9nt8VOsA6Rd3WTIxuDE
         iNS21owVe5AvL6w4CzZHA1+pcmGoOD+MpU0DWx3KnIARRX0/6Rvqz8hHgDa73ybAm9AK
         2SjdoZSqdtQX3hviTGeo3XOH93dq448FbZKPuKyMKMwtxhuOml5bBj5rwnTM/tTJtWve
         9ZF07s8FrEryos+/ks9whX3HZtm3QLI2gvm0dW7HabfHMTMO6XV0zH+4PPppWVg6OJsS
         RREg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783438; x=1798388238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
        b=iJ66jMLSZOWzxVI5BBc3tkalO1FpOtRTEGF8eOLrk27T6wTNOQLlUHQX31lAn9rmJQ
         fWCmS8hAmkxelHFgbIVAnBLDulhrFVjKzhPRoO5ZcKP283vCeS0k6Q2Wnis85NUSEqMM
         fTagVt2PnCf6epu/5QGKoK8yAOuewephOxQ/gaHM+eyT7VyQZcdekXmkOU1Y3mKTYLzE
         GV9FpSghU1WSBqC2RPTVcVm226y1NL6diCh7qMcgqUpm/1EmYkMFyGCRBM65/lFDs2XV
         UmHntUYr9PE+H3h/kJwTnptj/raSrh0WpqBZDnGRYKcQkw7GA2l5gPOWAVOcTWAF7Sir
         VbWA==
X-Gm-Message-State: AB4q+uGj3jne/3l5jSIbVqprGS7O/wFpb3/5TmCE5EqgVOp0IXX2jzQi
	QdOYn26vQ2oZVxp2Uit8Tymq6c7O2r6abVIxAwbsuLxI2qt1oCMt6zg8
X-Gm-Gg: AZFdTZd5CNgVeUg8cBw8qFYz3rMFS2DcbkD20WtKWDW0R7JBeRe3BBRIh00GVaFz2RT
	BEbhyU9pR2slVIWgT3qS+eQFbFm6b8ndF6fDnZE9gBuVZCf/oB3boxP7pnj44x3PR2+ILEYlaO/
	SNhF0d5ywdlZ2MZH4jD5vzqoOqfsCrCdZsp53xekVMguIhVsrQ7g2Id/2Xmnc/wEyw8xa4gzBem
	1hXGBoRmoz6JOFPi+/zCp2IjdXVjWAfKa8ZMvdVbB5ffc9T0+/6601/vfhJUqpjumvMKZu/j8ol
	Eny1yE5x5pyE30dNVtB0pR1H5pAzYB7BRbeEG7m5NfaLAbcfeSwHZIc98dnSSV/CsaUP4fIr0eR
	pOgxjcp+tV5RSnn9jBJn7waRPxHQ+JMrglsYu0+fe7MZV7U93tK75EPLSKUFPU/DZdmhX1l31pA
	7PBHJQdrGipdm0jTjVFwSNfGV+hCTN1N7xETCqD7KBGVOfla1X+XC0OuLIQ8TJ/15QHIkECxuw/
	sprTw9OixckfGS0kL6NtuY0McGFBQtU/Gfuu8iEX/TyDfXdas9n096C+ObOjtxWzylSBc7eTsMs
	LdcuhMdIH6Jz70Jq5L6fw54tRN1ZfdESHaCVPiyHkIa4XS7WF6ayC/u+nrhuC6yNLcfJGi46u0G
	A4XHZn1htCPS6KGSQ7wo0mthdcLbMrd5JqeU=
X-Received: by 2002:a05:600c:21d1:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdb2540cd5mr53069415e9.2.1797783437571;
        Sun, 20 Dec 2026 08:17:17 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm147496475e9.13.2026.12.20.08.17.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:17:17 -0800 (PST)
Message-ID: <e6065176-faa9-4334-b6a7-6f81f4e7b11f@gmail.com>
Date: Sun, 20 Dec 2026 18:17:15 +0200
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
Subject: Re: [PATCH v2 0/3] remoteproc: qcom: pas: Add Camano remoteproc
 support
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with the Motorola-signed
firmware: ADSP, CDSP, MPSS and WPSS all load and report "is now up", and
the modem stops cleanly again.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
