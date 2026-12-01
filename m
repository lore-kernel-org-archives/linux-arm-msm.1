Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120160;
	b=hkTYGG1KuYbVDUnaGVThH6jQqAZjy45cSbYVvxGgGIFxuC2zjJSm9O4/7L1QlAkCCK9I
	 E9SFQcyeN31S8xyUKiJ8XLNl1Joj0AVFcw0V8X8O4ay4wNB+RG6olmKOUFgOFIxBDt4Oq
	 dSiHpo9Yck+/sL6wJZQLEetKSkxNJGwD/32zkXEQv06gsXxehp9zZtHlmwh/+yptklq0w
	 BltE5l9BzI/Coh8SUqh+Q0N6xqIGUBxG5dDUAPPjdQ7kxAC08TIkAMOSq78DFI5rng6Q+
	 XRigRz65psUJeuk6W7R40MdEtArW0s+ILJsBIuANxfUF6koPnVByp78D+Q+uS/5SDQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
	b=mtvV4lBn0WgtSH+noYvJV9LL0F4qD/gc+aO78ZkVtyJu7pkFlKT7+KF1QrVfgfeDtY/y
	 ck9OKsql8ihCEt1bnRjt3jx8eupnxmp9JUQ3RWUngh5pyf42OjbaZB1s1mhHNsAp+mfaZ
	 NVHZQCSkkNjl9DE3hZC4E0ZkSwWriVfuwS98UxLRka4nIrR5mSuLYKkWZXq3SEtuNujbv
	 AXe7UPyScrTZJobftJWiL/GwVFBS0sWUUA2Fzafh5PEpt5ejJ2dE5ffiPLjfKBYRWcfdC
	 PAeohkPmM1sgxfmho9tE+Ex6webY6Pg1gFIx/GxkDEYu7/GJlgHhbrsd13ZJk5USC3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNRNSqz9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C79606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C79606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNRNSqz9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B183AoK1239094
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=; b=F3RAvRIKMNaPAroL
	0PdbOJXYL6cadE2mlfKPDvKmYwmtgDUph9DMOlwB9/0SNCYD4pVTEicrlb/7L/gq
	xpBSJTOSHcALMs4hf6Px4pzsng+M3Jbv3RMPcZ5GLHh58gHFMDSh6VaSaDueFKcY
	+qOeLQ3KHG3bORZnj2DRW+bA5w/NIU8DX8/T18ndLs+tEa1d6ZnFSrLv4yJYAdD4
	7bG/TuhybpG7a7tkBT6tRMFBF73Dyle/hnuTEWGLOVtoys4j9ASxhA7DfnwZGr2a
	+jMh7aU9GVWhMrzC5k4/ML1FNlt0Y9feqJ802DLoioGL0iVV6mbjf33tYyXvmV8h
	wYFPYg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb61sh8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:15:59 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso569181e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120158; x=1796724958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=PNRNSqz9pB1VAorz/q84uNfxFLJvIdwNA+lt9sH5YCQ7gz5ARpS8bJOVFEvo6qpTBF
         no4l/j635WYSMDG5Hq9Y/D2yba5OqYYdZxvornN5rlBFM8DC1rZbolAv4op1yZ6uDl1S
         uuduoQI18S36xL1pwwO9BCjZZuNxkn7dgBx9gtLfwoquyhAfeuIqvJolpYOOn1smDAjH
         /zTG1tG5zjO7HzjIg3Nd1S9/8LATWLLIUMnfph0rja+K6+4DqwNU3B9Akvs6prAFf9p8
         9Yr8+OA6d6fbgmIpO5iI2kBWtm/a/QGC14oJQgwlyULBmXoggKaoZWH9IceakNijz6Kv
         NQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120158; x=1796724958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=LYRFP6Jba/UeYR8Jm1A2ghKNGzvaYK809SunuGnKgFu5piXEuXNPR/N/rqXCUtL8n5
         bTZYQBToJBcmdmwwVBwmtqH5Z/31291OCXHBmoV+z7YY5PeecuW02XiLJaCxDbEcZMPt
         fh9LGlOU/uIhDecPTKApS+bZQtk1ALguSfYKNupn/0MGboPf8VDcjdJUnwzUQVqK/ucP
         qPLUzlbk02777MvItzhQqIczRbbjy3GXhlQm+1SJd+L7U6v6Y6WD8+Xq3lSh8FTY9hHd
         kYjhE5y7IFGdJszaqqUNjVxM2VL2+v7b/OPj70F+BHHS/Cgv5nNB3+FWk2huQawW/ylb
         s5Rg==
X-Gm-Message-State: APuU4Z8PQM/JoZbefYftazCb5usEPnchCUkxdkgEGzFyBx4nhwoqxALA
	VilAdd71rtxeGM3KMVB6Hrli9ZtloDer2AmYeYRskZ301xp7tTqZKjCjSWn+jVXGJw4HUX+E1Y5
	WE28ja1LobYziz0o/haqxSX6Q6AJjNe2z8Tuylq9feQzGgjCP6YrSPokQL4QUnLjYRp6Q
X-Gm-Gg: AZFdTZffDFDzoemf5e1DGa4psMmqWl7FhZtaQfaQRiyeDoFEdvzbx/NftGTkEMaQrzA
	zAPJU4gaf27PcC/r3MrD2LnzYamU9m5jx2qVeYZoCrEhWgg5tKE+z1yjfSFT2AjFMIXHbn71nLu
	BabAZpKD5CIJspKkrsbPP4SUcqM7wmfP2OkeipPHt282w54sYSpvYjYJQeE2tkkWqoeD3JA+sFR
	3OT6aCQqmiGszZ5xjHa1tuk2nRhE4cIkyjaUITZgwi7b3vuMwEQqy3ZWRqlfsGS+DovlOcVAKQS
	DHPApwShakJLYkSpNV/4gYoKkICS2QST69gT/WjaQjAhI+x2YXWiw6TqybAmlE2GyRQp/2gxmjo
	9os/Ck+Ald3soly+wrEce87lU10fh6Z0twXuYAGe95Tnm++e7U5qoyvLy2eCjkt6MMTG0QQ==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496149e0c.1.1796120158224;
        Tue, 01 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496130e0c.1.1796120157710;
        Tue, 01 Dec 2026 02:15:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1b93a8efsm8307759a12.7.2026.12.01.02.15.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:15:56 -0800 (PST)
Message-ID: <e6a3b908-3387-4fe2-bfc6-f762ef8a9ca0@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:15:53 +0100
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
Subject: Re: [PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261116-sm7250-v15-0-6acbb232fef8@gmail.com>
 <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX84rBcSBUAAJh
 5Mkd+S0ARK2c/2XuNFI6m3EMQPMa5GwGjtb+/+aPl8SuvU+PYgu3Lkwi7qtgiQLJhjT8kU852uE
 PdfTM3LLkKMGpq0BMkFZXtg4rQ7ZBO0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXyCqvnmWSud2U
 f+LNazKZ0D74jz5iC7Po/pZPVHKrguUlWX3mdB8Mg2w0h+n+9+Xe2YKDNapwAqVc4XjFVvBvJFk
 gx6nXAWAewwhua1Zmsd8Vb6li2lgofLEpFyuY2rovOE79i7R5cc5c8slPWNHORt/pa5DezVlmfq
 VSSMiZoNmDI0qvLW7lrS60x3VJmmmkgNc4O6COjZD55rctn+sJIXWp89+t8+oNA364DzuvOyonX
 g80cjLQrtrVkkRB5ibH1hgDRjfR9kX0faE4umL9vJeXXG09HkqzHB3caNz7jFIejvofmespWco9
 VAMm7oZxUwMAKs/9YMIuShezbpyYoiGbSVcdrWd0/Pe3vQtdNNQigkdBz3rO+kr4b8k2izVVfei
 xDHA+Zaczjf69h0WiwxplCuAPBGZa1HUNDosY21+FQrGW3msVydzuiiQcu/wdRFEpm6ogocWi2K
 bZsvvTOLhny5b+k8gCg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e9e5f cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=IHLTdnNS0O4C5h_P0CcA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: CJGVnjwImH64O4vTA69EmVs1FpGFnqoK
X-Proofpoint-GUID: CJGVnjwImH64O4vTA69EmVs1FpGFnqoK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/16/26 6:33 AM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh
> hardware cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4
> maps to LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such as
> the 6+2 topology on SM7250 where the big cluster starts at logical CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent drivers
> like qcom-cpufreq-hw to fail or indefinitely defer probing via fw_devlink.
> 
> Address this by introducing a SoC descriptor structure (struct qcom_lmh_soc_data)
> and an explicit mapping table (struct qcom_lmh_node_map) associated with of_device_id
> match data. This encapsulates both the algorithm enable flags and the CPU-to-node
> mappings per compatible string.

Please re-wrap the commit messages at 72 chars.

The struct names you mentioned in there don't match the diff.

[...]

> +struct lmh_soc_data {
> +	uintptr_t flags;

This should be an unsigned int, since we need to carry a bitmask
and no longer need to make sure that it's compatible with the
match table's .data (which is a voidptr)


> +	const struct lmh_soc_map *map;
> +	size_t num_nodes;
> +};
> +
> +static const struct lmh_soc_map sdm845_map[] = {
> +	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
> +	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
> +};

Let's do "cluster_cpu04_map" or something like this

Konrad
