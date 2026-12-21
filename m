Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890152;
	b=Sat7jMTKZYFvWF1UFSrtT4sY/8ieoOYqi53ocIQS0USm66qLHfviA2Wb5z4tUpNcV1gf
	 a5HofeFImZS50zu+bqdZi5VfCulJpEpbMiszUoGRWvQo24mXmoEEOSytIi7eIc2ZIsEV1
	 tCypCWPTDnDayS+Zw4F+uyn8aXVMB/VJbve1kvcssEdMq6v7lnbhy+4XeJciJ7Zn7Gm1J
	 O+xUPWwm0MtTgrB3gFa8hWxtLmh+Kg3L7qxNl19LLyS6ZUS6Ybwif6MRaPT6hXUKxHSUz
	 I0mYQ6dFaQ1L5AJsnQ0aq6uuljvGjPb8DQNwM5iypQfvC25dAVEI5zX8RehA59hIucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
	b=yTGtgast4y1nU93ig7lBB8/FO5ObJwTMRMBc9hmoErsAOzmnuoSpYaRBK092LL8NnoI5
	 Y0B+i5B2i4LQQWw+pVeIspZv5GYY9g3hajV5J/C5Hh+D+RUFIOHfEsc/rUsKF7VadyQBZ
	 /eZAxdMYexnHmBqm4KKTAdu0xMttkHT5LJEljShl9WDpibqKwUw4MDhuwmxslF/WgZMZz
	 RGqhVyzFWkMU/6ml1G42FLS4SqpmMXuJoRfGzd63h+6ZwaYT3AZNt2wJ7zGrl1mmn5VlV
	 rvHGyrQBiiBQpk1G6r5KKx5unI7EnIbSy80cBRKEe30GVTbE1C27BItVHElMapl3Nmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUV693PT;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E864F606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E864F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUV693PT
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so131699a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890150; x=1798494950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
        b=kUV693PTG9WiHP4893NYh+2iOsowQKXjUYkAVJGdebPUvUeZCyqJaFyw/y9DIcHZTB
         TbZcxSROD10W8hKtdwQzRwKqBmAO/sIHiGAr/B38N5Yg8LscryTJhFetELLp9n96yMIr
         ccFh82H1updj5UQVruxesirxVOFoIRVahqxRYzo8jBvIeekM5QEBP+Vp8w86LZIsyGAZ
         Rpz1vvoHOQeVV8yof1RPs/O714ivj6GjP/xzJD6W1u0gXW10H17m0lYWN76UdrpMlyW6
         LIK+mVYKQ/ufoJ+rTQt38RbJzvVxHSOkiwwTKIMKq7dsZRGrwBjE1cIdDX2tIGRf5c6c
         3orA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890150; x=1798494950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
        b=qpbHCTv8XhF9ycwSD8fzHksh6lCD80lqrMUrlYT27ULaiGQwN7JTLGUoPGtZrTRxqF
         hnkzyFi2JsZA8CP20dMFLVSA4GHM/ln+Pa9i+DwgVVI8v3zk89wSxLPIqR0mBzaMD733
         vUBPVRO7db7dHn6QpTagrWO7rtA+b9n1XvfZUrBndD1GVH8MNT2z6IbYwxnR7CsrxMpp
         howzPweLH03tXjU/6b0zayoRLFXnw/4qC8RPs7AVv40MalyVQJA12q1YVd/TExq2CrRB
         7vhJs/qLRSVOfnTrREevW4KQ+1w/sOumSa9WrfpsrHaqpnCi21xNVOeaRKONDHJsUjAY
         tD6g==
X-Forwarded-Encrypted: i=1; AL+hErFozNj6FTCXo8L+vhvslPLeAeI6b9YUJYNooiYVHvfIam/2mUr9YXlI6ZuoqStL6hpQIxi2ZyopxkXnUANl@vger.kernel.org
X-Gm-Message-State: AB4q+uH80xj2Udodh3rPuOdOMqQkKX/m5YBVedUE6YwppOS1hNAl1Nsx
	V/K/SjHm938wRB+JRwF8w8LNwmdrj8y6hvxHJpC0yJIyEtfgY70OEFN74PpqgFm9FQ==
X-Gm-Gg: AZFdTZfdlGzw0EINk3MS9DSgb26l+LuFJI4hUOJ2ImswWrLmDZ3ZUEibrYzVypgI5vM
	tFJTFiSKNWcX1NwgSRdV49HZd0C7p8W64kWu2E46YRKXaD1VkgwBLGb7dTF6quBJTnyiXFulYuu
	P8YCGsWi+92G77JkMf9cFtzLNMqMDl1uehFCm2nbaX6u/5NliZpkxvtbrrXk4bNZQU/kHtnDEiy
	TkLw6EvduPSTYEQOvmnIWvyo13tIiT0+XeLG54eV16kP0gfaX9lj0r0w5dVsxNZJaap6jGdDG2s
	1VIt0A2BudBjygn66MJGvT+T3VKoXVsZ7gfZo9gIzTMALCyvoIbUlnoNAZZo19qquMZE8L7TbQw
	//K0XIvipFLFYVetNX9Yf+civUzpnhB4AJmME+YQ+5bZH0u5RS3EQSTjrLedVMFQjbwSfHpBdL/
	ghiJE7dCQ8Iwcriwjjsed4MXATRZWDEobL4VEbKDRbjSaIunMh805tMBHUFv+LRrmEupzd8qcHF
	DB6ULMA1xJ8birScI94eZvTWlI4o7p4S0PHVjKVZBbpSFI6UscunZFpeMR/M91741BqfSlMijz2
	b3nfyYEZQUOYZSOWdFmq5+urDF2i1N+rQMRoNIO29Vn9Vcxp7teVeVB+IrdoyReeMCxkW8RdAT7
	pdrGzY4q72Jc7cW62ukjIzzlRUnUo900S/hIodFRgSCv0KSTfQ9e39sJdmFpjLb8SmVzszU/vRY
	5Y+UN6av3DJOau48L7W+P9B+ZqJGQGWocfWIpLtMyvpNqg/dWv2S3yTnu6Gls=
X-Received: by 2002:a05:6402:13c3:b0:6d0:81be:a72c with SMTP id 4fb4d7f45d1cf-6d081bea853mr3414504a12.6.1797890149905;
        Mon, 21 Dec 2026 13:55:49 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2f20eaff2sm21704a12.31.2026.12.21.13.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:55:48 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: konrad.dybcio@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	barnabas.czeman@mainlining.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
Date: Mon, 21 Dec 2026 22:55:47 +0100
Message-ID: <20261221215547.7726-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
References: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Konrad,

On Mon, 21 Dec 2026 12:08:56 +0100, Konrad Dybcio wrote:
> SM6115 and agatti are an unrelated and misguiding mention,
> they're different SoCs.

Thanks for the review. I'll drop the references to SM6115 and agatti
and remove the testing paragraph from the commit message.

> This is theoretically good, but it's implicit that you tested this
> unless you said otherwise and it doesn't help that you tested on a
> kernel that's much older than linux-next (which is now tracking
> what will be v7.5)

I've also retested on next-20261221 with the Mi A3, confirming both
cluster idle states and successful suspend/resume.

Will send v2.

Thanks,
Majid
