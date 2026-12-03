Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306491;
	b=dBBuv8Bap3+CmkUBrm4/q3BmltiMItDpMfqA7G53phBGeCS5MamR6qZ2cOcwK8DuCXjI
	 HupJDIjqCJo9A20MP5ktnY9A1Ys1DdpSUvRPj4qHRYvVIMMPoAWgX0RSP7EsrRgK7Pmq0
	 rfORaQZzBOmthMRebM8WcswLHZ/262/gRkK+zMn8Y92aJ1xsZzLp17QIsiZheom5JLDVh
	 2YPHAqaUf/a9g2H3O7iRYUS3pqPjxCBXf10QHRKo5t9vfnrScdHJ7aR96e9W38Pnaoben
	 Co6YtOxLQhgdO5EdO1Y4OuIkZrdgCvfw/PV6MkptFihmOB2r1FlvIDcjzD/DIS9g6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
	b=Wvqz9zgsW02L/3oeNlThGGVbi2BPSoVbPnfC94Gb/3BYwCzWrxyVUGNVVjMrsMN8j+GD
	 BO6XwxywBcMhB9tu6XgcdTX6JNeULji/XC+NW3T7wjIexqQv3vvQtiLAbNN1/RAib6nI7
	 jU+jgBBuWTtCy/R/2dDWhptP0b+cpIOgxpyBThNrVO+WskB2DnJWOHkxOXUaauZ9wTZv8
	 lKjtxvMcYScG569xP2FVMhIpAqpfoERxE9rSkIqZSd+nOHSbEZzqoXvC++OTRbaRXhRlv
	 agyqqF/7j98zZQvN6xjETi2XnqpPxc3etjI6dcrGlchxTgoRHDOd2oAN3OQzX5I6FVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gbv1vSTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFADg6YD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B35606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B35606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gbv1vSTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFADg6YD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmGkv4086520
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:01:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=; b=Gbv1vSTIbuw8qbzk
	K2tLwHJGm0PiyBKp2gTl73fqrbWULSxVQ7vmytRrT4GUOdcKJVY4Shck3kAuwdjQ
	PEq7Oz8b3r+LsE+mUNjH8bUZd1TAhnfPbA7DbBdZ4paYtKEOQeFCmqVa7L/NBVIQ
	v8pyXjh75R/gjpBwFdzj63qFvR7Nxjym+P9jSUHom8Oeo2d1MCJjCC9CvRIMwKkk
	/5Dtd06n9/bC27sD/LYALs4ZghUxAmicYFCktPcOTlYjD4C8abt6KlyfxQBM9QtW
	vvKltzo4wc1VEnknFuJRh178Ybr4lNGWTqNDYAakc7CXR9p0oRP+NNDfBGODRd15
	sI0QfQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99kde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:01:28 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f014b11ce0so12179e0c.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306488; x=1796911288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
        b=bFADg6YDsgYmnQrva0R/T7h5cR44ziQvvMLO/gsAS3+oAYyzwHEvWfPQhVjJN5+CdI
         b172KuGF2kzVvcs8BuI+PXZWngvaxNdefnIS35MGSx5+t+xsXbqUGzDf9VAwvUHUo9Kb
         Irny325fCB/h6mam8OmXHZNqO3qEAfTr5T3+gCUuA2PFD7d27KaymtJ3GngGVr7PmEJ/
         7vqY5dwPljN5/cpNr6y4C2n0z81icOvE+QL55+xAWgnH5K0J57uac4J8UCC6MkwH4yeN
         JLIzTYp488sDxa/cHJasqgKtjcSg/kPbZrGYWhPvkQASHfDSC+gqSrRsg4DFNtxYnfi6
         5FsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306488; x=1796911288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
        b=11St/ZDTZ2LdZeNarn+6ev5E5JS9hy5N6EIDrmgnyzuMNE3k3q3lC9Q7BMQDL83BAH
         OOe5mKbotNXJzpBlVhqST6hQ+nUbPN4dAucy0y7QcXpqKZF0WhEOaXIZvWZu5zJ76DSx
         nkz/0bDEcqUkzQpRyvNyW46R+EHOZtqTcZQmrjuuLy3u8WvZiAFrUozEUSeHwV5sZOTu
         Z7ILlwYWmmDFbGZmNOkBdoSLAppZfeIgf+PHSxBJjdLuH/J640YXMXXFHj4Gy5aMr06T
         v1lKyNVroIsxlH7D5qQ/b6C0Xg2WFtd+56CboS+q+lct082lr0RvjnJnrDI2G3ABA0fW
         7HLw==
X-Gm-Message-State: APuU4Z/4VjXBqWrS4+zb+ATfTjBXkVhp+6C6sjlBhIurRcT+mV+9vG2I
	JnlPxdNSfDq1C/xmEw7/Xo6QcodrZNm3+yY5RIzhnNsMvnMN8zDjaRkk5Pq+Jw12jEnHHprHBHS
	uvqAXGZpAAvqAyqFOKeQkRXLp5FowPxrxoyH79ceEKr3qsKixqILzdFLc3T4HMUTZ2/Yc
X-Gm-Gg: AZFdTZceGarNI2R1VVMBeUzBe3Q7d2cgVtwahXqNvNEvSWYY9eHlPDoQ7Uzle+5PXGl
	vAtyqn6MGtE0j2dnF9ASiDU2AfirgnAmwsyRGwoRrkykrJ+KP5lnQOoDHMIDn7Tn9hfD1z0Nu1/
	gUYEbvFwv804vDKQMjsEQ/NayhVvdIDfrk7CEufhc/RLaFV9b+uZe7J0ctk0GaiiEIaBVnuqFfF
	8fVJ7NMdD65dS0n9BXJBow/nhH3NPxt2bsGq5Wv3M3EPyjgXGmvui1zWN+QJ3JDj3/Yoj3uzA/S
	Rvv0ac+nXfi1ZtyVxW6qVwaRBDG6xMQkgfOPwjpOUSeiCg0I6dgc9xuXXL7GNwz/LV7R9dzFlet
	dEmAsHOzNp1b8gdNRFspFteyu1m+Yf8STe5+c/K+tkjvqmLYPZpvCnH5hwqdJrGnUzMwu5w==
X-Received: by 2002:a05:6122:c195:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5f00fb101cfmr1044363e0c.4.1796306487795;
        Thu, 03 Dec 2026 06:01:27 -0800 (PST)
X-Received: by 2002:a05:6122:c195:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5f00fb101cfmr1044060e0c.4.1796306485770;
        Thu, 03 Dec 2026 06:01:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9f705sm1455528566b.42.2026.12.03.06.01.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:01:24 -0800 (PST)
Message-ID: <8c669378-4e3b-47dd-bcf5-131c919073c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:01:23 +0100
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
Subject: Re: [PATCH v9 05/11] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-5-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-5-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b117638 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=DJU33EJn8T1rwcb3WisA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: j6zywaIlRodavLazETfpPzCxOjhGaXPQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX8wDyQAJkv4B+
 gzXXjjOrljCVphL0Gmr8ZRMKl9kfOlwUvPElosJKbugRAGYKqFcWLCA9etWoeoBVVz4MICCULf6
 2kqrpwlT7t2mYJdMZsWKQP0pak7tiWw8v+491XT0H0gJLwUo5tFr0MwTJXbmmQYPuhMmC9uLOqI
 CTrPcCY6rW53OfPYZDrcgiRKaRsyyRaVkQ8Gwjc46ptxO2IFs7AT+BQgP5S8zyZ2BcsLI+zyZOk
 EfQUZLP48kQRTpVmaGEaMEj6URY1Yhv4oXUq34tzEBFQByTO5zqNDNjcB2bFB1+HEcPWgeVDUJV
 ZB4sK35acDHlDBf8Pp5uRo2BY+6CwMq14MFQ7RZroDW4+6VZHodEU098XA9yfK83rs4bV8EVWOX
 Ak07yyjXtcHnOFQEakaPKXphTTPt8kxr+pfGoyP/8QtT+BeNXUY1Su/tbWkDvlYW39xNEt8asmf
 BAtDucdXczEZ+CHt5kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX749y0AEs8llG
 TmOnbI27PvX5hz2jEW07Unb0Hvi7HU9JI4iU9s2juSLJxWOqvlPupjPaa+CiqD1as31GG7Vhpxw
 JiJFidi7mFtYUEVuBfoyVm48phR8dVw=
X-Proofpoint-GUID: j6zywaIlRodavLazETfpPzCxOjhGaXPQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
> all CPU nodes.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
