Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429096;
	b=Z8h+lSWFe/MtfE4IVL+XOpJDqaC9PtNwNuyyz7gvpjT8JWis4qs9sthf/jEzFlbzydI2
	 knITxyE3lVzrisdfhMA5m0M5WC4A/qI+QisYAZUp38GbtDPgdl0a19GI04XMMAs6KrhDC
	 68OsfyZGboGpQdO5f/efIx7ctkNOn4XXSEYSbD8RFsAuAulwuZMA5YSmFrErkW5YC+gGJ
	 HxMOd3E9jlNQ22NLuRroZDXEvksn5GrOmSUTGcNowEdtDw4LSPThNn1PJ+924n9Oqm85T
	 ZD+7naUNLw4/dH+qD94NinzBtXxGGmkMOMO95LzmI9r94wc5L+aB7UuMs1Kli5wCppA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
	b=aoQvwhpYgU/ty5PBVT0kCAyPScI0DGoIKPPVPwTWKb+jLVInfAswTKqTPFTKO2OhYHED
	 SmEgMVFHOrxYUv/br4pF9NeXP+5xOLBxlt68kI4fRxYrNA6ECF0F73KjDhiq96MYRJx6A
	 A1216hB+Vq8KXmzbgdIYd8abV8KC8Ne/wYsNyit9kq+PDzTYhiPuLSQYzpXSu+IKXS1Qm
	 FLIFM2+k4VhbB6U8kf/dXphxfcA7P7uHkzv1lERLck0p2q04ACHBijzOsCYcuXnnahZmV
	 v39AB521fYEONpokCBGNvCAOVOnwO8GRf3azI6oY4GM3ipcKG/jCKvWCqSgriu0cfdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUEAk5yw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpPVxFPd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFC2606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFC2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUEAk5yw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpPVxFPd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb65c2935484
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=; b=QU
	EAk5ywDeUJYAOoo533cC+eLIpGNb8Ze0RAZ0bedcceeIOXRkSmmCZNUPyrWG5/s0
	KI9LFcrlsWAw/nl1UxOqyuuY4EvsM5zQQh44wTd58cflMwLbbq/Pymz+X5S08QUk
	PZaHIWnjk36ggSaxYaNzbubS+VEFTs9DR8xcfTzki0jaCia4JGQG1Jq98kIzN00c
	PcJ4msPMiC6WUINQ1cNjdw/PMglkGWB/w7ID2WNViLrM/vIXzI911GLMcQ95cbrW
	j9aYmwek8JH8NKoqkK/yewD4ZKgrCbvQRtpj93+c4v7ThumDV4h+3NbQPCPK5atD
	kPHxYC+MMO+U6ujlBz6g==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46h5na-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:51:35 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-721c2283c94so430082eaf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:51:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429095; cv=none;
        d=google.com; s=arc-20260327;
        b=O1ppystQCtUD63I/9DCTTDFGw+yBO82MFT46mjJ2XiuNWEWwogAHeB89TxyE6OfXrs
         jAYuBJsc+cMwtdTdW4K5UHy3EbxeHz4whYnwZ52eYimGljM58grMTt3UQ6Y0vF/wFsPx
         naxo59jOdq8CZlPqb1lCDQA4UaZ28YIaie4pZ1Ya/Zqv+wo5at/mZcqjmEgXz8bnd0dw
         NgU/SmaC7F9JC+fWBjMY/Wbuom8XvDH3GmkfXmwTbKBh66HM4vQl203zAmpf0yIzIMb1
         oZor2nUC4bn8C0keHU8+Hw87STYqkzij2cElw2mZwKi9ROycogW9hQ7Oxag77Yb+vHaT
         T+ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        fh=oxuRU+u19+C64KZlvxzge6e74I82ljrvLl5NjgjdL1w=;
        b=kxyU0p08OkERCJMSJaehl+N1oCBeDEeGc5k94DnM7fmyf+2Pgd6uPPaa3TK8MdmY0x
         oPXeLL7f7udrKtCQtLN+gI41vCidRsnPkvwUp03xqeTMFdKDJ5LDbNmAHmdnJRpzwfLZ
         6KUPIvkAwvwDg5tZ+ePXddv1ek4tCwHaAhhVXf/74FHWdh0CmWU2GxcZ20RSr18vwGBv
         YMs/ohyPc9gL451w/Ri7SyDg4ZoofKsItXxY8VptFZV6YSIK0tuIsgPrNAcOrHgQsbqu
         APklRzRRh3qAI0wVl2wkJKnR4lVTH7VEEKrflooLV2+l1hoAt0eRFEl7UA86coo5SXGX
         6U0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429095; x=1798033895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        b=dpPVxFPdsZ1XjDG6gQZn455HY9MmhxVRvZl47odTtPIuCCwwVJViUtd1QaXeMg+x8l
         15RYGyn/vrIBvtRKs2YFNHnEMpqeQPloXN/nDDvpGJsVRK6805RspXK4xTjo2ZnEhj+5
         oT3qVh6KszyeZvthhAEHTsPpJ96bEDqOpyg65oIEltA9lMFijRjMFafUrDlIWPSu1JDc
         x4QjBmZ4LRBdbe1gDdfilcbn59iN5JKKm8HEvJUebZa/r7C9B+b0KV9/+m8J5icrdYa0
         WA8y/djFF4OsQ7irDTYWGJwWuzmhuXczbMTA2t1iIz0QX8Wq6pVAcXHvj2IAc6r6Ra6c
         /8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429095; x=1798033895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        b=koGVcySUalpdnyLAkhJ0hnzPCYFOiH25O91iWCpVbRtB4pxaY0ILaENg0DmKMMBdl/
         K5tqzDfwNi3RtgUWt3LU/AWdTfNx0/6mDb2PkIoMv03+ZxFD6TCqaMeFoK07lSguy3/n
         lbwW3ySYp9SI6f7p1fqT0PvABDQu9SopFo18OVuDIi6tC2BenHmyThjIHhXOpIYl6AyZ
         hB+sGLXWpa8QWkqEjVCjGM1nYYWjp7JU5Zi7J0VOsZguWPBMqHpHpcjuNceFI2ZYFQcb
         LnMtRn8kFLEH5Wt6fCDu23mKRMUTn3WgyrEt2507Hextt96pHtC1Q/EHy6w43aDBH8fT
         8q8A==
X-Forwarded-Encrypted: i=1; AL+hErHchTlbkoe3EjQ5dajsDUwrDTa5v8Gc0gejBtL1OqGEOzaN3D/3dOxq1PGhm47XEvWrvMvmEBOZoaaC/6qD@vger.kernel.org
X-Gm-Message-State: AB4q+uFFZSsRsp9rCULbyQdUhETcbKJFihHnW2IN9qgvRamMQeU9ANuQ
	L0Y1JC6FzZ2PIXAfECHgdV2DmhQuEDYBNYhW9xXIfANt4Ggimtq1hnpjjS7iubZ8w/AmEPBDqnw
	wm81UNIkyLArhTBGtTTQ2t+AdRw2ss2nP2frsREPfUpvbm8IWhrIUZegkdG8nuGuRRQUUz2ygUu
	r/6LvEI9/BCOsVIXpz83qJackKoIpcIm7hQketB34GmtY=
X-Gm-Gg: AZFdTZclcjfo9960dRhXeuCs0nANbNbBgHdZlfj3PQ+4KwmzygncMJKwjhC78ipajMh
	4BywcE+pvHCXveJAtZRZddsA9p0WidqZPAq7nJd8lZXU8CLgNp4eQbpvDvGnb+7aWMHRDwMm+Tq
	SvNfFpDdrGZ8gMv4V9rys/Y5gomOxMfv49RWtrK5UL8F04yKlwYltIaWPYFyLUElZxJXYpotNcy
	kmal5mF8uZ9IK/dyXQFNxnimAk7Lqcw
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id 006d021491bc7-71f5c9e12d0mr1590789eaf.4.1797429094722;
        Wed, 16 Dec 2026 05:51:34 -0800 (PST)
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id
 006d021491bc7-71f5c9e12d0mr1590769eaf.4.1797429094204; Wed, 16 Dec 2026
 05:51:34 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
 <20261216104355.707-1-arpe1618@gmail.com>
In-Reply-To: <20261216104355.707-1-arpe1618@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:51:23 -0800
X-Gm-Features: Aa3M54pGMqoP0xFufxKWh_ue8ujMEayAtlnp7kf2em3yh_rltHxSayBgnPc94Xo
Message-ID: <CACSVV00+s3m5=phLTiuQ+0Yz4DZY33Ghq6Z-2UJ3qFuEgBx=cg@mail.gmail.com>
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Connor Abbott <cwabbott0@gmail.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b229767 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=mzJJ3WDu3cm1Qpe4F6oA:9 a=QEXdDO2ut3YA:10 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-GUID: MfXhbpKHYEJhZDXBFqM1iZmfWQ7iS4CN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX0DiGn0Ur0NoV
 8+ha67hVdwaOCM499MU0NS68hBlL+DQVP6GHfO85xccbOqeUVwLurMk8K1PNMXWOBu7IlQCrYW3
 0pLIxvbxp1YlG8S8cnWXtocjyIMujqI=
X-Proofpoint-ORIG-GUID: MfXhbpKHYEJhZDXBFqM1iZmfWQ7iS4CN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX+KNEIUjBwH/W
 1S2t830oIpBjdHn+mtCKuEUgr/5rMCK80qwh5QJ8v02K/O00bx/774GRgSgRoGdrpfMmLemDQGR
 uQ5xgJnDlPOP6DNzgJgC5gXt16h35bHFEz1vL8ImNKbge12rFdPKqjBovvPEkHBCNyqH7GUE+0y
 AssUSaAzWxp4OEmzwaLLfPEPSZtxp/3GKH8RKQ3onZuOO1Rc1oH8z+rFJex/89ywFvD7SxXCysM
 8nxNlrGI9jc/C5Cl+RobsiTD2ujLnUwNWoJ8wx9abRxzPcnWBwpg1JRVtEyMriO8mkB2Xv9tD3f
 A13F6AtCcfAK2JcmpYt9o2k7GfSAtGnI/iHwKc3NrLCeWVGl/rt5ooFv9O79Kv3aZMPDHfYyIsv
 DJturaJo6LsH7ghpACJxejSQE1C/DJr5IgYD+76GOuUEVGAxXDdNCjFNNgxaCM/fp5OHKDQdORB
 zpFFzP/NEnW9NwTBP3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160055

On Wed, Dec 16, 2026 at 2:44=E2=80=AFAM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wr=
ote:
> > It would be kinda nice to have a singleton "already signaled fence"
> > that we could plug in here instead of using NULL as an "already
> > signaled" value..
>
> dma_fence_get_stub() returns one: a reference to a static fence that
> is already signaled.
>
> If msm_vma_job_free() put the stub in map_fence instead of NULL, the
> remap would copy it to prev/next as it does now, and
> vm_bind_job_attach_fences() would leave them alone. Only VMAs created
> by the job itself would then have a NULL map_fence. The check in
> msm_vma_job_run() needs no change, since the stub is signaled.

Ahh, that is exactly what I was looking for

BR,
-R
