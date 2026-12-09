Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803388;
	b=SvnWRdQq4MN4F4wYtlqS5Tlee+tU9a+3V3BbaXr/9VSFuc4o1G8ZeWNmSoDcCbXVfqJG
	 5YC+TBdRQur0+7iBLpe91vVjDldL1d7MJJtUHvsxB7nGKF17QYk47JgBAonS8TWK9Rlpr
	 Xtx96m62/EJSqh7G0Gof5gwvmZcyJAxYSHRxzfNDalIjCPqCMHp6x2sPkvRXlj8QVVz/A
	 szP0HvGsYdS24/sq/d1CMZHQzXyZ3/NlqgddYzXvwVfHF1jWA5jshXGehldRnq4oQF96E
	 mdN/lAm0ySJQVZm0kI8V6wqs2o+OBKZEphzvOwxUCUuwkP9uhxkFAqDJDsvu/vvNwyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=;
	b=VO3tryNtqF8Jbcq1OaYEuMqSTDzek3oY/17Bsr7QiwPjmHrZ73gFPfIA8xmTdMCAfGG+
	 meaC5ZmIiqrigr5GUUfNJKzVHp/ykkdXnlK6PQZA11PqOxu3wkSYbrjVRfrkWL+ohnVzG
	 3l39CUlWW5JUcFFpUR54XpOMhi5Przo8uqYG+/RgycnBKNnB7hMwTp8fsxEO0jZqk/dg+
	 u+7KFTRg8v3MceFOaTEns436oLcpZCYa1iksiv64D3ARhuk97Zj1JHJKRcHfDB/VG5JMw
	 59obl2mVbvF4/Qj0Swyn67D/B5img5ZNJQkRaiP6FMzjcyWAtZY+rrYdxalCVMEGupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaU6qOD4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ti3fIR9u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2E9606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaU6qOD4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ti3fIR9u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aqtQ2697841
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:03:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=; b=FaU6qOD4iDjQGk1j
	LLSl/vi53km7onWQp3ECzbJrV/7K8zwvUWJhdUYlIouVIJ320lOyVMri/Q2MWFFy
	2JkbWZMGRSEY4KINcogZICmc6BJnEsSO89bZ7zXjrtA34TaxXwi4buhxaBP4nlBE
	DtJPW6OTdJVizmcQDmXXIZr1NCM1Kuo5dBTgW3bGJ3y8SmR4qiM7WhTLK0MO2VIj
	Usecv6QUT9xLy7v4fmCHjDKjdDYfFOsmpA58w7KLR07LYayfuoWTOFhPM+lqXN1O
	8SKmcDxikb6P7ApAYPJkvDI5k4FwqPl88NjgRf9Fzd1+2vb7g+jaGz89XS5lF6Vc
	psz/qQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rech-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:03:06 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1357621cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803385; x=1797408185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=;
        b=Ti3fIR9uBM7z7rpcy8HG2+lf03uPV6NqWYfbK4wm5In1T628+3kGZ11sGP01+ynct9
         AliADmTcGnNf9R9Nzw4FxHH2hJ6Vf3YK6qxJ6SQ4Hzvgws1iRgAtvK6YGCFTj/PiWdQX
         RCtp/DK7CrNtYnvSESTNZtockedicZqPJsT6uKzFw3M1ol9ekNCiwYApsgAfCv7WYS02
         mH6wXUWuszPZgS5weuukXQRpcaJ+x4cf0/G3GNXBPj2IcZmcueIx7ztOo/e8BhpJzJIE
         7iu6xYKG10Z9dFNlylevXuv8SMcAekX+xY3qnXXM9IArmnXpl1TxS/9T6+uhr2YATUDQ
         sD4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803385; x=1797408185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=;
        b=f4WTzKOob/3W9dh+D7TwouhjM8ll5vdfWh5BpxK7P1B/Ga5Lq3Y90QWlt0h/Kx3RSR
         FNdJAfXfwRmrgfAxeZVOjNRse9liKlSUhvMr75JL3L2kwbsWJH4bmQ3gzroYNcVYV8mG
         oqDX8NcuGOrLy9W4GKD+iU6UN+vf0LxeKEdeYoewHzD10uPgqwCPYrR8rJ5S2AkfyzvR
         66fMJ7PdGRRbH6eRyTiQZfL93QRFOxYb35M2iny9D30PpvsWKDtyIEp0Tim58Jxp+ZvR
         AmziLAEPbWvfrLEVm14/0YIo6meb8mf6IuHuKvn+SbiFZV4JJBjHxd4/l+C+i1pa3fQ6
         HG/w==
X-Forwarded-Encrypted: i=1; AL+hErEDx4LCJQAJtdTpbV1T4nl+o1p5yASU1hTa+Y+V4DLgn2UoRhUyH+oWE4+OqqZ/WFyOWQmDE9ImPhvzJApV@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y1kp5xsLxUWZZne1IQZgG3JyHxx8wePAmSWbw85JCJ3BCLjtc
	3fRkeVmYAScqLTdqdO1rHd9JPJNRuyH8aOPoRzKFCuJDdVg4ujMJG2BnO+f0XTSpAhJo7SIiI9a
	6A5An7hYc/vga5nIDN2Zpen8P5eL4MOf3QtEwZNZNyO6l41E6PhJlHUs76jUlaFAEUaYMjdYbWC
	ju
X-Gm-Gg: AZFdTZcauTuxSGTFR1aE2FYnDN6K3Nx+rDGhFstFZkBgUANo3DHNjsyE/h3DiFjCzYA
	blVGYy2mvbjm4MkEnYO7RZLwWjM2AgQOU7GA9W3IWanz8eisbgozXv8XJzVTEBEP4yMltzgGPq5
	3y+q+GLe1qOCtn2fJCphgqhyt2iU26jUth0p6gmHZVG5v7/uT5GApkADHwCbF47DIVYTtQYfIhW
	T4c/rNhjsHWmgb5sBqmLrthzPjhrsLugNHJI806jDiAeQSF618NhfYKW7cNytnKAv89iq//XO6c
	VLk7LCFPr5pGeh5WFtxLdsY5j08fOgIQd+GcULBCp3JvC0QR7o3zQdKtwGgumoNI/twF/RLZgRm
	s+CF5bLlZXMKlmaI8XEXy7sabD9hanE7cuoBZVwX5oLVAT3eZ/U9iCuUiYyypMohs2bzdsw==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5070061cf.0.1796803385193;
        Wed, 09 Dec 2026 00:03:05 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5069601cf.0.1796803384603;
        Wed, 09 Dec 2026 00:03:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a89sm56087366b.24.2026.12.09.00.03.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:03:03 -0800 (PST)
Message-ID: <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:03:01 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Yijie Yang <yijie.yang@oss.qualcomm.com>
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ip28WistI9dgeq27VsTtjdisv8IVNYjg
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b190b3a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=x5ie7dV9r_8UB0p3nUcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfXzI9Hw+AywUxa
 CzXLs1ZPI/7UmeWih8e0IwUSFlWSkL/p5100x/VR/UaeyENyDL64HRqMzgAZtl+gcX5aEnrOTSH
 wqbdxs9TDtFi/6QNySSGNaizI/JepEo=
X-Proofpoint-ORIG-GUID: Ip28WistI9dgeq27VsTtjdisv8IVNYjg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX2171tNj2269C
 6G+EPpiMeUNKXsE67p9FeXUYX9CKt+2je3dtre8yXlKguJFZti78rUCeKpR9e+5jMn+2518iEcA
 2GG4SqdAf4toMJdiaNjNUWsMoit6PuK43sAqTZ1Wm7p4AkpTHb6GOFBC0tgglDyhTtOoY4ttQkX
 1SO3ffh4hgdwM5RhGqdhXGUY3WJTyzGFODI4GJF7sea23ZRCQb4vktkYXRdiqHx1vS37r37dMdK
 YKz9OR29Yi59s8XVRwEA/JUEbSegc9eC1M7jsYSZ+t2omFZ1gM9FOqn05I+U1BcG48J0viSlEu3
 FS0ubPrHTxPjTqE82ey05zEKWcuLRhJrVlxmVypXJuDuP3vCIyT2kG1hLTwZ5z5iAMaInNJtGDX
 V7OiDwoFCk7qsgrMPmoX8DZQ+zImNwZhxd+ytSzJJ2qM3R0wbMQ2VcdRQJv9HSsrMYEDIgG7PMt
 t0t0bEbZH3pkQz0MQmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090028

On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
> 
> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

But why if this commit has been in -next for a while:

e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")

Konrad
