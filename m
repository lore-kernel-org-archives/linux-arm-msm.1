Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428883;
	b=sRnbUDSagfeW9Z0ctfaG3bZDo8NXMcY8vLqeE0EsAzbveWKzYCRlqbpjAa5cs2QLWldH
	 khQRs6vqdbw40FlZ42wGC70X2L3GGRB7MDgAE5W90XXNAJYY+vYbrrFhOrlN5V2TOeIpl
	 hjXMG6aVw7QRELQI1Jte+aQAZDAYUOIgcN3yN4sWckk2EV8XytxbEVsQRrJZy3jfyG8Ji
	 X4W5v8mVrn8OqWDdCD+tGeBtDHTMPZyBrkpPtCBnh1qflM+dzVRUc8JVOBDS5NdaM4ysd
	 5aXf81Ozz8K8Is6PBSGXMAFPGN7KmdNlbVIpg4qjroyTgnyGBaiznJqb6R3CR7JNlYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
	b=1gzP/MoOC9llELUT5Xo0iTROL8ArHWemjD+vLLhTy6tD3GN1WjS/YqsNw0KTtEBMI4EG
	 JlbAWn3DsNx7L9EaAt44LWZddMH0+nlZZBLRg4dyjx5SxApB8g/XDRioWEHngbwg6epww
	 VLITSntOyGmI4pqqvUWUW3LGBCvi0eUuWIqHvahlTMTrn1LTSPPi0JGw48taRMmXmpYjs
	 7RfKSzFng9xrloamQkyp6SICj2ftyT4n1ptQMi+tZBEjxTdwhUBHE2nJCUDT3o2ZreFbO
	 1lvUjZ8HURJua7Ms7hfzpaBFc8pUzw6eVbl60UahE70wEHYTyVVZydhTQPHDSwc48Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbMaNr4K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifCPevkk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BCA606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BCA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbMaNr4K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifCPevkk
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDNF088760
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=; b=GbMaNr4KedyqForK
	TeXvXtksnZYyezNKvmhXYrlT4e/4MNPjMZc06vX1j8qfKiLFSmhlYE7TZiWpICOj
	ickjPryIueWM+13UZZ2iEePF1XzegJC82CBS/i03v3tIcN6DmmNHljz9bbj+JhIl
	e//4+ES85ZAPnKK5CU+ycXA7KTipU1ZVKk+BppKQEyeGES33myl35r2FyUZaNvHu
	yc+z/W9nfBtwj0A02qJ44WRWgWivMDMGzTio4pNWcoHtbrTgoomMiPNPFpAKqk4R
	zfUUJmI8YJq1oxW/zPFoGlxQOSK3yEsjq1MXRI8iLv8SpirnputmXVJsR156Wrdx
	f2214A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2wq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:48:01 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db02f5350aso39212137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428881; x=1798033681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
        b=ifCPevkkOGquWRKw45RuXHRuJ+p9o69PtfAHZgAHAP0IQ6zwfOwtfyHHUBLJAoUejJ
         qdri5ZVTxpAcicbuFuaohMGbqW7QYcsuO3bjIpBUDNILzKnASEkTFg/scD9fUTNSjzD7
         tuEte5Oajr3jKH+litlKPNwFQpc/ZjMp7BWL1YqGSg1k6Dccflw7xcLI9cBKE8C293bx
         EIp8+dbnCNrG4NJLW2J2k9eSCbZiNPljdYG05pJuUE/M2ZKX0iroqlLvBPQ6ePi18F+3
         T9ALb0uyAiTvPAGQgRv1RfqxXs+LPmQTShYx4g+tYIykPglsfHtOxqxTfjYWOyul6JAY
         i1gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428881; x=1798033681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
        b=cLHhgkXl1UQ3rh4Qn3iWW20lIz1oIkpE5pLe4Iv33m/Dc4YYRnjIfH8LIF8J6J+9oY
         rqYpx59FayOjDwGjEYyRap4E/dyi5lN+NVYLoNET/3NM3V5/j+Bq3pI0l2LpLQ3yZh3r
         fEMWxdQyKRajpmyVM52Hjofv/RuZmulyLSXb4phSC3dBaPh3tNIjiGiJT7wU3woM0Bjs
         EqFpw5nogSpDZzEvYaw5Llyxnpfe43YmRFSwM6WZqWHentwNTNH3y5bCs4JBrFYbiDQR
         /l6ue+54h5LPLR2Njffu1Qx2sftp/RO4OOmg/2ppOXkEZysGZ6n/JHbjCWj3PCSC7D8N
         UNHw==
X-Gm-Message-State: AB4q+uEoHmVoCGbmsq8y4X2IeemK1pVEbK2ZlLpVdbBG7ISKjKOxZK7T
	EtJqGRI+gcIvLFUbla+gtOUYxqag2AqkNd73cBn7eRhcf3X5TBcFOCYkeMhu9/04S+DaqaUbRzh
	Ofo9HGE/K/4cLPyuvaEqnKGQcSvBcmgymnl8tXz8gUmf4ODcWMNoEK7oqo8oP7uKv5tMJ
X-Gm-Gg: AZFdTZeaACt2bVC4rKAY2QXBkho1lNN4Wfah8qKz7shVfuVhWTuuOGJB8N4NK83VNWS
	GG6qlXvl18dkZ4UHKYgnR9gzvfwKbUEhbBVhSQO3rSKo8gUeiBn5mi6GPFIkQ9hQZFwx3dKNKlH
	tj72rGY6eMQr7Rb9OwLHiAA0tVPTbOGmC3SMEvKIoxqnZ7gZxY9zXsMvdNTET8aqIwHtWpVgQtv
	Bgu76LcNO4ZG11D9GtjvXOvxGuATIAeR8k36k+KV9kNuObI3y5YlzAz13BBwT2iqkzl2LzkYRMj
	vuPyrgWyUj3h1cSjocVenyW+u0CIQnfDczutqegGKK9UCQVeOBE/0jDhoMcKpf4ZWQeNgzF1yzF
	Uf0J6rMsYREYt5N+DjmhoO60J6nLLGD+feAg/lpBXsyRGaclASR/JZvEglL+iHOEMf6V7U4Yt4l
	CCzy4lCw==
X-Received: by 2002:a67:e406:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbcfb8c192mr1282115137.0.1797428881077;
        Wed, 16 Dec 2026 05:48:01 -0800 (PST)
X-Received: by 2002:a67:e406:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbcfb8c192mr1282095137.0.1797428880566;
        Wed, 16 Dec 2026 05:48:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm1770776a12.24.2026.12.16.05.47.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:47:58 -0800 (PST)
Message-ID: <ebdd8c4f-19ea-4015-b425-edf0819502ab@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:47:55 +0100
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
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
 <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
 <a88576dc-2842-4267-82d5-7f0ea6bbaa65@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a88576dc-2842-4267-82d5-7f0ea6bbaa65@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b229691 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=nt1csgh6x0J-i3dElIoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: 61aVZIGQMZVBgnCecRMeGl-kO0KsfZgN
X-Proofpoint-GUID: 61aVZIGQMZVBgnCecRMeGl-kO0KsfZgN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX2ECvZZlNEUoM
 PcixwUNuugJrWB9Th5QGZbYQfnNb7C+7Arwp3f9fhhRqEjX6Ex8ZqcukvoI62b9oknpmp1vW8g1
 xbytDDZE7t1w4Wp7k7Iy51qS8llRVK8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX7mCJJDNroEAH
 sEdWfsHziFqOpBNu0Xga50AhKNehgXAXHkH/RVqvm51G/NR3KAftAT2OSEbTf9MaSii5Yd+JnIx
 y9e040oD/Z+LMrmtLuiXLXvqm61aWeC0sQXC1dqAWAS2HQyNVdeLv7D7ixdPDuON4lnFQ92J4/C
 czGxPNnLLcDmJCwEReOU2PmW9WoaF8gWVeOvgujXN+H3mQ6rTh7iqMuLznY6XoDRAjS7/LWdHME
 iZdtSZvUcdAO23RTICt0uvngZ1bcIHIhcj4yCXrdFa6A0NQNB3/803K/LxEO4cLiOPObA5vlbp8
 FnOAQBAxzGI8VyAftigzEXAU6GTNvVE/GPBUbaT9Bn15sAoRaDf6YPcjNrNCAmgf4KM6chM5Chq
 2R2BZ4msj2S/RdyjizyBJ65q5MuPLOMsI30uB8sMMSu6XABItcQvwjvhJYfExtdM8tSpkw8nMj7
 5NpfRB+l6de3/zXd1Ew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

On 12/16/26 2:08 PM, Jens Glathe wrote:
> Hi Konrad,
> 
> On 12/16/26 13:31, Konrad Dybcio wrote:
>> On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
>>> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>>>
>>> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
>>> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
>>> drives, in pcie6a and pcie3, stop responding within a second, with
>>> completion timeouts on both root ports [1].
>>>
>>> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
>>> as vddpe-3v3-supply for both pcie6a and pcie3.
>>>
>>> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
>>> populated; both links come up Gen4 x4.
>> More importantly, did you do a negative test? Do both fail if
>> you toggle the leftover pin?
> 
> Yes I did, TLMM18 ->0. Read I/O was running on both drives.
> 
> [ 1330.516273] pcieport 0006:00:00.0: pciehp: Slot(0-2): Link Down
> [ 1330.516292] pcieport 0003:00:00.0: pciehp: Slot(0-1): Link Down
> [ 1332.772808] qcom-pcie 1bd0000.pcie: Device not found
> [ 1333.844677] qcom-pcie 1bf8000.pcie: Device not found

Great, thank you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
