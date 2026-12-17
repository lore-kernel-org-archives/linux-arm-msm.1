Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500000;
	b=vdrySctbeKiaYElHiHJE+gOvH61BbjocPGW96xB51eysXkwFl7Is5Lq3N4dMBBwYsmxl
	 I21ihzK89DeFCKcRt8w445lbM/mypsYk2+8G55HNStgYZfDhWsH6D10NGC0Fpy7/Eg8YS
	 +LSOnEwoSuCBidst+MeD3g0rvUCmarQWOeieY1srdW4THx2N4fDp0ziV0prpjKu6k3DL2
	 4mxKcR1V4PU72TXSXlYi5nxGZL95pufWIBRSNM78S61PVRDWXrm7kn3yPdp0iEjncVINr
	 Fpa/TjRPY0WMEDywwr7CDCBiKRWfNdZIaLcXWauWEwixyIphVIIp4nULOi+haVtNgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
	b=plY1bm2Um8EE3NU+uJ31v/2xkPuRxSoa8Fo2J0AY0P5W+femqcCkFjhx8JNPa6BI8ZWE
	 RP74L6BWJBXullFfeHtosQ/Xl5LpsPn7R67FnlYIbPV3k1MueidlUNaQ1m+icu23LdVue
	 rEkzcloHGVmyQ8N6pzQfduLW4aBASM4CDind6RBnkOnk1t96PMaK88wwb+nUxvldnAN+t
	 GXiOdu6DUZuw1006IuIQcFIyUzdZiHSSWiBbz3pEsQQCZP5AyTGx9VO9U7v5byM1oQr61
	 OAP/WFOymgYlcNIwOuntdwCb6153xrq+R4jvIGtGewIWel2Dqvy+xbCYvjx4mMC2TEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmUQioaj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F38606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F38606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmUQioaj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bofH1417636
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=; b=hGx39sPBVGjpHwuS
	GDn1DwpcZ1ds0hCVT5Xd1VU7L8KpPWMrSd6CoNHPMpeDQiVQ8B2bDxPNLdN4iHED
	yPzLX9+sDr1vHGXShRcxGql+NG7wRvyqrH4tksGUavYvLbHBnef9jxjnpOa+cuSV
	nT5nSJptf+wMpTUS63iAftOWSpWBUVrE03EN84uVH9dhS6EJWKvaZ0ncwvEsMVI4
	cNpG/OoyuxhhyeuiRS2KMqLgnkUFPrLw41jy3WMDRwg3D4HTXxR1Ddao+KfSqNc4
	m8QTQfj4NoOkyREtCaPKbkbF9XDmJr8TwLRtAiULWShTjlYoNPEyLpPbHVBCT5Us
	nXyZmw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxrwgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:33:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso1239961cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499998; x=1798104798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=DmUQioajNEmsASXPnYXvvvz737GaLhwoZQN82k6wWssgmtfNM4nLyavry2cDrPfU21
         1YC9OSRK3dikVwF/Ta4o68VrbnCAQrtvIE52UZcSED128TMM6K2H1oBMIMqobH70EGui
         i6W9CqvwBUYsbeLaOGXTkqgCs/Tyv21tVrmCQTBKSQKvFObG9I3+4bnna6EdpixijPlq
         GNFo6dt3GlJS5X64G35QGPdpN1DJ3dWf2fa+JNtenwEWeqAZl1VuxjZzMg7LBuDuVUzg
         eizUGE/eb7nkOMCe8bt0NP3RuesskcwlaqfEKEnTJj4GlndyItk+TIKrynWTWIpcyMcY
         2vfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499998; x=1798104798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=hthPp2zsNJSnc/jEhQ43GItLpOZ28RGz4q4iBeXfPBaLpNvSzjYgH0VBgIye3/SMOa
         HkuKk76j7+HB+C3VGmLM42i1VDDZ2+EmlYjtHnlIaXgSJ5LFZqTB+nMePhXvrdb8be+U
         dRQOu2jFnE9U7rPCYH7jEujIUYgBhfScZFK9E4UgX6krCyh4j1KeTdcH+gWa0thFzSiS
         5xoaZPpBVme5Y3tQpx7YkjLqf2P0ZMB+fEcf/Jc0MlNNp3GbS/HFKp+hJWikyj69U8ai
         gbnZwsEFxVw2QV+uD33oDKHPdgNBXUE0bWejg5MkLFuOvZNs4W0EEQ8+DHBRo4UIf1pv
         3oAA==
X-Forwarded-Encrypted: i=1; AL+hErEhhbXZRVtQhyXyLRlRpFwAAoJ3ERIbmbHlCUup1HH1paKvWAoABdH/blawZ4ih5owkv0THFKjOgxvjH3oi@vger.kernel.org
X-Gm-Message-State: AB4q+uFOgy3OxJdmfOktvGAUeN+oo4ucNrJIGz1miebSZ01vrEE8KtU6
	NQU0TveywHgKIOVFcNpld7jhvkUkUNBl22+PRw6S1xm3qtkQ8McnUsUqOEdw1fg3SkkWIO/oFM3
	fAfmQXTG1h8zsO6QlNd5kstZj7LLJgT+hHNr8HRg4gHhxvFkTvHUqtPpYbex4WCH3PgjM
X-Gm-Gg: AZFdTZcM99mDOIJBAoL1LaqGVzNmQCcn0Vsa7/SqYJ9EJk0/9FCmJoUDQsZufev7qmn
	NJhf629NOYbnBDv1s39KQy8yp9LyJVwBax+qLuBcbC4r70gHcIcB+vk6mC/R69n0fxLV3ayErcL
	02bPiTZehWEOoiPPB4qyxyHlKSAD7vmTdyG2FJae66QxlXR6hE/XBhQzj6whdgOyu6L42+eRbvk
	Gti8YigralOZgaSvPz5ySsM6pBVCjMI5x2Jt5ppHsEySV5gr7Ffev++n1uZz1mYex0UB1x2O62g
	omwg0auX/kRRqPDuCxiwh7uFkJRMoxNaVGZOVyZ8HDh4TJOpF18+zmNObF2pOzABDSOlL8yNNdt
	Vpd/ILli8Lq54LNk6diboOmoGe1c5dSHafW29JXCw6fr95djwoErytQx1VRfPKVKJMsLCYUzXN9
	VR/R0/3w==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925901cf.1.1797499998137;
        Thu, 17 Dec 2026 01:33:18 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925451cf.1.1797499997477;
        Thu, 17 Dec 2026 01:33:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm53604066b.23.2026.12.17.01.33.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:33:16 -0800 (PST)
Message-ID: <77006048-bbd9-44a7-a468-89b4a97b534b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:33:14 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before
 sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <rob.clark@oss.qualcomm.com>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
        Konrad Dybcio <konradybcio@kernel.org>
References: <20261021080517.2161-1-okerixx@gmail.com>
 <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23ac5e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=uzq87I_vzesIHzksNa0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 5vgITtTcRPXscKB6ohzJgOVxcf4Puz4y
X-Proofpoint-GUID: 5vgITtTcRPXscKB6ohzJgOVxcf4Puz4y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX51kXFAFIANYF
 xS4OlEO45Ht79t1tJBmTbUSEv5WV4OEmSz4lA7IyjdRGM6sy35gpHeJIN3WDAlKMT22RhXqm+yd
 WBTpbOUlb45ZqoJ0fpaEg0WEUegAKI88RhQAVCuldpNb9T64yKgkWD9Xq1hDyx/dJEA3/Sx33it
 fU1RkWCPOz8RrCYO0qFQ4uM6Viev/zfc9MkcSPb7fPduw9EUOXIa5doB9DwpINMmfydVyNo3UrO
 QgvEp3AupW8ZVktLMgT6JpZqEqflrg3koXyEsmoHca22I2KsWluxy8/KkMG44OUE1P1da5mxMsv
 z1o75rQA7bROznxa2bg1vYAGdQ2z8z9k+XuEbZ6woMw8V9XdF5iHwHtbCgvdZOZu9Z/OJlVAi8X
 FF9DuDxNtFg4kTGyLYI538zwmxRQsgIyY/MQDZTrNZDtWAUckAGxqcrd2OW0wu4KuTJ9t8V2fBT
 IzCpcnaqBn2+7iIrdRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX6Yl3/AWXnMZq
 2ok8T1ijOps1gcz8anM0bjEXB2fN+acgseKu10dE5KAPYQfdTujjotqIeeKCNwAp+a1HHiPawKV
 Hr1nxgHrAjjLxLRN/ASYWpRNxFEojos=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 11/13/26 6:48 PM, Ulf Hansson wrote:
> On Wed, Oct 21, 2026 at 10:05 AM Oleg Keri <okerixx@gmail.com> wrote:
>>
>> Until rpmhpd's sync_state every vote is clamped to the highest corner,
>> so that hardware the bootloader left running keeps the rail level it
>> needs until its driver takes over.  Nothing the bootloader leaves behind
>> runs on the GPU rails, but the clamp hits them anyway: the GPU clock
>> controller's probe runtime-resumes and suspends its GFX and GMXC
>> domains, and from then on both rails are pinned at their highest corner
>> until sync_state.
>>
>> On Glymur gfx.lvl has 14 levels and the clamp holds the rail at the top
>> one, 0x1d0, while the GMU's own performance table ends at level 11,
>> 0x1c4.  With the GPU driver and firmware built in, the GMU boots long
>> before sync_state, and its CLX DCVS calibration does not survive a gfx
>> rail held that high: the firmware gives up with HFI_F2H_MSG_ERROR
>> 0x007306c7 (ResMgrCalibrateDcvsLvl), the first HFI_H2F_MSG_GX_BW_PERF_VOTE
>> times out and the first GPU init fails.  On the Lenovo Yoga Slim 7x
>> Gen 11 this means the compositor cannot start at first login.  Pinning
>> gfx at level 11 or 12 instead fails the same way, level 10 and below
>> boot fine, and pinning gmxc alone has no effect.
>>
>> Leave gfx and gmxc out of the clamp: they have no bootloader-configured
>> consumer to protect, and the GMU votes them through its own RSC.
>>
>> Fixes: 93b6c8d10fad ("drm/msm/a8xx: Enable CLX feature on Adreno X2-85")
>> Link: https://lore.kernel.org/r/179248663855.32151.9955864156939592299@gmail.com
>> Acked-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> Signed-off-by: Oleg Keri <okerixx@gmail.com>
> 
> Applied for fixes and by adding a stable tag, thanks!
> 
> @Konrad, can you please confirm this makes sense, at least short term wise?

Sorry for the late reply.

Unfortunately, it seems like it does. I'm really unhappy about it,
but it seems like there's not much else we can do.

Konrad
