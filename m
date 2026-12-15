Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346828;
	b=rNQfUee2Ue2lJw+tuaEBZx50Jjv/C1+qb0kDHci+ifkfou2eGJ2iS0e6sknlEIb9hFMn
	 O7uQfi5hKEEM7PL52YcZ8x0N/CihTveCsdwWK4D3Wd6EWwWU3BOrH9ieI2nLRbqh0dIx3
	 PKwzFgNDltlmaS+BM41clOCnSMllnE6PChp1I9/wo9U5JKgQyYganUy7+iicvQT9HDbin
	 Q0Xeu6u5VsGHly2Qf26jzAJsrJyV+353avl1+cluakyh+RCk2ET2L2XcnBeJFuYyRQENj
	 XymnAPeFt/eDUR1q5VEuwXdToeMDZDbwpFOGRddx5FvfVF/BNVxC2oYjlzjV1RC/Rhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=;
	b=KD0B23SJrBy5/M4080U9cuGBd00y2lCoQ8fEbT6bIsofLcAuj3Dxutsh2h3Q/Dxx7uO4
	 iG8DB91ktNZnWq7AfT/10dczB4voca0il3NjjV+NAZsUNZRZwFn9XcUMdOygwwkSj68fr
	 STyEyScbL0vEW0J0fyYSfehgfd8Hjw4Txtv1egxpnask/xPy8268iXi6jFgn9YQJIIMHz
	 wzjJCEcI15BbDwyfjpclrRsX536/UIvtmKHujRoWtrPkGxUijNs3uiXv2w/l6LFLUbxgI
	 iyX9vEA2J9bm4N+pRMkbxp7ViwTm2dI7okJjJHR8aA9zmW6fcNmTkW51ebXP6P35TmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgCXedap;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLKw7yAN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD1D606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD1D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgCXedap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLKw7yAN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZkS1263478
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=; b=MgCXedapw+gQR61f
	XYXIW8DeHo4uepISCNKKCwtGMvlBkROWZqcB8LGaf8VDiN0QRP5C61sGkUu8DMpP
	SV2XOlPJOa/+N6bT12t7n1kSWvT5XpIX9ok8sZNmW10NxwU4A9q8ndqaeetKQ8UH
	qzjDlLGvSrN0RNDPd1pfQd+HHV0StdmdoLobCFmS+QMiWpMowCp3Ub3By2PvsfSE
	RAl78OHdDnypsWtTDdfvgf1nDycTTpuwvAs8MjBXFiLwaj6n7JSi8DKSG82P6yDS
	jNkvX9dAYIAWyV2PVeB5M1IJQdyBbhsoe6xBARt+eUidG4HiQoa3DTna4qbZtSec
	PClxow==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf3dbc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:00:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so1086627a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346826; x=1797951626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=;
        b=CLKw7yANIlkqaz4UT+7LQUPKzTJG5CdwnY41jvNiiVw3yh6sCrVTls5b7JtPAvMGLP
         Mi5uzOjMlly8lYcyCVGw2hQKTS9/2/nfA1LwvUJumHmckJgAgiQeg+SNSuoDBgXcmNCr
         u4NQyg3Qwjt+TxLugoA0BEUcyjRQoCucKJsQgb6qjRFZwTN2DBVy5AeczWe/aKkqx9iI
         kK7fbMe1rmkYre0r/smi1GKaX6mDcgdIVhHDIcTgO+CUEmBLvWagi5pk1wL1CvswPN9H
         XVSg/hwzLOJACKUZVZUD8HmTmepmEa8MCDKHiJDJXIhws0jGJkAHAGT3WrfeYooImy3s
         Pnhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346826; x=1797951626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=;
        b=x7I/rN0DzKYwLhAbPjViLQvAtYZfNGRe9Gb7exKkl1GZRWVAPag+k2OvFVkhwJ5exn
         1VBSAgrO7Je0ydFS6BPuRHerElva2tNokZYzy1iacPUATrStIuIM1X7+L2C9iAHqDJJW
         Gx+KyuJ3oExy0OxnJjOrPF/KHUFWoG5ycdSAiQfOfCY8M1OwOwCpxh214DyzFJaGjG6o
         yR5DRtE5Q0KjY6KXbd63Bf8P8yo9ocppOqV5ccnB4BLw25S5QcqZOZufKgeTJXU5L81K
         CABdozkmLneU2hxJ8RzLyRYzqNSs8R+zhWjZ/ix+CP2T47lD+P2huAaGyMlMkNQcHC7D
         NqJA==
X-Forwarded-Encrypted: i=1; AL+hErEwKEnhSe7J1qjq3Ucy+64o/PamSA3iasXM62eGJO/OJLv1vQtrdIcZ0nqaBbPj0oZTbGxN+aS2Pa9I6K95@vger.kernel.org
X-Gm-Message-State: AB4q+uE9BSD7U18/BAOolMFL1ukiEUUqN0TFJLI/A2SpxRAiITCQ8aZY
	5iBiLTGAdtB2/iYxw5kuDE23W2XY+/sr6iYmCa0OHjFGiOn1l+Q5SQiJMo57iPDQWbgg3MKZu1d
	c0aM8sJLdQ+DNmhE7f3a2ilsoo/gDmCm8x4KD3fpFRAmmCifXC9GPdv9YuyZdWvmLNmu1
X-Gm-Gg: AZFdTZcy2QfOlq060JbvdqqA+aEWkq7sA19eC0KWvjHw0nOXFkXYlmWhP+7bzoo/8ND
	AivOUkehq8nIha3vwCXFyi9sea/LpGaADHrxndIqvtELzflH+XU2lwqCMtV9t4KBvHQutJXaGtk
	kZGzE2Ia+rpNgzIw2MmUgdj3QitrBEcAQC5FRj2N6T+lo7W7Y2CkMrxqFjCTeViIuSNHVfLf21A
	KDDatszW3519Bdm8HmnxlPB81M2bkDR08VJO++OzoH8Ar3xDa4u7ZLpVTxeZtkUBC6J/c8GOtbF
	Ow8g1eKLltKKAdp2zB8luUdtgtQs3EIRuuLKDDu7B3Q3/KP/ufQ16iy/DTgbiJFqAn6aNQTIr3A
	3XQ2Iq4U8NljhwnFwNV5bWLl32KKs4liJsOy4Upm0xR/IiVy9ks6unDcbrX9M1VQiN/Yv8fq53y
	KEIWsgEt8=
X-Received: by 2002:a17:90a:d887:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b8ea0019a8mr8288613a91.26.1797346825796;
        Tue, 15 Dec 2026 07:00:25 -0800 (PST)
X-Received: by 2002:a17:90a:d887:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b8ea0019a8mr8287936a91.26.1797346820065;
        Tue, 15 Dec 2026 07:00:20 -0800 (PST)
Received: from [10.218.37.21] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm4627496a91.14.2026.12.15.07.00.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:00:19 -0800 (PST)
Message-ID: <7f3d7b5f-e081-47d0-9b53-e9d13dc46d21@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:30:12 +0530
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
 <d8006251-f784-4a4f-af8d-1a2cb2de83e2@oss.qualcomm.com>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <d8006251-f784-4a4f-af8d-1a2cb2de83e2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21560a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IEurI69qOcMI4rfJk6cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: H7PNAHaJRFLc9-b-ex9SpQdWo9JMzLc1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX7B0uP1P/Vx50
 prtHnuiRTtp+GJfoQ85SVinOYgGaFxzzwnMV3DdqgjHOj76SKLGIs3TDbhB8GrEBv+oQvaRlcEG
 /Z7mG4uneUGJIJfkatDVaXwbhlsRvkHQCmS6pgCAobE52/EoRz5rNChYZpawh10McL51pYiEWRf
 JN7o/sKJU2WPi15CpvVHoMUrJGTf4ez9hGSr2aS3MeWmHM8bNQKBbrIt0yRUhGWiwfOUyvNWpw0
 /+j034CnWl+0+RWNMb1jg6crMDLDwSgxUhdgppwtFTAGQemrdBVEw1q14PbXKyYwssbH8pPN1qj
 Coiy2LDr9oUf0ujGLJGc11uho0vRDD0l5AzCv1N/ol4Yt7X96OApDQn9LxUU6jOSwm0y+AXOEpU
 dIv+/lb2e0BmwCfp0j98BjQOe+fDnvez3Re1p2z7ZC2zK2hxOLD6sTYAHTixzAITg4woSFqxtYG
 cneS4A6k6HiFcns9YEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX2K42hSpRoiRr
 yXP59pIya6/z65UaOhz4q9dj6ZjtAD2xetR71QwWxMdnTITgQ1TenG6p1iqYNg5NrdZkjo+mieF
 aGT8JF08cgqJSvGWg/Q3dIK8uXLRXqE=
X-Proofpoint-ORIG-GUID: H7PNAHaJRFLc9-b-ex9SpQdWo9JMzLc1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059


Hi

On 12/15/2026 4:46 PM, Daniel Lezcano wrote:
> 
> Hi Troels,
> 
> Le 13/12/2026 à 08:57, Troels Vognbjerg a écrit :
>> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu 
>> Pallikunhi wrote:
>>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>>> and Electrical Limits) hardware, which provides power monitoring and
>>> limiting capabilities for various power domains in Qualcomm SoCs.
>>>
>>> The SPEL hardware enables:
>>> - Real-time energy consumption monitoring across multiple power domains
>>> - Hardware-enforced power limits with configurable time windows
>>> - Support for up to 4 power limits (PL1-PL4) per domain
>>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>>
>>> The driver integrates with the Linux powercap framework, exposing SPEL
>>> capabilities through standard sysfs interfaces. This allows userspace
>>> applications and thermal management daemons to monitor energy 
>>> consumption
>>> and configure power limits for optimal power/performance balance.
>>>
>>> This series is based on top of the powercap hierarchy patchset [1], 
>>> which
>>> is already part of linux-next.
>>>
>>> [1] https://lore.kernel.org/all/ 
>>> cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi 
>>> <manaf.pallikunhi@oss.qualcomm.com>
>>
>> Hi,
>> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA - 
>> Glymur) and the
>> wlan power readings seems high to me.
>> What is covered by the "wlan" power zone?
>> Are the numbers I am seeing expected?
>>
>> Measurements  and calculations:
>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>> %d \n" \
>>     "$(cat $d/name)" "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>     sys - 1797146497.399841265 - 1574556640
>>     soc - 1797146497.403290791 - 416479492
>>     cl0 - 1797146497.406641410 - 38297851
>>     cl1 - 1797146497.409338061 - 128548828
>>     cl2 - 1797146497.412391228 - 144178710
>>     igpu - 1797146497.415738461 - 13119140
>>     nsp - 1797146497.418881837 - 475585
>>     infra - 1797146497.422992987 - 86732421
>>     mmcx - 1797146497.425857661 - 5271484
>>     dram - 1797146497.429378074 - 55445312
>>     wlan - 1797146497.432394156 - 836980468
>>     mdm - 1797146497.435532064 - 0
>>     dgpu - 1797146497.439200864 - 0
>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>> %d \n" "$(cat $d/name)" \
>>     "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>     sys - 1797146508.899871381 - 1931773437
>>     soc - 1797146508.902295060 - 527566406
>>     cl0 - 1797146508.904701186 - 40932617
>>     cl1 - 1797146508.907538777 - 171462890
>>     cl2 - 1797146508.909714640 - 188040039
>>     igpu - 1797146508.912117120 - 16180664
>>     nsp - 1797146508.914704291 - 475585
>>     infra - 1797146508.917318285 - 104117187
>>     mmcx - 1797146508.919815611 - 6354492
>>     dram - 1797146508.921845378 - 68367187
>>     wlan - 1797146508.923840874 - 1009947265
>>     mdm - 1797146508.926073561 - 0
>>     dgpu - 1797146508.928714065 - 0
>>
>> Time delta for wlan readings: 11.491 s
>> Energy delta (uJ) for wlan: 172966797uJ = 172.966797 J
>> Effect: 172.966797 J / 11.491 s = 15W.
>> Wifi card: Qualcomm Technologies, Inc QCC2072 Wi-Fi 7(802.11be) 320MHz 
>> [FastConnect C7700] (rev 01)
> 
> Actually, the 'wlan' label is misleading because it is a legacy from the 
> hardware documentation where the register reading the power of this line 
> is called 'wlan' but it is not the wlan only but also more M.2 devices, 
> 3v3 connected devices, or anything a SoC integrator wants to connect to.
> 
> TBH, I don't like this name given its multi-purpose, I suggest to drop 
> 'wlan', 'mdm' and 'dgpu'. Keep 'soc' which is 100% correct regarding 
> what is measures and its purpose vs the powercap framework.
> 
> Let's add the other nodes after clarifying their purpose in a separate 
> series while having the base for the SoC power capping.

ACK, I will update powercap zones as mentioned in V6.

Thanks,
Manaf

