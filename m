Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966708;
	b=qIQvsTwrFGh4TOwHzrT34dl4OSslYy7MCZ+awf4kNDxDWeXPWSmXdcP6/tVunB4I3g4H
	 jutcUs86FfXu1l/dk/RYDeeJcsWJy/KPBrMcJOZ/Zp/1pv2L17CcC7isvMHElpBVCo81d
	 lxRYmb3raWUHTRYWgwpoCCqDNBad7ZUuQZ616szzR4qyExU+L9V1dZFLBW0UXMKEOylPl
	 lhoNJnkXTM04GpFt2W2vbzsdgeOVNfuChb7Ghwm1h6tYVsF02htk2vkhN2BCn1mPGUs6t
	 PHUjDUG/I0rPUoC32uKVE++fvz7FtD10tNMdCTe0/7enH8Mv9ZsCwwKPP0z+XYA4ghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
	b=awzS+wrZGJ/mZAwfZPbOydO3dTtu3jfA7erDRo/AKrJMwe1wt2q3jxgtactyy6N8SEu3
	 UrjlPupSoQw+QIdsnuoxruTOn1eRpoCTwqE2gK88DlfrVMjgV5n9/GNPxFJFnHVawuvqT
	 okE5x5E0wH0ayj84l3RrRY1df+0LzoRbiYtzodq02TGNhlncgobdBqLTx0vDsZjsCMzlP
	 cQvzXwXnvf78V3z0ElH3HVxDdDiGoGcsDl11uAVLuMADELl5T1dBs4pNxBow92ZieRbsT
	 9gz7lPcXlhHJEo13zV23240qSRAixF4R52qNRav/c8l33d8WL1allzd5tQHYsqSUVHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF001606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF001606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u3K31847160
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=; b=D2eUbNnZPxyETeAD
	lhNOamL3quPCCs4oMlI5WxtPwO6S+nJOA24eknpbFqH7KjaKTVT+bN8Cc/WdE2+0
	KH+octedwbuvDdOcaAwyVjk/6r4M+FaNuq4mTXIvM0RfcqAKcto24dKAArYjHcBs
	7PZkMS0k3NyqVDgOB+awBg49AqbOJBm+CEFlb8SlcXKE9exjJKprD0+XKnVKbFHi
	NNk4siS3CxMLUKnvUMNq12a5OOL8rzXcGz4LTQz/RzjtQHx/GQCqLoRrfQyRkwJQ
	cPkmB2eaDEI9BgOn/j56/QBmJFlnnY/yi020PWx8KYcJGAanbhs6+DBbeeDx+AM+
	A8EPmw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb8vca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:25:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so572853a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966706; x=1797571506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=WEAeluYn+TbHShApUFpl2xFOT+WBmU/EG6GLGNdZl1LDYyRtR/X/Pb2mT2qpTxMZh5
         ynYKD3xECJYn0aM0piI5QlANbUpp1+Ft3WCrzWfZeuJ9picXuL6be2RYUC8x4bRoUn56
         HXy4rUFKT6MSbvD18ws0UK/bl39xy9FLRNRmBFFQbfV0/9GlVRTzYDA95N51yEn9ytDV
         l1UtNN9SqGVPTFaJnyGhS/Iv8fNbrjJ+3qSZ87X+U6MuC4kB0CS3uUCnv1U+zlcAfHJJ
         0tzQLD2eB/1154BHgyOFwfbk4gJ44XeDO33VAdRjcFlTm7pQXPFzUvXcezLf9eULbufp
         3Zfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966706; x=1797571506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=CfeaGdCjs6k79k0lZ6mGqByFKGj4q1ThwrFvF86DCTxlZgNX75ssqeSjV20/ocmy/B
         NXko7+fSLAQ+l+ktqrSkOVjyaClcXKVMfaWyMny59VQ9XpmpQK7O1r1mJlVrtyFRzOLb
         kUxGyEnzCOcfAJWvWhpuS6ONd/riQT8kJi+YuNJp1BiJ9OB6iIPnTCr/KcNxc6klBCw3
         PR6GhjwKL0mT+s+6FLJnOC6csC2FHsbiwBD1UMl1ArLbQApEP3oO/+vsaJmwtoVcftMj
         MqaLuplhqpZ5X4gtDuJlX823PJI8bMRNXaIhLaJgtNuJtJsVDQDWPiahPutxPS5C/ktC
         btoA==
X-Forwarded-Encrypted: i=1; AL+hErFPDAq3GusBmKraUMWMBp8sjjQovgxWLjfFm9vAgIL5gIXROCdmlaFfz5mx21eKfihIlRwtcnNBO55YYjtw@vger.kernel.org
X-Gm-Message-State: AB4q+uEpbri4byiq1RZnAan0D/earwpzvTl5zktNkSutFioBu9xdS0pI
	nkpUPzc0jYwNQ9yGokkKT7t/1vFWQtrqQGECJNFp31vrTCZLCltbQ3DPIpWMeSevOeUAf5Xtfvl
	Jq2h3GrCG1P2h1/Ktal+foDRTrU3ORGdvoizm1jD8/Im74ENPHTjupUwVBLtdgY7ieEWQ
X-Gm-Gg: AZFdTZex8trXSp7lBm4kroNF7W0iEdn9GLV2CIaR3v58bYeHR+LqScuW9EIC7MQofzS
	Kqs+FtZPua16U+sKwH8ZLzBg0WfmFoPFfMQdxGvGcLO6xgFQE1QaLnyfF8M/d0Zut/coN2TBVXB
	DHHiWVAlrczLYirZuPRQ8epfjHnE4tE+xHg0rawYlXQHczmHCp+i9KWvHJEKv/s92ONR/hcB4mE
	rArtBYz6cAxCwOp8Kk23FM3+UcIZEa4Uy3OO1pvTZgp6ha/Z/xkK0xz1D6FPV/344mJ2P4xdsue
	76q8F7ga/benj174A0yOfZ17XSICStEa8vnzW2+EVCr8HBcOhnlcYrfbhm9aJfh+Z44IEjlUyfS
	oazhA/y2B67b9m8m0tVoH5+Kodk6hS0Xcobt5SSiDCEnUy3xkV+vwmgZUF2kqTlSnah//84gAem
	j9
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174153a91.8.1796966706120;
        Thu, 10 Dec 2026 21:25:06 -0800 (PST)
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174133a91.8.1796966705626;
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1513082a91.9.2026.12.10.21.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Message-ID: <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:54:58 +0530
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2 PHY
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
 <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX/VQFY0rxfXYw
 +e462pSsDp6KWd+4V2PCls41RbsP5uHIUeIbu2gVw1ahKhSp9DseUTqifCYodM8QKMKRCbSKT7/
 cDIQZ6VjlnS/j4MdT+djkp39+ZyQaaI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX0DF0iNhJ0plo
 ewgCm7hFUHYxp88ruxbhnbZ0r8AFayArnGt1/+yvNNBHlUxPYmkA6jJQEKdWfqAXn+ael+soMFn
 KG/ikJg9B1wIT3MdEJVWBHEJOLxA5xarWGWbpkeOjPR7OS0+way9rrqGKRMNwEz+j+wO4FvoJts
 nBHEfii3tcAM43MJ6mHpnabs2zX6JrSCfTZ23qu2set87FQqneloTC0RK2fBMqbyKxmFnFAjS3r
 cSQGR3DT4kcJ65Ag5Ik7tIfTJNpUoZKX5L22T2zufmZ97f4vRqhSvkr2nxQEXPAQAsE0Jb124ZW
 F8NVWC6GCHZHnOsGRiHxU/81moYYBGvMbS1oc2EcI+8kCW+zVnyXK8BGczWpi4FcLO4esQ5+m1E
 Q0mTINMcgnjppkxfUm9KsY+Ny7W3dtYmeISpckzCOSX2F7J+3mNJ1p9uND2Uf1wNlclTGXV8IXZ
 Ob9xp7zEatU5C85ERDw==
X-Proofpoint-ORIG-GUID: 44UKt78QF9tHOh4jMSFp14Vb2JO5MlO2
X-Proofpoint-GUID: 44UKt78QF9tHOh4jMSFp14Vb2JO5MlO2
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b8932 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=a84Z0TuvFgdpjECkbFUA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Hi Andi,

On 11-12-2026 03:23, Andi Shyti wrote:
> Hi Nihal,
> 
>> Hangxiang Ma (2):
>>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
>>       phy: qcom-mipi-csi2: Add Hawi support
>>
>> Nihal Kumar Gupta (1):
>>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
> I'm sorry for the very late reply. May I please ask you to rebase
> this series on top of the latest i2c/i2c.

Patch 1: the I2C patch, applies cleanly on the latest i2c/i2c branch.

The other two PHY patches conflict because they were rebased on linux-next,
which includes the KNP PHY patches.

Would it be easier for you to pick patch 1 from the existing series, or
should I resend only patch 1 rebased on i2c/i2c?
-- 
Regards,
Nihal Kumar Gupta

