Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134370;
	b=pFPusj9AF4Iln6j+r7TJAwP9gldpA8hTtla/8+q+79jVa+H5EQvx2wARJQG2I0sbzcUD
	 1F+c/HGyaKw1KbPj3r9iablwb67F1yuYkj/VSRiACIYrgLIMg5MW8dk2zArdDZRLWqifR
	 ak1rWBlaOhdbkIDPjkcvqiq1+UvFySJcIGKg8h4V2yzxN8yibjOsPFxAM8h4CI6sOrPoH
	 GwBtgV2+iDzdiYNkiZhYhkgVRG5VYnxNfQDGVhtKnMlI9Md23odsjDiGECsup3q0H8l+i
	 qxFW7gxtnC7k6Dkt/dIsrgvZKx2xeWg+r2GBYq4br9iENr4L0paKMekci/6TfEUCMAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=Jt6AdPm1RsISpUegc71KPzgrl3MkbefQHC0jBdbPTQ0=;
	b=Am/weM+03YCrWdrqVhSl3L+eEucOC4OPkweFqd0YydqBltMazrfsdtTPH7iIEF/SZGkT
	 TbWnSzk1RAHo/KYvfBFrqz6k3jTGQ7rvbolWLXmZ4a69Pnmfrhb9SxrTqZVHuzjINX0PR
	 Ao9/IPylT9aGXL4cpBwQTt9OUWq+yziy/J3p/QT9yxyTFR0UZFiG9rmE7t9bPpKtdCo8R
	 YPbeFToNgahdmnhbX7GRzsIQ+HNkNhcPAnsHELthzPfbKG+lusYeBd+1JDoxWehxE1V9h
	 GBqbwrY9Iel38629ud3elIw6nQpruvkg/CXvNCPwKt7LE7F15/7wC5MaJNbonQITmwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Vgza1p9M;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1088606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1088606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Vgza1p9M
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c513a854320so948316066b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796134368; x=1796739168; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jt6AdPm1RsISpUegc71KPzgrl3MkbefQHC0jBdbPTQ0=;
        b=Vgza1p9MstlVyun1oiK+EjkXibQOv84vtYThxEgePQJNYvEOeDiFQzGtRQH0OAfFEC
         cSNwSfoYhNGjeQlkxY7Szn6D19BTry2IqKNi0mD4WJ+Wfip1lgoEk7XXraZRMvY51UKG
         V+xn9BGV1Qp1kBk4Q6MjwzFVjRo1y5J/JIG5S/9JOUYx9WnDd/1wYPKl8wAxxaDpX/zW
         YTp85Cgstq7KJysfZUIa0MNs5N76bQoHN9XTR0qbWa3yLg2xLszaR9oSAja1WtZYh0BZ
         L3Ax0sF6lWOdYRyTRHY5uB3h1QvLEJD3t6sk6KV7A+CeC/g0fniFFVvOXB3aQMTR6jHf
         HaVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134368; x=1796739168;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jt6AdPm1RsISpUegc71KPzgrl3MkbefQHC0jBdbPTQ0=;
        b=xtdggO53QfXgSds3XyC2d72PSBgYLEzzdb1UsurIwgfcAxpUy+f87xLUCUWhRwTIvj
         jfcuN+AaWMsGHWAi/Bd0UnV/kpnIoAedspHeJPseYv8eZ5NSoxg88t5p2gbkzU+zIKnU
         mHMOZGO7a3VyTujcgOcfRNbSboDw4roSKApC5OcHqWmaAuN8/p9YBDU8TJ1SJU1O5Q/I
         PWKpex2TzVcehLB0P/UCWlkLAuDYIq7pdp8nAegpqZL034BzBSnxna9bykV/EnSaTGNb
         QE4ggHHhoOJNdX95EHpOKlSyHERvpqp3YI9es6/K5egSQqXsUJPab3Sipx1U+0Wo83Qv
         0bxA==
X-Gm-Message-State: APuU4Z/+r4Fh4s6vQ0wc6b3CC3mfexrOsx4zQNOBd3HrpGHPQKZKFVbY
	g6IlJFoJ1g7ulGi1pl28/Xappxava2KhV6RW4oA7QdzcCjun5ruG6pxVamYntalw56Yj4y1YWvU
	YBVxU
X-Gm-Gg: AZFdTZf35iDhTUOxRKa4JWQEIHh+5XSbp+EgRMMC+ZPcAi9X40hwhZTr/tf0GqIlUTK
	ACRZTGBHUHgCMWvhhy7cQi7Yjd9ulJznJ1lslpTJNlmhPpLrWDjbxqp4O23mW/aBd1U1DU0ImJG
	f4bYxHonXBIM1mbucABhDV03qLe/I7xakf9DHEqyM210zzeMPUFgGzRK89dx9KF10NriI6mQBej
	6umjrxjm7KPs0Mh4ikyXHrIeRcYGJzZ7E7GSTz2FwDflSNBHYOdn6u2Wmt12+jjr0EprDRFgf7U
	AsTsbH1XflB5gUlVlfGoxEhDiRIn3+DT0lvZKDYmBAToaKzkejL0RDzYnCbN6CEyugK39Xp1Lfv
	f9VYfYcI2P37RYnjRMTD+jHglvk9mB4ojdmyePT+QdvUnVa/2OzHVEj8A9pErG8aOUqcU315Ros
	RqkmQMSFjA2YY5DaG9kty3pmr4tbJ0ZiQs2kPDDpFbDB4KCYszDypgt37A5o+4E7JU6mALX/vKj
	yW5OK73+glTW2YNi7Z9frnfwHHwcSsNyTOhE1hCyxxOXE0/gISUyAgHWvO5Y2B82YqAccl2S51u
	D+efzP/XKWABnD6AEdZo9b90jAZmZt0nCxHfigaXvOK9MggRlIOWaVuy+/l/njfdS9LsQhkmCDL
	ljtZV2duf/QDNdSOdfvE=
X-Received: by 2002:a17:907:a4ca:b0:c51:8e40:2ca with SMTP id a640c23a62f3a-c518e400426mr2103827966b.27.1796134367932;
        Tue, 01 Dec 2026 06:12:47 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1121809766b.66.2026.12.01.06.12.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:12:47 -0800 (PST)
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
Date: Tue, 01 Dec 2026 15:12:47 +0100
Message-Id: <DN9GHT5KJS0R.D0WUTECZH2Z7@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Petr Vorel" <pvorel@suse.cz>, <devicetree@vger.kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Rob Herring" <robh@kernel.org>, "Sreeshankar K"
 <sreeshankar0910@gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: qcom: Mention also SM7225
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201140746.69096-1-pvorel@suse.cz>
In-Reply-To: <20261201140746.69096-1-pvorel@suse.cz>

Hi Petr,

On Tue Dec 1, 2026 at 3:07 PM CET, Petr Vorel wrote:
> SM6350 GCC clock bindings are used also for SM7225. Document that.

SM6350 and SM7225 are both the Bitra SoC, just two slight variations of
it (clock rates mostly/only?).

In my opinion, there's no need for this, but I let the dt maintainers
comment.

But in any case, this is not the only "sm6350" dt-bindings file:

Documentation/devicetree/bindings/clock/qcom,dispcc-sm6350.yaml
Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
Documentation/devicetree/bindings/clock/qcom,sm6350-camcc.yaml
Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml
Documentation/devicetree/bindings/interconnect/qcom,sm6350-rpmh.yaml
Documentation/devicetree/bindings/media/qcom,sm6350-camss.yaml
Documentation/devicetree/bindings/pinctrl/qcom,sm6350-lpass-lpi-pinctrl.yam=
l
Documentation/devicetree/bindings/pinctrl/qcom,sm6350-tlmm.yaml
Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml

Regards
Luca

>
> Follow-up: 134283324d404 ("arm64: dts: qcom: Add SM7225 device tree")
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
>  Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml=
 b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> index 098a108b81234..faf41a1fcab65 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> @@ -4,7 +4,7 @@
>  $id: http://devicetree.org/schemas/clock/qcom,gcc-sm6350.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: Qualcomm Global Clock & Reset Controller on SM6350
> +title: Qualcomm Global Clock & Reset Controller on SM6350 and SM7225
> =20
>  maintainers:
>    - Konrad Dybcio <konradybcio@kernel.org>


