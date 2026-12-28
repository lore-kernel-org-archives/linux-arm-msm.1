Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451320;
	b=HEEsx+tLmvtmXhhDOX1Xp8clI06noKwbYNucisZLy+Ge7OmO+Wf/pZDAMb/AhKls8nSN
	 aokltZiweiVc07AuwoGTSP/PCzeGhgY1NOUI/8enOfBvVMpLUl0IDPeRSwomTYPc39FaI
	 4280jP/ZTJM5+1QdIH9tel10kCbdcRoINnIPA+anKaVrFEJCbWwcgMdfIAhrQ5QxJsNVz
	 nsBgIh9cBy7UDKlhRPAMGNSt9a6B1dzq5lHK2demkMCV18yBIsP87CFJFkqIswyPeoyjF
	 A9yUrYxBijh7TaakgrccdEvhGnHAp1HEQZ34X3p2oBiigt9rw11ZZ/bwgDD98cOXHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
	b=kDtr3zZVdMHLCzRLN2Z/WU1ycN9Qbbp8PlfWuCOS1Ad7v6/N2++Q/RomM6QFvoVWK3os
	 p+T78x/UIcEp0cAV1n1FQzEVkALrkDwd8648aAg3jZHZW2KQbJ7vq2QS0bR/6m26qvx1b
	 Tf1zPlAhmpvhVQH654qNHVKP4oa28MjeI6/liC3BnxFAWuI+nbGh3P1QeuzN29K/bpOqf
	 LakBCk0AuNjJtONQlHfxY3m7vE1OjZhEG97x7xnOiwMmtEnPQ7mPCFHvIccuLnWJpcvWX
	 E9RsWYO1sdLcJY/6aBdFIe5XCUpAH/4QgpWD//xlRXItSd+XWwpTytW54ypVUMdwGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K4njb/Yq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E64606A685
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E64606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4njb/Yq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pJbW2618373
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=; b=K4njb/YqMAjHoacf
	5um0DxowHXnKjHv7Kat7KA+1Xvw+NLAWwv8sWrSyH9N3SC4E/DtjByHDmXV9T+o8
	4LPS+WQR+Q+xT/bwd/6OYGS/abQ3ywS9RuLddDGyN64VX2vvljGEmarZZU1kZIao
	s8NFaRLlbfaQ7SHjYAnz7ESZrnuPTwPedT90aCHYJnW2hS78jGcUFiAaN/z0q5Zx
	CRYfsxOt+Ru4xHFO7oOZb3zlP9OW8ug4OLfgSuorGsaZNaZozrtuo8QMPS7lESOk
	PRb7Wj285dzQOvup93MIDon3VPpILnZticn9TpMsncgo6FlBE5zMs3haX+rXvOYl
	NPe5Jw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vqk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso5007423a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 01:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451318; x=1799056118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=j+lpEk5lsLx4bhAQvAuLsp6ozBXkwwwNPmByYioDdcV0LvRsAMsKMQbGCNW2+mRwk3
         X8l99PD1LS13+dzVbFYmcbnY3gV82MISOCSweRZWaDifFn7wz80TA9M7Hwc2QP7z8Aaz
         iq2VxMwMrseixdZH+d7WkmOQ9HW0irUuNHJDzKauhe2v+7OEwSQTJsCBLu5eSMCHzahO
         11f2NZyImifYqgfjhDc4rF2XHSroGAW2MDx+CmV5cAH5DuMhQBiYSL86ziQaf4DbnjgI
         VmznJ2hveI5NMZyVDy3L/DvlZMFvnqz2NiU8daYbCZXjRMD3v7k07Rp5VGEmnJIUx6T/
         NJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451318; x=1799056118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=hZvM01tExPD0qD7SyPzZkSbjW0LmrjAJjsq6jPFj6BJ5zIm8MJ71VwP2EAuKs3WbdK
         AFmAUxhI9gipFDGg5O3NldEfGMgxKVj+Ai7GcBTcNJGY9UzrQqx7o6Ywq4ZI36zT+s9g
         NkJAGDCLbipECSVLopEU2KN6Muhle1H2ztw557ni29qRH26DrftVD2tsP62cL2Nsnw+a
         vfRT4gkd0IvBpB950PjXCZqIcBzegK7h0mNn49T+1k32chIsFK5+husyCjsyeig/LqLf
         QC2jv9pDP+WiUZbfV+RJ6itK4AgchhfhpllwOTCCSVut3X+rxEcbabJttyZf5agnbOnh
         a1GQ==
X-Forwarded-Encrypted: i=1; AL+hErGOpy7lRjWr+NVlKQ/YdRNIfjIfM4iUdmx+kMruXutfQDWGLeDcHv34S6DQuNVHBHtM2Z0FJo62OSTYsjz2@vger.kernel.org
X-Gm-Message-State: AB4q+uEOhkGvsp5bE4ywD/G4/aZz8vX90HDAmAy5hC93p9Y3vKTrG0Q3
	Sz8LKc9YlmcF7ajBlgzoRgTUbsLbF/uQDe/AXlbbHiHPinYjtNx8c4t2ReES2b8CgIVBL1cFKRO
	HnYwtx9vND9erzAlQNE4LqFnSbWTq50JZj/Tdka+2BLI48skGY01uZ/XHB6Lvx8gAFnwE
X-Gm-Gg: AZFdTZf3Nqnu5rLGpRqNusmYPu/sBkzYk/PIKuTZXt+peg5PXI8buY7lZ7g4je0+obH
	u3j0bGK4U7ZcDvDQidIYfoWKmfKk2Mnf+LqM7JDg3LWe9HBQ/b1kNTvzLA4oQbHWyL4rMp3M2jx
	EB7EoZSFD9rGLtbtNdY1QoY4sm28hsg8P9IYlXWnZVw4hcZkTkfB99nCWgE2NTJmsxV2QsQGZuM
	mTi51hkf9cLpNmwB1ItH8zln5E825AQYi2f0s58x7+XoP6PPWnUv7ReNOnYEP+58yoxuDR5XYQg
	BF5AH6ab6NxaiZV7eyMrbzJ9uZn4zLAUaK+/VMdyRcIj8ph/mAxAmMEZnjTmdN6Gz47wPXiIzgX
	bgFTbWhPuY55uObArXZsU/rerjW5dB5kCgpQ2Hi7ORMucYWZYxFu6wT3k5fqBk/yJ2pX5/sUjzR
	C2qcReiA+xq5JDJA==
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808034a91.49.1798451318432;
        Mon, 28 Dec 2026 01:48:38 -0800 (PST)
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808018a91.49.1798451317956;
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Received: from [10.218.4.26] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm40029097a91.15.2026.12.28.01.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Message-ID: <dcfae5ec-0b71-4109-ac7b-118487bb9d09@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:18:33 +0530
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
Subject: Re: [PATCH v6 0/2] Add Qualcomm I2C target controller driver
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
 <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b323077 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=TtE7i8I6neXHbxci5zQA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX4pWrubjkI5cn
 KQReZFC7MI7bwVsr86Qe+BCPT+TNBH254nMwISFL1RPjYrNkyod4/mSXYuFjfc9HCBRjUh0GNsi
 l2yImsv8Rm3m3dEObAaAI0IurqWXBGfewpK/4+vnlQPe9EfH3EJNIOITRrKuTpk0DVQ4TMrpMiz
 iutIREVCa0SDV1R+nhkxUDW63HVy5uNA1bejS5cTB6vwHQ1XWOXU+E5nC8LFenlaj4JW4mCpyfh
 DjgIEm9HJkUfr1aTtgRYfDUiEYnSCChZElSbKyPZ7jxW246fMjcdMuns8tFMNRAs0f1aohDS9vx
 jHd9CCViLkLjuDr8+pj3HQal8VgMbo2+INxhDCK/2wmniZVem7vsGkpLemv3iFEH9B5vOGwAVOW
 f027farex+W6CQ4V3trd1gXipU20v6qa9kmp3p44Qaf4Fr/mB6lFBRVhcMukl9aNBIq0Vq0GOq/
 CZ1jmcpb0FdNMd0rJOg==
X-Proofpoint-GUID: ETAJsKnqJEgDgf1FSxZ7EMRTlXoMIepD
X-Proofpoint-ORIG-GUID: ETAJsKnqJEgDgf1FSxZ7EMRTlXoMIepD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX8kY/DXfONHIF
 90R4Wz07YOJzMxbPTgE9bTtWZARZbWiOEMl/3Oe7wjswbmxcURmJ0U+zmcdVcVk+IITy1/rytLp
 pKO9+9uPxJX83joH8KH/AGAFG7OhZxI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280037



On 12/26/2026 3:13 AM, Andi Shyti wrote:
> Hi Viken,
> 
>> Viken Dadhaniya (2):
>>       dt-bindings: i2c: Add Qualcomm I2C target controller
>>       i2c: qcom-target: Add driver for Qualcomm I2C target controller
> 
> can you please check Sashiko's comments? They make sense to me.
> 
> Thanks,
> Andi

Hi Andi,

I have addressed them in v7.

Thanks
Viken

