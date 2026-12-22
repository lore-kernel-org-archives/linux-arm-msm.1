Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941642;
	b=WFfjEsWCIv77ZEXd9n3A3+GZL/fMzS34jdFhEQfkaNGp2VK1LHAEhXfJRujBQmv2gUXJ
	 50tnl3hYpxZ0LsDQcnE2Y2NCQKLcMe0VQM6JCNPUSFXnyo+ydk8RCMRHuV7D5Ar6duL+c
	 9V3MGHyA9gHjx7jNNiJGt5oAwg0CAdxgRnlmWtKiMqBK/lmXOa15hVFuhycQ2C+ZmmADc
	 SBY/5AaPkO95dL79N1OAkBDxh06W9InbCOVZ7AjyN9D5ZN1SBIs/q7JJ3Y9G48pBrJSQ4
	 KIiejbG5q/Qwq216c2w6aC9CZy3xl/Dyl+vWCVeXhK3grX/WEALLCSinwP0csrkICNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
	b=1S9ShIPq7QEp9GGYVTf8qIE1DEPFCJdQZ+dHEBP9mE3uHYqDoG1ORnm4h7et32B+yU1P
	 qUnRK1LSGBx8b0MlPJMD/y8AH7iVce9I2HZH8ds8lJA7245dCa9GoJkKlB2sCmTlTmSRg
	 3ineh1lEZiOVtyVIByNVA3OKtjpitr9EKLCT7c8TjzK89uAeZtJRzK2DaRqVg5YHxGUSp
	 Oc9rqve88fWMVZu/IJ8hZgxyA8LtTV7CxoPJqdQ+4TdYhqiJUEWvbsjiNpXyhcfDfqGIT
	 uqxSF15ABP9kXlv7N45veq8cm6AeEsXemkdh5fd3l9r87VZtXqephZdqpe8MNhaip7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50533606A337
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50533606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBwL3962739
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=; b=R+gegeAoA8XC6nLc
	jpxhQafsleAmcieoYrx8UkvG5ylwy/TJ3S6NO707GjG/x/GrlTik1m1XJGG+SKla
	Np7bhBXiApOuVGq4vZW8UPD0JCWlqRRD1FYhs9SnwwryZyDv55moxTJYLv1Op8lJ
	8r9tP3cRVeIyuskaQAtq5ERotqnRh7GZwTkCJxS+SbI4et+0nOto3VZ1Tg0RunmE
	Cl1mU/pbtUZgaUyyhGMmdSownhVE7xv/pDP6ZaSSp6NCuUccJ5HcXVaWB1DfCyb/
	yVe9pkB983rWNoefy+bveV70VcqDOXzTyThUxTJVdORAe78ZEjvSW4UooeUcWBYs
	LMH+5g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1th6qy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so109081185a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797941639; x=1798546439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=R42y17oK22Jx/wE4jnZ0f5/sSyMwo1tXLnbn0wS/ood7O5lYtK4WiFqdFUI2Ku14Fo
         JK6rTrYfFF0ocrsUiFO0IBozOxsE30DyV8CF70n2Eo1s3/uJDufYykO0li5fHRafMstl
         zRHM7VRR3gVsWWLhf2UKf8nUB8BN8DIkvghIKzIQFPTdOack93esdrkpaQkpIGNBiAWb
         hUIUUXw/OqKP0Y9Bn/Ox8h8os9YDLocqJitZ1KDMhUQF8hncrvlNQ1X2EcqMC/ED3LY2
         o8ICCGNEVvqvW0HUREJKZAfM2S4eMXiwVpOwnAcIFF89/R3IruDnC2tbt2vSV6MbQ4J2
         08zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941639; x=1798546439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=VmcWB4wcS8cF1u/dYyVd5Kk5BLQrqND+19lobiM2D6ilQyU0K4ovQkCD6QMhjl2uaS
         mzvrJXZfl6sgDYXvsJn31T5IfY0eoz7gYR2IuFzEZn2duQsrUTh+wizID3kcu66GFGKu
         Q6ogErNOpw0n6Gq4/aouFYTtVPUxhXMF4g1TKK8kFbeqFnxZIHdViiOMWseHXx9EyAu9
         Y+0nxwUAQDdKcVbJL5bgY/sn6Z2lq4L+iDrAQTlmFqQyit0OrQE+nyLwLaXp3jL75pkW
         Z6cEK94NnMkDTMBvdub4IB45mXTUHqQ6Th4r2fqxw4NJwvahKZlQiU8OEuiZ/9LAtO0J
         Tl+Q==
X-Forwarded-Encrypted: i=1; AL+hErFEi8Ro+887XRr/Llm7fMp3JRYXzVi8xrgz1IBT0iPkX861SH+mSy0r4PPjODTdslWOtNI57u5Gx1wQetzR@vger.kernel.org
X-Gm-Message-State: AB4q+uHQdz+HtLIBuUO4ehLSWdZ8rGZ6nZQBBzmIIyAQh8ci3Pwywe/M
	bCiW40MdjV5nOg4d//6fMBpDyi71jUvO+xfFj9o5pUfqPsv6ku7agit0RT0NpIR2rSXDTnua2Il
	79fWO/ewzxD2FBhoFTBd/TDsFScACNLBoUGZI8RKH3ANDRS9SpQHs3JRBDebBKbUhwPas
X-Gm-Gg: AZFdTZcrHJUto4jcyWO+rOjipAFJFhPuiOZ9ixObggABtZW1QzQplYMjFjiqtn0yyVy
	uy1eO/9jOsHTvVwp2Uq62HC4Kkp37Lwn64qjBQ4IO2YO4tw0QBF3nnOpD5F7FjqlTpjTE9OJiJa
	pGHTg4QsANVWMghJKTSGxBdVlgtjxTZLQgk/yMXyOk8uYtFcbod3adoLuGM334Qotu8pTm6K/gu
	GD8Qa0BhjiZJQPBrXP8qezRTHv5OlNeO/ejjdDxM3jrlVJF6jyz5nXUWjRiZCOjy6VpnaSkQlZ1
	IdM6g8kRGgtQKiNRKdRt68oNh71MapzfSO8T/xwo3D3XLTso8AGCp2vskl4YkGwjzbyoWooEMpa
	OWTWmdCZcVXVDZZeiho3nnNOS9Mjo9oqsStqntLiYiftn+nSj6HKpDQwL6PbfcaU7RxmTYN1juM
	oR5thQdxLrFJwzuBQ=
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225855885a.75.1797941639449;
        Tue, 22 Dec 2026 04:13:59 -0800 (PST)
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225849185a.75.1797941638672;
        Tue, 22 Dec 2026 04:13:58 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm219596275e9.4.2026.12.22.04.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:13:57 -0800 (PST)
Message-ID: <16bd7c8f-31ee-4352-b47c-c93192df0151@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:13:54 +0200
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
Subject: Re: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org, mchehab@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
 <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX0F5yMuKC1J6O
 S45vfN0zHXCo87X33VOAokI5p4EOvJvXE9a8hzsiqLPCyVJQoqqivEgTw5Svom7nsq2m3RB+7Sk
 ebig4VSXhqodnYAVsmn6eufFg49UWNk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX4gxGvsVgTFss
 BL3fXXaOoDW5H5woJEynLhZ1i8rvZU83hfsI3UqlVs1NqtHG/sIQxuXwa5QPmlLCduutMX88aK6
 FtXHDIcxpGV0k2912A4tmcFgkq3btFhshx8Qu/biYmvq5QO+ymw+8dxAw3mXW059kq6RqXqb0+m
 8AkyykQ6V7ELJQ7OXNxBOwh627GVnvPjHMAPtj1KRoYkFiB/L1xFIt5/Cmetx/e1TTREuGY4RGi
 c6AI2TdSbKtTfbyYKfJ+EY73773wnByXEEaInqloILEZTw9CUhMTiwGG2G7vcd52Si6Nfm3PRgM
 QLnRJ/CEgLAeuCjN/rWU+bcA4dtO0voJtTnwGYXvzCtkzV1pv76ri+b0T32S1LrR6kDVHZuwFkT
 85IDZVQRKSsmrcW6w6nObFkjt4elIY+6KyMKNnSO0C3Mj9VV5izKvVzoE+TAidHuA3f488Cr5Cg
 HlH1alu/akAq+B5EVmw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a6988 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=iLfvnFTTotw6X-NzCrQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: N6eLNM_y7h7jk9P7BJVdZPxRYTu3jgGS
X-Proofpoint-ORIG-GUID: N6eLNM_y7h7jk9P7BJVdZPxRYTu3jgGS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220032

On 12/20/2026 8:55 PM, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 04:16:56PM +0200, Atanas Filipov wrote:
>> Add the Titan camera NoC of SC7280. It is an interconnect provider for
>> the camera clients, with one node per camera NoC port and one node for
>> the camera AHB path. Compared to SM8250, the camera NoC registers are at
>> a different address.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
> 
> What is exactly the difference against other file in patch #1?
> 
> Best regards,
> Krzysztof

The schema differs only in the second power domain. SC7280 uses CX
for the camera NoC clock rate, SM8250 uses MMCX. The node IDs in the
header are also different. SC7280 has IFE_PIXEL_WR and IFE2_PIXEL_WR,
and it has no IFE_LINEAR_WR and no IFE_RDI_RD.

Best regards,
Atanas
