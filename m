Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649486;
	b=AW5/8+LQcXEA1ERRuR9gj+JajkTgIscJBCmTNh0nziwLAZ7/JBlMK5yiq8jiNrMa7esz
	 hD9h7US3nrOAVx/c1xOXlq8mqTQMklpVlyFJNhwnEc2a27xyn/FzI84f2JEfkOjUA33lQ
	 4hbMW7+9mH6dHJvSZDFdBh0dsGTvcIUgF4mUUz08YVvQ1N8uMU/Th4+q4XQW6t0eJJadn
	 zleJwXDYWQtFliGbP5a9Xt1H59P4wehlwc1MIIKlBWnzFeSj8l12jreieG14nvv/kvfHL
	 7aBB5fHWBG5dcqfRePsUru/PK+KUf+gvo0hxFzQvH9D7rdH+BKT9Inud6H/A7mwAHtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
	b=L+G1O1M4RW22ErhGrIZFnB8FCGlkYTx/tdsH6TC2l3lZu1sjdTgx+yFj1GHWkxopUnxZ
	 Gu6yrEwuFmNNWb6l56HeAHa5a3BjmRjzRxdcAP5ifwPDmsHMtW63uC+okQJQ44Ob8IY4m
	 EfE2ur0RA7DNyor8rbQhPkQ3N3tWxP1cBN4MfhDMIbff+BKlbwdc/Yva98SJsWv2MSOS9
	 vh6V73W32J9Ka7OraM/BSireocvaxtklCf4xR0ev8mtolLR5ympcosiVsobRIQ3lQaOF+
	 iUXum/Q5f3stikyiFUZ3hVGGc0E0fh36KPYf8ywTPCcMnSUuCcv9rHyuWF+nolFNSsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfX0kQL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BB7606A335
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BB7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfX0kQL0
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so10898641fa.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:18:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649484; cv=none;
        d=google.com; s=arc-20260327;
        b=htzbuhc0BVP/ZZ8lNCtub6KWlQdtXhW8o/ZxyKY423vDnqPNW/eMyWH28q9+/Jb4OI
         vfhi1M79WnczaNCKm7IpSdLXcQzYTLTDrAK0CY6coeisym8n0zXHeBQNIXI8oiu8jk+B
         Dh/6U6dd6PDfp+82KulCPViOY+aNi9zn6Ewoesmfdz5I8mR2CjvwpXcaKtWz3nhayNwt
         RgmfcE0ZQfh86t9WUaIvW0RjEyH4Qs/PewLg9teHQAF6cVMRyGnlB01+yIDiZnY1kR1G
         XIhZH4emVT2dDhd0IDa0W6MmJZ8kxhP3mUCWMVPEEmlDH7f0SawyfgdvBEcmAg13B5mE
         ZG9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        fh=rIUx3eRNmDLjDG4Q7gYuStcJNYdSkFQgNh7gR4ZtpIM=;
        b=IP3Xc4ed/8PyJsjVQTW/7jUPTodeU9pY061fjv5bO4GfXzFbVef54PLnVl5mxs5sd1
         3biHB/SImEe2cq2Vhx7fr7/HufP7sLc7jFYO2mtaT7fUwLVRc6a7VHKCrlTZqSQawt6a
         T+n+I+LcTaTXYVZERo0v2zaT99m3mcr0OpH015tyb0lDnCZS0y8+W/qXlO8yOIeHQkB8
         LYvmjnRLkWJIODcPilX8I0VTuy56KBv/7cokbNX6WsH9ZPqj7UqUJuD1sxK+R+N5fkCb
         7h9kaSvfYlsVNSf52sncAD+qMyzy4AFJx/+7ktiZi9bXYMHatkNYgYawcmX9koSPvjcP
         C56w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649484; x=1797254284; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        b=zfX0kQL0RaSRe+7368WF3cZ+mgWdDg5drusTbuk92gCpqfIbaosZk/avmzaEblRwRn
         RFHv1bnj5qSzOP9PMaDwRoRpteohUek9B65JX6jFaIIQ7i+ri0WK9DNRhM70ERGo0Y9F
         lXqVuAgGoFyOgu50OVPLO6iKoZs2WblR2VnZyrSlync27kPFRRMLEVgRS8+WHmrxGHwT
         estRfvKJ/WkPwHlKGOkzezd1JvK/RA1wv1To7E2sSzsZhVtgkV10yqaDaWWaC5a2cfPk
         95kA4w0P3x/ZUkez8V4BnO0l7wKDEdDIa8ymacAYfFZiHlCdzItM9pAzwzfOXi4/oXx/
         SFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649484; x=1797254284;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        b=o04RcILMlDODdGSSJAOkQ1Uys1QQ3K+pmT6MXxIxCpUvYIcPTaraBsPrfARFoFuZmI
         9WVB7TTB9nimpVWJHRXa7ORPrlWmxGPjwVP1MyqV+7QDf3yX7HIqObdpKocRPjaOwOvw
         KSJ5C1XFS8N1SUnrNrNGPg+/JCNdgQqoeRX0RPTn7nARVuNgJNYMph0051X9a7WkcxeM
         L6qlxURRnpYb6jGhReDesBgpBwaEslhBDtgPwACLSCxnLulNVLD7hOxfAXZTkdMYcCH1
         z7PSAl2P7n1JYbJLwjp5D2jeGbbl86K9l5UdMI4pX11ynbpNggCILJaYG/Kpv7OoYe/O
         HxGQ==
X-Forwarded-Encrypted: i=1; AL+hErGpTaSvlVn4XxveMDM8920Ve7PyIV1tJFOaOWJ/2jMX8eTzCXBRKG41v7rKylOPFVxD3IxEz/QdYplTRefP@vger.kernel.org
X-Gm-Message-State: AB4q+uFHwmdqxvcbwidnvLuqDk2+7agLNdWnC+YO0GmdD4swKGxO24wW
	ptrMmrvRap3U1l+6hn1j8B5Gin/rqGI41BEVMfV0DCQzWxHABHJMnTl9dK/TBil4jJWVUiYxBN/
	7VWu2FatWGbXX7dBuKPReG9X7ZX7Piyk=
X-Gm-Gg: AZFdTZfUHINK9SKTk8ocKV4nT15NRg1K6/eJwUef55sKExs9bN0c2AbXumOQXHF30Mh
	kUp1mejkHQcyt7ZcMODvUsdz8fh2YZY6M9kyqKg+E9LLOHVoDx8C/kHr4rlJJw63nQ0KAeQMzgO
	BHGRIh2FAxeEe3jDRFYyAbSB8FXEoOGA25WUUqL2eiYQ2Cgw/SVOmGGYyWttn03bFDwMCG84ZLv
	INHhKQFp6Fc11GtuExD71bV3gXTBfFbp+gxBailCz75CiabWIDB59yfcm/q3LrztIEvAd7RBlFh
	lh1f+OAdp/TmsZ+/CFdU4bRlFxd5yZJhcS8XbSujMUKYg58rrQj6SJAm8NpajiTQ05mlSfDaCfB
	SuhzHJOuk4qVZ2mIOKD2bAVsZfdUwTvXRprVlngpoDywZPTynk+7+HgbrsveSKcGnpquVwfOD+G
	J4oJf3uKb9mMoaQRXd
X-Received: by 2002:a05:651c:1441:b0:3a9:8775:5f11 with SMTP id
 38308e7fff4ca-3aff0e2a017mr29282931fa.4.1796649484282; Mon, 07 Dec 2026
 05:18:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 05:18:03 -0800
In-Reply-To: <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com> <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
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
Date: Mon, 7 Dec 2026 05:18:03 -0800
X-Gm-Features: Aa3M54ryIVDqKa31dEs7ZpWsH4i6c8Nb1ZfjYmaAb-Zv0BY0d8kYR_Omr_R4DgQ
Message-ID: <CAPcTEm9FVT18VaLSdej4xzTEbMziJBG=RUzD194otb2D8wDYtA@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-sound@vger.kernel.org, 
	Srinivas Kandagatla <srini@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 12:45:50PM +0100, Konrad Dybcio wrote:
> > +			qcom,controlled-remotely;
> > +			num-channels = <31>;
>
> Please read back base+0x1008 at runtime (BAM_NUM_PIPES)
>
> If it reads back as nonzero, we can drop this property I think

Good catch on the channel count: checking bam_tgt_config / bam_sec_config
for 0x17184000 in SC8180X's qcadsp8180.mbn shows pipe masks 0x0003ffe7
(ADSP EE0) and 0x007c0018 (APSS EE1), i.e. 0x007fffff = 23 pipes (0..22,
reg window 0x2a000, 4 EEs), matching sdm845.dtsi rather than 31.

We still need num-channels (and qcom,num-ees) in DT though: without
bam_clk, bam_dma_probe() rejects a missing num-channels with -EINVAL
before bam_init(), and slimbam can probe before remoteproc_adsp boots and
clocks LPASS (plus qcom,bam-dma.yaml requires both with
qcom,controlled-remotely).

I'll update num-channels = <23>, reg size 0x2a000, qcom,num-ees = <4>, and
the 0x8 SMMU SID mask on both nodes in v2.

Best regards,
Robert
