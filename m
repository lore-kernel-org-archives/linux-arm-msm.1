Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032210;
	b=nmYcdZi2J9ncJxWwOXkr2gZjPerlRb1Hm1PV2FK/kBxs6DF/JTSAs6WzTYe9eeMC+sDX
	 4tb1MELmkJY3gKTzpxaH6ldXMEjfQI6AT5JCM/R7xZYL6Ks3mKcznZ32VFqQDPOrgfDaj
	 R0LJBuGISTDehIrpcXTbBjeSm/Jp9lB4aKkoyjVSDbAsE+Tsuv09XF9MIPZ8yDb8iDht6
	 XvUaYr6qAzpzbnO/eHQCr+8P9lQ40ayeZoacIs35Ib6iYheh/VqBbRNP3n5y45GExMacu
	 9XCj4FrVSNuqanK6YFif4vGFEYq35koJ5e+nC1djP8Ry+dYVFSFJTs9rcGp0rl2kpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
	b=rGqjFyRQpAVjX58uiTGSGJWgBGlvdz34oEqwIjz5k8uYele0KBptXOlnHXlpMW6gPr4E
	 LTJQS4UVwT8XHcyA6yj0FOVorcajIYN912hPErclFn3GGU7nhCltVaMTSnwJ6Ts7GKLJx
	 DFqDDZkKPzl+dNqyCSxcuH8zuVTD9qnERB6suphVEclp/zYrWMSK7lBoY0uM0bq46Ck1/
	 Dy0D9bnLouNmrZszGSkVU5jckM6RjGkgCFQnZrCKuxkVhm6M+g5uGAuC9anbMPfvqKLFn
	 V/cz3Z/Qojuq8oS/0QFHB33JsSQAP/Gaq4uPtyKsOuemU/QUsxU0CuQalA/75mMRnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLPlSrnd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738B0606A688
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738B0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLPlSrnd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VP5F1359262
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:50:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=; b=JpxtcJeVFYlvo/Wj
	yGDvHU3fi71A2toXbgkp/obbJTsYDkij6O2CNVMiyf90VkOI4WNNmviQ/bYDwgQJ
	7pJTpLl95sUpv8tjlHjnGaKFVNHeNVs+Z918vsVpQ4RHR89XtntWetRuPEiUPTem
	Uj/HeIrCuGU+8UqoIs+e17erSCSChEFAYlsEMmMoWgUj9nWUwrOPoPWG7NNd00E1
	3/mXpcKvLWlpI8fx8WNXxX0rAFRherV7UWE2loR2pUrZtNk6bD+HzX9a2+UfOfen
	YuHKyA5bxVCC5g7LM3Q0/9BgKpnAeTYLLKqH8HV3NZiBAiNtNoqzFCoFVGSh2nxr
	K98ssw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dkgf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:50:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so14352591cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032208; x=1796637008; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=fLPlSrndsP9TsI2TKUWqEbJktDunMshKoQnn5VXHBAjf2sh5DfMW1D7+K21uV3UAaF
         qHc7112r38j79NIC94ch2cWXBZUIwI1yeXmTwTad/kF8ip2/VWXXPBsjUAk3mGOG/ff4
         G/x7oIDfioIg6CkoJPBi6VvcOwuWHZbqA2CT0y+T3KgxJBqAbPSVGbGdS5FoaBmBN42k
         loUlj7pF0+Dj1jU8ppBHYgzDuUgDF9FUWv/hd+KM4LMwAWxAifoIcfiSMG/8AY9erWxc
         0icRnNg4HKRrJAO9M/MMi+EQykOaJvl4F4yoH2RSPBwqLhMR8vT2dgXwzJyQWlrMWVGg
         sCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032208; x=1796637008;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=UOlt2QmFBGavjCLP0WZSIQnymyIfOJZs1rTgJtWsu+BlPoy2PQ/lyl6TTA7MxrQiF3
         Cb3L8qiLG4uA0LFcoTDUlDIZN4UW3DJnWkWfsCQQDAsxU5aVkqaeYPhoPlQaMzNMHp3i
         N3j2Gk5w7VMjANK90x6CHySbwtzf8iKyZQwDAVeiWlGX4n2FtHK7fl7537DHHcGspBHT
         nl+OxMhHY+Xvpw1Ol5Tl7HwC4QTeMJFUCsL642Msa10gpUkim/aU3vbcPBgoZN2TmHGN
         vHDK3qTZCtFOsZ9kZ6RnMwlmo8ME2fUuxmqZDqn1hPhl6NqzKwGRMi8nOTq3IIXZwyA7
         Cr5w==
X-Forwarded-Encrypted: i=1; AL+hErHXsOAS4daPX5pNcGpEZnEgxQOTSjbKmhS9tA0vP1FW9k+fT3A8KUv58RfDwsBlH8suW/0q7FiazQqDt00H@vger.kernel.org
X-Gm-Message-State: APuU4Z/XEkGdBwHE7kVFcprc7xIe2kMq6cNIXsamoSmIpK8cYQveagc/
	JWKO13uBqU5EZC7r+Honi+9wV5m+oVuRoRojHVtqjJKwpNhUMLTBZzSQKw1aq391FFY5ctf2fax
	lqK2lxV1o7bI7nhUbnGxEsYCOQIDINyh6B1qj5yC7cGN3Xnoq++QD0K3vHbktIshDsAVe
X-Gm-Gg: AZFdTZe5Uy1RD8HjJhEqsPcAT+Z5KeRZO9OqpHKuQ9iG63WpxYcK4LJmsDmNNjc7STr
	PWCZ4dL2CF9iwygiHQlXtApyXYtYL9BG5vxY1O+6J9LuD2BtwaNU7/Gt8GJgc7qlcTMclB3h8kU
	GMBjWfSg4Jk8rpLpjH5HiLOVqjUcyh6I0IToDZGkRapIphA3iZaocVecrcDXdXE01IRt0K1FlIz
	cD/ZbLIo88dLQ2htYdgDe+3g4Ra5F6FBF0/8cjhNSK1Ez5Cfy/lS2MGW8yH0wT3KfpScTpY9lal
	pa7avXI7DRMFXqUMY3YeHQdD/d3mqkBI8gZ+Z7BH1pPqsfzxd5S3mXerFzoxIGMqi10SuehU7PD
	edejk0MGSzO05km8h0SSyI/9clsQ/9zEE2d9IADV7MsL09qJe3oYnAjyBSfme2MLswnn72LQ=
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379566285a.2.1796032207810;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379561485a.2.1796032207306;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:06 -0800 (PST)
Message-ID: <11120c08-6e5c-4c59-8043-64e94e1cf6af@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:04 +0100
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
Subject: Re: [PATCH RESEND v4 11/20] arm64: dts: qcom: sc8280xp: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ltYoI6JII1vm-Vi6CNSxH3hK1BFeKz2f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX4Oskw+8fv3Nj
 HagZx9WsQc05VoRHm2IjG7MiDpRtqk2oEbIRe2xjxKRp636ejs0NK60A2JZ0qdErlv3WlZmR4f1
 b5h9xW1xHmAC9Us4A++SBw7Ziu3wcyo=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d46d0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=w7WIiO11R-0H0eekvWMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX5PN15NcH6sss
 ziR/b4fuMTHnppCs+7W+X/agNoewjCID80s9BpIfoTifv8fvlnVPDkpSjOyD6eqHluQqlBEuoTU
 0E5PxFk7S55wTyb2a1nqeYEWEjZcLjUpnlsPMTe2z5gYI1zK0ZENM10eGcMfQ9i49tzjF9Xn18Z
 0+ogzlLRkhNxD/L9MWmYQW3t+trUKZgAR6zuosBhn95eW7L8lec4SFT3rhFZsLKbuFiAoJz3GDb
 C4JutcnQxon9INa2Wmaf+KVKTv1jo6f+dIBpfEHiqgde7Hyf8wtMPkKODXo4xCD7zsUtwol4Tum
 6M5yoHFxaSQzqtRbtCqXD3pEyJgrKeIli1FoZVL4LG6xoo/9teoj3mU7fT7chhMXkFyJaFA7X2m
 RI4XnDzDmVXCm6iaIPeGybYKvprhZRhw5Qor1EpzrXjLQ8evUvpwoU/zC3buVAsmJoUK9QUE1HJ
 2nM3DU1gkoWxBLlzYmw==
X-Proofpoint-GUID: ltYoI6JII1vm-Vi6CNSxH3hK1BFeKz2f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
