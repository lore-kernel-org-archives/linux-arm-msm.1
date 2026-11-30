Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040732;
	b=u6OUNIaz3am+Sh0PbGR2kOe0g+cKK0LQ6sK5sEV5tjyoyUSqdhu65jFitNOqIC8UcIRq
	 sJXdzyoynktAhyVn8LmNEQ7SFnmN6BLpgsbdShYG0pRJ73QR3I9pIHQmttlpwkc8Z3JGQ
	 Knu1JYGFRJ/LMrgMyy1uoWhVFKZi9CgdX6rT3YDAEEFUACso66hEpWBXN7u37r8AWtMBH
	 lyOPxH4M8xoKc+oBxM50HGrUA+b1T6FgeMqmTLHIYK5oaWFVGIVcEKcahcySl3tsGgqse
	 WxtzYTtMl3kRo81K/QkHNY+YlLB9jioGjKbY8Bi4k/JTeNHsY16FhlfT7zHVYq85yFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
	b=O+VABNXnQVMuRgdETuIxA8iYbCJf9GoFU5L9VN/VbZe4YGM1M3OIt2CFLLeKcbMh58K+
	 jeQyaEInK+Uzxka2dl+/6EGZLX2b74j9KQxXc9IY6XEj8flf5aCYXOLO0NsHAdaQPUWS1
	 nac/0tGuhWRmyDhNBUGD1ty7a0vDrcRtD2K01t50LcNBMeqXxUIulJv6XZESXl3tZwjzV
	 s2lyeSWtSTwx+Twlm4kqIoJqhKbd/4H+4W4kEx8pAem05Umd1w4o4cftYGrR/uCJd/am+
	 jaEfvn13bw6vlk6JJQESo25KPBU6C34Vy/0u/oI+sFpAjEc++FUBFR9VZN7SwbTuteg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grQ+ehkq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhQ54r8W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A397606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A397606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grQ+ehkq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhQ54r8W
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0Ua2004039
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=; b=grQ+ehkqELR62Ef0
	C/asA4oUKI5RTjXFZWyNCefQ5SEoMW0SQ6TNZ+yCtAHbRpK+3anfv1sKsz3eIjO3
	Bi4upynR4CKT3Zav6X6VFizSjUCjyVo4SOgluY489V+eS6QGqq8EW7xje85uNVtp
	VYtUwpNpEeQtqDqqKrPY2jecgqynbAB4Ue4gJnrgOeHLDSsmfPBOgjYWF7Uwqyfc
	T37ifjGKhGYq47oL0OFP90sM5ND77P3X8PoITpUexNAJfXhmaOI+dhpUsAuGipvk
	n7BbpRiOL2WcLfEl70NPDJN2yofLm17d4UwQoLwxX1fh7+kiPTy9KBNVxMuj8AaY
	/I8bDQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h8kv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:12:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso10430721cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040731; x=1796645531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
        b=hhQ54r8WMYcvfW1IsGBULo44a1s87Tvd+1P/UqQWO/38rNYPro9dcyCUoPkbV16AVu
         273eXV4zmJwLmOQAyexQtCMl+CUqhQAehtQtRq0pG6rQEU1IkTEhCPHHPXjWVPtv/YfW
         OJDqd4T/NvY5bcTnQWtomT5JtVNaFI0jdvWhnx2AXZ7TAxDbBo6envChLqmOXeGJ5KQJ
         k3xSjmqoZOCPrQe20nQdRL8DydehiRq1ljR98inpUTGptMgVRHi9VL8jbTKnBHGSLB9U
         sh7H8vBo/pEN17CtLaNQwG9QhUUjkzRUOLHCwouP4M33HmLOWyaKWph/xWbN0M4g7TZB
         lH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040731; x=1796645531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
        b=NVTa4rpClLwgFaEYP7HECtd/cwCE2H4cc9eOY248mF/Ow6366uVWf5UQyPmxdBKP9u
         TrsUv71Dw0us3vidEX6Ucj2cxSGAsOOvOwwfI9bHq9jM9we6+YfHqsR4ud3vWDy9ntcB
         I8OU75qxqgVMKGyVEXXUgiv4XhbzS43ZhvW8+NWCutgjsMpY/Mrzt2gE3jsidoqO2bAB
         gXxabm2eWiMToLYra9EkxTlkZ0dtgw+if1OtJfcGW8NwiaKK6oMzrueR4/aEs6a0tHo3
         IulSW/GPpeQTHp2p2sPEITOyM6JvbtFgGme4KW8nw2BJv63JSRjAwEGLVY2MuZhN6ygZ
         V4kg==
X-Gm-Message-State: APuU4Z93/FfvSvL1X2Tyv8LhY6WSfGZUM2Q4mYvFy9a8WfWiQDxF3e4Q
	nUG6jYv5tTq/1BHZpMNfnxo/c5aS7AIrfmySXJ6js7/qmKP7FignjReGSLIOKn4DB7To5CmqLRy
	jlLZeZxgxYwMOl1QVMY1YMmjXGRDDLBhotxpuj7pBbW7Ge8yTuHj7oRXTn3JAFS/9wtSg
X-Gm-Gg: AZFdTZeM9rGK0TmV65R71BTGNbZ/iq2I/P/8MaSB6Xdx75XDR/y3e8k+wuL3spRP3Km
	z/PPFSr28OPWrl6oMWdMAGNTaD0DRGaDyLgTehdiO2ptBn/ggAOLJ0whbm3Q3m18lDCLSBLENxO
	FyxK5go2R/1bZzsHCidaa7482r9vJPc2d+a18rBFS27EwYzhl0JA3Ew0Tc7dstr7XXq3BdtYH2G
	FQRVD0uDTPqHHEX85UYm65jBMJoPwk/dJmK4YP/l5jQGyo7Hb8Y1IJhhDlP9IEfDhaWl+JZkYHJ
	9xFyLeVHNnCGDa4e6NYuICbnoaxfslGjx9t0k2pjFIf6YSfxPcHk3Ro4RrpKOP4Ef5+k/96YfVO
	z+F14VP3yv/uhuq0WljBjYISp1eP0bV2KAV2uH+dZHG3GFpbpDuq0YKwtbAwH9ALoj51wt7A=
X-Received: by 2002:a05:620a:a914:b0:949:afe9:5539 with SMTP id af79cd13be357-949ba8e9975mr6342214385a.2.1796040730720;
        Mon, 30 Nov 2026 04:12:10 -0800 (PST)
X-Received: by 2002:a05:620a:a914:b0:949:afe9:5539 with SMTP id af79cd13be357-949ba8e9975mr6342209585a.2.1796040730300;
        Mon, 30 Nov 2026 04:12:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm232129966b.52.2026.11.30.04.12.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:12:09 -0800 (PST)
Message-ID: <5bcf9cfe-b1cb-4296-9174-591c6a5dd20f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:12:07 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2-industrial-mezzanine:
 Disable ASPM for TC9563 switch
To: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 0YPHSmZBwv20-J6cqqk8eg6f0HIpb97W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXxiHfHACcdo5x
 YSQa02WPgU41BALo300SWki0fJuCA1ch9njqkCR2P5fQUbzqAVQtt1cD8mUZb7lQIZ62rw8iMfm
 beXwtpngxBqsI+elyEDl0D+83RRSJg0=
X-Proofpoint-GUID: 0YPHSmZBwv20-J6cqqk8eg6f0HIpb97W
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d681b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=yjaaOI3RpECaTOoKTYUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX8WNt8ohl9jvQ
 +LaDKfDSES4n+G0f7lEwIpPgQDer0PPX+Io/wuC4lsiNCgMk2YzxKjXfsA+hOhvLqbygUascm4/
 ZIUp8YmSC2Hn5WJH8goCen60h+hNCEeHEEKOaDcQ7Q9k6NV+55FMZvWjsr3zeUhkekWkgdBadmK
 8/940A39VSUPalb5YchiilLaLinvS0UqoeY2mdMK13Lqf9nfaX1HOrAtA2ZFYgUvzNy94Vb9b/B
 WHtOvzn5H3urvJuzq4PI94lCfyUWM34vw60pdny25vlULRqYifUFH2tsa6fLRAKe8ONfOo7Oi90
 W/h1/fo/qNYVcZIjh5TSDVfjq9LzwmPOzsCTIFLHlwanXn19CEvPGR9gII/goAy47DeObhYN+2E
 Q8EcpVgQPZDvDgsgjNCM5OOWhtIdNdKZKyqwsiWjqNfirsm/FHVKZyIMG4IIs5GeshBrUlfhIF7
 PDHZzfUETdmchLnDSOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 8:40 AM, Sushrut Shree Trivedi wrote:
> In QCS6490 RB3gen2 Industrial Mezzanine platform, we have single TC9563
> switch on PCIe0 and two TC9563 switches connected in cascade on PCIe1.
> When ASPM L0s and L1 (excluding L1 sub-states) are enabled on this PCIe
> hierarchy, data traffic may require coordinated recovery across more
> than one link and switch. A failure or delay in one link’s transition
> could therefore make the end-to-end path temporarily unavailable
> resulting in software reporting a link-down or failed return to L0.
> 
> To avoid the same, disable ASPM L0s and L1 for this platform via DT for
> every individual PCIe link.

Okay but this is a topology that we have across a number of boards.
Can we please make that coordinated recovery path robust so that
we don't have to carry hacks for each one?

+Mani, does this smell right?

Konrad
