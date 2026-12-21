Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832382;
	b=UwUvNFOav/CTbJqUriTzn6+mUWlGXCuTqnTe3hYO0fetb8/v2dc9ByDxFMGa+yUNaHXo
	 kB8ws5vgR95iQZyP83a6+kIug7na3x8TpxNhIY2XfjHeSJzflkPgQznCQ2fI6PAO+/yFX
	 8qpVUo9Jts7iYI33TIABxNUjogvSZwU+SkHmUryFRc0flJnyrJIxQ/d3ylq4OhinfnJoY
	 dHIyqD9uSoaYf4RtmqGr5hvBvtQ9mKGStNLV6nzFJTQa2wjQmLyQe41Qub8RUZnEKb+tr
	 qD9C70ECcONGy3ipve4IuMkdyoVHlzlldOTwN5ClcEScaNvEsE9JoK2+clQji0XyqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
	b=uzqqUBS0RrdeJZCh1dbA0ol/jpCzXO4UfaoDAxSfjT3ceFWJE4prKlNDpe3uSFhXnuyS
	 WH11uPdA+AJFMeB9MmSKJOTy11Cloh9HcUHAy5foYnvr+nzBiAdj9EHopIvYzALmqArcO
	 8BZ6nRWq+YmmFrYICHnLPXttBpkK3dxI5hXDciIFF277AaSozgio6k212LYFiNN29ZZ11
	 rC2p1TUmUiYeKlXRHT9B1h7z73UCbJEZt9i07DTNrLngth8b1TpBzHvRQAqm5gRpA9pzP
	 jIZiifxbiEBPjytKBUh1e0F6EifLrolpj3Bi1NZDuiIsPU5S+btkp+vN+T6Bk33SygA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N2stc2Nm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UU6CgM22;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1572F606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1572F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N2stc2Nm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UU6CgM22
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aQgv1414254
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:53:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=; b=N2stc2NmZQ0FNH5H
	Drulys9r2ZW9RLFnwCECSVjnV1JjnqzXIHcTPdXzJhi+ejjJ+WGtKSqcP4/uhFpq
	rCXzK4lf6GZ9OkTFQZHC4hCCsTSsvMuIQVN1iXRxjGX22eX7VqedOogiuyoFwSwz
	prj4DLat4haGXhvWluv2msGb0pvzaW6GX9YzqXn4xpNvUVUdzMWU5e3zRIDC0bba
	/tZjWil7Lxc3AbjtUuVcRrADt6PojQcxMtsWPhHD50+a7r6wEiI9zyH8lSTyH4bG
	TrudL2vvQVCykErS/mI8XRPCcoCZ5pxeKbeGoRSciqD3dKFmefWnkGsLdHfXqUuw
	9p1mSA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544v3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:53:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f712ccdbd2so6648675ad.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 21:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832380; x=1798437180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=UU6CgM22TQjs+MjZ1m+yO58/131/sljFMwODpx67NbUnPZvrfPyhpTmA4PkHlgwyJh
         qVP24s0blflEZhHbx0+i+fgNWzTtz+2lZnNNruPz75tw32hUCuIQv85fRdm7RhLnZbRp
         2ViJ47K0dJdl+5rKkTo2kJWiUQSYuKCxe/qBL9WJeP6L2hZMtFmjL5KpebLizwIfRVo1
         jluyzTEHvHjsd0w9b9kAy7jzKKe2Gs8A+XNhe9kMQrLtlkyWlDDjugRE+UOb9vG7z/cL
         4TZc8HJi7QE8zZQwnhj9ofFn5Wi9PaqBXVaaiRb22BZPUOdutQK31wJ8aoL9CpBkSHlR
         RaEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832380; x=1798437180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=j9mdPVqCIkschZBldmABV+aNH/S/k2NNg0OD/b5BiGCI1EHwYE9C8AM84aJK1vxLMq
         REfaVK2KunlOynbL4m+GI69HDI0OrpEn8Hkb+1TNqgoLZYWHcwzn93r+dkfS3AM08Oyn
         lKKt2csHWO0LUhvep9VVb001udmTCiuhhgOQHO0EkJpL17wxGUTTCx1nLFHQmRE2HzmR
         K3wPwz92BfaKaqJlwzHLNDun9VrGeggk9aJJuYYELRyenDlMgLtmOYgx502lkolkKQoz
         XLeOlFC0/VdgH4eH1LEzjXsfM3TBAph5pUlCi90w1riVnRCx2IBJuXeLYpcfuWBfC7Jt
         tN3w==
X-Gm-Message-State: AB4q+uElDM2rKY6q4O97jMaBvkTPlBRLbVkj8YNMgO2au/HCSPm0ajoF
	gDh2v1PXxZWgiOldlY1XmKGHKN+TPMfV0FgVi3YMzrw4lS0N2DNN9rZhw5lFbBKYEK8sRgTf09E
	6AGZ479BbfjKgb2S+HhJGN3/QRLjfOWk7aKqWX7IAD0p/3jm9L54SqFfdIUxvRufblCwn
X-Gm-Gg: AZFdTZcmiJqauvnUvAIdYPbqdE3nsBH5jOJEwVVhmWje0rZJvPiySBQHHbtNbuxSxqC
	DFkFaEB6aIhSomtbEBG727K13QPe8FD7TdV6RUtMJvpKBpmltZYvEDEH/XRnLLgOGymr8Wql/rd
	T5WjUNybat/WnMPXvlPT9ZD960pM/kouCDV+uioltIWDIZ8i1g+TVl5GPOBMLIfz1Ou0FqPBRdP
	eAVP6/kP7L5FJEcnkzT1W+1JjWMVqmoaPjrdAmNWek5RWTKxc0NEq5K8EylfktVfXMcQo6RWHC0
	mgipHjP9zKmIDsKrcID7WvKZ00o/MQ2VqYZ/eC0s0rJxirqyCrmRvSBSz4Jp6GBDhg6vOiL/GXC
	1KpvES/2eUl1pp5yCa52StVFerkQvGml2LU5hpzhakNZ3LzydssF1rXQLvpH2aJShUeQkvryMQN
	62dZQ75qVcHw==
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841745ad.59.1797832380397;
        Sun, 20 Dec 2026 21:53:00 -0800 (PST)
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841555ad.59.1797832379888;
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Received: from [10.218.2.197] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm29469695ad.33.2026.12.20.21.52.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Message-ID: <81bf0b76-65e1-4e53-b719-343b99bac0f9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:22:52 +0530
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
Subject: Re: [PATCH v4 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm
 for RPM notification
To: Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-1-46ee87e22576@oss.qualcomm.com>
 <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Language: en-US
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
In-Reply-To: <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX+nDibzfjIgvq
 F7sPlJRkI8NMf/3SyDWiiAyNqtMrCnsEpRLxBBK90KPpTOKQuwGmS/9nGRdQv0wDug4K7H9/gJF
 uZnkZY02sIkIFOjmA4qxgy+Qrc20v5tmqfYszAjYYrZIUPvxVVJEcucBsg2NWnp8mm4xpcNUNur
 /yTfTrz9qR0DVyPCdtqvbbxDDCnVJPdTvGvGZEC/bdJgTQpyBhf8qlcE0YW4kl3EjBcEK6fzo93
 6sFF9AfmMYh3eNsUNWI74jBBPkPlmgbK3K68fPT2lBHwkUNtOO1kfUORyilLqhWFXfO1hT7E51f
 hPRpsXt6U2KepM9vOyTDFRgHHpFIhJdoUAa5rk9N6TvmOTDL7OGiVwlEdDZJSGb8YHa476aaZxj
 eQzfTgLJWUllapWh/MnrMYWMXdPoMNRopAug+OSXDRQDapAciHzYQ4upIgRFZmtoAp/DuDYEAE1
 2I1A64DLf6obbG/tyYA==
X-Proofpoint-ORIG-GUID: hZNjK08G5tZXUGMtp0jze-2CsgPN_XkX
X-Proofpoint-GUID: hZNjK08G5tZXUGMtp0jze-2CsgPN_XkX
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28bebd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=PQ0hFc4EjGqxCFXBQIEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfXyRuX9O1Dssw1
 dVnsJm3YMgbDJOo+JN586vqHHWCZ9LprkajJi9Ok2VI+7KSp3kck4K82v+ZYkWA0KTrOS8Y5D46
 GxvDtgdlJanwShn0pmihs1nOpmEatuQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016

On 30-11-2026 14:41, Maulik Shah wrote:
> [...]
> 
>> +
>> +static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
>> +{
>> +	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
>> +	int cpus_in_pm;
>> +
>> +	switch (action) {
>> +	case CPU_PM_ENTER:
> 
> 
> CPU's exit notification decrements cpus_in_pm without a matching entry, for the case when CPU is already in deeper idle
> state when the register for CPU PM callback happens via MPM irqchip.
> 
> To avoid this, one possible way is to have additional cpus_entered_pm, to track. 
> 
>                cpumask_set_cpu(cpu, &priv->cpus_entered_pm);
> 
Sorry for not replying earlier, I have taken these inputs and sent v5 for this series.

>> +		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
>> +		/*
>> +		 * NOTE: comments for num_online_cpus() point out that it's
>> +		 * only a snapshot so we need to be careful. It should be OK
>> +		 * for us to use, though.  It's important for us not to miss
>> +		 * if we're the last CPU going down so it would only be a
>> +		 * problem if a CPU went offline right after we did the check
>> +		 * AND that CPU was not idle AND that CPU was the last non-idle
>> +		 * CPU. That can't happen. CPUs would have to come out of idle
>> +		 * before the CPU could go offline.
>> +		 */
>> +		if (cpus_in_pm < num_online_cpus())
>> +			return NOTIFY_OK;
>> +		break;
>> +	case CPU_PM_ENTER_FAILED:
>> +	case CPU_PM_EXIT:
>> +		atomic_dec(&priv->cpus_in_pm);
>> +		return NOTIFY_OK;
> Decrement only if enter has tracked the CPU.
> 
>                /* A CPU may have entered idle before notifier registration. */
>                if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
>                        atomic_dec(&priv->cpus_in_pm);
> 
Implemented, please check the new revision of this series.

Thanks,
Sneh

