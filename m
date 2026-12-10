Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796886463;
	b=ixzcpRAE1zMy8Vo2lsg2Hwb+dHvUBw8AlMgK8aQ0AvhNsatw8us5U7J+ylPL5vlQTinW
	 3dF/syJB8L0ivm+XOvSMshhNEa7j++bCxSlMj+T1V1m3RxBonpYu9PirV6Jke4MfEEsdb
	 lkCDNr889hpLfMlwFhQYamdD+ogv8IHIA/Z/I2+jqUmeecDhVMNXYgb9667CB9C9ZI/lK
	 irteup7HjcZH5PR6rS3rmZh3z+C3fCicnwzKHGV6xxxUsY5BdmZREMMRC5xnE7J5xnma6
	 +mt+55uBuPEyT1NqT6Hjv4WXWEjqX3Tjw95he+cWJhUxpC6MDDbJp8QzL3SATxWJDmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
	b=DwFN3FFeRUJYETAZ1RkKGsgHhtgfoepKNrm+jM9Im+hVdxlGfMXK/JIoshpbk9v6Zbiq
	 zr0l2Pe5/nY2ySyDRcrr07kFaYYBOzISVD5AdmRyG0xnx3rGJOYgJXYCMauJ9NMuLpnGy
	 S6JHcWXM9YUVM3YGrwWiE29j7d/d1ibPZKrxvMHyTGlKyJOLmcCnUBg7+0urCJNuhul/q
	 SKdr4egnwvLGbqq3F7S8LEYOgSGQSEZaHbTiIBG/zQvGLzTYY4K1ZPxvamkhqnTRK+dEv
	 SVd4B4ru+LC96WqS24dIjVUXffUUs0uHRaXDpJ84brpNFXM3Pa0EQDnErdax+KHQJ1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bypXSflU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2eUKMIV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5236F606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5236F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bypXSflU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2eUKMIV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA69BAb4013286
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=; b=bypXSflUcPzG8674
	/sWCc9+FwJv/rJcd6e9ibeAYyDq5VwssmdBNV/IFfJ1+3nhYOFPfieWxyAocqzJD
	OC4crfyGREiDchLyj6+xLXh8RAqv3ZQZb8uYXVih+csr9IDijc24Q1Duy316S+Y7
	oyqzV4S+dT5QcD6Y+8tMOuyQjYSn/EAjjTMgwiOCAbB5cT0LKwE43P9YOnsmBYPc
	Lbz8A/H4tjHoXGYN8t0wsvBIPVuR2pgZRckRjhT9cSt/JotfFeCoAwTXzriKFKfk
	lyWSCsESYlRdK54wgEdXxUEmg3tAmxLDIfpTXt8dMBjSLbOQILaHqjrtQ/BhEj1Y
	3S4DoA==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje86n6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:07:42 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c5315b3so2977443a34.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 23:07:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796886462; cv=none;
        d=google.com; s=arc-20260327;
        b=U0JLeOcSitPAFsAde6RWgTzkEr9dq9nLjNiYALeeY0OvfZfeN07BO+IRjsmIlXDdRw
         lVqJVhL5hhEoVTL1vks5IqBffETfSGYTYJ8gBK5dtixvZR0oN/kNMgYYh4qrc7gnbBjI
         YjvUVGxsMGNZtDxPw+Bzy47bgk8fI1mJpEfN7gp2GyfYw62q3qVVw6Smc/fw3tBtWqQF
         fNBR6zLvvdVzhvJ6CFocBhkEyVmd7TfXw1IKhyP8prwheDnuSicTWMxPeDrRAq++g8hs
         U1A+9vwbx/xemsgc2y3Xc00NkFlqCFFqWWHBX2Mrat1IRRxqkb0/ilWO5/HaGWm18R0H
         VZfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        fh=7OkhkF5oiQTdDH6srQm4qCva/PWiiIo9YUlOOPQ7Olo=;
        b=nUEHsxnLxrZ/N0gGDxXjqxsfcmErWiuCw9OeQU9XK5r4y9rHRbPLaLW9rnpRcXnvPa
         MXspqw/A2AOt6G50DedEPWTEDWrCF44HMtPztBVProxox1ySGB+IeTP4yjjb7lFfwvcw
         vLvejR/HZppxtuNGAM/zPS2AhT+7rwzu7C9qlaBAAs8EZgPpLTJF2x4QZJfXfv/v3LwG
         QIvWZLGyImGZv9jZjrmyX3CFxhNAl1Sxmaby03+MH+CmugiZsyaI4csAEOeP+WVcCMWs
         67E6WTJgfBjLM929K3+PXG4OX7xi6c7ogR2LTCRV3zegxyKO4DMUAMzPkd/1yy/aEW+7
         1/ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796886462; x=1797491262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        b=E2eUKMIVZU/3JjqVDY69Kyx7+1Nw3xxhSmZ+hyB4k6pDzI6uIq12b5wadGkiyEDrjr
         g3Z4ZUlhlF4jXrUytVdkPw/xcmJ9ekSk+lXZ7KvLshiQVDAOiISvOvipcsO/KgzlCurg
         L39iLZaZKCO6/LpHiOGZk6o1J3/EYpWyKMCy3nJMPGld8Cprm6jOntzVq582ReamjS7P
         vRJ5jMkb0NtpAUlaUW57kjttZEu82HsJzO8P031l3GS2CvqOXEn99I1bhOFSk3KzA+Kt
         GLE3ORGiCxuEz8EEtF31hoPfQXfUjPzYCKRBzp9Td3/RmZ12GStCA87aJu0a/BeDZVdl
         5OjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886462; x=1797491262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        b=OQruPENLGPVJsa8g1LUxkfQ7XjoVq3QEzZkiv8eIrViNcjzXsOAhascWdCkFQMGRe8
         rgvKonAm0AL6N3JBJD8/pYFWIDh9c1joqQHsUvwH/ymoilqYHNHRF71BeDMnIWtc/68I
         QyEBnyP2YouGwOSZsLVcwrPGLETD9ErN6IZ72UdukwJcHIPPFAuGER10H8gnuqIawvjo
         /ZfKa1pptBMfjAkhKB5RbTt4MhA116AzZ7xxiAJ0JKhin/g00cfREvpGo3YZbJSBZ74j
         nZXoMMmVmHs46KL+xlG/XTnw169sqtNV46NcLmgdoAidiBylHuAw4lVLspRqAeA6kx6p
         CoqA==
X-Forwarded-Encrypted: i=1; AL+hErHWW5aC4umvmxjJ1dv7IXLw+P03ixMc66QaveS8GdexoHSGJUof0LWg2j8cYq21yySwn+xQsFaQHzt7bmXP@vger.kernel.org
X-Gm-Message-State: AB4q+uE8bLG+0Cyi0oeYXgUs45XfpsY88z/hbrAZ246E6vBuHhWL6wG1
	ilOKzW5rAZvguw0/ajPlTerU2i9CRijoUnv5XSpFAz8lzcQdmMp5XQBPTVH9EHSmCFY+guXzO03
	D9xUIJVdN0LKP4MKLCHvVPl2kbWNOVtVhezK9yuYa74slHC7GKYvh3d9CAKm3WFv/fSVKpRDPIB
	c85Iqvniv/3WbyPn765huvZOD4OVaygMekWCLob+6cxtE=
X-Gm-Gg: AZFdTZfud5pG2Ka6jmsyYZl0VP9NNtNA1F0e0p/W93iyuj1y1kbzE+JLwLa2gRN9Psj
	/EHbAdOE8hXq5wYEI5ftvsUFazewu9XyG6ZQ5KauZTY2nR9HTXhlAKBR6I1V29ECayfGJUHfQFY
	jQatUC7zR/E7pyD09D+1J8EtgblsIme8S+aXSE9MUbH+qnN9XrUfgXaAUKPg==
X-Received: by 2002:a05:6808:e85:b0:57f:870e:fb06 with SMTP id 5614622812f47-57f93eeb326mr4282731b6e.68.1796886461655;
        Wed, 09 Dec 2026 23:07:41 -0800 (PST)
X-Received: by 2002:a05:6808:e85:b0:57f:870e:fb06 with SMTP id
 5614622812f47-57f93eeb326mr4282708b6e.68.1796886461102; Wed, 09 Dec 2026
 23:07:41 -0800 (PST)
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
 <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org> <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
 <caa2b47f-3425-4f34-85a8-b6ed436ddede@kernel.org>
In-Reply-To: <caa2b47f-3425-4f34-85a8-b6ed436ddede@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:37:29 +0530
X-Gm-Features: Aa3M54rN_tvd9ffss1s0gClyyTJCsbsTX31ZIku9ItEPbm3tAznPXg73x-romEs
Message-ID: <CAMyL0qNErN=gX3O3r6zsz-v56ZKyLnVAkhTCZBcpw=X0eeyugQ@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a4fbe cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=MAacyYRLYmf30GDTfg4A:9
 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-ORIG-GUID: O9SvMv5NwMiB0pUVC8ZDaj_mhDZGlS_L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX2ljo5h1WiXi+
 CShGBfkpXrOJBxt0o2+HuF/DAzwu8SRT93BI8NMo3HhZLTcBni+ajZ1flwmhCLzoGOJH6lBVZ1L
 pAbNZDtFTmYENy23mTHRgFv31W91K2d6h6VwMZJfRXgcp4cdqvVYsBCMr+llzILYOQ5+NQvPWhK
 MnX5POff3jtNxutJvT+cz/SZ1CvTYxKf+5HFmVTwGtUadd/6NbSYuaFYZ/9d8MspRVjgJP2mVCp
 Ef4ykRBjfCCisIphUKYv7JozV5+CqK9g/3WOuVGorERwbHgyQe3GWv7tXeQEH+wetb7qD998byv
 zWT0StN3HkqywywJPDABoNZpwJlNdQ5w8mVpdqpKaDqnVXOYAG5OGpRbWaCGPqLMyJ/6SYXLNuN
 cXKh/ZxC36TsKcKsYbuvhl5rT4MxnEbv7iWZUR+djSUG6+APrJzmLuaogYt6cCNqU4rJMdFc1ge
 ciKbNzb65Tl5F7d0+1Q==
X-Proofpoint-GUID: O9SvMv5NwMiB0pUVC8ZDaj_mhDZGlS_L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX3w//vTHx73no
 nUZi/OI8dAuZfcs6MjLHUjWZ7qWuUlNY7gQzOAXyWszLVdwy79ZxaGN7sAhQFO+FOVs4jUcLkb3
 Dl1xA5sF+QEH/AL2dW1c1MYNwhjfjuA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028

On Thu, Dec 10, 2026 at 12:03=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 10/12/2026 06:41, Mrinmay Sarkar wrote:
> > On Wed, Dec 9, 2026 at 7:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel=
.org> wrote:
> >>
> >> On 09/12/2026 12:09, Mrinmay Sarkar wrote:
> >>> On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kern=
el.org> wrote:
> >>>>> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255=
p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> index 1f2d098b8638..349099e300da 100644
> >>>>> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> @@ -16,7 +16,12 @@ description:
> >>>>>
> >>>>>  properties:
> >>>>>    compatible:
> >>>>> -    const: qcom,pcie-sa8255p
> >>>>> +    oneOf:
> >>>>> +      - const: qcom,pcie-sa8255p
> >>>>> +      - items:
> >>>>> +          - enum:
> >>>>> +              - qcom,nord-pcie-fw
> >>>>> +          - const: qcom,pcie-sa8255p
> >>>>
> >>>> So how is PCIe called on Nord withut firmware managed?
> >>>>
> >>>> Best regards,
> >>>> Krzysztof
> >>>
> >>> Thanks Krzysztof for the review.
> >>>
> >>> Nord has separate non firmware-managed and firmware-managed PCIe
> >>> implementations. The non firmware-managed controller is identified
> >>> by qcom,nord-pcie, whereas the firmware-managed controller is
> >>> identified by qcom,nord-pcie-fw.
> >>
> >> Hm, are you sure you did not invent a new naming now?
> >>
> >> Best regards,
> >> Krzysztof
> >
> > Thanks Krzysztof.
> > qcom,nord-pcie is the existing compatible for the non firmware-managed
> > PCIe controller.
> > This patch introduces qcom,nord-pcie-fw for the firmware-managed implem=
entation.
>
> You are not solving any comments by repeating what you already said.
>
> Best regards,
> Krzysztof

The intention of adding qcom,nord-pcie-fw is to distinguish the
firmware-managed Nord PCIe implementation from the existing
qcom,nord-pcie implementation. Although it is compatible with
the SA8255P PCIe controller, it represents a distinct variant
and therefore has its own compatible string, with qcom,pcie-sa8255p
retained as the fallback compatible.

Please let me know if this addresses your concern, or if I have
misunderstood your comment.

Thanks,
Mrinmay
