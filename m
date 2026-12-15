Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320791;
	b=WVSVk6TsfXe5Uc+hsGd7rDnPn4R60Hdq9X2DvTIyerMHISvpQ8MmnYSubWbDFjTNHNFm
	 O3vkqh2/KtE1d54fOH0yGS/VuYZYOCrd3z3E/i8DYpfeBJ8Tp8JrEAfPAPfVRR5I3VACX
	 z3fUyjO0bCpL/L6dbtC4yelF+WN40YO+jacGPalAAW51ZSV6SbTQ5VdZXY1zow/ZPxyCv
	 WIWrsW59T4MITiqSAr5UtrCm6wS6B3hIhtgWu9LZV45i2IRw2rZyMHUIDFTasqvclQwre
	 FtVTMu5NDr4UYK5xo452qiJmwMtVrdDxJbxENAN3VTEp2QRD95EunpVLDTj9It4ANsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
	b=pwwwUxOKjSGYzB4maA7PVVYpKuF6U9ycCChDFQeuuOu4LnXraKWCBnt4XHVyBQT4bPcn
	 Mpb4xFIYRJPceG3BuQLbDb5hGEZLqAMsAdEIWX39jGtY55vQheQo1bemCTugGI2M4kofT
	 cEumKGR2ihitHfp34nAcbLcRPWKa2UBlGTa0XM2NrbTs3KZDU7nuW+hefgnjZnIimO3RB
	 lFMccqm8/F5d72xStKW0D7y88rcJVFi1WtoY2YSO/Z6BwhWPQ2n/ZholLyqLHVch6MhL0
	 RN2D9NvjkSV6FBl0t8ozX6PbwjkqzxFAYyAg6YJsvD7r3Ug1xfAFEHteTzasFUdmiiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y/r/F35L";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYtwtKNb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBE7606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y/r/F35L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYtwtKNb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XtFP4029511
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:46:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=; b=Y/r/F35LoAYXwLKL
	CR0T7r3rwn92P58Jf6mQ53hJnrTqIhJ3KnVsLzjH7v58yywpH15iDNSRpvs2PYFH
	HnS7aqOkrkAvoqKSoo1Q955ceOs1ny+8nB5O8lyAr0NO6Uo8FLSe/rKjMFJnNgEB
	ODfR6xTnHzBS/q9yLJic4R/o/VTHeDWvtfkRZIIjbG1v63vEV+Ftbofvo8TUoKJA
	La7iztAjxWkG5ecQVC2l1/ZYACQcvw7advZxc2VWQdMz3hHntZtfw/4zuhXcP8xM
	Safb4WMfzsrOVrzdYJlstxfjrNS3891PzCACtvG3T5641vk+E3cPlXYDbEJ2/SXh
	CfEBKg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08f4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:46:29 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so7562915ad.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320789; x=1797925589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
        b=FYtwtKNbmjnEZxjR7qeWLP5hA2jaX/SG3FoYtOugDS2LfqLjHcmHZDtGOyxwz3tv+E
         cB+DgmQm/cZfhb54zN1E1WKOeYhpbn5SOXcZCg7BwgKp/UYUga8ri+Jw631lTLjKhRin
         tbsAHvVeLIHFYEBVIaVf25b2BLRONl7dQsm+EikoCXLtjNg7gtEyF9d8JtrNYhmgdENS
         f9DPHKWa9sDQw6Mg3vXDDT52KoAsBe9z8L8RQXorGcho1uowpJlzuldRzBpD913IWoa2
         1nfqyg9CYRBgOp7kRBHTxuD60GbY4OWSnhsWZG5/HbjzVwGD7ZBwvB3V9vi4+X+6KmcT
         shmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320789; x=1797925589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
        b=su/yAftRNys42G45qVhvglgKuxOiVBz2UJUaHVaEtnecbBtZdEmp+jZdtii6lGhIKF
         jy4T6DHn/X++2uCbUCYAjF9aJrTX++SXs4TFoWtDewAbwyeyq9ymH55VPlpLE3v4miXY
         Xljv/R4VlnqibisbQ/aYv8c0xjkBbbJ3AzyPY6diMfCbwhljO7WmHU2M9p2WTqbsBzRP
         eqWaciAVfK/qovnXKJvE1kFdIdpF8kmI3Wv19ipKZKBmAlRp15ZoA/VAV0XCrVwN7TC2
         mbyz4MHW8WYd7VvMyXybpO+8JLrsKaK3Ug/QF1AiR3QtOEzdxipnLGmaPAXGrzpQn/K4
         +ibQ==
X-Forwarded-Encrypted: i=1; AL+hErGWZj4QF++KOC+eVhWG+XSEc0qv/KfAt9YFE/1D0DinMo3C2Dvve8n536mWnzJr7uQBul4iLQHVFPwrZgri@vger.kernel.org
X-Gm-Message-State: AB4q+uHBcKZSSLcgkPJoQ4YUHtQMSMTHZzaflay/I9pJCBLzj63VeS+f
	ez97HMOWrEOyDm6ziVE5V5PTU+NW+bmr55QBBOXV2eHFDVFImNsaOfHmCtk9HxhJ0YZdKEKPFlA
	jIu+4o0zyAQO2AiPrwC0vg1MGqmyK1befbTP/juoRFkQt5TXSB8H6yyquez+V9mHWDgin
X-Gm-Gg: AZFdTZc7bChil7J2ErqeWVCNqxVsBgpRiv37dTQ9HFO5nxryKVlPMEYkspcz30aHBnu
	RWBF/uYx120hhV6TfR1n+ZETuHJ/5eB4XwbxUGnn0P/zTTyRNOVslcjVDRR09g6lJIVt+6x0vu6
	nui1n/ZXRCIS3vF4EIKqE7RfTwgaGMObmT9YXvSi4rJDV7EZ8Bof2/kJ+o0Qp1ey1mF2aL67yjL
	rm7aNM42MEC8ebi88vLfvEBzp2zedhAQIhTIB+YdMJQMuQE68yncEqkO1gaZDWef85rcYc2TIcB
	JNdegeiuQmv8BkbhPTXaBufYvvomeaU2KzxFYdJyrQTmmPIobYOv12U8XZF4G5p821snZufdx7t
	gc2Q9eEbnc2zk5ndWjerV2iH5bSr3YwnC8JUslDgM1UvzdtTprxZVtcF+plrjjByeptejmDyFzq
	1YooQlB4LRoxmr
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr67085325ad.1.1797320789316;
        Mon, 14 Dec 2026 23:46:29 -0800 (PST)
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr67085145ad.1.1797320788802;
        Mon, 14 Dec 2026 23:46:28 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm10353195ad.64.2026.12.14.23.46.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:46:28 -0800 (PST)
Message-ID: <3eeb8775-ab49-4028-ad94-32cf3478325d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:24 +0530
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
Subject: Re: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX2j2XjQbxNUy2
 quOAle8fkZoebb28ZowD3TpUhH60jEBDgO6PA8eCw+dkkywnevyTOGw9aOQYotFkVChbVqbTFlh
 oOHyqZQJaZW4CNOcAeN06c71vzC7UzcoUo7WrkJwGOZJrzfbZifaThhEphA5GtLR0dLEpzkcj8Z
 GRUrrI4fZO2FreagqszvBx4FE7kex3s6HVmwwRSHWeszQVbpW6bnsI7xjUCu10riHuZYP14NtE6
 rCXFAy5hJXE116QH1WWydmV/I/K9FexC7F/mXUymdES3xrJO6XquV8u+vocENbjWWM2jcvaInFy
 uV5YhiO60gLuLgG9bUojdZfgbQGPbX3/EES4sqYq1EJmqjG2D1Tg2QWLIj4a0vDeYKsiKrm0W5s
 m953mw3qZHa8OnnsNtgJIhaV+WeuKgFGHR2xQBXjrp8HFhSEgeTvD0Egviw4/zYniRnu3QW0rPF
 ab+Q0rQr2UzJ7Z3IiJw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f056 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX+hCRZsDR96bS
 RaiYTj4eDWQcp5wjzWU1+Rm9xmtborS+6xm2NOvLzkJj+Ece3Wu5jb6f15dvVh2qD2T3YcYAE4x
 sdcEmDoV7ct17rootN7LE/HB8zpdx98=
X-Proofpoint-ORIG-GUID: C0W57WhrK36znpI_-zjs6NInnl7x_lmk
X-Proofpoint-GUID: C0W57WhrK36znpI_-zjs6NInnl7x_lmk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
> Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
