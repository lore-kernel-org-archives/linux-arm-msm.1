Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317854;
	b=KxHkyIzbb3Dq3HbskTebAQNkuN3nfxyyUpZ0xbbJvDXFw3Itrjb2S9HV4zmKxBhsic/T
	 Z0nTIwHplLgrc7JJ6heSUWgDNUNzG1k3+TqfaiBBwe1FfS2sd2UaEKvDTyfpVFdrHwKBA
	 A7OwpRIXI1ZmxnER5q5doiiT59qAWMcF0/m0lxQvge36XI9/6NGM3HYbt5HV46n7kfuuD
	 Go0ceiA+1cV0ELl/bYcO0xbTLH1/Df/ByPv/4o3Ky3PpgdXVpY1G3lJXTv1X1EX22qu5S
	 5V8Pn6X7RvdKSdRvvZQ07TnIk5tE7jCW9BoB533/45NVuYiPRiPZhOK+vuGHNzqZ0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID;
	bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
	b=awoFCCT+5pBPSJx04lQJovn5nzRrJQNPalcrUNXezindYdjmZb0x9XGNWK9GDQchGckk
	 5qmaw+E2sQQWwrZBTbDwLfqVI7ohldCfMB8iy4mlAGmp4oCrtee9dNXyxmcWWHkno026h
	 sBjY/y2QydXIzhhfIFL9eqCd3a2V5N0hrIOXMZy+YE5WQjsO9/FgQKpVs5nQ8E+pebGbc
	 GSLJWCIY3AKGKiqqvhJX3bp0P98aNG2DwtVFTHCaTES7nChQB3Gt32sb1g97TeCF/6bWs
	 PuQa4zmF37Jfulhjawx6t+o1UTqGvO0vcFK5CPGTMxCsQtuVgaXIqaFRseMAZ8CzvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sirl8zKA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBE3606A336
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 17:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBE3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sirl8zKA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so64271f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317852; x=1796922652; darn=vger.kernel.org;
        h=message-id:references:in-reply-to:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
        b=Sirl8zKAQsIYD0mt2k9Piy5it8nlC6QtWfukuqrkDcSKarUWq55usEJxb7Mj7IdOqk
         MgA+gO14/aMMm8LtB/nybWyDJuA6rbbMB9/MqJ0Qsy/zd00yPx28f1Y5ICsvH/27oRm7
         YFEzeEAazAiu0H19JAWi1CDrnzP6T1Rt+GkOwKl5GD0//S8ULLuVfd/jo6qqgkMQrLWt
         rJrDI4RWAnvQQw75e6JpIYgob0dETY1HTIr091gt33V+AkVqKcPwBGz9afijW3eSZPK1
         k7kYG5WczspvPWfrV6hQ40mvEb+TR7OFYBflXTW5SnGcjfhQGgQO9Qxv8dOXN7qvWk/j
         Bx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317852; x=1796922652;
        h=message-id:references:in-reply-to:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
        b=XPc/tFhMydLQahdlu0oEJkzae/NUQOylqQaOK6MPpRsnV6+eFTJRdsAhX1l6mWHvjx
         +dAtxNN8Dx2H/mRS0Fqfb1DEhszszHYJacux1ke2w+c2qVs41Y8kltj//xpLXKJaA2jP
         p+0cI35hqTztWPVWnjJ6RgadIUOG6jHBFwhVENksfuzWHZ9SDAtb53PYGz8Jp+ClurND
         /RK+aHceT/C/BYmSyAuoCf/hl7BytTrtPwNygiggTi3eAB4xTLVvpxL8nu7JmxvfAlA0
         H82MH4vlFeZm5yGogzSdKMfST9knWlU76SrGe+bAMtLiGpbZtxVC/E3iNmgZqFpjdOJt
         194A==
X-Forwarded-Encrypted: i=1; AL+hErERLoWFwenVvPagWomo9B+2O+uflL6M2J/vbxSyaOM7PNKuZHQjvb+p0G084oE0ySCLBJMEnVry8zbqpLo0@vger.kernel.org
X-Gm-Message-State: APuU4Z8/VdPd/bO9rNHyriV1rLZkq1D4Cp/i6hE3c7A4iRzFm0wpvaZp
	RO1AdLx/aF5dWPJIqaX7muqpRYM451xZY7FccQ9T0j+srSkaedXomCBO
X-Gm-Gg: AZFdTZfTio59tKcHv4FIB9rjfx09Z2eOSBU/Ji3m43P68EfJ5baTXTvUyfV9p9KSW0E
	dx8kq4JcfjiBn/tTwQBzjFHq4YmTkvlXAV1A2rVrgPdNb8KMBxVvvutRaN6VUpbsyhgALBGlUqz
	cmxl2qQdZb9QOUiD0mtYPrJ4SbuHhA+zGTpc6fAXjamOT11n3KjVz9EDimC4CF5u8Q1pL8n/eLQ
	wtpC8SsAToOsHDJyZxyrooTiBiv5QzU+XfGPB0Ve6i2UNCzZmBluT+xMxPwb4lDsaHvARzvVTqn
	SlHvdzv7YsB+YpifeJ28yvpWC1g1qY73lJWNOpDYMSdPWa2VsT1rFfXpu0tFBEcMFxQ/kBsnDnj
	d2+1MLP04zERPTpBkgHVagSmgwRpvwFtXq71u8QppaBU+nRvO+NAmnxOMUYDCLoXeP/lY3zJ1Tv
	BcySq6kveVnmngeYMBYASYdyDuL0VI7MiJVGfbe0kqDcd+LuEN8Z1yPKX8bP7S0QQeVUeQiP0qV
	31PJyiVf14byCkWjp+qnJYeTewvAP9lEteqGUrH8HRmyOETaCltxmJDSDcIvEVzeY+pxMC5ahu5
	xA8txon1luEnyWLxmz62zq6W2hSZv4c=
X-Received: by 2002:a05:6000:1889:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4abab5ea3b3mr104196406f8f.8.1796317852525;
        Thu, 03 Dec 2026 09:10:52 -0800 (PST)
Received: from [127.0.1.1] ([165.50.86.148])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm226803f8f.55.2026.12.03.09.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:10:51 -0800 (PST)
Date: Thu, 03 Dec 2026 09:10:51 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: Daniel Carter <yass27106@gmail.com>
To: krzk@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 yass27106@gmail.com
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: add device tree for Asus
 Vivobook 16 X1607QA
In-Reply-To: <2920a713778046808ee4a8c2b12002f2@gmail.com>
References: <45f11591823b4395aa19dd3a3ee6dc90@gmail.com>
 <954a5e65e7424694ba29836fba08c802@gmail.com>
 <6fc5be59b56e42728e33595d5415441f@gmail.com>
 <2920a713778046808ee4a8c2b12002f2@gmail.com>
Message-ID: <1c52fb1d3f6b43babd0432e44fbc18d3@gmail.com>

SGkgS3J6eXN6dG9mLCBoaSBhbGwsCgpBIHNob3J0IHVwZGF0ZSByYXRoZXIgdGhhbiBhIGJhcmUg
cGluZywgYmVjYXVzZSBpdCBhbnN3ZXJzIHRoZSBwYW5lbApxdWVzdGlvbiBJIGxlZnQgb3BlbiBp
biBteSBwcmV2aW91cyBtZXNzYWdlLgoKVGhlIHBhbmVsIHVzZWQgaW4gdGhpcyBjaGFzc2lzIGlz
IG5vdyBpZGVudGlmaWVkOiBhbm90aGVyIFgxNjA3UUEgb3duZXIKcmVwb3J0ZWQgQk9FIHByb2R1
Y3QgY29kZSAweDBjMTQgKE5FMTYwV1VNLU40MSksIDE5MjB4MTIwMCBhdCA2MCBIeiwgd2hpY2gK
bWF0Y2hlcyB0aGUgcGFuZWwgbGlzdGVkIGZvciB0aGlzIG1vZGVsLiBUaGF0IHBhbmVsIGlzIG5v
dCBkZXNjcmliZWQgaW4KcGFuZWwtZWRwIHlldCwgc28gMi8zIGtlZXBzIHRoZSBkaXNwbGF5IG5v
ZGUgaW5oZXJpdGVkIGZyb20gdGhlIHNoYXJlZApWaXZvYm9vayBTIDE1IGR0c2ksIHdoaWNoIGlz
IHRoZSBjb25maWd1cmF0aW9uIGtub3duIHRvIHdvcmsgb24gdGhpcwptYWNoaW5lLCBhbmQgdGhl
IGV4YWN0IHBhbmVsIGRlc2NyaXB0aW9uIGNhbiBmb2xsb3cgYXMgYSBzbWFsbCBzZXBhcmF0ZQpw
YXRjaCBvbmNlIHRoZSBib2FyZCBpcyBpbi4KCk5vdGhpbmcgZWxzZSBjaGFuZ2VkIGluIHRoZSBz
ZXJpZXM6IDEvMyBoYXMgeW91ciBBY2tlZC1ieSwgMy8zIGhhcyBTcmluaSdzClJldmlld2VkLWJ5
LCBhbmQgMi8zIGlzIHRoZSBvbmx5IHBhdGNoIHN0aWxsIGF3YWl0aW5nIHJldmlldy4KCklmIHRo
ZXJlIGlzIGFueXRoaW5nIHlvdSB3b3VsZCBsaWtlIGNoYW5nZWQgaW4gMi8zLCBJIHdpbGwgc2Vu
ZCBhIG5ldwp2ZXJzaW9uIHJpZ2h0IGF3YXk7IG90aGVyd2lzZSBJIHdpbGwgbGVhdmUgaXQgd2l0
aCB5b3UuCgpCZXN0IHJlZ2FyZHMsCkRhbmllbCBDYXJ0ZXIK
