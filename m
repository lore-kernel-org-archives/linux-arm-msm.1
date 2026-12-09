Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797438;
	b=RFY23myhyHDKJHsHj6dljQ8rOEI9LTFSsfZZ+hGjn5at17Hera3j2YMA1Q0RXq7e/94N
	 44wPtQHep+jME7dTXtV8J9KvUKVKdPUbv4l+aGLFTtEKXTnTUpBZi/uWJ6G7dpJDRZBrm
	 kocTfpEn9QYo8/jtxN72hcJxi4zTCN+dcY5PybCYddVBRdomEt5f5skMYiZFKgyQ3GKnR
	 QSEeec9FcZcs6ViVFIyoXZ3ZYqLlDiQm9Ufrz6+sBW1qB0N8S43gxydTSCAbxUNFfNRwV
	 6Wc+SJz8brmnnOwKbrCLQO35Qxse/sAdEXrv/aj3f1jt2FuXC0w31nvbIDteD8zYHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
	b=Dn5KhIAb0ZCxxgHYNA6T2jXq9HGFc8QaDAi62qW+cY5TNMaYt/TWcbPe2xRCbFnN4wzC
	 4VAc5E7L6tV0PEdTV4s1F/UL2+u6sQgd6icGotSwcnPbK4Kb6bNgPkldj5ivZB/FhiOez
	 LyaBnjkY1+yyfQTPJZAjVyc1JmRHpMndArjTy4EdzXm/Yv85vmRltxtL7Fz56IRY4wevz
	 3eoH9ateQ9nJL0ZaNcYMtOTxLxjMJ0YFpkeQysw3PlIJFK1oX5VWutjQvVZidmsyTwOj9
	 YXUdIbwDu81keP2YmMDSi36EVHO7f50VErfimpsDwL7DgQG+EAOSyYt/jnGzsE5euQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K/sce8gj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaJLOuz1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94968606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 06:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94968606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/sce8gj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaJLOuz1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94LjcF025313
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 06:23:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0lZdKtQFMbpz2+NnKJ/VQgO3
	Ww7kJosIjdeM9NacrTk=; b=K/sce8gjDI815vTRLTmfFKMlNqYw7chZSdEw8rUf
	az2x/gT6OiG7CwmxJ1uV7gQpkvrNz1t4B3eVK1wkqluF9Y4q/K6THQxVjK16AOQO
	uHxbgydvtTWgRWnpj6lwEsNdthgnKATfD3qWF96OGvSXhPr3m/SmuZonYSQjJ/vP
	9M4ML3PrsKUt9hI0YNHBvbWlqw7GieA8v/4dLeptSv7FvOtnTnH5linfUBR+ioFZ
	JXztJJKavk6njxiAv2FAedn/AHI6Nd5GuKFhU8i0em5LpyTNHQiemSKC0PhcE1bE
	pSYbQxgok6HnXkHQBuhvWNKe5hefy/4gWp3r+l2Tqc4Miw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerera0ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:23:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so354568a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796797436; x=1797402236; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
        b=NaJLOuz17sTYJYjaayz9XaCh/5lSktyWTf0AV+paJ7G1bGUqNt+cdmq0gq6RusEjaU
         1/TEXRZoGqQdFtDXBmmIfNwGF5zw1cXVBlThiFTqaOmh9gNQ72GS9hoFYYslFr+yUNwf
         o/vbHHyxsodjx9mXuqCPTZJrtguatBQbWSjidpEmaRzns//ADLbY27nQr2weQZASXvTP
         ESASDrq1v5feAJTvuXljTuYqRMhwwFXafcNTPpxduOLdvXij25FPQlzWUV9G05GYeuFT
         9Te33easipnxzdKwflTLDV7cPgpTN7PbL8dnVtmnT9uLsLBw7KTli8sQ16tpJvaMh3yv
         9v2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797436; x=1797402236;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
        b=MJTyRePf1bxBahAf8Ci94rjzv+aDcignYSzOcglm5aVdnC5jbbrqDVaYaJlmv866Fq
         8A1Jbtzs9CCnq+1s8J8ixpAMGEu+wmTgohGuhvkcaAT+aCahPXKgJm6nReAm2dK3Tr7f
         5a6HAQyKLHPaCpSfZ8acnuRACgD72yef8JZ/A2cIVqtJaz0CDH7sE8QS5g8aHXArfpnk
         IQN5e41mWiUHG41MsCOlveTAdx4+E6x36hAj+pvkOiNSxugEwUh7mCq3soJ7yZAEYctz
         XFuNkmD4vGYqdvOH2A03sZpLztnk3LMCus1o3bYT9RR5Ij2IyFIl1+aLITFhsPnZ249r
         l6Iw==
X-Forwarded-Encrypted: i=1; AL+hErGp6VV6yOJ/dsRWbUiCwmQYi090YCb9djcbr8s5an1x1/koUcHqzqUcnqPEO8s/IdT74vwHVqtQFZKdYUTB@vger.kernel.org
X-Gm-Message-State: AB4q+uEM487lb0I7AiuLfFxpaY+PnOmzx2djYfagdtgBw+0MiXin1t8H
	LC9JW3l4PI4KVhfQmM5CI5Mw4hpyRuagvGPwXoMX1SSkGLIYewhO4qZfX7iX6A6giI2FrkWGqTx
	MjpB/xQeKk/InPUY0rloe3fNS++w9rqqReKAdy6Je2/DA3PbD1yNxf2PUUefqKr89/nVN
X-Gm-Gg: AZFdTZfTPiG4sa7919KXvJb6uUY21R8sRBh7ptoclAyCzKxnrBcYUkdbLw01m6V7Pbz
	vRPEcAMs96Fc/B8yhQlbIcUBqM6ae4TOo3KFBGpPQWxvgJWpbC7Tliy3TDiNIVT8Fj1dMqqD/LT
	tonbDTDoW7RWEl4qD6+MDp0I46myRbGqzzLQWTt7anriv8sKLuiSINKXrvGOnfHGbrH5M4w1YnM
	wwA6LtYHx5cPoIcRP/Zk8YSyse0HTV4RAvTRkxiNYrFRrUFaFNokGbLgX4oBnCqycid+b5vciD+
	OYb5WTRoS/lXXEw9ZCI8776bIWj8nREGDZmRBIVW27AHzBtcfPgtw+CzbRvkoQdrxl0ftJzMcwi
	NTrE+uMXJEfB47GjAxrhn40RgoBApL9RvJcKnO9YWZH9PfU0JjbmTS77OE/Xlu3xSaL6K68E9G8
	CkjWLtEee5YHp8ng==
X-Received: by 2002:a17:90b:520e:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b86f855ce8mr2115446a91.63.1796797436074;
        Tue, 08 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a17:90b:520e:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b86f855ce8mr2115430a91.63.1796797435598;
        Tue, 08 Dec 2026 22:23:55 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0db16sm591086a91.5.2026.12.08.22.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:23:55 -0800 (PST)
Date: Wed, 9 Dec 2026 14:23:49 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v3 0/5] arm64: dts: qcom: Add audio support for
 Nord platform
Message-ID: <axjz9SBBLP5K-dM1@QCOM-aGQu4IUr3Y>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <179642032024.1328189.5485563339807586111.b4-ty@b4>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179642032024.1328189.5485563339807586111.b4-ty@b4>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX/11Zv4Rs3kyC
 T+W9upfVzJ/rvmzSiRyZGuufgCnCPPiJFFQoVM6RIBqztYZ/W/QeB4ht4KfdW8GWbIw3m7xmG02
 uVEF4HwVzlfcrScAFPu8ZWK75pOcRWdmGEKYeDkKMidjpxlM2z20RwsIl5cslOjt56sAZWNZik5
 2clbeW5Uh4QvRgLHLjaIrJB+kvVUffXg8n92qzheLnPZXABoSLdzsJ7Qlrz92CTPBy7Rt6ML6d+
 Opt0Cay5v1WLTE2xr0xVGBpVJe7G7Zd8w70ZOBZP5NPNlYHTr9jTq4uintSz1oCfg+IC4GLHawj
 aXg2CNvpf8ufrzzlaM4tjs1reAe0SQmn9ekh6wnSoKvoFT2GlHqjG7OVNAczVChX+S4biGpfNn8
 s+3gM+zs0HhyR7QjC/l8rOVKQTN0TjLHpE9DJUfl+AgyY+xS/Tk5a0xlbD4f/2bzn7Osbjz/zR8
 Bm0CtQ31/LmuBiihfbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX1IwGeP2Cn20t
 IKuCIi9wzP9Es+U69QON0o3IqJL8rxettGHqLlZIIPwz8YiKd0ZlTMY/BNZfa6AyX5cUK8wyqtM
 rCVtgeXkl4R7sHHf8L4JNzYH8scRrrk=
X-Proofpoint-ORIG-GUID: 8iXkPz5FOaMnANA8_pOpAVerH0qcr2_5
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b18f3fc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_W1voHBk4ivFROduugwA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 8iXkPz5FOaMnANA8_pOpAVerH0qcr2_5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090022

On Fri, Dec 04, 2026 at 03:39:53PM -0600, Bjorn Andersson wrote:
> 
> On Wed, 11 Nov 2026 15:31:16 +0800, Shawn Guo wrote:
> > This series enables audio playback and capture on the Nord RRD and
> > Nord Ride (nord-ride-embedded) boards.
> > 
> > Changes in v3:
> > - Rebase on next-20261110
> > - Drop RFC tag as dependencies are cleared
> > - pd-mapper: Add adsp2 root PD (instance 124)
> > - pd-mapper: Add missing NULL terminator to nord_domains[]
> > - pd-mapper: Explain ADSP root PD and shared CDSP root PD in commit
> >   message (Konrad, Bjorn)
> > - gpr: s/nord/Nord/ in commit message (Abel)
> > - ride-embedded: Add missing space in vcc-supply (Konrad)
> > - Link to v2: https://lore.kernel.org/all/20261021073633.2163128-1-shengchao.guo@oss.qualcomm.com/
> > 
> > [...]
> 
> Applied, thanks!
> 
> [2/5] arm64: dts: qcom: nord: Add gpr node
>       commit: b8a7c8c8d80b4ced0b5bfb908125f8dd4f3cc749
> [3/5] arm64: dts: qcom: nord-embedded: Raise i2c18 pad drive strength
>       commit: 16769b10934b091529c15c8157f30c79e88f0017
> [4/5] arm64: dts: qcom: nord-ride-embedded: Add sound support
>       commit: df7d97ce02430e3bafe2b6a2bf5c214de22e5859
> [5/5] arm64: dts: qcom: nord-rrd: Add sound support
>       (no commit info)

Hi Bjorn,

It seems that patch 5/5 didn't get applied. Could you have a check?

Shawn
