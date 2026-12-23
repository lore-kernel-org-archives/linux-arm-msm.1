Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999319;
	b=15oQXW0/8k81ZEhfvUzuL+lrLduUD6ixffnb/G6Qexec6mp0Qb8AbyPnve/j8b34cOXW
	 32CiUH9BPz0KEjV+qvupMYZOz3pY9jIBCJn3XUV/sMz09UeNGrZj9qGlsh4kMKgDhfsDO
	 VS1S4ylUChLQV7RG90bNJEvbtBNp+/SCpmfR9NWMj4wf3BOCk1Mvew/S4ITobv3XeQsoZ
	 q7xsOs1coLVEj9EC02sdGI40ogekDsnt8CL0oUm+aH605V2FzCwYWxE1U08xdntXVYbeE
	 rygRTJOX2uqdkwZhoCcqw79m37Z55ijFtmaBDcebrq1awYoc4JayJdbEwM6nXElG86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=;
	b=TLSNxrNINjE0Ev+caPSKLvW4ek5TW6VgG2qijCBmgbslkRAATi0DlkGyNHap/Dp9cBFW
	 xO6wCLw519UyQNx3PvYoJsw1HwRL877yJX65a7nJSve1LCBjCDIOvVFISajWuhNcMk1ce
	 jmf1DF/JUcTPxxKN8f0kAfxG1jlPHDr40kOBLmCO/TF7/c5EVN78IvXypFEUmP8dC+ft8
	 twZZjQ99F4gnIVuj/UZcVyU6DXv1XxiefBacafqrOgihNsDmnTtoQw43qRSUuJBvUDFcp
	 t2i+W3OWeuZm6pWbr8pvUHPmuGmItviZreI6BgOSMDWbdwH8dgfKaE4hfG5QRNqhGEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E++sT9AF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdFNMhgw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEFE606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 04:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEFE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E++sT9AF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdFNMhgw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41STY507234
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 04:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=; b=E++sT9AFfuSKZxlY
	8oA2HUrtLckCIroIgRL0OyqAytB60ICrAXbOo4h1yCyYgUKdRPc6ZtF33h5xJMrC
	GKLSPNXN0mjsTpYMBQ0RVRGQw4kxga6SxwWurxTskE3jw1vDvm74mYomoyXPQLvr
	RIlz7zJoZ/VKugMmG0B3QpPrkJifi66BKHVFatWSvC+30df/LMEv2zv0HRGUv698
	to+9kngBJZF4rJgK6MDk0r54H70ClJj/ryyuZOE0nbyvFmX8AbgVk05SuRWPc8fw
	gM+JDUiD1DZU1GteAxp6bFBau6YsfMepThmivuLpCrc2U4XgI6090vVJfoyXcluK
	5ake3w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43gxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 04:15:16 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so1095474a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797999316; x=1798604116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=;
        b=MdFNMhgwRMKZrVhgzs4BH3RPBj6ohsAabaGgpx8j7kB0fZzudKi73tUaa364whrlny
         nkqgRiI+TMwbd7e8mf5IPhgGod+YrmJNhGncsY/yRkjdjRoDHe2HjphjcwvWa1f2a1ev
         voc7wR3K8PivSMJSXqtKUyg1iOBIO/pwrQ6lktAr0d7CnKy1WseWLud8HAWHmoPWNUQ7
         SuztWdmjemBNNIy8E42J8p8ULQm+fFUxChc+WFtNnaF3NWrOKHXHOhwMRXF75AMIziKY
         uuhBgc3D7hxygTwibces49S45WAqIiYUaX51DA7LjNL8ayA1KZtMxihikkScetTKFiXA
         cCqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999316; x=1798604116;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=;
        b=t2ReH1A24bfhevBHojowpS7d7hz+ExIqhVR27qpkqshCnmkewRdelQnkXYd9hHfghe
         3cydMFEYAZkpzbeGoUq8WDZWW36P7Elkl0BGyJjEBC3LhCdKl+1Vi0q84znPQTv4ClAk
         9i2GmCWnMYT6w3q1t31GLBZj+HinZ05p40QLoPGSFE0G0Rr1X6HAlyzEH/31wGqiCNWG
         T0b2GxLxsI2rwF66GlgjZmyM0g7wpgNRK2/NmW4dpfnG/mfj9FCE5BDQRHo2+ASL31xj
         xlQunZnHdsrekHQXgkF8xBHsPvrYgCupEbzkj0QV8EXnZMCF3y+YJErtqIu3AR8Y5GlW
         IiNQ==
X-Gm-Message-State: AB4q+uELVwfXPK3j61svGgxHGMg6OsJI+EwkeZBLZ1Jd3rAo4J5D24pJ
	fIPGAbs9JI28PyNaTSFbpZ7nY1NwJ2mNKIZmeozUE1paxUKJZL/V8amKk9+Op8dzoIq9RCqgINe
	KBBD/Ze9IIAIcrAygVa5tZDfd/azhx3U8HZ+23H1F4iQRgE3+hSneS8HHxX1ajLs63oCJ+MI25c
	/l
X-Gm-Gg: AZFdTZe5SYHoSoMcmQOtnypnoVc1RaNfEhmYyS9A6p7t9I5hPeddgUzoNNKyDXWjj1e
	UmSGf/P0s9NBKcuqm6cdA2IWEKeN4XHGlPimPF0H4s6V5Y9lQZ+UE+ZnLGW99lAcDPHdPhK1yYV
	KNJGPsGkHVWeeYDQsiXLUbSwnvTVNsRbtPHJKzZy1sjiIKgCME2Lne2CI4IB5SvC9ZiyfVkq92H
	FZtgcP7nu3j1ONKkB1O20NMvnbqQMuD2Gpr4ap43+icfiejZ5yDRA+Dwnec14HIgYIO/XcOME+k
	agjDm3gsB6of3hSZSTYLu8DCt5Krx7W1wH2EdrI1e74y2oMiWLEI5mmXvvyQsXyu7xoSjvcq5C1
	lGCDRaYdtAsm2kBkH8O/JUuSBApahkRvbGd6bTl0sL1Dj9pOmnmCJnbXbTumFgCzziKx1YDLaBC
	JnuHAZEIkCcrGCJWwvF1IfR00NjBrkHDgl7jtkWWU7/yEc67Ku4KSMLA==
X-Received: by 2002:a17:90b:5906:b0:3bb:a74e:4ada with SMTP id 98e67ed59e1d1-3bbbb48b574mr3252192a91.18.1797999315896;
        Tue, 22 Dec 2026 20:15:15 -0800 (PST)
X-Received: by 2002:a17:90b:5906:b0:3bb:a74e:4ada with SMTP id 98e67ed59e1d1-3bbbb48b574mr3252171a91.18.1797999315304;
        Tue, 22 Dec 2026 20:15:15 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm3767305a91.13.2026.12.22.20.15.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:15:14 -0800 (PST)
Message-ID: <7d740b6c-702e-4bac-ab8c-d18cb8b56bb3@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 12:15:10 +0800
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
Subject: Re: [PATCH] cpufreq: qcom-hw: Fix reported frequency when not
 throttled
To: alexandre@rapaille.org, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RuP45gLYDl-VrVkj9iQLSM_hlsqVg-OD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNCBTYWx0ZWRfX68Gbm3z+G/O+
 psPSpenr78yOBZGghePBKZXd/spaUTUb0U13DuI8PkQjwYW4chTrLwfTy1fafaKeWmqMKrZTeVt
 4ZdaacF8qHoFfzG7gWxBqzjljvErEexTy3L99ZO6LmIWKKMU/EuIQvSQxsXx/HhoZQ6PRSe/NTB
 LRgHEHo/xPVg+gdWZWjWgORpciISO08P2hKQHmaG4FJnACgKo2IQNsuFfWmrVrygJ6OVGvjYCng
 RESZPbvcHr7oe24ZeOrhpsOxtjUg70qv4v5OXNyoaXI8Q7PED1/dVUH6xhJZmX91abPEHgvTKxD
 r5QOsEfHbU6T9r+jAMtel3l8UaKhyT9yVQCrNlIuw/WXMkQ23Rk9x60xXE5Y5GghC71ZTwPYCrz
 XhwEdFObPMlbpku6sZGJwmS4M0kTIA4wKY0NhAtI4ZovHXTy5EXK7t5qf77DdNpQrq0UPLDGO6g
 QScXlTIGuzLed4T2NAg==
X-Proofpoint-ORIG-GUID: RuP45gLYDl-VrVkj9iQLSM_hlsqVg-OD
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b4ad5 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=c92rfblmAAAA:8 a=MgSI7-dfAAAA:8
 a=i9GH1Hl0U41x7Qz8WR0A:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=NSBXpYc5yPYJEfE4eNgD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNCBTYWx0ZWRfX/1qq7reVsHvy
 5/4sQsjSEwmJtkxspzR+bQiFfkPjTKBe/WsGzkXgfr8LhoVgJhc4SqATPksqNaMykIUpIvLDoot
 V439P+7jhAdc4MQxO1LvVkHprpZWJn0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230014

On 12/22/2026 4:29 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <alexandre@rapaille.org>
> 
> On OSM, qcom_lmh_get_throttle_freq() returns the LMh limit. Without
> throttling that is above the highest OPP: QCM2290 always reports
> 2995200 kHz, with a maximum of 2016000.
> 
> Report the lower of the limit and the requested frequency. This reads
> freq_table, so set data->policy, used by the CPU clock, after it.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
> ---
> Tested on Arduino UNO Q (QCM2290): the reported frequency matches all 9
> OPPs. With lowered LMh thresholds and all CPUs busy it still drops, to
> 1574400. EPSS is unchanged and untested.
> 
> SDM712 reads the same 2995200:
> https://lore.kernel.org/r/20261213223553.616046-1-gabin278@gmail.com
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 17 +++++++++++++----
>   1 file changed, 13 insertions(+), 4 deletions(-)


Could you please check whether your patch conflicts with the following
tree?

https://git.kernel.org/pub/scm/linux/kernel/git/vireshk/pm.git/log/?h=cpufreq/arm/linux-next:

error: patch failed: drivers/cpufreq/qcom-cpufreq-hw.c:166
error: drivers/cpufreq/qcom-cpufreq-hw.c: patch does not apply



> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 2f731ec31774..d2aead3e1a40 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -166,16 +166,23 @@ static unsigned int qcom_cpufreq_get_freq(struct cpufreq_policy *policy)
>   static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
>   {
>   	struct qcom_cpufreq_data *data;
> +	unsigned int freq;
>   
>   	if (!policy)
>   		return 0;
>   
>   	data = policy->driver_data;
>   
> -	if (data->throttle_irq >= 0)
> -		return qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
> +	if (data->throttle_irq < 0)
> +		return qcom_cpufreq_get_freq(policy);
> +
> +	freq = qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
> +
> +	/* The OSM vote is a limit, above the highest OPP when not throttled */
> +	if (qcom_cpufreq.soc_data->reg_current_vote)
> +		freq = min(freq, qcom_cpufreq_get_freq(policy));

qcom_cpufreq_get_freq() only clamps the index to lut_max_entries - 1, so
if firmware leaves perf_state past CPUFREQ_TABLE_END the first ->get()
would return min(limit, 0) = 0 and cpufreq_online() would fail; would
min_not_zero() be worth using here, or is a valid index always
guaranteed at handoff?

>   
> -	return qcom_cpufreq_get_freq(policy);
> +	return freq;
>   }
>   
>   static unsigned int qcom_cpufreq_hw_get(unsigned int cpu)
> @@ -572,7 +579,6 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_policy *policy)
>   
>   	policy->driver_data = data;
>   	policy->dvfs_possible_from_any_cpu = true;
> -	data->policy = policy;
>   
>   	ret = qcom_cpufreq_hw_read_lut(cpu_dev, policy);
>   	if (ret) {
> @@ -580,6 +586,9 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_policy *policy)
>   		return ret;
>   	}
>   
> +	/* The CPU clock reads freq_table through this */
> +	data->policy = policy;

Is the data->policy move to avoid a NULL freq_table dereference from a
concurrent clk_get_rate() during ->init()? If so, could you add those
details to the changelog?

> +
>   	ret = dev_pm_opp_get_opp_count(cpu_dev);
>   	if (ret <= 0) {
>   		dev_err(cpu_dev, "Failed to add OPPs\n");
> 

Sashiko reported a memory ordering issue. Could you please check whether
this patch increases the risk of hitting it?

https://sashiko.dev/#/patchset/20261222-cpufreq-lmh-limit-v1-1-d9702a795417%40rapaille.org

> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261222-cpufreq-lmh-limit-d15093a22f8d
> 
> Best regards,
> --
> Alexandre Rapaille <alexandre@rapaille.org>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
