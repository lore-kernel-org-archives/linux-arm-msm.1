Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546081;
	b=MSVv9ocOiC4uLBrAd1VTQIovADXznT4OLODMsL5mdorBqIrv305Q3h3/3aPavpBsidyk
	 Syr9Xzs4jTwPD7rJcQPRE9jLWBimP9VpWpmoqdYASd7dpII6bmWdMEuhHqRg9XqHBtUjd
	 OSUmvD/flQwoqaMhx5vM0V8r4rgZVnNGM3lihHB15pOtFE0dh9WESezl+/DqaswMyc+zi
	 G7381vO4Yyh48ud4IWMNLq4nmru2euB2Wk8mJZ73MLO/fJciA16VSZEGge9WHm/dJc2HS
	 cKMyu8BA4I8pRmsD/GZMbKyMS01hUC8a7/dpNdHbYwAWr2Xtk+IBua+FjjlEj6ErHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
	b=C9+G0Y5wRvQiJh/gj+vm4RbarqSdHFFxdaj+ef1boWKerpjagnOgLruto+o6xydqHU/z
	 Y6piQLYpe9e5UJMPmlI8z9SNuB1qUUSTTX4ppxS5rfu5YZH8Uypr1dmo868etCqqggADh
	 7yl+HYTzrrsbAzTVY3faZW5BCGEKJ6DS7U7CEPTUGvmb1yuXrskdTKLd/WM5kbLCzjVOx
	 0kNCYYvZhIkSrMSnPuM/Yd4glLabOcgNdu1W3sdnSSVJE//YRAQfCyG+c53CZLcmI6cLC
	 etTkJbcTpw+rR0p98CCTbSlVRXb3lFnrXyaKkFWsp/sqzffIF+Km0JusGRfc3bSAeUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fClrMAox;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0W4RDsB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34A1606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fClrMAox;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0W4RDsB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkiAh012118
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=; b=fClrMAox9iGCnQEz
	h63leRTYJsYvjCbWEO6OmrUPaIFsFFJ6eIXSczIV0D/Bb1rtHY8CnWQ0KeLZmJ0Y
	0Gr/gjuAq2LeFu7UzFw/boW1EaT8qviAAIu8sMIFqQaMLnMUt+OaHaKpY3Dv7Nax
	SZ1nMqdfEMTUFAMC5xhA5EAroBpSNpVRrMBi9RhtPmZ5b/9j6FKbZ8OFDAQbSWCq
	YhGS2Rkg/f01ipaCLKhWZpPcHIBSiu6YtMQi7urdyYDzGin4s2rHFVepj24u0U7Y
	0KgdGycC2nv+Po8yaWhCwCagZekonj4JRaYJPh0YBPTcHSjtX5GQI11198mGtpoa
	fHn5ow==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqb37k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso4568450b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798546079; x=1799150879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
        b=O0W4RDsBccqKvxR8h+DFA2pvlkFFaxc08hyyy9i5hvochoTLaNIDj7fIBJCc4cAZ9t
         uuxei6rOUeWxlCqoYGLpAX5Zk80uv5EDbY6RTbcMlleOiHKfubERHYcNuynuBkZIPv3u
         p8vEJaJ/YtZ75pTAzlVRrPw7tuWqFly78bcrAHHAQXklkkY37VYpt+lZPdGyvXaBcClF
         K+iKaOi38RTKtqoC5BVNQrNZueIqsx0ux3Omnz3Ys4vraymGobOwkc66lRrlaynLBB4i
         x7dStQrtDKHlA4JDFPRHck4OMuNR2bRfD3Q/RcDsi1XKyRTfeX2e+/RO/pqVc7Yms3tn
         VaAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546079; x=1799150879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
        b=bpAA2o/IQGuyCqAemYhRrFRqUKktK+CV4pweZNc/ZHnqsFV/JRSeQx08HcSOZhABlR
         6X4zyoKWbOwaLVWBA2D9yAOngqSzNu3DW8o2p3LCjJSfT9YLNGuXZReNSFSfh8XeF6Ns
         WkihILVhMYWHg560ddUbPxFTjP8GRmV7ZiVH2wDGlfUqJHPQbHYInBLhzr5fHsfkNTgp
         FEDRyIL5W67Ve3OGn5ExCk2rJ9tMaCnT3XrwrkTLT2xvIiYXY5+s9L4C4peSdN3DH8Fp
         lSYZECr4lszP+7zl0mMP06eY1RpM7Sghj7B+bdME9rmvn8Su9yqdTTpYcW8ifN5FUxE/
         etlg==
X-Gm-Message-State: AB4q+uFhFb9fovkI8h0Qxbzqa06xLyRQlOULCS27uwd7AiFc78sNXyoY
	Njdfc48F/hhOkptwnHMAXWqqGpkQ0u2eSvSbCI3kJLw6i/I7m5uz0mU9XMiWXE6Rp7/Ps6ImUsu
	MOqxCqMEDGFvpTRNMJa+l3CHJoidbBpL5EcivPGF8J7+tHkWgeyPGTJCtAH+vcq0+TmUq
X-Gm-Gg: AZFdTZfKaAQa99BVuzf3ZRUfbC1+2IfzEGiUBTw5LOSa0qk6WekugmRAY5xUJY1LO8W
	m2zMVupgxSC5W3OMPjsv+7Tm5WvDOP6iylubHoBNouMN3onM1ZWw9tgTs4mwiZxBO8Btrknl5eY
	5aghNMl4iamCIZEncfCdAYJ7icU4NbMxjNXmw5PdaoR2jNKTbWo+aY+3OD4XfzWzwDNzIiAQqmR
	gWngFDYOnyAt00H7RtLcKmEDyxHR6BtSnCBlQ5PEjrKV+ImZ14RtQ5hRn8xFGr7tAkgjHkkk29f
	t3o/Lxns/UxoZQbWBmJKWINhMDk5xuwAiUdGjh+nh1qzni/Wz/dtmUkOJiNHrnxCGWdfTDfdSgg
	ez5KivDLfMsfXvHVQN/txms2anjEQicHMZOedDIotL7qCxqfCb4TIH2xsuUMX9EZ5/njIJNEbpv
	j5kmz7o79ocvWBsg==
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4258 with SMTP id 98e67ed59e1d1-3bcbe524452mr807981a91.5.1798546079322;
        Tue, 29 Dec 2026 04:07:59 -0800 (PST)
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4258 with SMTP id 98e67ed59e1d1-3bcbe524452mr807960a91.5.1798546078830;
        Tue, 29 Dec 2026 04:07:58 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm5698385a12.22.2026.12.29.04.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:07:58 -0800 (PST)
Message-ID: <d62e5784-0f23-431d-83de-9df82ee99a7b@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:07:53 +0800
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
Subject: Re: [PATCH 06/14] cpufreq: qcom-cpufreq-hw: skip LUT rows without an
 OPP quietly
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
 <20261223-qcom-cpufreq-hw-fixes-v1-6-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-6-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX5bgRHeSCoJOY
 GID8CBmotPTmWqOfpFtY291sYPnP3dkhl0F0rmB/HUIsi850xF9RtuCK/cbJP+I4Zs87pDC1CsB
 prJtT53fUmGuc0FKM6qhrbLeQaYWX9Cy8Tk14Ug+WIQ8i9tflfbmu4eoTinYn2DtXzgWw5tc+SR
 61kF0sBRl25itje4F4xxWRECVeNJon+U5bVYY/8kFUnLi027k280+03lZX5+glfZMDrazv4+tqm
 ecTPMFLMGmYxIu2WmMOhYVta7GQ4aHXb3sC+nv+KVyJEU2qweO6GVriJ/ymmLJu4DEvVL3qvd1v
 wZtoYVneLn/Dbjl/j9+X/YF/3iEe0yK6pPtz7rJMXrk5me3v15g0Y9v8k4hF+xkSEz0w1mTxL5h
 O4URg3KsHULwRokaFK6pS7PeauC0u2j8BC+h20IgL1DSbU4Ph7MfL4e8suFqPxJ5MmPTqz4RRGT
 FYaNMltBHN7HfwqWVOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX+T1cf7UwzUsY
 gPuregL37+megN+Yys1pRtYs4iA/Z8m+bUyYmj7olKPWb0edmnGBvLH+XkLmRfOeD1T5eojZQMJ
 1JZTDRnH+FY1QD16x0na9bl2GZg06ys=
X-Proofpoint-ORIG-GUID: AvXAzQ35RSqD_beQZR76tz-EUkQBujKw
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33a2a0 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=-XiJ6wNy6HSoTKgo2EIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: AvXAzQ35RSqD_beQZR76tz-EUkQBujKw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290048

On 12/23/2026 8:19 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> With interconnect scaling, the driver can only use the LUT rows that
> have an OPP in the DT, and it warns about every other row. The LUT
> depends on the speed bin of the part, so a DT OPP table can't match
> every LUT, and leaving out an OPP is also the only way for the DT to
> keep a row from being used.
> 
> Skip rows without an OPP with a debug message instead of a warning, and
> keep warning about the other OPP update failures.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

(With nit inline)

> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 9a4781afbbc7..ca13d9dce6c0 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -107,6 +107,8 @@ static int qcom_cpufreq_update_opp(struct device *cpu_dev,
>   		return dev_pm_opp_add(cpu_dev, freq_hz, volt);
>   
>   	ret = dev_pm_opp_adjust_voltage(cpu_dev, freq_hz, volt, volt, volt);
> +	if (ret == -ENODEV)
> +		return ret;
>   	if (ret) {
>   		dev_err(cpu_dev, "Voltage update failed freq=%ld\n", freq_khz);
>   		return ret;
> @@ -274,12 +276,17 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   		}
>   
>   		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
> -			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {
> +			ret = qcom_cpufreq_update_opp(cpu_dev, freq, volt);
> +			if (!ret) {
>   				table[i].frequency = freq;
>   				dev_dbg(cpu_dev, "index=%d freq=%d, core_count %d\n", i,
>   				freq, core_count);
>   			} else {
> -				dev_warn(cpu_dev, "failed to update OPP for freq=%d\n", freq);
> +				if (ret == -ENODEV)
> +					dev_dbg(cpu_dev, "no OPP for freq=%d\n", freq);
> +				else
> +					dev_warn(cpu_dev, "failed to update OPP for freq=%d\n",

Nit: freq is u32, so %u would be more accurate in both prints.

> +						 freq);
>   				table[i].frequency = CPUFREQ_ENTRY_INVALID;
>   			}
>   
> 


-- 
Thx and BRs,
Zhongqiu Han
