Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320804;
	b=q7qQQjrqm05XRsIwblTUf4YnMAsd/w7StuaVXE9ZcVqtrvkRMS2BugFd1xsetCbJ9cxl
	 oIp+8duTcbc3oOogQseMPMlxtBi11ulfvHRTshzZ50eIp/gIUFgigUdJUmmcsXQEW/88E
	 JV7omz82HisoJsDKZ+hJf/sAxFkgm7gz7cdWdn+2LeVYJVgCPIn/4g+NY141kFitKPQTy
	 pnn68SKwL9/K+R9IsCt/GH3N6ZW7NVlQPcaczgCiRUQM613bayzNv1u09V7L3ag0B9FNf
	 CTcabaMUx0OQsIanseOfwVRPFvGp1cYOX+xGyp4/pKDW2EXVoAxX2M/RnH6zMzg218g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
	b=Bt6GopfQx59jpLq58O0S2LSY5hHdpNQYN+jZkhspedR9DL9CvQAkRve6i0iDFeBAM+fd
	 SJPpVteStIiiHfIvK97hKBLaxF1ecTFQ0ReWWX9X+fsy1RY/7fBDSAklZ/G1CYtU4OQpn
	 pksQvThkckY3Uf99SkCmjD6CP+LtA4QdG4kcGycKDwKNCBF9FCpMhXezZpGFgTw1RCFrr
	 mWYbaO7XG+lNk6/VQebDsCTZ5EF0RqZm6AhU6gH6wZFBMC9mW5GDs9SvdrpHDgBCZ4VHi
	 VG+zoHQQvube+Dh/X+6ufjnW2mA/fEgPRoMmkc6TTMGya0CGGgcbFTA/SYM2g9m43TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Af/rYTBN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9s2lzQZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71476606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Af/rYTBN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9s2lzQZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G87Y4125748
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=; b=Af/rYTBNmTobhy4f
	PlMYE2OkRTqVjvvXYbqOBgnMdkbjjuw1NjcrJHipf40A7Q1A3nNHhluCuwG61ldv
	4PqpkyYJiVPHOK4MbONSNGi5xp+qW5wNLmd7XuAVSmppYQyigQ5SB3DdnpQznqFm
	GMfR46w+AyD89B0VEBo0M77VmtkmjlgNx02R7NG7/GDBq/dtlyMv+fyGm4N0bRmf
	ln3XIXVEs1f2eNMj2snYb14L/kZXlisIngMuzGIFQWkHzANO0VH1nWH97vqZ92VA
	LtcNu+Ov3VObimZzIkldNiQJfqQaiAfyGjbcO1vTYPcnDNgRhK/jgAMpNG1rtx1w
	v2ZetQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1ej7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:46:43 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso404886a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320803; x=1797925603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
        b=U9s2lzQZ0R4kw+hCaMweQqu9C5p/pKxh02N1VdQVDr5fRSqQjMd+fNnb51RSGWZhiM
         GtfjC9bUY6PhY2g5yTKA6oFDudiY8Iwy4N9Z+AWge8fpBGfD3x+naT02xoqZO90NBFNu
         TZPAgfq2+WgzqBmYPYLq+B5OW1fiV18rrqPMmzVh+cgOliqRt0IvG3JsGpVQsXnpQ5Rs
         J1VdOUwxMEHB0TpxpJVMGmB/twIEk/wIlY1YI9lPAb10aABQlOkNXrq0UcDxlmfN0yMw
         m3YEMbGrmq1TIux+jtBX25VHxR9NEhDDHesxYEMbqXVPHrVbfpSqGhk9sU9tPScRpjCR
         sG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320803; x=1797925603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
        b=ov15UmM/J+chkseDO0FAiuGOyn0J05o6KhFKsLTiDv841n2BzBBCCL+u0HJJh/28JH
         PFflqKNTuJkRwSd/63bFDnve3MiD/mGNV1iAKxURtKVxYcZNXkeeXTnmftsIETLlDIG6
         DEv6FK/3Y+9Eehn2j6mBK9MmTxhJBAT888/Zw9AcOe0cjYL/Fl+2x3PL2ivM97OJwlYZ
         dMtuKdyz+L22Gd9PI+apZyWyvCbopYhzR0ctNsxH9jmZ2MiX1frYRbpmE7RFaiZtsaCD
         QRMyQNLPUKWceZ5DGkVSGJPvILQ1sqpWGHoHMHqgO9brXrh4IagEblJSjSA15jpY1qCb
         kS9w==
X-Forwarded-Encrypted: i=1; AL+hErGqg6hqI0jFzEFiQp+7/6Cabj3ymThMZITD0V1rff/F78u4B7ywbjYChSetBEY38oyVTwzIwUXjUmeWv0WQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFGp9zfR4Jc/1itXs4HTDwCh+ThAbVS3ZsiRcIRrXlhwsM5vDD2
	cxe+/C40PpxVE8JGjo8waayO2KLGBYKzJtCKUQdGk4REqJZRHpIdRviV3Vasi5goqWESvCsWov6
	mvwq6MlAoYoA+1w5K0hxSJMojzi6q0WKXf7WcimAZwIRpGv8bd1zfe+NaLDFFGkqMHlue
X-Gm-Gg: AZFdTZe2uLvxus6C3XjabycZrdsNLlRwFcp5KyV2VGcqAb+W7useYzamaoHiPVLhx0Q
	KByYzLGiUsLHReYvLN4UdGD2rXl5H5FbCBBwail+xGY589TfAAbkY+nYw09ITYi73m3ii+IX58I
	yfNxeGK82d3l1TnlxK+7P2JAI/Dy/hSDNV8umVr78eVOnDXK2rzqxB3lCsLFo2B2xbnxIjpE2Ou
	7nDpGQoRiqB/KnYPtgqDnjl6tvJ9LvsiStdTV/9AAA2+DBneNz3gsxlFRmr+JesXNHwN2nlP+7t
	cPu8WQsJkuuLc5QASqCmWj09L7OzbU0ayyOri9p8VawBD8HCXv5cVa0G4yvfl/1vl/Iy9GNPivD
	GTLi+ACjjqBBrPebxp8wAbP8JZYybPDM1Hhc+SE7onypqtB549i0Ab/IwniX/zIO9e/3G3oKWRj
	l/38fugepJXoP6
X-Received: by 2002:a17:90b:2d07:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ea02da92mr6726035a91.65.1797320803208;
        Mon, 14 Dec 2026 23:46:43 -0800 (PST)
X-Received: by 2002:a17:90b:2d07:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ea02da92mr6726019a91.65.1797320802695;
        Mon, 14 Dec 2026 23:46:42 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm2296564a91.1.2026.12.14.23.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:46:42 -0800 (PST)
Message-ID: <ac7036e5-5b36-481d-a139-0021f17e2c1f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:38 +0530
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
Subject: Re: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20f063 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 8szRm4AgnrI-gBQoIqXmyiY-50SuvXcs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXzj/VjxF4Gd8K
 1/4WbSS2/E5yczPVYZd10IpW/yirbkUZH4jOMPx6cZwWiJTmjCoq/lmpcNO3kHB6qeUii3Lt/pS
 tMkO1CpM1yG9utey7A/jsgxtc4AbSbgGrAf1StGFJk7X/HIccYIdPNF7TxbAo//7EBP7p1CyQqJ
 wBJ0Iv/R1du4tfHetCtePHVxdtNlaw5CmPKueRPD/WHOslSxpKZdmYdgE/UoZ9JJzlzVp38zgIr
 RoMS8XaAAac56l36h/97Po0xBGxlIX66+YpTLYtwDxbIOlSqrnNsNAwyCu8GMkYlsnX9K+6cEvi
 vjgLwLOqxkVbXZBnlMt2GwzGhvXJjXA2YVZX+GKyDMsll/4Or/+PwODR0+KE4uGrKWMzRUIYH7J
 mi557Y4oTe/d1yXXcGu5EtXC4lv6WcWGRbOHuxbSl/Wusm6xOyqR/EV/NOyRkOF+BxQQeeHX9mM
 DeFRgtnZ3Zn+YSCC0cg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX0Uk5JGCXtJhY
 VayA3fqQ/l+fb1tG9Do3VjcQuHEB1mCSsKZtnEjT6K6c/UAuLFf/VgAq9tivSwdwU4xnZRWd1d2
 3juUoOuKK9HPx/P5GRelvgO+LASXY74=
X-Proofpoint-ORIG-GUID: 8szRm4AgnrI-gBQoIqXmyiY-50SuvXcs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
