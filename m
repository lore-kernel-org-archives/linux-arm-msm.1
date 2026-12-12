Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650716;
	b=OjPze3qWrkxdICknPrLT7nYMCawL4h9sBANU3O9GVIzESiseGUpY/be/0nR8mNkFjqTS
	 PKy3bwcelKFlpvpnoLVN/67H1ud5FU41nHjQMcLLgkBiP+gAi2e1EVGm9K0u7Y667J3T5
	 2kMc1hCNXvlNrHUrmDH1tmzZwQmhtBO0mj5SsuyulQ/8QkehJgK1YsT1WgR4WMyFFnU97
	 bDvAKens5gOUcSwOupCQi0FnilBoSAFfwAUqMFPhKcGeKZ7wYA7TEYyQRK1IMuosgrStw
	 xJe1YwXpJKpda1SPtuM60C1xIiA7upfgA5TW2Mc9915g7Jcn5jt6I0i11uVeANnG6TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
	b=vmZxOFCGnbt0HLvUQurX2503LBDyAUUUKMeFZbUx4WOPnopUNDtS8E+yOL6oXPg/A4hD
	 idJyEw9pKVyUZrU++IgtXOPrV//QvQIGHBrthv//h/eZZ9CcAZpXxCZmukGaZ7eXfMdF1
	 2dagbfQK/IXswo3vV+BuZntKWpskXk5YQI/phS5gw+oupNF5+R8iw+PMLRzz1WbwOnrHG
	 SR/cDYyCBHl/olyR6Zw06DrwKShMi6AKHrUXzyqcPEaSe2cAA9063mm/lm48le13fk7Nz
	 MwIpT5Ft5s0Vw/APojr//okn2pBvAp1hd9qUIZQCfpNhICn+7oR83nf6Go11sBxi9zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1971D606A6AC
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1971D606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7rB33530201
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 13:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=; b=Sr0dCbInDOn9NBS2
	VL7wxghg6nr37T5vTYPwocTuSxzFsyRhF1Mu0WmaHMK53gGC/m15iNUpgcfVj6vN
	hCgEQeuuRpkTMXLUd/C2o/r7UqXn7HGn6klRmLOpIxPbQcq+4zQP+9tHpfUQnbtP
	l+aZsI2nzpEYO0xCpJyDQiM8kWrU0IZKGfQ4Q0tBp/oinAsEtrUgZa4BDhlDB0zi
	yVEYwuopLwLouIXxjsf2Bl3AvuadFe9msP14r4OYjnwAL0D0PXV9dAEcN0+69p9w
	0AL7IlB8OwqFS2ArtaEsF7DrT21BAcCAzp4EREZptVIDTzUAzqJt49HAU/CPoFNf
	Ha5bDQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh0kyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 13:38:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so953356385a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:38:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650711; cv=none;
        d=google.com; s=arc-20260327;
        b=TlIWlUUk/3xQsTIrkvXt4hDUnY6/N2S1NbXf1rSq+nfIFekyFNcvYGNPnQnkPalqKN
         C6w4fzYru3jywguyc9WSo/fXeO4uDqL+7W3BuJVbfvSySFsOJB+DnCbPS2HVhwL1ORwQ
         CoBBlEKiRVe3vqb6pMcv1gnQZZrbglGi7gtRi6dEXXkY5vCXWdU0nfDepyYG6XM5j/1b
         pjSwA1nv8f2Rj3Bfll6hSPHoDITclGjapCUQsO6kDT4/d79bfT45lLbW1h00xzrXNFLk
         TzvZF7WN1uWC4VKHpoAXlhx0BcjiUFAuxBrCGj7vIclibkDOwsigKzWnUlHl4p6rhqMY
         z5Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        fh=u5BBuBH2XlQcNxYW3RMR8kguRCZTkRojItnRZkz11vY=;
        b=V4hBwtwTFbhbJsV1BfOjg4RJV1JUsPtIdeEjVP0+LJK+kGkV+TXMkCRKONH7cOj09m
         vG90U6yPPqH6PXRIQCP5IN0FVmxw39RWy65yiSmuR44pIjrHV8gzHVCGRyuJPKHMhpxI
         oUjL9FdJfKWkChWN8eiQ078YA81WLPYjSL5xRnR392pnUpeEz8zSZpa/z4vO5nPkU9dZ
         7mMvJzK0EBSlhVd0srDyzosmsISOT5E572xTRrSlFpFJ6cf+zMP5cjY6s7rNmqn1Cbu1
         rSjuhx+f1fXDIn+Cd8YaXLbZVK1UEo93xMgPjKO/7kLM5WeDbqayM2aR6Bubu57MlNaA
         xpBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650711; x=1797255511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=he0epKpTl257Faj3Fjny8T5+/zx2vAGavSqpPddtKrCjiCsp8uMvDBGKShCUPDUWQp
         M4V5OVbIYOpxueU8r5UV8xdBkzDZJpcI+Epij0zaRoI+/fbdkhftC7L5FT5E+H0Au6bY
         G7DpSnbalGF1sEs5hr+JafEYx3Rwz+638qEnhB2Z+I98+hCqsGMclwKOuf03Osv20Bgr
         +GZXOoAzHNi3uxP/Y8yY6EKKAHoI9Ka2997kSTmAduAp5RKAExtUAfyTTZI+O5OSU23+
         dg+Ia/Tz1vJVrjTfTcd9ktn4OJ6ECHFGWrxXoyxtdlmNEDeDh91SKlsB29zj3H6tPlUg
         gXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650711; x=1797255511;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=nvdqwOH0D1ltYElw4P+mcbYwJkcYHfpec493nQYTi8qfGa943cizDlV0IhK5vrHwLT
         JuYi9ubLnHoFs3kyAdRPL+qSJbFccpnJamcC17f4juPkrAsN0WWQ3o2O4YTGQDr8jU5s
         rCRC8CbXlKuAoJyU42rlUVzNjzDaqzzc9k40vVWeGma5UMVtfNH9/oo7ndOeBRZEZs1C
         NS93upJDWGp2HkJtnhCCtb1gh10UUl6pfvJocgpX1rSSZ0cZkSlud/55B6OOF/Qa1lb2
         hEbsRaOf7U1F3DzTt7HYJqIR1Xc4va7SN70tD/BF9Vr5aYmWXZOp6CjLLjwiqSOdr13V
         WT3A==
X-Forwarded-Encrypted: i=1; AL+hErGAC4XpY5/7whJz63gmriPlSSwYvp7iBJusf8qNmnlluOBuAR7Xx1B0LF5x9vZYIWK/dJJkENj4JeupUM96@vger.kernel.org
X-Gm-Message-State: APuU4Z8V9UKImKZDMI2ioqZwINwzaKxdLZnQoumiUdK09EAzNfZHPEqL
	msmoBx5CbK8Ij/Bfs4HfKazAMrgfV6anidx2W3hZn8KfG2lBlqpoTA8qLk9SdMO4UGrsBtKMyAa
	ZXru50Heh7uNUhAGxlYWHsZZ3KQvYepdGnVh2IIZZmplHcDGYIeYk3veFeV8BhijJ6ESpwtfFCL
	PDvjaP3WyiCAL3TTXIhJIZrGV/RuLzdKbKWuAIDy4i4fU=
X-Gm-Gg: AZFdTZcE2KrRiAdHn8ymU7BqvuTmhFTM44hQGrJLS+YYtT/nKrH8uFIG9YCRu42+mUA
	UzGqexNJxywjYjk8/IvtUe06o6VWQ4WqzNFyVbSpcehZPH2yK99erWfyNtqyaKZWoFnrikDCeJ9
	Qtslp0eMa+sR2E5fERtEDygv6VF99KfiJrLnDMjkxNR2uBGf1q6LoJ7xK86txe+v5f8dU6o8AMY
	i95WVcnUbjW81aPUsaPtKTOyNnh+/dnHEifNOPsTzVFCgo9OCnnNn74kZv+wexJf/5o46fRWsby
	A6KlfH1KJ31ZFIqEiwr9ZgspnGWR
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id af79cd13be357-94a826b6f25mr1538681885a.4.1796650711201;
        Mon, 07 Dec 2026 05:38:31 -0800 (PST)
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id
 af79cd13be357-94a826b6f25mr1538675285a.4.1796650710372; Mon, 07 Dec 2026
 05:38:30 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com> <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:14:22 +0100
X-Gm-Features: Aa3M54qrOR_accVIeeVABygC93AGtsOH815XdWXWlkTZiLrYl3xv2pQNww1Npvk
Message-ID: <CAFEp6-3mJ3ROKdg+oTzu3sdhdH4MGJqTDs2kJUufV7sQgVXcZA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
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
X-Proofpoint-GUID: yasggVa3XzkTn224fdgy4Orsf9QIYjx8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXxR56b+QoygRH
 zm+MI8vimt+Cm0yR+aCM/Tskt34hVtfN1hXrQNZezwFIh5M98BY+NcRuOUrJtqxmSRrGx5Ul2j5
 l17HqtC7KMhoHgE8Hu0i/c2j6yCWVAE=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16b6d7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=zOaafFyWSaVUKtswz9wA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX9fRCmPex7Bq4
 7Y7gz5wCdhvDYCmVeT+T4ZDijxzf9o3cHqwdofqUDCPqhXtV+P3fci2GS9P7NgkliBq9JGY9zWK
 hrl+D6gMP5qlDa68s00oF4mMH52/MFqmITjUkAef8j9MqD3hRB856ffqkQm4tRJsOfydKBxZx4z
 RaW80lDhvIzoChy2X1yb4UBfxYPsEeJUwUjIY3rFoFwgiC9RgISuglQPO+wlB6G8g/Sn2Hqzlyb
 oHSEHIu1ia/B5pAkxc/2kVotOkMbjEVFG+KFAy9zWz5InjxLxjBWEwCZsB5qCZlKHuDLNDs8o7F
 50jjhmbkps+SN1CNRcRk9sV+R+zeb/M+xuom4xefBDwbMuBC/JVcLI77MIBmHGee9mUbsxm2esB
 zBTrNuyW7dhEmCgV8uf8SRxT2QPhnYrTLvdLC0ZWEEFkBu6L6ngGxjVYAaoaEsL397o3xlA8Nes
 QXvVZeV1aIIpoaCgptw==
X-Proofpoint-ORIG-GUID: yasggVa3XzkTn224fdgy4Orsf9QIYjx8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070044

On Mon, Dec 7, 2026 at 2:18=E2=80=AFPM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..56011c3429d6 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>                         #interrupt-cells =3D <2>;
>                         gpio-ranges =3D <&tlmm 0 0 191>;
>                         wakeup-parent =3D <&pdc>;
> +
> +                       cci0_0_default: cci0-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci0_0_sleep: cci0-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci0_1_default: cci0-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci0_1_sleep: cci0-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_0_default: cci1-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci1_0_sleep: cci1-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_1_default: cci1-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci1_1_sleep: cci1-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
>                 };
>
>                 remoteproc_mpss: remoteproc@4080000 {
> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac4a000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4a000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci0_0_default &cci0_1_default>;
> +                       pinctrl-1 =3D <&cci0_0_sleep &cci0_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac4b000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4b000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci1_0_default &cci1_1_default>;
> +                       pinctrl-1 =3D <&cci1_0_sleep &cci1_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ad00000 {
>                         compatible =3D "qcom,sc8180x-camcc";
>                         reg =3D <0 0x0ad00000 0 0x20000>;
>
> --
> 2.56.1
>
>
