Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032301;
	b=jpFheFPx/x+Of47L5ypGNPHVLF9GmhuZmCvYwbEHni8L/6BTDrTR0tgxRLERopa4nExg
	 d17mOylHkmTGL0ygmXX0sfQVCU7LRpg21f5FtjSJpLaWMt3Xav1vM6hw1LigGYrTUwf3a
	 lqXXFJPTpyTzq4KIuH8r0kRB71PgmkbQ42SUZU4ioR66DtxyV8lFjAtb4sn9TpqbTqUTy
	 JClZq9X4sguGZB5smHpoqJXFiKszgLe9H5CU+QJ5Oaj9MzaEYi0uoJxlfANd4d+KSe2bS
	 slNkRs1CMScDBu0CNzuf2NchweC9iKzpf6tVtXzaOhdEKl7FA3N4ojA41Bf+vfRQeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
	b=BN8FDxk7VfokV1CwG9kOH/hlPi1fY67xlDEavbERmtTkf/d/peWzClor4KwKLCKonh/g
	 YeIFA3IlYCONdXIHk102u/TTJ/iqg33OaVvSkB0BE5evwaCPuZkWTFmnH4yAXxBjgPHmq
	 +R0nCvJC058TScL38eJ9my4a+LsePSOtep52Qw07DgRvE7JCvXaDTlFAJSBtmctnERuC5
	 +F3G5kMjj1SVpuY7iCpF3WqdRQm+XPRAalxJXrrEa/uehhwyLtOU2l6/ne+Lk3eGhq+hP
	 9BD0ZMCL1EIxjJcU8Ldf9Ef97dKQWGms+rvkFkqcuob2lbeOJi1tvWGOHFDkZ68rR7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7DQLVv2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365B9606A69C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365B9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7DQLVv2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V7UQ1866246
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=; b=LwkAD5tDIhkpvi4h
	wvfxEefBUihk8ci/75IE4XwDJIi38ZHp+60Qb0Lbk1g/TdBEFNSBrpmIF51b/tva
	V6nIWB4nnBWRVcjFNIw/0rsOwCcGvxNlyrhlsL+hzrOu/au2oXJTTXnexjCGC+dT
	o7vfMOZ42D3TK7unnDKuIYFf2bT0a74ysPhDc3182t0YqK7E8tvPiKIjBdd0ktnk
	JAOoW5L3VwddkEci+BCqoGLpu0mvee7KoWC2Z5hMtSVpiYj5sR0K4vXFRyhOXzkJ
	dmlVr+dRU2hAdhsGgs/9KtbQu9tsyTJWW4EYgxAJBruwfRWE258HA37u8S9RriYl
	Y2sZOA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqpj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so23952861cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032300; x=1796637100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=A7DQLVv24eXce9Z+gYSbgFMfvfI/7InSpsILcLAxufMqOx2bGVtOIGFnMwCien0SdR
         gnZ6xB/Vh6k9QucOmDNOP6/os4ULDL5/fGDaZKoIkiY+U9jW1u3+VaJ8V3HSdRG2U9tA
         ol2oO5etDyCUr3Ik9bH8x50uml4EoqhGbFBQczZy4HjrSB1E6CXjFnkG4Ko5mBQFy9Yg
         53n/kzAHHURuz2BK07/ASB/x+K/Ft1Hwr1/dLnXD/vW9fteTCaPQu2XzssmJHy4veRqD
         0VTn4lyain5o/TPdTKP0qQNgwiV8S14aTwWvrpQlS9+CaA4SyWtHssDDdlo9Y7p0nMiq
         U+0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032300; x=1796637100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=F1NGJjWf5fS3iHyCkB8iuhkWnJXNinU/YasM/LuBTDSA63kpPv5YrLa5/1vr9xhyXT
         jm0q+I8gcCvRkSA0Vc3/2q6U/NSpcsc4QwU4A/JUntk/mnt1iwrtaewP7zddEK1oWOsL
         bN07jMENRghvC7DKSmdCbgBW4Vf/b3AaHBWq6us/5VVu9X5RBoO9ubOtEM0FHUnM2gHw
         X5Okr32u/EyESn6gfMo0R9TUaw6XiLC9FxdgMXEznm8cs6f3RXCAZjgjWsn8uLQpbEe4
         3G35+wTUYQsF7nXrpLTJL01xKW2sr/+haqluO0TrRO9yEa/XW3OO+tXEdgzKp4ojXFWk
         rIGw==
X-Forwarded-Encrypted: i=1; AL+hErFRaMV8oQDXNjYyoLebRFDk7mEDe6ccS585DZv5Ep0141939vBPYHjsIT0Dlx5NtZdPvmDW+DlPG4+YuA+k@vger.kernel.org
X-Gm-Message-State: APuU4Z+H82sYeud3+Xv4L58GYi+nYCwuK9K90DhZZDRqm6azPbt2u58e
	W78UcFP5W5GDv4BtX5RlNBx7pUfuY2OvOCbeH636nwuul3k+ArTBN7cy+sm46ccxu1ekKIVTALA
	gpJgmi/ervjFzK6HVGGXlonIgqxEurft/q7lOdCpUoQEhgSmJWNIJos4VzFkkSZL3BkTl
X-Gm-Gg: AZFdTZfunikUZ70zdg+6NNLGmsqMcSx61/8aP4twz4pfCbrdFDPTzN9jWHDjA/49gLd
	blyzgudOJgkpf7UXVvfstnIL+iRAiILvM7Ffcz13bKBO4s/XyzbnG4DjXHNejehXyyghSPsCzQx
	bMnhjOTZLZCjNzNEg0AHh/JNOtO5YzBFSTFbbcZi0FIDnePP2O4G80xAR4wXK+lcyn7Z5n8DuZ8
	db8aKYuG001ZwHiRNZDsOsU6OJyZH9ux0m2CY+GnDWAz0fOCb7SbisMx2ys+YA8jUeqnk4qC+xB
	RUlvYVq6/By7byQcuX3W5fahZ7vMEm3Bnbmr0tJxsvzIXuWNJu82mWT/1r75xH6Nxms9NH1qmBh
	KLYXGzaPcS/fmKOCe9Bn6suo4vaxyF2uR+y0lkaYCnI+FUC4zM2uOt2mkfDUi2WFCeCYO/eM=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874621cf.5.1796032299519;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874101cf.5.1796032299005;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:38 -0800 (PST)
Message-ID: <e0db4580-d196-4eab-a454-93ca1ec71dfa@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:35 +0100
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
Subject: Re: [PATCH RESEND v4 18/20] arm64: dts: qcom: milos: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 7AHw4xcB1JCbZMTpl2_GMH1Hh8F3KD1j
X-Proofpoint-GUID: 7AHw4xcB1JCbZMTpl2_GMH1Hh8F3KD1j
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d472c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=baR97Tkt6JAtNK7mSfgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX4gggIaeEA3Pz
 yowM7mA3qglQjSj69mRMRrojY1G6Ur1mzyxSCyq0+BNatkmxJRNjJiOb2nUKMkExeLu5AgY7H20
 5XibBe16UD3XhC/Mi0oN6ZuFghl0dN8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX0XQyeWvMfKwa
 Vm6YS9Wwl7j2yFmKzSfYR5Qjad6bSxLswybLLgZ/tCHqESlp88m15GTOlghpSXVucgl/+s4y2Yz
 fE4kl1ZK93QCxP4WKIb7UMDNMsUb6RyR8nNm/3+IvwoWwAWaLejjcAOabOpWNrKpVGpcV7bYa8q
 fy1a7ZXvBsIGsnQlemx6edTr0+eAu3O5eAsoPu+SKgYGMRySc6ADdKkTbYDd4viFUn3RMO/bp2J
 pNNci0cpSDgk40b/kc4AuZk4/CXPtFEDpc82S6Cs233cweqG0vBAxcbz69Wjaqu9Bay93/8CaUF
 ib0Vp975sLCf28dIYGjgD4/46cidhfXoOCEDcDFc4Nzjemp3PkLtGxpBm/7ijSFK2OVUX/ARUaf
 d9CrRCEcRNJxuZhH1/vfF67H9C7uxrfycZEVnCAtdSYQ3fcyMhugLDH/6G2/TxP6hwuZEg4Ri8g
 rba2/KOsae8JCmW4nIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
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
