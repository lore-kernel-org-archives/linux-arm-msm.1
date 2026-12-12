Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075153;
	b=FN2azW4vxi04HPGPF8HP/u9jeuNEYK8EU1Jt0cOfT85e6W4ib5p5zPyB/YiM0JrusgnC
	 1ieNEDh6J2k1x/EfNXScVz1cUSU6dwTu3Tn67NSnDn3GmUgUrBGdHLmEFNkBpRjeBOQDc
	 ppypvmxpdGAKV1N7SDw1oMPr9DwIaeTmM9tLYmd0TleUX+40pPU0eJ0pJjj2fy34TO0F1
	 DTQC33O3S6cRA37M2BX8AI0tcUeTlU6LuRa8mAyskCvKJGbHGYG/se2x6X2kZEB06jK4s
	 mDH1z+mvh/9Uh0ZtuWIY3sex13H2fSNvQ/mlk8VMeiLq5tKGLdO7iUZnbLDYWFou3Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
	b=tK6bKaCkBaXlOUA4rcZU0T0ewzKysuiywDvzqcanl6t9NG3806Iw/0I6O74N7NO9cVGI
	 jtvsPB4ijK+DXr/wkMudPZgZtA3PfaN5ueo594w5mOAsQ7MV1+SLNnDPdDG0wZSPAfUKn
	 /OMB4qFN3/7kVvv2d/D4UK6dIm/hhvPRj0Zk8B07wB2rHL7f5Vnm2Eb4BYjJ0OI8N7SCb
	 dA+Ie454NGoN6zs0QgLdqGwtMKQkVonY0B//TAbJe27G0StEBD5uOuSZz+/Coonjv98RA
	 Bhj76ZNr8RoA5AsjXfB/wPF3ay23eGY5Y6/8CcQXT9GGpokg7DUtsDbb9TnTlzE8CYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00D7606A33B
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 11:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00D7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so1305468e87.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797075151; cv=none;
        d=google.com; s=arc-20260327;
        b=DRiOplxhl0VL+84LU9Aj2HpFiTV/w1Xkqc+YLMFWKwtgsKAziggAqzZIOzLc5cvQs7
         B5GW7h9bybF6LIbcUiSf6e6lDm9MdtR72Sk3ZrzX30/vlw4/DDaCTMY0Va6qndiFHJOD
         POX5GSKJ0fUUbJO5mzczwF9GzADwC1CV0r0zPwSBEqO26vA2Vvo/6rYHrI6cnYYYu+xl
         8fYRzB63YgpaZD1JNfdLE8cqNuYUDP6bFOorPF3WNDrrc0CPgQ9Tm3EHEAz094zPxwxj
         MCarqkJ+cgF/rdTGVD1B77RPcW3pGG2rToObjzSGoX+bF7onZGtrN2spMnsY4MzCmU2W
         uRZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        fh=RDiWGzMSQd6Q6PvU4gKrHnG8Z8xoKpeZo61SrIlnQQg=;
        b=Rs7rTxF/z72XAEiP9/emLF1cXqRD2tzI6nD/DCRcXqw+IgJv6DVrr8BvkJXdAumNZF
         gbmcBXegxufbPlt56OunxlZC4rZg5bJOFhF+gWCYskEpYUhoscIxpgIeBzLm+Uh+xRld
         1I1WqijGrNFzWPv+Q1/aPJaLP2B/kmHlQflKFdd3tkZbUlk2aimFzGziIkhBwQd+dH12
         uhNclNaJSN7PisRsD2KvcapNV2sJVVI4qOImZMbGeOrMPWoRC8+XRBMkZv7cW4EBbzOi
         stAKVVRZ0XDPNJ4ywkU+qmEBmqhPnt2Pz6GPqqKI+2z8Uv5HqPwIj9t4yvHVRPlzyZhB
         0BMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797075151; x=1797679951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=AlmQGMMlv/+XSM7AdDsMuRcf/7kNyV0g9DWqBm+2ksXXC4HF4P4NzQH/u4Jplpo2pf
         Vc+XRvXsDBIc03Fku82n7BAOmS7OoC2ECc1yBLAqlzYOLxJNDh5zED1iKCKMqSOZBgJu
         Wkqr/Ol4JayeQ4BT2kdT1eRNLPFuaTwyDSMSqUBvIV2SyDxtNcZp1ZqrxuadIZ5AAB/n
         KC6rlQOz6H/L4PqvpXYti1hraqTaUYvWLG0zTNglZEdCIrSEEN77hnEUtHP0yoozOUDq
         xtgNJ25uO23vPazqYKMKHPkqtcSnQ88dKfKP2vyBVn6qEp67ElPXmTYbN1mMj1umgnfq
         /Gjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075151; x=1797679951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=aAZnIBk66wj+RZewqhPARhk5H8GnIGxgm6wANfCjUGhxZaB/WbiCbxnTHMXJ2oczzS
         2eoJP0QcGtbTfQlfxoshnqMizdgfayBnYK1yhhM/kdYfhbOTOayBi8/1cpKVXw02SYsk
         ehabqxicio5tyPbWaNRQ+63fDCfPS0E3Bl6JdIQWsfroVbqk45f0PRh05YlI/NQ/Agil
         +6epHLEOku+l/kyfsK6iPU5rks7PDAf7cOqBupvjMe7cDYOCFFBHGC7y17n6jmsLj6+Y
         QDokh7aRCsNBCAY6Ef8btu/kBhcQm5ya3+0VLFBE8RjgVE8+Abybzeq1H2bSAjI1sGHI
         NfEw==
X-Forwarded-Encrypted: i=1; AL+hErFBWq7J4b2ks5GMahWenP8ppHxnLw0oYkiH3PNOwsbtegnEH5ptoXHepeuDSBV33fKxLphKHYO8u4AAAn/E@vger.kernel.org
X-Gm-Message-State: AB4q+uE1Lx+K7aBCOpKagJ6Z+e2mesZftkSv6rjrmmuf9ISOp+3KyqFV
	s3Q/5+lMEfR8QOdPJNtehoqVxokryoJwPk7DncWs9Qe/qXHTRqJEkarNDFjGKucypg+ls5SjP/y
	fz+bjmvvTho7Ku5hm0CwbO48t0kZa7E8=
X-Gm-Gg: AZFdTZcv7uU3IAsMySCGLycsQe2i5W/qoygUVoOZ8YhXFTEQMXQSmmm+7kF6R+RXM/S
	vBD13s2ky/ZkMhA21+faKvLxMuIJpcYZOKIbLx8q+Th7Fx2RzgOa2C/27jxcHYwhV+kqNblD9GT
	V19iK0jzQ81IB6i49K6x/YR33y2NMVLrPyQE6LNVJSNLTXs9Dd2ZhPF7wKh00flp4hNHTDkHcnN
	fl9e2TH1b31sAJOl9T2OTK2hAJSlvm4DSyvy+ipgU5NBP9xWTXW2FYS7GuarlBX+Cra4zAgHeXM
	3FwJu9OeNJx16u3vFowPhO5l+Aj07L84qSvlQNMRY9aUxt3WwrXupIkLIdEdpBn0SyJTPa/TD3W
	GXoDTVuu74iVSMVrsHWe59nZ8e+Z/7/oplEpA4Bw82pg58bBcYJpZocTdlg5s
X-Received: by 2002:a05:6512:32d5:b0:5bf:e241:cd4f with SMTP id
 2adb3069b0e04-5c51891fad8mr161723e87.32.1797075150836; Sat, 12 Dec 2026
 03:32:30 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com> <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
In-Reply-To: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sat, 12 Dec 2026 08:31:52 -0300
X-Gm-Features: Aa3M54qe3Ji1QsEo6Y5hsMRg5kB7vJrIHbjO-G4U0bVcYZCxYn8OdmysA5ZYT_8
Message-ID: <CANxzQdEG89aeO4G-K7hvKsJ5YOhy8mK8g3epfF95N9ypG93fOw@mail.gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: Nickolay Goppen <goppennick2004@gmail.com>
Cc: devnull+fabricioakio.gmail.com@kernel.org, abelvesa@kernel.org, 
	alexeymin@minlexx.ru, andersson@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-remoteproc@vger.kernel.org, lumag@kernel.org, martin.botka1@gmail.com, 
	mathieu.poirier@linaro.org, robh@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 10:44:58AM +0300, Nickolay Goppen wrote:
> I've already added this in my series
> https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

Sorry, I missed your series. Your patch 1 is the same change and was
sent first, so it should be the one applied; mine can be dropped.

Patch 2 of this series is still needed on top of it: with the driver
voting the node's current RPMPD_VDDCX, the ADSP on my SDM630 phone
still times out on a start after a stop. It starts with RPMPD_SSCCX.

Thanks,
Fabricio
