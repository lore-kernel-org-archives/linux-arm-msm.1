Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804820;
	b=drh/6l31qD+GDEB/xMO6qaubqBiNqjVgCMVTKRqZnz1a1Ug32f5s/GsOXXnVnBK0lmZ5
	 pYvQs5Xu6TPk2ICepC8g94i6N7b/fx04PsDUc7zQrtoBFSJCeqzzGMMOCtKyZlDFX9s68
	 ksu8+RhfbJqwvFho7JuX3z15/YDTolOcbgv/Odd/foBS7xpvaEsisfCzuPAPQdeuOUOii
	 VHDftSirq4A72Iicz3ZxMGMHDMOxEycT//q21i9C2Q18aorwbQqWAgzORxcT3SfP8/7i/
	 E5/Cz8g2+OyrrhPzmLGuHQVAei6DFK7JurmGk4tq/1HqprFrU7t64Mfkc7s2KQBdvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
	b=Z7GEmy2ihDmLlAXizS5ZvPSpmS1xvTkoi6aDs+aSCkY7DGLDapyu5UUgffy8d/2CLFlL
	 HMq8RfJeJLtITiS56hTul9xx38vXov5MBqnz3yiPH8kfkiCG9QhpelfbLPLEXkkXAMfAP
	 nU1NsV9FteVqJfKrUtvl5bvJDInnTf8GK90jCjcotAs7pZdsZ/b3XcqqOb2nzNOU3chp1
	 /FdW9Qko8LODbpe05z8zORGjr3vcTgWZOjaOCgH8mUp/N0ba5m4Of2cnAHFHsvymuWPCC
	 UxIhm19hlu2ae13i1sxeFfo98wlc1hTbtJIrAy57vJpMQVUk+AyELQyGYgp2aKyVGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D47606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D47606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c554563b826so137141166b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796804817; x=1797409617; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=N7ZdPxPMtynlYCDoY/h1z2pm50si6WQEpiXpRJ0Qj1crJWzlzsfq2y26UNhR+uhQBk
         Gt1+Wnn2eo/SEvMVbtrGTz5PGpFMrxmZlYhOO3UpDUAYPhzaOsuOXBJE1AlDdhwKsXJT
         C61kwx2miqshDUcbbPTEitzLSoxpMIW32vmaWGsTbKjKB90vGwyJFGTdBBFy52jw1te7
         27nA8kRx9+VFdom7XMj0iismgC95ZX8fl1u6R4OCFpS52ecCEUuhImo4+gudzt5dFrF3
         /Fn3I2EGZg+jOwpoUktCf7lH20E19FWsdbqL7NdddU3Teb35HFfWOeN/J7ZzGsGwB/qx
         t4PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804817; x=1797409617;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=M04BM01QPEbE5yEHCjZEe6asqkgYWs1dPzwVlqi/qrRH6zHcBdr2z0dnCZoXyqAjGt
         YOowM3tABv6y4UAUlsfEGcbnnQcIGaLGh09Da4fKbzhozO8oWhOnf/yjZG/EmQl1wNr0
         Y8oOu5ks+sm4IYNT7Fu3CZL6+7aS8Vhfz7TDYBE2/70Q8rasa8w/cSzdPcl6cOsgZG9N
         crj+H4AI1/0lMouGRC6POqUOoB0d/Pvih2QpWX8kDa2/3qcy3/tS2QqsNAVgTibnzSSv
         bo4eGO4ORIb9u7uHwU9OX6/CFzRHfHCYy9x/GqDM9K8HPw021N5jIMEObfHDOpDh3wFE
         3BTg==
X-Forwarded-Encrypted: i=1; AL+hErGHjdGIduUdhoDaPEotWREFyx+kPAAnBqO79vYJnreUTE8xPeDjITA3EX0YIUXw728xsGfGWHLGWabhsmsl@vger.kernel.org
X-Gm-Message-State: AB4q+uH+eJzgjMnqr5FoiKzrW3/YAPqFzTi6N+p4t5bB01oMs60bjQ6H
	q9IbasF8ytvNMDH+pBnOyLWC/X2R6DyP4/jQPj612SAZSw9qljZ76M7U/3RVaR8igHo=
X-Gm-Gg: AZFdTZdmx4tphBZKECtquOUsPdv7DLIOxSDVDT8MkAtlByEJLdoePwqidC/dX3wx8G3
	sgTi2wAAso9ZR5KS6MkkBlGElDAMVXq5Lt70RTBwNQlPc8rF6AJZ5WXPbMg1lVtUrj3315obCbr
	b6MwG1WDZ2xRMSK26f9t1oqFcAzM0bMq4LukpbtuTBbo9gIyPiAjvbn0j/IEnifgfgsQG5HFR5g
	0uVYCemtISRTsVPuSxJknRvEzV1IUfhEj3QgRkSRLA+jhrrHJEY50NNOWEH97gww5P2c4dOugCO
	fmPnSf9t2pQMsyx5/Hw5HUjVz7m8sRgcbq77/8f3Nw1h0kOQ6jglVgcPBfGrZ96AmRUHPmxaZkC
	vpPL1G2E92yxB4wfgYn8EqW0+Q6aOjcvsBtQT559UirgAPYOkzq5nC4l321/fB8xsUMjRAvALgI
	eQ9gyTrOKXMr0V/4EG0XCHjZ280NouIIUwztmEQ9JaEmRWLyJjWNzyAVtzY+YNWd18c2dgSloRC
	QQ1QGU1sPZ3dBQsxR3M//fWHaTFmWbFQ+seayNjmevA/HaDvFoYW/SehUBESZ1oKcx/r4E2UCID
	PIVeuCSvrD38QY8He/7vxf+4CT9BpDQxysT+IhrLxokjnegGrBVO3CPxIS0D2rrCQFzmQe++ag=
	=
X-Received: by 2002:a17:906:d54f:b0:c55:88ad:b4 with SMTP id a640c23a62f3a-c5595995b34mr163739866b.1.1796804817422;
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm59087566b.34.2026.12.09.00.26.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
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
Date: Wed, 09 Dec 2026 09:26:56 +0100
Message-Id: <DNG25D9Z31SU.NWOOC9E85025@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bjorn Andersson" <andersson@kernel.org>, "erebion" <erebion@erebion.eu>
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <phone-devel@vger.kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>
Subject: Re: [PATCH v5 01/12] arm64: dts: qcom: sm6350-lena: Add flash LED
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261116-pdx213-upstream-3-v5-0-7318a19806eb@erebion.eu>
 <20261116-pdx213-upstream-3-v5-1-7318a19806eb@erebion.eu>
 <axM0l9pKpBmsjAGD@zenbook>
In-Reply-To: <axM0l9pKpBmsjAGD@zenbook>

Hi Bjorn,

On Fri Dec 4, 2026 at 10:46 PM CET, Bjorn Andersson wrote:
> On Mon, Nov 16, 2026 at 11:50:31PM +0100, erebion wrote:
>> Add a node for the camera flash LED found on the Xperia 10 III
>>=20
>> Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>
>> Signed-off-by: erebion <erebion@erebion.eu>
>
> Please use your real/full name.


As per latest versions of the docs
https://www.kernel.org/doc/html/latest/process/submitting-patches.html#sign=
-your-work-the-developer-s-certificate-of-origin
it says "using a known identity".

I have met erebion multiple times at different events, so I can vouch
for them, in case that's what's needed here. And they have their website
and everything under this identity.

Regards
Luca

>
> Regards,
> Bjorn
>
>> ---
>>  .../boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts      | 15 ++++++++=
+++++++
>>  1 file changed, 15 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts=
 b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> index 6e2bbf4f060ac..4d78c500d00d3 100644
>> --- a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> @@ -4,9 +4,11 @@
>>   */
>>  /dts-v1/;
>> =20
>> +#include <dt-bindings/leds/common.h>
>>  #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  #include "sm6350.dtsi"
>> +#include "pm6150l.dtsi"
>>  #include "pm6350.dtsi"
>> =20
>>  / {
>> @@ -302,6 +304,19 @@ touchscreen@48 {
>>  	};
>>  };
>> =20
>> +&pm6150l_flash {
>> +	status =3D "okay";
>> +
>> +	led-0 {
>> +		function =3D LED_FUNCTION_FLASH;
>> +		color =3D <LED_COLOR_ID_WHITE>;
>> +		led-sources =3D <1>;
>> +		led-max-microamp =3D <150000>;
>> +		flash-max-microamp =3D <1000000>;
>> +		flash-max-timeout-us =3D <1280000>;
>> +	};
>> +};
>> +
>>  &pm6350_gpios {
>>  	vol_down_n: vol-down-n-state {
>>  		pins =3D "gpio2";
>>=20
>> --=20
>> 2.53.0
>>=20


