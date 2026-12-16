Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420083;
	b=kQ9ZnwWWDKGYU+VcAaqnQBsp/K7qGDdJAf4xheFhX6CM1sD63Vw/Sr4jwSSZ2s88xr0C
	 Dek/8E9v0kflEwKrBe9RGBeqO1mqrFosVaFybq1EBcadhuTFBEpEmvYPJgcCxshpHaxgS
	 PqfIfOuanC+pF8V/W2GUvfrO01GDXsEBkPAKEwYCmRYXdtGeZFAAQw2lvjK53THEn0dtu
	 lM1siXgxvadHF7uLzOs9aoEUMXwpUdjJeMPeZyxxUk8OATPCEHaQeX1t3NRw9SabDnPbA
	 g/pWQAvs/t9cwuvudlYXYycQIQgV8LbAjR2y3KlaCfcb8h9nPo0157WH7OhK9upkchA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZwwI/bQ1d02MVTJqaM8IqP9xPqngOBHoifd8PJWuUpI=;
	b=i0HR5Lr7aoBjyi7NUCGYE9hJIUiRO0NSJmC8R12QX4LmtXanELgFHUNqmjBOMfdQhzD8
	 rOQ26RJgxLwcwvNCfohmRpmhz0lPBcx04Wcx/dGg0xt8PnRi+WwqzYC3mLhXYeOr7HqyW
	 1GTbfJlO8rRvjebmB9ljsPiA46fSjO9Ri/4bzHrWKPSNnGHcytpCHG1QuCpIahTpfq62X
	 UQnHk7lfIdtVV609iRahCN+A5NyNrmRtM/Sn18lbIOBuubMrtz4gdDH48o1LarH6jl7dz
	 TZ1vIShSSLuKR+KprIOWThw6tqrucdCLtWe3doAh+wNuZ/sOZbgYIWivtao2Mw/I7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0HvGQoo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hMy+knir;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6A1606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0HvGQoo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hMy+knir
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BKR43034850
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZwwI/bQ1d02MVTJqaM8IqP9xPqngOBHoifd8PJWuUpI=; b=P0HvGQooOl0M1OIA
	AetBL2jTiLko513Tu/hC002lDgNZRa2t7xHItI2bCQ2F13Mu/oX0b1s5joSQdftr
	6rtUmW4NfCZOjeAiRaGjBIfkhu18cfEmXZZRr1mjUA6rGZym/hCfGNFIBpkCnxxr
	bPergfr2m/hMGX1uOykX4eva/oYyQFs3WegBa3YkfHWpd4ugZtRjpg3l0Hp5huTt
	lu7Nq6SNOFhT4CciIOz37+uixrX8IIazRSdJqQDxDZaLPKpArwgTf3/F3DSZABy7
	fft52gtfG/TE3VcyT1k3GgGQDC9Hr9cXK5DUftACpgVhGljEBoWHrZcxiD/hAazW
	d4iVNw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tnsy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:21:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so3812271cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420081; x=1798024881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZwwI/bQ1d02MVTJqaM8IqP9xPqngOBHoifd8PJWuUpI=;
        b=hMy+knirzftjyW5lpBZGrsw90Xz0/lbL0Wxs5i+zKvUF3u9ymqN75y7Nul2H20SqZW
         gWwYsc2rMCG3ODtTir4+o6CKAczZtMLGR5C9+LQjlLbLqaqnYpA4ErJPah+d7GZyMy2K
         vzxYJAATNUChuQ4hbq+f1aZurfVwC9Nfo1h1/fgqdL3uKRGQjYReNek33IU1kAgBjKIL
         ewrM6Ljnl/UWk+/AQmHTDe6DjWLqLs09pL4tWFxCWNbkKU418BJ7v16HmOw/0Vd8MMyK
         sVwkESUlYnDoY8dc3rh2TcE19Jf4w8Yqa8Vj82O1HXMjUC+qEaBqQORpjxq9nnyKo3jt
         /uxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420081; x=1798024881;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwwI/bQ1d02MVTJqaM8IqP9xPqngOBHoifd8PJWuUpI=;
        b=fW+2HkPjyCBBAU8ULqKthw3K7lpiE00za4qvhUzMe2Z4guTJMsd+s2USpqv+IndHuY
         KVNIA9200AAXkVK9MxeLcimx7WY/8PHTYvqQ34gJhiCcq2sC+pBFIe95CrTo9MEkDHqI
         MUbHkOr4fDlttXqTDw+j/z3G/qKyYWk4ygw9wxMWFTByCaoDI3twTH4z6F0um90xKVZp
         rKHJ1da0QoaYcAHmZFUzmg6tA8FMvx6mx2fhhGGKg/wHWjlWAMsg8r66hf6tmXP0mx9t
         rEaD01csrHwYFJDsSVqJK2qTgVaLpORjEVIQkJyOxfBoMRgvgO1r6N/kRGzPRKXyPPeZ
         XF8A==
X-Gm-Message-State: AB4q+uGHwd7EWwE0fD7zmEthp2ae6d9A9lO5b7oPVqjNonXa+GaDlzTC
	Vr76YemXp/G01T0mY9zfamgaYL7RCGzb05Ov1Y0ZU21oXxqIbH8sRKKXzD03iyKy93NHmq3tDxM
	LGVQjRvl5YXnbGqis//JblVEL7cY/Q2ywfVN1UXHtwf2umC01Sfy1WdriUK7jScOpeDkM
X-Gm-Gg: AZFdTZcmNdIIqYy5yv6X0jZXRBMjxBQ7T2r3ontMI6LI6KnwRjqJXc3z3g8gBrth/MY
	GfL3dlw47Fay7jSSuWtsxfnkGKy4tNNkpeJ1yoZ4Iir8fAZToaZVU/q4VTdDB7rpMKZBfHrkufW
	zui9PkwNVRhOh/SDgSPmsLxDHV+LqIdHyfkP8zIH9nuNyoaBbuhWC7O3uDR8oHN3KAonm5Fk7f+
	Hasjsvkxr8ag9LsJVsiJFwEX4J8t7ClkykKrMQyAt1tdEbMHsUrC25LUYOiH0zwJqIVJy+YExNT
	K5/2HXmic8l57CdQNNpb8kP5cts2QZmLoGprd0WiT6JKzrK2Lae8M5SLNpqZJnjRpAuq8j/wGrw
	h6TGD++ufq63voaOYN0n+i0jlRFP3n9bxMyEVpQbo2Zpt2/kqREJohBkpds46VOI5HEiPEWXqFt
	6y0QOM7w==
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id d75a77b69052e-5604395db96mr15193421cf.2.1797420081085;
        Wed, 16 Dec 2026 03:21:21 -0800 (PST)
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id d75a77b69052e-5604395db96mr15193101cf.2.1797420080665;
        Wed, 16 Dec 2026 03:21:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm68440166b.17.2026.12.16.03.21.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:21:18 -0800 (PST)
Message-ID: <10dd1696-c0cb-43bf-bd49-896f8e00fa51@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:21:15 +0100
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
Subject: Re: [PATCH v4 3/3] phy: qcom-qusb2: describe autoresume bit
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
 <20261215-fix-qusb2-v4-3-0cec74b14d48@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-3-0cec74b14d48@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX84cPZg2omMje
 xVrbu7WS8dXhjH2s8BFCFHyVlDuTNchlH5H2Ybml7r+/CXo2k3xckE7kln/NEBjuYk/rypaXqb2
 r8taQvWdZq6wmAnKv4809rm9VCrGBIi39COAWToYoLn4Kv1bEp/XsLojdnt6N7bKzG8/heO7VVt
 MxnsoSslCRDCDeE7KCce6vhV6I7YOYfjCy/ivgJtlOKk49OYX3FY6xjDXcyeMeZpirOBmvrVjpF
 FY9GLuUDx1e1JJg1PnCQX7kM3tyo4nx5cI9bvVANOB1P71zvzrqYvh1YGubBY8fqtt/0lTxi7HL
 56xSi88+ThPynt3zNW5BGbr4oR8UKKlYCD3ogArCvAR6Ttn7AAVrjAT4GOwYmMf1ss5N3jzi/EV
 LtygTxDzvMlrc0uxZf+MwwpND1dzJMqzNQCwIzn2ntcfRj71b5ubl9pYd44MBvPRV/ZaF3oSUpy
 j2sKjCSP5FeA/9KbCjQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b227431 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=530MjQG6MRE4E7Yec8QA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX8JErXxmIlSRF
 PlZWNbYxzVk+qrWnVBRHV0fXsVm7iJfzjMdmCP0Z5mp8JUCHNvIDM2VDREKCFazQ5NZr6ULg7/P
 QON254RaE1hvx1zliFV5z6VMVQIGFGw=
X-Proofpoint-ORIG-GUID: 2QcGXbm446JC_eN540HGbJetrGQQ808j
X-Proofpoint-GUID: 2QcGXbm446JC_eN540HGbJetrGQQ808j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/15/26 5:30 PM, Dmitry Baryshkov wrote:
> There is a confusion regarding the autoresume bit. Some versions of the
> QUSB2 PHY have it in the TEST1 register, while on the others it is a
> part of the TEST_CTRL register. When adding support for autoresume bit,
> the code attempted to simplify the handling of those registers, putting
> both registers to the TEST1 layout entry. In the end,
> ipq6018_regs_layout ended up correctly defining TEST1 register at 0x98
> (because platforms using that layout didn't use autoresume), while
> msm8996_regs_layout used TEST_CTRL offset (0xb8) for the TEST1
> layout entry.
> 
> Update the platform data to specify the register to be used for
> autoresume handling, define both TEST1 and TEST_CTRL registers and merge
> ipq6018_regs_layout and msm8996_regs_layout which become identical
> afterwards.
> 
> Shikra uses the MSM8996 layout, but never set autoresume_en, so its
> autoresume writes were no-ops. It now gets autoresume enabled, like the
> other platforms using that layout.
> 
> Fixes: 891a96f65ac3 ("phy: qcom-qusb2: Add support for runtime PM")
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
