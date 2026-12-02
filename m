Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222683;
	b=bOU7onsEGsoUrPv/D8Oj24ox9e0BtQMLoxtJUyvVERke9Lu8hWlh3QLmm99lzbMCMwCy
	 i0XJ+wMTWEKUQlXs35rugIlEQnU4ALwi9gBCqLqIt/uAYqyVXYpWcVIs5EEwn9wQuWe/g
	 OI/LvY6pxkp8qMUOCxQ/1PVbbsneKcozoVw49xLPjHNrRs9fgltvymFb+oCAsVf5v6yFm
	 YkYhKNTx0CtmBMW1uwfZBU+X4TAaKxTYdRr6AGWHSlYmfbfgI0CD/Qq6hDaEA9wn+JwmA
	 nBbpTAO+5JIKkadobYS+fibqjEYAHK1VQ7bDFeaXogqZo1xU8DkT8u85aBHVZx6ag8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
	b=l/GQS+RHhOlNxlQ2WPQvt39CEPK845QKHGv0BWyP79y7QgWUiqKvIim9PBIM8W2LWIsr
	 2gdAm0rscoL1J7W1Un7WEm8n1IKu/nGPG1H3Mm2fpS0PqLjlVIvKJQls6lYUimvFoC1ZV
	 8Y1qfQGpce72HitzUwaNiSdXSWUsr+DKNRquAsZquJt5Ur4RLiWf+f4hw1YgPUblNc1XY
	 df1zF7EzjZyN9Qxw/h9xvMNWobGIJZMqgd3ZzxoS3MgzgrNreiVL7DcB7x5m/3l+ntsln
	 dLH2SN4sXhLFrUOlgYIO2b4OFjH8tFBBVji+ky46AuW+CAo0om0roe8rCvCbZJsK6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCLojHJ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvMSJ1VJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DAF606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DAF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCLojHJ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvMSJ1VJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQBFQ948777
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=; b=fCLojHJ63GNyw3QZ
	Un7vrRRE93Qz3wRnLE8nl9aQJVES7U/yor+br2cTbM/UdOE5FQrwu+HhW11KKUca
	HnZO9N56+WfR9UI8Mps/a0wthfesChfPQPkHZ/8hAqxsbmZcg7YiSeXhX2KcU7uJ
	cItNXLcnc88KJfde1GguacX5ls82DT4OkDmR/96j9wdfq2NkBdFXZL3oPEsBdqSm
	mF9Mv/yQw1tQcbHoEp7UjiFLO/liRKZhtVK8K/ILb59mBqa6kXYvKl2aMxCND4aW
	xgHveNV7r3T5xuMiirRbxj6bxBfi/hpchnk8oEEr3VQg+/eXxDohwxUOORP0MQ7M
	M9wGPw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjrwsn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:44:42 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso567895e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222681; x=1796827481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
        b=IvMSJ1VJMtS8FB3zH2T0mcpSb+fIUXqZG3ur2JW5/rJKjG+Hy17Io6HAlki9+/fSnu
         +6WYXXOP5LUK1SsCGLmsDqQ7aG25w+t2TT+74iQvpiNDgOOYLObjYTgVwTHSiiIjQoes
         edE0MDTVWCkPyoyh55h59rwYt+EsGJuYALvl7SV5PEfp5ATZd37QaPNTY+REwXYNDE2E
         /QwyGMfEE+KqM/yraTJuV+GF2hMVO0rZ8KrOIQgOYY/hjeXHAVMU/TVqeuYig9wcAlSf
         n6OhjmkQIgvuCwaiCJT1D1uJXPuzvz7A20qObr3R+w38IJTDwc9UQKzkx/EqX9CLBMG+
         GEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222681; x=1796827481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
        b=VHiW6f5oJFn1ydIsXu+NGAaQmAjo8aVrm4MhPSJSYCrKEmJ53dsjM6/GBiCaOkEGgJ
         y77+pMQ3FZDXSCH2VKR++D37MX+xp5FJe98/Wv5yzO79Dyzsi7bv5k+Xqo15cjcL4tts
         xyYXjORxN9HCHQg0rD57iPkykW6agGzQ3sxtXM+nHFTAtqm4FlVdc/LTCP2v6VtwxYEh
         OO3xwbAxQ9XaAZ7pXfTx77TIeSxonOINNp396Spyf4vXYlyWCPTvzdu4q7W16h2kxhVX
         YxF0RfWelKOHhPraNOrNEFrguSL0xOZ9EfpJ/JzoEB7xxSSZNex7jTUAw6IybKJV7o+u
         iM4A==
X-Gm-Message-State: APuU4Z+UioaQvOjYYmcaJUnKbmYbdUIGO4sN8W7glkL9Qeqjq/uAQ6sw
	VNJ/Y90nvIzIUECq7pICV9rypTg5vTL52kE9qC2aR2YgUQVRpI+aAwCfkLlbzkLUb7almP04Es5
	ootdYo0I9nXxZkfIHvkOIuxTp/Hbw/Uyn8fBc0E+1RIxuXfxTOtmn5Q7G2qgty//ijGCB
X-Gm-Gg: AZFdTZew6WTmZXdMvjczq5jakwtPpUje7MF6plZs6u3nYGXIhsUpn9GcgESgXr1KrQb
	6vMIPgCd7pJT9f3MtqG8+dEauqOFl0cv+117SS0Mia/9WUMWK0x4pfuyvnCXAjINAYfnHeJ3rP4
	UHyDF94RUinPgSe6M8o4QEvHJr+/Wu/S0sQAJqcAWtPrHvDke1xp5bPefYdlzcWPXrNXT4/RbBN
	7YTakwOldo7uKB9YvYyG49LyKZwcC8qQQemC7HdPT/Zx0tY258CqzItGBpm1om+Jg5dSwsMvMtf
	pJDXbQG4lu5y05ZQVC6QXjrmVB2fCNmUnYwBPFUQSlUVtDOrvRxlQWI6EM+A4aHIxNCgQ/9VeP/
	qCqlkDHcIGiERglbuh33tulHRcpxumTKhb4CjrezzEfm3Ps17a7EAdKUtX7XAD5N6Gu8qOg==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr32888826e0c.3.1796222681260;
        Wed, 02 Dec 2026 06:44:41 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr32888799e0c.3.1796222680747;
        Wed, 02 Dec 2026 06:44:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm849412366b.47.2026.12.02.06.44.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:44:40 -0800 (PST)
Message-ID: <4789523e-5b65-49ea-80b6-e485fa10c685@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:44:38 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: FW6anB4tY_CYY2qHN2eTpevhWPT-TyIk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXwev+a/zbxEyl
 k9YpzgSkTWB4f/0GJntAMz1iQNsQEMxWq+RYElqT6xu1XxoUWxn/ASIFADY6Iv4GePlWnkEaodK
 bzy9m472t+ZdeXhMSr4cWtg//yyOeqk=
X-Proofpoint-GUID: FW6anB4tY_CYY2qHN2eTpevhWPT-TyIk
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b102eda cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=G7WNpuDq-IFSHzVXpnkA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX27IdUvFztXya
 Q2FR4faq+LveHKJ4fTcGPkdBlw+vgZCXOKV0LVEV7r83AxQojKJ3aLhI+asLcnimOuzvdfVF5OC
 2zWUE8w+uAhwaBe2qiDOGHGuShKQG7FVCTgTPRZZpEHHnsIsAlWQCXVpDW/U5T+9Eptgi8cNAYd
 LlwONNBmbWWJpfweYq9f9nIbvB2FzkTP0XDoRNHCg/FIQqTojnYCIFMHAErNJH/UoXJXF1ocKbC
 kNZsbRcK7Fqw6X1iXmNL9aG3emdGX3VqS/Vhk6lulYwv3ddoe+SzWss5ljIBEhy4rRj76kIZDPh
 Hl/eTTXWHJU6q1R18dyudCiwfulgwAhOFQ2Th/Mmho3LPrsyjIX78vBiInGUY0zYIvFikg6gRZl
 /deajHZDV5D5UYEYXzp1OcbBxTDJJx0OrPn9jXIi1oDyBF5W2pLYoMC6SAP0r3OjW798ZFBAaxa
 PkJdLDjQL9y8YOJAlVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:

[...]

> +			cluster_c4: cluster-c4 {

This is a CPU state, let's reuse nord's label here

Konrad
