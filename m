Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499750;
	b=fkeKcf/aSxs1C6l1YoxZGalaqceA7jb3+fF2Eshq6mMipGTx373daeVYS6L+szV8oDfY
	 O1moN0qATMQZVx4NZ2JSfBUw7TelHWXdC2XMjySZxm0BaUi42HdxfET+zBrZALamNKwPG
	 oa5t72nu15FtZ8oO0y7UAciOkAnjXyGi0gRKpvWQogrtuJxwCB63xqjNQ6XzVKiVTBoCT
	 NykcSe8MjBUQ501ttbwtg0mkapjnG1Zk9L6ckavFaKPvxkzzQ/vBMhnfKIzAEjWdxYRkW
	 r/1nTIILvEorCo2/imOuIEdzrgBq3AIuYYg2zeWHwPYdPGfRGPNDjGqM554oO6vC4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
	b=Gfrlftl5XJ8ASWnR1UEY0gxBASKt5HSIlU3zE4J6YU6UZWSQUSDfI3EC057XcPeHIJNz
	 aTt/HKIBnJK/+AZ51TDBdbghWq2BIs5qW/g0ZCV8gh5BiOe2CKW+OwJqHxR7AGZ4MDh4P
	 Fl2B+bglMkCyZ5RBCv6cX0UNatZ40EibvdguCc0ngzG2xw0s0j1ubWMYHmQd/vWykKdLq
	 X+Vdw9F8Uuh1QwGJUoWUN5wAgZ9Xr72fa9fQ5e0V02hRt3xFK858SG+EEvlh8ne+5SRZE
	 ycyGPmNzqiVN66tgXkqDMSMwzhKm1MZMS10Gb+hykqg9MwnXUqCL72jRSM6VC0NTXIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djij5QND;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ar7+jVM/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBDA606A68A
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBDA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djij5QND;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ar7+jVM/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c5u62772892
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:29:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=; b=Djij5QNDMK/DwJEY
	BozR9F1XHKmNIrFBNn1sSLZyjkYWTM+hb+9Z7pKXN+2dI28yaX4fdoUjr77gyevZ
	/tzRByy4HOhdaTUlA4cBpJ89jhaV7u9j4xgUCd+Gruhp6Qm/LV8mwvQarjdda0Qo
	YHbF/ucfKlP3pg+0CuLDVf768Rs2w86wuCnDDWxoQQ8LNuZ2P0a6QJC7Q5f/Ws0I
	vT6eysl70PadRAip08Tf1fb3SvQawqxTQh+Fl7+W+nzmm8eT2SIOCP+JvjPdXQt4
	T+0xmG32tjiyFUJM8lfgN1u7zrdiBBC3G0YUI2/4BtK0a3/j1kWq4tJCGG+7UUfA
	X3vYsQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e36gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:29:09 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f074b87307so5444605ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499748; x=1798104548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=Ar7+jVM/h0uF/5ht+YvlfrHD/mdUiUhOcSEjvcfiqyeyvhiWZzCOSYX8FBNncoBeu0
         DZBZT7DbXGvLpy+ioTSqXYCwbwTnSHp9xVDSTJvMC4mzfppVPt/WgiTdzT2JUTTaGbig
         nYUvIMK/zLu6xO9nExJX/CbnEbS5d6R8dWwy5dYWLzUocD9VJPAuifoqhkq7lB2i9W0u
         vPHAnfcTdHzwRvCSFY3eJn+PofjBDJ69sZe2iCugvRODwRJi1XcFaa7AwVn+gp7fpGsZ
         iOi9RnEoH86r0Z5gWyZdPEDu9qO2rp9Wnmm23gYl4rFGANg8G5po+UJ9KbZ2DYR9ocdw
         uiyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499748; x=1798104548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=2DH62fmEdsONoNgHA1wH5yaJZOv19aWWC4L26EWhmhVR81G2xHgXL+xMHIni5ffOJl
         NSX20w8QeRN5AJCqYYzgmZtPkarjhhkc2m0HiOCUlapGfAS/Sx8rhYuSXuXRRI/yHGkb
         REtrhcQPKMvlPCR8t6eTp/u/K0LNpip+bAqy6lo+4qQ8u+4zEL4Zglv2ewXppaeNC0Ev
         uXG9gogsVcFFdhPf6vogDneGhvn9nVgrdsARu77oZcgQzAD5CT4PKoZECzoSESKBPjoX
         O8kfCze7ADZAkhc0TdyzngkePm2CMpLBOtTotpTDnwoEtFKx6vqrHPQ5Kz81uKCqeBL7
         xIGA==
X-Forwarded-Encrypted: i=1; AL+hErFgxcN8s7h5VomI9EBb6PuWZSKhiuG63DWFALdrfgJ23YdRg/TwvH+/m35Ko6A3RH140+g9ZzJQVrDOjoLc@vger.kernel.org
X-Gm-Message-State: AB4q+uEldc/hsQIU+eElA/+PwuT3BfiGncTCzhmDntRDeBHbqwRsAvj2
	4SmSKIwzvApXlSanDLvC0mXi51duabC6uFIZFi8A7W0fgF5AZUt6NUMT/uzCbNoi9ofCt6v+/qX
	RxIHTz7Yh3NfNqiVA4uAXkNy20wBgVwz3XNPWsk4FITtXWUnDmxtP5+TwA03IAbmlk8CP
X-Gm-Gg: AZFdTZeb0N3Sf2pwCBUaYEOkZ4LnBzaAGEtWqP1k+7M3MWEvJdX0GePH5VufYGCPUzb
	kxGQxNtd/JCGKW2zwv5nty15AkeHpPAJafC1q8kkthRwFxRXzY/tvaXoMj511UCLwPQe0T0cYEO
	G6OkujFurOeD5PvRUCymdZjM9OcC/amee6r1gVM2H+g549uIHnc8Jmfp9UV0zy5DFah2n5M/2sL
	H/5e1t3V7gxKQd4L9tMM6599+viyQUDktSH97jlPbKdMbhSPezQrcE4i4GdZQQjbfDJ2H9pscuE
	BcmtWV5FDMvyyBesVdEytLfiUsz3Q2pcnRzY6E5QNUeW74tB3xjYkXsEjCRGjXsZPFaRpoKizHk
	KS5r694BCvDTqJ2lGpErdR77AEy+6uci9fMMC427G9LeXSrrxAxLW35S+vYhsbv2e1N2HGrP7VS
	nuEyEaKz7ppSRvARMwrLC+2fjkr6Ci/mDf6N0=
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739305ad.4.1797499748093;
        Thu, 17 Dec 2026 01:29:08 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739055ad.4.1797499747566;
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Received: from [10.133.33.120] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm68842535ad.12.2026.12.17.01.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Message-ID: <fcb9bc58-e7c3-4221-85d8-7fa5d58b6868@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:29:00 +0800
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
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: "ping.li" <leeonion.muyu@gmail.com>, Ben Horgan <ben.horgan@arm.com>
Cc: James Morse <james.morse@arm.com>,
        Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
 <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
 <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
 <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23ab65 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=_dSDoiK6od0spnLLy_cA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 4MEQZf3IHIVyp_13jTrIpHMZm78GvT75
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX7R360pa7IeTq
 lgZpIdFIkgJyRZT7uIZrr2X80T9qeCW/QutZQe4xF87DRsePMsEysIMqWSQeMqUVT3Xp/oQGZ5W
 KJ6SdGQs5ZVPvBVS9CFhCmClOZBOpOQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX5ZqYz5Id07Q4
 2AUI5FPSmcqra2zmDsGXm8Z4KDE8ma1prBjlgXW7oBpgQe53lDqw0dPPhT6pbvuS+h0JcTBUir/
 b93OMO+DElLLFCyqK8kQXJVBBUee1T9gruzv5ji8TD53tdgAozk0l32DKPW0lodX0EYdagAaCX/
 podNZ8cR2IxOys/KjgCDoUGUfOoziC5FUxSxEBqW+VUvYDZwpjWL2d2HPeuLtf5A90/EgeY20wW
 ZjIbxZOsYf+jx3USYZF1mg8APvyz5dWWFfttx1Wj0m3XVWtMMWgP0YlaXmYIv5IcHb/tdNSAbqp
 hwb2B7cTWPmokV59RPxCdXxBjuFQ+S9XpOeTnRiROqUlbCgDtdlD/B4araDXNwzcm6dcVRboOo5
 obrSM21YcZ/daC9m7nf0f5VxheHONOYiIVJVRABM/nTjn+BFTJAy/NoQDm5A9jYFv4h8Y2T0Dgm
 SOnCdxw/L70RpCJaoXw==
X-Proofpoint-ORIG-GUID: 4MEQZf3IHIVyp_13jTrIpHMZm78GvT75
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037



On 12/16/2026 8:14 PM, ping.li wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> Hi Ben,
> 
> On 16/12/2026 11:26, Ben Horgan wrote:
>> It would be good if there is one. I expect it's still at the
>> experimenting on fpgas stage though. I am not going to impose any
>> extra prerequisites for new DT bindings over what is imposed by the
>> DT maintainers but I was under the impression that fpga wouldn't
>> count as a real user. Please let me know if I've interpreted the
>> situation correctly or not.
> 
> On the board DTS: providing the complete DTS file and merging it into
> the community may be a bit difficult - it needs internal discussion
> and will take some time. That is why I initially shared only the key
> part of the DDR MSC node, which can be made public directly.
> 
> Yes, we are currently at the FPGA stage. We plan to base our
> subsequent production kernel on the 2026 LTS kernel, which is also why
> I am pushing some of the MPAM features our platform needs towards
> master. If some patches are still under discussion when the chip comes
> back, for example the device tree series support, we would have to
> cherry-pick them from the community first for feature completeness.
> But patches that have not entered master cannot have their quality
> fully guaranteed, and that is not what we would like to see.
> 
> Actually, I initially assumed the DDR MSC would be a very common case:
> after all, MPAM was introduced in Armv8.4 (as an optional feature),
> and it is drawn in the MPAM specification's diagrams.
> 

Hi Ben, Ping, Rob

Thanks, Ping, for sharing the DTS excerpt and clarifying that the
testing was done on the FPGA prototype.

Hi Rob, is that enough to support the memory-controller MSC binding,
or should I defer it until a platform DTS can be submitted?


> Thanks,
> Ping

-- 
Thx and BRs,
Yin

