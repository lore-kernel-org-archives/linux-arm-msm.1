Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783658;
	b=y+OleYCajdjAsfeCIZNH08j5engR48rUIrB/ftLySwADhlVK/ZgNh2/O3GsgHWE3LKX4
	 8+bzSRgeuZqOyu1sVOx9sW0gJqqiIIxoWGu7PiXHWPQk/8wkY961AJpUjDP1ZCa67bsKo
	 MMwEQXbYYc/bjzXBTz6LL7R7Ft/RJQu8ohXoGNx0U0Y7JfWjWA7qGRvq336GrPIJxXQwH
	 wvGA2CIpCwzY/UQSeFqlwHFvceBxZ+kDdcP1HYMy6Jq+iDzcL/TN5CddnsbxzMl3BuNyI
	 BNDt3DU6sQBP2O2d57v9gd83hzKpOl6HO56MItHkWkWgt0T8vNtgM3Apu/79g26XCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
	b=P2jI6vKqSG9IHF1DnI2xirILiBe5+uqb0sAtxVW2hFxK0PTpc0fwejxkJzxPLyEX5cm0
	 XMye0WDHpiDVS+ZiwQ3IUjEP2Y6mavFYZm4tKC1CEKxqLR+BMZeH+iOl0wROvmJfocZye
	 ulp2zRdE2laaCsCg2T/Su51Z89gWxFcz0REKPNLTzcUdNP5Qco7kt2wC1DDj4sK02r16M
	 Gxkb65yktdZ2i2o0gdhMpFywyCa9u0loly5E2SufAzY3cwMsulB9UtDiudAV46dX78iO4
	 1aSlRw5ISDn0xIolXqin9Ms+Fbf9qMY6lutakLjC76A78E1wZET9g7psrkYaTc1uzfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D98606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D98606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8b06f6feso1540585e9.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783656; x=1798388456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=S6GiQ8UvFSjUnQ5Mcxnu3YUe0/oYgVh5D3jDdmYaGhr8T9TKP4iZqMa0+ACjkOzaqz
         2gfeOJc+8r1T7JaRIgwT/QogIP3Sae8PTYJ7gRL3fBnOjpiybK4PxrFd2o4aQG1lo2oD
         jDAZy7ChR1WwY+ABhN5WnHZ90SjAKeTCj3c3q/MTBKHKRw/YMTZGfeQDqTHJUO04dudg
         ebHFqgVHB3xuunQZm1sBBY9MZeuvWgC7zFA/G29rS3yVcKH1XCrDxPbCsZ0pNjZLwR1g
         15Md3WmCFZ2RKPqzEPHAeWcWA3Mi2/yAn9q5vEsU5WwHjuZy4oJQf7JSH0yZftzooPJT
         cWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783656; x=1798388456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=W58UdeXOclSagvl5xJeajUs2g4cQWR3tf/jKdXlvxsAOmdDxNizxJXDw6DAIMHe9Rh
         iVvP67PC4Xu4mM4dSotTY5uInjpnJ/6WJ1zY/wX+mWEeykLJRT0pOJzz8IyIiUzLwWwT
         ZCC3qoPFsgdEUjzkE987rgiJyNz4bFbykPUnEcWVuZvRoOaT8vD2mKUYv6+pbCiiVg7n
         c7iHzi2oKgTYDvE7wivFPupzNtAhHQrglCm7+RbtITHwsVlhwNHCy9+ELmJEsZ5n6sf3
         mu7kMNSSSPn8+/yJO6/xUdF2/7VyDIv32zc9rk+OPvfev++qugEputLewzVC4in3NQZG
         S8/g==
X-Gm-Message-State: AB4q+uFj8g5fqDsOoK91Fr+iblRL/qu6MmGIZ3cTW4I+m6g3ATSA05Aa
	2YLYT4dSCFrzHCi8mQgtL1qo82lJsM0NPGRz5MzBHzZmbnq/wymtp6UcJzITtgjk
X-Gm-Gg: AZFdTZfHF3pKIquy3W1sSLW9cXHPcXK/VMOelfMFLBNZW7JblxNhVw8JRDFSQ7o+3ka
	ycXy9EqmXNtQ4lo7xNQbmXD/oC7CD4qoaZbueFXURHN/ficEbcPDfigT2tRyutiaMH24lpimgtI
	nqHI3soRKZrQIkUOmo4FYzrQaYX/cg0Cg6ZG86ChRhG72IOfW2honhpZPMKCeZJ7e9lsj3HTfyT
	I+k0w+RBRsMLXtXhjhNqJHTAExheCVn9n9ugLI2cUpnYbXPnwm/RLCg9xBrNXnEEPkLvXoRGuQU
	qs/YShY4DUp94lOt2W9rMUDJZR7nmD4jyIFs5q1U/ejXI8yDQUDd2n7jNggEP0g0LMZuqNoV8ic
	VB1IlSgJJTS3CGMMD28+Ai95QjpQr0hYSGiZZtMSQyN3jSlWQNd7D3B5tAW541uSFwHcBwLUsz2
	2HliTQJ1KsClyI7Zg4TiZF8Y6HSMnmOBEANhgphkkLsCPhpheOA8avpg0Bx88r46yvF+8aQgneT
	RYBrMmsEFFhFx1DEbDhtDjPahQHgR4Je7fDjAURsU9BsiVNiWeCG02TGbunS4UzGhqffq3VSk+z
	KXnuDKEC6GGKquQ3pgEfuIiS9LRcbapF6wIq5mj9iUyj2ObQIKgre7Qd3rE7sAzm8oxB4kKWXFN
	zUYIphmLU1SnhL2r10NIGZvxENrcwwFzws0c=
X-Received: by 2002:a05:600c:a01:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdb24829ffmr79206115e9.0.1797783656579;
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm129622775e9.3.2026.12.20.08.20.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Message-ID: <cfc6a50b-a906-4681-a1ff-cc019b08c7ff@gmail.com>
Date: Sun, 20 Dec 2026 18:20:54 +0200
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
Subject: Re: [PATCH v2 0/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): all providers probe, and UFS,
USB, the BWMONs and the remoteprocs place their votes (visible in
interconnect_summary). The phone boots from UFS and suspends and resumes.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
