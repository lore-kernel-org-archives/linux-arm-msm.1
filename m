Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504982;
	b=Kr4OeowKYft7hZNNfFENSK5zrpo+89S6B4R+HVZFArI/ThLOq1JBFttht/Tf8MZkYXfF
	 muCgyLZpCgb4XvQLDmbK6h7+BbDjjzGquu9n6RrcPxA/lTYChQxi4ZETngKLEKKGtRimd
	 1YyK+XkRFu5F4XmdHKrATR3VqMg6+iaX6ltLzzaBvOdQ3WRLDvew+0Iv0Z/nOy4tJ2raL
	 b9L1gPivnVgZ0dcu4BUDjwgbKswLE4m+G/3uX/Fhn10gYJXRGEAmNSXUZ2VsuS8Ir4On4
	 xczWVrZRSxMwicsyJiWzk5kbAMLlighyPMjnSVmpo192KwMgH+BrYjbcTF+TwHMNo/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
	b=X36GRubdZcwSbfe4jZC1mc3rtYEWO9vzFTOJv3ighwPT++WqQPI7DpqBlat5KyP7G+RG
	 05TkTBIN5CDzaC+cTetp2pjriKRYnUzT/t4ZKq5BVlRQ+ApXc+d95N+Qg74T4iI6J55QU
	 PDJuL1Q4doBgJLIzsQ+Z6SDKTe+A48YOtvbThwoliWN5TIu70+BkuJ4YXt6THSEOhEaed
	 eFiwCnVew4ENu/xcyCS6RlkSJe6H37leqqqEoxycWLMKlZ5qB7ZMfBZayhUFCkjXApEtN
	 Ks+KtgmhHqoNdZC9zCnj/TQLd93mcIs1gX+FEd8BSozzY+DRv3OJlGoIo+nPyuMxU8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f2PEScOY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpAn2gy2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93110606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93110606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f2PEScOY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpAn2gy2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoNJh1239989
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=; b=f2PEScOYJ4cekoeq
	iNPXiPY9EWSyzZ6QDf63apA/4DSlDCZfZxf7FS7QDb7VhYhX46exPrxsalRE6ewm
	ViIj0IZACsN8DrD9VF9gr4mOpQVyYAFm5RyrWx4VvN/ct6F1Y/xwES3KqzZUaDC8
	3bXgbfJLcTMjHWQAffqSXVcY3Tz4JSaF5KrnI8mnYWOHY8zCbST8Stl/HcnkS1sm
	2XFDIcz3E/7pN3Z+jYqeIGyrtjB2+nTHx57N6bRKJS9t1BFtr+ct+s1i36l7vNS0
	REQTsO8Q/7Rnc/qP2o+nGO5/tfQRXW1JNnhhpPaV1TjLM1YJtBzLaiwy2gS9iArb
	WAHimQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegcku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:56:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so107758385a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504980; x=1798109780; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
        b=FpAn2gy2CSPmFIirQUH/MACQu6G9SjqO2ns+D2yKGoBi8OKjdxkL6UQs46+UyPs/r8
         Kl4c/fyXMJs6Cn8ZrYxUwq7pyaeAuuc7Fb2UYI/adCT66G+UJG1jI+0ZtcVUuTDokL2C
         FHjPhJzBR35JznYfKAuAu8Wnc7Vp0pBDoZqcc8YBgLy3ePqfqoBRzGfr/Or65ry2aVO7
         hT+naNDicZIMKSy5RrsZfQzmZ25wzcnpG5lMPFF/k7WhNgMFeDZ2xNPp6fjpxvS2K41U
         QhWSkah5ohzoylSgi4DbbleeHRpp3PnKSeJio4Lv+Dj6bJzwRjH+D5flvpzQIJvFRdk2
         gDOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504980; x=1798109780;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
        b=tScgpDjlinPgthEIHnkEsYIWnAT9JFWq/suupKHulyhcNPqgGDvLca89A9vYAgNsyw
         pY+rB/C0db6r1YaJYE7T2lxATWUU1FlovFNRF2SJ2TeJRDkmjx2Sp7tHo2IDA3fEKwZ9
         fOflP7TAqH/a9UNJKoTNq0Pv9At23X0hnUGwpsXiIMuDhqj2uWO/Udn7eMGjuDaTFTf4
         pGrI8opB35yMIA6nIxNolJz3D7woOY8ubAPHk7knx4tGjhbjXx/uHQeA1ITm2/p6C0Gw
         gP3QPfnrXGHXS5WeuPCOvx3cOg6fqmKRYzwDLe5rN7YdU8PYi7ApAq8yf+oSiHEuK08f
         gbPQ==
X-Forwarded-Encrypted: i=1; AL+hErGk/5DHknq3qE5TIw/FQrDNp1HsUOWcGof6RZRcl/+Z1lzC6rVh6L8pAdOmabtCSyWlEUFYv5iHAI4Uu8Xz@vger.kernel.org
X-Gm-Message-State: AB4q+uHT1VCUCtxeSCDu53k+CMdrrq6cEoIo0LLoI3/ovymqVhQTEft9
	xnF8haQn6wXC5lVaY4CG59WTqAozWlYcyMR0oLjfumdr0Y1fTSedUZzqQU0IqD8cgJ7DLLvrUuA
	VPaVO9bM9Z+qK6LwuKZGGu573LFFi0Py7r8griVaq/V5AoQpWr+D3S91440hBVVTtVmhz
X-Gm-Gg: AZFdTZc4qoTLvEdJMESRfYEPDhm+6vG1WZELKcE5uCw2vYpgnrUpA8tQ6z6GWQSPafy
	gKwlv8KYPK5gUc1CtUiH5vg6uPivhmsG6Ves4SiB0hiK9QuDFg7T82tqQp3yj5iTFU3FvDcGihN
	fxPjTUSAVmXVIN9LL/VqfczaajzhIAjmxiRI9Q4PSkZN2uLUq2KgwYDJPV8EO4gSnpWqkCgv7Kn
	VzukL6Fx6PNedj3710NKoshGC0DE8DxjUHXYcFOzun5s1uoX27j5i1TOntw41tW/n7QUn/K9Cjh
	3I41G2ABPfk8u1OuFkvQaWCQ/A0wfEOEou3s3/+6R2HSlHC+rvPNCpSgTCE9NxbM0opPqzmGHoc
	KkBlXB1PgdNCgSMVj8Mi7ylZAve5I/qeQuGxf5TI3FkMeuW12qtJUGaWZN831Bj7qjIsfYaZ4u+
	PmEFog0qZlhzLYaYoQRYg9jXvbz+x9unsYm36Su6YYLzlAHvzkEhv/xCOpRmA0Tg2LgPeKrS7n
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr217290685a.31.1797504979594;
        Thu, 17 Dec 2026 02:56:19 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr217286185a.31.1797504978799;
        Thu, 17 Dec 2026 02:56:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027211bsm1723094e87.7.2026.12.17.02.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:17 -0800 (PST)
Date: Thu, 17 Dec 2026 12:56:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
Message-ID: <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXwWU7cXWK8RN9
 gtFOTmOJ55MEwLVlgpJmePOM1J+ZSrZkRgknHWedOwOozVlPgwimxf/VYEAema9rmbdkS9mAlrd
 rC5xSKaXOcM9sVLmGnXutopHymeyg2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX3hLrKd+6ZIZX
 zpEbqJMgnr6uWvD+bfAuYxWZ8YSrdzI6fpgyRWlaM3aO01LLDqB+5Y/e+DhVN2nyc89sKrDmm6R
 lifOaG3Q8gDiI+Se4LyEdvEjnz7T7iF00hwU9HjMS7gMaWg1Gn469LJ4GY2otuhAFjq2I/UEAJ6
 aGlin0ZrGnr0EEh7++nNQhq7obT4K0iaXa3ngpdrs2D0riq2g0/AXT2vZfoQP4REysc4FqTGLRA
 QgVdrNjDHQEIFJUaTnnrMK1+qnDFDhVyiEUZwgPOTu/5QnBI1SGSoOGfnDyLFEU/pz14j6qsqXx
 Mp7Clf4UcnOwEJl6FDqmAtr7HRsujUlE4fEHRSFCVekhyw0we+lbvm+BOjAImh6wV8tfs9LDbKZ
 TbDNUCio1B1HPyzJHRgLuqayvuZGDis7n93TFY0keaN4FSw95r7Q7gz4QrTju86F6IU+x87I+zF
 OA0KBq/D3EVS5k4i/rw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bfd4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=gFoAmCiibiKDjgLcfaUA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: sFbs2_JtnWK-W0EGJQ9eoEkbJ4AqWMLr
X-Proofpoint-ORIG-GUID: sFbs2_JtnWK-W0EGJQ9eoEkbJ4AqWMLr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
> On 12/10/26 3:40 PM, Xilin Wu wrote:
> > On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
> >> On 11/27/26 9:31 AM, Xilin Wu wrote:
> >>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
> >>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
> >>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
> >>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
> >>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
> >>>>> non-secure SMMU global fault during video decode.
> >>>>>
> >>>>> This was observed while decoding H.264, where the faulting address fell
> >>>>> inside a DPB buffer mapped for the Iris device.
> >>>>>
> >>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
> >>>>> the SMMU.
> >>>>>
> >>>>> Note that the issue was observed using Gen2 HFI firmware.
> >>>>>
> >>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
> >>>>> ---
> >>>>
> >>>> Any chance you're running into this?
> >>>>
> >>>> https://lore.kernel.org/linux-arm-msm/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com/
> >>>>
> >>>> Konrad
> >>>
> >>> Sorry for the late reply. But I don't think so. That series is about context faults on the non-pixel stream when an IOVA lands below 0x25800000. What I see is an unidentified stream fault for SID 0x2a07, at an IOVA well above that boundary. This is from the TZ log, captured with a minidump:
> >>>
> >>>    SMMU:>> 0x15000000 NonSec Global Fault: NSGFSR=0x80000002, NSGFAR0=0xcfc03000, NSGFSYNR0=0x2, NSGFSYNR1=0x2a072a07, NSCR0=0x280406
> >>>    Fatal Error type: TZBSP_ERR_FATAL_SMMU_FAULT
> >>>
> >>> 0x2a07 is the VPU's non-secure pixel stream, the counterpart of 0x1947 on SM8550. The Gen1 firmware sends all non-secure traffic through 0x2a00, but the Gen2 firmware puts pixel traffic on 0x2a07. No SMR covers that stream today, so TZ resets the SoC.

This should be a part of the commit message.

> >>
> >> 0x2a00 is the video non-protected stream
> >> 0x2a07 is the video non-protected pixel stream
> >>
> >> I believe the subnodes patch will solve your issue too (and also
> >> guard against the iova limitations)
> >>
> > 
> > You are right. I tried it on top of v7: with 0x2a00 in a non-pixel subnode (with the iommu-ranges restriction) and 0x2a07 in a pixel subnode, the Gen2 firmware decodes fine on Dragon Q8B and the SoC no longer resets.
> > 
> > One question before I send it: SC8280XP still has the "qcom,sm8250-venus" fallback, and Venus binds it when Iris is not enabled. Venus does not handle the subnodes, so it would lose its IOMMU. Is it OK to convert SC8280XP now (and drop the flat-list v2), or should it wait until it is moved off Venus, as the v7 cover letter suggests for VPU2x?

Venus can't work with HFI Gen2, so I guess, it doesn't apply here.
However... You can't just bump the iommus or add a subnode, it should
come together with the DT schema change and explanation why it's okay to
perform those changes.

> I think we should do something like
> 
> 0016f9cbcf87 ("media: venus: skip QCM2290 if Iris driver is enabled")

It's already there.

> And given Dmitry's semi-recent advancements in gen1 firmware feature
> parity, I think we may just drop venus support for newer-than-sdm845
> in a cycle or two.

I have this patch ready, but I was a bit reluctant to post it. Maybe I
should, listing the recent iris fixup series as a dependency.

> Perhaps someone with enough tokens would be interested to move that
> needle even further back one day (+David?)

I have SC7180 working with Iris (patches pending, sorry, I'll try to get
them posted soon). SDM845 uses the same IP core, but in a different
configuration: it's a dual-core arch. I'd like to get Glymur landed
first (it's also a dual-core system and it neatly reworks Iris core
parts).

-- 
With best wishes
Dmitry
