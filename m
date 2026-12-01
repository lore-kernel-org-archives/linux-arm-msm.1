Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131297;
	b=4Q3o5ly0P1JAik80iVu092KPk/dh9DLd4wkQaHLQwinHLCgT5ctOXKZSv1WkGHwEEi1F
	 Z1WkVSacvnwgEHqKhJDVgcOPIVO8v4/XacRVJCiD5Fv86PkuyMcXFFfric5agOyjH4a41
	 pBOszFDPcsUqatk9yFAaNYGt4NpMdGrr+j+2jsQ1QghxKGY7ObX9AM1emX+XE/rNTnVEx
	 OwyjEuyqTfCJAGk6QJmlMuv2DhSZOG6bfhGroOSj6bA52wWkxy9gGl1VoFLL5ocfsa2bv
	 NR+63sTg6kyJGrmA97ZU7PFpEg2hPaYvbRHJyYNNF81VqVG1dKg2GnG3eu54WPC/7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
	b=1Os/Tvdd1pjUnOtu7Du+hRq2vrzWsKPgfOhRlN185A2w829SKZfzxgFkNbORv7F4Q4Km
	 sq20GBA0rNIG50BCPzlBURRPJ+iuDTE0hAIs/wKUAxQ7ot4xq+zVfsX3zfUjiCe+e1csD
	 xyZbs6poen0ZQbgMXDH9UOTjUXnTravpvV0e0+ELchA2Zhi1x7Hv9Xb5J+4LieAYkYTs+
	 1+Pv24oBLcWXpB3pNdM3byUIAMehb74Fcdg4z9nRWG6qGLR2frFFiFy7PoX5qgihaNTsV
	 V7wuY5Gki+xEw6vFArybdp31E3y5yZEzEK91MZsQRQCygau2vMjE2/lwbBJeCnyOk4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YxKr/csq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F83606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F83606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YxKr/csq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1Plc799871
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:21:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=; b=YxKr/csq1ZpmjMRg
	8DZ18sGCb91+jKzGNftqOGaE/gwhI8sL23ESS23FrXshocBQlQPfzm9vHyZqKwtJ
	d8TIIOqe+uJaRnQRhb1cR+/5ezMMMbONMMbDXGuxYLUv+OWTJz/fG6xBIbJd443b
	rcB/JwAZmv3OhiECt6DQncL40yVn7new5EklTO+fmRZZbDA5Y+qhmGo53gY9ZiyC
	0XkAj9oI7KeFjbRxVILhzRM10P6PaCWSQJYTLhyvN/CfLELOKQbNO/A/YIrcwlV3
	1A/5PiZW+DNVdESVKXiAegq7sF8stLoJEYbOjkiVKF4KjQRbHyPVJVzkuByHsT4M
	rKBlHA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth200q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:21:36 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso617790e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131295; x=1796736095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=Ud5OqP+JqvPvNa93X0gDb4qnW9TvuDiEc4grZGhls9Gxycfci6H1qdPgIpBP7HDQSv
         BOPHhUnI/nqMtZP2a5Rg+58PkeEk1V0WQgvBcnSWg+T4PNjj9hfy2BAwsA0xiPiJ8yzi
         AOaujaS+hczO/DQDnepZWVCH6BfREUSxiL+r+ULzWU8Rz6onVUbQqlVreNDBx/q9Rrb2
         m6B8QlgBQvK8tN4BcFBjogUxdpV/nOwskzC/VYaKgn3I3HH3lclybDXdtMicRgvwmXdX
         v1mtPqKFAdhWfugeIGDn1C4P6R46Gj1aawihltJ35gFXOVOhzGTZJi0TMj8zTXdnRzsW
         Dndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131295; x=1796736095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=ia1U458ncjpJZIK8mO3XnjQaWsYYsa3h1G5EMpEoP6CvmDaNmc45qaVQMu6+2OehDL
         yLsgbx86ly+JvzrECmt0oSnQG3fn80MLmwBs0dT81pMagCYkWdytJLyDeFUfPZHe8+Dx
         lxCQAde/biXqcPn4IUOTE4ufIgfwrY7Szhs15o2BeMrBkriFCKiZwnPYUBfWgWOBPsGD
         nqln5VdfQzKM5aF3szuZMKIE8MoEEmVm9vT0YBd/7dHFs1aFez1sZRrxfmcFKFTVoTz6
         8GJLwXz7jqR3sd1YQeEQ6Bvx0PZU2tgw3+3jJRGmayZU2FBvC2bGBJxljb7/mk8LQrig
         pWwQ==
X-Gm-Message-State: APuU4Z/rARYstmQ5yhQMgdtugCbH+iIqpdnvbW4UW1uEGF4b762MVRZM
	r3hZfdjj+di/J2dHC9lKXC3MYG8aFfxWOeYVszou93gfpHdJWvkstZWNHBSqW0evJ/+0pZj7F6x
	tvS6Sh7B9RLeOpLwBflZ2GpZ8+KHSKHfWYZGcFiUCASj1/nq09xw16Pnfc9ZpebtihtHm
X-Gm-Gg: AZFdTZcPqHyNTmsy35/uQdF0MU94h3TqT6zS0K3LU5vWv7YJsJcVFwCbA7/PC9J4rUt
	g7JZ7a/J8kCl8kDI8O6VjaB0hwNRrfr6d/HZ3EDX8SodeyA6hAHsmupuU+QofcPB8l6TYaFPn7m
	jk2MxG3l7UDTXIE3PcBRjDSbC84Ht8/g/v8CeLx3kjUJH4iDS/pMmqbiBv02PVv3oOge2RQDqjN
	2mxRcEcoxRM3IWX1kAj6IdWAGZr7AVK09efjoFafdLNARJwz8PgXNjE3QOTM3mLA+Wj7JSxkSrE
	IUxIhrdFlZL+vvPueU7q5G7WaefnpCz8+IdiiECAKPsVM68Ff776dh217MEbPSMQCrotHp3xL92
	j3CE4BCzVqlK5122yb+6+AgZIWQ9v9/L4/zvgsvevPZWS8pUpBMIFEk7GeqWLaI2gn2U1Bw==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32975025e0c.1.1796131295255;
        Tue, 01 Dec 2026 05:21:35 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32974963e0c.1.1796131294772;
        Tue, 01 Dec 2026 05:21:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm9409918e87.73.2026.12.01.05.21.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:33 -0800 (PST)
Message-ID: <d6ce195a-b384-418e-b1ac-df6f5d96ab26@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:30 +0100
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
Subject: Re: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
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
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pE8EZDVvqrwT_NvVVLorQ_3ZuAyegC7d
X-Proofpoint-GUID: pE8EZDVvqrwT_NvVVLorQ_3ZuAyegC7d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXzUjeIZvrIzlq
 iW80QkhKikKZX/lyxApG55VDtnl+5wUEDxtP0EC5OsD5iSntBDjFA56Aky7/u1OItb9A4fHfRUR
 k10DDGwQ9K4aLfzYJl2qBbDeG9VI754=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX6d4G2U4W2czn
 AJyd3GeJQnQr0zn0Yr6HXY+riCSCqYKJGvl7PvuL8+jMJ/n2QtNaZ+99Pb6aqx27MBs4yZhk5It
 7hgzPZd84u7OSe5T3iXVl5eTs0V9epIZ+gBmkt2n6zoc/kORuYaPIyggpNFf58uTYAAT0BkCndu
 zs+MA+neGGtHHAsJh1qmeuZk9ivdklI/iKNGevGc8qMqb6sUpC+QjP+da2klGWjG9z0I1+X5viV
 qAf3iCIozV4sB0LdAc5OHkgolmlzC+qvxOleMip6WiReSp9bkT3mXVZmq1L3uhShrCLjeaTZC15
 6reLg7WopRcp2B4l+JL+1SxZ9aBByGcjkyue1q0kudKI9zPXeTEqmoGXdYJGAJPc1DbRRd1v9J1
 0BpoG76iMue4pNVTwG5otAElVLZ0AISYNPLdG5P9DVsLIAxCK1U3LrM5GHzWkByezPNXqPdN3i0
 uSBewH/aPtL1v0jbuCw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec9e0 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-0unf_D2tE5ZuV_aO3wA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
> cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
> LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
> as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent
> drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
> fw_devlink.
> 
> Address this by introducing an SoC descriptor structure (struct
> lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
> associated with of_device_id match data. This encapsulates both the
> algorithm enable flags and the CPU-to-node mappings per compatible
> string.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
