Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589038;
	b=KoeyBzOFpzNn/BrMuaS3+3ssfultED1S2lvR39kqBiCqDUie4QvGLa34rW9jIGvAiAuh
	 ID5bGtnj4r2XBDsbzE7c67oM70FaMZj6LBR9oyG6XwLZ+0U8FJpeOg0QmFcQ0ulxELQWb
	 w/5AIesoJ6R+UHVFIp0xSJdhnGun6IZzlBJI7XCD7DwGHGeM0EJKuWg2ZyVqOaEjEZiJK
	 F9FFxVX2TMFSkdDTQDtscVCAert3QD9m/nblQfeQORkerJGFdXh5GE3EvLkYbKZSvnuwI
	 QMEd9C23LKk0nx87wjYDqcYlpSUZPEa8GVIzO+zeqCVr+eXVhc077JbM0hMEQtXmckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=;
	b=xyuy9oUUo7oWNqgHKZXcNivePA89OdyFl0x3HobZj3m9nRPRu1QNmObttT6OtrrWqArE
	 906JfQz+bjsNFXvMZKFVImksdBMeFkJKs6UgVP7OGyBfvIQyUgCJsyaQmee0PUwCbx58/
	 FcXQ7g+fG5Xq/ebBUe7pkNU5ryrVrUqbGnH/UB/kecUJjj8taR6R6v30R6QOh1QFLzNw5
	 Ro4gCdLlW2X/R5m8Vl/vi4r9MiYbqIyr2FdQ0bLc7+E1Y3HsyJmiY2Vgwyviwqa562NIC
	 JzMfh6ivngn6aybl7dUcbRnyPkQyp9i3olznfCh7qMAXivHE3PwCTR7YQD++3civgTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lh66G0IM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WY96qFy1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0292606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0292606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lh66G0IM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WY96qFy1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5D51844725
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=; b=lh66G0IMDo6BVxO5
	WinxOIROB80Nk/Rbp5DiM+AtZzReuMjQ3DN8q8v2WPk1w6OPHAkWeJPcSJg02iMC
	HQeBkBg/OyPLO9MwZneD/7E2RewqShi7ETfRfqoMgtLJ02yvUvEVOitpy8nWgyQP
	q60AGsbRAqxE9uL10Exkj7SjtyyO9iBUq54jOViwWAW5rB4hYCsZrmkECmpZ/p0A
	1g9dP/g5D5FAdQk4VVc6D7a2ksAD5bTIlkw1h/kppIjVweHn8oqF4s5tdlt0cWKd
	Eo3Kr55BYHn6g1gvkebpGS4qvj2vJv2KX/Kojmf4DpU6D4pv/gvDyr5gxOfJ7a7Y
	hPmbMw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0yp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:17:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94f7c41163fso19205985a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589036; x=1798193836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=;
        b=WY96qFy1SvVCxAE8IkcUEDmY1ZB5HgQGOnEUC7BXidfbn//ruPL5FJssp9hupYmnnU
         hrqec09tfKvmrZ3n0F2k04GHNC1203KvBmDsbEefXFFKmi2xZzt0+PoPbdYkWaCB+E0j
         csoxpGuTzRmn31NQyeOtSEtt3XhImIInQQc8h4LycZy7OsjLXn4BCoRcqKUDVSZbdGlD
         4UzhFd9yh0Xb5StLvJV/ae5nzha0+HvzJpS3CQnY/FAggItxUqAeYSg9Vp0KrCNRA0Sj
         UssS7eOatN31wiT7zysjmRLLPUXjMa5bG7v80PWh5PkOBVmb8aHW8HoCEc1k7XthS6yy
         0giQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589036; x=1798193836;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=;
        b=QUecdSisApuvV51UVFFXUwwqxGiojHl8JFqbyIw1lV5H5oSx5seVDEoNWwZ8FPOwBZ
         1RYr/RvlDwTrNtRZZa1406dww2l9uXbAnl4p9dOg9nPrJIJBriIxRmfSuuKL2AwbPJRm
         ytAkJzH8NhZuhKG29UzOm8o0adeU3wRd6Hqei2Y7UD0/63zmNN3NBfJN4vqOcFnQZK1r
         ic3Je/HUjgV7Hf+saord8bZAqwC/jkocTjs9GeWyaGv/gQBKmQcxgT0vCCcQVYoq4VD8
         xmiR7hmnJSre7RifJ2pS/JFe99GytJ67slqHJEP/G63rhYTNBXX3EHI2A227h1mrs6LZ
         bOig==
X-Gm-Message-State: AB4q+uG8He7+TOHZGKr6AJij0Ne96h8mCxgN0kVAkyUhFQWe0nT2fIbf
	a47xgm1ygVBZCiCnZ1ZlLODxqQl3KXMuzUOyr6D/+ilwC1uHquxUMct1/Fh2hDgF0RTOgzSk4gr
	K2euEhqGCWA0uDSBIW0xgt3Mbab4k/pJkYbSr5PzdnniYUS1NvKytMT2XdJTzR3hmDEpl
X-Gm-Gg: AZFdTZcc1DCBJuEXkzqY/Uayru+W2FKKLKdbJZv6xxrPaJ9TFtgs7YSQE9ro9SKTRiG
	WZPIfCu1ZNkJri45nHZSi/wwFcqjF81bVC/MYTd6g5ufdhfVjwjYp5RwKLFzPc9pMTJM7P/IrgT
	QtG05Z0in+d1arZQ+9t0KZYgVSX+z8vY+j86x9dff2i8IhZ4BuGyUTIs3giwzyT8o/7zbolnMGH
	NFBrFbtxTFioiRWHObevVyFTmzX2fMbXdwa63+VOaBmclTcHSqKq2AmRO2M66TcWkF8La8RbZ18
	xt2rBMykway44LWC9Z9w0ubQXEhBWvBS4GMs8OQ+6LAJTZ0U2hKIpVFhTfmwTy8jjMTdxEDibvg
	LZRErHWg1GdcNIWjrb2o3SCAQHhzx81QcJUMO5+JQIHKtV/YtK5yXC9iGte1OPHi/QdVJuin8g6
	ONasZEnw==
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr804394585a.6.1797589036078;
        Fri, 18 Dec 2026 02:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr804391385a.6.1797589035495;
        Fri, 18 Dec 2026 02:17:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm3180462a12.10.2026.12.18.02.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:17:14 -0800 (PST)
Message-ID: <cb0e3cb1-b20b-4ab2-ae2a-6a1f1b0e3d95@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:17:12 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8550: fix the L2 cache of CPU2
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        map220v <map220v300@gmail.com>
References: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
 <20261217-sm8550-cache-v1-1-b658b4ce0dfa@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8550-cache-v1-1-b658b4ce0dfa@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: as7r9fDD8N4YVCLjPg9Vi110IKvd6iSU
X-Proofpoint-ORIG-GUID: as7r9fDD8N4YVCLjPg9Vi110IKvd6iSU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4S0cucFm7mIS
 jUrTEgTfUxG3fL/Vcmawc3f8mhaVUaQiXqyrpeLhpaGCLvgrv95vwLVjbrg0aMq9o1rUMcyMKm7
 Eh4VRiT71Bj2tn+QMT3QKH3HFDVkFAjU9gqIoKv/P2Ipk+7RQy+xhjyHf8DBDqo+qA5OIRQFDMB
 +NY0ceqH+OiSz177XzB0nwIwsXq/cBFHBstV4qHiF8+mW4Uu7O3s+U6fHx3E489rJhygwbOtx5M
 KewIHXK9I2UAhqgN2LcZPRqzC8Lx2ftGmZGu5OnpbDh0j+rnRF7b4kr9jhtUM5P7B0K0UesThT2
 L4AqIZm8RyUaiOxXRnqMMrYuI7n2EwUOHkaYHqPYg7z12tk6PLqCJhEog5XKemJyAuY4+WQWjmT
 8WIF0ZkP7rp2quScHb/HELYbwnIAMWxVuk1L1wWjCxkX434PjpJmLg+FaAElxXzT/AzmfQIHEVl
 ThccLgsFCJ2hwXb8M5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX2GDjq+KusyL4
 szlsmNhzPQVmvchIlGX9Sh1w7644Bc8Sgp0yZCVFXugKoeNsG0Od761Kng/a9hB8NkW/KSPGix8
 B4DR87sTQY9YDMzzJkwZTbMqKNQgKDM=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25082c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=bD2bpH4pfLHMrY9ojBcA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> CPU1 and CPU2 share one 256K L2 cache, CPU2 does not have its own.
> Point CPU2 at the L2 cache of CPU1 and drop the extra node.
> 
> Fixes: ffc50b2d3828 ("arm64: dts: qcom: Add base SM8550 dtsi")
> Suggested-by: map220v <map220v300@gmail.com>

We generally don't take anonymous contributions.. I'm not sure
suggested-by falls under the same rules, but I'd expect it to.

The change itself is correct

Konrad
