Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650631;
	b=Vg8nC1QTksPdTWPpmsL6+Pgj49nOYr4TGZi/opAunz8iF9W1c1YZgj21r3AN89wnw1sH
	 OiyRu4U1041xuPllzrMEb0ZVVKEQco0CUJJMIZq49iOphyoZX2i1HvnpcPOAUQXxs3y15
	 p6CGeLMraYJyMDT8JaC11VKfsPjpGADmZ+bzQYkYRND+HF1U/xxuIOWKFexIDvcuybJA0
	 Zgn+5rs9FxpP3mSyEULuu+iliNRxndgf8JDY9I6uhdWrQaayi2bf9bgAh54YvetQk1i+D
	 xURJqFj5SasL5bon3XChXSNaEUUFwbkn533OcYtZeDnUZqH98FXrk2WkOm+Hx7Q16Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
	b=5ob8QTn3leGB/cMhvF2sau3TMFXJ+OSf4L5bMjB+KOBYhPAB+0lAQCCynMdFwx+a6X4a
	 nVQWjhTSpsKJ0uV3SGtT75+6qr5YccYUKGJdU7Xu6E6VsUx1DdZ3PyiKVdzNiz/gDO89M
	 fduiQLrSom1X9jn+mqnNRZl/O8KyYDCtuP7sMUhAMUrLJ6PvaKsVNWeiJluipWuoDDuH6
	 xbmIc2Qc/jBy2cOdSbIvOBxqrXt8RmBToynYRhVnq/ZC9ncbeM3X0RvwiXXxq9IUKhXiJ
	 /xFC0n6+QGrm3XHwK5+KZb6GLGRcQC8DzcO6n8KoeUCehfWcdb8Ae2WNdfIaCJKCkXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56048606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56048606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsGRX2889283
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 13:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=; b=IP4Z3KWMMtd4lIEE
	cwzIFdzPYucJuy+AU5zVPoFguyvbTA+THXofYCfJfkIC6uYg29l3/rHAYV8EYpoG
	KsFxaXlf3no2n/F9uKwBnRMZ3Nl45H+HFP2Gtz4DHCCSolYjTqmcLTYUdrluT0I7
	SiKxdkl3t0WSEB87oJ9IWzkBIuLWrBvyRYMvOSY5VHwwP6JNNUQsNx2WYRddxCeT
	APvaaziZqGskcV9ZtLqj1JJhGIKq4Q3kQbaA6r0f+amGVQ0/vljJ5gwGJVJVgwti
	wQlbOJuj+ep2GywfB1fi8smjEOXficakSeMznNJ+xGWEov1Q+JbQXqz8IPconnn9
	rZuZOw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40j8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 13:37:09 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so450712685a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650628; cv=none;
        d=google.com; s=arc-20260327;
        b=XIqPwB2/kGDH16rq7hsDKURIUGeMAGEL0AnYeQyu7Li4yuzRyyo3amqvB0B5lWgqMM
         pFxDg6O7P6vV9DYjDhqbA6woxtQaPE6s9DUfp8SHJ4X8ox5Sw9Wk7MJvITajMr22tva4
         tGQzragaAYYVOoIsvp+RTXCYz7XbhmUiiX8Eu5RiK/JeY/wYEzD7IlFjXlf6pBlewcdI
         wRFXZ6RBWviWCY+z8QA0btQYMMER/RSRKjxxsIzuYnMPIK6nxoDzTs5aQ0VInsrXXFh6
         ddRgMGyH0U8NWRG4KGMm/wkKWino0wiI15RiMqDkr4AA9lXVvaBKy/fpW8BqLhcvlfp1
         Fg7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        fh=Z1HKt52jnOB+KdewwRUy/wUhrvIC/oE9oBAWE68W7ps=;
        b=VvpiUGpl1nhtlq9mGSCZVNfFjUT+UMvYyozgUpw9LalnNWm3od1bZgO6redlRU7YN2
         7FkC9I4zscM7wc03Ix6kdJcha2GrkShXQFITwbUyoacghRVHBjDxxOiVFZJ8gHKfHD2w
         mSECauwSG4MGC8oEq12HURURJsg9XenlxukV20xtZTa7MEQT9jv5zkqoX7uyFCMzoAtu
         REzwBlxCsBvTLDpxpz7V2j2gp9wBeAg0zqQ9kjvcUmNZtLe9hJeWiWuBrhreS7D1smSD
         tpIZ15JC3dnstdLBt7hs2YB5k1+s+sx+i9ng8Zm+4CUSmBh3GJQUAVu7AaXLFHy2KJnZ
         76cQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650628; x=1797255428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=U8Du3lU84zyYP6I1K2ro5mlzHjCoKgob7xlck7Uo09K8RFptgpJrqYT1ZEtC3u7E/3
         aafwPHk/Ng4b59DX4Fi2TECpGE7G8+oQN8cHMnvcAxuceyiwl98Tf+UtD5Y6XBrbP4k8
         ylkBAtDpBupWRgzRcgymg68SM7cyj2UF5R19ePqA2TrU8KgyX4uvxB5FeTqWzAWT9DFX
         G6qfCziqcFWWZeA3p2FaeoQjT1yDAU+7CLColmV42AMTLUrZ8hDlzkAN86ivu2s4mKv5
         I2VuX7N3woNUV1U2UxB7M/ed3OqmIu0EO0cMbnk2WHWK9JA6FQWLd7bwFI3nhVh7OTlM
         mZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650628; x=1797255428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=1pD3SZVD+oeA0sYLpVCfPf3HTJsiB3b+f/JJVzV6bVkW7fWgUVKVBZQEzbDNUjW/To
         RJsYWOWh64Fp0INp3ViaqWc7vkt5GrBwhsRv3ipjsIYORyC7VcpTVXQ3VH/Mowr9pZMZ
         /SLEoM4xVQURnfvMk5MlD8IvFK1pHLoMZzGLmxvSeqHBeFxLnupVnTfMTscsMhuDLR56
         BgYNH9ws9ncZd1lIUikcyVCWucupBS7b19a+P3wCwDsZzLHnCGwQyYkprkGvV5DC15Ir
         uzAEb0W9e/Uh32qH7+46yskMlhznITqke6O98vqORS5W6nnlRjgYnMBdJsEF3MVRjCqK
         HsiA==
X-Forwarded-Encrypted: i=1; AL+hErGlWjWtTlBQB+LpNSrEifKwJgn5qUDvH9/zkRApzboWl/FJ4QtMGNTnUI268DKnTTNHsBM7IApJiwWqD4Eu@vger.kernel.org
X-Gm-Message-State: APuU4Z8witYHPxMjiHTJaJx4SxOhP0O7NnPHFQPYoJpbB41x4Lp8kK5+
	j1uniZpkLYxXB0u6XTPb+rhjYFTAyqxEoImUv9woUz4K6SeCRINvDp43819ref5N7l8/YmUPX03
	t+ir+gNdpyjOPlKM/DGCFragdCcbeDJyEAoDnMceJZWdAuuVg3B5ATn8MNI4oWaqTZoN3fe8BWm
	XXYE5XAIf7VCYoauIfBKOKJ4ijztEiBElMWJNQnqwwzz0=
X-Gm-Gg: AZFdTZc5Ls9IW4brA/uoDLgRl9bRpKx/UPXctrEpOdpUF9jBoeUmVF1WLK9arYx7ZJH
	mBIpd3icA6H8egn3g537EMH5V0XzOwclL6GqM73uc6Voc6tS/UP7SeI569Zrm5VDhwPK/IShBdQ
	xZ5RdwcnDWX+ALi541wMGoSpWQtuMs49KAF1wdwfEB68Rf8OTVU7tMOZLtbRnoipoAquBr/qne/
	9mYqjXZgKJPmZaqrD0mA2HzBZEgbqryicSZtUnp4we+KCoW2kVCsAS7P4dI7/NRKQ4i0ZOIB8Ds
	MigkWnNN3q3cflWn1PDIcnHzvNUX
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id af79cd13be357-94a82dec972mr1562893085a.42.1796650628340;
        Mon, 07 Dec 2026 05:37:08 -0800 (PST)
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id
 af79cd13be357-94a82dec972mr1562889485a.42.1796650627835; Mon, 07 Dec 2026
 05:37:07 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:13:00 +0100
X-Gm-Features: Aa3M54pU0cJcXtvTG8ZYqXTNcICAkSIeh2W3zPc_IxpZz_Izjs9y0LfigBb56Lg
Message-ID: <CAFEp6-2UrNHiH-H8X9fF44oAmifpjoKq5GCEKJ+W7c0ZM33nwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: oUjRj0_eF8EoMpDYSCsoS_X3tARiaMJ1
X-Proofpoint-GUID: oUjRj0_eF8EoMpDYSCsoS_X3tARiaMJ1
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16b685 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=YzdV1Kk_kSow_s6W1ZoA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX7JeZB2i11wzN
 ri+ZXtrOJI0UdDpGzZNqUzRCIXFpjIXMXm6hPmWpzZZrNHh40ZETxvN7DbJbfDzdZzJDq3om3nM
 YLCUuhhHRnoWnca5o+YIVJPx03BUeCU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXyOtyvAi+fFYL
 PQ9OhgzU9iHewxKfkyBREk9/ozdPg8OjYD1w6P8eQpcJbtyO82Xw/Emqb6AsSEDT65HfolzEwkm
 kP2Yy+L95iy2gqrxP1/RnLBtdbl0B21WUGzJRvPjAhxueIOzExmkrz7d+4JTMIJyff9g5gAieYB
 KjiyWoEbRe0h7k1dayXmhZySrU5FYPouik/OlW/O7QMkrkNRh104xsm0lb5gAdv/kEYOzPuPopP
 aS/VBPDw0G7pTYzeErdMVDsr7ddXtlTCpLRvyzfXVGKtcZ7x1kxdJYs5b5nP62kCbA+UhRp5AeA
 hh6YYjpF7DpuosuZtphujh41L3iJorYLRWgPwnJaQeptOik3m9YBAMQgiGQO2Ve36k4+SKvv6sN
 AmEe0aKuDdDW+Dv+P7nk/o33yiDO4ddxV8Y9g3tPJDoLw3vEpqJ5OxwBDrA+nVMPhIxD0T3F8V7
 ye8lo7vz3ofFLA6o5zQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070044

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
>
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Do=
cumentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> index 1e8def25ec0e..f43623895dfa 100644
> --- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> +++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> @@ -33,6 +33,7 @@ properties:
>                - qcom,qcs8300-cci
>                - qcom,sa8775p-cci
>                - qcom,sc7280-cci
> +              - qcom,sc8180x-cci
>                - qcom,sc8280xp-cci
>                - qcom,sdm670-cci
>                - qcom,sdm845-cci
> @@ -257,6 +258,7 @@ allOf:
>            contains:
>              enum:
>                - qcom,sa8775p-cci
> +              - qcom,sc8180x-cci
>                - qcom,sm6150-cci
>                - qcom,sm8550-cci
>                - qcom,sm8650-cci
>
> --
> 2.56.1
>
>
