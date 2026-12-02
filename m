Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213075;
	b=o24JhihkOLDUo+zXCKRTx1e/JRJS/5Q8w83i7YaHW8HKUaDL8CQMJf5C3bT1n95FL9V7
	 NQaEhQQM9pwNCtcOV+zkJ+E5GWFfRsEYw3wvQ4q4UXzIawrx6mZVpXGSS++rP8dDPebbO
	 vyNt3NubBbszO9LtfnapTGbAOyEBgZY+LnD8yMJirSD3OMBJrdbYYbi6kNZRmYQ6yf+mI
	 zMxzWpuSehpl1TdMr3Oq+0CvzQUx4bK5CxAxOTevXHSLtEW37YF4ssRNA8q7QJ7VqpGUE
	 P1x11F5GynRzLf6VpVenz0bfBue4SNcOF95ZAPsVmosPzG6N3fJ/dJToQJ7vafPG38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
	b=fd+wTcefRdZ1i84Gaj/mRtZ77NGtgJaBSsvs7e4eibBeObjEMO5NgtGCRMkY/ph7CICm
	 HvjxaJGfVElVwRLaFO2zsmYojUgEL3eDyvTxUztTFsc4wjc275gfbbrQwL44OQGTewFsF
	 5nQJg0HsvVROrzpBjkRhI6PP3+LfRZhI+UFhGh7wsrYHDjiygDtEaRSK7naQ9eOQ9VxdZ
	 NVDjlP92JAdmrLGLniNf6LUjXf+twRz0GUVrQGi6HInw3bXny2VwhhkCjcX+42PzT3G8e
	 AbyA2qMBo01ZlUy8VTUGY7YsJKrvVsqRvhw4wgtBWluD/W6hOrkHwFsIo2bOZ8o1RmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrB6yvYX;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985FF606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985FF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrB6yvYX
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5126505cb3so1754553666b.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213073; x=1796817873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
        b=NrB6yvYXiwOUaJmclIpZvsYoiH8x+u698owbqR68RYp2tw41VvNXB23wFyCOIfvCaS
         jC/NznutUHEGYf8ZZOEMyyQiCAKS6ke+OM2tyQp6yqiluryyUgMRbznXgBLdpjK+sHwG
         oKGK6Bgr4XRLEFgxXsOICC5KGW7u6rx/iLXwdrZYkMkkY8PhVHqXklK5dOWo8vqJCN/c
         Vq72ZFm4IAwbV1F/GZyja9Dbq+SfxQ/zHAmtX8imuHjHqwyHFS7AkEszzkyeMi2gfYxD
         AWDCDUhmamjKl4p8ciZk3QvXngNjb3GAVxD5iCuQYYq/jXqvDnDpopdUbssvJ7KA8UeB
         WDAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213073; x=1796817873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
        b=EPcxnwqVibsVr60YnqY9fUzvmU53VBuafoDhtO9DgYr6vPhi1AN82GRA2bxDZV4fhC
         GKHezXuHuEXzPogBJcdNyEkTGxKPCx4MOfgrVtvQlJNdUbej3HnDMiKHZdYrxwCDOwov
         EeSvG5OrUwbHS/d7UKhkcSVznz8bosqDCrxtHYj139MOubhCCy5vRBiomz9tvy3aGLQu
         axkEjXYOEi3wvIkKl2QHHD4tX7ZZIdIYv1XVm8oT+RgYCsXyNQ9bZfJ8nHkQ2TW8LSlf
         5Oi3NN2Oe4u2BDiaOAIwV+OBttzhp4e6hFmKBO3mGiNuOprWwMAezRUGdExuNCrhdMzV
         jBnw==
X-Gm-Message-State: APuU4Z9FHs78TmaJqWk5mYT080o5F+M+nrI57ixqaemEiLPMwXStSucC
	6vei17oFLSp7OfOaH+va1t3O7xtXpxz4fthL5nScCiJQ9ysJLD0A+xZz
X-Gm-Gg: AZFdTZe/l+B5TtAlpwLuP/nKtwCxSxg/Bw1wX4xLmJ7+j1bOXK7i73dDhme2RyxE/vq
	ueWsOgydGezo0G06nbHhEthAGQt4i6MatPlziZWMMmpJkZebtWqBk/td5Ln9eQ5L9T8D2NYo0YW
	Ee62gTKGyyZfvgWATcbcCc7FC9PI1rz+R0OT3NuGHYorFzMnZJexhu62f0zW2/yBEcikZTKyriy
	//wueYsEi/7ctHJDBXx+S17dkFJeTJU02XO0m5qipziF0kfarOWTc/aCNgh4E60BrdA/a1xVAYf
	kr3pp6dtpfchA9EU9Iils+4o2dCk/NY/ss7V4ZMa0zxosWAx4Re+pUtClvSDg2uQm9zO5Fkwxm8
	FoQyFr3M7ww/U7FCqb1sO3B6goGfUKkIJw5RAYs0nByYxSYgLSaSpulzZ3wFSlwuJL/6bnPSkZn
	+LbcSOB2M7dfJgBe/ZMBkP/d2XYC5TZZHsD16yDNCOTPsqO06KXx5X6aeaGtiBRQ7zQhua/RzqT
	/burzBBqwRBZdD5X4AT7sM7BMn0q0szsEXncLnPEe3QLYfTLE4jqjuxJmA85JKHwb0k7rjF0Qnd
	leCExJ6TdDHW2mtHNJAonGN5LKLQEVQLBiML454LNLrUHTC8Ezc=
X-Received: by 2002:a17:907:c612:20b0:c51:2583:78b9 with SMTP id a640c23a62f3a-c513ab477e2mr2320139366b.34.1796213072770;
        Wed, 02 Dec 2026 04:04:32 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1330896666b.53.2026.12.02.04.04.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:04:32 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Date: Wed, 2 Dec 2026 14:04:31 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Erikas Bitovtas <erikas99876@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
 <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Content-Language: en-US
From: Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/30/26 13:01, Konrad Dybcio wrote:
> On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
>> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
>> which includes a fuel gauge as one of its features. Enable GPI DMA and
>> I2C controllers, add battery bindings and enable the interface PMIC fuel
>> gauge.
>>

[---snip---]

>> +&battery {
>> +	charge-full-design-microamp-hours = <4500000>;
> 
> This binding:
> 
> Documentation/devicetree/bindings/power/supply/battery.yaml
> 
> accepts a million properties. Does your downstream tree give you
> data for any of them?
> 
> Konrad

Hello Konrad,

Samsung has its own bindings for describing battery which are different
from batterydata:
https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/atoll-sec-a72q-battery-common.dtsi
trickle-charge-current-microamp can be taken from
battery,low_temp_topoff and constant-charge-current-max-microamp from
battery,max_charging_current.
There are probably more, but I'm not sure.

Respectfully,
Erikas Bitovtas
