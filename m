Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543495;
	b=Q7pevSHSz7M0UILUQe+OD4dRoLsaPUNi3LUBtMwAFsQlEllPZ3tNOmwl4QyDQ+81ATrm
	 AqVXHoDdOr6kBk6T5oSVV29cyiE1SYXdC2HzQkUCOjCwi1kAT3EnnToqMITJ1syynkys3
	 +nq8sqlhfkns+UNtOlfNF977OfAOVFO3BQToqE3rh2yP54ushleorZgsALCEqLyhoydNB
	 nZDh7UawvYvxtRWIT6CWXSx0KK1KN+0EmTuDy/p48ar7BDXOwYLNGPgoQlg7ffB4mVoI8
	 ds5sYjKh0S8gdzfykTQalvHIWEYxLQ7ruM21aIv5ugR9VNeVjlqkipwYN3rYHcYC9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
	b=Cnjle+dY6wo4rk3sUcmJwzA9f1syjLj5P6pPrpSkjU/uqyfft4juBSce7atT97SBMMOp
	 qUCEUVtsiqSvhebqriRdujZbfSx01ZRLMGEeHWnzN4xxHdcUrbtM0bM6xxEpke8FeJgYy
	 Cip3djdQersqnfUPO8f2NJctCrOByQudtxEfUywGmLruLVEP89J+OoI9RQn3pOmhprWke
	 4QXO0Nl6cUTa2YhbqZ9D0yENcFIA37mXCRjxWld7fGSvFI2//aELNFiDk6Xr6Z5omLzID
	 7oDkz0lyJPQZO3Pi22b88GEmn1GIesY4ab5hAuudJIBybsmb7zwkepjVx8bXCWjPTpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXPXgL2g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIJ7Lb0j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F90606A693
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F90606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXPXgL2g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIJ7Lb0j
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBMNW81496088
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:24:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=; b=LXPXgL2gaD9drRiM
	+lmBex//9meZNGN4oh6Hej6cvJmD7b9jAIqArEWB/0buiQ5GgpWBGg8mAOHMhVji
	QXY+50bJU6b+FqvyKLBX1hHwWG7wgfZ3cGY3KXEYE9sawRIia5XbGCJPuxqOTBan
	i9FLtBmh5s1VfHYY8Kp49uS+lIojobZYn9f+gDh9mQOkMaOnbuBq09djTfAEdY0V
	SJsOV73VSALPTDtwZGKWtQ9JZOo0p/LzOFD/hp+bgSy5EbVy5O/3V8Z1W1F7yQ+Y
	IJl1MPLmJX1SOvU0ahmXEA0WnIztVU8Xkedvrk8Yn1eHWgaiB0V0F0UyTyI16Prq
	ffSu0Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttd3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:24:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso2542009a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543492; x=1799148292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
        b=hIJ7Lb0jiPihMikJBtiInWhOgJRiZ/npv40d7jDBE5oDe4T4ye6/51aAMRTwcw3MNS
         GXInurb25Zs/GmcjvOGRGcQvU2RNUvhn9uPoO+mZ46b//XhQdTqqbQeNkNXqc533U4x4
         iPIU5fQS8giic92aP2bPeoNP5XKIA3mN6KLl6R0SXFKa2yDx5eIus+KNYSKbMWR36ipY
         2Mj2mkEFYPHg8peWyaB5Uh0fHHt1rrL5/mBo6tzzMVPJs+ZsSSZNsyyUTH0sM2Bv7/CC
         eOoBv9UU+zKnWSnWRC9sm0oUffdEHkqavzi+QFzYZq7RZcJNlFBj2kmUTPro5w5LmkBH
         ntaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543492; x=1799148292;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
        b=Tgun7BV8AxhTwxGqkTewYKApFHo1xw6fVQNuUCKVl4sG+2Ira7abhLQbG9JrJCA/EL
         JqzuLt8afpIMz/h7UmJPvKCuT2FWZTdzvQf1K1UfIor8yYKi18S3TsOAOXbJMuB6pKU2
         3BJDtXMxYYCbaqxynhsIiN4PFQTQScXHlzaeXMAvURlRdQR0XSCS+YZ8VYv37kFspJ6L
         lnv5igoSExJR9vCHwxbRkGxtfrHSuz8zi9Am94vm5S+eHWpj4wSBAmvGuKQ1Z6zm0FqE
         95rT2DhJklArnlc5dipLZX9u/9Q2AnrQfEhZvxsMdZmglNKhG1/nEZa67+F5ZPRhSxhK
         fd0g==
X-Gm-Message-State: AB4q+uHVFEVsuJfl87eonoJmYa0t/Wpaos6Ta6VR59nw6mVQx0zCqXZ7
	wD+UxHU/ZGqY5Icg8BKGsjA1ARE4E7xRUrQU2w0dTthLf36H/GC03qxfLVLe/yXZjL2KCIYRm9f
	EB31ZafKNFGoqPlc2NxDBEfmO3kvEP6wb4QU28IO6TS/pl+R/E9WTsB/w7ZYPpqN5bjU0
X-Gm-Gg: AZFdTZfpwS5KNzQ7y7/UrfrEiMiDnpmCe45PJDVqpnZ+ZhNn7AMSLnHYgFuQF0G1gp8
	0tq6TDDVS2/vUZZiFNCkVM8bNjVVD4MjL2/T0rJgeivgmClhnVUX8QJsSo97zIJ4q6XPrp/+Uh7
	uZpZv1qtutlpSmFL0glS2WIYEHEmVIF5BTnwV6jUgomI2ZX+JOn1TcK0ZeYklc0o7qLolSuvGqG
	lvOa+x/oLsHryxYdqk8i+nwNqpX3hbADT83GSdBabmrxlk51UE1CqzqCTNMFB8yviQpZQz0OfR7
	1GSkv3ULs5p/9NNpZ7zEjVdgCw9O44DdW07FPqclJtmP6DNK8GxqNFI+Wr4hx8e40t36pfZZB9o
	UpF1jocMExuqK3nYBi211I18QNqxc26MAr0vb128Qg1xw5/ZdwwpDmfbiIGKhI7jP01Ikoyy7Fi
	YG53AAfPOfeueB1Q==
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr10100820a91.11.1798543492032;
        Tue, 29 Dec 2026 03:24:52 -0800 (PST)
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr10100804a91.11.1798543491541;
        Tue, 29 Dec 2026 03:24:51 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm22034846b3a.3.2026.12.29.03.24.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:24:51 -0800 (PST)
Message-ID: <6fb5bc9b-aa3c-4bf8-b38f-37591378c5ce@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:24:42 +0800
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
Subject: Re: [PATCH 04/14] cpufreq: qcom-cpufreq-hw: don't report boost
 fallbacks as HW pressure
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
        Mike Tipton
 <mike.tipton@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX99vCEzr+hVDH
 lG6fV+DawAwa0yXX1A/cmSOnd4eBcG7TVF6LnPMb6KiBqcSu76yaQ40ZSBKKYm3xTRtB+Ic/lXk
 C+lKwRwwNsL91YC1anH8YyisCihysts=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX7Ht4WT7lcbnV
 XRA79SgFA8Htj01YvueHhh4/HjPpJR7glun+luPxbjh3IZcc+6ysKz7dD7nHadZ9DmDG0dXmqYo
 rvaVyvjoDhr8Gywou/+dJh7MkW/FQBaiTn7hLd28pemRCNu6yNOs/0dxMbkqoFOw4G6GN7bhozj
 HEFLfo3gm7qn7WivbA76RDvy7lwDpYfB/EE1IHiztr4F91X7H7vVEFRwo3qGWlP61h3z4V5A0lK
 JuS/N/q1QEVM042PQS+h8D3IhpVnz89GjfKkaiPL+p08YIJ31Awsz9dUWKaBmlQFDf/+uAdKkWy
 A6csldXNwh+PcAJMw6qMa8+ZfV8Y8MjDJCyiaBG1LqtH7P/DFTQzL0jGOWEPDVqe1V8aPOu//zX
 /3MOBvcE5rB21YHRVDMyok4kX+a7E4UCSUdC3YhrNPEAjP+jCAqS0SJaWExEPzKFrtkZ2fzpth2
 LG/DrHapCi/M/zn8+rg==
X-Proofpoint-ORIG-GUID: 9xx9vPGAoLQZWTrbxLTYKybi_xWBQeB5
X-Proofpoint-GUID: 9xx9vPGAoLQZWTrbxLTYKybi_xWBQeB5
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b339885 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DlOzDobEmnzWI167SCEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The hardware grants boost frequencies only while their core-count
> conditions hold: on Qualcomm SM8550, CPU7 runs its 3187.2 MHz row only
> while CPUs 3-6 are idle and falls back to 2956.8 MHz otherwise. With
> boost enabled, the LMh polling loop treats such a fallback as
> throttling: it keeps polling and reports HW pressure, reducing the
> scheduler's view of the CPU capacity although nothing is thermally
> constrained.

Does this depend on Ananthu's "seed capacity_freq_ref with highest
available freq"[1]? Without it, capacity_freq_ref is the highest non
boost frequency, so topology_update_hw_pressure() already reports zero
pressure for the fallback.

[1] 
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com/

> 
> Apply HW pressure only when the frequency drops below the highest
> non-boost frequency.
> 
>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++++++-
>   1 file changed, 11 insertions(+), 1 deletion(-)
> 

> @@ -387,6 +394,9 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
>   		throttled_freq = policy->cpuinfo.max_freq;
>   		enable_irq(data->throttle_irq);
>   	} else {
> +		if (throttled_freq >= data->last_non_boost_freq)
> +			throttled_freq = policy->cpuinfo.max_freq;
> +
>   		mod_delayed_work(system_highpri_wq, &data->throttle_work,
>   				 msecs_to_jiffies(10));
>   	}

Shouldn't this also stop the 10 ms poll? Otherwise a multi-core load
keeps polling at 100 Hz for nothing, right?

It seems a real LMh cap at or above last_non_boost_freq looks the same
and gets hidden too. Does EPSS report the LMh limit separately?

> 


-- 
Thx and BRs,
Zhongqiu Han
