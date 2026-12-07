Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656350;
	b=WlC+SIwA0P+npsYHCAIO/VESw43JbvtP0wpg5qMwxc2NmDJxxEJSQeyjkPcZMynp28xB
	 XMLkPmGWP1nhh00c2irY2YQFP6StjFWVnVsd/gS6j00Tp9cVMxS/czNAsfujHmwnr+ag8
	 Y4zhM349zAoUz0pw22FgOr1QNdmeUqeelrQklN9t+X+iIrzTIeM/qqFaEB3LqiO/IwBXc
	 PXOy79yjK1CKsHgv73lwZ7X3fL1G465Wsq6JnsTFaleuZx+Xk8tiWrWYiOFrXbiI3rWLu
	 qFRGKPx7Ztp0/4D6B4NV8F4LjimbVYnW5G55vc65nqKdqYP1y1JwIcRUBR7YCXVCFUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=;
	b=hDAjxDl81ayNocgM8uZgafwBZ0t05fVIhInE4kWRkeOxOIQgB9vdQGvwruok8kZCrHRH
	 kaUh0YH75WrAPdYgE2o6+nrlWhshlRsuP8ilv4N7u67VX+Jd7LOO9KpjSc+Nybej1Z41+
	 Z7oF+lGp8VtwxFzBuEcy35qdRahLysf2uzPNMAt+z6soAwX2SMbPeXqMutsUiEfNazkQd
	 n7xthVUvCZmRuWlGqRO3y3e175EA3ZYUDQoHs6l9p74lElBms9kETvgDXS1BjGLuDBRMd
	 bC2YSf9N7sNt2/38PkPV33z1MOLWx2IWjb+FYhsneDvgaeMOp6l3bodr8Z5BIIE9Znw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FYRfUpB7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y0kIXQ/0";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82DD606A696
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82DD606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FYRfUpB7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0kIXQ/0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CdPIt3642118
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:12:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=; b=FYRfUpB7pcz5hdmM
	6zHtmnXDfZvPHIxB3hGUKJ+BtHv1G1cXxFCEIbIxhbyOKYe+hwRtECc/4kK7u4HU
	AnPjlNHBlZRo4jNg4H/LmkfvQDDyvUBU1pnDNtBTdeGGlYyMKq2c2XnfxcObKuob
	kj4JUJVtpjpiwako1T+Oq/uRLx5e64ooKgy7b76j/SeqByg/QVzNIflrAqmkYGEL
	9UnG4AGcB4U+oaVqQB7IbX2gfoLxCm0ButXbdDJZqglbk5UifE9MLRvb6OCkXVQi
	M6g8Mf5nEAGrIQK1OoGhO/nTJ+O/WxzTEap0SE5RQv9Y75vLw/YUNT4A7eDZtoKM
	nO6PoQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8kk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:12:22 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so179891137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656342; x=1797261142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=;
        b=Y0kIXQ/08aIHOe/afzEex2dYytL7NZMcoB7ItE+XiKV7QpNjEP6ZW6u4Xd7BORIy8K
         XS0Hd59Zq3nntP0QkQts+DoykrP5ZpLIUmguOgCw31qLSGUkjtBxWn6HXZ+GMhIQh0nb
         ldJLrqez8ND9aXYbfMDyHiCAF3G/NdUM9h8gLg9kbl3VvpYILLHlur/oFbLeAVVAmILR
         UCVKAeQA6AUVD0PfAXu1mKmYYR6XhXAfqbU82GzJgmFJltQhw8YJOvAJRB/fUFkVGpFY
         lzyse45msrIZwflWQGR4WYH7Qkph3cF+X3kZdfQcvOi8XT6Ck6qZ5bK/jdn2i1l8+i9u
         S51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656342; x=1797261142;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=;
        b=PQXtzdvloRM1ONVi4GnDvWk1SCTe3ST/2Hf4ggFFr7YHki978g/dgJWfpBaJxu0ijS
         75gSqsSw4ZItjIWz6RjQMT7cI9UcaOy9L40zPy2XcvEATm761NxNpCpuNlhs5SlMKds/
         /pJUnwQb7IS7/+cXGwj9VaWzFftpRHJCT1BZyzxEZNF5oxDMDsMvrAAXgtF8EKJjaboO
         wTdFriEjytU8bIHqNKxq3q2jBEXkv95VZ4zDSdHs6TKvhemUtJoeCf6c48dPIYy82ahH
         6loJlWBeMBkWE7FLV78fx8PJwSURrwIUrW/ovx9lwkGKk6nYnYDmEBIJeO4tIllirOUC
         gnBA==
X-Gm-Message-State: AB4q+uHrmPegh7f8DSyIg6F+ZWVl27uNza8UZSB61Q7XM+NCucLGT553
	a2HWPFg6u2oCfbAY/hcWG8fuJ2Zn9mz9cpwLwCIF+Rx42NmQicfiSUANB4/zRDXxq9REqSEk0Gp
	VXE7hAFADUvZAIv1UpcAf8NDxp5eDAQIobb+Bspq5aAN3+HfeyCIYRaZq24FbHycVBpAM
X-Gm-Gg: AZFdTZelXiusM19cvG+/UodYs4M5aj/HOT7yLo04qX5awRmX9bpUJY2fwcghJ5teCWN
	aTvN0aiR+S2lN0qqI2HQE/wRuFjK3ZEl7wJLID2N8Z5LfxRAW3St+ign2lyVY0orExlZJQP9XzV
	l2X8lMM8+9tZB8VoyG31NZdxxO8OGe3Qn/aZk5NlPZbwLvunaSR+n3dQ25+bAaBV4E8IXb/JRU5
	kFBf1eN2Z9LQXQ+wVFDMlviLo5X6QubrmoG/RhTpzkNqePIfGGlSCuFI98aLAR9EW50ZYpBFBAG
	+LbfqRwckp6Nwjbpaw9Bw2ws18YhKnZh50qhwaicDYFOwLyswgheJ/Nbon8DYmaCdkSGVNMTAXq
	H7hsMVEh6wmOz806GooiUCKpyc5rGWGD+H4wiKr7xN3QTHYAGCPcUJOV7u8xnuC4NJ2qpiw==
X-Received: by 2002:a05:6122:20ab:b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f02642fcfamr6545131e0c.1.1796656341868;
        Mon, 07 Dec 2026 07:12:21 -0800 (PST)
X-Received: by 2002:a05:6122:20ab:b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f02642fcfamr6545052e0c.1.1796656341236;
        Mon, 07 Dec 2026 07:12:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm443001466b.3.2026.12.07.07.12.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:12:20 -0800 (PST)
Message-ID: <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:12:18 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aAipH3rnLOj9nXjqExt2_1OLO4VnoDW3
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16ccd6 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=diCLVUVt2eQs4CFRwJUA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXywUPZHenaAG4
 hkr1gVvt4z0PdsjOL1LbASCwSI/rPR16ZIcq/Rc417aeMIhYWm1KYAqYc5yp5x1ItePNRrNcusw
 Zf82Ol5qprdNAbJdftcIILlNsXyVcKFCwqRfY06JxyraG4SWKwOaNS7uu6id7EgUC/ABGcQvaVl
 voMZmAs2VnGToY3kcn2Ds6DzB2YCZ6BGM5SVYb/CycMxBLcS/GxP3w4eceFkBntdK0xEG4ywOfj
 uxjzgw47UWvbk2lsNbgY6UqLoRmbbdqSXovLtxyLAhEb9KpHr5uFXMxy//rUr7WDhvzmkdXJL8P
 klk7jZHSr/B3j1k5tqc4ElyLScIYvPL2bQLdFxEpEzxbaW18V6SMHYtuiOuE+nW6lzTLTC1XmXx
 INRo3rbI5J36pP3mIPH4/SD458NrmHSM9IE6EKdhlQIqxIAmt2Z78+naFBMVc8STAbtwTOvd8QL
 zB0NgeIumN6M0qKcZ+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX/QfiD0AER2vC
 AZIs2HykDLSwEZQbT37/F2EzBwcfcSUp86tRhQeBFhO737Q87qtc6F28vQL2t6g08Id6mJO215I
 x8edXAH8/lcMS1g3JZL2nB3nnIZs+UY=
X-Proofpoint-GUID: aAipH3rnLOj9nXjqExt2_1OLO4VnoDW3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050

On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> This platform has the PCIe M.2 Mechanical Key M connector to connect the
> SSDs over the PCIe interface. Hence, describe the connector node and link
> it with the PCIe 6 Root Port node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---

[...]

>  &pcie6a_port0 {
> +	compatible = "pciclass,0604";

This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
unknown reason, 5 and 6A don't

with that fixed:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
