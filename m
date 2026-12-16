Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420451;
	b=yaTwvK7rK+z+89TltlS3sSSTsa+JZ3HnX4+z64rXUaS5kNYDEQ4rleA26j0rr8+opDO9
	 xBuUYYpqRZn6cmXLWmVVJXmL6AaG2j4nZ/w3964TVXLShtHz+PrtH/6pLij9yjlYbZhux
	 XnY9Xw/VLP7WSPZRTcVRDuSsGXoz5zfgPjNrTAJK9s4eFgNIxdz9a8GB/LJWaet0IcOT/
	 xOLP0JBGxFXamVIjpjITjWTEq8ix8bnAePypkEkxbzobHrNqlFMsqzjJNrh2KSoYXZ2ma
	 8AVuCTRLoy1rmahLDqe0WGkFADAImhaXvE2mYAAqFrGkuYJNGgSOfr9DWRXtaRv1CAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
	b=ycc7aJesYxg40rX0agIurYBG59atf+Qdf4Wqgov64wOnoFpP+N41CqhRVA0LvS1bucu+
	 pRFwlhdZf3fuQTMWAv0Sfc5/Ajs0lM5E8wRBaVsbJmbwJTt4AgsXthJfvaiR+tSx9o0Lg
	 L9s28C/l5wIpYCbALSXI5gDXp8fhu06ukAf6K7Cgj26CQfxppbDdVWcQh0raUX/02bUBd
	 OCwjMfP8QD/t8LtCBcsDx4mukSxiZn1iauX+U8AhcQwS9iZzKeS+p8oyIMqDG9JSyo7v2
	 F4sVOwukDtQ0vulXzzO/JhrBxdgYyeG5ySymZaO1aJBRwLX1Z7UK/RBX+kjY4yrGfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b4S5F3UI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UWgg/17h";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877E9606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b4S5F3UI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWgg/17h
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qExA009125
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=; b=b4S5F3UICSnmi9Hg
	hRGtG4N8zJz8mDLkGlJgTgZYh9w5zzepzIGcvm4Ve9k+QLSk9bKBPS1fHfrluObo
	CbDK7LjoBP2ru2XwZPeEu8G9WzzVG5DQgTX4cGyIxO7URhszUyMcA8n1UmBBxoKX
	T7f3RJGYefRVPAHDjCKwYVZChXaO6hr12ZIGsFPH/0eRelDnPHScY8V/T7ihZ1qW
	BocEQmwN5LGha5EEOd1b+CRy9C5bFSAKJQpRyzeGvKbRMURPi/IqJrQCKRKKunMj
	mMIsjEpp8mybMeeDb028OuXyxN2B/LqvLYJ++rFGjCqeTI4q+TJrMx5ru79t1mVy
	8Gk7Tg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gg1h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:27:29 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56033a7dc23so2242311cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420449; x=1798025249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
        b=UWgg/17hu1KcTA/XyTYwx3J/RgKh9MScXUdmpl6Zvjcsy9bc7pxZsrrVMi3a3EHQ0l
         5X3yGBPg034D7T7M1bna0YkLKEtH46u+ISR1u5AAjfdDgYsPgE60duG0GUOG13WRNcAS
         RrB3vUQo2O6SNdk25sR7WLmznjYaXbOm/0SRo8IbO/eUMg4HWQjFLoCRj6vv9SJy7yOr
         7NHz2OvDGz2nGajSiDO7vNV5Kc2rp49HHh9SkB7xRR+9EDkMlro323JEQ8Yj2OqFlv5K
         RkqaAN31ZkaYeIyzepYzL9RmCpjwKZpeNjSNWh2E/cr1OhlT4zt4armyNyy2WZ7i2X5P
         U0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420449; x=1798025249;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
        b=TfgRbucKgJeFv+OIip+Le3QAIBYgT2zDPwSdGzciFYK9QVr020XfHrYwXYi2NuqAm3
         X+ZlqBhgOr/aF3cJtVcA/1S94RNqbvlj27wNvCVjcu5jkRiwTFOGclUALoweMioEElDt
         10cwpAMRwLWmXTBIROctjwA8aL97DP0eJuX1VUH0mKGX9ypOqFR7zHEBM44ZmSfWb3yN
         0jA/Cl3LFBsLAuDVlTHH4B8zhu0F5Z4Gr6ctyN7jtmUdrvdRwSbPSl7UpZrSZd63KiQb
         mt7R5vuPP5wABXHpsA5rrRqss2CqEf3xxiaBoQP30qU7zCUT528oJLO0mcvGtmFmiyFZ
         c1uw==
X-Gm-Message-State: AB4q+uHFRORJBIPs0ZUYphGViZBW1e6o/VaJm+hNuBu5yHTphH720ung
	A/gL0Pl6aONm83xGBzYBRMmaWaNRXBOwSLjS+K34ocawIPn2Sl6l6MI2zsrNASj+LXZWpt5wIOQ
	tHwJ/tvsANK8cN4+mu1B2+91Xjsrg8gm37IUCGR77PFbI1ds7Eo3CGJIM4gKH5WVOKy39
X-Gm-Gg: AZFdTZcrXjuxZKrwnACbmuHE7/EUiYrYqWlPWwU9Bnxz02VpoclTV2MQTI1l3lYqwVl
	uMYoJXKvOdCg5aEFWmDgwh5uc8rXMSBOk//IW/oVYWGaEDnSDZZbbliqTHtjk4PuXmq4lH3hU90
	Y+vzy9XpYAd2cuiMxYtj6MBMJLYkufDy4gYW2hbusy8o/TRRoCf3cgmMuNC9SBPwxcMRevFRy80
	rpQIeSVhxg8x8/U6/+jpPFQIbU8a7BWpvYOqBifNsrN2B+I7txNOeZRm6gq+2VmZoHvajeofykO
	OTJKA9XHEV1zB4slGdipN7+rVYlOvwq5bxJ64Qh4F/8awklnkZUncFRYuy3kqdvWuRBBj82y9dk
	jQRxmYWvq2AuUDkGoGk3ISIZWwEEzHhya+AP+xGt9WmrFxUjSrshiF7DFDsL4wQw8CNTbTyhGZL
	0h7bi9qQ==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44648941cf.0.1797420448586;
        Wed, 16 Dec 2026 03:27:28 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44648501cf.0.1797420448043;
        Wed, 16 Dec 2026 03:27:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm69791866b.49.2026.12.16.03.27.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:27:27 -0800 (PST)
Message-ID: <558d9c02-cf61-466a-be4a-604fe1d5b341@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:27:24 +0100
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
Subject: Re: [PATCH v2 7/7] arm64: dts: qcom: ideacentre-mini: Fix the usb_mp
 port 1 repeater address
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jN1jyJHLi2oXz_lfApChKbZQwkfofg6u
X-Proofpoint-GUID: jN1jyJHLi2oXz_lfApChKbZQwkfofg6u
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2275a1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gxl3bz0cAAAA:8 a=rf8Uun5YVxYcdOyL4ZYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwfteIu5ij1vV
 VmERPw3LJEU3lQ2kVeKoKMRuGgZPkQcVdFAFR8e2oNZctNRxnxS7ncIdbeEp+Y54KohBri/mQsP
 VdY1DTO/m30GiGAaM1e2lMdlAx8utpQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX6OzW1g35F6xZ
 YOR0TscLJxOlLKBZERTcnOms7OTzznsrWkPaw3eMGwBFY0b9BuEcpwMPS0a7/ymaI6lAyLxuvvU
 a/l1IH9qubyd9swZOyYgRs4TL7Y8NS3R1Z6TF5OeTAjWZKJrq8XBEL9CHxKl49m5/nIwHmlu9Qw
 B0kVtV4TW9omhEDAsgrXqJ68+7CdGU2JQmLRftBIuwpH+yiItRefD0Ak1xCFalhYeobmv2M7dpA
 n2oE1lR9akPcV2oR1qL1v2fR8bRuJCKhynYthJpClAZReAwfHpfHS7F5PgChqlxx22Nf8liinw7
 VkGzlSsBR37uLHSyp9pp1pQdK+MdB79K1dSPp6TvbjZp09rcc7lMQuGUOKD0cfTNHzaiis6Q4zN
 CELv9v1DS69KTLxghmDJo9ZJ5lMT8Zem5lFFDBXkoVXn3J2QWlRgNogEZgpmQlTTQSYnfzoTUpv
 KGoxDX8NUOozumZQNIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> The PTN3222 eUSB2 repeater for usb_mp port 1 is at 0x4b on i2c5, not at
> 0x4f as the DT says. i2cdetect on the Purwa IdeaCentre Mini shows a
> PTN3222 at 0x4b and nothing at 0x4f (Linux i2c bus 1):
> 
>      0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
> 40: -- -- -- -- -- -- -- UU -- -- -- 4b -- -- -- --
> 
> i2cdump of 0x47 (the other PTN3222, bound) and 0x4b is identical except
> for four registers, so 0x4b is a PTN3222 too.
> 
> Fix the address and the node name. Label, reset GPIO, pinctrl and the
> phys reference from usb_mp_hsphy1 stay as they were.
> 
> Tested on the Purwa IdeaCentre Mini 01Q8X10, Purwa (X1-26-100): the
> repeater binds (UU at 0x4b), and a USB stick on usb_mp port 1 enumerates
> and survives suspend/resume.

Did someone test this on the Hamoa one?

Konrad
