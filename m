Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465398;
	b=UaTuWXmzNyB78zqRkwuH6A/HKpcN1uASGo9ImUehVYkKKyYrwMOLzF4O9UUOPpYC1PTD
	 PHYZRbYFtGaNYOJ6peXbYNj+46s0JTd1RjqhV/Vx/cuSRP6jOUEVK/UVMo8X6ilYEjiS+
	 5Wdz6/QOzTE9pqRh7LZRkrVkuuQRt1iTPfuYNt/c5wfY0WADE5SHkH48suKg4Z0tX0e2L
	 kZg8AFdAzKeLqewgly0SXGoxwHxd8ujoniQb8CETw/IYF6+jIUnGvbDLyi3evTN2yeNEd
	 4vjrXWdVc+l4t8LQnazbZ3imlhCYHwfqli5/4BMBI/tJOq6Ykvahwbi38VuW0Xvc+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
	b=g8jJ9jl5ATn7/Xvms08HxqkezSEz97ZJ/K6ttJKiQKtKz+oBjMI8jybhLgFKTtqNdlfL
	 g7W7OwEL96MFIQc1FZqPyanrUNNtetpO98ttLwbxgi2todriE6LBLTNupRhK4B73lzOLD
	 PooNo5g2KicJFquFJ0VHciLMMNyXfiFdYb6S2nCC8qCT8BlTyMrmKvqE0KtTUc8v63F/s
	 BRi1KrYe/LFiZ73tST+UyIaMRz0Y7a2Jt7wOmthdFrXZrz6xaN+AQDSeIxdEgXzytunGx
	 DO431H7/NknJ0Z2JR6EYBRxq1DNvfZ/CzpRefivMNG4GqoMwA8q0JPX5LmoIj7Zdr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPiWgz5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhLAlby;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138FD606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138FD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPiWgz5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhLAlby
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpc7H910026
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:43:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=; b=DPiWgz5gTqMbPSGY
	uZS4/V6i7K1Br0Gox6c6r5h9OqWFgNHAGEgHG5BPEAE4yLm+RBE1QB/Vhp9X1A0t
	165RUVf+Yl5a5hrCYYVCmjPkDxerEz3kEAU3AeM0SiO63LzRKuXGm0+SnB2ihGAp
	IAGivpi5xDBIcU4cas6aEl1rJwvKZnO8zLL6rbjCY9qFLoVsSgJ3fq7DZDPe23Vq
	sZEZXCUHoR+3K+iSJZNkmP0CWP0BUIz7wFEPNEF4Z1PvR/80HDwoXQ1pU3hMtbUo
	u63WB1ERquG60shonlASGWDrMER1OiafoVJj89buo09iDtTc0m2WZ5Kn+zVtHFN2
	z60XCg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns5c2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:43:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso75810205ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465396; x=1799070196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
        b=LPhLAlbyg2Y1URz5cBPQaxyYr4BULYD1pVDPG/voK2f3kKozNKhTXKVExow0lxdvso
         AolfHDUT6XNOyo2njsKnfIwGwEqebuAal+oLN/yMFKMb06WFXVDeJawK2Vr3SWImah5X
         wWrXFnI4hp9m6Di1ko62ZQNokOgCMxzCBTVrK2nrZmWkNE2ROg3/bhL60N+XE8qWFTll
         rQfZa+G0LY2PTONl5wtzhNvjjGIFEj68krQ252e4Td8ZNl6V6aTj4rMHIZfJRpuwbJh1
         8c6bNoeFB12DIgiEVEv6mrW/FQLbrPWlzhvYE43MBmC5klyx2yHCT2HLpWxHYtWD8L8U
         /tsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465396; x=1799070196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
        b=LfkgdoGhSPHG8Pi5/7R0f6Jy4WbVxayXTT/JAAZupqp3grdb8aNJnekiOhk5YP2vVe
         CJyLGgg67acjCOH7ygZhunXEPWFqe6YfsMLLtTJnfbWArlK+cMXvPKQmpkSgY0X4slGA
         Bhgr9kw5amXyDqYAEQ8jlXLwX5tjQtS0ma1WQqjivbaTzRDAoxDUnUxwz9aJNO6PMpAm
         9jLowfXq0RNzGR4y3NF74FmcV4aiHFSqC4y2PBSbUAcBLoeQoorzZGcMs2YqvREtixge
         AiQbb6abS6SmRDJTUrukYtDpnztTG0q/wRYbq/HFpkfWoqyt5wYxGeVbWYSWvj0MKzT1
         nR3A==
X-Gm-Message-State: AB4q+uEyxFcdQrE6TPZvMRgCf1o6nAptT7spw+XzVJHX9OXQthZhU/do
	tywmVut0ua+uv/uBljkSTcNeDqmFkFssTRaInC9yTNB+04/IvkneU5/FrJ8HyfDE34zNLe9laWM
	ZprRJJopQfA6H3OjrSixgX5CARXKCerx1Bi0p9bQM160G5S1dvz/of+ZmSsdzvSzgZHOb
X-Gm-Gg: AZFdTZdfFW7OnOQlSUhSPHgYlnDJFrHCtbIQGGLgVz2JcuTHA7DLKF3NrwyPTWSQYfj
	LaP0rIgshYb+CXOJigscrDMaB46YnMS4FUdR9wa1vBIkBMNmByD7KrkRx9aGuv+SAwaI/algzuM
	jCZ+w8RExXZsZC7DMkf6q1/0X5GtUxUXGim/mfSITyCoQyXzFze3oHNe5YPFYWhNbvl9tNNhJzQ
	MMjfslL4GaJ2yb140MDGryeF/WaqoV+y+g/5QV2MMwEEiFUqyyZioYFBmiTAxOy0y1fHQ1UHbT9
	6cVLIjxfqzIGrXbnXGihr7IFjQkwBMyC/zpMQukCNMH5IlcM7XO/07J5l+EfaS/t97qmXjnGpUM
	8LDOTYCCof3cHGjQM6wvut38IGkx6qSvSlMYbcfx5Ew8aovXAIRGkUUBXfyqRbjHJfrLkkawfbw
	bCjEs4YGB9g34kxa6ijfsgmUkEr4qnmH8l5GXKvTxesBDzKYJYQ/Jezg==
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr16780524a91.67.1798465395580;
        Mon, 28 Dec 2026 05:43:15 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr16780505a91.67.1798465395062;
        Mon, 28 Dec 2026 05:43:15 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm34328645a91.8.2026.12.28.05.43.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:43:14 -0800 (PST)
Message-ID: <cfc9087b-8647-49d6-8591-1ef87e841dd2@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:43:09 +0800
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
Subject: Re: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied
 frequency on OSM platforms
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
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfX8CfHNkJHF6FS
 CQt8NJ17Ozw3zkUHkXtp9UFuqoK/VUZ6NBW0q+JC/71Bcj2ufGBd93/IUwGyBWnsEGQG4zUVCVN
 /0mdyWWZPiByDOqQfK9xMYcRjft/N+0=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b326774 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rfcGvpclrC_oI6WEMNQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 7J0UZl5ZHET95AJCl30Zo7lNHQknxQq4
X-Proofpoint-ORIG-GUID: 7J0UZl5ZHET95AJCl30Zo7lNHQknxQq4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfXz3u0wL7lFXKa
 1KQgnHL1u3zmHLMJzkQxTbRTvRLHFcHDUTD2YnCDNS+mOpDFC2WqMlic3xbZKN6+eHCQUa+MG++
 k9DTRgKZXgNuxGILSjTaFLB4C6b5WxHR2uLi4FXVSlkLHZDX7Q/UayT6RB3LLmHYYIEuGZrjKT2
 wbujhHZz6qooJNPbfm2fXsWfakqC+bIKD8B5YuRBciQVKYtAgPBvJfZRNlbptNio6PdbvTAgnAA
 C5F1SUs92nTJAhx6m+442OOyB13szoEyIGO3MXLVybcNFDQSmUsU7GBdqapIotIejSfgBLhSQCk
 09qGCa/axAMAwZR0EunxfU65TPnpkqIlHK7hf80a2HpMcNlLfk49GNz7We6gfq65lPxsjOM+AV6
 bFU500KN/jsUPYRRlWVutrkrTwwugUitGKXtnUrY+rF7MejfBPcKWb/96n1baVVqE7dWSAlAyJR
 8hBNcz+b9EXPX/ihmtQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280053

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> On OSM platforms with an LMh interrupt, such as Qualcomm SDM845 and
> QCM2290, cpufreq_driver->get() returns the frequency from register
> 0x704. That register holds the LMh frequency limit rather than the
> frequency the cluster runs at: it reads 2995.2 MHz whenever the cluster
> is not throttled, whatever cpufreq has requested, so cpuinfo_cur_freq
> reports a frequency the CPU never runs at.
> 
> Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
> capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
> the requested frequency and the LMh throttling. Report it instead. Keep
> using the limit for the HW pressure, as it describes the capacity
> available regardless of the current request.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 26 +++++++++++++++++++++-----
>   1 file changed, 21 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 8c9e5017278d..a93277b89836 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -43,6 +43,7 @@ struct qcom_cpufreq_soc_data {
>   	u32 reg_perf_state;
>   	u32 lut_max_entries;
>   	u8 lut_row_size;
> +	u8 domain_state_lval_shift;
>   };
>   
>   struct qcom_cpufreq_data {
> @@ -132,16 +133,27 @@ static int qcom_cpufreq_hw_target_index(struct cpufreq_policy *policy,
>   	return 0;
>   }
>   
> +static unsigned long qcom_cpufreq_get_domain_state_freq(struct qcom_cpufreq_data *data)
> +{
> +	const struct qcom_cpufreq_soc_data *soc_data = qcom_cpufreq.soc_data;
> +	unsigned int lval;
> +
> +	lval = readl_relaxed(data->base + soc_data->reg_domain_state);
> +	lval = (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
> +
> +	return lval * xo_rate;
> +}
> +
>   static unsigned long qcom_lmh_get_throttle_freq(struct qcom_cpufreq_data *data)
>   {
>   	unsigned int lval;
>   
> -	if (qcom_cpufreq.soc_data->reg_current_vote)
> +	if (qcom_cpufreq.soc_data->reg_current_vote) {
>   		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_current_vote) & 0x3ff;
> -	else
> -		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_domain_state) & 0xff;
> +		return lval * xo_rate;
> +	}
>   
> -	return lval * xo_rate;
> +	return qcom_cpufreq_get_domain_state_freq(data);
>   }
>   
>   /* Get the frequency requested by the cpufreq core for the CPU */
> @@ -173,7 +185,7 @@ static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
>   	data = policy->driver_data;
>   
>   	if (data->throttle_irq >= 0)
> -		return qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
> +		return qcom_cpufreq_get_domain_state_freq(data) / HZ_PER_KHZ;
>   
>   	return qcom_cpufreq_get_freq(policy);
>   }
> @@ -405,6 +417,7 @@ static irqreturn_t qcom_lmh_dcvs_handle_irq(int irq, void *data)
>   
>   static const struct qcom_cpufreq_soc_data qcom_soc_data = {
>   	.reg_enable = 0x0,
> +	.reg_domain_state = 0x700,
>   	.reg_dcvs_ctrl = 0xbc,
>   	.reg_freq_lut = 0x110,
>   	.reg_volt_lut = 0x114,
> @@ -412,6 +425,7 @@ static const struct qcom_cpufreq_soc_data qcom_soc_data = {
>   	.reg_perf_state = 0x920,
>   	.lut_row_size = 32,
>   	.lut_max_entries = LUT_MAX_ENTRIES,
> +	.domain_state_lval_shift = 16,
>   };
>   
>   static const struct qcom_cpufreq_soc_data epss_soc_data = {
> @@ -424,6 +438,7 @@ static const struct qcom_cpufreq_soc_data epss_soc_data = {
>   	.reg_perf_state = 0x320,
>   	.lut_row_size = 4,
>   	.lut_max_entries = LUT_MAX_ENTRIES,
> +	.domain_state_lval_shift = 0,
>   };
>   
>   static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
> @@ -436,6 +451,7 @@ static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
>   	.reg_perf_state = 0x320,
>   	.lut_row_size = 4,
>   	.lut_max_entries = 12,
> +	.domain_state_lval_shift = 0,
>   };
>   
>   static const struct of_device_id qcom_cpufreq_hw_match[] = {
> 


-- 
Thx and BRs,
Zhongqiu Han
