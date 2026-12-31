Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721961;
	b=Z65PGgtts5pMNgjoLcxin68xbK12Q4xZQCNVHu2OWkulQIK4hdko04Es5egp/OqMeLAB
	 t4P5osZhX31FLrhu4w9aSlFTmyrH/xkxisTOr99QsI+xSiNipVKdm/rNxdl4Seu/wgs6y
	 wJhh4TqTQ/wqbf/UYxYW4gSW5sD95dPhbKi08Wki5YmF2OfCMG8hV8x491iAvXDKn+Fp1
	 OjLSEBboK4ZAyIcUDDUBZcMkMCdB5+kNK3kfdZndt2SPDTMW6NUcyrqzRpFdn0bvVXO+N
	 cCa1xQtp/43GF8dxsmanjBX6Vi3lK2oX5WbBRKlUwzI85eEgsvt8loXFg1BNzUmqG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
	b=qJ9ctUkOf7P16N7ObckxUVpTSlGdLfMccBqAkyBdbPox2t8lAfy68d5jyEq+i+hxrCu+
	 bWo8IXFHd5uKHQtCjKcVZyKrmwd4X4lwGxsF94h2kvSDShYGZCtITXI1677StrAwZGwA3
	 kHWbM0igrDymt5IIaJDJezbxgDQ6//ersEYYGRIY6+E8ziL1s7SR4wR9OgdRQmaln7kFr
	 Vk+SJlL6Em+XBCBDiOezp3OC25uapln03HnmiA0YJeB9gKORn3izwbGN5KzWfLYwJ1WoP
	 Cy1XkaNcC1J/8FQHzq/W7fN/92RJePKKK5+zLZbVwvaYisV5cQq2Ki4VpviT+8Qmxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0c+sTYU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6C7606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6C7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0c+sTYU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgVNP3711075
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:59:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=; b=dbmhjefzxSrsOZO8
	C5wBRmhtnw/fYA8uQ4KJ+fie0gTi4XcqdDW5Jm8gi2K9rTy8CVOcv2dbslbjdqpQ
	2W+O4unXai/1ViLFGLjfDzsToucEVW/oUAWHIguO86RrI0Kf/X4SJNssPNLibWfo
	KxECs1BnNweeTlgho4rWUD6Y9cGI2Ksw+EAzIrCCAmBx2MFl2unAfDxCz2ysQOLc
	bjqiv4tqLAZID8X6gqVVbWA1N/KI6z4a75JS/6k2AdWDL/Ig3WRI1e9nQlqOW547
	eYPtq8hvZSEc5R/pm4io6q358nuAp0wV7AUWM/96bgcCo8hmqNRNIBD9yAoNqz/r
	EeXrdA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp9785cg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:59:19 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f400b34631so114567775ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798721958; x=1799326758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=I0c+sTYUO29ZgAVYTvZsl3xY06C4ph1/FXzckJwcbLr6LWD+CtMq2zme97nyX19slm
         byWNuxtbSNMLtJNA3vcgiBgAhH9GTzHYyovFStEUJQjrPrv6OABP7bHWFHtofiCUm0D4
         PzkupdrLdlKV3NJdCm8D9CY5i/Ikd/0M8RflCL2d/uHHBBqMn21VFhHGgk31v8cAcPGH
         F1UpoQFgNHoRAuFde3bQ2nNntE4OSAuKNFrknpcnJnv6lhyEsLJXZ1k2IYkPGZN6XWin
         wYII4d5ZrpOyAmB7O4mZwM64jkp4LSEFo/OSES2Vw96ukhJKq/v4X146Vc0EcnjkPjvx
         athQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721958; x=1799326758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=lY5UrnKPv+Vg4bwuF1dkGG8pg7M9H1033Lu0VlpfPaRczUixt9dSFjB0gENexAOz5O
         fb08YDZOqJ6QvvwmO/vRXjwkgpMSZ8G0sQHt9aIMcN/SSwOYJaHiQ/TpdlvwwWT03tI5
         dqgdSAVjlD4/HHctelHaU0zoigXMtn95+UCw7FoGY8R7Fl9U+p2+xf4CLZIkLUmdCS4s
         4VppNhzWSHeYjEA9hOKnxX6rqGLLghCpJC5drGF/irqBXy5wS3O9pJUSWR7uY5RuqolI
         Dy3vOSlQzRz2xgPmDgQmWYeTny4+PPRbcvmqRsw/8sxdO63gHXgmn7R8guAfI1wXuW8m
         un+A==
X-Forwarded-Encrypted: i=1; AL+hErH8trxYFw/P+ikjnME2Sq0At6FUjeMENzDlv/QGJiH52jS1/Jq24VeyRJg3+njvjGmp7A3cyTAVwf+/PJaf@vger.kernel.org
X-Gm-Message-State: AB4q+uFWt/UphrIdO/qhsVDTW3ggb4N1yu2YnDtHrR/mJvkhTkLeSDFU
	d8pv7jTDMR8KBkNMbVcqPkl3Od3LJ54TjRAc7oNsMMT9RBtxGKiHbNULtT0JVISekNZ9fc4qTtM
	We1wVlvsWXxp+ihrhbpMx7/JyjU4JIFiwnw0DBJ6vTLmXLVyOY5mYMN11TxdJ6c9BoDC3
X-Gm-Gg: AZFdTZcx4vO48FLkQ0Rkt09OIzJ+nTGNr25mDy6WnUC9CMQDe9hDGd3uQL4oLecygJy
	OjEQHhvuPUfT9pmbkq+GNVRmMx7ciQKmUcPglK3mZ7VFF6GwnhSFmlUyM8Z8MsyanpW1sInB9It
	zWOJBgKZXMVmjvTbqjzb4Jt3cXHozUx+g3q4yh8zeBMq8hvlaZ5b/jX3X9VW3H9exJmSR8Nb/vF
	AEAzl2DSsRK0luKSXHhOil/jSLVJr4FXWGnll6l5XJq3IKu6h+va77C2RR6P8JmVfghJ3MMJOpy
	ICkVTmpn/NhmAq5OGxOwoUxribQ3g8nF7pIXSwyn8S2niNbENAUnCZIuLGrn6U/XX7yRc3XuCZR
	k+qFezg2KhqsGehO8Ixx3YH1/YkZT1sWCGQepVkMUy21q6N8PcmIpYiqSbaDF5LITGKKY6gI+Ui
	wKvqA5yS33PgmwJrvLvH4+2OH3J+jiOIuAUuU45HDLcOVwy24p0qmS5TwD66A1CmNOX0FvQw==
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273563975ad.50.1798721958286;
        Thu, 31 Dec 2026 04:59:18 -0800 (PST)
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273563675ad.50.1798721957837;
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm248230795ad.30.2026.12.31.04.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Message-ID: <5a107457-3df3-4e00-9810-fa4908728516@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:29:11 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
 <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfX2NgNBkmJrxZI
 pUeLpSe1pPWPqukKpwGCmvRUt6d7yA5H+/X/8FfCskhHg5I6jfhMZBeQFWf/6sVU7MpWv47M0FS
 FHC+kyOx6c3+0Fcu0cOspwsJpRErmwg=
X-Proofpoint-GUID: kE0R-uWghtIbz7u9BLzIs0gJdmuGC2q_
X-Authority-Analysis: v=2.4 cv=ZZ6IpcVA c=1 sm=1 tr=0 ts=6b3651a7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=kabKJ9o28pRDmjrq__YA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: kE0R-uWghtIbz7u9BLzIs0gJdmuGC2q_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfX45e534r6Qfry
 P3gQzWemDY02d9KSS3cge8ai8SXrXao32+hz46PZaVf1F9BUpTTu6tRb60FUKt/AF1diMroFDfY
 2NpzIlCBsIhRQ9EVFLQ2/SknN/ENe77ZD7INruXyLHvhEpXdyP5AAbqh2mXSPLnT0eDfXdBgkv2
 Q0pi8ysok2VHu1jNHLn+5jfRup4f6Z8FzTu5JgNFzqRwCMmKiFwN19UgwkGb40zyDGJWlCM/mn2
 NcP0bEeRCbDeVKn9vzmUyAsTg2vqGLqD3jzN9WVcmeNRNDZgQhfHMkE2dgiugJjcEak8aI77O5q
 gDI95wdkSkS7/M/FuAy/bHScCtEc/HEj994dPEcFDsdKczqJjdA9kONxnZ81T1K6AcpH8Owl04X
 mFnda6/rJihyVbaIGQX+OP6cwfK2ybdDdLkH8rYwYRt9t6c9xYiaWtiEzRemSvkY+JfnpglRoOs
 Xd6kK94KTONhdukLYNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 suspectscore=0
 malwarescore=0 spamscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310051



On 12/31/2026 4:00 PM, Krzysztof Kozlowski wrote:
> git grep lemans gives me no bindings, just a few filenames. Are you sure
> that is how this platform is spelled? Although in cover letter I see
> "Lemans", so even that part is not right :/

Yes, lowercase "lemans" is correct. it matches every existing
merged commit touching this platform. The cover letter capitalizing
"Lemans" was a mistake on my part, not a different spelling.

> Where is any user of these?

These IPCC client IDs identify the RTSS communication endpoints
used for mailbox IPC between HLOS and RTSS on lemans and monaco.

The RTSS mailbox IPC framework is already implemented and publicly
documented in the Qualcomm Dragonwing documentation:

https://dragonwingdocs.qualcomm.com/System/FreeRTOS/Mailbox-driver-overview

The documentation describes the RTSS mailbox architecture, including
the use of IPCC for asynchronous event notifications between HLOS
and RTSS.

We are upstreaming this support incrementally, starting with the
underlying hardware descriptions and IPCC interface definitions. The
corresponding RTSS mailbox consumer nodes and kernel driver will
follow in a separate series.

While these client IDs do not yet have an in-tree consumer,
they are used by the existing RTSS mailbox implementation.
Including them in this series establishes the IPCC interface
definitions independently of the consumer.

Would it be acceptable to retain these definitions in the
current series as part of the initial RTSS related 
hardware description?

Thank you for the review.

Best regards,
Ram


