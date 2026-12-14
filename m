Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284111;
	b=0DM90Ez6vGkLlh5XgBMIqR6sdEmgyTbgXkUTYdh+PLAEyuoA1MUKn85EQidcgUyQlr9G
	 /1Z+f9UbPARw6qezc8phlzQiQhUcZmZ8EqmezlN7Lz/pj95Zn4sJR02vZ8AuN7kvq691G
	 JS1sU+aeyYPwdWWq+oP+VHwW1qNJexKOo4Z2elTLkUWBqs9bkD/6MXaXyAVXgzAfs+zVT
	 GzaFtvpRA8oyIa/6B1uzJHCPtlOsj5sJBynL0P6jbWbswwuRRwH0bfJWXoTU1r+NHQDn/
	 vTxqszu8FXkEWc/ng1CtKOLsMyeu7IaH2SJCMOb+xBPUZaUYUjY42DDsyCcE0V+29Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
	b=L8KSwQhX1zCdFLimettarmObNkB7BOUOA2LaIlPZv76V0S1JUfEGUi7Zc0mrqfBk03jD
	 NmmGmsBJQVh7mMYVp0gSuv2xY4NuYFkYCSqEFKRpf+eD3TIhwCv41fCT7t3EPUM7nFfjb
	 YsyZY+/GQcS9Vv/Cklr+EDN54rilSpjdoxs8xbf522nhSVCsl5lq1yeVF7uocSb/Bn+Pt
	 7AZEsvJxY6bu+Qr8XRURlcXC0A0FA4WA7muvQRGmUYS/MrbQpETxtC3qss5Q2d/kScsuo
	 kkVpR8U/Qzz7iP//dckLWNY5ZVNJP9vmSIYgMWioqA6H1TLa/ymb4xDJdRs1+cNvTfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF80606A6BE
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF80606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso947481fa.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284109; cv=none;
        d=google.com; s=arc-20260327;
        b=Mj+JYJNHc7P6DTF00KZx8QvM6Nx65Xg2UrJBgpNi+UwCcpeI/XP0arELChOu2lLn0B
         iui9LvPTFpvi5SQbg6cVpq5qD9az1k3dz+Wv+CGQ/bU+rzacXRXk3sQLPqlvYq5pjDgU
         N7XkS6N92YGUtnBCF9DUZICOgx9yhQSaNY0uqKOidlRRVS6/H0fwOJ3+inJP5+aIXfpx
         jq323hQzX3hPhrQI9d9vJ05oee12vDFrKM0U9npgj91dzuuAfp8CRO9N3o/94d5t5ySn
         Xs/mz88ADjr/NrmPWyIaN1vqiCgxuu5xbUSe4wq7Ftn+rHFihorXlvWzwjDkRusGnf3f
         xz6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        fh=y3yen9Sy0kPEpEHyTUs3vyeD5Vzu9s+mEY7NFKKqM6Y=;
        b=Y4gLhgw7h4uhiY2qXYfDkc9NJNLLsWAMF9xT5WhqsbC9qtK1f5knD5N0TAlfW4OSKi
         1GcAMw7AtOe0X2oBYbnycnP7irFnijFTpurOf0dxR2x8Psoo9XP1Nysx1r72R+Kvji3n
         cBd0s/2XaC5/GiXXMGLBoKwhGrViejuXKqy9zwOluQTOj9FLodrOyVRVyKXCr1Dv7gAh
         h44kF4pY0u8nYWy2izo7P/s+QLDhItS48k206QozKQeiRdQCwne4p5TrMA7BOtVAZGjk
         RRXw1sAl78qbE0xByhO89pAtEyuCBgCkBgiUiI//jFn5882H4JsZDv3l48n79vWqrEy9
         vSZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284109; x=1797888909; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=JvPJDFQWF3iqRks30N0mTJdqnt2cU/Vo2nJuHkbXeyg2BpzE16Ac5jxc2M+VhdcBIN
         i1C8IPVXLJv6RCinoGLgqHJ0KBGx3n9V2+jyTSyyp6xWedpPuon8GhKhiGnfVS6erdXC
         0+HCGO+30x5zETYXCEnhXHcNt9WoLwGeVgL4KDFihWsrCjSTmZJf5lAlkNU3xBUA8ypR
         2he5dUV8e0nqSzE79uk8KXHnZ4AcaMv6mGLUI4neGiy5YtQLwzAHww7FlpWOjNjuJOzh
         3gYpnnp6pHeuVtzV901PUKo5oHjCCbJ7O4KSPl2h0466iHDEcDM/8PUYcbGBB8Gz7T0z
         st1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284109; x=1797888909;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=LAuLRomRyauPa8Xx2XeuklnZ7lBjoA+I8c/+kjSiHz1rzEliKObPHGxIERC+PXgH+9
         LGgwXZx3BJU/TogfjkSdnP4+6KCrHmyIMXstap2wtzFTiSjHGj+LqAp8GU9f7C5LOb4k
         CEQkZePFQsmj+llsukRozUZnVjSu5BbTrOCmKJGdnmv/dmOlURO1bZMqxh5ebSTriqtc
         8Rbob8/H4P9qFKcYQhVbD4sosOJjNebZMLVIWrYLfvBaSYziJRy7B/f+p9xlwwtiRHuo
         qDTEq/iGtlNaEIkxEKvDj7XeeDoh4AxqyKej5pvebQglzvTGL2cmzkQyPnbo0if39S+f
         mVbQ==
X-Forwarded-Encrypted: i=1; AL+hErH+1ZLg2SVGzxeXOd4uKmRx9wZ3aax6sqP0I7Y6VlF5iwBbpOdoNkoxSbXkAKx6KOTlyb9d8lzw+UmWge+b@vger.kernel.org
X-Gm-Message-State: AB4q+uFKKkJrBF4fMHkVsu/MihOVK0+ALJHcywej4CuqSLYj+LyJUSoe
	w/a6/NY1gfP05UNRjYlvc4sUUjIsHFgxJvSfUlqD+d0xYy1ALY4MBefW3ItKUM1f/MFvcEoJvdu
	wGZZhxAeRzO7DMk3OqyIriQB3GPyySpU=
X-Gm-Gg: AZFdTZe4Btf5s/cDGZ27p5Xychox553dq8fJuPZ/tCCrY3Jc9R21or+14FliKLeBOeE
	UziPkiWKAUC55SiWwDYvWxDwj5ywUa44rRS7o15jKIWJPfFjnTJUH7PT0Kdq2+VVBIF1dzCSQXq
	tipJF3KGmLp5gPjvvuYL6+X+avG3bDG+igyKbCRHnGtZ3gVmGo5EYhIoT/Hn1np7Dq+I7R7LyiJ
	ANVYxyE9muwBcOK5ZmUTQ2DNogSgWTMs3ECxN8u2rcEZzfw7k9ox2Efvb7M7YMCNTVJwSmrWnU2
	M+qRs0QNk6Y28mijE3nDL7M8q9+laZtyzCP4vESQjy+OTWMI1ekTZ9kYG4GcJOlqotRqnRkETny
	lp39ObdNMn9xMqlzJW3DjPYONTSSmu84hZ/XeJBmVW6KIs4VJ+xgD8U8SNujwgFveXIyF6bGQtv
	EGk8LpX6/UE/Zm797dQgE5/jcxC6S90HaaD13EUq4=
X-Received: by 2002:a05:651c:a334:b0:3b0:2ea:3cf4 with SMTP id
 38308e7fff4ca-3b4c1ab98f3mr21024441fa.8.1797284108813; Mon, 14 Dec 2026
 13:35:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 16:35:08 -0500
In-Reply-To: <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com> <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 16:35:08 -0500
X-Gm-Features: Aa3M54p4-zmYIVXdAawFnigwYG4fD3oPzdKDMRUA172jyxgLo3PqSg0u2uXYOOY
Message-ID: <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 06:50:27PM -0800, Vijay Kumar Tumati wrote:
> > +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> Does CCI require CAMNOC AXI clock on this target for any specific reason?
> > +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> > +				 <&camcc CAM_CC_CCI_0_CLK>;

Hi Vijay,

Unlike downstream (where a separate cam-cpas driver manages
TITAN_TOP_GDSC and cam_cc_camnoc_axi_clk on behalf of CCI), upstream
i2c-qcom-cci attaches TITAN_TOP_GDSC directly and enables its own
clocks during standalone I2C transfers (such as sensor probe while
qcom-camss is unbound or runtime-suspended). I followed the existing
3-clock Titan entries in qcom,i2c-cci.yaml (sm6150, sa8775p, sm8550,
sm8650, x1e80100, and similarly sdm845/sm8250/sc8280xp), which include
camnoc_axi alongside cpas_ahb and cci while TITAN_TOP_GDSC is active.

That said, I noticed newer entries (sm8750, kaanapali, glymur) only
take cpas_ahb and cci. Since Andi has already queued v2 in i2c/i2c, if
Titan 175 does not actually need CAM_CC_CAMNOC_AXI_CLK running for
standalone CCI transactions or clean TITAN_TOP_GDSC collapse, please
let me know and I will gladly test dropping it on Surface Pro X SQ2.

Thanks,
Robert
