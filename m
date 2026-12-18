Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588872;
	b=QaOHv9/Gkknohz77yKEKaXrNKvE/xTSz8QhcTRNVK8XoLcbquTFXajTl4zTHHJJQE/A/
	 CjXWyRt2bSy2buN4OS27CUoMbgIQO8zr5h/EekWmggGklhp7o+dkVmUBgIv9y2dDO24fH
	 GTFzdlr2+MPrgeWjWhATL4i4z4nwcQenLJcq/6eTMl6EasAd2E4eqSyy3HPv9y0WCl9X8
	 /k6ASLznd2/IsQJ8Zf5jb2xaDm6u/FIwlVeC4PAYsrz3fZEXtnjaPBKWRb/k0JizNPmaw
	 75A23DZm1AHWxw23PIKAulMb+PSkz7zrOzf2I5WrCb5POfk6dX/H99x1GA2L7P3oerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
	b=y86dPA90jehJjwGCpE1fycoNdCBKlWfkh8gyzq3wJs7s0CMuSltBDsdyqohR03Ad0t2N
	 RBxJpHMiN7l18UwP8xaHD5AzxLaPv6Va7F0bwgp0BIoOU+FL1/yy7406G1rFn95UdcHVO
	 2UwsUV1T+TSFXYoJIDT84lqIevqOBXZlf5p/5MdC3u67QrgS8/D8/eFQFpNlJW3RkWA/p
	 j8uVVVV8T42NYNSnjLfIcw39jDoOSuwhRKbicPK3UiyiB+sxmeUBUSGK4YpcOu3VmBuBs
	 CGeC5CXunjVB3iRa8eGL29L0HgIxDfj1ZvfIhnhFniXVBq/unfgIo+5urG5qk9LUtuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhT2h4Mr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NG/JTX+6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFEC606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFEC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhT2h4Mr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NG/JTX+6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0TV923013
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=; b=LhT2h4MrqmbHyVie
	hQtr/u9IMmQCcLyhKu1fNm45DaU6Ju4r2cimZE+XtywJx5iVnRQ7DPXL770oJhbb
	CeVE/N55zY9T8ethneBvHsxJYUD/lsmAGrFLB8k20ZPwG3xJp/X3tHeCz8wDz2RT
	AUGnM7qihUUIwnXc80zQTQv7pBOeHsStumWMM5W0+tC+cbljYehNW9CQymYSZs8K
	Kg40B0Zp8GMSoqipqZZxTkTAmDwfUeS8QjMwctkGXHeb2UG5rn1s9cYZNBgPd/Lz
	rBN+QZvUKaESv7bpaI2ljiZTTn2mDnqapMUrllGnuvBf3BVlWcvvrW2I203XidTD
	2c8HgQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu3n6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:14:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1813369a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588870; x=1798193670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
        b=NG/JTX+6cE/TsxVwzoSEfJyIb1YwMpA/M4ZKbRBBkELY0zlL9BJMaxGKeYNvcOHlsY
         1wyJm/vxQQKyPgR76hIfUVwS4SN8baaeAOoxVh2obIYI8pX6Dh7CnqW+/vWv0kPqQlWC
         g6J5A9AV8IUwDx4eCF2KD/xRzCZcMYSdlffDFgz4xH20wCH//btJ1mNRHXOwkH6L0tJQ
         qtXY7u2LIvHMEgDEOKQCOmKv9vnOOoyNj/li37RfoTHBLez7xOOsuyLcW+N5R5qeBR7v
         a3aUEQZD2t8PJy6Rx1Fr7WIW9l5H+kqXM5uLiQ7iKsiIv8Hh9dYrPb0P4ApJP9USChjL
         RXUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588870; x=1798193670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
        b=e2HXJ+dPetO0kCwHYEahdf4SwSAx/8tQ/tmwAGje6/scEWCN0mozlcQVxRffBJyvXD
         OfBI454Am8iYKU5bM/76GtzfTii3KM1Gw76lsELrMmxr0cG4BW2h+5l8rj5CSTJxxOka
         dug1R+/nxz9vxJ8uXQYyly6Muk7ATj5HwVNgPD5hTyPgjsPEWz/FlrVUNB+Gbnn1fi4l
         CPeFECZS9AVr5pipzlOyJICf5+5qyOJIKvU+znU4n35a5Pp3q/UOh96eZkSh0RYU7yku
         y/H/ER3At2LCVdXcTRBJZr1Z0bQsRt9bEP3lIHdYeqO3uJI3HPeBJXdMB/VSC5fV6sZ/
         jD9A==
X-Forwarded-Encrypted: i=1; AL+hErFWAHsR0YTkumEtvILev5pS834Ic5FBWDisKs64GXnyyuCtqiWmBBNqJ85YmiHVAWxGJxQsUoSRJFMY6A6m@vger.kernel.org
X-Gm-Message-State: AB4q+uGYYLiaKy4EYcwA4AKU2OH/CNurgIf6ymTIwj7ByxEM4oYyUMD+
	rct5JwEQbBGjYcNJptPHKKUdFb+9w0w2frdLTDZ0O39Mcrtjz7rP0uTZi3JkTIK2/XG+YrxjpqA
	vREPaI3eoiqI5bpOxwkhxS6SjNPkkcLMEDDQK6oTS2V0EliLj+4fe5mXizBxDJKql+QFe
X-Gm-Gg: AZFdTZcx/VamnR+imxeOTjnC0D1QAI1EvxtYPRdBYpR8QFU/yZEgrpnaX4ZHZwyOSAk
	S37z1IFY+hx85sWqN+jl9wGoaatw2SGvfHI2jNfeI8tvFr91XZGl15tBW/dO7QGE1WWKietL8xy
	2s5pywFhQYwH95GwQyVK81RAKHjsg9GinU6QNG2B4OAZRG6dCFiosOEjj6bBeSI8q+KOVO08UtU
	q90KbW37uPWTkIoKFjEnylr/DrcN0yA+v9Yz2W6W1FLw9y9wVHt7WGVsPlrOleW/88sJ6KPcFj/
	Y5Mxj/dpD56b9S30SD6KmolIpOZQEWjJpUtxB1g3XJzxoFslQ1q35YtTUH5owxUfa+93CHwvr/Z
	JICQB6K3UhIpMvAfwOXNS5hYZss1JA6LKIIyKySnzPVPfzet2P8cAisXJTT1L0jzurVHLxF47Vv
	EUjnzB++jFOXE=
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr4102971a91.35.1797588870234;
        Fri, 18 Dec 2026 02:14:30 -0800 (PST)
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr4102955a91.35.1797588869761;
        Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm21504027a91.0.2026.12.18.02.14.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Message-ID: <78a41b0c-6cfa-4384-b2c8-86c77ab0c46f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:44:18 +0530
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
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250786 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=oLb3PQInjMZhCtYDMWEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: xNXoOut5rynEeoYvRscKoaIm1vwdBvXN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9NLrFhUu4fcE
 jxaDqQPEKpNmO+PHKNnq4FkdcPMDTpQwllpOfiqU2oFuCA/sQvtbBGLO4WsftLSLS4vNpo6wfjt
 sYhOPCHA4NWYpVbhb3YT3TV0seJBbD/dfHTGwVvq9UHlm5JCzQ2TDtIIhdQr27S11OBuD7YGBSl
 UGUGxhN1bWllvmdT2fFXGAjqExDAzKxM9VaTqciMKoVWZENWj/PvPbq2c1E5T9FqqDG2nRGuJBD
 SZtRvOM+kFM+fYb0a9UEMV/L4+96LhPaqbl5TFS7idSyfrFHmsotkNP6y/OG6qqYmoO+NeGaCis
 6zpGz8rVfAOI9t6R02aNYe9ZR3yAEWf4qfvmwlK/PfwNDYII7KaEMvx/oQzs4DJVl1TBhKjy/3I
 k8066Qi1KUrYrwq0km7vVMgyRw9+FqiUhJ70UAI5Chx9Or9eRu37A4bVpzKt5qKQBvPLPSVKfce
 GNee7Y8tJj8WEjduvYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXxiKQOc6JKZT9
 /PNlzqD9ABAlOp3Lvc2HRqsEDybMzDcfzv3g7RJ1WO2kRjmBkdo8eN66HDkbZSKs+Il80H/eSUr
 vzxdpjnb5TwssPEl6KnszK5OSuXCAIo=
X-Proofpoint-GUID: xNXoOut5rynEeoYvRscKoaIm1vwdBvXN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040



On 12/16/2026 2:37 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
>> On 26-12-15 19:00:36, Akhil P Oommen wrote:
>>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>>
>>> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
>>> Kaanapali fallback compatible so the node is bound only by the
>>> Hawi-specific driver descriptor.
>>>
>>> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.
> 
I will update the commit message to explain better.

-- 
Thanks,
Taniya Das

