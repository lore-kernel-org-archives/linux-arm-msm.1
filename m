Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881289;
	b=esD0Dxkq5MuMdiVVWNZkPkbbLlBs54o5AJYtfum0eWvCuLycLvBbtqHk20zHJpDRqwBI
	 FcXCEiHoAnr0seV5xMZZYu7w4S1tP3kCCndQZkLb9fhV3ry41+WY7S0o+qve0ZuhtgLAs
	 JcD18NbASVXvUIxxvNGMEw/q2HZ9+hsnvWTjrWSL+7ozonrW1KNPAsz7kqEwLE0DFME4D
	 3tmK3Qt2WWZhNMoFv5JeIiB0V1+g2VMW2Nlfd/JLVvLm3QdT6S4U+o48GtWkOLlRCDopC
	 6rBLvKmv0ExkSMC7otwGnFW3PQ0iq8AX98MQIM5P+5hxOE/ZMNh5WoS1PW+G1D5wu4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
	b=juUXE9YFfJ0F6uVrf/teIUlvYJUeFf1M+qmFGEXoPb6PKFBHkci5wP0bnqv0ROSlilWa
	 OBWjUfV8eS5TTYizXRccb3VO7LUp8jcoIjxfrGM6g0nTFJD/v96A+g/kCqB/bM/tc4Jpu
	 QtcwqXLhN22LrKyodintVp6iRNt6DPwB1wvfgPIYFfO1tzArJ1IJwfsEYwWl8RK4Ad5kg
	 YBAVpgmjxj7phwoL2a159yik+Oha7The4tv3Hcs/JD+LmLvs2CJBJZud06kDiPZDRSlpt
	 SYK3ORSN4Ns65Na8g9hCBSEijmObTtO3vxn1OkWDtPeNxFkItqTpPvoxOcL6YmbaJlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V+/Fj92r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFnjw7RW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DCC606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+/Fj92r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFnjw7RW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2i5UZ2019511
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:41:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=; b=V+/Fj92rTXXgn6Kr
	JBtTCcsevPPF1Wcb31FNSsssDUtRB5G2rYGpfsl82dCUlaeNXBWPGxgSgeCj6iP8
	yX5VrSJLTR7drMiRJgImMekqvQH75fVBlbba27KZ7xO/A3iiAGkYRZDNkrbUAZ9h
	zmZi3VA0YR0RfYrKldGWfan+5owpG/ZVHn1Q+IGQnlw5bqKp60VMyXB1lkITNP50
	UWlS9mQF97dmxtDrmgRFXbonj8HcYkt+hPWxeJu3vxSt7uhLYFGbYlYCsSa0ogri
	LIRF+l4Kgklsqz5NPgvG9TyOodgfl4ZlkdgRKfKfggw9eQE70OnFscLmIA0Gte7G
	a11iow==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnbfw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:41:27 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-55bf11583d9so903074b6e.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 21:41:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881287; cv=none;
        d=google.com; s=arc-20260327;
        b=W/dBdaCDRmjQ3yqwG7pdmRC98wAkBWoLO4dj0OdA1hIp4BHzMiD27WrrN4LiAr5aiP
         zn7pCaHvWLLsHAg5GBdwipUb/5oKRS6iVypB8u6ZrPaLj8+YqnLeoddmUeSt1Oi12968
         XV5oYS2LEysd2r95GmoI6foRC4Qe/0nXJcqVBtYjaQGmXQVNmq+Z+0gxs2+5u+ySfMRz
         3kn9rsSCKZeR6kvbnjXHNFDKE4iVcqm9yeVzS9XKeIF1GO1iXv85WXfr8SYFpitbaLux
         wpAHPumx0steV0A7vu7jBTceEaHeSjHRbiBIUn6oaPb/dmwkS9HF78RiGjd818OR/6Xe
         nttg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        fh=PhpCmWdESF/nhBUvpYaiQ4AD3vT2cbMuwYbKcD+4F0M=;
        b=qJoDpH4VZZAir4JhxUi/O4KhASrXgmn6lTqeRAW6pbZlupwaEHV6jGWs63v0Ja09U9
         ya7g6Xo3VXcBmlJBu2Y44qi7hbqaJkC0s0Y3/2YuWfNQD+BJ15D+cvxPDh9oC3L0Ekd6
         OCGRQ2zX8RKOl+a3JGCP1DKaZFJEV13AxALZAinYbq2FKWDk/quY7waz4yc5+aOD1Sfz
         6k1EBAxzn+XahSkLmDuCbPo6jonlS8YiEm9mZpDHbwxNp2Y4ShAWKnQ2XTxIm19KoxoN
         wWyVtVNVj6WQuLyBz/0cSCXOPSzNPE3JGlHLRnNeVZs+i/9MIQ/g2DFYiACUl9ngqWmf
         F9yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796881287; x=1797486087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        b=KFnjw7RWsh50h7lQyClBLZAPpbz98K9rVjmTY2qEfL70jCvsyW3ojy6yqh8jAFVmzH
         FRb8/5SIqb6C3e8yUjMvFvzHk9rUFv0wjnRZhHost6wWouSlWF9K6j8cMbeOLY753cfK
         4Q84q/XdlO43fhCLA9HnuV3D+QZuc5s0ga+sVKgZMoZYaX5BVsXGXsy0OGgvXKFwCNEn
         1Ngn1PjZaFpriBu0G/8H3ctx/vsXONxLHyyYvKTEyJfXGO/RZkYJqvYz8w2XyAwvrF5q
         xwuX8B5PUdW2dUY5cjfHUSwsCQ9AyLjYeu7S+/QwEpY0QjX3f4kyMO1Q5zU1ckpIR4FP
         Jvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881287; x=1797486087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        b=SsnZzY+MUfTVnlT2oB6oB0wDs0hoeelJEGrgTXbKj1Oa7q3jk0yjNj5yBXVk6mifZ/
         7QeJc5iOu5hMHtAmsybHwI9Vb3pdF/wQYIkUIlsebuY0lmYr+FJGIclPYbV7PIhgYDhJ
         D2fl8cyHFtT3CswnZ/UGz5gWi3AxPt9VumAeHkyMoNVI/3KHZMzx5MXraOnvO6gt4RxR
         qRLMKAfEgtxFwRbTGZnNO5wqX/nrheslyDWd5A3QhqwQV3QfJ/uhlI/0WP73K1SKEjVp
         Ahfs704652oUWgXyCgtDw/OzqbvNLdhOH9NDIaT4tW3f7tb2KDeX5eaL7U6Ls73haeBv
         1Jbw==
X-Forwarded-Encrypted: i=1; AL+hErHvEDssHseUerl6tJBwJvkxNk3uHtpJoItK3kw0oodmoEUChMlShIheHtgI3MU9qnDAqxmpnNlZWbq5NrNA@vger.kernel.org
X-Gm-Message-State: APuU4Z/55pwox6dywVq+dlsMzepvE47Jx9AzHM36eyf4yi+T9qRoSMIF
	ksn5ds6MW2NRByc9E6cZAi4PlTjIVSqPxNnBAHQkLGNV9y4QqSuNHnzD5grYtFSbwGgslqo/soN
	5H24jub8AY42QOuBn933X2XIphw2Elug6YJAhaLlODM1njmXwE7obdkrPTwjxdGw01J3xY55m5S
	WZ8Qv1t6dJHW/ED7OUkS8RiQGQEb9Rlw97RlFAm565FZs=
X-Gm-Gg: AZFdTZflwNtTGqVuz3g2LLJEX/w9TiRdiaJb2ANlkyCk1MlDcIc0yKnFBS3uML3Ht6X
	jD+jI6LNxxHdb0DTtcH83IN3c6G2MIaAwvUEB3S3oybb35qZpfUD7WD7i+9HH3sFnwq6zPXWCYJ
	Zg3at2AZ17Gb8NY9Mty1LgI+FnqZ5dgtoyWcYY8MIYY5unVzSOFg/lDmvd1w==
X-Received: by 2002:a05:6808:3023:b0:4c2:e32c:1ee2 with SMTP id 5614622812f47-57faaf59361mr1430608b6e.22.1796881287045;
        Wed, 09 Dec 2026 21:41:27 -0800 (PST)
X-Received: by 2002:a05:6808:3023:b0:4c2:e32c:1ee2 with SMTP id
 5614622812f47-57faaf59361mr1430604b6e.22.1796881286670; Wed, 09 Dec 2026
 21:41:26 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
 <20261209-didactic-eager-coot-ae6f5f@quoll> <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
 <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org>
In-Reply-To: <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:11:15 +0530
X-Gm-Features: Aa3M54r5qnkE568pDAqiHxELobIW2akTVh8_wN6F-Zl9X3SmNoES1-DNwrrtrX0
Message-ID: <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: IFwAzYbcbORhnHguz6G1-wWD95m6w3Vc
X-Proofpoint-ORIG-GUID: IFwAzYbcbORhnHguz6G1-wWD95m6w3Vc
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1a3b87 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=2OaMoXhupKPQfH4EiNMA:9
 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMiBTYWx0ZWRfX+fDNvo6zSbld
 l9bIvUGRNpzFCdclKVzD18KYzKIksw+l5CpPsIcIimpY05+nJqUWdxu2DsHCE/d7GHjaA5VniMp
 0T86QzRhPuwJItIW1jDmIsvWcVNXm/k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMiBTYWx0ZWRfX/5QuYGCQGRF4
 A6+QIGlxMGcMsxHfvBURs4BgbY2SxxJWOjEPedK0DIIUz985tiYTKZ87kIHKdQZ7gjr1CQ/GzsI
 IbrlZ8gzGCUZCFUSmh5jJZLtnl5T8PNn8kMLBWpqPOZy8g2S+UD2TuoL6Y4PB/vUl1recHACXsK
 B5xWcSdHFuqUIedbT6ahLvSbFCFTEO7RAkbPLuuNzuoFHCA6mPsSh3Q6I9YJlVF2QmDPWxSmkVc
 DxPF8CMAV0f1pJiZ3tV5ZReGHqwMnskh+Am/QSjEmmsaW+6c2hp31TqmRs24IJTz+sBai52vabW
 LB3PFXnfvQuf2sGSyXAhjmSIo+J8HnUxWVdWW9tlCFDtE9gX/EORwYhO+IDSSnV7mL5B0SAxzFk
 70pCIaRQVwRA73pNyqg+3yg9uYHExH3UWMS73eO0hGkabTNjBmNSwkeQdb5LvvuCYCCYIZyE0zK
 kgRPyXEVKIQq6ENfp+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100022

On Wed, Dec 9, 2026 at 7:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On 09/12/2026 12:09, Mrinmay Sarkar wrote:
> > On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel=
.org> wrote:
> >>> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.=
yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> index 1f2d098b8638..349099e300da 100644
> >>> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> @@ -16,7 +16,12 @@ description:
> >>>
> >>>  properties:
> >>>    compatible:
> >>> -    const: qcom,pcie-sa8255p
> >>> +    oneOf:
> >>> +      - const: qcom,pcie-sa8255p
> >>> +      - items:
> >>> +          - enum:
> >>> +              - qcom,nord-pcie-fw
> >>> +          - const: qcom,pcie-sa8255p
> >>
> >> So how is PCIe called on Nord withut firmware managed?
> >>
> >> Best regards,
> >> Krzysztof
> >
> > Thanks Krzysztof for the review.
> >
> > Nord has separate non firmware-managed and firmware-managed PCIe
> > implementations. The non firmware-managed controller is identified
> > by qcom,nord-pcie, whereas the firmware-managed controller is
> > identified by qcom,nord-pcie-fw.
>
> Hm, are you sure you did not invent a new naming now?
>
> Best regards,
> Krzysztof

Thanks Krzysztof.
qcom,nord-pcie is the existing compatible for the non firmware-managed
PCIe controller.
This patch introduces qcom,nord-pcie-fw for the firmware-managed implementa=
tion.

-Mrinmay
