Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514713;
	b=F3+d/4mDMO0QQY6dJf5/6RZRjgy1ZEp3t7u4op2Zlmrhf+vfjcDxMeY0/deYE7PDOFgD
	 Izvfr2el/BMoTaCQgpNpPe67sU/84uP2k8c4g/3YHBoccdeAUFfBNN0gf8ZXtsWPDBTTT
	 yErcqRtghLh3Aw3HqUYV+jvTdmd0co7IqpP+Of7Xdj3iPuaRh6Y3wCuzNyBCiI23phJZ6
	 Btkxf8TYxjvYFKDv1KpWeAuwqVLKTpTek5nIKs2P5ce7QdUdbu2REmAREyAlRs6B7cdW3
	 CeIxgqZ9sdMs1EMZqyif2fP+z2jbsEDw0hXXXsp5vUWHLsxvzhKgncbHLUCKHfZ6H5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
	b=SytphNJUxc2ty7iNZHOx4pPK4d28yiwI2o8A2LPIBQ37hYF/5lG+mDL4OBq/SVgajp16
	 ok0+07v4FGXDnJ98m0jykXDwKNyc+UHFBT/X5moeoIkaVPLbcowc2+/DEIxKftiEecC9a
	 CMTPGN+4PmTgxjdWXFGbXuLNIdqyAirHo5Ba+SSMkYqC0RKyK23NEtgD/AOA7C0OWNZvZ
	 zDCqd6Xi+N9mp2SEeuzw1fFfXuAohWkKSsnDu/CafeR6Jd6v8LZP7zNBU6+hlELtRWlop
	 I2+9CrQmKbW/vSdlAKnu+x0/VrAl7wfyDDhgmPsbnt67Jp6oltRQ9TKTq1g2/EiW1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914A1606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQp4u3463858
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=; b=QKsd+yZYhIN6rpKS
	iov5tG4xEGwEXZX/3STlsOsr1kYXJKX2MGphHQNdQHa86vmzixf/H3lyCEOnIgip
	mNmkWKLxbigaDWC6a87jUx1AqMUB7tPSQSE1Z5IXN84rOzMnxuENgsUk/gIPto3b
	2hac2yzBzNTQ2P4bn4oiipSGU0o0C/By1ksr1R7CykGs0mFbtavEoWfTX0RSiu09
	11uK3OFkznjgIAn20I4UyCU18Y68ToV4kBSa+vXUnWzeC4vFgGMoirO8OQdCH0CT
	tRk/iBKAsEomDuBBq7u/7zPskICla8RL5k5I16WciIGq+bxKRngkazBFua47nxty
	LTsJRA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgja5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db02f5350aso18692137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514711; x=1798119511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=cStEMUdlU078fNozKH6wOUG12NlugoXR1NEd3/0sl+SPp+BTHE0VppoVPM7WqWDIkR
         xxhYUvjksTCqIj9VayDyDyGXuxs5pkK0ZRj1bPpIyd/sXDqEcWLc28AaZr60aiVxgAim
         2MmWb1oxudXaSH83lp6AaiCBckEtIt9qjcF4zEsWYQbZ0DKrnHN0uA6H0HPkniu0/1OB
         4sHVq6eBJRpK8QqEgPKZ85SQGgOfKY1t+pzeAPNzA3Kcjmy/UDh7nKO/69PNQiIWQOaK
         QVzHZFz90yKpi0yY56CvAWum6sIeopf6Rja7P4gaMPcW6bgd5aKusi/IvWlgK6GabxmN
         OXxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514711; x=1798119511;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=JnFM89bK1mjlETot4lXhNofW7gNi7zgvh8UOQ5LJvvTMKzXQo02Rmdb3vGGswp1cwd
         WzGuB5WFNg2tr4InKteXKMIiGNxCc1D6MxQvWD+X1Vt/1oUpgjKHPxJFkyTna6lVFH+g
         syczAPsWt3LLey3XPLlNk7TmPbGxjuSxTJ7QBNrT7ZCDSCPsv817vlvBgfBdzmSH8IEU
         /W+xWJMfC3MhZCqMSPCdNTwYv36tSKShhPiO87wBo9y7JRaqDghK7BRItLXMx68Tob72
         pDYXf5Erb7BBGrVFVRVl2iYvYHscxY7Uyl6basL71LG/g9uDIPr7KcsJVCdbPqy76LIx
         Ipcg==
X-Gm-Message-State: AB4q+uFEJMc7IKDZy98yVo90lxNfyDywd6803yJ3f6DahUCHPeCFzGEQ
	2sB8hhUBfOqX61EyE7MzK1onZBmm5I3Lwkd1Cd9lqlpFoq4EPeF2JHS1urORavih1Krgv0/eJbi
	D9Lcs7C7S8yD9QZzsmfWe/LssqpDuJBECb6dUmoLuut8tYb/xHRoHiv6zWUq1G1xUpJzh
X-Gm-Gg: AZFdTZfA/+Uin3He+fGGtgx6qA40QPBN/CxQFnWDDWhyQV1PCTGOqxBND+1pXsN5FDH
	K0a37Bt4o7N9Mffgbl0q/mRDb6FF1Ce0t18gMRQb+9VZ8gKPQczQH47BkGyQ6EtO84qPgGfTeCi
	tk4q1ju4LELoP0VZcqIZj3q/Go33vC0lmidHxNgFjWcyZL1Py/XGjEJmdauqWL9enQe5GgZ+H38
	YFdBX72Jc/EFoGAZ4fJqdtd8okF6z9lmDdxyLDUPWQ+qnKn5EGGfYgeLQL+/KXXEjPVwzK6+BVN
	iOlapF/FFGip5aFzyaS4uoCrn/qnRYvYpBCIcB+EkPltjw8WJvIpcbC8SJNCInU/FEw6qIDPTD9
	v1H9Vjkl6pXtNMIeohvEqjy7pb/Vc4FbhWhpoe3ZhEGqFF8p3QK96470nNYeGDiazDGE3dW79zg
	gPm3blPw==
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457190137.2.1797514710722;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457168137.2.1797514710272;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2843995a12.9.2026.12.17.05.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:38:29 -0800 (PST)
Message-ID: <12ee505e-b913-4c00-a37b-c2de85a14885@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:38:26 +0100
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
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OgqYlW_FQUDc6mRSPjVM8JVBTuG8DRJa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3GsCN23mFV7q
 X9IwY7ejHsPszA1GaU0d7Q+u4jq/s+uL0pO5yWrlAaU3kmPEzK1Pmy5KE2uOUaoLp36Bst+y8l/
 nZsqATxAhnT0j0+zVyYxX4NzeHQwkh5vUvAq2gjWNNgeatp5FLEgRHnxaH3nSP7v+8XkFCtvtB9
 Pg2otdsvqCo4idHt/Q3lr0WWLgQ6YGgXRUYh0kpx9n7+CDOySxWtzLbo/0AG8tWwAQsPIaNqLPz
 jIMF1e7mSzpU+MWBcqNC8L1PKhl6DfoqeJn5DaYhhzXx26++miLC01I4u0qBiA26yZPqS9rKxdv
 INiaRwoiX6oy02TRcTq9mkTJJNiPeYmzns1TzL51PN9n2i07vLAWR/xhTIOUln5CMflQaTatBwJ
 Y0LHkIw92y7Fv5OjHijcJZYq1r4QgnqwvAgtrlhhX0A9Mx2NS7NOCEnm04jyGDSyxLWJIe4TIS0
 Z2ipRM/A3ACqSZ8yiOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX9k4tnP37xBov
 baQfy4Xf0gBXdx+9G1oeq1nT8V9FNBoUSl7IZqeC1F3wplY2ebMRr9Hb6Xga598w5UQmq3xptKd
 RRt9o4A/Ncvr0WPHBj/EDR0B8YWbRmw=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23e5d7 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: OgqYlW_FQUDc6mRSPjVM8JVBTuG8DRJa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
