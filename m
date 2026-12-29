Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539743;
	b=x80yiI/GQwbwjJjxuNAPBZSKtlELvydPW3jspkAq7EOIRD4YNKiJZmR94SUR9r2LXoEA
	 8qeU9f+DclqLulO9+OIv1ui713a/oyM0iycbp4+4VhCegw1xVu1BzO/8PSPQvAWSMog/S
	 i9nbv82ykOR0dkYUhPcy4FYvI30855auz351wtLxNAoVwZMMVz2EjThavxCNPCQTADDGr
	 WxlhPwkFLK7s5pjOHAc0xJZBaxdpW2P8NO/CvxCk84PLg7A7dRmSDzxkfXnjE8NIDAFxK
	 de8Xajeb30KpePZLhz9cTYPJSZKdg1P/zVOFLLsG0cPEQpVIfD+A2HfFoCqKawN5bYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=;
	b=w+ZPkkIokPD2L8jin8u5NK1atE8la6eyiRgSXTjEqj7YtSy0KTAiftUWMk+zk0PnX9cI
	 1Y6/OaEbsr1+fImV47PJhwm0OaiardWCZbLP8ROH1NHMjUDmR+aW7hywpoLlWIFCUGH0G
	 jtcGqc0k1TxwYoZJFNT3tPp6b6KZ3mvqWhnexrlLqqyQyJcFJy1FNcRt/jjz5+Q18p4+n
	 M0Ku2i4Q7dWIbLYnJW4o634hse/Fut86mlPbm6LgappcQyB2husD2J+x+oO2muvKeSryt
	 o+s1ED9zGxcOzkf39bBwP9vbH6QRoDFfOxH2q5r4ZpN84Nnt7aFVPsh0FVlUXtHOfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMvgWPW7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQUgZGKA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A5E606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A5E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMvgWPW7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQUgZGKA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kTs51024710
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:22:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=; b=dMvgWPW7jtXhug6n
	hINneKD4uiQSNm2Q2Tx0OWuqQtAkUDNqIw5xHTVA/CuunaUq3hrZalzAqFCn5Gnx
	cPBo6BcwxgksXyZecR+dRoskr7/MkIVOv53nscZ/E1A0s3bdgPNicuHvkoArn/Xc
	6joxFXM+f97otUUBeRsVrBgwPBXCU+tqTBZKi6XyGwLjfS81UVsbMa1AGfJhrCSQ
	u6UtL6YvqfugHFgb+dlIf+hg7VMwkvbELsUN+st5b77HVZmpz0SufXx/HonPLnF+
	jIVgmOVlPW/Jf+7q3NkDc1mOFELNWEzK93oXOrhEBa5G8yxqfKTjwClBoOziR1uS
	N3KijA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstt8gv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:22:21 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so8127179b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 02:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539740; x=1799144540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=;
        b=HQUgZGKAqBt+62xKU0ajVhJlcq+Isqe7aMp9l5mTPZ9du/nPre0p9eOdz1xfW3Yjvj
         rHFjlwreuCQAfuM8/PS2fbULnMzOS3thdJZ3Gb4OR1S/UfdYbPttm1uxlOK2iH2DCfZM
         2d/oRz6sQsDBTSaUhZyoCNEPpHRhVTMLzYnCDXppb5Z3Tw3HC1VhxrPPALLoR518PPLG
         YQVXSGTFqh/FN1bu68JhWRs4kT0M399URqvFye1qX4xZJvU6+UhQbUlvIlmv22dCf+I8
         bZUmY79PH2g0yKn3Xa1Y6PUkb5zNUTvXf3rZga/IE2NdtXqAbw4G43aJCjo3YAeY6ltB
         IlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539740; x=1799144540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=;
        b=lDpztAWnNsJlEFYp2bZ2y7GURp805U/PQT+xT6ptkFv3ROT2/jjJLqHu+rsSJmjjx8
         ZwM5nFaohruh7U8zy2C4hoCEqSKDaOPi8mZVno38UhooaTcISLi7Ni6wv4Zwy4M/aD2M
         EJfAsXzLlTNsGfWeA+9g0T4rXzNegfI60uphYr7vqqcBfbsvYEv4aNsCqFTNtk1qRy8F
         Ky0SDlNRZ3W5u9yMsGc7IuOvsYR78DmRLTmg9Aqz1rLSmBWcpobFSaF6rmh3nGujVrKM
         CvLC5l4kLsgxa6h6FWQfiq1D8RodoV2ZRprztQZdtqmS2DAtxyHSaLZ0R1W/ZkrtJgH8
         vjYg==
X-Gm-Message-State: AB4q+uH13uEYyaM/IkRtPSP+isch9nuRR+HkK3Cr7gmvXkbi9+ZpJJAn
	r3kT3iECKTJlbE9P6Y6FVhVCJ1b5PymTvgPIMUqCesutQYVVCRlNj7cplDfE6PEaow2a3y5Ip0q
	typFjynplww/ewWRp9egFcAOV54JfDzoE24k3dSVVh4fMZElpJMqFOWWIC8xOj98sj8qC
X-Gm-Gg: AZFdTZdB65hoWo86z8qMPpd+MREV/BSHAZdmWCKVWjuZiTI7rygyoo9MJp89cymfJXS
	T3cJ4XYSuEKmFKTbWU2U1yROIwAI60arOOzaPWIUKRFa7ADfKELuV9w/9zAXp/k2QgUXEEwJHxV
	CXyLqy7E0wjD/qveQgwYryI03aG1KUG07i2cTVAYYdcMwFYbvG9j5ZhkyTE3yi3emXBMqWKHzta
	BqJgjUbKuoMQVyvwY+hNmd3HM/0RXgzlZCxL1oyCgdocnFsyIu+w1sfkCo3+5jnC5OC+VgyVcsp
	Os+yARvv6Jdkco2km/ylYBNgm7eV/neryEe/UZRWBtmIyelXIjFO7MjI8sUE/+iEURvYLhUMDe/
	c9mdXyNivLwwqv0VTXYJ4DxH/TFUcQGmHilLJVtbWKV3mLV5tMnTqkiyTWVVZ7c1O5HizByASur
	rZv9asbpGHLUIxhA==
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr186519005ad.36.1798539740274;
        Tue, 29 Dec 2026 02:22:20 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr186518665ad.36.1798539739741;
        Tue, 29 Dec 2026 02:22:19 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm172633015ad.74.2026.12.29.02.22.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:22:19 -0800 (PST)
Message-ID: <da9360b5-94d7-45e8-9188-64a76db09dbf@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:22:13 +0800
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
Subject: Re: [PATCH 03/14] cpufreq: qcom-cpufreq-hw: report the GPLL0 row at
 its real frequency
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
 <20261223-qcom-cpufreq-hw-fixes-v1-3-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-3-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MSBTYWx0ZWRfX77qKuT6uqkip
 hU0xqmb1RBNhan0Z6QoGmZFF/tc2ua5c+omII4vPWGdV4o6sSKSHsLG/PYtajYH27ZJ1m/0zdaE
 RmcqODYsTkuhLRQO4zXNoKp9AC6aOJQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MSBTYWx0ZWRfXzeBhTp0OnvRY
 LppAMuB9snMJTnoWUs/j72yzaKOFR9ESLFgo3GDRF83dSGokFpzotTSyKgZn7Cb5m2aJZZqLfYA
 Y5GRYnKNdytItdX36iJk5ZoAWsyAv06/MWqgFYts6P1Fv0QX4eq8vhAzpJW5AUO1xjJZzsHmGfc
 1MNNmRxUsYg8Re5e0fPmWa0xTs1PkgUXc1m8gVnCZgFrDld4Id7teGaLo3MQczsiR5XLb7CM65n
 GsZgUBfvtxAeI+npPA2IYH+y5rOAN33vHA3ljlXUfgBLagTii/mPv4rhVsVK0/zgf5X8T3fPAx2
 KqkyhsYa6AcZY9voikM5v7sID/A1YG3RsGqSUXUQ0kre2QTc2GfIuTPAjI6CJiWRcYwLVHrtP/D
 cJ7g6pIzziwme59tFhxPU7rv/mJdQq7qYQV/JJu0nGvHayj79IZlX6C447KC6ZnaFIYY2PMY7Nt
 eaMtoJOAr0Y2xrRG9vA==
X-Proofpoint-ORIG-GUID: FhzWirkw4pxXuLcnMKIkOZv-hb6StqqR
X-Proofpoint-GUID: FhzWirkw4pxXuLcnMKIkOZv-hb6StqqR
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b3389dd cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=s7t3qvDkPU8MqVS-dnIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290041

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The lowest LUT row of some clusters is sourced from GPLL0 rather than
> the cluster PLL; the driver lists it at the GPLL0 rate, 300 MHz. The
> hardware reports the row's L value (15) in the domain state register,
> which the driver converts to 288 MHz. With the cluster at 300 MHz,
> cpuinfo_cur_freq reads 288000 on Qualcomm SM8250, SM8350 and SC7280, a
> frequency missing from the table, and cpufreq considers itself out of
> sync.
> 
> Remember the L value of the GPLL0 row while parsing the LUT and report
> the GPLL0 rate when the hardware reports that L value.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Nit: Agree with Sashiko[1] here: 0 is a valid L value, so a separate
flag would be cleaner. Not a blocker if the GPLL0 row's L can never be
0.

[1]https://lore.kernel.org/all/sashiko-outbox-285196@kernel.org/#t


> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index a93277b89836..8c060c5e8f88 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -62,6 +62,7 @@ struct qcom_cpufreq_data {
>   	struct clk_hw cpu_clk;
>   
>   	bool per_core_dcvs;
> +	u8 alt_lval;
>   };
>   
>   static struct {
> @@ -141,6 +142,9 @@ static unsigned long qcom_cpufreq_get_domain_state_freq(struct qcom_cpufreq_data
>   	lval = readl_relaxed(data->base + soc_data->reg_domain_state);
>   	lval = (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
>   
> +	if (data->alt_lval && lval == data->alt_lval)
> +		return cpu_hw_rate;
> +
>   	return lval * xo_rate;
>   }
>   
> @@ -261,10 +265,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   				      i * soc_data->lut_row_size);
>   		volt = FIELD_GET(LUT_VOLT, data) * 1000;
>   
> -		if (src)
> +		if (src) {
>   			freq = xo_rate * lval / 1000;
> -		else
> +		} else {
>   			freq = cpu_hw_rate / 1000;
> +			drv_data->alt_lval = lval;
> +		}
>   
>   		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
>   			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {
> 


-- 
Thx and BRs,
Zhongqiu Han
