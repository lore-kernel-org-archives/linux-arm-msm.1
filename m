Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420503;
	b=odUgJQL6pdTJEVx4JndhG9yyFcC/QDJ9E2pk8V4/yb0Y1X023Pil47mFc6DwYieMU1Qr
	 m2A8dTn/b3nWmWpSDX8J4y0cxugfpSiRX9r8/ysPwkc5MgNb4vcF1w8BQbCHBURCIrc7Y
	 7TMpJpb9R0NcrwLrB6g791nBBUM5iw9CJs1OQAWO8z9mIVARTzoeWGttCBwUfofcBzEcM
	 HRc4o3QFptUN6RzBYPH57sEnbGnGeVeeTaaYUUj6vK4YsR0uxgE5TdSJWVQ3TojPKWLOl
	 jSz1XMJYpPCM3Zdu22bko58GNEB8kMJ7GAgGDxr0Li3AS/JSS6P2lZDNECp8inlcYDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420503;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
	b=HCZGGYTNkvfVfpXow1ukP73S3Z4CK/9/C3V2R1cY+XV5scJlYI7l432sjcZj8x8hz/WB
	 jydetEIo46jGYDtOGKqWYcM5E9oWdcDgHwy5++gwDo848M/n+IDqZFcCFbUNMwvQWq/ou
	 2qA8hS+vsR6eq1uxsQZUYulIzbTrATDB0+6CiBQPNIGTI7WhMbbIbWUojedI51EKs1dQ5
	 QqZGv+PAIK1dgB1pURcP62uKGbRHYh87EEVbqmunEQH5rU2CHPqZwmkWr281NMn89dOQ8
	 ENDDjLVFOLQNOT9FyMe1HC53xhWKyVJmF7K7mrRBeLvljHM3wPG+NsOdL0iIzwxoLsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WYaxC8Qk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A883C606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A883C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WYaxC8Qk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB2tM61372703
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zUwYZNxvGPXe26r/iGW6gP7b
	YoCBQAzNSLJKSp2Mrgo=; b=DWFRtfmxwznkdseic+3OCy9puvNFaX4WhtcBOgHC
	TxEigF2Ca/IC88HDt09uGRGFUr68LTGeY98Cnlx6mU1f8YAJMAWbvJPK8GttPNRI
	7McM4hAaHCI+HM9Z1q1umL/XBXXE4jwl7tPM2lCJ6y7c8rHJG65HlAUZJvuNO0iS
	23yyLC2JNrerxdG28lQ0x2L4srrzV4Aoq57YTio/GlOD7Efnn5bVd33RE3K5JRPW
	0Xya0EObs6ayG7UCcRI4dCqR7waKC154FD4XedDsdRGedQKDWVIf0Qa79fDdcAMs
	ihLALpYzjxu9YoYkVzdGQTOirYPgw0Je0qalF2QnyDOS1Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse703nk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:28:21 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso2288640b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:28:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797420500; cv=none;
        d=google.com; s=arc-20260327;
        b=jbfJ8HwWQBRR/V+4ihqC5di0mvVveVGOFHafhOF/7prHrktC2Du5TtGtU4bVSJoDJn
         ehIxJjBtQSpFWN25wJoAO8KKSR5I8HClYB7WY8X2UJzeiZxEnclqcD2IYz6pLvJG6jMT
         a4hUkACmsR4KC/AFxDzhNVFxKg5bfCDCaw8rjbfgBFObQNZOYqjVqmfH+tCaPJKLbC45
         HH5JA/UHjhpm+YbZIRDNW/yIhQKfvzv9Y11L30c8ebFMAllbVf47euNFMh5nZ1jxNjVn
         mJLiutJNHZAZBGoxTdTvVHCeDgEjU70VB+/xe/pGPNcMnoiJoFja7427VCPdXLCaD6RN
         vMzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        fh=uH7gwkqP0gy7eJtuE9bg+dZJgrTAEMzHmibckB+juMg=;
        b=GJILXOffDN7AiaTIMASyuo22WPqPZtZoik0zRr3XrE6pstuCHtsN3QxVyGLRdsM0W4
         ln+8s+OxQOKxMjm+kq6VPJFimjui+ro1iBhcr3YNN6rTJQtxc5KmfOfNt/u++1RIv6Qq
         UzkBmVnjX6zRYUX+GnBhEGtYJPNsSCiGoRAkP/rystK7dpTGa+75EhXahFhK2sXdYdNT
         gzfn+DsX2Larr/25bSfDwoxFRwWc0GRgDBjqvvE3T2gKyRDSkx+SpB79YL52bZgQiKOx
         IKq37DvVRUV+69ZRHAyU0ZikB0dnFCxoClHOa8OuApofaM1o/VIqNnuRV99qSMQrgj0v
         TGhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420500; x=1798025300; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=WYaxC8Qkn6L8Pho7yBArcOVfyyPXqDeqNqY2rPjC9rHSZ/gy2p/PMLgafqEiG2oLXZ
         ENp8P6xy/zDuDYIN3IQMxFIU0LYgRnqeg0u6PJd0fKaeCqNBlzfhOCDzMeDJZj6yubup
         MA2qLV90ASWDsrzc9hGbLsbt9tcnJIV7AFgGlh5P3mvaOqdRWtQ5thTPuwqonm/9S5Iy
         CcwXBzVj3ORWeJjmdOsTKI0EC4LpMTTdXX/Lt+de+IRHbMM8ptCqeYK22kTBFC5pt+0c
         JUn0N5Ns1i6KfGJxQaNv1+IzWKDQ5K05wVZCGyJ5AXoFad4fEXvwmSfCDBsYbvvkuFIJ
         JysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420500; x=1798025300;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=NgJUrSqTtICk/dwdNTmxoZcEaHIS0m3TQuOcHaQ+3BV3NLnlRYRXmc2TGqlW3/f8c2
         /4lMlctn88dHorO5l3C5j9AYhAKK86XSMSypRprUFTOA1uxuduvnqAGP23WgDMlDY8Ba
         9tn0lVNJfe78SFVnUtvXA86j+5yuc2sfHYMIU63Cu9liHyMvUWcYJwEfENJsg4hFWAfk
         2FChuiMGglRiYsQjnwSssu0qUXqVXxItQUHGVaukrIGEQ3PhTpaw8KeXtWrY1bSyd/0D
         KrkuP9ZeJwj/uBWjQa2OWNyLcLlVIxp3dp4Yr7SBIKr8B+eS6t+VKFhpehMIm6sCvzr5
         KQqg==
X-Forwarded-Encrypted: i=1; AL+hErHSzmBytP2jc7o/d4CvcF31TxTUI340A3g8cIWtZouFH4wkI4mQPMkjNtObjOF9K/07ymXLbetCHs5lZXln@vger.kernel.org
X-Gm-Message-State: AB4q+uHA/SvwDI0eADyWALexDN72LV2wiffV0G1XX3btcGDamh1LO3/E
	6vwUeAEpKoUBFqGGOdV1mShXW0wsFFVdH8N6ja1b656KEmf3N1CENFwjKETrtI3gVuoySmXxPOz
	Ew4T6KQhtquWq0uHjaTVIcUu8Qe4Gbw8KDim/i4OIy5aTCoURDNLvTER3aGMUOXdA4TXJ4wwM22
	lP4zh8BNnQeYlTRlyHOVycuAUJLpvX2IGJd9plQ1upbBs=
X-Gm-Gg: AZFdTZfpHdVYzOoO3kM6d/oO5GPlTwnANL0CvlWW+NQVvRCLw2b75oOj/lG3KYOjInM
	sCQHQJsWI6z7+Y934VbsQxwmZapEAUVqorLn4Kolhccg6C9H6cCw0TgDHH4HZGqAlSa/wufZ7xH
	MStdBMydicnCJW9LhTlOZgkBrUnpgvYhgKylDTyQjtXQljVF+78FGyMN8s/zxQ9OuZxkMMrCNvE
	6X9ImA9oQ==
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f5212bd83bmr24269885ad.55.1797420500013;
        Wed, 16 Dec 2026 03:28:20 -0800 (PST)
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id
 d9443c01a7336-2f5212bd83bmr24269425ad.55.1797420499440; Wed, 16 Dec 2026
 03:28:19 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com> <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl> <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
In-Reply-To: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:28:07 +0200
X-Gm-Features: Aa3M54ogYn3a35TRI-vE6F6Zsw7pjWwlj0g6YR82fJqWYnirTXD5IdzKk21lv6A
Message-ID: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX+MdBtbK5IEoY
 x1l8GO215A/EZOzQ3AqRKngGVfOhvb+YDSmPZjvuMnb2Xwkl0BRUpp+iiSBxE1flNz7v7qJrw8i
 gJTDaE1tMibY3NDZFpRWQEM+IldX2nU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX1algJRtFYscR
 4Ev6BNZMjFjfssLjk7sNh6KwxhuntJp/qv1fNIWyJfmNe6ej91gRuJgI7U/UTllot0WmV980O7q
 LsQQVr8k7AVeTzRGVTerRNDZNkwZCMxQpGCGKr/zP9yLa/hUqczPDgncWGHwWIiqTUFN9fsf9IC
 oJnkc1KdvcNNthI95+IKnNBcfgzG1VSRt6qDMukVeXx58x5txiHtdiVugWqxaMpbFVxGkHisb1w
 dB5u4Dcx6d4tcCOf111HuXVnUopd5jwqgdl9GeVCSXE8wW3hCt8VUBkhVPLcomYgvFohTfiZpe5
 nI4yB+qqV7yhJKdt2nUXi+brV8gMLbjQtbLn7fycE/CKODoqCGEBW+nY4E66V2ZsQZewmHQEyFK
 wvugf18lgw98Y266wT6ThAejRNfbBdqKNe1esebO85TS29DMhSEPT/hfhysCtyd/xIJJLruiJfL
 ibfP9sMv2FnZRdI/Ydw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2275d5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=0zv2oiG6yNYiaeWpi80A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: YGbtZuEU3wZYxTu1V9vtykPvGL9y5JL-
X-Proofpoint-GUID: YGbtZuEU3wZYxTu1V9vtykPvGL9y5JL-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> > On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> >> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> >>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> >>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
> >>>> cannot be driven: unlike the MSM8916-style instances this driver
> >>>> supports, where the secure world owns the SMMU global register space
> >>>> and the OS programs just the context banks after a restore_sec_cfg SCM
> >>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> >>>> up its stream mapping, so attaching a domain leaves every transaction
> >>>> unmatched and the GPU faults on its first memory access. Verified on
> >>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> >>>> secured instances, while the GPU instance exposes its ID registers to
> >>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
> >>>>
> >>>> Add a non-secure programming mode, derived from the downstream
> >>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> >>>> program the global space at runtime resume instead of calling into TZ:
> >>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> >>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> >>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> >>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> >>>> the downstream terminate model). The stream ID map is per-instance
> >>>> configuration data since it is not discoverable from the hardware; the
> >>>> SMR index allocation keeps ASID == context bank index, which this
> >>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> >>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> >>>> requests to the L2 slave port, as the downstream driver does for every
> >>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> >>>> driver never needed to touch it before.
> >>>
> >>> At this point, would it make more sense to retrofit this atop
> >>> arm-smmu-qcom.c given all of the differences vs 8916?
> >>
> >> I'll take a look.
> >
> > I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> > concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> > depending on the firmware. But, I guess, if we ever get to that point,
> > we can let the board select the "hardware" compat string.
>
> Can you share some more details on the "either" point? Does that
> depends on the SoC? Or maybe on revision?


+               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
+                                             &version))
+                       version = 0;
+
+               /* Old TZ does not manage this instance despite the sec-id */
+               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
+                       qcom_iommu->non_secure = true;


-- 
With best wishes
Dmitry
