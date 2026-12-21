Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797820821;
	b=rTHxfqjk3zbGg9xh2Illw+EHS2N+X7nCTd62JMScZuYDvCqvrEKUL8DQU2XF5H8QLx2h
	 Emxp5dbT1K7McoiD3xpvFmwxpZ/TcPwYTNOirPv6lyYm/rvFEiAJLDhcuYRXiXmDUQlhq
	 5OYnIhANWTSuKLciGTPMDTB1PIkVFrGgO5CQcrJhS69p5/tXxC8cy9BraTQnQZYJifB8K
	 MX4TRRdhCuSrASerqxSj1pVxXxfv0+ErMsnD2NMk95bM9keLBqgXDVJY9dy2Vrma82GzZ
	 A/RAG+BRvVbq5WxPEEeD0Y2ibZWPy0fWVRzw6CnZK7Izri3XBYNeYpF4rSn9yc6uxQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
	b=z5cCe+/qjAl2/GMO0kRbx3Nhu5Vi9CW04kEXDW7jO1TouivVwQNWOvbowrPpfsoapBqV
	 6JnT1wJchPJLlwOPdMtTYt1U/zS26WMgKBpERsU87cz9J++9VKFaKvaVuL2cuXDZooX/Q
	 ctMnbzlf4AJksEAlOxtaOWfWPiiHkyG2IubOFbtkPXmvWWVgftqgkWYAfEHHN7YdUunr2
	 fgdRsyLf5XPGOZEmlo59Oo3Ro9M/5nDOMEgXJLAAekuwmp/S4dbPR855r3MkmHSaAK8+7
	 1R5cTD8FA27cW1Q7CB+Gvhjaq2Llh9VFv8hYwzhHAQBenHeiJzuzIHDOQgXee8Csvjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6cOxzEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445AE606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445AE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6cOxzEW
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b22635df33so33596931fa.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 18:40:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797820819; cv=none;
        d=google.com; s=arc-20260327;
        b=hFDERJsClG7JFZKZANds6E/Y35vDaL92LSmYeMs11x1ifFutOPEfI38yP2hX8YpYCj
         4Tkyd5uY9tgb7r619IAcGaBuZSfBau+4+3+wA1lhiutJEVK4VwoptcVruZl3Ng/pYqK0
         vHv7o6BzVDHle+UhEQhoRAdGSOBzp62bWyA4GMvaVQ0lEKO/hd2tm2iNkC0LVDqVSrSC
         XbBLmwW+dkv0tpbpk9T04+91Ym7gSgNMonPr5sil2h2ThPh9z5O/BBOO+CeRVvHOe00B
         NZYNJMXDCtLJ1Q+L7NVNopw02C9g+F3jeh1CkLVeexR8ih00XH3xsm8WWOoxnJKjGbZI
         a31A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
        fh=wINHsXHwYETLaxtVIKYvjms68rNAAFQEh0uazm2doTs=;
        b=g90P1IP+85mJzHTrDJ/Cc2Pa7S9gyE+iG6mGmDskeoEzMpVmd5KcCIReaOq45QcyvN
         XUUSRaxzbaspl2O7VzW2CHjcOiVYkTwxFs4hjMNWO+UrDNN0+ij38coRQ5r6s8ptQ5yh
         ak8co0H1pJdtXlT3jz81jf1FITf+JddwYTnDDdkddyF1DIGWc73o1a2raNJIvcLZHRPt
         QmRQwfvMMlhNThtbmsQVmGu6XQpdNGIANy/FtpRRJOO/T8k3Vss6iBFCMa54hsGNjx8r
         0HmPRQElEkeTq7Om3fc8nND96BSxBrO3wH8FURYd3oVdozt2tsyYF6LaJd9tn0h59nVL
         F/vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797820819; x=1798425619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
        b=y6cOxzEWsTOXBxlXTBgmYkAU4gqN8f98riebxTgAA8mtU+UfA1GgfvhMpQ7iipCoo+
         MxeuY3+aUM5q4Bw/CkWRCUU9hjG9stkER254ITyDg8nPBMWkpHet/OXg4edFzZ4XzVHq
         4mmf7XJN4wuVSu0dq9er45hTB6IeKe0F0P9I0S9DtC6NyVytsWFYQKowKf1VaKHQPUoG
         AI5iKD9U7GhFcHOt5igqeUVoqL7lnKXlXL7NJd3NRiQbHnB7zxbg4kG8KoeZn9v9yBbj
         UDZrjMu5wO2jKBWCOwiMWV/juPpYsZRInF21r+LWRnmTr5KSmEb3gTyLLZft8s9xmvpx
         AXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820819; x=1798425619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
        b=KnBAgY7loIJFOv42faVLn6Uu3UzJ1bCeXnmoYbwdS00xPF1jxVNZhClk55CoXNO71l
         b8JABvJ2ovsV5ZvPOZtxvJYaP6+CyFn5+0HyZletgVyhqZndyzOx6vHrR8a9gKQd9zJf
         0Plq5b6cYXNQDrYpXx8ALFopzTUH8Enj5JMI92t6xde1ZMmoBMiCcsFxobaoEayRpfLy
         kmW3DXW7cn6JsBFCUrPJODwLDvyhzm2pCDe+3sHP8aPO6eUmFmpZxA9guXYy90LrXjlb
         2wI1HvaxHxtaFdxTaZApjeXCccjKEytFYYvwgJmWsOVpLXqEVqBYcZp46lg3C5WdyRHT
         ykRQ==
X-Forwarded-Encrypted: i=1; AL+hErFMTAaI2S/64zmP/aO2KnunSKRI2VGx76nC5hOMFeGrv47DOdQzTNroOlR3jdjrpfvSdabeslY3ihZym1vo@vger.kernel.org
X-Gm-Message-State: AB4q+uH/bm1nzcHOLYGvjyzJTijrmomN4KtYdjTsh0eGrz/dn9I8mHp0
	BrgrLeyWTvojfo5muYu57PISIotsPAgHYj+6y596Zs5chb/i5OO5AfX1Nj2VY3gnty5jsvWFfIH
	EwOG32Qgnvi4Z6MNZXeXv4EuDTAcbTN0=
X-Gm-Gg: AZFdTZetkdCQ5JBKlg8I4rgfjhA44xi4j8JRVRVtdBE2KYjOHEbM3sd7vfrTjdmkZLu
	9gkm+ZMJX8ZXTobwwfa4DY1cFX+Q5Vn39hDhZGWfGA8whGB1tDN08cLsvenV4KHAIwpfjwdeCfd
	BrzziqELufCljxZhaoaWD0MYoP3otVMrS/U/qLJCGM0uK7jvnPQ9foF6la3m9hEHKe8Brff2yXh
	2D9w5QAC99TfV4jAn3O6IFJmO2rN0eQy0CHnuwMx0XPZ8+OUJfEjmjDnlUJHkz1DG3QBnFsBdl2
	ZXkkV6lEHco5EYMrv6i6iY4SfSHkcdSIUIqZsubVTXia3Ij+l3N+Si4SiwHt9dzX5VcFSua6zmn
	gZinWIBsEis11Cz9FpFkMeHx7SAFU/9SgosDEDLFrS/zuA8BX5MMBmeSaog==
X-Received: by 2002:a05:651c:c001:20b0:3b0:121c:8d48 with SMTP id
 38308e7fff4ca-3be74762f7emr6351321fa.29.1797820819053; Sun, 20 Dec 2026
 18:40:19 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-6-dc_redstone@outlook.com> <08ce0933-86f8-428d-8e29-a484f0fc3c65@oss.qualcomm.com>
In-Reply-To: <08ce0933-86f8-428d-8e29-a484f0fc3c65@oss.qualcomm.com>
From: Stone Red <redstone.dcity@gmail.com>
Date: Mon, 21 Dec 2026 10:40:07 +0800
X-Gm-Features: Aa3M54pDE3bva0cINWyIcjYBgMAZEA3wuwnx51DapzwaLzvuyyGwaDitLiAbjwU
Message-ID: <CALkEBsxrmEO0w2NG+aCw_cw-9yPm60-z=nqkAi4syecqvgEFUQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 5/6] arm64: dts: qcom: sm8250-hdk: Add support
 of QCA6390
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: andersson@kernel.org, konradybcio@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	ShiTou Hong <dc_redstone@outlook.com>, KancyJoe <kancy2333@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> property-n
> property-names
>
> in this order, please

Excuse me, I couldn't find the document that specified such an order,
and it seems that `property-names` were written before `property-n`
in most of the dts files. Is this a new requirement?

> Drop output-low from both, the driver asserts the gpio state

By the way, if I drop these `output-low`, the bluetooth can no longer work,
which is pretty weird. :(

Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8817=E6=97=A5=E5=91=A8=E5=9B=9B 17:40=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/14/26 11:02 AM, ShiTou Hong wrote:
> > The sm8250-hdk has a built-in QCA6390 WiFi/BT module
> > which hasn't been added in the dts file.
> >
> > Enable the UART port of BT, add the bluetooth node.
> > Add the QCA6390 PMU node.
> > Add the wifi node of pcieport0.
> > Add the missing regulator node of PM8009 which is used by QCA6390.
> > Add the pinctrl of QCA6390 enable pins.
> >
> > Co-developed-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> > ---
>
> [...]
>
> > +     qca6390-pmu {
> > +             compatible =3D "qcom,qca6390-pmu";
> > +
> > +             pinctrl-names =3D "default";
> > +             pinctrl-0 =3D <&qca6390_pins>;
>
> property-n
> property-names
>
> in this order, please
>
> [...]
>
>
> > +     qca6390_pins: qca6390-default-state {
> > +             wlan-enable-pins {
> > +                     pins =3D "gpio20";
> > +                     function =3D "gpio";
> > +                     drive-strength =3D <16>;
> > +                     bias-pull-up;
> > +                     output-low;
>
> Drop output-low from both, the driver asserts the gpio state
>
> With that:
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Konrad
