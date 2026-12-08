Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728926;
	b=VmvXWphk0KJG7YsajrCdgqd9oB3hLqwKTgVzwG2VoXFf/WcqGEXxpDf+wkqh4V/fRSr+
	 R7YT9FN2QgZ5uB+woaT8XIBmiogVG6oIGYSLWetIfUN9sDdCuCIeWvRBOHnM7dyu6SDVA
	 2/FoDuyfLzHydojxk6mi1JW8bmNdfRnpjalm90zf6QytSpLlZBKnsCzn5rKKJKZtDUhB8
	 8bKRlFLmU2DdVX8g3t/L6o5PHBlzXtlgkmGeg+TZJdkCtuquL5kVwM8135CLBAlpBydc5
	 C8kYN/GJvmrTFQIe5TKWhPFoZatZmDdKOen/ZREOvFCx7QE5O63K9qe3kF8loOCoM5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
	b=EzsQrkvNGtxf3SbLeVD9gq93Fr3DNr3AKALQDZexI4jA10eSLC3B0ommdEVM5vRosIYi
	 vlnIWpBWK7VWSSZ/veyEltnEzTOwDqPE2mS5TuARpDnz0WCCVHi+/B1qJAXRaYsBUlkua
	 bWH7XlkSu27ZfO+rR1/uTpyNqqUqzVwGi1eOBA8elSHiimRRY/PxXNJ5J6akwD8AM52kC
	 adg7GeUmpdnqmaPiPWm7R0L182hPVrD8GxW9Zds0rFe8YKBdu1g9lCJZelnodWcU49gPK
	 VUfBsIvorXhsPsNFny/ZbcNgOUMaL5Gm+9lSBrUMditVQG5GoNaMrE2aU4m5sOI7WCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3774C606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3774C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87ODZb1432257
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=; b=DJuAh4WqRFeFj19W
	uaB2VG4SlSUOnuKHHr+MzNUYtL+TQCLAixYQACnkJO7hl80JHsRS6Qc0oEGUTW/4
	Y/00BiZRMnSoeMSM5ROjia05DUhrHWQfuGjYrdpc5ROiO9X2J35yQnRpOv72jmco
	KrX39EdiKw5PK5/5zouwKdZjtcBtnidN3yOkRCUI1vNWJk2g7InAcVTCutHMF6zb
	1eCSBkAoIEnSB9yVI0U7eiorenqpYAJ8w0otUteFO32gJSCIrLKbEciwJwxPIc4f
	qUFOB6PJTXa2zrnmSGrLT0qGmE7lE4wbBz0Agbgu4fd5U0+IvtXsbTag6+4ZdPQP
	jzNbDA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8tym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:22:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso690543385a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728923; cv=none;
        d=google.com; s=arc-20260327;
        b=iDw/tiL8mz/YR9hzt5PPivfgmOg69TX2B7vqYdEaeGGr9UBhXBDOWrHERC3zthv1+n
         6KTNdV5fiT9JNhRzyZy/LjfcPVwPv5BUQVli4tx+WipSb5K0uqlXrxyk9ITNqCNfU9Sq
         JLboLB5BKmoaIfT09s/HASNteSf+lJ0sSRc3pzxLaHyvCShlHZ24lMl7Us3ASGT2+ase
         h49QfhWRBsH5peHwOd/OM5ojajAgp0QmeUIQ1ctFfdUNnnHxsGPr9IJ4RLLK6lHGMzUO
         0MePSYm3xLRW0tj2pOcm5gxXees9gO4bjA1MQfENQd+HpKYX2znKOkgUJjVNjewI7P0E
         bPWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        fh=kjocQOmahdPemLkX1z4IKT9wDefr8jK2mrWFty2+hlc=;
        b=V/FWDUHrewjYG8npLZHg3vLqIU0w/bqiC2x6TYg4lXX9h3sMDEMu4+0pYb0E8WCCcS
         LzWC0OPAjEcA8M06SkvPb7P38M1t3w6UrCv7hrKBAwqfTS+0ycD6WKvWjqDtIYcIAEzH
         bn2OeRpl34GJqsIvUpW8YeopCqghMxe8qsDrO098Xy9Xe7K7ZChO+tQYv9ckiz8pjEX7
         lRFBcszweClX4mcBuLM0502W86I8wxSogPIOr4JrZDvxXmaN0mnlOFc+o3mT8z9Nq/qX
         7dpJpZXitfgDqcHbSZCqfJ9cJNB6x3wzyF5599qEshFnrik+ZcsPhIi4Yqt1HXwgHUP1
         syoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728923; x=1797333723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=Y23t1hperoU8skDuJovDuDxAwYqjZ2y2xF92+ZSng8IYdIlGr7ajstTLSjHWSCwqM+
         XWp8LHZ1xn4hoRr+ehC9dfyRAQeN9EFtZN1qYgseTC/T8She8O4/VXfdyqcX0mqDehwo
         uYPCCewlhJOnfiBWBoEQCOgoAdSj/9B08TxuiayB9gu6b1+AC2K71eD1JhWRTtjbPE2O
         QgjRtoJVgfE7GOy2gxBIKf5K/OiX6tKeozJd2lq3UlN6WW/3INoaqWqcv2woExjcs3Sp
         E0Q+zWy3YSdrPhbdx1NFG8L6J1edwDkERP0TxhOzt6zVmWAY8PzshdsWBNpafii89VNz
         /+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728923; x=1797333723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=UIy7r+FY2JRLe4s3omI1JW8zselxiewylM/0klVuM2Hszr3nOwNWMbJc1NUyMTdvqD
         pCbcnGaP4UqwaiBVhSLZOuTyloaQFcsQTD3wiI38iXQWmtCFlrgE5v3hLst66CMf88rA
         crkM0eYGqjbqV2GHmYwY42fXMg+Qq6b7mE+E+GJq+ATfSg1ISJn40oTNdcQXoYK4WcJc
         TQjVG+9uiLw3y3t+99xNUS2OyL2BXXHrMa9IWZzdm4HzoTRZ3X6c1YMm94i7jZqjhJ3v
         sNSHjfXXyK2W0Zn6ue3BzvDRQdHi93jDPp7u4ngR10WnG9irHgiwg/dGiQakoK6qNSuz
         8cHQ==
X-Forwarded-Encrypted: i=1; AL+hErH7og0KyX91SoxBbkJtvqu4yB9+8FRfIaRu4QAGTTCTs1vo4bo94FMNYiGCAqrKWLeNUjikKDTe9qXBjCF5@vger.kernel.org
X-Gm-Message-State: APuU4Z9Cx61YH7qKaa6J0E7tjPZT4sDa/hfg4Ro+kN9736FHklxBacNQ
	uEn8Mv5VPHYqocgNCBf9WI6Zu6bcDOB63pitlEJSYVolO6eRFwC2OMfsX1XAsZnsMkKzrdK8BU5
	wrJzX3H69/eXqWqypHyDgj9mQRwy4ZH8NHS8oob7rrkJEs2JlVpfn/jW0T10kgJ+wVuvWILs7gO
	Z3YIuSlBn3VdDlK4eRnt6a+BCNiTmx/4GRgM/cq0iHvXY=
X-Gm-Gg: AZFdTZc8DOXG6B875iUYCTbXKgDZLSr7I+cHO6Hz4mTwrpd8N59tdq8iBDACQUY1Ort
	V3CVy+CEZsMr9AWDIo5IIR5KN/b3ivaLh6h1xzyLiGBTjCGr3kBGlQf8GbRxLb56dnw88QgMmWh
	2AFY6r2Af4hlFXAXVP9khxkV1eEk9SVVfedj+3+xM9JNWR0O1phvwHahm2XG87cSxUA4bOqRHW7
	6qO27iIg28cbICd/LVJ0JL8jur6GqWxzD7XgnVHf9lxOl38w/w/81T9Y1ThRwN2XU/GBKK1BAE=
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id af79cd13be357-94a82e07acdmr2207666885a.49.1796728923351;
        Tue, 08 Dec 2026 03:22:03 -0800 (PST)
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id
 af79cd13be357-94a82e07acdmr2207662385a.49.1796728922828; Tue, 08 Dec 2026
 03:22:02 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn> <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:21:51 +0100
X-Gm-Features: Aa3M54rvxPU0V2Eciw39cYh59R3CE5shzPDbPKrieUdx4XFORRWR3lXEtpi__8U
Message-ID: <CAFEp6-20w7jL2tsL26Z9712vHJoWeCMZMB44PZBbJ2Zu_=pTyQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: hci_qca: add WCN7861
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        linux-bluetooth@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX87ChorhJKWiU
 3nAiefJpWgJ/FADjZp/2pacmK14iw9EupUlTdKAbLgmuN5rAVqWNcltE6Xd6JxYrokxAuAq+lYv
 sSmWwdR0n/ahTvatgeByIPzXHzmpREc=
X-Proofpoint-GUID: 8736ThJxFSyImwJV22ITxHyQxwvWgRqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX88pnHB5tOS7L
 RMVOWlH2x7LSX9LgK37yosgGcb8L4DQ6TjEhSST/7b5tYdOHpLwjovbnfWKd7mhMKMv0U4vCqtm
 qUizegGGVJdz2CwE5sTRRtszeTFT6dba0kFbYVW9jfOO+GeW32C+7TstvO0r0jmi8iAdpXTvzmN
 Z8sSesP7ZFR866NVoT5oS0X/ZiHb3pomN9aZBBHCgRUX/VPfIjZIZQKiBJzlivJha0vmcGhZFNw
 7+r2UJCh69KyFvPIgpBMAnDst6KI8IIskEAw31VVDDI/O0SmyeCLu7ToENSMXkcq4tZdFe2731O
 HKSPItKw9xF5Nf04Zz4xX+EFQfyQ0gkWq75pRQ1HKoU3DxhdB3+wisvjkjNs5UOlWzfmxKQ6aPC
 aFT2EtDXI2bbJJfEHPmFhjtlGX2acQZddCDO47DirMZnw9eBNyFkQt3sndIY+9cC5rpBJcIVeIv
 v/oH8zcWMFwPGN4VdNw==
X-Proofpoint-ORIG-GUID: 8736ThJxFSyImwJV22ITxHyQxwvWgRqk
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17e85c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=GikSApBjVG7r1zl_aAEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

Hi Qianhu,

On Sat, Dec 5, 2026 at 2:59=E2=80=AFAM Qianhui Xu <xiaqinghuan@mail.ustc.ed=
u.cn> wrote:
>
> WCN7861 is a UART-attached controller that uses the same setup and
> firmware download sequence as the WCN7850.  It ships its own firmware
> images and PMU rails, so boards describe it with a dedicated compatible;
> without a match entry the serdev driver never probes and the controller
> stays unconfigured.
>
> Reuse qca_soc_data_wcn7850 for it.  The firmware files are taken from the
> firmware-name property in the device tree, which boards already provide,
> so no new soc_type is required here.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  drivers/bluetooth/hci_qca.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index 158f294c18902..2482d9026bc4e 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -2830,6 +2830,7 @@ static const struct of_device_id qca_bluetooth_of_m=
atch[] =3D {
>         { .compatible =3D "qcom,wcn6750-bt", .data =3D &qca_soc_data_wcn6=
750},
>         { .compatible =3D "qcom,wcn6855-bt", .data =3D &qca_soc_data_wcn6=
855},
>         { .compatible =3D "qcom,wcn7850-bt", .data =3D &qca_soc_data_wcn7=
850},
> +       { .compatible =3D "qcom,wcn7861-bt", .data =3D &qca_soc_data_wcn7=
850},

Is there a reason not to use "qcom,wcn7850-bt" as fallback compatible?

>         { /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, qca_bluetooth_of_match);
> --
> 2.53.0
>
>
