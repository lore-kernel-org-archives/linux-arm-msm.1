Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040926;
	b=OyJ1jJOto9uhjwWyMAetm/ddP5LPj5kBgzjZaFm7Lg/H5zlOiOLhKVfCfvAsOp3un9O6
	 zkPz44SOv9QhN0unaZpqUquAIhPxhkwIHHfvH1855RuGImWGHv4gucPGDJJiMmkT5xrmr
	 bckmezIP+PfvqVOWhWkA3bd/1ZjIZfZKBye4gt/SEt3gy0aeoBIWrvVld60WnDxVb3C0R
	 v8FtVC8ceblq8U/QjDOw3DTt1zuYABhbOUKiztXWLMSYNQhey05fv5OjRz1mX9g37Gcbj
	 4cFfS3cT3tMH5xohZg8+kTMta3n5x1NATN3m1cErErEs1ZK8ww7lAdXbhhTmG6M8BwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
	b=FrPIQ5dRE0D8/GDNS50dCH2kjmc4tcDcuNKs3tW5ELeyKMVDmcp8LaDlaTZO/fsq6pvF
	 9YzhVywc3Gj4l2kPvFR+WIAf2haq0do6dgviGnt9gEAMt65g6kKuLaJ/xG0bRC95OqAbV
	 ZP0tCHoIeE5GmNBAiCPdc7UahmBJMdoPC4Hru8U1V2A5ttRNQiZFDUtJHJSAW8WMDcFhs
	 lgJvDYKCCHhjivUiaJVfsVpWX64FpgKDDcT0you4eBOPXDCM2C0SYvqiYloM4i1AwlUmk
	 sUY0D89DTAieexbz8hX4vdCUG/iCtcgrZ8ltDmKjm7ORg2ImHV9c78JHUV2vby0MIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcB9oJ05;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7rT3NK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D181606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D181606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcB9oJ05;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7rT3NK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrjh1969781
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=; b=pcB9oJ05HPOKjSsz
	VQBNzJOrqgw6lQmjnDx9mLXbcmz1UHXFtiwaLNhTA18EKVFN8XYDv7iF9PDLZ+/e
	t3xzEGxt+VnxqrVxANPAFE/HzPFhxa8De14MO/5ApbI/xVquXWQM0oZ15yReo+/v
	l4vgmT89NMohhb00kCe29q37nW1m/D64j43TBPKh4Ppl6Tl2NQp18AgAr0fFo828
	pMxiLxXWbzMNaiQ2H+CugskWUyjF+P+qf1/spdyfnEgxSqCRq2+yhBFy8VKZO6hH
	sPfxXNBK55HhA3B/+39PN1dU+7QiryppTZC2uKSHyD8pRxExMm6B4qwlmJjYwyD9
	9ZUiHw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793geuj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:15:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc6fc65ebso11135861cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040924; x=1796645724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
        b=VA7rT3NKL4qC4uVQSrNtqVWSDq+o4aoF21wNJyn+XMSuigMeru4udinc/Ysh5cMAo1
         wptG3hj2vLELYxwppQiEunB4ST2rNs2U/oTZ/7XUIqMzqbIpnY4jz+AHLfTLm1h37xO1
         ko+5tZ/yOO802gyM0HALNV5rbkPgR2fvGc5CwrNu/QZwg19KRabaAi8KJBofVyOJmQ38
         nhR3oLE7slNtscm5+rRAME9sgW7ksdWwwkzcxLGuvopB/R/XK7KcKUoSKmG4r0OmevZX
         oyHt5Wm7EfR/D8ZXTHcu9FEFC8mchxPlJKMOyDHaq4iVZQMVvudD9DP6NDxv9kj7zP2I
         kZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040924; x=1796645724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
        b=ErZPBiL4OGnEOm3IskL/sHNWgJ96FGMu08sbz+AgCaU0XQ4hP5obiiQtCEA6IYJR7C
         yrSmSLKp/SGwlYLkoDG4CsHVXbiXnF8R0rvUBXR5SeZeRrVxJjBTZW9jSkgG111UR4l2
         8K2aaRqEyBTbnm2tDRvcYmkO8ywFbuFSjjuzlMdpJ961xn98XrrB6IbkMsuXORBCxmIH
         zRVtxfYSSdn1AZB86fvrr6PUDU9L4ljvvvyHaIcjYgyGlRSs4kNtYah6XAPZ1Cvhof0B
         n2IJHuQ2nzKvquRVB3JJNJx3uSYJ0Y973nb3PBFsduCZK2l8o83wXbkjHQgYnkaPrOWM
         RFIQ==
X-Forwarded-Encrypted: i=1; AL+hErEqoIhBqC6x8zZqWBjWfWi8TqURvaHDUJoffHXMN4AYHqXYQfD3Hfsb63cVcI4GjlB52lR3bnB6lTeyuTmP@vger.kernel.org
X-Gm-Message-State: APuU4Z/AYqIjIkjnZiqud5hZ55VCHFwSl/N4b5DIsIxd9wJ8Ds51zPPw
	OUDL+nz8uuQS7KfBkGN8Xxb2gfdL0z6bZsgnygtpofDhVyrNCia8FYFQzlu5H1P2d4MGK+WX4z1
	5IDvNCr5NhqlnibKKMUMdeOzraoRpVDOLc7SG/SC1r5/2qDdeY1ZDSASyYwL5+VVMLUQC
X-Gm-Gg: AZFdTZc5BPE90M61iDeWsJuYfm47PT1aESkdZpaseZ/gAr/RbVMZdIyZfe1drgudkR1
	q5j/LOlC6sZbXF/ZVMIw8cNhoAseJoHRXpLC4dLgiyTuabkvJfh/tdhg2mZv+e6Wsft9Qazh2v1
	uIFFHTVIDGBpxEZRW3hT0Nf8ORJx7/KPIVohrT74ZJIlrxYZICmDyaLqz7gbPaGBhXAvFj0vGpY
	oEtLbo9CSVj5KD8ljmBIa0o5AX7BsZPlJv8TxKEFpHNo4nqJFJmjGme3aAKOHReOIlUYnZKM/YT
	C4PaPiE4KRf2G4y48gi86nClX/4n7WXNbgygxW1SbmgRA7hXivbDI7EY/pG0d7Dl3dUyEwaUyrh
	nKK4E3GHIJ/yq2DYrOaiabYS/YIclx+iXqMnfe4geCNbfD+kLnVdE26LjVRLRzUnH3PRpqe0=
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6077702185a.4.1796040924293;
        Mon, 30 Nov 2026 04:15:24 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6077690885a.4.1796040923555;
        Mon, 30 Nov 2026 04:15:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm13667106a12.3.2026.11.30.04.15.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:15:22 -0800 (PST)
Message-ID: <d57f4f9f-4d49-460f-ac71-075616cfbd95@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:15:20 +0100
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
Subject: Re: [PATCH v4 1/1] arm64: dts: qcom: lemans: Add Vicharak Axon Pro
To: Ajit Singh <blfizzyy@gmail.com>, andersson@kernel.org
Cc: konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126094818.77473-1-blfizzyy@gmail.com>
 <20261126094818.77473-2-blfizzyy@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126094818.77473-2-blfizzyy@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX8dgYSvePhBBi
 +mmg1na10ivEqhAu9pj3MIWaqjjMwALKGcgDvPy2COW/j8WWAFHZkrSll0owPGzB+3VoTAlTT3V
 uxBMzK+eR/3/5lMQnUe4UYDrMuWJW0Y=
X-Proofpoint-ORIG-GUID: gMx8bMOeUY21LtYWLiTm19VslhWOGO5G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX3YDom0qx7y4c
 wxjo34s/+WxuhB42H3Z+IpniXlHUgGMehApzctwtZmlxuS1htMJgbGsiy5DLjNozGwxiobgGP3E
 JPsOlOq7F8GFRu9aa9MVRLdnfJe7SI54oHowIQwNEwh9l+3bRji6g/h3II+IvccFzAiVHXJI4jt
 1n7xM1PyFm4eh/KO/2DEBskzCUBOi+nlJKO8Wb3DCN4Dzs3wsXiCEPPzjzKhx9fpLmG3sJeq3u9
 yJ9CkFBfiQVJYh4J/wCYjH9monDhKY+5K/f1LXwooeeWa5efx4v0XZ8cwJmaCkaLhbm6Mr5RO42
 LXDLECT4UEzmI69DXET8jQ5GLEmhHrDpSHCY/8tSipDYBrt+qid49Q1xNl921YvanDf6tkCUWc1
 QEZx6F8XrJFs5NyT24+XuUjIT+5kI+hg5K8aTX+6zuaO6Dh8Ba464USb/1dZCcqsVCU4rz6awuR
 GpL+YuR3Nu48JxJRrGQ==
X-Proofpoint-GUID: gMx8bMOeUY21LtYWLiTm19VslhWOGO5G
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d68dd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cKkmK4qEGt6ZTDJnE6IA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/26/26 10:48 AM, Ajit Singh wrote:
> Add initial device tree support for the Vicharak Axon Pro SBC based on
> the Qualcomm QCS9075 SoC.
> 
> Enable the debug UART, UFS, USB 2.0 host, PCIe1 (NVMe), GPIO LEDs, GPU
> and DSPs.
> 
> Signed-off-by: Ajit Singh <blfizzyy@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
