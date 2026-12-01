Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148075;
	b=oUbe1caeSk7T1q0XLH6LDK9KulQE834WUrDwCcN73YgNbSLS64ueCduazkmvrFg2O8A0
	 wTFWn1j6CYZN3XImqETg8dQYCl4j+EaV5bIn9AnWe+tnND0vtoM+1JkdNQkN+iwYyBvLG
	 K/BUqCTtu51PYr9wjyYKi7hTm34FY1WybluTnrNk0p4PXpm4FL5NRLw7wfOX5jYURabNt
	 stdr94r8jNEUctxMex5Z+1e/DK6wyDj9eCZpeSpQyjmOP/dX3/++LLXnr4o3ygejcRBL1
	 VScp2w28qiZq6bIxi+PC+bUV63dQcNCfp3prCVA23R+24cWCvAEsMOsZzmSr+l6Y8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
	b=npO+KgDtgmRHOKED/yLOJD+I1qGJ24DaXbqWDRBkU/Y++gwLmr5UEFIUP8BJx9VZg5Zj
	 slsA/jxAuLd002TWJ1qIMKkhfg1s4P0CM+5OzywjuPjZbuSs5SI/DeBAOq5tPlAFk4xCS
	 GnnahcWiFrpYj/HWW9P0PsYMOXyYjsmP9qJdZWMhxhavLQiyYgc6kthLSt4FRoSq3x6+V
	 ohgwG2wLDgRlJTUhpdTaBO7b3BzfJLIZ8CTbaTdtFiidNHvyRYs1b1KOdWLN22dH/zVHD
	 uhFYE9nlND7o1peSA6NSVsOirJbaQ8aWY+Izq34StRlkHHG8Dz2gtN9+D7/YtwlvlOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n4R0ep1c;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A561D606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 18:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A561D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n4R0ep1c
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3edaso8278390f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796148073; x=1796752873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
        b=n4R0ep1c0ZqMO/VtbECz4bb9vwskxUD5X2bj1dT8TLvFQf4d8HNdTePH14GTyt/LWu
         KXPn8PmBXJ4PAjtnSLbKD/DVsbwKC2jTEw8IBnH4PswgPQ2wzoE3bffdNnAeDdDRfviw
         laIVw55gMcTupzXrT8LdxpqXt2BxtYl/dSb4+nvqbFWAsET/vEEWvf3zp8joHccHmxa2
         P2jeLGMdxK1jtgGIdyJknrgISsWx6CawSPE8m5hp4TmqH2kMLjn+OO2K/lwcBAvyXjvU
         dHktMXkDrmAgBPJZPt/NZ4YM+Mno2OToLi4aiRo0lPeYpuleJD2NbHKTiO3Up3uIUC3W
         V/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148073; x=1796752873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
        b=HhlxZLFG0IWmPf3CD9WDC7moOmKbbUo1GdKWbRoXkL2LQUgaXfz67ZVM+gq55M64qZ
         lyM/+bX52lzKcjIQHvYfjisVxmavDt13ki6tOI4NQRNOi+R2e3OzOPJG2cN4WhQu1IWp
         K9tw9Bv/CZMRjohGtZodKz/oeEWvhXZrcpbeIbKBW7msu3UfWfbd3crTF9im1rjO8iVb
         kduCeukPGh9RyncuLjdk8B19IjwEqkL0k8m8Ph7MaXzZRGAY2zVXl8xIQ3hOm/tYYPWo
         /0B82q1aU6397EkXviD3mVEgG3jzObSnjhq8pJVxRDGPDXwRNVkiSqh23e4unPVNkuS6
         EB0g==
X-Forwarded-Encrypted: i=1; AL+hErH2YeW5N7lKpl95yrzkJmJKq1leuMbKx3KqYBiSeDbm24OqZR4SWixeC623ZGFOk1ZbCuR4gjtgzbUinNBA@vger.kernel.org
X-Gm-Message-State: APuU4Z8SXqXDskPUoI605JRFzvWAR1ApNmHEBX9F758yHVoJcdi7kI42
	u1Nzn6uxo6gQJGqdqznEvs9rYcVWAKf6p/SBAkl/GMj4I+p9qZq0Ug4ddob/peTY3Ks=
X-Gm-Gg: AZFdTZcb6tfXVlomDxnhhVjjJ4CDvl2bBOXv19TwMv1kDO2GPiT1WknKlqiqGF7kYfX
	cvPK4UioU4pbwAceKsijzwV0bo8Wcbs+PTfo8lfJtVVD8tp2bqL6WY0JM6GUqatfxSB6tIcmeUD
	bYPMWzS1SFnfXcqen+zTbqT3oohX9XhbqrFWLC3kCVrDoIwwzWOQqvWau9qrGD7TwzRilP5LvGD
	yxlZUGAIMLzPPjfyeZjA4KHG0/X2y8M3GV7T9nC8Pp2Zdd92JreRcrajUIzTGW/MoZmaac/G2lK
	ooK9lzAtV+o5QF3Q4nGGNBM4JNmOHbeOVFEJ1W9imerwg5eSUWg1TscPKNRfc3Y7tep4NKot5i/
	P3rWS12Ca0jKHjJ4ce1LD+UwxUBE4xq+Z1OiPPLVGr6T4SnqWtP6yg0V4G9AGxBMBjBzUsOFLO/
	aZKypBjm+R6yqxBLWba4Y3eODm+tp22VyN1QEHAB4opfQzr5tlwidaRJ6l8t5FtLBt3ByuoHR/e
	xdGpzQTeOOctvv0wLUy6wq4WOS/Ua8iObGFZgjPOc3rG00GiBYglHfs582UqA6PWBXVrq7V8BbH
	Cg7IvS+52bnKBIcOuBOx2WYuqNFece6Kn7WErf4=
X-Received: by 2002:a05:6000:2288:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4abab6de737mr68906824f8f.2.1796148072963;
        Tue, 01 Dec 2026 10:01:12 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:dbbb:7544:9b05:5bdd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm60491484f8f.45.2026.12.01.10.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:01:12 -0800 (PST)
Date: Tue, 1 Dec 2026 19:00:55 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
Message-ID: <aw8LV05wdcpOf5St@linaro.org>
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128235912.978710-1-vlwwwwww@gmail.com>

On Sun, Nov 29, 2026 at 02:59:12AM +0300, Vladimir Bely wrote:
> MSM8916 already defines the bimc/snoc interconnect providers and the
> qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
> is missing the mdp0-mem interconnect path.
> 
> Without it, mdp5 logs "No interconnect support may cause display
> underflows!" on boot and does not vote for memory bus bandwidth, leading
> to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
> timeouts, and subsequent IOMMU context faults under memory/I/O load.
> 

Is that something you actually reproduced or just a theory based on the
harmless log message? The current setup has been used on hundreds of
devices over the past years and I have never seen any reports of actual
display underflows.

The reason why it should work fine without this property is that the
MSM8916 interconnect driver does not have .sync_state() defined, so
effectively we should run with all interconnect clocks maxed all the
time.

It would be nice to enable proper interconnect scaling on these older
SoCs, but in practice this is a "all or nothing" thing. All drivers must
vote for neccessary bandwidth or we'll run into bad performance as soon
as the display gets disabled.

I would expect that adding individual interconnect properties without
enabling sync_state() makes no or only very little difference in
practice. On the other hand, it adds yet another setup that we will need
to support for DT ABI compatibility later. The current setup is easy to
detect because there are no interconnect consumers at all, merging this
patch would make this more complex.

Investigating which drivers currently still lack interconnect support in
msm8916.dtsi and adding support for these would be much appreciated on
the other hand. :-)

Thanks,
Stephan
