Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310593;
	b=foyeqdE5hXejJccnCqX+74qOiGQ1VNwUu22hjoFFM+kXf6q7rxhwpZivz7npj8FMI+mJ
	 CzuCVarbDNU4RtlhUSiTu/z49QAkFytHesyQdKgan8kA2jGyskNU0LmO/Xduvqx4/6+hg
	 RcsXwkmlCha9GzWAhkSzkAAJVnd2Ax43NqcZqcmiJ1DFUdboFpZZCLYrE9MGHdCWXJagS
	 emixp602MpLu/UJvFmg+T52vx43qxEPulosaFmxbkhISm0fg40/Z7RgiQiCpUvPeb8pNu
	 hUflit1Q6J5xd6nZwQZXGYxdBajK1H7VH/j/WTV+X1Z1mtbkTbFG+wcm0qQhltDJXBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
	b=vDs33Dbxcxxy1iLDov4txh8Eclrc5oLjZrKfYUQFivspZWEd1r6IinDlPEQcn/wjvsFc
	 lQTvw7eLtVevbG3bezScWlfVe/2ZhwrlK7x2y5j70nk3xiIxDzZ6Gl2e5gtDl5N6w4B9o
	 AK/SV4TZq4SirRKLkDV42XlnI/BJrTmvQ9ha/mBQ3O5Cnv5EgTklFdXJlpHr7sFvfMWQ5
	 pd0LExKhzhG0a1Rzo7Um1jKezw8H2Yw+oKPoBkse2oZ5kiOBEVtL4lxiQXlyXSYAJ4ybn
	 hlTOiXlW+bgy7+mgkeOragc6NPiqY26ZgU6iTimIp7zretvG8svZ6OnH8l3DhJIFxkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCmvQS2j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPWdAcue;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F66606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 15:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F66606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCmvQS2j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPWdAcue
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EuNQO3712415
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 15:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=GGElu0ZV2aeV6LusmJeiAwQu
	ybskI4Yn3iFeIemuobU=; b=pCmvQS2jONpY78geQ+/5dOXa6FBqqMmaitKMm4Bd
	LeO285aqVp6tW1PZvdL/2zB37TvMR/NOjSrWr4nNBW8kcYWQCNNrKFv9qxxzwGLM
	KfGjmS+OzKrwavCVsnzv9WYpy/xUENFXby8sOwBvwqKcvCbzkHhW+S3c8xFwWP5i
	77qIW6haocSP0RXBG3u2L8xr9YhZ7iaKLJTAcFoQMNqOIctC0EwzQCyAusZKRPhP
	jwc5Ugpksy7yVBckSpsfjVO+mb5CLldWLSqXdwMumYX3NIIQXZ92tmrdMkfqNXJp
	BLkYjQKEqq4+/8WtoSO6Y+mUXlJw4lbDIVy+SGmtHIp4mA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g423ta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 15:09:51 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so19662145eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796310591; x=1796915391; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
        b=aPWdAcueL6p6VRUzpwjxK0PgK3hz0JsSeqnpmasm3qHIIjGw3ztjq/H7YcOK1ilnWa
         VwGyGvU0686Op2Prdo0p3DnrnvxgtZtkmPb2t5F6Fd5234CmLXcRtgqwRJWKC6j5Ed5B
         2eOC5CNgmorkVRziuuT3V4BWa1NPS1NCTFll7jsCcN3zyg9185V3mRnz0nBuwdJ2TlXL
         FgDxyzv4j/B63f8o2mE5yF+nPP/EUTchOqGAbLM+HiWLrlPY3pZKTYIt1Qv4rCTu21VT
         HlsyG8+iJn3WlM+LuuG7aPvAUyjg/J4Tc595NTnaxkKWg8cyoIqMttKpL7vKqxDDJ/e9
         2k7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310591; x=1796915391;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
        b=U33Grj7sb7gz2Btpb51+7jkeWEE4aoos32V5WU8q6hXc6OBmoDaDeidMcDWgh6Sak3
         unoOKhbH0027apyRLMM6apJzEoRvRxAS/foY6PBTpg+s+qqbR6dUgqzUvyy3XYMkZX1O
         vmFUG/ZVWhYraKmqvBJWdTghi414cSjAVRfo5tlaVl/k0yloAY+Sgi81jXv1gfhkNvJF
         Uis7PBlyFD3hxu5rKQaGP0kMrSAHnMN8nXJu01xC90Cm4FUAubWDSX9fhmhuO3DDBS0f
         xMjqsw5LvIl46FEKurY7sPGJB5E2rf4+EUep4EWk+WIPzPVr9dRXd4aLpR5OfExNdXuf
         q41g==
X-Forwarded-Encrypted: i=1; AL+hErF9nURsgR/J/FT1SubLBg38vmFD3onVn5zZidK0JolYKzYrTv3W7Qyk3SzYO8VXTwWTz3W5/0E6VEC46IIY@vger.kernel.org
X-Gm-Message-State: APuU4Z+WI+jea+VrwQ2jbCiuM8E3w6SX3GaKxkIOp0hWNw8XifuvyFYX
	mhVk5aGtML7I6CJ+if0S6K3VaK1LF75JEn+s/a6VFJBGiUK4/2GPKLoTMoYHnNZMqSJRgx+AylV
	P/hWP+zJGOeeZ6OjmKNVOz6Us6oJ4YLhLKGoNi0jPEu02HCR426y3Aap28MQGyQNKZaFK
X-Gm-Gg: AZFdTZcJgRL82Wr34aSLVQeYxH0xQjeFgkMKj+Ia1Ocp6o0FNiYK6Tdi0DWrGGmTmIj
	mwdY2iiBueWG5OAQolLPN/In/kg3UpZjE0HqZVUXPr01Bw3Yz7wo65qMj0UJXWC3QS7icA1w/74
	SQ1cCEr/dabsWRalhO7mCyWyfUkABZBiP9NBezImWz0/fXqJ3pO5ZWxJ5FO490sd52GMxnP4grL
	B11gTjONOdY/co1DU/F2Alal7ttMlrFIW+cGqr9Cfkk5nTKiC1OUxWGkZWwUDaOD6vFOucqw5ur
	Zt5feWrrasrSsdU5c8rdf7s2ksAkDzpLE9prJPOFpdbB8+XCn4FO6U4WiRP9TTJJdLGSQIRUx0M
	bg5XAilvoy0Vqat+KH6Z3mdlvynpLAjNhf9HQSz6hzILYkD3ZAHCJzrYXNVVW0IoWWTRhE7vtsx
	gfX0HdFE2tcKXEmQ==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr30984787eec.25.1796310590921;
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr30984766eec.25.1796310590387;
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3874af8e2b5sm2808618eec.7.2026.12.03.07.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
Date: Thu, 3 Dec 2026 23:09:42 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI
 engines
Message-ID: <axGGNnLGwPEIruEy@QCOM-aGQu4IUr3Y>
References: <20261118112407.103412-1-shengchao.guo@oss.qualcomm.com>
 <axDifvgQfaRaZ2Qk@zenbook>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axDifvgQfaRaZ2Qk@zenbook>
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11863f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=8tT0v00q7022L14De_MA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX4NcGPVkunTTt
 dwQcWW2KfzH9nSGyTCjfWDlRpcnuOnz5QdN1umxiDSwkwAksDG0jhy8VBT1ajQwxTamG2aYINhj
 9BI0JB6cZbaPewMHBg4k9+uPl8S+ixDPNns9i7646B/QVFhumvQlr9RKbwg9NVo5wSCFMC+y5uh
 Olgz8uR4nMvJKbGgjX+qetAzXkTG5zeuAbdAWxHKuMmo97lTL8txVeCXThytFLkS80W6G+pSoKL
 QovvpRhfHUltQNQsyduo/w3fRUzNyl9CeFLdrLFN+M2oaJ1yLEPjB+001AZ3e3ccz8BrlvPqFVO
 ZVZ8u2sqhtY/KDDU0M5Kkb6Y/p7oUeCOpionBsFmf73xa/IYo5qIm6j2soFl9umzdTyLCojl4N7
 /ZJY85d9bB/e8TgSFa1WrVvFH0apVw51ifnEe+MkKp/GR5BWSDLQvtoyF8wUXrAAjoYh/CxVG/8
 nYK4LyrjpPzJfNQfXmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfXz9c8Z6TEmO+6
 rvtWV7DwT7w8VCNjBMaa4fAedmgEy6WfrfvxpnEtMTiGteddevv9C4anUjVp3cpe7+Kz8N6+li0
 qj/7N+NUms1despd4ZLgosvTbjA80aE=
X-Proofpoint-GUID: X0ORTuH6UFWnkfkLPRM7C9foEc5LCNsb
X-Proofpoint-ORIG-GUID: X0ORTuH6UFWnkfkLPRM7C9foEc5LCNsb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030060

On Wed, Dec 02, 2026 at 09:31:57PM -0600, Bjorn Andersson wrote:
> On Wed, Nov 18, 2026 at 12:24:07PM +0100, Shawn Guo wrote:
> [..]
> > @@ -1229,6 +1241,10 @@ spi17: spi@88c000 {
> >  				reg = <0x0 0x0088c000 0x0 0x4000>;
> >  				interrupts = <GIC_SPI 585 IRQ_TYPE_LEVEL_HIGH>;
> >  
> > +				dmas = <&gpi_dma2 0 3 QCOM_GPI_SPI>,
> > +				       <&gpi_dma2 1 3 QCOM_GPI_SPI>;
> > +				dma-names = "tx", "rx";
> 
> arch/arm64/boot/dts/qcom/nord-ride-embedded.dtb: geniqup@8c0000 (qcom,geni-se-qup): serial@88c000: Unevaluated properties are not allowed ('dma-names', 'dmas' were unexpected)

Hi Bjorn,

I just reproduced the problem by applying the patch to your branch
arm64-for-7.5. I think we are running into an interesting problem
with the patch applying, due to that the patch was generated against
a different base.

As you can see, the diff above adds dmas/dma-names for node spi@88c000.
But if you look at the tree where you applied the patch, the hunk gets
applied to serial@88c000. I think this happens because the patch has
hunks whose context lines are identical for two sibling nodes.

I will rebase it on arm64-for-7.5 and resend.

Shawn
