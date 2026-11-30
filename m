Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026841;
	b=D0pjUIdW0hgpjY74g+10ys5vqr/HNGU9UExSXjN9aQ/WU2Cos1avEEAXFrf6PRNDFbZ1
	 6FG9tZK7bWpbTh87A2Gd2o9ccK8sCda8bgep4r7/m/Kotuh2RUEEPlln9lyVXISJK7G/u
	 JpXGDp2XfuK16UZqfveW/+BhyZELHR92y5DqhE3m5RcduWBff+7TnCDwmSWERBxu3/YG8
	 LPohJSx8L+qJyQMR5F4hU0Z65Kp2ScqAYqRNdNqRUKluE5j9Ld8qYwAy4KGVbd89EZU0e
	 OTLb8Q98q7cQYpKZ2vLUsi+pFj5lsY314qo3puBgu+/7AcaagOX8VtyT5VOjtg2J8CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
	b=Ygeb30vZNc6+6c1fIa56NzaBVU4OxKUomuUgBMaKRxep1Hn4JDUV+LB1Z+7aBTeBdj9j
	 9S+632qPJsVJfWTXgSaS6LJDPOp3+3D2Cf45Ld9i1soOaO6rA0qVHoeQJNu0xQrCgW6q7
	 Tq/kxmpgUqb8KW03I80BJoonT9bHYFWaP62iA91B3bphwxxYZRLTIjzb++2cH2T+dUMOh
	 VRFmkqEUAAwBn//muy3Y7MWqmUwFwBjqfVCC7DcADngSCZTENzkhbSOPqkRidAYbv4Wuu
	 a6hhlPQeQDJ+3qnOKFV4yB1Avbau01P0n0pSmgJ7mTZXJcnQ8wnpH5kMsJh8zH5n1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlHtOWQO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJ6Zc9e5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5401606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5401606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlHtOWQO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJ6Zc9e5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GIr33991725
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=; b=IlHtOWQOMxKnF2dS
	GMZSlxiY+VVyCmL09X36Fu9GZz+kNxymIGgb0ljz1rvATYxpeoJ9wBI0a4dKFtcn
	2kwkXVnGUT5sCPrPi/K9AweHXQl6GjoDOrXm2anNnHZJjDHYtdjI190Rw+pMEHx7
	WcyUIl5sdFI3PKX3aMI9pbP6f78/n0QRq+HeElxAyUsQrpJfHXhJCnpBJL9Q9blC
	2g5riQkRwVAa8RachExKZZMB3dtNQ46y38NW4YJJonhlk33um4pSyOG/eT/YPlxJ
	YCiLVjDseGLElrwsqPRu8q/D+sRTEK/X5aPJFFER6bSG4kpHC/FtZlFm2G1ZKdjP
	pnVQDQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s2vy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:20:39 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92108bbec59so11973856d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026839; x=1796631639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
        b=gJ6Zc9e58PCMy8Jpr8M1AZZrRWrj5xnLDDeZHoREH8m/oJIXwUh8GhMQvW3GvoBDAV
         UkHuQ1BQlbmJe9XF7p3VO72XERzBK5+Z5QYhp0FjMZp0gcy9DtzwG5A4xnN/aRJh0xcR
         ZpLwibdEMqwYkH9d4LlfO6SMSRSBKmT+jb9TedN/huk0HdPwcSwvWtZThmBjAVCsLScx
         0gt2s/OeAnATSzxxecCkTgdCpWTQtyhR8zLRH1TpDWrIk3DDmQPWTQdqzSiPetdeZrTc
         0HmVw7W0Z6pTOms+K57S97SA+eseG1JqosSie3OJuahj80Ee/7J7G2WiUPAOf8v63puy
         3plQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026839; x=1796631639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
        b=gjkd64g+hnQaR7PSSaFhgfKWNG6MuebERZ2hkn3Q9twKDpnHYOGPGQEgGtEIBd5U0T
         eAdnppaYzBnjO1jjeho776havMPphHClAJW676tXZ/s4bjsNfR0ga5TFQD4H2pybUX4U
         tzReTaz1qOofMCn1G1MXiMHTywe5pR4aXQG6CW1N55PFh7SREemB2Qs326IP0zQf0JZH
         G3E1J167q9k5sIuMKuSBb23W2b7mRNE5Wd/ZBO8LFHJV1psxH1IJ2wPSmLhCIUla+VsF
         y6fWdd99X66UEcKK94LfUFy0ea1cYzltMwfXuJqWdscgKmcIAPltI6bKebWv2nFn4Y4W
         1CFw==
X-Forwarded-Encrypted: i=1; AL+hErG4J3DtmeeMQ4hn4KLXfAbBnJCHA+qz7D7kyyx1YaZAAr/OS737/7ouS+8+CvMBkJUjS+PjCUXW+mI5+8Np@vger.kernel.org
X-Gm-Message-State: APuU4Z/8RkD+PLC/+ECP4xh3dN5VkyxF6pZRZqtr5i54aUdJNmkVfNmN
	mDRbuPTFJGQn11gdSo3Nz792oySayo87DpsNgk3w7vqJgKyXC6hD99gw257iR2V8z6D+ErpE0f5
	vanK2DmVT5gddtoXlte8IGei9V3PunJeGqmvw/L8G+VwyuvEHRDtWsYOZi4DCzMwTtX2O
X-Gm-Gg: AZFdTZeSyKvITZBqs1KzDOOcW5zd8D4FeDezbZpeUBXjhvFHogISBmOoTGQnZe0Ayv/
	2iJ2hqlcOn+8tVtqG62Ig44eDRzHhXkvTYYmEAV8LMvOahidpD2DNENGH1nGLHPoPEQ/mw94dW/
	ciB3oELJuRVQo1iAa6fw6qqh+BiQ/YeeJhDqg9SGVQcIJgmDFPgZ+khxTROe6OMBX8ZABiafedp
	WQbIbPQHFpHxzfJ2if9eCvEhd7D7UQZYpFyQaErpZ6gJ6LwowNTARfdBXYjr/DZzfpCT7xeDkuO
	ZDwS3+VtfctIe++OWaF39MjFVIZuAWUkagsF2NDlQvhDM6MLfS6WSeGXZEmODhMKk42TVrU7Ro9
	zx8yLyP79mfkGJpQgt8bdo0SxgnQYkGE20O2FPnoEOycH5Qfa7oWriCeA4ayXxa8Xss9mPYs=
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr410122786d6.1.1796026839030;
        Mon, 30 Nov 2026 00:20:39 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr410122266d6.1.1796026838507;
        Mon, 30 Nov 2026 00:20:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm153870266b.26.2026.11.30.00.20.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:20:37 -0800 (PST)
Message-ID: <3d866e70-4ecd-4a7b-aec0-396a5b1010fc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:20:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128235912.978710-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d31d7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nPvSPaAHHFCVXu4F5jgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: VpEdVy5t1qFzddOSWHplzjku2rsxamxu
X-Proofpoint-GUID: VpEdVy5t1qFzddOSWHplzjku2rsxamxu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXxAYWGxTKMZ1d
 ABLpgrnvgIZ8t8sX61bjk8Bh5Bi2j8Y9cbPAwmo+yupNH7IQEC9TbaoSrgV3SrBU/l4TILKRBK4
 zdgTyb/B5e+azVGwFH8lFrm1lWhZGlJnG54MXDP7QK/RpZh1oJlc2TLZJ5UsINLRJ8OjqkUY033
 iL1l2uM0zRQDftmwocJCmr+JIFPydiOsv7J2dIyBN4GjLlPItIZ0xVWLdmvXdAlccjS1p5u+Ouh
 trQvY+6D0NdgxQ1GGlapSe9xkHILWoddsvyROHXnp5rmFeYPZpgeVdlh+sVU5hOSsosphanx+QA
 EmPCKf6i6x+Q6HuhTlt4lr59j0DXr0CdJsoZRdM4h+un1UT43UGiMb2mZzbyHIPOhtNt5DLuOO8
 tk4WZACGngd3QruNxtjXVg7SyYd+09wc0KwwG+uKP7ij45PskG0Z8zAXBXyvIhXj0ewaif4Ogtg
 JYx82SOj50uVK+4vUBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX8fbqeweHU3sC
 lNaUR42Ewze8Dtv+ysOKLmm/A4apjCY3JWxYQ1ODf+aFT9LcMs+r7hFa8SspSXgoiE1Tw9K9OtY
 /8JJ7XfN1pa+464+BiXHeFGfBrpnYig=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 12:59 AM, Vladimir Bely wrote:
> MSM8916 already defines the bimc/snoc interconnect providers and the
> qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
> is missing the mdp0-mem interconnect path.
> 
> Without it, mdp5 logs "No interconnect support may cause display
> underflows!" on boot and does not vote for memory bus bandwidth, leading
> to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
> timeouts, and subsequent IOMMU context faults under memory/I/O load.
> 
> Wire up the mdp0-mem interconnect path from SNOC MASTER_MDP_PORT0 to BIMC
> SLAVE_EBI_CH0 as documented in the qcom,mdp5 binding. Tested on Samsung
> Galaxy A3 (SM-A300F).
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
