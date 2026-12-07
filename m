Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634759;
	b=N9RR1o3x3+BvXIFgPs4AuApILvgCHUuuMn0jGx8K9ckkiLaWiRWznqc6xcdG2zdBMflT
	 EqVZtCcJW2lbxEJsKw+iGjjtr5m+mVevHwfKGVEQOvciwv8ScwGZXHrr57X90p6qMBMU3
	 GibXe9IDqdveATRhO1fjwGgauM8ZBn7kEXSd80F2yj9SQcOC89LIBMs2VGT3rPa4Kc9dA
	 1KAf1lRjRpC1vJE+zEWibqxZ8gQgbmV2P74dDOcnZzJDWgbtfJ6yOYmG9QOSMJpmar2IW
	 mMYoWSTrRMSpMJL+72AAHvgLc4NDd1eE92GjAlfY0Ltk2FqM9WCrQ2svFmxIVmi1ucA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
	b=QMr5tOI4nZPaB1WLSlJezNlwidMx7xfCIFatr2rGwexBJ1QwDwP4tTkGDdKLoTi0tjJP
	 QB72ZRc0gOPRQOl87n2T36NluEqj9nLNwwUksM2qyygmRzH0TS7Iojuhzfe86yitD/x0e
	 Q+rJaK58Ol94U/Q8UnDDTjvLzSxh+EDfcZdCWXMUKsvGqfAJ8vExGfkIhzbgu0m+fL08i
	 8kFT2mTM6KGQ47de4CD9BOBS4ONhUTxB+2mcwa48IIAYBcppMEHaJOfkvyi/Jo2izngvX
	 gq9j7v7jrKUvkoJNsws/Jw49bZ5wnWYGHXmD9AVVhOZDdO5gRfP5I9OokGqDfchkF+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE131606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE131606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kBYp1901030
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=; b=PP0CrEAS15bOW48c
	m5eoDE8o2UQvuRsu+amn4x5pzdttq7KGCC3mCk8IUjhzSH1HJB0lwBu4Z8bbNQjC
	9rNXxxtngwWEvF7b64mgsZfYX/D5UkDeqRA1zNdoPF8XgnkvkDsiq0NDvAew52N/
	WnUFPKwUxmIhtMNbj4a5CByOB2486fMlaKURFq9iCdINChwzEw7YY5iU9Vka3Ctq
	TjKTvnSVXonhXlfdgyWDDsDG2o5EkBiM937ur3B43MPq2oElMCTYJUpnvCOnhDTf
	yHdL0O22iQ8H1FrwmBPD3OIjhQtoY1zbMMdI1UmQJ/CC08Q2sbupA61KEpf67/fi
	ZiXv3Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0ryn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:12:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so889554585a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:12:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634757; cv=none;
        d=google.com; s=arc-20260327;
        b=MAkiDUmUPW1sZxGsgehEaAX9uw2bgtG3UB4nK0X2glRHveUQhXTSnDD/qo32IZjlF5
         nf4givXHIg6EpNxX5Sfn4ZC8rLaqdmud1BDxeOvI7mI8etqClmUbkSkGivx+6pj7Q/3J
         +abyORRHxUSqK+T7hPnrSONcokI1a9goVBPQnAIGtE5VuZeYqvYa8tzWowmaFE0Tq3ZC
         lYjDa7SM5WBw60OAfQd/6h7o+lYv9RmuMPTAba4OD84ec3tthZHCLujR7B3yDSCneZpW
         qDtRoHuBr3LhmB7HdSVfuDk/Ljz8MVlVFfr7cDQTS3Zci2+a8EXyQRW0mpzFIYr5skpG
         SkJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        fh=jmPmEJes+NNEhe6dPwtcR6W5KVW92YZxYC+bFVq1nP0=;
        b=rIDE9yUub2/g15q2wNE6i5uct2FGgPgtTvrPaLNhm1iJYyzlj+L5mPbFfHtzhKzHj+
         IHtL9Qw7XeWMQuH8dlnPxEott2F77dE5lA/LPNoKB22gDTu2UpkqzOCmKsrUOSM4d0ZY
         Hiz9uwRdW7lZINZD50vliWe7iQ+jWOKkU8hh95ZUHwQPQkpGE9dr0lIbQAGiE/x9b62t
         uHpqsRZdHneTNU75293qQwNRhmLBorBhT6izWKvIm02FnvwstvRl97Dj0RrZx0aBBEES
         pBGbfi4290/4qP0g0qv4QyHGIylNzWekLYRaq5xKzmY3hn3rrCRxjyARF5hZ1Jj0i5yZ
         Q6Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634757; x=1797239557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=X3Is5L5q4fb+EIOMPoX81dzs8HZk/Vir81CIv51dl/PDkuJmbEkJMIVpjFy+9841Qt
         lDg/y/8M/Mk4sN1wcfQux44v+U09HxMWlgf/6HK6z1qFmWQUBim+btwzcXW+7qD8k9+C
         j1psigykaLCnWWsEdL2zYoM6YardBzbWH1jTUNczvfUvDg68p2BrkMWt+Byi70+ciAty
         CZZKmomEF0DOfQ84x/0JaR1esoPoG3yl/BU1KAfwtZ0WjrEApMTHTQ8aNmrD8XdSNTIA
         kf8uH4360DEMdsrTjj99UXAkh8dKU0KizJNfszlch9qlJL+0wXqtQcNgSDQVvMEytKyT
         wK5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634757; x=1797239557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=eXBhyHizNgW2B4cB9KdOddzLb7AeS2PtPVYYTMJM+69msBMUvEeblN/fEThvXdUZ2B
         byCMcZhtAAs7B8rh8GAi85T56P5EV/BhjIbNgj2iwpWYBIQcTVfM18K4agW58zYuovi2
         FJ5OwIXy5reDLJ3y5hSKSNivDftbcpL6CCcau48V+Jq4r0PwB7cdV2SThwgzxAK4MLIj
         9AKoyFsmoLGwR+GkRcvdwxtFuGeI2H5NAIoP1EjiP3WDkNufbrt1RtvtQfBuWuu9ROyu
         NRVzjAerpz+xx1p1fA8NbPp4tAGV8n9vDiRSIycimmJGxF+ZtY4ugqG6i5SHA8XpI3xL
         muWg==
X-Forwarded-Encrypted: i=1; AL+hErGDrRuEm7ogcLg7j/E26+vUJd70h7O+w/hOjdbw5LENKuvBI5hgfs621m5she99U7EikZo+p+DtCQUozU0g@vger.kernel.org
X-Gm-Message-State: APuU4Z//CwTjM1OkqYKoPZqm83H5XBF7fwO7IkrIzYJP5veJXHDUq1Os
	B7EeTXd1nSkAj5ygpUuSswts8nGbX20KFYYLPq5n7cxqGH7Qpy6KDh56CetCdtv53eiRONfvbcb
	gyOrhM0QSfu+WnCYTsbDnM5HWcDeu3q3x2xD+IIt2CGncUL4u21mQXrLVGloVFQoMbWFMH5LH0w
	Uy/enbiu8QUIVmk5lovdelBdGaEQaWIpW/ddolPE3z8F0=
X-Gm-Gg: AZFdTZdBoVIEz4P4XdNWERJlXrLaAzwdDlogNkqmlFYVPGL8z/o6UL/EZySQ+0hUbIK
	ZMG5JtTJuyiuUDVYIjoOJUJulFFJKDRsnGSiKBN+jB+7xf7OpVYcycyiDjcWe8V9SjoMuoI7mmU
	XVRhziDt9X1x3jnDdBRm3STCZJWUtZi4F6qKopiwvIbH3ap6lb2DAq9S9WynN5qSvpuvshVzlur
	POcC4z7H7EFoS7U+ir5Ab+M2xlIHIlKPXlFKI+KSSYMcPiadq9A11wGeDi01Kpfk64Ec5T5WvVw
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr1429859685a.79.1796634756968;
        Mon, 07 Dec 2026 01:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id
 af79cd13be357-94a82f410a2mr1429856485a.79.1796634756348; Mon, 07 Dec 2026
 01:12:36 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:12:25 +0100
X-Gm-Features: Aa3M54p3BeQshoejIkNPyquQ4sFpFKbWsmdvPVEV3U9qJ4LlJnDiudh5IfjZKZU
Message-ID: <CAFEp6-1z4Tk5vQKvVepEVMH0Cs=PR2Duq67fGXq=o_e8JDKFCw@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXx14OnOLu8GzM
 XXTwy+tQBjL43QdLf5jxkiLvvtDeGmV757PsO8Eeg9UmUwQMXQg5FfOWFmxq5mLK9Xy2H5hiXTj
 KbJgXfqhopiIiiAnJch29wjLWio6J3HcL4cS7tbIFFoV05OZZkNT0nzrxI1L55Cnt2doAuw6Ghw
 rjvWgbTVl7OJuJjaXwcwJbu70PTXRtXdcE9r2SaGRDHjhldoN1JWiYlTbcE9uk/KC6K2yz2oTqJ
 oaBuoI7elDEshyJKXlfOVWoFXHn0WC2+lm2mAkfHEEXMuUWuK7/msYcV3/pfia80bt3NVlpAX30
 0lcruN9mqU7cEG8UEWt4TPAGBBBf/nLrUixakaKOSuIcQL2QQkIAp11Cx62L349Lkr2Mxx5o6g7
 bT68FOITZaLQeTdLJus4EBAVlD6jgEANRqgUvZlUhbSfCNjWsRbCGGp3hT8wRT4FnOQd+Grmmpn
 rp5TqRqRG1lPLSK5QAg==
X-Proofpoint-ORIG-GUID: N47C5AyW-sAzc9yJDnZSr3e9fZchYorx
X-Proofpoint-GUID: N47C5AyW-sAzc9yJDnZSr3e9fZchYorx
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b167886 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=CmquAPIWwwBKMWkGWwgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXxwslm45z5cyQ
 atOx3AtzT9TKHLbhQzK2YjQei2MMrzSmWVNlAfycN1JQIgIfC+nY8vM1nceaxOyUoq5kzIurQTT
 ZSHeeJVlrk1V05/bKRFtI9l1u6MlQh4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070026

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the two Camera Control Interface (CCI0 and CCI1) I2C controllers and
> their TLMM pin states to sc8180x.dtsi, left disabled by default for
> boards to enable.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..401b4db6a4d5 100644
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
> +                               bias-pull-up;

No Pull for default state please, use bias-disable.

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
> +                               bias-pull-up;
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
> +                               bias-pull-up;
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
> +                               bias-pull-up;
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
