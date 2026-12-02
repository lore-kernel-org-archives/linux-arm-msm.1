Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219664;
	b=3eUF+Ji1xFz5v1X4bvTX1qClMFszbYX3VRnASrO500U4mMg//sbwMlJDhuh3kYiWy1Gd
	 pzDQLBl/aKnYpyfgsegeG05fVco2z10hM77e0BXz1ToCfmkYZB/0dnZfMhaivteFEOhLp
	 q6Uu0QENNyJU5Uyji2gttpnl+Uss2J+/d1iownYnA/WYgiDF467kY4m08UV3Amja+5ngg
	 hees2W0MgVotmXkZh+NCP3C3EQIqeDFOqk+is+PVcbTGS0vaZC+ZA8M9/9jNUDDEiUCTz
	 Nv9FLBHZtAQue1+0l4UDABkwdamc2kA0TnSnnM1pxXxIBYQ/EFkzgp39lZIpni4oQkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
	b=Gz9dL1cgH0uIRQKcV7izJ4DRCifX0ey4f8PwEXNZJLtHvrwpkCZrT4C6PCD1kj2UArSb
	 nHxYEoWvU+JHHrSwZwoUdA/1mk1PzYanZFSajW6g+SXKDe/P1i8ZVD5kHyNiaYQrxKp6Q
	 TUwOcgNCpotnMwQZPa383BufWfrLxbKDsAQTdxiTjxVKopKgyy1qgpD3bimrgN7yNLNvZ
	 k+gsw2Ml1ZYYgM3J0lk+kbDf8LZzmD6mYSpNTQ7HK5htyQbTD+FUTtFa2MvJ16Q+FcusO
	 7TpoqwJVYTZ6/XFwj7Fx7rftuLvy3p6LbUFFAwe88F+cy6EDI8h+XH6kfpM148OBFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="QOh/CYFB";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77707606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77707606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=QOh/CYFB
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51373ae637so1074337466b.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796219662; x=1796824462; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=QOh/CYFBuRasUflpVnmCi2qLJOF22DMHaiBshy4tLlTVaPN+BujfTDQgA92mQ+SyqY
         Lkxmf5Vh0RsFvqscjMRseg1XPqg6fjwjWq/Hubwdtd8kyiEcgQwXCvOKN+uynOK3xm5K
         hroSR58IJKf1TZxH38kcLZ9RJQYG5KdkknqNAtvzifPS9dycKVtsH5HxLO7WZFKDceKO
         8oJxpS8V+o1cjpb7nex0sP1yhLtJhca+z7DpEtj6L9AylYyEKTvPeBg8YNgBAourotpH
         KQFMfHrUsn3nIypa879Slbv85E6uZn6zuYw1bpuCSQPQiN9c9iYFWJpo0ZNBcpRY+yAf
         1Ruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219662; x=1796824462;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=0sYshznj/qY5VE9Z4tHe3UYM3i9KS5khk0q1LqSMvNnHqVLCwv8x9nwg16ANXMrkSl
         N2u6u/BjI4FoFHmTpo/JtqKMCtEY9TKHwTWTbIZ8SLH7Wb5RKf3H5tkoa7ejeOTzi0WG
         xfRIxXd62j5SN7+O2/qsAcgg1zj4Kkuh9Rgz6P+7yMyPrpVuq9Mp4Nd00YvyvBtm8l43
         mey86kiaPXJ5gotMmocXK6ecGjsRkPwbLvCZcuDd3z4k27j8IpcH42xTrtWybR+7axuo
         qQhohXKGJrNVOvtAXtiZ4lN6M6HwQA6bywwqUzfi95/18ltgEVPs1fIc3XotpO0kV4Pu
         iqvg==
X-Gm-Message-State: APuU4Z/cqsSNTG28Kwk+MNjdwFZfe+aT6Nm1YXvja6sWu3gQX6o4A6j6
	wJkWm8A9PikVbOUQ4dc8BqK6EpeNJbQspcknS/DR6J0T4VY9BONoHhT3IlKCikv/EG8=
X-Gm-Gg: AZFdTZee4BhVz4qLAqjN8Pe6Adoh90+3deDc+lYcQS4Ibhznh9sbvOJMFZO+Pgf+pJY
	mF+5SnQzuvze00ijR5QTpp9jwMNU8h5uc0s0JChiN8Hupsk0pwhI81Fp4t7K9qlMR5SJpv5Oqax
	J32N8vAsnO6Xg+duYwlydrPRDlQ3NgED2ert7iSyuqCWBl0wwjp9c2iOL7XTQJVlJ3mfn4YyWHI
	A7Y/962Uphpuqi8WI11GYA1q/IYPzCnuY7rakCRsj7dgo7SPs3ItJPyehDPNM6KLLowmrtHT9AB
	B3Vhbq3TnWZpPL63xGXVC/kgLdN96PB/aY197j9KbK4czE3gNclXiOv945RGZLcXw8GD7+QBnE5
	S+60AAsvlsCTYq7k9+BnysBWoPvW1v+3383/oPpjOr1dYftXfkE53DiId310KcBm7U6e04fytO9
	ptemlcSxw4LLuENdX6xqwXeT3wO+ngs04xBwTT9USrE8NiPoMGfSkaiLLIMv72cTUBgQqOHhtBR
	V8tdTSG+N05ncpIDjS75andgMR9cC8YPAaZV7bCqaSPoS7Dy/HPYTFpHSTtVkAoK0ipX/SNTcqv
	k00Va6KbTSXKSnqO1wW/o/F/xisoB+KApQ==
X-Received: by 2002:a17:906:b18b:b0:c42:4750:8d33 with SMTP id a640c23a62f3a-c513a9abf0dmr2547243466b.28.1796219661873;
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
Received: from localhost ([185.104.138.186])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b190esm160686987b3.18.2026.12.02.05.54.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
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
Date: Wed, 02 Dec 2026 14:53:55 +0100
Message-Id: <DNAAPX3EDXIR.Q7P93NE9DLP0@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-remoteproc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the
 WCNSS remoteproc
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: <arapaille@atlr-engineering.com>, "Bjorn Andersson"
 <andersson@kernel.org>, "Mathieu Poirier" <mathieu.poirier@linaro.org>,
 "Val Packett" <val@packett.cool>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>,
 "Abel Vesa" <abelvesa@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Luca Weiss" <luca@lucaweiss.eu>, "Alexandre
 Messier" <alex@me.ssier.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>

Hi Alexandre,

On Wed Dec 2, 2026 at 2:49 PM CET, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
>
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
>
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.

Thanks for looking into this and sending the patch!

> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc n=
ode")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>

Actually originally suggested by Alexandre Messier in
https://github.com/msm8974-mainline/linux/pull/12#discussion_r1527896241
:)

Regards
Luca

> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index f300de74c47d..240e92a8618b 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -766,7 +766,7 @@ rng@f9bff000 {
>  		};
> =20
>  		pronto: remoteproc@fb204000 {
> -			compatible =3D "qcom,pronto-v2-pil", "qcom,pronto";
> +			compatible =3D "qcom,pronto-v1-pil", "qcom,pronto";
>  			reg =3D <0xfb204000 0x2000>, <0xfb202000 0x1000>, <0xfb21b000 0x3000>=
;
>  			reg-names =3D "ccu", "dxe", "pmu";
> =20


