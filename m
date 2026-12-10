Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892146;
	b=QmQAkxBfnDdNMdi6p+B+A/z0qsQ2mYMorjGI9D1iIKxQc3D6iF4LFlV6xFOhMtuZLUhL
	 6Uvh1SEmfnlKzrn4cDv4LgV8yqyWSzf0CMPo8TtvHrhlyyScqry61YDx4etEyYPRqv0zz
	 qLHuT1h+LewtbSz3yN22soWzj6bRStbP5xSgrp30TuoHzTOrLnkKnkAL7YCO4fN407P1B
	 0TvV30nn0TDlezYJ0Z81thcuAwhRD3P7EEtZ8eYdAeYsGqNAp/hj9xEmx+N4+N3EbRTJF
	 frsm3drfPTCddvNcDBAmWhrTKNBLmjRF6EcabZBCSfKjyniqXUZfSUZ60wfAYe/VhVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=;
	b=OzjNWzzko3mH0Thhf0X2jPE8SB5BH2d5/d/8TaS8rJxgUExuAz0V7+HLZCuqgxiwPp3/
	 qSJyTYnmG3lrsIiz7lE0cP6Xwrw/zxyi98lzzCphKiJ5mdZf+EtFtvOsUlEBBfmcQt1Wc
	 YPdB9yjVvFtPL2vZatbDsS9qlPJ78RozPte62ufAMYFOKB2SCZl2oTWTor6ibvXF65fk6
	 hh8flmcE/zr/csZcH4lwyn0/6j3YokQB9KDsYkvnvv4yA2M0avr5BBW0BKsZpacYP+jpl
	 WpImCKhdBGBFnOfsY/nZrSkVOBNkSLejIrFlAKgXpNFZH9cWgDXbG7n43g4wOfBLRbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ex55oVl/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2HmGKaG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6167F606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6167F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ex55oVl/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2HmGKaG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6925L4012926
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:42:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=; b=ex55oVl/bqk4Djd/
	yIpVHYcKwBn7u6e5zTCgOfcgqaNdrnh1aNfOY/m1M5vSitAYDHsJmNFsjOqvZ++7
	Vm6LkjgQEHgww8JktlMvjOCyobpYhyjGTXUTiyx/ReUnR+RJmHNw/YN4ku2JmxKE
	MA2sXDrxuxxgouTs/7HjoVA2kf7ljC+G92StB//hd9Jea3TKv+b8+MXABD6H+cXw
	/AiZ/3ElnZqOyCTPO2FOtzCSCM/K/q6WHqosqbCaGR+NtAXyuuKasZtIuZC4qrwN
	bTvUpaQMLb+fI4U5x/ZCuaZcGdVlq1W3R5ZpWwItwb57/PzJua9m5nD6KBb8ZXH4
	WcBn8g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8hkw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:42:25 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-920fc1d3ee1so2793396d6.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892144; x=1797496944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=;
        b=I2HmGKaGTJ/0wxZpHwMF3qpbtEjzQpPG2ZqJ58PyNqEKgoxnGvdfLvucwjC3pkD7CC
         3OhSkEsZavxs2JUXGm6We6GAr8ONYaihKJJP4Uyu3HBBPODVP3s+TjiGxWnDcQvHjRr5
         lU1TRN5eOZHLe3jHPVJpAO4pOKUcdxOaQEaWi50e1iOzquhE8YI6P/JR8+w5V7Ubwrq+
         g35xeEoVu4QToeMEoIcciWBWmuKphL/eoEFYiKHcQNWCp4ekm4LDXL9GKjs8ps6yd5RT
         AlGt+bfR0NVYcEzZmNeojIKthJRrbNzECVPz9D+aMBRKF+8ac/llkA6kw6n8ycCKzF/u
         mZUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892144; x=1797496944;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=;
        b=xeBOBBIqRJ2YA/5o+G+FhD7JR5qv9GbFTPM4a0Y60YeNnNSVS+JWQvILAZVoSagIQT
         Cb4hmokSf8O1C8nqwLiARdBZiIOzxPqVqyflNuG4kX3F0KHWDS20gw+jB6WJyUtiJ1F8
         654OTfVQKTXbIjtXzGiFMB0qohJXamsUAYD1k5fwTsugyCu6xO8/3Tm9gBzkb0QMQiX4
         JCE2Qs7SqefTR6y8ajsJAmi13ps99EOSsfDy6nTPhq4G9vlNYZT8u+i6tBIg+GVYug3a
         xdIZQOh0FbBKbGO6XLVbKTat3Ib7C7e2lQrXHrNR9LLBECIkqOuj6dx/Q3SYf0TTceZZ
         APBw==
X-Forwarded-Encrypted: i=1; AL+hErGZu3U7emvz9d9zZvZ9Sg5MQGhsNouXakjZ3dy914rshIzB1w4qZ9w6GGnDVaw3ssYebBWCjXCxMDOJ0Whd@vger.kernel.org
X-Gm-Message-State: AB4q+uF8MQffVBXDCtT0iupIwmfrhq/l5InrUF9SQfoH8yt/N2wBV2yk
	i0eMBF1cTRGt12HjG1QEw6jERZbFvm/nRjgZe2K7NdJrXZaPZsqrMj+OyFf4OeVjdyq90/Bn8xU
	1/93AC23VgFvQgnrGJoj+e9Prc9DaA7iYngo9/P0NURGYGDLVymaVIBzb/tnRV8WrnoF6
X-Gm-Gg: AZFdTZclQjzwDtaTAAQ0q+jSJXiuHXsUQabp3djHmtevqXZ79o2idFNaDzbAtiSOLVb
	lJJIVpWmSP3GnZZAf1Ml9yEQHJwI4sEA2NFmJsDXy7wlzBrvdxRT4yiO5PerqWW5pgY7LCntCxI
	pE6sZ08NBVHFxdaHMZ9nmA1ESra6v/2ile8Aa8xJG3Ug1ipP3Tx1Yqle/WJCaGetacJjpDbRKaC
	mHi7VkZll6GnIXvYhZrKeGkD/MEWCeR/dH5pGUg/HDnb/0iMZl8Jd9Ow4O1Ypk6/fyA5o2TvDrs
	/LgwUSD242f6jOMixJs2l/21SHa77VunPNEBqltVGXMNGbiS5Hw/Xxrw680LqBX8HxF4QsawNPs
	3rTNKPsFH4IkQoREQGl5jpGlCe94zf6a4zA76Y41Jogmw19LFoO5IM7EFBZM4HaQGve1URBc=
X-Received: by 2002:a05:6214:1248:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-923c9ebdc93mr79109686d6.0.1796892144109;
        Thu, 10 Dec 2026 00:42:24 -0800 (PST)
X-Received: by 2002:a05:6214:1248:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-923c9ebdc93mr79109196d6.0.1796892143551;
        Thu, 10 Dec 2026 00:42:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6666f92dsm1621716a12.29.2026.12.10.00.42.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:42:21 -0800 (PST)
Message-ID: <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:42:18 +0100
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
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
 <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
 <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a65f1 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IPQQAa6dfdjyyo-EwhQA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: NX3GxJQ4PWEqBxiY1ZIzUlaECg5AMmds
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX7AATdpCgCj6Y
 qD9Ec0w5jw5fRxw78S7DSCMh8WeIdJHCB15CysQ29kWDl6LtW3So7NYnKIcaoFZ46IbnMDjFPmQ
 u3FrMD2ySC55inMdYXIXKv4+t0lPljSFqhBISSEeqCxzcXByx+/7zjBYsIUSApept9bmqOrI+fP
 nlstsQ6awkA/ujh3LkzgvmALLl4VNOHasZ3GjpFaFHxOXgeOwWEgudRIuW0OIlBeAMYSfSMZXtN
 XeSEjs+VC5/zkov9UOMCC2mtUwQt0DWT+NuZ2YKSX7keUEsuaRbFs6wCHY16rE9IRq15nlHbfx0
 Bq+YfmMaUyT2VR3VkXnu4r9wV5ulmMAGEOz++dXyNDd5z/9E0w3wersCYga5ZuVu+GDVIRTTivC
 Vym3YsUNnVNKkEOrvwaIcVbO+mCLYQ6wUqHkTzE+oH9bnPLKgVOqryMJNQzH81N6Qva50au4S4N
 K9jjy27AThNi8Usykxg==
X-Proofpoint-GUID: NX3GxJQ4PWEqBxiY1ZIzUlaECg5AMmds
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX9z04QjoP5KrP
 kobzn2cyBQCEqLwOxnLBEyf5nuV5OKB52bBSW18yH7ffnq7XuHQiI9Cyqe132/j0X42Vhnb0tj5
 kPwowZGDRRVYubGtK70rDLhB7QfwSvI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034

On 12/10/26 3:57 AM, Yijie Yang wrote:
> 
> 
> On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
>> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>
>>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>>
>>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>> ---
>>
>> But why if this commit has been in -next for a while:
>>
>> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")
> 
> It has been merged together with the board DTS.

Correct, so what is the reason for sending this very patch that
adds a "bare" maili compatible?

Konrad
