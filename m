Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649485;
	b=dEcffPF0Pm68+c5fvlMGcbGT1vJTTfEJfjMWk230g2R4S2egms8g4BKOxGb22nzEen9+
	 z49muyOgzcqqFhKrT+w3pAEln5gMbCUWxLYPMih6BuX7HFtfRcKMgvZy4RBinEDK18CKe
	 A9g0j2raLDlJOQS2pJ4YosXZ9ZerndYkTConoD4Jhkocu9GB0RqnxkBk9M7IURXRmQ/3Y
	 MwoPF+JBpX8N62AMd5cCNgBbgFWUp177PPQ8S+hlNjuH/n5GRNGaF9HeoVNuFDaf4u9kb
	 cYIihjxWBLzJ+7aDYzXBpALnL/eSc4GKdxYl7AQ/rNJI144yqklcynAYuaHrwoUqG6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
	b=IsOWi7ViKBZL5BvHqUInfSF0keAtKSxb4N6F7drqV6Ny9UZN4TBH+oaDXY0VkFfb0exr
	 VfWgX6gX7KySgnqo1VDm0uf1+gSFMrUuGHbwAfRYmEsnvTawv+e7zfRXmYUdGc6hYafrs
	 N3B/IDZ7lC7K6lzHuwq/A9H0/0dtqe/DGpFL/IgZNIdQXR3ltWqt3AAW1PvgrUNvKU2d1
	 rkCEjGmSpnO/K2J6V7DHxxAUicoZYYEIwJ5GYK3e1Du+827kutXiCuQnsc0EIcH9hjgWy
	 Yr5RjulBboJTSrYahizlknBMSYqdHYxQ5f08kMzQoXeqaycBeKqObBEKA9vAhPx9yBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcLf6hrH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9264606A326
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9264606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcLf6hrH
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so12171091fa.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649483; cv=none;
        d=google.com; s=arc-20260327;
        b=SBX4IuLWKK+y/trm3+SiFV6+m71xL/8mw5jgfmlF2/O5ehFpBmsySEfY/2gM/1jAZF
         jSEUYDtU8sqYeVLdMMwXCPAhIvdHfYh1Y9m/t9mbtevikvCVVTi9lPiFyF8Sdcq60kc3
         ofbhRWPyrEFaWyOi+jybwyu6PF05EWhzcJbnxcz5bKE2w7zA6+4SLS3DilhqQ+mK5gvY
         zPfsHuL1zNqHce7fXe17PkpVM1kK6VKhDk9krOxQFMB1WxWLw2UP787j6KlU2malwjQj
         viXEUXa2CK6A3HcVSzBB5ehh2N3dy23qyfcVKBrJRBHri2QK1SvqaTK6MglJZ3SMn4ij
         N28g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        fh=KbSJ1xsjR2CuT9CwzOrXiYW8doLDW09PbkZ3L4bhYIQ=;
        b=ZD5WgDNA8aHsJfpBM7104qIBcZRU0QsARt2peOLDFE1uvDizmO649j7yIvLOu8cO8u
         PCBxrceUtmjFKAcgYj77OXS7p4hpZqZVHYe4TC0QnZjD+oDKmaIHVtVcQjnaCrfnQYKr
         82nTvRs6/Fm7lL4xXIMsm9Q4OjZvC1TuSuQbg46mfF9M5Fn4532hYbjN0lrOU8WGPQOr
         3IVfs+vUtwz+UhiLahROdja2LJwL5TfJNjHFlmjozTP6W5W54XzJIhE3QHi4DSgYvYsv
         fiCbw4X4QHtVsEurZlGSixmuY29vvvwjICKohpQckTC2NpvOUxP0CRUINmIBJlIfaSGQ
         X6SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649483; x=1797254283; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        b=qcLf6hrHCUpRSCIcU0Z+7umlJlj4nQCaANbVcrisAEdy4cPHTo0XIoBd7agCSdUbQ5
         YyAKt0MvoFeAhaw7uo6yu5c1UT/qmR/yHi7F7rrZb1lESAmLGO/BXuDuUHvYtn5dlWrI
         YXnFp60IS6N0NiaCFNh3C1NDpysHvYUODq8lCeZe8T9quoXW3G1aqKQ9WtBxvQIWfKxe
         PqgFsa2qAGS3y2iOT2cFnRT5TP5sRwMVj0QDhb9vuXueRsNcZt9tv6zn4NoWPlZo6rK4
         ucGvH9qLgbs6Gs+AgXp5rdcuzt6pa/S4D/kZzDvOvVYx+jffU/v/nqKaoD5d4jCAq/Zf
         vNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649483; x=1797254283;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        b=npokoek7hZLp/uQIC7rpGaJYFYXwm/rjqVM0eJoPOFQxvNWcOsh/B6Ds3r1sm/8qLZ
         96yC5s2drdlM1QpULhR1Y+xbUBsqeMhybE9IeZ4HjuFjqiYuBrzJUJCdW/UMboJlqLOP
         stObsuckuyl+QT/60LHdH7VzlBRt10F1HLCd5JKsneFmfUhpQYqSOT/TLTIKaFWacxnt
         vZrXcLrTqPybBfcKq7EcPJw+B8hedsNCfltin1thPI8VqkvF4CJ9JvTOFaovW7UHSTHu
         wIFpZ9hHNRHf2A1I32d2+r2wkvU1hXHJMuaBx2YEqQAn1TkGbb0G8oRTNJUA0JvvW+Q8
         9Jeg==
X-Forwarded-Encrypted: i=1; AL+hErGMRAsFuiYPPTzvAOSEN2s2ttnDwV3jKfByRFDGBOM20mym+KwpmMFhX8cFDapvHf+Z6gBWLWwlM7fSU4XZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFQfBbEiAt4BiPDU/tQhLRC65jio3JOpid3aEeXoK0D3MMdQ+L4
	p8fBOmuVVhWL4SSOVfijAGKZu4HlrQqNFMVD3PPbaSIrmDRkapNemWGnAXfx0tYWujMZql7uK6X
	in3StEvSHhI5nHVIA+OFGpZ3hyfVWKYg=
X-Gm-Gg: AZFdTZdPBey10q3dF16b0BskxRtkM70WJxP7peyiWC81xSEgp/HBqWuVfREIhM1q6Jv
	vin2Z+8/843rAtEe0u726YYm2glLvDl5bXUc/efuBbl9G2HWqnr1hyXU1sHgpDlAXQVH6VHYUYS
	Q5deiEFNfQL+sTVJLOTgjjVauWPwGu/ckmfBB+AJVA23ETxDRcQ94MP6ASsLAeb0zQeXgEX1yJq
	TvB8UwU95dw1VaGecMEa17F91VuwhLtYmdh++B7lioyT9uBgAYCTmTOEoFGNIjdErZvJ2rPNf2x
	XTwsfthurvTKloBnjgEhqQUU4ZdBQFs0yw3zYcfte6dOBVWxRH2ANeHyDFyQhTAOEzQTXraB9Sk
	ubzdwfU+/hJQRMmQ5o4trGlvjD1jMHm1V1fkgHwmd/WhxEq3RzGu1XsuAJlmFxJT/jCvhZ9FZ9h
	s82QP1onhzMlQ67RGx
X-Received: by 2002:a2e:8a9c:0:b0:3a6:7094:b41d with SMTP id
 38308e7fff4ca-3b0043faae2mr20834451fa.10.1796649482830; Mon, 07 Dec 2026
 05:18:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 05:18:02 -0800
In-Reply-To: <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com> <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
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
Date: Mon, 7 Dec 2026 05:18:02 -0800
X-Gm-Features: Aa3M54qp2X4EfqURZKsflYk2Cev0-H-CMdCSx_7uzzTJYO1yeOh2tg8BYSTeN9A
Message-ID: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
> > Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
> > which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
> > (matching the existing gpu_mem deletion).
>
> Why though?
>
> In parallel, I found that the GPU mem region should be the same too
> (i.e. undeleted)

Only because sc8180x-primus.dts currently defines adsp_mem as
<0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

Would you prefer that I mark ipa_fw_mem status = "disabled" by default in
sc8180x.dtsi (so boards enabling &ipa also enable &ipa_fw_mem, leaving
sc8180x-primus.dts untouched), or simply drop the sc8180x-primus.dts hunk
in v5 if primus's adsp_mem size is being fixed alongside gpu_mem?

Best regards,
Robert
