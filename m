Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983252;
	b=g5+z8uwCVXQgYX2UhtAmNIQR839ZQchqEeACF/9E8VSerQuWXvIVhMUNaHYh16Qov9Xp
	 CczTh9kjSVqB9SW0nUtxL2QqPtboPrCpHr0RdX+qRGHhtnf5V85SRSxbTBLlEU8t+49bF
	 F2YMIwg9R54oE984OVOJZ64BOHad432LOOpbpvSDOYhci8+it+Bta9TODJIlAjW4+LYee
	 rm2kaOfR/FlrAM+UAdHAEJGGxTls6EioJIr9TMcj/FDCH5pAC/uBcDDD3CpM7JDAFJ59m
	 XZlxvP1yTpDZeSE6FyhRbOM5JNw6BmXeet+3UMvIQ/hAAD/dvAf3MWDBE1Dct7Jb68Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=GH0fdDib3+DEibZWC6Mam8KClzNlweJ1RaK0ZJrzDak0iRcRyQ9NefB5BHp81buwxdMR
	 6v9pANDvSrNWBegwAFeNSni3PPNK8/Df+0lr5/Vcj5tWK6iXsSED13krseeR2DFULfzVJ
	 Z+YZLqnpqXWTtMnXTvmL7BZBfU0GuNQhAE5n6luzvnXDAfDEldg+5WwtXlp19oRnHc0Jf
	 8evsA2k8nblQxZvfyiOadACWtTCXAqppxtzgOMuUF7PqyPU3YNX7sOLHlcDurTFdUjh8j
	 JYk9Pe50MY67io9GeKkjEEo90H/X/xYzEEY1CJvUCiL1qb//0ucQc+OO0VGY+zfy7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1129B606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1129B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso851695e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=zxM3//1E6HX0tgpeiI4xdV+JH4nzbXsLJ7bfdRV2OyB+nubkzYhQ50iw4oTwqo71Zt
         8UwCtnF454+cPWIfSBfC5x3JMtwd6948hKqx/wqFrWnx4OM7zQE3YCVKPEZMqV2mVsKe
         3uuV5o9+k2NnwbwnGcKSjQAn7TzhkDLL6sbO61oZ15hbQ/jdwQsV1JGxEiYn45ICxMKH
         qdx8FcbKo+xKU6Yp5Im3E41JzzuU+3HqzbI0hxv5cMvcuF8a2qiT8kJtSC4uH/ZmT5sX
         60jeyy8ZKzGBiqhwlk15uHT5D54S4bYohvPEUW46Wc1I2T56W6FSLatGk8tFj3N6rGTE
         bAWA==
X-Gm-Message-State: AB4q+uEwKtQPM2/Tpwr/aRzjiorwhobSP1lNHEVR9NClDTXvqGdXHP4q
	8GB4k4DrxeAmrZqP4FdOwJIs+jjB3epYwe1QJT83BwiX8o5rDm/iK6cE
X-Gm-Gg: AZFdTZeAuEZT+jGvyByT+6n3fDfScaM9OYoIYskit6es6L/Pr1XxBzZKBLRwqc4AyAM
	bg178NBsjVGCrqvnNdE82fun8/F9mBBeSx7MJ4KAWms0abnwYhr3eLj6e3McjumPiXH2UmuWKHv
	zYK/qbmC7AQ4ot6H0HTeUIdS/cMcujIoJD/cUWsKnRx/faoqU3ZToJCrDgakp//sQ2c2NKeNazy
	Em2fFC5krvSSz0+Ro7PkdH6UoiI1kn2jTe2iz2AEYaY3vRjt6qz7RZSW2CbRocuHUpViL5mgzPB
	3PTz1X/ZgOzuDQAwxaOna3PXhXGoLd6sz9gu61Sx6N7E1t74XRSbvWOHSnx487iDoCmzYPEfZIa
	e3EzZsZuLTRIaSc1M7smFpXOAfj1Q4zUIaGGw8onAmLc0yjkWHCpHc9J075NxMRL3K37ePFc/yq
	X6CrtXtECSEAaF97RHAi0oPWtmSZUhFFkWyGTJxQ+V/VAhj4V+IA21iwDifs+QPGl1jroqpiekR
	b0I2IjhCBFN0NpS+ETAY+XnPqs8sxFqycZIe64mobRuZZjPjVeej2c/qVfqhYxjz1h+u4RH1MXw
	ejzhC58KG8INMruSgxHY/3+GeGCgpciyKhnWtr3asRLfYjJ5TZo9hD3+8HteaF/p7PBwv7WKbyK
	wld+6EqdErjkoblaufde+Nldd9WvTKtUmyX4=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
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
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
