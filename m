Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720924;
	b=5D3u+3I2eMg3j2wjCr6ikkptSyAIOWtQOPfvlqusHXqZ9xumIFbLIhtE/hSAMuBAm/gR
	 8x4aW77A2IlzHU7n9Y2OZXadxOV6V9+Ll39lbI8OD3MyjKgzCJpoX52UBVfltUhsHowWe
	 2rNHvxC5C8j8h2stHdpVDlmVk3TVr0P22fDy75epUZ8kb3EJICYq9F6qoNEkfgi81LD7A
	 xx7K/OUTcUCzNT6UnV3qeT2b1SX3H20LQ11TeDpCCGAGo2POgZVfyypA2+DZ9w8wI/fuX
	 cKDVZdji+6UpEmW+2IFNykerlahYb0onhKApayGQxs3mGFMylNSXLKkga1uZgAFZ+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720924;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
	b=sn+oHJOj5jrbb9m1d/9ccvVA9KuGoH4ker8diKEwiP0a8mhid/1v9Hxl17Ttp2FVODhO
	 UnXPvSNMFXcVWcII6mDONweNqIjmDJ7OnDrt/F18oLuywzD0yc/qHK6MHKJJSKJtsp/H8
	 hOOYRLLmZDP8aTUPGp8J8ggZ6L0jhHVyZOIluZ/3rJE55uMXgUdbBuNlMeQveCs1bn5jK
	 T8qKW4OCDqs/r6DLvIFtkmKeYfWTiLtix7A5Tt9hxwJnhfXBO0zWpC/ZZSSRdD0N4lf3M
	 q6A7k+ahEQdFMOt4ZREUggg9Sj38bxEY2ABz3sq5Z9UvpIv+3i1Uu+lklVFYbsGpB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.234
Received: from out-234.mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2DE606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2DE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798720916; v=1; x=1799325716;
 b=s2WD7q3wSb674a2/BZB7GAi5SE4M6XnyvrfLcpJnvyi2GMbpw7+nwFh/0QkJnq3clgGA2MC9
 53elfx0Cr1d6qu+hoCkIzSVU03QkbpiUARH6iQXQEEgX0UJ1RKSbnV3o28k1mowKZNIwU6PpKiN
 P6oFqzq6UZJzyp/bnu6OW3xI=
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8a2613e8fbb03caf;
	Thu, 31 Dec 2026 12:41:56 +0000
X-Mizu-Trace-ID: 8a2613e8fbb03caf
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYXCLFVFOVK.2KFC5WYTV6FPS@alps1.migadu.com>
References: <sashiko-outbox-293918@kernel.org>
In-Reply-To: <sashiko-outbox-293918@kernel.org>
Subject: Re: [PATCH v2 3/4] spmi: Add a GPIO bus controller
Cc: <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "David Collins"
 <david.collins@oss.qualcomm.com>, <linux-kernel@vger.kernel.org>,
 <trijalsaha2012@gmail.com>
To: <sashiko-reviews@lists.linux.dev>
From: "Luka Gejak" <luka.gejak@linux.dev>
Date: Thu, 31 Dec 2026 12:41:56 +0000

On 12/31/2026 01:21 PM, sashiko-bot@kernel.org wrote:
> Does spmi_gpio_bus_park() release SDATA too early?

Google's SPMI driver [1] also releases SDATA just before pulling SCLK
low. I couldn't verify whether the specification requires SDATA to
remain driven low through the falling edge, so I'd prefer to leave
that as is unless there is a reason to change it.

[ ... ]

> Is the 16-bit address byte order reversed here for extended long commands=
?

I think the address order is correct. Google's driver sends the upper
byte first for both reads and writes. For example, the S5910 driver [2]
reads register 0x020e to check the low power mode. Swapping the bytes
would give 0x0e02, outside the range the driver allows.

[1] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/spmi/spmi_bit_bang.c
[2] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/misc/s5910/s5910.c

Best regards,
Luka Gejak
