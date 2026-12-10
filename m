Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880047;
	b=NL8qdc1RzlMKLqxrRKRV4wmDlIS8IO9aB5C+Lf9FMhPlNip8MB2jV7VsY3gLI3vdT1Cp
	 wXtKTKTc6BN0OX5LuHK7muEN/V2fhmd/4Go9uYuOjxUZ76eA3Zf69TpOvluNmzUdIAqNk
	 ujHmXUz27F+WGPYO48PwPGg54KTan2MuCZaFVxRt+0jYyrkjm+MD9EDs0SgfLZTlYx6wC
	 /ZvHEicUgnT/5Bz8cVbboICDIJhsXMAOf0VNg7kW/KwMuhosZJrSpY9Ju84qmg+ST3/6G
	 JNx7+HwdWXMycHbz1R9CnVo5wE4lJqn4/HXUOeymBEHGtmSe+x+KoCoB6YWnZZn8IyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
	b=E1VU2XI/LIKj963eL86JPzGia06MC7wFZoexsKcVI7ro7AJJ2iOBDqyyjDi9f92C7Cs9
	 +FW3FRXlvnetNEP46N0NIZ33C7jOu8uVnLv6Xg3qgIQEhPTfBTrrqeT1z31puQQ2Cslvb
	 iwpP5DOoDIKrVnP6RWpQR5vIa2PZHUszpq243PwPQjIhNVLJUDwNeOMXLbcdU4pvyaqFg
	 XbXRLVnz5X2EY2TKPz08vBkYQq2xNSr+hTr/4pL3rp45jqdd8D74tzazKhCReeiVaCSXw
	 mlyF0Jeb6ubiIwTEopHS7JKjkeifIqmlR/V6MMKCjFa+3gEYpdY2M+sPL1aqJnLpS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB02606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB02606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2eQQM008894
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:20:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=; b=AHHZBCauWEEtYAMM
	OJhHls+WTKzTsFzvQZvsKrM/mJ6W8LE274q7vu6vS8crNjt6NVJgVOKzkp2mVq1h
	ARVQwJLvNzpZVKrNBY7wFJzth6OJZE1qOVSY9qXN4NuNh1GtCzzwr8EsOR1kECPx
	6lHdlXs08CkQwlp+DEXRydoDTa0zV5R5kBCwTT0jCOyf4DixVOI3o3IKhTWi2FeP
	Y3IoQmAcoMexZLsxeUKVuZRT1hWvjn3gLP2Gfb84To6xCH4uEkrj9GNuDajYgLxA
	gzPGFZqDfx9Cc9r7ZmH95RA1pm6ZwiydnPU5szA80g1co0jgSpYs51Y7A/I+p/ml
	bFylIQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg01y55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so3805425ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 21:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880044; x=1797484844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=Ppf94LAilOPlNM4j2zeeTKj7B4N2W1OI822RKP+QRVa2IzSBktjyNY8/fv2qXwCTE2
         h7y4IOBeCeKRMPlQmC9aQMjocRf9y3fDXOjji6GM+yt8ZgnHVTQ0hqwkKbpEJokZ0D+K
         GrgbYXufIXQOZijJuv14X+jaMsbDM8NhKKlexHkSiKgn+nfZ6ZQ0Y5b+9mv3+xyd50ub
         SoKLJT/NI/MBhPRihUSA2UvJxQ6VTGjZOJ0ymqZWmnqI9Mf9VjtSRSgXWy1qXvb3AmsB
         nP9N7V4lT6N6AA8/8m7ShaEjA+sySdTY6BOa7KjjEnvugZO1wFFd9T3XSmTujyprF0hO
         +BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880044; x=1797484844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=1FOtt8zWOYm5OhcAzKEFVVwJazicSSTNx+p1DzgIgjJDmmBPoAg82Qw+oEH1846Vd0
         g8Ertj2M5g5fMJALUvwl2jzMipR8KTJXr2LodmfwF3UiMSBCIjZh2xzwQQsIzX3Hy0Iz
         EwBfM7S4SxZMBNa14vpBxIXnfbgY0kW7/z2ix7NZ8G5mvGZpfc2oJ6N8tHuVEk/txDzP
         c2kf1w9jXaBHwfMI4Tq5rYxX4zxRXxBZGKmN2EJ/m7F+HXLJxyqzMVCYmld7fdgeqGEE
         QFjynrAuu9O50WdUBc0V2PvZ5oJRs8GaZsgf3PAIqTRvuqMca4mo83DQb+lKrtQZgQ+4
         Q1gw==
X-Forwarded-Encrypted: i=1; AL+hErFRyGlLTg3YuAjWi1USzhhyda6iJZZGkwO0SLUjFwMvT4+UOu672uXVhRmn4GGOLjSuPSayRSFrJV1Cb/SP@vger.kernel.org
X-Gm-Message-State: AB4q+uH/ystOuZBK9KMLieuhXIYV6SSwCG195yo2YsI/xZJBLzwEb3UM
	By/6DMtGdwZVUOtY7T7SFdP0i63pt2m7df761HSdT5ROn7sxNLepOArYyNFhMz8iTn3relbi6Q8
	9bT+9JnMCveDwRoYlZ3AyKauZ2ZVsNtjhdj7rPxYSt2d4giNmPg3ZA5k3UjizKzJYICaw
X-Gm-Gg: AZFdTZcQ8MtIzcjp12DNLOtV6aX2ygMs57wQA3u5//ve/tdk8tymoinFdVKT2kHj9y/
	Qp9VoF9xCkOxTPWfw+S3IPxv04TQ6eOCzEpq4vN7tEP5QkgMOjAuJXlkDaSeLjVbQLhcm8uxl/D
	bnGheGi6Y5juP1EYYvsCxsuMpOrY8X7VMFcx8iZSRLBmoa6glYzvMMfzfQcdwPSjIejIpvfctrv
	ZU6wnImDiSJ+1s04skw+np9Jtsp/F74/LYQbz4Vr0j3IG2ksHcffrbQ0HB4MkP+/VFF/oYf8b98
	VIBRSCEfuwTQxPLwoE8+22zfDUSiLO+hQdStLthVzA1lkQEHSkNzThk4TFzl45K/PDB78rAP7Qt
	tmQx2pX860nYmzanSvSYyoqZGlxz2StjlVj9dL76SAHRONlaBbhmOgzaAmwV+poTFo78vQkbUv6
	ktTsXfEvwRiSaFPEmKBq0=
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52256085ad.6.1796880044473;
        Wed, 09 Dec 2026 21:20:44 -0800 (PST)
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52255685ad.6.1796880043919;
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Received: from [10.152.195.205] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5872sm30478945ad.25.2026.12.09.21.20.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Message-ID: <41947093-5fd4-434d-9e4c-6b0d2f77fe23@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:50:38 +0530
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
Subject: Re: [PATCH 0/4] arm64: dts: qcom: ipq9650: add and enable various
 devices
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <axM8i9ZuPp2m0Bef@zenbook>
Content-Language: en-US
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
In-Reply-To: <axM8i9ZuPp2m0Bef@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MBUo8KoLyKIqnyrn_fUtrvJklrGVuTSp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX02KdpFE3n05U
 MrTrtmv1Ie3RI3JW/D2z/t1LAIwgqSvhMuEbA8xSbdQS7YXgt9kYZdtY80fAR9a6nrEBHIHASTd
 n7F+A5y2alEzJie8WBBdtsCi8/iCHX87dztrt/B8gOQseTqt+WltA9/98KGo6mK2+Gcg3Bang7+
 OdQD3JEy7Jmb157MHpsPQ9iH9/oJ/rv6nSUk8K3h9CHWZhLaNorZP4qKwjGlNLYxvfxfz6ClFn3
 s6QrFRj8jBGAGSy9N0dgReHze0zXA8v8+S5uSkJE+CMw6BsxWuoqIQwts2+rS7XTJmXSYVG2PMz
 fsuGPNuTCiyt1NVAAu/ldD+MDJD5sTWzcDVKcVGTe5O4d7pGm9fNeARLa1WeAwhOPMNNjB2MxZc
 IJ9CpaYB/v9lO+ozWNWeaFRMgyror+audYg4O8iiIWeJ2569FqALoWD998OsdcrMBd2b8mR56eI
 HtCt566M+0t6MqO5sVg==
X-Proofpoint-ORIG-GUID: MBUo8KoLyKIqnyrn_fUtrvJklrGVuTSp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX/AzHp6R+AHbB
 PGQe4IO9jJTQuJuWclcwT7SiNevDbPuARt8kY3Ylc7PzsON5jr1s4fRv5lgKyhYviIWlMfzknEd
 UJbEO58sDRWJgQshtRRorOAY9byzypA=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a36ad cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pquNMGYyqBtphdk21qYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021



On 12/5/2026 3:50 AM, Bjorn Andersson wrote:
> On Fri, Nov 20, 2026 at 02:29:05PM +0530, Kathiravan Thirumoorthy wrote:
>> This series adds device tree support for various IPQ9650 peripherals
>> and extends the RDP488 board support.
>>
>> It adds QUPv3, download mode, QSPI NAND, BAM, CPU idle states, USB,
>> DSU PMU, LLCC, SMMU, and eMMC ICE support. It also introduces a common
>> RDP488 DT file shared by the eMMC and NAND variants and adds the RDP488
>> NAND variant.
>>
>> Additionally, fix the incorrect TCSR mutex address range.
>>
>> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> 
> This would add a bunch of dt-validation warnings, please check.

Thanks Bjorn. dt-validation warning is due to the prerequisite patch is 
not merged. But it is available in linux-next now and no more 
dt-validation warnings in this series. However, Sashiko has some review 
comments. Let me go through that and post the V2.

> 
> Thanks,
> Bjorn
> 
>> ---
>> Kathiravan Thirumoorthy (4):
>>        arm64: dts: qcom: ipq9650: fix the TCSR mutex address range
>>        arm64: dts: qcom: ipq9650: add RDP488 common DT file
>>        arm64: dts: qcom: ipq9650: add and enable various device nodes
>>        arm64: dts: qcom: ipq9650: Add RDP488 NAND variant
>>
>>   arch/arm64/boot/dts/qcom/Makefile                  |   2 +-
>>   .../arm64/boot/dts/qcom/ipq9650-rdp488-common.dtsi | 376 +++++++++++++++++++
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488-nand.dts   |  17 +
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488.dts        | 183 +--------
>>   arch/arm64/boot/dts/qcom/ipq9650.dtsi              | 411 ++++++++++++++++++++-
>>   5 files changed, 806 insertions(+), 183 deletions(-)
>> ---
>> base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
>> change-id: 20261012-ipq9650_various_devices-fcd1e358cd1e
>> prerequisite-change-id: 20260820-ctrl-6015e1503b24:v2
>> prerequisite-patch-id: 648145477ef49e49ea4eac0423acb592882281ce
>>
>> Best regards,
>> --
>> Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
>>

