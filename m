Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424664;
	b=ZlIwOOXX8knBUv6oDYL/icJpBi+VcczwWsxfTbaRxjNWc+XEn1QCE+KCv4LMUnO2T3Xx
	 fQEd+3XBZ78VPvCHxNl3lOrU33CZUTELch5nqi/8DV2vmpj4FYZCLzy8QQ/GhM9xfJ9FM
	 XuFLKhjEghVF3P+iIOUng73E688T9pV6eI1G20eGGbR7BGMWH1wAVU+mTJpZ/D6/jteC/
	 7VbryvijYy63xi0qqO6CThGvST0E3G5eDIcRu7rnyYtjfpBUCMpvn1Dovb7oH63oaIeaE
	 TZaHUY0NOWE2MT5H/7iedcStwvNLklOtTamiz+h2jLvcHrEoHzrheXjslWBp67YypgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
	b=3jZxyl1zmmIjxzyRNZWhpasqV4Lus9qmpi1+D7UH43lSUCDv6pGZZXgA/jWrqr/Yt7hH
	 hLOTN1+pvzscPUiUNvFI1i6yCwpdxeKAoLhH8RjNTNZ/KnxLDRwOnGSqycsk5f0QH1jTk
	 kgNDkASG/qJWr4OqsWqGfQjBrhUqdTptLsNw7zYVtL9ugoYzVAz+NyGlP1ZZQ90WFHTbE
	 1mecLGvqXMI8/uOuhPnewRV5qa4ghspfFOl5iS+jHczC8Tv3Ggm5VN/dYpzAzPqLXXvxS
	 0kFUR2IlqrjFk2RppEsPklYqoY9e2DeaqLSckEZYArAwnfWDHFdnKJ3HsYS5G5Kp11g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zJks+HrW;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C8C606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C8C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zJks+HrW
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2608063a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797424661; x=1798029461; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
        b=zJks+HrWebWpRZjY9yTqi/55n3T9pOGQNDg3fR5yWg0bJzyF987OOce6kT0AcorFl4
         5o8CM4LXcWV0/Vhvc9XAQXB8Yks9NKHg+p3WndgwO7oCvl+QUlXWu04a1V8fExg/Ryrp
         /3Ohbj0Z74THey9M0oXepu8U1smhABk0SYJBGFNyZJ1FGgxWRSQtswJ4qzK5/hvIZbr1
         jVpGXuJ+f6GEAPsSMrAUisY1emFSTg2XNHW70/eUZlG1M7Gk8ehsGkjEVIUnq9BWdevB
         KaUHo+0Z1oGtG5lYOZNyuG3JXyoBAVW4dF0vjg6E2XMHFw7smm+RiXgCDIlb2dusPFpY
         vH5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424661; x=1798029461;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
        b=Zr4dJ18QNrgw/4VRorxAFcWUnQbGpQBupaidSJtOC9UfYwT6fahhg8tE5+P6gnmR8q
         9ula0H+3NG3b8PyK/FEa976IzPNYvWpNI7j2VIRUEE6U1aKhmM8xBlf51FesmbwRPT/v
         U5qsLv790J8VixX4QdUQw6gdidAh8EDBWM+GLbxyIw4c6m7CTf9XBiXLjDplrtNuta+9
         YoYI0/t5m/t8AsKlGNON6UpmK3aDaLSR6Bvw3T0FCWh9Mh9wtJZVl8KcLWULuD0l2LeU
         NVBh7HJjzm9kmm/Epx7cGzKeYS0YcxJ0s6zicdvsFoy8fMgrl9Ar8Or7c85gbZgUzh9n
         nRlg==
X-Gm-Message-State: AB4q+uFwDA+2PMS47b9AuxGVCitDFbhqZPPJ9wNzCzRKj3aevha64EwY
	LGRDr7WeQQNUwr+V2i20gw7VUXN7ECyqsSoXTAV9CzuHJl53Fhvlmj8DX/5lsbzO26s=
X-Gm-Gg: AZFdTZe9/Vu4h9HgukkHAF0nPBnVBcK4+4TqPSf3VzDako1Zw7vMkp3VycYA2KJJTAO
	4E7zvQRtlEmo7b2f+pkOQg6gZIlqbiklad3GedKDKik5QGu1bKrvTe0ONCaPEOtR9+tqvbSdGiH
	28VJVcyz+QRBITNsdmNqGDMlDIMiAhfxkmR44pF/C6wBmMG6UXDdT1slG+nAPxJtQL5MNM6v5Mp
	19CyUIgwycc0NkDa6JByjaqkPRCyUgnw9tjRRChh3nTcRyaNpkqp78vM37jMqUcvKUl8il42+m+
	IqIFX2XGeVT0LOwBKJZozBJ1vIXgizPnJGBvf6A8H4N+L6TZEOU7FPmRPZPAe490DzLkUfO9VGR
	J+/aBQMJa63J9MAwKUTBhGYZM4KouvQw9Z2lb7TN3feIfKmHuWmVX/D6KRAQ+26VaGb0CEEAMOg
	tA/Pny927FwMt9pi26ZZbsk5uq4W0bjouCoavmteXmfaBVB7pDd2k/Fqb3kNcFtnn35IHTNeWE8
	jS0oO3S2ItAC09DNXWHDAw0FKnfYuxFZc35SIZcZfxc1VUbJWESFdw7YoyTsrucO3OdubtnWR/7
	VpN2xxNd1Ep7nNaCM7zil+7X9lkV75lzbeH/6GtdI4Ocq9TZwM/eXWDvpqj+4FOrgeAZ+kdrVGs
	CX13BSGwckTZKr20x2lw=
X-Received: by 2002:a05:6402:c50b:20b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6ca76518842mr111700a12.9.1797424660945;
        Wed, 16 Dec 2026 04:37:40 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm1773053a12.29.2026.12.16.04.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:37:40 -0800 (PST)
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
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 13:37:39 +0100
Message-Id: <DNM5V5CI7I18.8OEMS240JX6P@fairphone.com>
To: "Konrad Dybcio" <konradybcio@kernel.org>, "Lee Jones" <lee@kernel.org>,
 "Pavel Machek" <pavel@kernel.org>, "Griffin Kroah-Hartman"
 <griffin@kroah.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Fenglin Wu"
 <quic_fenglinw@quicinc.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Abel Vesa" <abelvesa@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-leds@vger.kernel.org>,
 <devicetree@vger.kernel.org>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 1/3] dt-bindings: leds: qcom,spmi-flash-led: add PMI632
From: "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
 <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>
In-Reply-To: <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>

On Wed Dec 2, 2026 at 6:00 PM CET, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> The PMI632 flash block is a two-channel variant of the PMI8998 layout.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
> NOTE: there seems to be some connection to the charger in downstream,
> seemingly throttling both the charger and the flash under high load.
> Implementing this may impact bindings in the future, but doesn't seem
> necessary for the immediate functioning of the hw.

Hm, I'm not sure if it's a great idea to have this without these charger
bits...=20

Quoting downstream commit 103b127bfb9bde7e65e3bf49e439d88eeec36822

> On certain PMICs, Flash has a requirement to limit VBUS at 5V when it
> is active. This is to prevent the VIN_FLASH from seeing a high input
> voltage. Add support for this by forcing VBUS to 5V when there is a
> notification from flash driver based on flash_active power-supply
> property.

So when charger is active at > 5V, then the flash could easily get
overvolted? That's my understanding at least...

Regards
Luca

> ---
>  Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff58cd..fe72588e0d24 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -30,6 +30,7 @@ properties:
>            - qcom,pm8350c-flash-led
>            - qcom,pm8550-flash-led
>            - qcom,pmh0101-flash-led
> +          - qcom,pmi632-flash-led
>            - qcom,pmi8998-flash-led
>        - const: qcom,spmi-flash-led
> =20


