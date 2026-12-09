Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814610;
	b=B8YqOD7dUE2p80Sut3w17WvKdXzEgDKFCHOzNu0bX16uqfe6uR8LE09ILDWgO1ykRhcj
	 sbr/1KreKA3IzfCyVv7P8k9BBxDIkB1AVhadd6N+7oV761vFjmm8tYjDW87J3QBJ/IIoj
	 gA3Ei0gpbfrqjaaUYSl6IxID7+U+8MHejzOqJjhl0qgkmJtt/kXT+LUU5ILmY1fc1lu6c
	 GewBpbS+s82295a8w16xWLEtyVuz+LeSBr0z63V5baN0PKxS0dbhX7tuq9j9zdQ/fCyg4
	 D+rmXQYGqjwHWaehT6mxjzBd+jlB+erbEP0UDmZyYIb0rSKEikolb1O4jppjcvn3Fpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
	b=Jt5pAHFaD/0oembwMMlVuGH3Y7QSINPTzvlRkdecUahEqW/j4JZW2i6SDRiDXzLCs1Pj
	 6g1wOKA1UVE+4hGzhoIFd2yYhmtc/nC44uHk9d//siMo8gZnMdDm/DOb4JeebRV+AaqcS
	 eOaoMPuzEZfoTl9X4GYtR0MAjBw2ywY3CCauhrg2FYqqLEVzPPupgjiVM/j4Ij7gJOCuo
	 cSm/oXZoY/A8AcpzG3ucHTcolDn/E/parTzjtIp5eslxM7HQxHO0okrx+0w3AlmceGEzV
	 vSOCH/Rw4Fc45l/a5nOD/C+8aXyQeMjwjBU6u8QGLvn2V8E5LYKhz4G7VdSLBS5b4Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1sy6ZfR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR83KYtw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF2E606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1sy6ZfR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR83KYtw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKmE423125
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:10:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=; b=P1sy6ZfRjpApaMOE
	Uc7Tm+97Xr7aM/Uz3CXkvPhnPw2DwyJYfQJdTILT4OCidtmVvGy7AxgXtWSu5qHB
	xtMls4MZAnVmJO50s3MIRzMxIpKV8+eZNjaIKLvK7fTy3ovwdfi7iaCac34Oz1l8
	RPlO5SUT/5GyVI21Ny5z7DNcNwYocxpzOYiTsU8PxBSCND10Ev53yafB22FNakzE
	P+DkmJ5T3UzkPuXHtlzlFBpjGJhSM4HU1wr6ytipDDlQqeVN++ydcBf0RwMISJ/j
	y3bhIFbpcQfg5oFbeimc0GhuC0NAMuYEOcqh6hPW9GfFmoFDRoCT4SFfOs87u4Nc
	9te7eQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3c3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:10:08 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-861598e3f88so814385a34.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814608; cv=none;
        d=google.com; s=arc-20260327;
        b=hkCk1Q9iszsF1SC50kb6NtAhW69ohc7XKIBhqVn7bIlowxpdVLBPibGJMZY7pfqCJn
         QYR9Et9ntNboKFXtkJ4BAllKo8JVOgkf05t6nygYyCVNuOUrvaf5M/BT3HGtpOVTEuoe
         WZj7ROaEsjBDlfdubX+YSFvFb2xvZHA1r73PTDXOujkbxRcvHhB06A7bGKed0oYcgape
         hj17gjRAgWJ8ayloTz2D+DPhkSSIwz6IJfxOkhWUtRBzqaCyLf0LMuvnDroUkPDYFRC3
         sV5nPEFv+cMkm5CQHJ7tF3dDcN+E8RLyT/sH7ORG7IQ74YYr/2KYJdpzfZLGRnBaWzic
         chaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        fh=EwD7tVEkZDzlDZSAQAdhTs+7Xy5N6BhSzLl0GeuRsAM=;
        b=Wr2Gq1WnYHRiLU9uv618t9oxv0D83YKto1cAos4fNxb+E1oqlL2bxL6qaqMkbtqcW7
         zBDsYGNKcf9AI/7Lyc30PEg0DPtMid8kJp+hlB4f5x2WKHCqQWK4TWkHaKLgjfMUJHak
         7ujgmADscfGgDV0KzeYvKh4Lh/zEoH8sULQkdQHiCR3JxD0hH4fs5u8VfEkhEeIXNPtQ
         Okcqc3fY49rpPZFn6h1ElZJMGxhfw6jAfhexVrnPTPV1cDKOSrUMYJdziQ5h53Msmhmg
         L8todZC9MWtHG4A3+GVyH8WlRc16izzGwgYQL7J8gbH2ZItyAWVj9H+DOi7NNYK8nzyu
         1C8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796814608; x=1797419408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        b=XR83KYtwi93ZsWus4bNYPzp3iY40md/2SHh+xitured/z0aKKJP+lSLCQaoFyulWeU
         3u4Oh3QvSjT+Rv9F93ggX5V5C5kr3FUxVY6y6jAl9j6uNrz99OaV3h34+JUzbxlzXhPY
         FBAUSlAIOsfUcb57gAIKMvGiBZ8ZSzRuGdtqgOZ/NMWPWHLMg0BY6ITrtD2JKzOnVzBm
         bYJFBRld5/nHH3ikZ7j8qDNEr0x3DRDcX3qOrn9QeQI4Q8Ml8dAxkVg3imx3TPP7TkJC
         bnRLzwEmfsQxQMgZV8pUcj9xatCJnTQIiIwiG1Ob1Ls5t24ylh4L74zxNQrp2UpDwK7F
         8Anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814608; x=1797419408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        b=lDul3n8df46uGlp/IBHhjj9oBAt4N84Dvz65JLJpQ0UoWkB6PefQi8YhVd7Jp+79Hn
         YiSgFnCf04zXYE63qYXMcm6YSKm/9K2enJX+e5KXDkvS3tLm7k0UsgQ7mH1DjlAC2wLE
         dJRFdsh+g/GmRKcXyYVYME95wUsXLp9geoS1hx1PS2SjYqCi4qdiNj3xM6P3tOSjfWfB
         UDmSN+ZFmrd205Rkf/Xo+3IYOoJute0LwOOlU2fmlInLZhV/J17QcQw0lG1G4+xUlZOI
         HYXX+0R6k5OlmhSYm7BGLiGtIOduubFdQ2mk7u4am81bWRIdZYUPNoW+hdCyAzmXPW1u
         CtqA==
X-Forwarded-Encrypted: i=1; AL+hErGf5qErVM8jJkCEeWPAX4Nd4HnR7eBOby3MLzJieS1O/qfvOFFLbYR3znDaaNHEb+u5kolwDL6HR6xwfQSH@vger.kernel.org
X-Gm-Message-State: AB4q+uFbfS94PXgQASeVWkn7jeOmMReA/PG+efdlmFKCfUsJd2HzfnJ/
	AFrc4rv7yl4xbPUWFnMhgAjfv/TAQIip2bUN4Kxpgl+2fovZRDuMpS9FfJOkGH+gVPDpSiCm2Rm
	JJhApQ+jHuF6GUkh2+4UinIvqgtapY9SGOqVQWWLPumfyWeqFJ6M3SUm7BDXiYqbpzO1FC5FckV
	VhXplZmGEYHvP7DdcH6EG7QPMRDl4N356L/bQI4vHFPDo=
X-Gm-Gg: AZFdTZcQkCITlElq6zFVC7dd2VPt+wotnC2D7IWkGz7a95tsz54iKYJdyjCskgKCHXw
	sNpOg3JmxnA0dSeGTLy8z6iCdTeB/p5PjmbbA9syYyjxgaReiKsa0CVX4wm0VTAWpAyS0kx0QGC
	1w737CX4k4rSsFgemcWN0JSb130z4jkaXXoU1wwavjNTGICR8eLnFs8ww=
X-Received: by 2002:a05:6808:5094:b0:55b:f88d:919f with SMTP id 5614622812f47-57f93f01019mr1860332b6e.53.1796814607794;
        Wed, 09 Dec 2026 03:10:07 -0800 (PST)
X-Received: by 2002:a05:6808:5094:b0:55b:f88d:919f with SMTP id
 5614622812f47-57f93f01019mr1860288b6e.53.1796814607121; Wed, 09 Dec 2026
 03:10:07 -0800 (PST)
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
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com> <20261209-didactic-eager-coot-ae6f5f@quoll>
In-Reply-To: <20261209-didactic-eager-coot-ae6f5f@quoll>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:39:55 +0530
X-Gm-Features: Aa3M54rNjyBXkmcl_mnU9S50g7r2nJ7PFMsLe5BNp27h7prGw2M9ylB2uUMYxw4
Message-ID: <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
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
X-Proofpoint-GUID: mlCNXUm06jvXLa-S4jtdSXo3MT3IAEan
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXypH2VmslhsRm
 k93aKxA/HHsosd2M/+CZMRo5vulY8O+qkD590Kup+n7qHcTIJ4aHN/B+mSPQruhzgJZ0zPscFr7
 Z2hbGRF+01trs7FlT8uz/gfi3k2js7Stci+gm1izt8smeRcWKttxs+KR5dAGlBWhOlDTxFGatks
 ohU+YUs8pSlJUH4/pg4mVY1aO9IuPEZEQRmU3Hi5FAOffKdOfmoEV682AjuhTGUIcekzupGu1AB
 +veRyqm2gJIOYkMs9tpjwxEiAXaTjBxTaLNWCjEQ55/yaTY3UgFy/6FQrh9RBHrDgFSoKCffFH8
 vhliq2ae47q3jmfUcPDu8+b/em4tSPgjTXBXs2hGGChN62bdJ7HrL8M9O2a4inLfBbzB2u6xk4T
 RqTZ94TByLEJt6bz38FYFFjWZQeEaMjOdvYIKEGQ1xnlocY4cgKSuv/R6pjKPCePDQNvfICGD2t
 CubLsdz77FQMRvSQ2QA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b193710 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=pUzeMeRbgrvGF5D9xiMA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: mlCNXUm06jvXLa-S4jtdSXo3MT3IAEan
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX5tNM8u8LDCyL
 Gv/lUZjjc6ZbUHog+UpmROIBkSK/2F3RJRpK6bHzPJ5K0QA8NF0TGq0p6d/MBP0noVngc9CQqxZ
 ZnY5KBkmtixz7IwmheF7S/9P5TbD/O0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041

On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 07:15:55PM +0530, Mrinmay Sarkar wrote:
> > Document the PCIe root complex on the Qualcomm Nord SoC when the
> > controller is managed by firmware and accessed through an ECAM region.
> >
> > Nord's firmware-managed PCIe controller is compatible with the SA8255P
> > controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
> > fallback compatible and reuse the existing binding.
> >
> > Nord exposes an I/O window in addition to the non-prefetchable and
> > prefetchable memory windows, so allow up to three "ranges" entries.
> > The controller also provides a "global" interrupt, so allow it as an
> > optional ninth interrupt after the MSI interrupts.
> >
> > Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++=
++++----
> >  1 file changed, 11 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b8638..349099e300da 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -16,7 +16,12 @@ description:
> >
> >  properties:
> >    compatible:
> > -    const: qcom,pcie-sa8255p
> > +    oneOf:
> > +      - const: qcom,pcie-sa8255p
> > +      - items:
> > +          - enum:
> > +              - qcom,nord-pcie-fw
> > +          - const: qcom,pcie-sa8255p
>
> So how is PCIe called on Nord withut firmware managed?
>
> Best regards,
> Krzysztof

Thanks Krzysztof for the review.

Nord has separate non firmware-managed and firmware-managed PCIe
implementations. The non firmware-managed controller is identified
by qcom,nord-pcie, whereas the firmware-managed controller is
identified by qcom,nord-pcie-fw.

-Mrinmay
>
