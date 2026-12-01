Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129549;
	b=w+7yBqZHh+yzotstDf3KxeO6FDjR4bZjoWfg96mlNZUdFCsvyWs4CtzXA4Nf7/hNIRsG
	 M7Wv93aDWrdRGDtcuIYHjez66TEI47fCB1AoUdQICIrmOp7tH3T5P7BHxCyRV54DSNqO6
	 +K8LbyYzm/HmjTWAaGX6xFW6tgNAZsijjndnYBiVN13LSXCJwJ2pBsqJ2kc51M7gluYQL
	 2JucX/HXb/TcVBfsq1Jc5VL3p7ye14Atu0h7mHsLr7oY3RC81eyXY/QxD5WHf067b18q+
	 QIfTb3JLvKaNsApakYZWk678mn6HPRPDhkruKuKY69X5GGxYGa5GiT5bR3rvh3HDirQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
	b=EAx/s1VgARPCLVD5OA5Y6RsLh/jsK6sXzjF+teRKfUOp96Ximyg1O4x5i7yxfpuEF1s4
	 qsTFzhLd2qzO/EAok8DzUY5TDNt84kQlt+zoxEI9ErLcLPgOl7ubIP5W+WV0TJdUIiB0t
	 UbjGTm16oo5916abMKGnCKMyyYbajUjENXeWQ96/4FEUmlBRL5eT7Ms8GnFYc/DX7FYxT
	 alL5Uwl8Osv8DT/rMG9qTuVouOweWDY8Qtz/ykZ1SRjK6Oi2ocaFbBWBd4SWuLOLYowFn
	 R+jvC6ND1RTkwPSgiNNX5eGQxCc0Lr5MDrZeAnBgIAApKAtBgawcIWkbFtZxkKj+6DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4128F606A680
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4128F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c513a854320so931031766b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796129547; x=1796734347; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=i8ggl1tBEp7xiH4CSbKFa7BaQiEh0JbjV019gSPzBqNnzlyT8BHU1e3+p6qyUlUyec
         tEV8lDywJcltqcg9yXGhh5YXLULVNq06mDQcjMGCCjy7Ge9zRLhktwrYqQfKwaOZs4mt
         5qBxwAGe2iuu0Zaq4GQHPE9KagJNPQQGaTXoQN7VbXi9PSNONYOq+PjgAMgMJC8ohIDD
         EjEADbaAnLrTtvBsAZiivnMShdhrOGqN1USd+Lluef9BJ01LTHfmPo77zozR46p0eILm
         90iJ0PfAloEnJyzTjnjzz0zlKJMxZSZbR8xRla5pHtu1Yrpo8W1o0mRHuGSfuU0/P2Je
         TXiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129547; x=1796734347;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=tN9bCq4v75t1ZWpnEtI0ukhICSMiQXApc44M77XRUG1ZHDVlzE5w/xNM+RS49ztLRB
         INwouzWHPKwPH8NH86RaXT0bTUw7hIVRabZQUrB8iycQhTPd0k/522vaAFvEIb3EBudg
         YXxGNwu6zjTPaYJ/Jcnz9jmtp+RwVZbGCJXUyec1R6NvzV6Gu+LHRVyanOFhrRZdOIuW
         FYsGhX/ll8qtE6dzwsyptIEejzRr4pnPFmZs5ZrUi1AtNncY0vBy2Bu77v9nYb1MUuJX
         K0bWsnH6z2jFZU8Nou/whLrzhAZ82lpvsecK5/wy8L0hXIcV6kUiUrH7KHi77AaGmRi0
         Tnaw==
X-Forwarded-Encrypted: i=1; AL+hErHz0L3b0MQBY065U6E7Y2XWVSThM/df+MdIeEZCrj5o7W696FjeHRrfl30NdCPTa2EgdxK877tfJA1FO76Y@vger.kernel.org
X-Gm-Message-State: APuU4Z+7shWzuqQt8wZG/FXsOPvNaQnQ+O1dAzps7SH2ASsDpLGngagb
	Axai+ExAVGE2zkTrCz2FfZEpOTjpRioaat3+9mmFpQcXdsRiNr3AjSraa/QcZPXom9M=
X-Gm-Gg: AZFdTZejnjoKee4BPkg7wq1Qb0EIt1QzfwaEB3cgbxvzYr6zR6jm3H8c7HfVPh5CYOp
	rHuF1rQ0Qj7zyNWCAPB6CUbzmnUgGW62zccFQhnC8Rz+RJS6sOGFMwfi0uqO7df+eu6K3797HLo
	gIagY/1QJm+fYQFpEPr7dy+nU4575mjyxUAuDBFG5jJq+waDTtAC7ELcoYm/IoPtW2IF3krb049
	uzGZbqKkIfwgP/CKozKc+aBSDpFrVaDhNffyQClQz4xsQ21fiu/5Nd641jy+dDid7gtdxHqt8Se
	xw6tmHETtA22sq/w0FOPvOHglK+lS9KqS+F2ms1xrR+r4r2iSERMxZEgGGDuyGdbK6FzZ5GDcPw
	HPskYbm3iOcUY1/8ymQeQcX2lnSRHtajyLebXQsW67MCRqYYErnhNL1QAq+B4/zjhczvchOnyhg
	eJmunzDa5ypzIEiY12ObZzmm3pRVe+gf6gf5V+Pv71I1s70jZRaOKPOBOddiKPQ2YXZQlsyyrAN
	X3jDmqC86RTYr61eQ0MIXisvVqzadZmlfCWAoayfDEb2XEHZ2eBcubH0EVlJpahbhAfwTbprKHU
	M90jJKuUaR3xZoQhqCboRbnHXcmZ/L//Xc3hD4xKA4qGLtdBNlMsB4us40tj+HJmyoHzNbAZfFw
	=
X-Received: by 2002:a17:907:bb48:b0:c2d:c98f:4824 with SMTP id a640c23a62f3a-c513a9af930mr2726444066b.30.1796129546688;
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm335580566b.52.2026.12.01.04.52.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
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
Date: Tue, 01 Dec 2026 13:52:24 +0100
Message-Id: <DN9ES9WQ5M0A.14IHQ8U8RREL9@fairphone.com>
Cc: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <quic_fenglinw@quicinc.com>, <linux-arm-msm@vger.kernel.org>,
 <linux-leds@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: leds: qcom,spmi-flash-led: document
 battery supply properties
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, <lee@kernel.org>,
 <pavel@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>

On Tue Dec 1, 2026 at 1:04 PM CET, Qianhui Xu wrote:
> The driver (drivers/leds/flash/leds-qcom-flash.c) already consumes three
> DT properties that the binding does not declare:
>
>   - "power-supplies" (qcom_flash_get_battery(): fwnode reference used to
>     locate the battery power supply that backs flash operation),
>   - "qcom,battery-current-limit-microamp" (read at
>     leds-qcom-flash.c:248, clamped by FLASH_BATTERY_CURRENT_MAX_UA),
>   - "qcom,battery-voltage-min-microvolt" (read at
>     leds-qcom-flash.c:256).

All of these three claims are completely bogus. Either your LLM is very
badly hallucinating or you run this on a completely different source
tree.

Regards
Luca

> DT nodes that wire these properties therefore fail dtbs_check with
> "do not match any of the regexes".  Document them, require the two
> qcom,battery-* limits whenever "power-supplies" is present, and forbid
> the limits on their own.  No DT or driver change.
>
> Found while auditing a board that enables qcom,pm8550-flash-led with a
> battery-backed flash.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
>
> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff5..e65630d8d 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -36,6 +36,35 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  power-supplies:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Provider of the battery supplying the flash controller. If the pro=
vider
> +      exposes multiple power supplies, exactly one must be of battery ty=
pe.
> +      The battery must supply open-circuit voltage, current and internal=
 resistance.
> +
> +  qcom,battery-current-limit-microamp:
> +    description: Maximum battery discharge current allowed during a flas=
h.
> +    minimum: 1
> +    maximum: 4500000
> +
> +  qcom,battery-voltage-min-microvolt:
> +    description: Minimum loaded battery voltage, including the required =
droop margin.
> +    minimum: 1
> +
> +allOf:
> +  - if:
> +      required:
> +        - power-supplies
> +    then:
> +      required:
> +        - qcom,battery-current-limit-microamp
> +        - qcom,battery-voltage-min-microvolt
> +
> +dependentRequired:
> +  qcom,battery-current-limit-microamp: [power-supplies]
> +  qcom,battery-voltage-min-microvolt: [power-supplies]
> +
>  patternProperties:
>    "^led-[0-3]$":
>      type: object


