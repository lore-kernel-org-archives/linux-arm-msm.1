Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905757;
	b=bMtkutc77t/6JJt7jdqrww5H53rNtjnLuZZN+Yn3t6SVfa1x+9gSFdzchVsNYOOZBQ1N
	 kgSNwEJOmIyGgQKeWBARo5E5hK7p6EyY/Uijf9q69imxsKtHttwPHBIQOrxDcftBwBpW6
	 AzwvB9C22yRcs2lmrBQPdADlHUcL/OIrQ64vQqX/poIyazknDKsZ19hh+B1Uhx/pFt4V/
	 uCfp9BXA+N20A1fB4EpqC4Z/xdt7GmG0ZXPqK8fd0NkY1g7DCKH0WR9mqUAwMJrskJ+7A
	 MCJOKKtG/05LWetXhE2Ni0wy4Tx7aMTbaqRdRC/qkwJTZUqT6c0M/Wldwn71yKsfyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
	b=DbuRUYXL8ILn5xXRgnVz/PENcWYnz7FOyhRQooy5GeYhQ/2rz+6MzGx1qC1FGINCXVUH
	 tpcU4Pxa4RRqM67PBDlfG7XmlQ0c7Znm8aQHldyCXNqEJCznyjpVh2cZtRkP+YtkADjAP
	 S2c/S21dQ+9mK4vo8xa4ynwHja5u9Y0YYOggJH90jYb1JUAcD0WWmGjRG6VWcewalFDim
	 /1MRCClIsISr1JY3Ezwa1Y6XMsOv71cPrw/YoF1MFkBC7YEU4mCxoH3r0s+x9eyZmM1ON
	 vixIc+I+bT5ytHYEiMtH6MPgxAgHhxbtpirSqYiadBskhcueL/Qttz1o5rky8Zc05bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BE3606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACCOWD2749077
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=; b=dVCU0m3PdgUASMXg
	oHX0MHvKgBhj6pV5n0d9d1mGnqQvbWNty8WQK5Sq15onrkCPEfxBYis7eqs2ovwf
	w6gLETOKay5vJX/+svNB3ypJzSpWFUBAhRogKqNJEUWEdgTf3rFWovXBXgBTesy7
	xohBjxPMKEquJmKjPEpIy6CShFA7tKkRTG4OFrXRZmbA9ypvxhAnEyKrL/gWQ2Dx
	3773tNtMbtaEMDkATawWidvxXTVSdXbmyMMek+5TTyCI80mBE1izR2dq9cu608/x
	suFYMOLhP5uz6Hl+mveOf9dzQr/Bms7AP9I6DczB1X94hMLRSIJJb164BCue1GQd
	LAT2Xg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bc5q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5cbc838aso43894261cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905755; x=1797510555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=bipE4YZ72x+nitNldUoSK8YNu79MY9kWt4GluLG7v7+qhg/CmghDwRWIbJ+rNJfEor
         OrOKCwGX/w0RKXDfP2RzyiX7Pe4VuI4kPAlOl1INx91m1/Ex6FfIhfeYycmRpHA/0AKO
         XPk0qtB9ra+Uno55X13v1HyNvivmHAyH6mn60usCVHYaiGI3E2CA9BXt0o+OluQUnUzA
         +Tnj7hPCshnZbGmL6CKhvnL0/sYCn0GuZAwkmohWNqdX43bPtLIYdOlEm6GQFJoZfyzs
         Fu6zKdCqKgSAyEAfuw/gjR9s6Rsl/EQKZeCTmGhO0jQyJfXlpsNclKqPVOglXwmY3D9Y
         Uksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905755; x=1797510555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=uEJu9LU8Lbp+fGkYnBYGni6yCMLull2ZiUqxhMJcRfVEBapueL0W0aO05j32ADG1Qr
         3ErtWeWr9CenHV5FDqqzpQR96gnU5wVt0wTUIm56KEua+P0K9rPG6CXgp5u312WM9UTB
         /Zlc1F+N9ZKZI0wstLMMfyrPyWSFr6LbjbbLpV4qGEcBRpdA1DhEu/s4w3Mz2i/Q8WPj
         5NZz4in+trhM29znABXv0qP4K8jHbDN5r+uOgXdgUPlpCBj4xDdddi3Q/6JOLNGFBram
         kvuVpXXiTQ1VXIYL3/CMy238xND939gCN5w6lcDUlBzTBPE/3JUwrwJWkvnz7mie9F8F
         PK4w==
X-Forwarded-Encrypted: i=1; AL+hErHrkc3U7agg2sKrUEdAFQrK1mJN3O1o51lgb6osjo2PU9NyKqaK6LAmZFlKbzqSYn18ro/RG2LrNHXdUjOK@vger.kernel.org
X-Gm-Message-State: APuU4Z8t98FEdwY4mQ/2zRuY44bTA1qZ8ovps5hEQ4xA+iVnrVn6LyIJ
	mHI94wtS/Au7nBYvsfPEwl561dwVo1O4cJJ+nor0W2aiYGagiftlbB157qpWU6PXsxhxvjrn1G9
	n7JL5Go6+0ntfW6JnFnAN5uRz++LQoELEEDMRBPksMILhxovtaco7pGaHNsJqZBsTstU/TnZZQC
	Ib
X-Gm-Gg: AZFdTZcuGwmjotwWAdZY0Jp8L6GyYU9FjjWO170HiJn7/hFJD18iN9WsMnZh7nB0KGe
	evawDi1JoSthoAAOCGvFvkWPlLbPPx3D5fRxEsBYS+qWAURBPWQIMmc6na5+ixBir+t22OmfALW
	GS2SR0L4cDFAVLoimYh5TSBoFIIpIFLgNe5RQmw8A8tRDIJ7EevO0bn46BDpwALXdQkkC7DjWee
	9EUOu6D0rQh7i1XMNkllmViIouoMks+k3qLN82GUfg+KgzgdyQmaqkPlYscDU3JK0hX+J3S6toH
	s39q3Ep26PmI54Co1v2OgI984WxEH3gJH1tuD+nOMf0CK1DiHMqL50FeDjuoi0PUXT4U4ixPs+u
	BqWmlyOl4riI5nATCyUH6FNY1CPres1p5q93wEJfJPQ/Dl9xS0EwJwXc2bg7GjkYYD6ECZR3xq6
	AMsqMs
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003461cf.50.1796905755189;
        Thu, 10 Dec 2026 04:29:15 -0800 (PST)
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003061cf.50.1796905754607;
        Thu, 10 Dec 2026 04:29:14 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm61371975e9.1.2026.12.10.04.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <9044ba77-b985-4f11-9021-99d84657c73a@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:29:11 +0200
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
Subject: Re: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <aQxahBTYfnNKvb-vJJhSHhtPre8fdTAfRXAjhtQPqITsNUsf3qAdqn1sAxnufb3NxKpltXZ0D582JnXzOR9mQA==@protonmail.internalid>
 <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
 <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX7PmDzIiYXIAi
 u0DQUdR4vc4OYYAENRiaYaned2WLuQQi3DyQGOyhseK17jn51heVD+vPQ2gzWSciYQtlaEkVRAR
 DN/mfLw9BOgr+2ymFeVbG3VMa0eLqyU=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a9b1c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=GcbJ7pkdiHHq6avSSUQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: ML1G6r11TSlMXjrSpDiDEe8GsshprWco
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXyIRUg1PPjk1M
 Dia4pbhdgNL/FEkxVr5Wa6V5WsXtLlkIB6xA+ztVkaGXEV7Xt2Mj4WAXSpLtHFfpxLMbgATqcWS
 0+NwjtrQxIRpd6LxAWQrpiImlzeu0MtobW9VKFpx8qRYxBO+fEAxVcseDXaMSamDn0O+b1UI6qB
 +3/NneaDNCHztxRz9BfR1WBqbdEVf4AEp9yoVN1QeDem9/n4qCgdMWlN4kqXt6D3SkpVOL9qgN6
 4ryzclp9/a6YZWU6AG3ikcWRGTHnxcrVRlo/NGtuzPMNgnH/pODW5AsdcXP/cV3s7+DXeMbLG1j
 BZ1I+xtHe3TP2Vji1AEaw+4Bk4qMq3fk9X0yI9j321BvYE478lppp5iyjvCOZmhTqUpJqOSAxDy
 oE4khZ3R7iQuddH0vbjZJzdttj03rKNNDbDgXRHV5NIGGUuJCRVHzyyaqWc184obuOWYEmWuWCc
 LNd+xk8tyKSDMcxUOOQ==
X-Proofpoint-ORIG-GUID: ML1G6r11TSlMXjrSpDiDEe8GsshprWco
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

On 12/4/2026 1:14 PM, Bryan O'Donoghue wrote:
> On 04/12/2026 07:53, Atanas Filipov wrote:
>> +  clocks:
>> +    items:
>> +      - description: GCC camera AHB clock
>> +      - description: GCC camera HF AXI clock
>> +      - description: GCC camera SF AXI clock
>> +      - description: CPAS AHB clock
>> +      - description: camera core AHB clock
>> +      - description: CPAS fast AHB clock
>> +      - description: camera NoC AXI clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: iface
>> +      - const: gcc_axi_hf
>> +      - const: gcc_axi_sf
>> +      - const: cpas_ahb
>> +      - const: core_ahb
>> +      - const: cpas_fast_ahb
>> +      - const: camnoc_axi
> 
> Right so this maps back to the comment I just gave. I think one of these 
> clocks is the core ahb/axi confusingly core_ahb is missing from sc7280.
> 
> So, I think you should have an ahb, axi and cpas_ahb clock in 7280 then, 
> based on this list and I suggest core_ahb and camnoc_axi become "ahb" 
> and "axi" here.
> 
> ---
> bod

Agreed. In v3 all three bindings will list only the two clocks the
driver uses: "ahb" (cpas_ahb) and "axi" (camnoc_axi).

Thanks,
Atanas
