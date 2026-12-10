Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916646;
	b=fshmyY2Hpp8GQx++uMdnr1L7ExBn90E10MeLZviTJINFwupqdzitMDdUDuVZAvJ0ioJf
	 il44YWXrxKoHnjpGhHm2n8Da2rftBbU2ZoOzgRz3wsxBw0Sou4IRtOpsAGlREeW200Yeb
	 Bp75+DQSletK5196CK1uITPZGwaVXCIwt6s3XK3JJFGZD2/XfyDTuZHEUR7AvviPn0D9n
	 nejJXRlqLLp5Q8Gfw15owATxWzah4rv8+uML9wozX9Qk+w3jYPGT6nxr8G0hUaN2IVZZP
	 Y5aQ8EA41iFUPNuwsmj0VXWMQBnFE1ln3/EJ9OZtvcYOylbh7P55PQ9L5lfqbeX0Lxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
	b=mW+WggAYmD+G+02vk9uiLgxAScaOBLAgnlFW5IARNkWGvIdD/dH6QoWtowjgvw7D+VSl
	 WkDibL89yMTBWh2jJjpbajfhivagEE5Wy2gif/BegsVdpZkuKUafL+sHcT58+1i5K9czU
	 +m8KSehA02b5fvmLHajjC9t6CiN6Bf2xTmgVxQMFhP69SZRIsYyYmWC6YlKR5XQmLfEiV
	 q4EZvvBV6rASJkCA1j5DwEuvEp+XPnLbcy6MEANd18DU0Fl02+ADA66Lmei8lxg3KHYAK
	 Ln0kHK8OfZ9Waf9h8e7CALcEopU9POT4az0i2f/jtDR7AjFYGmcSh1gXD7TRpqZoRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYt1VWsP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100FA606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYt1VWsP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADCGMq3177826
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=; b=PLoEVw2HgCs/CAfo
	6j8YYqVzItutNFzCBPpxbTt4CjZRcw7GGptm7jIcYOr7tRz1dlZQZtlnAKUkzFNP
	rp5Qt5j5YpwZ+I1lTNPLhiky0hHS6SQs8knrHw2KFFSolXayhdhnlTPWHFWT6fny
	llxYpWRZHVqKEnAhl/12JGRA/FEtALb87X+KFRBeqiIWWeE1Hqxb4Yqn4lpS9fwT
	EdHgo0L6YMf8Lujpox96hLL7GiMoMDUNaT9M0p47i1einaSHae8m1dHomrVQAQlD
	EtBIaYkkM6fnY08/jfU2kVhliWI5D8L9/aCOP+K+BrK3ugu2diFqZUk4Y4HntnAj
	NCsyPA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8huux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so442137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916644; x=1797521444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=FYt1VWsPedWlXPT2u1adftqxUbGZpga0wDJmVccMMDbmcdRUh0v9l8qVbry05nKtp+
         UFB9F0WRE+WRswJrJJSHKr/auA59E5aOMjSPHNnaXLgwKD0gASmx977oSBDKGDGHmxfh
         0sHm2EKLt7zAPI70BJGWSxxTbDLmn2Nf6oY+tRHhH6HUm/Qt++XYBZMpZ6cYEstldeol
         uGirRyU69azuviRgnIuLlPatG+MQGj3zJ7QkzaC8Auh2YcWF73QqpthPTB/klFTQ9NA5
         xE8JvDvgZKwF2fIpkB8KRFIg5z0hwup6P8JxnrISZpMpZzPS5w5nS/iX+jA+hoLiSfWO
         vk/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916644; x=1797521444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=BJ2gNKFRr3hE3Z36PtPHWN2W89meAWexJHlFVR3HyVJYRMzESwGEkmT/0S1t1HHiqN
         jFH3kSlbGxiCphfLz56gLm9qsPG7EobX+DyfQF7+e4o0yVsBcCXaVvbCCxEbCeQ//e/l
         ewIfEhdgleJXDU2CwbR8qIe4wbgXqD6jtLXb2ppJmbwXnTwHjMS/xeyscGRm22V53Qah
         sg1YsfToiMS6/hi+VB95SCEQtoAPR/slGdjt8fwiSKHmIZzNDEqF4zd/ZVG9M/qtlhzA
         zD7FKWQcx5tJr2F6JdWsSZAWi31h3nsQdVBqjKXxvnaACqd+sPRiSqdtXNZ5nC/urGz2
         +Qkg==
X-Gm-Message-State: AB4q+uFL8dRoIGMQKahjqBzRS9K5LaADtlK2kPL6zKJNE320WTjaemdo
	5QRbQ8OISzs+1VR9hstgKMm7sMPCOI+vM42cmEhHC9IfhkYSn7SDwLn+iPekXAeG4Viac93L14k
	I3H3iccsLGZmRU4Gdz6HEgV6Xq07i8fmJfJqUJdQ9PKAGuIfPftcqmfhPvfF6OhEwe5+H9kKW8C
	Or
X-Gm-Gg: AZFdTZdglABHIFnfTjTGV8kBd0hnxfOZkcXNEYyR8eqSAjQubdHnOpdI3QiM0f6YafU
	Df6GEOK/rHO42FQlJzbuBzsAkMb8HGOPBX1O6yBGBN1Rkg8JYGTrXLrNeG4JJMZDkO9/LRD62hS
	FRnCCicpXDAwiCx1XZv1PqM178S79vSZ90aRbMPtXSNyu8n95Vx3jKeDX3IZaEznGHi7zA+AnY/
	b6Jx/LXL2rvWW1vJgcmaqGNkfmc/ZEsr/DidkxND/cALDcAs/lxFp8++/mff2agUJtdcVKS/NOE
	JLmyO6T3QFh0F8DU2IjProufkIY+nOTFknJD8iyp4drzpUzLjO+r4qWBq7/YJWZKwi6L+gHcEle
	Pc2bjbMTYosn2RX90YTKyUVvULA0oI1EE6bF9n09aIIReQ9r/d7W4EpQRT2HN2oIcPIfftIY=
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402660137.1.1796916644364;
        Thu, 10 Dec 2026 07:30:44 -0800 (PST)
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402616137.1.1796916643795;
        Thu, 10 Dec 2026 07:30:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm1864392a12.24.2026.12.10.07.30.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:30:42 -0800 (PST)
Message-ID: <69847c2d-4e6d-4006-ae60-bfab0db00ea8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:30:39 +0100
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
Subject: Re: [PATCH v3 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ac5a5 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=LiVT62xij_yGLQ39Dc4A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: Z2zp2Pb3zm2_MQ_oWZaL--JIj7xukTyG
X-Proofpoint-ORIG-GUID: Z2zp2Pb3zm2_MQ_oWZaL--JIj7xukTyG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3tbBpPuMhMtb
 YmYQN9qtHHU/xVrY8/QHN5w4egrvlYAfXfRobE3y7GUaFiC8JxNwbnKrZAgfKIvIttngbUxB2On
 wEIOwMR1dWLJVg3aGk2BzEwp7wrRWPc6GMDzie9ZrjMKRRJbF5kmVOuNwiKBWYQ2xrXuBpY7+Ty
 o2uB/H3L1fGuCfchgIbYuVsO3U6QAsOeSYbhWjbsFbjwRwPVsSarnQXYlJF7D10A+RHQZC7NAyb
 7QMy3MQv2kkc6rhQrySDcX2xhtLV2jmDmBOPhI4yFAa+QcFpUPyq8Th8xhdsHRswiB4xOAjfwz+
 YX/2nVMZJF5TMsOmH1+fvrFhgjXqNygo5HcM23OnzJJ7HGUTxHkPfkuXKKp5W+ajQHoBbe18I3e
 L9oaMtC9tuWiWl/H3SoPknm+LuPju67Vdfm37peYzLeDDe/c9GkVsxZouAvXgiyi1IJHCUO//C/
 V1gqoY1DfwzfW2haIPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX1JhUKwC8Rcgq
 KlchuNUW9mH5v5x2vj6rQ0ooqFo74fB4NwFT3ZBHcnsvzqlYhxjqZr+hcX1hMn7lHuCTW4E2rKy
 Z/0iylbvKmgInCXVP0MJ0g5Ime1OJew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +					compute-cb@1 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <1>;
> +						iommus = <&apps_smmu 0x1401 0x20>;

It resolves to the same thing, but please make the values | 0x20
(so e.g. 0x1421) and keep the 0x20 mask, so it matches the docs
exactly

And please move the node to make it sorted by unit address

Konrad
