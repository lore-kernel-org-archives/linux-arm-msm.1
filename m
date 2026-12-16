Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431035;
	b=HKGysPdarubkUdk57WeSCg+XAO7XzmhqTVOdJmCijwr6pPaIRy/1U+LScrj7VgC43akI
	 kD8UKXs6kKew7B6bZsXlIyz11FTF23hQI5HS+18jc0VLBPXnI6x/Lj8PrCegZBW171K50
	 dKryP34fF45PLZDrrMjUmDJe5drJKg9jFgK4pIosLIsif3/r3oc184l2iyGfdcddSgBj7
	 zzs+qp5nR7UmqOhu9cM0qSAv//1T97PQJHc6SsUw+hbESJNb58P9VdOc+lz3aIxwP1rKA
	 /nJ0eG9k5EgZnGyePGv40/0dUS+exNFjTKSSEC6wvqstJYmGnxIlcnLe6BvscQjs7GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
	b=vcq898gkHp9/3M5/VteBnxyWjw72GxwD/IQiqNqJpRvPnj765Oxty19sp4Q+G1Wq4WdZ
	 uIAhQyc3pw5WTdOiqEa+A24WYwCrr3yW7Q/VN+bNTrjZNcVCCxzJyAOYFhFs1DQm3Xn4f
	 Vum7kmGugO5vaVrwUh1syX6BCNrVElRaGJD1YJB8QZAdr6JxPKxA3BULqkqCg8Ka43FKl
	 j5TNtmPWM6ZOIrVDVMVPeluaQPK7JhJoO7mXmzY+5q+1cEYtMqiUXotTMbxRqlNiR5/Jg
	 rAQZq5M3MbkP/WEajthHTOFjNTImfmW0w1vse4Y4BMr8Hyl3Vv+chxMGRRqaT1BL0xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ea/dp2yQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLTeb4SA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44454606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44454606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ea/dp2yQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLTeb4SA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb2E91449656
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:23:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=; b=ea/dp2yQtPgMjgNS
	qVwfLnhZ8705wHD7Gfy2Ovq25NRd1KJV3sFJWphWKdO97ZiOdk/SDY0vVxlq4EHO
	PVAhI517fppZH/YP3SamFDxJS6nyZMaqz9+F36P7pmCwSg0PIjOIdp00usfYO1RT
	sAS90quXXIHtVeNapnGkAWdr9mXw62XuNxz4Gc7+pOk/yF26iNohE/80IORg2JPc
	wweDSLoiLRmDhyQWPSY7IuGtq1dHkc/LWFovRID2swU9oHzMjMlXzHQVKvKqVjy2
	Oq4yY6zKA8L+Bz74VK7Wf6Jqpg9JrPROPniKYKdhpcaC2RyeJeCb2m0KgOyBmmuR
	Ygj4kA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70sus-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:23:54 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso316851685a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:23:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431033; cv=none;
        d=google.com; s=arc-20260327;
        b=r2ATtTIHhlf71iL6pFBS/R+Z8b/9sFfI5HbpCm/ystSVV6/NSvJC3A/7K+axoZHiZs
         K0VdJ7mSEVhHJcWRB7cDtRnkcC55bRVkvfg1lacKmkeMGCslzbmA0fpKyzSgMuHVCWsT
         MDVA0oSN5Wlk3vYnbCBxS4NA2cFQvMLrFDcW6sYN+qVda2Jvz9WEOUvi9f0TQmfJT/JZ
         fq9C+K4yxdO1swNCRCy9MjxfPpMvaMTOUw+l3+K5j8wbhFIm3lNxarBEQIy1EQSSLvVD
         7i8r0+vIf+9Z81/6atgmkZ9Y4/bsIFDYpxEtq96JpfXI4TaoEiVJj6tZHPXublkgLCu+
         3EiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
        fh=6VyHfi6T96ztXYtCsxtvL8xZAS5HxWceR+IZD6BIV+w=;
        b=qd6aFv+ODzOn5qCfLoKy3dBj228ejS7+h8VUURv/o/TDDYjkptZDyhsdtHyFQSX58M
         4FMjVuCt42fzyQxwK/fhhw8H58IDYom4uKJ25DJNIFnO/RAhwXI27lTL1B4mjQ7sT0mn
         M1a0v8LFfb2GLHudWTakY/e+uMQ0wt9JUkKCleWVvl6Ltf3N74DR9AsvQYe6S7saq5bi
         lVS2toTDj+jI3kYqVBU4ZuiiNCjFPErDxz6ntcSw4JtVcYUdymhv/Ip0kisQQ/ytivUB
         bDKKhxG4nn/sncIbcXvPbGfdWzGw6ZZklV6oRIvIdty/94Qfn5sl41QmYwbOPeJ1EPch
         Yzug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431033; x=1798035833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
        b=FLTeb4SAin94FVJ/7jfwzDwA0b1ccPXJ3aBy0/Yi9fPA18D2grWkyxjm9VIhStZO3Z
         vu2/HGrfA0Oj6x9sWe/Kpw5hRRq3y6VEDw5nS4wSJKWPumphHufUg3rmbS5/DUB/I/sf
         ZzJbYQ2DTuCUGyGzp9wtqzgsuXRngRLCuO/eLyBnzNEjUZQzJD8v19Q9fWY7c4bdTAes
         jqi+ae/h4J07GFY/QqR/H4aXOWo73mh3edyFHHD8wyCvZtHpTr2ccMMDnJ1j1nev0FZa
         SHyGTep7Sc8C5eOHV3Xj2Oy8wuOrGfoYtpBmGZDDKFG1uoo9jaEVFv34Qs3XJ7yTtu/g
         SlbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431033; x=1798035833;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
        b=QaYwvUIo3xj/USw1XOUQU9vX61VSp5gflCpaMPxFOaw4nSXCFPhP9007TfkwNtAClf
         uVNqno8cFuB8ROXVTv92yDg7zyN9ZYnKG4mggjkCydvwJ/4FqDJJiiCGXGKakWLzzYkD
         qkf8MQAUGFBs4TNJ1kFAyW+KmIhBcChe5BwgZ+3Gn/nrj72S5a8tFZXiML6SRpFE8PBn
         R6Y5HzaOBRYw2POpoyt3DK+7tb9tjHr41A/JrEx5c/z1TB1vyxwx4Ah3F7vwXhmvn/bf
         cO6CFHIpRbz26zeCLN14dmjy8PdvpVZXr9xfys0CKUtkXlO366J/EPbKmVM0esEqzZU/
         nzdg==
X-Forwarded-Encrypted: i=1; AL+hErHNkGAJd/LSpk80N5OiCdGAT+Y31N21FQu5WnkgtdUfgdNtyJ3yB3fl+WfdXPncz2GMAgxMOESTzF+djdBq@vger.kernel.org
X-Gm-Message-State: AB4q+uHlDCNwMj8apLdo46SZWK5jsMI/2VgMWsPDACar06R+UNe+F5Fe
	Kb1a1xm2Uxj3JTYj3GG5m9Bq07t1fZqyt2uPX9I7PaW2gMHUfgxl1fVaycTjknBZ5UktLhT0osU
	5W9pN13k0n6ezqnrIDHFBmNUDcZGHm3FIO/GMnLVaS2ABlsdUkOu66f+HNYyYwRVoHhb1dWhOft
	Ey9gtkGh2xkEZV8NTgsedRD6ba9sQaQsbMVB9Rn9GTDjk=
X-Gm-Gg: AZFdTZcT29mG96GP6FbzWWRqmQWgTRonyDDOdy7pXPb4PidehwOlvMfP6r6AGxb71aG
	BJmgFHkQX4f4YiDIEGkEgeR/BCiMb2WzITYw8t7cW0PRdYl9nETzSoKAc69y6paq3gLyMwcVPEk
	dwc0vX8t/6NxRCqldNyxj0s54rMyVSvbRT+QkwgqAK6NgR/TjUrFACoknEe51zpCEnEAGcCDKXx
	ZfQtllmK+7Cj/4NuMy4Az7M9nfHYjrXm2eM+LAWdlVtSiURrSPKuXzQDvlO3OEw58J6Bas3dACS
	EnWbPI6cYCi1RnKjkOCrtwWycbQw64CisMYzQTI=
X-Received: by 2002:a05:620a:9489:b0:94a:cd76:a468 with SMTP id af79cd13be357-94d4563f08fmr347860385a.4.1797431033300;
        Wed, 16 Dec 2026 06:23:53 -0800 (PST)
X-Received: by 2002:a05:620a:9489:b0:94a:cd76:a468 with SMTP id
 af79cd13be357-94d4563f08fmr347855585a.4.1797431032649; Wed, 16 Dec 2026
 06:23:52 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
In-Reply-To: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:23:41 +0100
X-Gm-Features: Aa3M54o_ylv04iBQkuDAfk-GzeLXKk76oM9p2gUibFoJjOCuwF0JMMbgF0jUdUw
Message-ID: <CAFEp6-15BPEYeNArdbHheJv4axhVdvqHxrP6X+GFndLthJKXgw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Do not use legacy CSIPHY mode without hw_ops
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxc2m9sK8a9Kw
 0BiUeEh9egma7PF9udne/mmQVS32d9DRgZWyWFLbUqfXxd5ITO5LE2hUHu49x4WQ3IeIqybu8Ad
 Sjvr/RMH8+UsLCMNFJdK4CWPnVLAOng=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX7/NSGKHibxXz
 l2hjRtdoUvf+hXbNuEEkMLs0AAH0m1ymFLFvzyhZrbivkFa+GTBtXmmSuSxe1/P4pijUDRpwl4C
 m5+VmxX1mA4Wgcs9ldk/HTBDKD2cUDXYxbemiFGnHcmj684P6ezDBB+oyVQiFU9cTFtBsFk1t3C
 +6KBLXea0fSzLSqaicHcCFSyxdKiJZ+6nuzvutQW08FcyV83Ff0UJDEvbc7PDlPf+M/oGrBEcav
 wsLoKInsCYlPsIEaLUMvD/wDkmftiaN8L2v0DTfUznGLUyN70ItYdPjVKle+E1DNRqGmxqGrnRj
 zNy/hYCXunaLOML8WbO7sOwxRGFkzw3q43CYpWuL70D5AKjeDw7qbKyMHxaxl7urYyyLtoYAogH
 gO5fBLPsea1SNFw3IjfigG5mfh0dJnOuoLJAt/TeiAs6LOxG259TDVQQNJafASJvmcLgXj0xusN
 IYmxgdmnrO+Nj2BMjzw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b229efa cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=EJR7euBHmShzj2ZTARgA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: ILIxEyEXUhBtVZlHPJ1VcE-s0PHA0vI0
X-Proofpoint-GUID: ILIxEyEXUhBtVZlHPJ1VcE-s0PHA0vI0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On Wed, Dec 16, 2026 at 9:47=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> When no endpoint is found, e.g. when only the TPG is used,
> camss_detect_legacy_phy() selects the legacy CSIPHY mode whenever
> CSIPHY resources are provided. On platforms whose CSIPHY resources
> have no legacy hw_ops, msm_csiphy_subdev_init_legacy() then
> dereferences the NULL hw_ops.
>
> Only allow the legacy mode when the CSIPHY resources provide hw_ops.
>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada15a0c0ae49ce2b39b10268369e1c824..e767be52d5057dcb666845864=
39d6faddaa72fa0 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -5369,8 +5369,9 @@ static void camss_detect_legacy_phy(struct camss *c=
amss)
>         struct device_node *remote;
>         struct device_node *ep;
>
> -       /* Legacy CSIPHY description implies the provided CSIPHY resource=
s */
> -       camss->legacy_phy =3D !!camss->res->csiphy_res;
> +       /* Legacy CSIPHY mode needs CSIPHY resources with hw_ops */
> +       camss->legacy_phy =3D camss->res->csiphy_res &&
> +                           camss->res->csiphy_res[0].csiphy.hw_ops;
>         if (!camss->legacy_phy)
>                 goto done;
>
>
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-tpg-fix-b1869aaafb25
>
> Best regards,
> --
> Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>
