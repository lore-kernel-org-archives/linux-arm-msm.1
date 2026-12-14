Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246672;
	b=2LNruTSpKGk/bqT+KXDRks21E2FvOAUxP4EMroOW84Sp4OlgMHk7QtzUpQ3Xdn/CAJQr
	 1aBkQ/45BX30sZiPTSeY0Dwxj+4Ba+KBI7coZ1Eoi0vhrx1pIocYzHXA8TgfjF5YndJx3
	 Xuevi0JvrDfl7y8Zx7PzD7gt59WVKo4we0URfoAR5F1I86yLBnZLt4Oh545hxXfziSlW5
	 BTOhZd32gIJ+4L+o/DsS38qLV6FNFJkR/cxLNSL921SX0Lp80JV+CJuopaMNFctRM5IRd
	 4of35oyotrQ5qddr8xI49fYi5MzwhI7nZiLH3mDbAKkC9Zle7LXMysXk0O4DwBxzdjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
	b=qtvWjbSLk3oU4XWNeMD/11OB4sJoXPiIZG1HBtkjqURyhwBI2ROj+LoRv+5dOtLFxABd
	 eAinoCdg9dy51oX/8+fbUB6oAMkwzAAP8bNxfUu4cQdvvcnpHLWEG7QBhoDKN0oitYZAi
	 u2TufF7EEcCR6RzXVPT4aCE14NmGiJEF8XROuNohFummcQ1RdWnJf+ocVPX7KeEdfQLT7
	 Ig8i3Rhhk2bqNDyAyZw53K4ssaB5Am5njQIvjfnea+sfRzgzQVsViIVN8Tb2cUgnxzVkb
	 ecsNACp49SGmZ2fuHvBW3rflAv/12tcHRq00ZercNexZ+I484bgp75sLRDTuZYh6XYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKuA9IBJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCMp3FIt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953A6606A692
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953A6606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKuA9IBJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCMp3FIt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6153230099
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:11:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=; b=kKuA9IBJXl0AR53g
	uRg73SHjOJGV0jeGmXri/64sAxvZmw+Y4mp3wKcq/WG8eD2+CWQXkmPdkk8rWlsY
	JJpvX6peYcrn+ULFF6incLCyF36bVdFn/MA6GecptpyFYnC3kMZe/Sstv/pxykQX
	yb/qiIcZC2LZt6Xso50XGyqJvJJRcDJys2dXn1HQiF7odqkh9rhhhmkG0BHObU0m
	z94ciWh6hhAz2p0MG2aCgEOiMeRTYuQE0epm0+ZbjyMFOp+pUTTTNThQskk+kDz9
	4bcG8x5R2GevJqc6cBmSW+AcyfDKFBLHQvUvko+AtF8R91sWffZGxOKo3xvmqXsA
	E74B8g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98gvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:11:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b04f29e19so47140285a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246670; x=1797851470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
        b=KCMp3FIt62S8G3lhpWU3jhmcDwURnRu3MdCWD8M0G7DJndlBdMeT1N1De2qKxUArZC
         MjV8MzSVG7k5CvNrMZciWnz0sBBKF1L8+DBqovVRaGVFyrn0gVTkjzUc0M2911gKrvL3
         vPZwBpUNwinKz93WgPdtyZXdCFhGx1ifsVGxBPy8VKsekjncIrg4JIoLZAOpZ4kyS+os
         06TL5RVSkQtc9KpW85PMmPn1sy9t2TFnNfouNwqF/xpmSbz7DZil2YSwMAinMHw5qKvO
         Aas5qpNGIbq5iNksTPd6DZud3xkVQyHGCKfmwMtVT3SJOGPLCi+eHTKRp8lVhrGiGeSu
         1upQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246670; x=1797851470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
        b=mwBp8ff6JYy6t9rdx+O+d8hHC2HIzgn/PAlidlcUqQHQXNEYFsbmwUe5lr9+9npDDK
         VIQbZPZSnvxagOoTvqYRZD1A0gh+0LAqAB8SB0cuRQY9SkxlIG0teqaxN0ut97tI8VYY
         ebd0AaDBuc5CMKoDNvqOjDcn1sC1Dplg7ST34ExpPf+FzzwbKfIBtuiOICj9J45g/V+p
         SIJ5iPCpo/GYly8NmXlJrqvXvNu9X6jDc5vz1sK4+oID/ctn6UaQ76/DtZW6pPhTkrOD
         tIzqrEmUdVunuKdkzDl1gr6UIVJPm+vnQleqfdfpP/xQYZ8fGTEnEIYiGGYA0hruPCMg
         rmvg==
X-Forwarded-Encrypted: i=1; AL+hErH+zUyuUrwr1YSQPmpBhAl5ppwrBfK8Tjff5N55DrrJqMk/BnxMfh2aCIKS/OxBJV1YM0HvFzsXRLWrR5yn@vger.kernel.org
X-Gm-Message-State: APuU4Z/jG379JgGMvuAYOUP1UcE10UUF9QJLyZBf5Fdygquu1cgK6e7m
	7/8bbTEjvmkqSDr7R3a/MFFWKqaArhtUOZFeJjGkAU4tVaPVAikGhUK59mcjbnCws91jeURXKDM
	mw6sZITYapyHjhZp13FqYPPg7nRNg+fzUpZrcdP54HzIiUPd0dq0KxnS7YbonE9+j9diz
X-Gm-Gg: AZFdTZdEpokSWTHIX1rSr6KHf6jjVOvzAur8igfSNPvT4csCZwSiNJ8/6IHyZ1y3vZF
	aOu1Gcg3+W3NloeJb4TvMdZLs1rKClrbjeB3pWOtvGjV3TLxnbPGO5jSdzxXyLq8fIRNvarq2jR
	YEwhO8UHafIqAgNgquJtHFqoORU5kFoiAzzuoDOTRwP6Z8vqMK7+2J+YNngK1xu22g5S/6optEz
	/afDR2PSU/NdJYE6VMo4L42BzEAP+Uh5sTURTkN3m2J85CbQUyK1AX4HyEX/bSmIJHmvmX7CESw
	zX72Bl1+SzSq9NdHPBcy8NPhr88nH1XA1dynLC8340QR7s4Ibni9cKzmZkliNrj6/qZsyADaHAA
	3PwvdAJeHJxcvOdcmHtAoIpzX07LZeRsGaNQGmN8luJ/d6WJm03di9E/lsSW12aITRSjQAE0=
X-Received: by 2002:a05:620a:a8d5:20b0:94c:9538:2f0d with SMTP id af79cd13be357-94c9538310cmr471678785a.4.1797246669549;
        Mon, 14 Dec 2026 03:11:09 -0800 (PST)
X-Received: by 2002:a05:620a:a8d5:20b0:94c:9538:2f0d with SMTP id af79cd13be357-94c9538310cmr471673385a.4.1797246668860;
        Mon, 14 Dec 2026 03:11:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0fdfcsm1892191a12.23.2026.12.14.03.11.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:11:07 -0800 (PST)
Message-ID: <9ee536b1-cd8a-442e-a05c-ae6f1ac9478c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:11:05 +0100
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
Subject: Re: [PATCH 1/3] misc: fastrpc: allocate the session at attach and
 create, not at open
To: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
        dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
 <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fcece cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=dAeWBbdRlMpz4ACmskMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: bBFiTON1JGT07e2X86dNmKJZtENWcln0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX9Hv6s6L3/ZRQ
 BJtcyQzH039vqlpTJHm2kGWbFJll8I1zlE2YjJy4pEcDooGElB2LCuEPHu5rRmk0H1bR3xnZK2j
 +lNdVt6YXEIKD12QCC7OfuhnACvcXmXrkq6+mSQwl1vq/JU9mOm9x1mwGW53mCtZEeHeK/KhoKZ
 s2nuNoRK9923cISJcZ4zL5tc2RhuzeEQUlhq2EjxHQpnIeD81UQGDalRNVvCBmsoPOshX3s0gCU
 jSbBJLJhcOOPbzueLvwEDyGYExfvIGKBqb5Xh+0Nc+vQqZf3qNymldL93tbXrOb/9DKF3soQ5cc
 Fkz++wYTDcobkogUzcymS3ITSdUBTTwCq8WtEEn0qopVC0S0XBEOTjqTatVCxJoj5Tc3LkGA5dO
 tPdwf6cXBtkr7912/CQRs0hpziABcueo2mCKpXhP+UQY7k4CFqTdsn5XDs5YEo/MTnCPovcjey9
 Je7csEj7VCC1Ch7ObKw==
X-Proofpoint-ORIG-GUID: bBFiTON1JGT07e2X86dNmKJZtENWcln0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXy8xwE1FTvtNF
 AV7K+XEAl0IXRSbjRcNqHMaRh0sfphdi6M1NIyfhQPH3jGGb+GsC6wJv/OCZElLJoV507KOnN5y
 dALuqoHWHuLxFCzqaxvjwzhS7yCPgJU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044

On 12/14/26 7:09 AM, Abhinav Parihar wrote:
> Today open() takes a whole SMMU context bank (CB) for the file, before
> the driver knows what the process is going to do with it. A process that
> only opens the node, or that never offloads, still takes a CB, and open()
> fails with -EBUSY when they are all in use.
> 
> Allocate the session when the file attaches or creates a PD instead, with
> INIT_ATTACH, INIT_ATTACH_SNS, INIT_CREATE_STATIC and INIT_CREATE. The
> first free CB is taken then, as open() took it before, only later. This
> prepares for a session that depends on the type of the PD, which is known
> only at that point.
> 
> Attach and create allocate once and never move a file's session. A file
> that already has a session but no client_id, because it allocated
> through the device fd, keeps that session and gets its client_id. A file
> that already has a client_id keeps it and its session, and the call
> carries on: this is what a retry after an interrupted (-ERESTARTSYS) or
> timed-out (-ETIMEDOUT) attach or create needs, because the DSP may still
> be creating the PD, and release then sends the DSP release call for
> that client_id. Any other failure releases the client_id it acquired,
> and the session unless the file already had it.
> 
> Attach and create decide the session and the client_id of a file, so two
> of them on one file, from two threads, must not overlap: the four INIT
> ioctls take fl->mutex, which the driver never locked before, for the
> whole call.
> 
> One call can need a session before attach or create. An allocation
> through the device fd, which the library does when no DMA heap is
> available, takes the first free CB for the file, which it keeps for
> attach or create. Any other call on a file with no session fails with
> -EINVAL. The capability query, when the cache is cold, goes through the
> file's session if it has one; otherwise it goes through the first free CB
> on a user of its own, so the file that asked is not bound to any CB.
> 
> The client_id that identifies a file's PD to the DSP is no longer the
> session index plus one, which would not be unique once a CB can be
> shared. It is taken from an IDA, starting at 1 because 0 is what kernel
> invokes send, when the file attaches or creates, and freed at release.
> A file that never attached or created has no client_id, and no release
> call is sent to the DSP for it.
> 
> Depends on: misc: fastrpc: query the dsp capabilities during probe time.

This doesn't belong in the commit message. In fact, the commit message
needs to be rewritten since it's an unparsable wall of text with some
clear LLM smell..

Konrad
