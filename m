Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140215;
	b=JDx+JMeB6qXwDIfh+RAHtmRmk9yK0sX87XUayttcIrRRZvZrzi+hLuo1K/kyY4FSUNca
	 /G2x+S9iLrlH5ruVWm/cTkxWC+kvZ9/75bkRA/xMJurnX1tS8GYl+jvmV1cEiOppmR8//
	 m/hxDg6qzUnfCRemHBCqxuCpKTjeMFASMB7VijVkNwb4GIkgDTaXBoJQ+8sv6EHsMXR8S
	 pcUwCDw2ytsnztcb9IgSRSjcfiF+o5G4qTMX+IY0N87ZFnMUiSh/TT6IghmG/EWfmGCAU
	 mbB9+J/QKd3gblyurkUvSg7/x+TLU/7s69z5RNIVm9xmiz5TTF4b/V/WJcLa8JQ7bDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
	b=vK7HsoEmACmCoMjs3K2TEZsYvSaaP7OzSoHq4HMoJuYIiDyHgzMlMVqacykkKJpqR8dn
	 OVbVmo+3wb4hdJj1AXsAx5JyqZtaYu1VrA9vpsIs1BXXgbRiS1Ny/FhXftZctoJPrcABK
	 pNQ9xcEoPwV5nmao7ojpuuXC3u7Zvj/CC8d3I/MdZvC9b5V/o9t9X/bu1SINcdYhqip6k
	 TwBGpXxfL2/Y7gC/Kolelm48cncCw3l7hGqTlpSwBK2c5lqlzc6zwqijTIQRn9KzBrfNF
	 Uq1DYlXMlu/9851FFQGVZf6WMRE7IGbrgom9TIu2DNZfNGmfFcUVSFT9Uxfn3TVx4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gyyA6h+k;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38544606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38544606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gyyA6h+k
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so961291a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140213; x=1796745013; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
        b=gyyA6h+kPojzSoW/4xhuW39OY1RJF8l6UPTmN9DThMLZeP4ZFZ7x16uDByRn30U2aR
         Riej5RVPjTzBaxbXF6Hzuy+wOaqgrTT3rVk30pgu98S1WIOIVRaKuxjc7ZdJrQr+l0zw
         LB7p1JjNUE06igYj1oUBIWwk7Wo0dSO1cmUtRLJDBECEpGYkenTggnFrlhg/AdwXno8e
         K7vc6NTs7p1IVbKcJk+J9ST5EGKmLq/qcvtXdnn/PseXeew0UU4c3xNhPk8ifjB0OVA3
         08AoBjpUrKlY25jy3n6wmeIYwtpOKXapVmwMLVYr9zVXF3qfG1dZGBobKz3p1nKep0iK
         iFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140213; x=1796745013;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
        b=fMscm10Go57+jKM83iJzjeNRQzXcXKmpzlaefxqK1vVCll5VRerHGk4vT98XdFiv7/
         XwSNTq8lU8APyDZTAzIf+PNQsXy+nyXlxJsIJg9A3cUjGiZGFj9G/Y2fr0jajzf6GV5E
         F6DS9LjNm9pJldV3/3exVMSUwoaIZ3yo/2KOERV9Na8R90Gb0TrKCLfvpf6i1QLds2ch
         68bn3JzWM2CzWbH5jhJqfo8vmPGiOeHjKdLKsZgaDoDmA3hXKpa25yKYAff/8Na6xhD6
         YHsrw/+Ebaju+IKcIz681f8VF/WENH/+hWx5b1Qq58UT4RIZofK33/3lJpjDqcsu21rk
         Z/CQ==
X-Gm-Message-State: APuU4Z+ZNMbQKchmnMfDqpP0e/eOjpmsovrHV+GOGlRTnWUZOEcUoV9o
	ucPPFyBnwyXGM1SySqWo2wSeUEq+E9Qjt3QzV30A860cgu9ljeVxTKc4J+0Nno27hcY=
X-Gm-Gg: AZFdTZdGgexULJabf84f3us0aprFfhp2nFDImXgJFsi9DA/USN8aJHCy2I9SoFjWvgF
	xDavujIzwYVCjdloXClNpV1lcJ7wDlfi5ZvfU7LRa4wZEFU17v2yXrHJxFKS4wUWKsb3ynlb8vE
	Xen7eaJA/YF4/8nE5c4SWAHT4+FuvH1BhemhbXgrXdUkTPKgZnYjFe7XTLQ98zNqeKXjEzRRJtK
	0JDqB9L5fIeghwEXj2Sqxl+0G10CJjQ1mfTopK2ZPzeT9VLbIKp1B2tyix8Sl+Q4UChmSjSh39x
	fAyJQArQ57P0ZyG/HiCBLZWMnnw73mDpFsvBsBk7l5eVXfTSfScHNv+MF18/YQPez3wgBC1vfia
	C2gM5h/KaWR0gcU51PjyLGui6QlatUD/2YPa9PMQ4CUwQptMzz5ckbIOGzmntQ5KnQ7trIDF2Jf
	FH1QDgiLHvM5oFUdYMtAUd0ncv+VTMtXxuoHYltcI4ec0OWIE98ECXu9bc1qI1ppAH89cPl0xkJ
	UYXtPdcOpks9L/uzpoZ9qmXUp0HDpUenkSWJuG+Ykl6wXP8HP9btiVt9boRCm76c0+oUTNzF9h8
	/OWNM7BjtORBAm9sritY0wbCcMMh9raXolxOPez61zPJG9XOhLeLntIiJ+bgcTI/e9U5GyvEqw=
	=
X-Received: by 2002:a17:907:8e95:b0:c46:9745:ac13 with SMTP id a640c23a62f3a-c5131a79f69mr3080483266b.32.1796140212561;
        Tue, 01 Dec 2026 07:50:12 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm286373366b.32.2026.12.01.07.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:50:12 -0800 (PST)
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
Date: Tue, 01 Dec 2026 16:50:11 +0100
Message-Id: <DN9IKE5D9JUJ.3IB3FPSIH4RHU@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Sricharan Ramabadhran" <quic_srichara@quicinc.com>
Subject: Re: [PATCH 1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop
 nonexistent gpio167 from pins
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Bjorn
 Andersson" <andersson@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>,
 "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>,
 "Sivaprakash Murugesan" <sivaprak@codeaurora.org>, "Selvam Sathappan
 Periakaruppan" <speriaka@codeaurora.org>, "Rajkumar Ayyasamy"
 <arajkuma@codeaurora.org>, "Konrad Dybcio" <konradybcio@kernel.org>,
 "Martin Botka" <martin.botka@somainline.org>, "Srinivas Kandagatla"
 <srini@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com> <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>

On Tue Dec 1, 2026 at 4:47 PM CET, Bartosz Golaszewski wrote:
> The Milos TLMM has 167 GPIOs (0 to 166), pin 167 is UFS_RESET. The pins
> pattern wrongly accepts gpio167. Limit the pattern to gpio166.

Whoops. Thanks for fixing this!

Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>

> Fixes: fd7dac34fda4 ("dt-bindings: pinctrl: document the Milos Top Level =
Mode Multiplexer")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.ya=
ml b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> index 0091204df20a0eca7d0d0e766afcb8d08042b015..f14cb48edfbbf0690df167721=
c18279d347bc5de 100644
> --- a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> @@ -57,7 +57,7 @@ $defs:
>            subnode.
>          items:
>            oneOf:
> -            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-7])$"
> +            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-6])$"
>              - enum: [ ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data ]
>          minItems: 1
>          maxItems: 36


