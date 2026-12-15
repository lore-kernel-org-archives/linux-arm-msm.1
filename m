Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320621;
	b=uWmvRPyXkfR0dtpJ8OWi+eA5Klhl7iB1ZgGKJpFWT7YWNL6CdNb3fnshc+c0NE6ALXoN
	 6+2gT7NdanjjcQcAcRD9DyFzg9JooUWhdM66jJM42ldVwEGda76Lr7SQggf5LvUehcz4j
	 KnfgjLICtoI0/rVIeP1EQ4BDpfsYQu31eXpctLzkhHv+6jfceo45OjSUhu4XxnZ/YDyFU
	 OTBi6bV0Fz1OTByPT3nEG+Vu6mf0kmZvjVy3krYzPxvxcmA+/eR+fxVAkhFvf8opwUg1k
	 ciIl5uIMd1IGxhvPZKmUoIquOHKcZgYMAOZWQ7TUDeE3UgN9r5TJuZXRMbgpDCO1Aew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320621;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
	b=B2z0+uOBysTfZIiMkZjDdkOdqh2Ad0HHaOAzSWxEAkR/0EgfgmNpRh2JT3UXeXBsLRSY
	 9uuif56mCLOKdwDdwiIroH6sxSqoncAEL8PsvMomlUa6/2QZAzw1m6aMIlffe4X1F4l2A
	 nkqLe8bJUxOXDxOE66Wiv5dXM95ZVNSG9vIenVzlU8pFaNvl61AxSzNPZtjgcRZ2zE0o5
	 +2+I3t1pwyMjCkM3ITSkI01Xu9QikEe8hMZCEAtC/4CAQ/QxUP5HEIaLdgQTH1lSCu7eW
	 TMpYBgwQDRkUnQjOtZn1AYK96xDwqxLI8Vfj4H/G+gCBFf6SQueOtDYB86YdEntcv/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hDgDj/Rp";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D993D606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D993D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDgDj/Rp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GNp62932579
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:43:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=; b=ULMsK7ia9gh9XngL
	xdJnirwgWp0ioogdCZmw6/MUZ9L6hcldyDqnMsHPtUYhK4ef7l5/I4cLRIUz3hu7
	J3FY1fXWfyd7iQnDe2LiWLUAPSVszmwnafmp6d9aFOpl79c7htCKIlFwhj0jFKjg
	MA3ogi86KgFAgpXAdcZBTtN4oHLNC4BUx6Ipk//59wZhLdM691mfZwMsgWY64CsT
	pft0j1+gaN458wQGj1awSjiLZWqCkxh5BVTZPQ9q/G4GPOEVKmE9ZsoAx7tmHNxr
	EcSBtY7N6U8NuXaQbUPXy4uWgq9hnEIxsAt3HmEUaZyVpFv5OqmBnffKLjgRiDl2
	9QcX+A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50vtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:43:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so462678a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320619; x=1797925419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=hDgDj/RpDLxCEqRYbDVCWhrvny0M9l5DkImuFwAFiQhc1zgjWquucIyB5DqA53vfeK
         kO7I9hY09gEeqiCK0RvRnNnbD3IPq9kKmGmjO7yI3X+Jk8C0gSpNKQHNu4EO0jTn/mvy
         POVUVboTvoogiDCgliRLqkDHPLPa/3ZEMcgDG7k884FBEfyl0EXrfcnFOttM8yrd9ZW+
         7p62xzTH5I9tpaJBG4YBNgAvC4AhiNThv8VzkaL7spdrO4GMqnoNYsOJnEaKOathoFd/
         hHBujxicvjhrwgrqDxCkyIBGt8lUsY3xbex8Uj98L3+uLKDZpLD32OVeHlKs8cTYHdRw
         Jpgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320619; x=1797925419;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=2mxxGpScy/BbNyA3h70NKMoVEkQYkUAC4xuNsE9PgyFV6iBcanbRKPH/jQ4z2Rcwgo
         tK39XqDLPNwG8cvH0SH4J+tWhaUQNShGjG4qpwPcbplGympVT5O5vsGKhZlxQ4Xnntya
         LpUeLBmFE8qMuHHKmwT83oYp1V90AGUd/hyNExncvvcEvQQxX7wgDcm+oYYKR1lqRhWi
         45A7YJUP1n6n1SZrWLvJINCqDBzmBuAog7sNhH4zW+3wMH5mVbEKAxsYpwvnA9FThH58
         qj/sMgwbiYHiGkPJQcfu0fI7jp5/aI3EVcY9ES9tVVyfSzKadKwe64KeQrvuGQB76pmu
         gj+Q==
X-Forwarded-Encrypted: i=1; AL+hErHyoWelWHGwLirwdq8+Ry/iQsh7B2Xqzz6LI8iOIlBuGD5Zn7ASgNQhmpLIDUIk2NzpQ0DVtQejzqk15gta@vger.kernel.org
X-Gm-Message-State: AB4q+uFjJowtu1NbgpAbJ8+ymgOfiSKncX0r3Qak65wrq/ukwxWryfKb
	kUAMr2iW1tTbuqPQ7r2HawuXpN5LCHI7hqsan4CRBwVJGoV25PYlL3IvZOZ+/C1lXg0+Qs/plD0
	9yj3BISaTOPbRtxdBb4ZxFaT/omoWrqV9t10euLZ4mGpFBo3S+ARoNjPQUdA48NmON5YT
X-Gm-Gg: AZFdTZdB6EAUFggCTTwvbR2bo3dJWes/gbactGqPiGwMedGijULTdbAfL8SXYDNNpE3
	q4xUsNvFoyFT3Hjc8y8Y/KQYHfKYKlpixPSzZ0xsdtL1V7LJyF5idScunKAqY8Hl+u0nweDilZx
	/LKHt0NMb3aFOLaPUXDKR/iL8+lpP+xibg8nE6O9ER8MmXeN0twjDjXFQ0/dDCuysmPQ0ePy3C3
	arg2PV7UWqFVbN4irNL5Xy4k7+Dl8ZZgWTFkuE9662vSWowAMzdvAEfvJd2HIjqswopMwfQwo4y
	6K6lUmeXjSRuHg9CcVLu3YNpKcHhKFrEiWZkN1xAf2QVvDbAKTN4h1PCmh1vPEf+/mZjv6wtOPM
	r/vcf4Q54GlkXiWfNxMcGdL5kxHwMQjTQ7wPU9T76EaFpo9hoT9isSgSDkCuNdMWmDsES7GehZt
	nH+K3ikuntKlEc
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341532a91.32.1797320618668;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341517a91.32.1797320618193;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm12939283a91.0.2026.12.14.23.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:43:37 -0800 (PST)
Message-ID: <a0dabf41-db38-4506-9bbd-708828f01aaa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:13:33 +0530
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
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg
 values for cdsp
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20efab cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX8M5XdGyCzFVS
 0a+4cmlvkFRishLYePfv/F+3HBv+/9xTjJxEhWFXjE/uAR3o/P/PlOqpIiWgYUIA5WsudTTp0Oy
 1rS2dyMhsF3D03P5R4LQH5fCEIqPf/eRjR7GG/cpKGSTPQ/z3+M7+SRbAl36t7oXh8KVqd5j74u
 dijgLzh4PwQ1TkVIO9KzOZTQHBSCFcMZsdqT3qgQYp+xjtG2Ox6IUGX8kJyfLuUsbGVQunZLP2J
 KTVbgJW6Vtj57LUugfbBAg1vPeRDKQNwR+djt+kJt4WU9VEOkEm9kFzcS7Z0Gidap+9wiM8RYEl
 S7pcXra4NcLLcYuDM68GMhYaD2RyDKgTuj6iI9AqnPIw5PxOAVq59OC0gIccb1WFLXLkjdt2rIM
 7tU2zpYfoRr7C9UkTKPeDM4WdIp+utRMlkP/dxDukF7GMalbCCYJgFiknBqkev4/v/TOsLl0s45
 A8I0UfesVhG9OO5mD0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX/7yFCC8h+v1J
 hTGwS6QoPLbORVJwtwEjrwmYwAfsaRNfTcGN0OkQzPO2KXHGYgqwx1e9G04WnLGQQvd8Xdc0iJl
 ZOCiduloz3CEX/pGPKbGKutHvL1UlYA=
X-Proofpoint-ORIG-GUID: 0MsLTC4WAEJgcu2FXI-ztPGSyIdoMptD
X-Proofpoint-GUID: 0MsLTC4WAEJgcu2FXI-ztPGSyIdoMptD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
