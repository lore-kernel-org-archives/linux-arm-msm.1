Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816924;
	b=oaDFZJSLz+auE+HZ7bQhSMNr3jGVXiyR9h0COCou6cFDv27iAgPYRkWRb5n/ci86JKv1
	 inlYaGRgtT9v7grCxzfBp0oiY4LuwkaS0rHSi6vUEKQesO4e8b9vdS8p6LgvGKBAzarVy
	 Xrq3K51lpMXHfwAfbKyJF5pJFDmhjzjudW1vNAnLP4gENzZgGKGL/zEmwvZX4F2RPOJ7R
	 MSvIVIX4PRDqjTHHNFrKzbeSoJ/1x9FLI2Io/Z0QM97OP2mky9TWM+xOvaPHoGPSGmAM9
	 bMbNY66ImWRwevsdASiovoobEMZhXLSggFgrmBFeU+q+AT/EYSsB1FwP9X0gTYC4Zlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OJZ3VHfCxJvYnvr7KVi5VQtufvLdGrsjWJreDW+f/uI=;
	b=rBzJibt7XxSbLFQkbfjS9aQQerN5/Ets2E+MEERJmEyC1PrAqrO71iJjXq+Xd3O/ko0J
	 lp0qRIuYuKwWl2bls/La/8avXbuyLdxqOJFWwmaAr5qIeHzYWR16+ii1TYbCzgh8ILGnX
	 TzwWMU0FpbQPa2PkEfcaeI+HSMXhrO29Vlh3CeC1YizSmY2avqXh6rjaf3Fsc87pymo+2
	 nS+WGPiunFIm529BMlCxkwKmRLCmTKT9aB9tk24kG6zqNlpslIGPGn/00kcIFHu7ZuuTY
	 /Iv0pvBBOURAuB9yCgv4p8d4Bpap6MIu5mxdZsElGme3PT4ez8bCkP1KMKEiHjyqy3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KpSEG70e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmKVWInR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E70606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KpSEG70e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmKVWInR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUOZ3665903
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:48:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OJZ3VHfCxJvYnvr7KVi5VQtu
	fvLdGrsjWJreDW+f/uI=; b=KpSEG70emKGcO268BKmhnZXu4sxDZ1IoAo3w4yIU
	Etz/9Y8d5wBUkkKeOfgv949KEEm3p7wka1+nJenhzOok3hidaeq82qo2NN1Jp+YJ
	YxcJXY4WaiGQDqmnqTXs4g87jQAlJtu78oKTp9PwIOKMbkS12QN0HPMNImFMBxw3
	eJJak9Vs3P9bP1/5ATFUuDaqllipnJHroWDHsn93g0iPB2+FTN1+sdV4+qQMzJ5C
	Nbdv6SGItF4eea1Tq4P1hkX5Q0pD7y3FWENzgAE8qIN4QPTJOTy1dg0JNm52eEhA
	d1q/clLBdwvp9T0UVEAzbUQtvEoWtRfczmFu+ECKj/R83w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aab59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:48:42 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so105015241.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816922; x=1797421722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJZ3VHfCxJvYnvr7KVi5VQtufvLdGrsjWJreDW+f/uI=;
        b=NmKVWInRVsNHaiuTItaxDiOhQpd2r55W93lEVlwtKd2AFLEmvSzdo4Wa3oGuFMmzeV
         HGeVXCWBa5Mk+Iu0j+Pxlzq+YvSisulrXZNtIhJFaYxRRbmHBjX++7g1d0yIap3nwcOs
         4BHh/QdqIMEi7ythsI/BIqYHITdaQlVU1gxuUidjN0vIrdt95eknhSn497eSLyf/+7cY
         9671UsBz0JvUUtXvWiuM8jziFD0cKkqrprDs/Lr9bU8/R31h3p4nHCcSGtWy0a+7Qzl3
         gYQTSRvi353FglJISL/RwLCDb+JKoaHcVAo3G39l6F/hAkhZAu1i1vFo8C3myUeqxY5p
         /juw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816922; x=1797421722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJZ3VHfCxJvYnvr7KVi5VQtufvLdGrsjWJreDW+f/uI=;
        b=eBDPb+P/IbL+kJaGM9PxrK8M7SirAqtjdb9JXhin9IYrMby+9xL/7DccjTzVxPQNK3
         wgMmgxi9KV+X4JXP7x3qN4wKAFkKD2XZBJvWhVVtQVrZO8bKJOyKzzgjr4Jyh3If4yO8
         tTXnPwDMOiKCCvNvLuWpPBfYuZZYw7Qbxl5Sb6azktSWD2KjDvSBzNq1ifWmhgIoNe4F
         bdaXYM1w25aPSMA4LmFOcGHVANq5BuAXD64TZPMQd2uYJ60Fm3QVsxrtGqFe0irhfog/
         GxJMOCbnfaDAdr5/Tbdr/opzzeEar9f6c6vDQwTrAeZWjVOERNAA3ORIhWhXy/RD4Gwm
         opjw==
X-Forwarded-Encrypted: i=1; AL+hErGIkIeJdys/Up0k0eDiOIpCgkZoWRZj3/hiFbohQafFpFFiPWqayPkc5k8zGlAMuHqWCC85fB2OxtMCDCeF@vger.kernel.org
X-Gm-Message-State: AB4q+uHuisOPJUcRueYym4twzUkEjExUXaThR/WOcAdMbyceDV48KnXM
	FCd2m9CPlIVXJgDntD50x0hdSh3070ME3JLpF36VqePoDV54WJD7lVJ/JhFXi0rzMYm6ktAYrJo
	gyclzqrlMbIoNY4lU2BZmkQMvPVe0ZGJ0f727YeezMRbi9Hjxn/y75Uj3m/NY2J8VEo8ApAMIlP
	4B
X-Gm-Gg: AZFdTZcF5Q19bbI/qPQr6xa0b8Lrn9Be1z/ucjCAyxT/vbP9+NotqATanJZdR2FIse0
	4lfVTP3ByxMLMgvsOXSMi5ZMrAqPSPGe73SCrmizfmo6YRSJfZODmlV7VPRfj9KEaJjX360kKI3
	IZ/82XhmR+RwHLj9OXl2RiJKKr/9vzcIDbzPsHiUO5/pLPb7jZKarcJWOWu8q1BOX2Br2RmUTBs
	MmSK7SzqwRPw7g5E+cSJBKmOJiu1FIrzaHqUwxl3SBmszMltdKqDAEUAXCWJlctc95wHSuKN00Y
	3k7tXuPv93tuP+vc53gump1T6ArLwKLS2B1fJNAKAreS+NlW7Z8cYsA8tpEcGxD6H8QObF6xKGu
	aw5MP9D+CDRfWhDXI1NhM649zZ1PctPnfQHgWb5Uv+fnoTSI40PiTwtJjGo/z
X-Received: by 2002:a05:6102:5127:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7db48ae04f1mr732075137.5.1796816921391;
        Wed, 09 Dec 2026 03:48:41 -0800 (PST)
X-Received: by 2002:a05:6102:5127:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7db48ae04f1mr732060137.5.1796816920764;
        Wed, 09 Dec 2026 03:48:40 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm5889144f8f.52.2026.12.09.03.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:48:40 -0800 (PST)
Date: Wed, 9 Dec 2026 13:48:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Melody Olvera <quic_molvera@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-sm8750: Ignore PMU gating of PCIe0 master
 AXI clock
Message-ID: <vygxearm3q3eogf5v2tnfhoob2qicdc7r4jf2ry3sa7dqzm4es@hkisunr7u3xr>
References: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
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
In-Reply-To: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19401a cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=EoPi55CYeuIai2Ym0n8A:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: AWXX-4rF4yVmQ1Y4xjmsGdqOVZSXLzKe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX2vFDzVdEasKZ
 AoQKwFehzoq5Hvx371BKXGvamNTxKKoxykz30ek+SBZ9RjLB48uzLH4UE2NwP+veXDmhn2beDIs
 5eK/8Ch4DyiJuPjz8RZkoBe6wzcH9aW3tdmh7Jt6VktXe4A9VNtuA2aF0LoXg4/ABAuISVuXqp3
 Vz8tczEp3bhQbAihkySMykAmLDP5NxPY+DLKHspRcSszXFRytGgTpda/fNwvtw2ko4m0xvul3iC
 dqIJ+plJxkoL6PGTHi0Q97obqPVcsxGLb0pZmD/OPAe5XUwM6cZzp9MfF4KbWdmHOWPLU1UXavm
 FyNGfWa2zdizbvk2WRG/VmD8Wx5faAGhp9340+nFam0idtAuA7VPTC15GP9F4ImVDQ2NkeVYgRD
 oSv9Z46bA7jjIrzi6ciNp1yHfnaZw8BsNkilaNPmVkdbYbC+z3ecGn0Buuwc+/FK5ycDtIt9bAw
 DVePzEOxmWx+MQE8FHw==
X-Proofpoint-GUID: AWXX-4rF4yVmQ1Y4xjmsGdqOVZSXLzKe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX9o8geYtKXGNg
 wZqbUZPbJLFrjHuXnzB6Z4G6rNMkl0y7cr3trH1RsZJXh2U5ruZOq4a2jWiIQNhvaVYsg3LF5mx
 DrrkGk2VhDQyQuA3UsVfuq3XrGtypcE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090043

On 26-12-08 17:03:42, Krishna Chaitanya Chundru wrote:
> The PMU can gate GCC_PCIE_0_MSTR_AXI_CLK on its own when the PCIe0 link
> enters L1ss.
> 
> Reading the link transition counters of the PCIe controller through
> debugfs while the clock is gated crashes the system, as the controller
> registers are accessed without the clock running.
> 
> Set IGNORE_PMU_CLK_DIS in the CBCR so the PMU does not gate the clock.
> This keeps the clock running while the link is in L1ss.
> 
> Fixes: 3267c774f3ff ("clk: qcom: Add support for GCC on SM8750")
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

With the comment from Konrad addressed, this looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
