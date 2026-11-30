Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032265;
	b=ENE0VJnuC+VoL3DuWA5StsRuvs47nxdKzgIyUT0K3mGCN/2zEVafcobbqEzBNsEjrzgS
	 IPe8ci41M2wYPk+k9QUgW0LctRzw4uQX0v0a+/I0RVd/C4e0X60dbdpD6+QvZ8mHC6Ebe
	 7b8bbNnzLKyib3Y/CWCkU1ZnNkySv084MRwiY0y1Rvy42Nh5qtMq3MR0Y3uAdSxekmwcP
	 V/ngHvc/tjovNbAZYEugbihngk3ewbyeijh3YmxiPohY9DWE3AanldcBSxSUrknL9ZoSi
	 0VoBwifRsT+7mna8hyEWPniObH7duAFxhDjHVi5sLG+jl3GojGamLeFnVxqs5tR7EVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032265;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
	b=CqU3L4jqqpgQn67uqRhRzpQWDVOTw5MtDmDiKa7WLx9wkDR0tOSjS2qIDKE3GX8Mm2dq
	 xqRBCvQCdmz6x8eHC0rFNiSabGGaENBrEsVPFiuHw7l9FX4VvIs3az4WlSpuZRCwxIFgF
	 UqLrSS9NgHbzhvda9pcDQrTh0yDGGL9/95XYVsWcKwyQjTSDI+aD9aFB2lsoXtYriaqeJ
	 gT2z2LKVm12Ex++igG7xa31t4HObycEdsWjBm9+yTdFxrrRynSRlc7Par9lU2X3QZXmIy
	 8b3Jnzd9F3cPcyUDVezyiEXrj2AYYTU6yReJiBc3h6MOe+8GWVIGKYpHgcpkPFB/l/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S7D/aj+K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz+HAJ9X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FC7606A6AF
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FC7606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7D/aj+K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz+HAJ9X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0E52004036
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=; b=S7D/aj+Ku0Gq3k7m
	Deg4iaKnkSFX3kkVPjvDsrtd8cj7lWUoYtPYaLTF6sn4EFcmKv10t3Waj2WYkhx+
	IdTwXF+Nqm8ebjQd7LEjFe+hd3w0pEB1N5ToTfmmLKvdvv1W60+aMg2zLqcMmG9d
	Pnh0sZd8VforM6n5TVatgJLKhYKLQGIoSBViwhsETOl1lp+BlrsQ6laOt24SGZ0X
	1OTv2T4SN6lMKCnb8W7W0ev024TTqE2Xkx+41BWj60lWWwewsVk298MR5aTEflRk
	oOdTwU3leeCjQnGFNl5vnL3uihnnyan1rbqDeTdVwHGnYVN8lEM36VyaxYgSwOrG
	eaf9Lw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so34288641cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032263; x=1796637063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=Pz+HAJ9XaWHzM8B/v9S8S17cboC27/PEpH+VDHP7aHhd0fFF7w4u2tLq3cJnwtCNX8
         id0nI/kEK+qAbmRbw/+voEl9su4CHSuLLPOqcr6CKvpasYTBjQc9uM6SrmlDle9dieDT
         9giQM+ql27qeMmjh2ysXJpOdbncvjOjtDMXxiIIFPj/4UtCB0mjBR2h2qx9ZkGPPVDfL
         +ry2jbGvll21UQ/9OxdVLkT+fLgGcYC5H9bo1vcBPTf6LChKi0nEy+TVrDKZA9B1QNDT
         INSEK3363Pzi1F9Bs/xcILvrYhaJxRZ+jrD/cW7q7IsPI5xkw/eHnZ4wAQKN02lsPRmz
         dSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032263; x=1796637063;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=RjQCN+OSn3tIAo0HeZOIizD54D8JvoW00Oe1Zycvoz/M5juWrdh4XHrPIPNTSRtrE/
         XL6N1Frx+2xDcPUhnWrzBgDes1mYdBe6sRxlkix25ynn55TyOIObUUQPPNOeOUDeOq/i
         Fbx/BgHxwElqNqRoNLjBxuRlhu8nYrrejGBWB2/KHW/oB89JB119rQs8zo5u3AsH/1xT
         bzaFfDq/H9ddR6vjhGn+yCZR40fDS1brOlQbY8IbeegkY1fwyT0aMG2P6se0xe+FbY0p
         S2XmN9/tdGAehBfEHEGN7bmC8uWNcddKP/BitO5Yq9IZzgh4nAWaqjWuNUEUNjkKyeyM
         +yvA==
X-Forwarded-Encrypted: i=1; AL+hErEEWvwUWh7kfRlbL3YiEKDgnURZYTkl+RAFilXpfhnkDT4RJM6q0zTpmZN+zIGp+TPiCFVwjFagWrsVSzdP@vger.kernel.org
X-Gm-Message-State: APuU4Z+JJUgCcHoOtpbh4r4fsZVNS2dyEKg6hmLenHkahLY+GEjTxUSb
	GPvF4xoLz3QBunPdao463fMzfMYyIOOaPC9l7A1ELrzGcTy1P7wh70O93YmKb4y81pOfVf/W3LR
	yOdZqWQirtpsYWInZH98CIK9Apv+3H0hY31vdg1+9dYbtkY02vAsL42eM6VegFCrzsQbPH2kA0h
	rF
X-Gm-Gg: AZFdTZeMR162iLHiXP27/b+kpqbM2ZEWQ2rus2g652Vy/Y8sDbwrcaelF6PLMTOtHwI
	VhqlDVASmMccXiSZatGFLU/TfYGEutvthD9o29CvBpZCwklG21An6th/Bt/GJPdYz6avlFadlyb
	ddedUqve3slJYgkmFUDDBFVs81uDcQ76/5dfpgExWd10Nyir0I6xppFDD6cQvUDSZ1Vc4jDDdas
	Tbxwc+h5V7bHWPhlBiR4ZwOeQj98c+yBzTMWIECOrOBjD2cJRKxQWxPdxJyZvB6U4e0uS2XGHwX
	8ejesEC4ZIRFX/v02wy+AG1bmdJpEYyB62d772ZHcG6TfWomfT3yoMZL2YX61rkbwux4g4DKLHv
	tPLldW74KUVzb7y0iS6suCyE0p+PIQXETylPc0JK33bKw+LqMhl75hDUc6dSxlgHkeizTg6g=
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734818085a.0.1796032263021;
        Mon, 30 Nov 2026 01:51:03 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734813685a.0.1796032262456;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:01 -0800 (PST)
Message-ID: <59dff1a4-672d-4c5d-be0e-e92ab5ee653e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:59 +0100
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
Subject: Re: [PATCH RESEND v4 13/20] arm64: dts: qcom: sm8550: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: a3azB0GjR-7263_y1j10paFbOWs7Kenc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwTZVkrf3OtRh
 VfTdrkcnd/uRXmsB4ab7rxQAI73Q+G/0xCfiBZrB9DLYi2SsZKqbpXZCTtrXmvpoo2Vsvwjt76+
 fDUN8CM9ADldE8dFjYWmB/cxwi8rm+k=
X-Proofpoint-GUID: a3azB0GjR-7263_y1j10paFbOWs7Kenc
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d4707 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hxsashYKOrg_e0hSxz8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX+LGa0og3mAZJ
 iB6dv9P1+nmiikv5QAdGw+a941/npG54IqAXQx7ykM1pAi7EIL0BPJZe7WusOTs2ZAcz1IL4YCX
 Jt3WAmTvvGHnCkH22dbUVRcmUNf6Hq6YNwoBOpTYsAOwOGCA8ChK8K1YbdmSgcn4vos/DlUhkoO
 SzBI9TQncrzA9c21gRt5paV3Kg+ek4IpXhOIATPuqx22YL/LluFoYR2LpH5HEIrEJv0gRdC0mML
 u3GDZaRNYqe272IDx0EXge5NWWh4xVo+U7U/G4SeBkIxv1AwGh7yVQ0sNnbhCUDb41wr1FWgW/8
 Yevad+f4DUdCoyzwkpD1SwhAO5WDvRnJ+i9e1LFtzqIPLVhw8d+GcPLK/prYpjvGCSFQKfT1oVe
 wd0+9jwrlt0VDWf2KsJ6NZ9xeIhsezBAwI+B5CdO6zfkX5v6579hq2sgb3bDO0xuwx98RSPTU5K
 gYUD67lD7K1f0kvhuEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
