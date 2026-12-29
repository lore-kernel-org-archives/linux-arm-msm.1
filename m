Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545535;
	b=Y1S2BjwiwqqbtIPwtwYlt4WskdpQO9nHDfq3JFELnpPHTCSf14OC3CA8Jp6I2MKHkwx2
	 1XUNlnNFKc4ce7SJt9SIuNaeK3sXuT3nPaZSpi4zbk1hESZceVMbctGxAlWzGf+Gsa1kY
	 osJ7DJxMxV2DFCSP59+ikxIfyH5Nvfo3x3hl611b4MMHlgwTfqGd2vpilw4xFwT34RBjF
	 qZwao7NbuVL06rSpsxOb7EXczQego1ygMCs3z4n4UL8ocxOFdrawXfnjiFf+WVGUQnVnS
	 P/EphNrBIejYqJkmo2ifX4gIX+2LcqKkMV5l4JvASht8E4f0bStwIhP9FCRQlAEX0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
	b=pJQ3HFcpacY3Sw2LEo3NhOWx9OrDPCsIdZDdrReF/8c8FSyHbT/uYBmhCp9CjYZDn5d0
	 Zeeds5SRfkUmJt4ehvUCBSGGCiHa0uq0i3PAi8aDyEuRhHEMK0725VVMIEesGlxDrhqVl
	 t+xJL/Q0PXxOmfHhigGxjbzIwjugOIVd0PtF6/KVayJFxAkHavBUqI35joWv6EK/JRCv5
	 0SDL8vWquuOL8Jj37vDV2ZYNy+e+gQUgMwLlp5rnhTYDClVa4+oEm60QtMc09L7sbzB/Q
	 CWhHrBjOjziW1stH/6Ll//lHA8kJvSnsM5a+qH2s4h5bP2H/eiGC14+IN8WmPQP+duQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fF6xp3Y8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Um99SfYi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484B5606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484B5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fF6xp3Y8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Um99SfYi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBknDZ2697912
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=; b=fF6xp3Y8OOm25EHM
	BkEewtT3dNIKxVPaJcvmJ0PZpUkwiz68fDiVmFy+Z89RTjwZN89FYTfQftZa05YY
	GNhxbRzHN126zJatc+c399C7b2zrIOU/UnIw1Evho5wb78XAzdZtb0FjOhD0lfh4
	3i/xL1tPXEHI4bJoX2x3wiHcqrMWdfk4MUEIDsmYNDcTVeU0PQ7romJ1ZyDaCCQn
	U15jY7+m180XuB5i/mP0jURAejoQNb/rLhyKGUT7RY/zi6TF5kCJrb4p8UTsFLA9
	/rXCNuW3TslmlD29X4Vxn280agaeqD82Vmuq4lWMh/vjgFgdU9ZqF/HAXK/lW4+z
	heF9Bg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sakjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:58:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so3783474a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 03:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798545534; x=1799150334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
        b=Um99SfYiQGJox54RmSlIpXQKEPGjTCVgUZi5jkWG3yGYyC1uDRRXHhnQhail9PiCYO
         lYHQ6dFjPgOvyZsfoMVGjqaLQO4ppK5/A6ilWugWHXJWIY0VL4LBIoXbQYfMunTRCWJw
         WIYcKw9UTD6cWSlI+gk7vskR7rmv7j2zSRTrdrQcoeqVCYj21a5ZjwQXSA7X/W93sWvZ
         zIKIxSLYha9ndS21JYOhgXJBNSGjKR6PLaeJb2lvcv3ULsAvA8CNbJM6ArQMDmw7uBt2
         o7Ns6UMYhTNV2OCTtWn8x/yShyMr0RHGUh7TJmwDY+yfUePIX/UjZwrbGinSVBvUsZmt
         4V4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545534; x=1799150334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
        b=I5Nxuh7HqBzjYLLD6D2s4vt05l+PQVApIryNmQHCrEeMlVJ1sPueKKsG9cnITp0sao
         GJYYlqtGtm46pdn7kZz3peAsHr324CI6BpTvsviRf/JafQCQQocSXN7RscMN547PpyyP
         Eto3vaL0DUn48lkZjLC7CmjyHFBCApMWcWbMeBeoxBhE9GgLnMI1JmE30Xb8h3SNoR4P
         mIcVr/41mkmkQ+XjoDerFgae2H9LjJM1U7qeDq8onL1Umq71ga0EyeVSPWsbd03BZtPX
         rWUDsEMpCkL7OwQiagPvc3CY/P8CpM85ndhaVD03PTHwVAkdr6zDJu09Pjr9EyQXXglI
         uhhQ==
X-Gm-Message-State: AB4q+uFOJi1GqqVNKokBvfNuoyYK1cFno4nWnZHeVPOsetrRgLRYjNjV
	O9ZsBsGlI7KlEo54EG4usZWyit7fSxyWULKhqI/in4+RLtaWVzhBA2EbdBFVQY00S7vnmT7nfwJ
	EkhSumxcJH3fHStTjVVGodhUC86B+35qfiqIc+HP6w7aeXCucR80TiTjQJgO6GQayfu1X
X-Gm-Gg: AZFdTZcWdEBwDqFzbj1MpGTU3CD+P9mz4uiPhTb3+Q8ttUeGdQuxUmkspSSt0GrQfL9
	uX5RCXL3ZcMgHfqHhQE+L3lgKErfoDFtWVBJdFGr2KQDulKGXV0WAErj8PfFNspyGxpUnbeUpr3
	TiBCYWneFU/8Gfb2XvLrRBZd2frcVMUT/mIhAr6AXygHyZDiwAohsGhpLM0JXFPKnF3Iukac1mB
	//z34JQaed+8xNj9bVmQ0usMcczQaJ9HaGIw4ItBgAIjL5eDIMNLqc8Td0kznH7eiMYK/GA8zIs
	sl7NrosTCDBjwqAb8yhqdgoKbhiIgeixZpK412vE4x30G5vYmJTC+7IXwnIFjNazK3rUQ531c43
	5EWj7TmhfX1MB7eZ38iVk8369Jrb5yBmBLh4Pyho4wmAxmuXd25n1dkpjpa+3idpfj70N9xjpjU
	TpF+f5As9ru3bKIA==
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr17894039a91.53.1798545533729;
        Tue, 29 Dec 2026 03:58:53 -0800 (PST)
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr17894009a91.53.1798545533191;
        Tue, 29 Dec 2026 03:58:53 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm26819156a91.0.2026.12.29.03.58.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:58:52 -0800 (PST)
Message-ID: <6eb1e703-a7b1-44ff-8104-b26683b48f91@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:58:45 +0800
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
Subject: Re: [PATCH 05/14] cpufreq: qcom-cpufreq-hw: enable boost by default
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Vivek Aknurwar
 <vivek.aknurwar@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX8l/ivjE/E3ek
 WnBf4xBJgVeZ94x1amqMYbU2O7+cxtc/TnGLCAhjYEQfDv6WUlYm87Vf7pKAdGg9ousEpn9Diqo
 Q8JUGuocl7Ej0mo2u1ta51RJGKP6oYo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX/vjCp4hWCcmx
 VQihzti5Z4IwiOAjIJnpVZ9eaGt0H3nA8P5ABKt6jrc+GJFmMA0O5eVsEZvaCHkcOZWPm2RJCfM
 my5lzR0A0l/G/1GKf5WlhZQEPWWHev4RtfsS0vW2ZcubSOrX/81EIrFC57lR56Cyv/wtuyrhjdc
 DtAbu6uc6MgTR4BvXFvzbK8Vy6fc46IS/R0scxw1DMybP95ErRrMRrTq1HWK13kN0ukzmL7be6h
 EbRomWJSA4mirtox/SpaiwcbAOSdkbwVcYHIxY0Zw7pY3vD0kwu/ceTL0m150J9OcXzTWHwz0m+
 IRSEvlLS++0u7wydTJ2X+UgLjcv3KsREv1Fjx/f2b02uAZ868eRY9saAsyoqAp6X4xhZKXWNM8w
 jLHzlsEzloC1ZZzfCAhwHPi1HRJp0PZqkrVAXZ6USGkVbv68SorpZ/IAmyniJhGyZEuBjm943Cv
 kqcil1ct+9gDPX5fzKg==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33a07e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3SZOUasH5E6K1PHLwdYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 6nMcJqmLLod1w4TLXzY1cYRODIWI4Vb6
X-Proofpoint-ORIG-GUID: 6nMcJqmLLod1w4TLXzY1cYRODIWI4Vb6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290047

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The boost frequencies listed in the LUT stay unused unless userspace
> enables boost. On Qualcomm SDM845 this limits CPUs 4-7 to 2649.6 MHz
> instead of 2803.2 MHz, and on SM8450 and SM8550 it limits CPU7 to 2841.6
> and 2956.8 MHz instead of 2995.2 and 3187.2 MHz. The hardware itself
> enforces the conditions of these frequencies and falls back to a normal
> frequency when they don't hold.
> 
> Other cpufreq drivers for hardware that manages its boost frequencies
> this way already start with boost enabled: cppc_cpufreq enables it
> unconditionally, while acpi-cpufreq, amd-pstate and intel_pstate enable
> it whenever the firmware leaves turbo enabled.
> 
> Enable boost by default.

AFAIK, this should depend on [1], otherwise boost can't be turned off
once enabled by default, and on [2], otherwise schedutil still tops out
at the highest non-boost frequency.

[1] 
https://lore.kernel.org/all/20261228105047.1053918-1-ananthu.cv@oss.qualcomm.com/

[2] 
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com/

> 
> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 03079d213cd0..9a4781afbbc7 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -658,6 +658,7 @@ static struct cpufreq_driver cpufreq_qcom_hw_driver = {
>   	.name		= "qcom-cpufreq-hw",
>   	.ready		= qcom_cpufreq_ready,
>   	.set_boost	= cpufreq_boost_set_sw,
> +	.boost_enabled	= true,
>   };
>   
>   static unsigned long qcom_cpufreq_hw_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
> 


-- 
Thx and BRs,
Zhongqiu Han
