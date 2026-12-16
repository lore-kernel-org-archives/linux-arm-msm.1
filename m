Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420710;
	b=TDsoF86qX4jvDBm+kMH8AzrrEDu9yde1UeiVnldUwJWuneK0XrKpvv0X5XmkIDivShtY
	 vnsUJsrHbOkoTmetsdoGoeRjZJkMbiTJu7UGfgGdAt/ePYDJQlWzNL7tEFXfEI/TQBlEK
	 /ca47CgWQM/gFeaEUBLcmjdQjJJtD+s6h6fLVlVbc4w3EmnBLnSrcduWEVvvP/CCVHcqc
	 ETXd0sqbV5zQojovLZm8QPkDle7qSfYHNOqC1tNHNGseuHwnrLT1MNnzlzP6xwa/ikJDX
	 NeFcraoyIXZtDsdSvUYJK1XafNG1a4+NR7Bekz1l/v5RcLorGMpyTqfZSYYZtLtK++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
	b=mwmmR0I3Em+iDh/B1+ixvyyAp2KptGuEa7kHA0gKqI9wqd4YJpAn3/nYEAC5cE/olQYR
	 AquEyNHXzcgSJ1TLEws14j/Jk8+XH5Wnj8tvErZ3IHxJe141L6vfVCt2KNQ6R0WJDxHYg
	 hFLHeOHHe2p7mkyog+U8fpuqpf0x06IjAgRdftcwROgQNBMl+PkrYKy30p0AiqxUaLsB1
	 e3R16lheCD0vt+bMT0OCYol+OgjBAv98xI+rcUFEF4tjexrXacV0rxObNHGKs+kummrAh
	 1/IEz5QXJ1g880B18gsGHUq8ck3NR0d3nVsGvVN94uvHzjXbCG49/jNjFLUr6ZzF4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MS9Q/F5N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey0XwMC2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E037C606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E037C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MS9Q/F5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey0XwMC2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB2t6g1372699
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=; b=MS9Q/F5NizpA1k1e
	/JpEjU1vYTe0BVjmq2U+WDupcKgFZEKm1wh2jle07QntrAWcVntyU0mqfRwrP2yq
	W+LFAoQkZzOp2VLTx84CMH/NO5BKX/HO8ucEoKRuoS+Gz630aXa9DHQAIR7AIMQs
	YBLj3E6o4qBYGOHWQU+AuC1sA2GqaNdT1uoV8jXxL/fLXzIa4sqavot76ChCOBZT
	8axL4ucw/rYYPvmyRIyf5cqi30W4ollWYVIJhuRY1p+SnRenccmqD8N3QTX1smX+
	9qxmGDMn+OnGS9gksyo07Ne+pYMzmlOys8SrFTdA45DFOSXfu9t1EJ9iGr/03HQH
	Xpn7Qw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse7048b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:31:48 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f15942731so72965241.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420708; x=1798025508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
        b=Ey0XwMC2uj6C4gnQjSn1NY6NDUAZhavPY8ee81GrkN96mVIFeJwvnQhuqDO/Sey8Ye
         m6gM+6vLP95F9KOlqrfQrXuQKYMyMom7/dnfhXyL6rSf0MZm+PoQrhotwq4OuZwqADef
         v6zF1m8rPk6hBpKqqBofVw72P9jv/Y3vjqUdvoRsqbeXwIcKyqZo3SzptQvjunufQ9eE
         cnMzbKh6nk+YCele93fDj0gnZ6m5s5huXIWeQUMB1Efz3T+p82QXOGUl0fttt8lzKX9W
         rE3Rh6dmRPcDXAxo9TM2bLrx5wQiLougd5NnrCNUPYPbTOZ1CtSA/kekT14qIEVVEFk/
         d8Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420708; x=1798025508;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
        b=e5LWO5eT6z7oBlNLQM05k39gRSz60OsNvQ3cobbh7REe1ogdZem9mPt+oe/uJD1oY9
         MbB9IdjDlYIhD8heL2bTydgSmxNG9N/snP+B2xhYhCDq3WvLGIXs7ocoIwGggyNFrSET
         j5BifJZzIpuluIIOLs5X1z8A1RhU7eeBIyatbyk744xU8aXHR0NQ+AWmTavrSpdv/GfU
         3dW3ffQGGsnX3Mjo+uEmklE19QWYrgrWvRfnbGOaDpEEuO5Vcs+Inp1HJF1KnlUIpvJb
         IeUv9284So7l4QbO/OzxrQt7TvYcd34KeR0A2vhIHgr6jvG4fHbBUa5xTAWWa/2hnTwD
         1Fcg==
X-Gm-Message-State: AB4q+uF5XMg6vajcOXvf+70Vua28SvGz6ek2xrfiJcMZL2ccbPEaCsk3
	YAjm42YQpbUwOs6LFxx3H8swTU0V8rR82Hxt8pN6wsKg8w/jOG2iC67MxlJycXp0kfit7h0ooc1
	nN5HPi5uhUGk1IA/ZTWzkqafwb92wubKzwbssZgRN0uEDHXAc4YnN1qF3yhh55Q3eS07FJTFS+w
	xm
X-Gm-Gg: AZFdTZfLyCzC0QQQx1tn6x5EYBHyvfEC2f9uev6/AvD4QUWHLmjhR6ojo0rO5booL57
	hD6EC1ei5SoaUy13FsfHRlw/4L3KVHyr5OADCYoqzm3+9ormtycnCWRtHlHAwgv4vWdWQl0vtaJ
	dg8lVqGMdQvWOI3uZ5/THDi6lRijxyCpfAbo8DY92mCbvZbgh3VCEKHg4WclRaD7tHUHoS8nxyA
	r1eqFIEzs6bIjMzXyUseowuj9aZt1O1zn1cKC0dVelpC536RRgE2zMLQvTah+nWeuxTWBUs3GGs
	YkSDCmR3UnDVYdHuV7pKExtQfJO+ObjULNuUUq+GOqeatsvZZtJZIds7foTD+YNKiK33trMjeZG
	IsFuvuGjVgM1d1ympy85BcYt7Vk2fMaqfy/YSKZ5FJlQB8aKLGXifxUDq+c30TbpCyVYWcbFoLk
	Ys7M8aHg==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1273572e0c.3.1797420708195;
        Wed, 16 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1273533e0c.3.1797420707723;
        Wed, 16 Dec 2026 03:31:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecef67sm70613366b.50.2026.12.16.03.31.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:31:46 -0800 (PST)
Message-ID: <77d689d5-6394-4491-b0c3-b4d382bf4087@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:31:45 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: ipq9650: add RDP488 common DT file
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-2-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-2-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX5/bmN+k2PolH
 EGxBvG1ZLUALL2vYLnZgN9jKH6P40DDQSyp9BO43/F5l72TxV4UpoJzhunOZmW88LmoVDFsleOM
 WfWfe7QXVdMQutYguu2b4j8FlxzObxc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX5LcUR04mznsI
 +BEEFnG+jAmIKY3O9FQJa4TfKy+p3L+cBeL3izJcw/FEx2hVop32QSVYpenDLHkzrGIjkdOpW+J
 XFGTZYEFbonxlm5jyeMqL2FPxVEJ06HbgoYw8nnI2YTx09Pp2daN42gfckPuDvE+gbh3Z1QaQQj
 pDKBfqFDtIOCvgI2/8QigHVuQbDp3eRUH3lH100WFa+IuXfO4bxT1IJ5yy7Awym/WkwVshs2SFP
 3G8FufF5igWmMkGxodlBO1D66FgUu1AqgEsinK9iCHcAum1hYFyYR5e4GGIjvwjnrrfWBq9lSTz
 qSzCVvCJSglY+0U6hXmYlKMikEZ1C9QSimbjoOfv0ihTm20gBvj/o8YwzF+5BfCQmupeGUlW1ZH
 TCeZZ+Y7LJmJcvU1W+15Ur7Ectu/RK8cDJHCRVNqfmLlgOmRrs7LEhDAawCoPYMWRBTU33fJcex
 CqDejgTx2ROW3AudLkw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2276a4 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=stPS8hCCoZOA5iUNYLAA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: i3pUkwLGAw3OpznwKDlSlYNR6X5pLwwC
X-Proofpoint-GUID: i3pUkwLGAw3OpznwKDlSlYNR6X5pLwwC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
> Add a common DT file for RDP488 to share the common definitions
> between the eMMC and NAND boards.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
