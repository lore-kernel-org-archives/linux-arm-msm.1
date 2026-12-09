Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811932;
	b=SCVkOTiXPJ+mD4GvWH1XVvZOKXWwBgW9umQl3VL0U3G/OY4kXs5n3w9LlsiJrCmMteCF
	 x5pY4BwO9Aj//MEAt9hC25p4A8XhQD63GCro96wimTtpJg25iK5jf7AXDlKMNB+KJvL3Y
	 JqROkptgeCz/WW4mgSOgZ0lJ2QCkCoIHrBFBvOHWp1gbEtsI1yNWEMFEW+LrxrUrKBwLy
	 ThZAq6vhG1jK6okwHFtGRi5mIGEoC1VIGHPRdjxgcXKqptxrUCsKoze/aMFETJn75R7cv
	 wjVNbQ2zvoUG/PAwg1/6R25EU5PHW94RpyX7uH3qpEe84WSWkl5Mz9WCbmMV8giVxFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
	b=bwbG+jeP5oNq1RxUHDbvsjiY0l4I/ex50l54ZuO/+jVH1fm6244yZJpzbPVZ/qv1nvX4
	 BhzxNWKWKWndHcwFbQW0890AWS+jXBTPJbj1g9avBOVJCN4677IIIloE0SPl4TR+6YXn6
	 HuVzks6wFT8NNtfyyr/+hPkUeA+X3olmLflCVGckalm7IsM1E2wAKYUUV39i2LhVmO3t7
	 ZVk37QT07WDE8FRzBxHGVC09THHRT3OcyyvyYUAiPS3LQM2IhOKOAvI97fZXIV05l27oN
	 uYNFH+/ZPw7bl7Sp3wxi/lKs/PN1Q/sQtlb38GqwD6FomtPbfNGzfN8PBm0bL7iPtMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXFkkkoy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEy8Mb4Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D16606A680
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D16606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXFkkkoy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEy8Mb4Q
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFww1011786
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=; b=fXFkkkoyAtJP4ZwW
	sEKl4reaXXk8KYt0OHQfeBVBwhVmFNZObnTZRLrAidXS9ZUWtYqTo+PA7rE+k6LF
	YBctDhV5Rx5mCGk5dUCyA6EOEZdX4ZHiLWyT9AYpe8+nvM6AG98nZNhf50ezbiVd
	piGpKNAOJREN+Ewoqt56ALlR5+UaN0AUb3lr3Mxu0pQMXBN14OJEg2vbL8x3w00L
	pP0WxKA6viVkVvyDjl6wpIEJhS1zcT+GN/nIf+XPhggaE1YV6eyOjzDU4Or96iqW
	wLGj2zOu1/GS14cc6u/Www07gPpJfDHoy49bGPuenUCM1VC/82jBJMHPBMBnokYp
	ToHXeQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresaxj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:25:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so1475591cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811931; x=1797416731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
        b=iEy8Mb4Q+ww7uE1AB78Duo80WMq0NukkQ3FBlfiIj3Xaxpb/H0d7aXaqP1ykDh6oBB
         3cMa8B5JMJN2U8DCh7bZJo4y7DO30udGN0axVGUMuydgqTm29S0VZGgTtsWKa7+9UZZp
         xrjGXRnNNP1jMhK3lkpqkLe3J62WsUmaJVOnaV4HFdotHouWvFK/ThvXs2AzaD0qPvnt
         cqVMureuZOw4lUU10YafqqbPJ29RwhtO0TTtL0Aw7z0QDtJDZbO6T5uZJKzUdD+nJ4Sm
         AJbDfq0tCz2E6feH/FaHv21S5TjZvzHig1pWo5OWLLvns5OJmu7RHJbRZs8cCSnNbzT3
         2KJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811931; x=1797416731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
        b=TH7ylprEb1N+yraJFitxC/iwGmQi6OOm/GfGsD8ChsuGB40bLvcyD59S55fDBim518
         /jEWCa+ek699Mv7CLb0GaL92hlAus0PVBfw8QgDEmfIre9Cv/BdOt09I7Mh+E9DL0xrB
         HY0LIKhcmBx0tp9FfsYCyGsEMYXTaz6Tt8Z9/3dqd6+0mwMOSZIeeLDV+tFagpTeYNu1
         MBuzp6H213Fzlq91tg2K/xF5iFxQ6jjxsw9UakcIm8GD0iGHixlsWIf75vuzyMPBEZsS
         XioN486DfNHznGe86xDFcsZbpn6zTvNLdkfvZTVnbtYtPvIoxPHruOnxPzhUwNDrJK+y
         6B7w==
X-Gm-Message-State: APuU4Z8H9FjCYJIVNsvT28F0vqal5f8azKcRUULU5H1Pt3A2H0HMfKNi
	BOcCjaNF+rgYTQHMh64Vfjz/ffHFKiNhEDzOVpppPD83NtXfBAg/9rHVx5lu2EK+NnI06+8Uiml
	tMm0nGNmSWJ/LuMIEDa/Lun72vVXhASR7Yq7QfblbXZ1WSMUU9qw3FWeQsd6OmdDicl/t
X-Gm-Gg: AZFdTZd29/LwsTxtDm+YxRFHpMET/R9S4U7EEPx9iBL9hNLy+WPUa8gdJsmx3snTCjU
	kuCGHhYVWUCZU75de7yJ3RkbSV59HgAGVr4AS7WIwWn4B9HQGdb3NN8lWZXRQy4e+YsdmGmDdeP
	bIOi2hSNHL+FbbidUU2gDEFArX/k3Wvu8xrZHSX+dnub251kMpwooZ0xvikszkRJvA3Ofk0qADO
	qZ4aN8UBydiwCocEh9qcVpjloMiGNfkI8NWR2PCHFY0HohKlFyeL/dNbwMiPRXyvvz2UGHUW16K
	LVVC1lxlhpN95fp0fdrPTm1totBoF4g//iaSz/RXK0bhjQq1rPOoQUOV8wjxll2pvQzVfTyMZNS
	A7sR3iocWRF23p37MSWtQMjwR1BpaQ8XYVU/WOpmm66jz3AkiASKSWjsQpsfo4+oqIwoXmQ==
X-Received: by 2002:a05:622a:6f0f:10b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e84fd30a1mr9093761cf.2.1796811930379;
        Wed, 09 Dec 2026 02:25:30 -0800 (PST)
X-Received: by 2002:a05:622a:6f0f:10b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e84fd30a1mr9093321cf.2.1796811929744;
        Wed, 09 Dec 2026 02:25:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6666fa30sm608920a12.31.2026.12.09.02.25.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:25:29 -0800 (PST)
Message-ID: <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:25:26 +0100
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX+DlhEwpP8gh5
 8ljX1sliVopUsoOcX1RSHCUSfrWHiwowtEIlpYD9Mmy5VaPxSxC8GTb4R0c62iUlHZZ0LOxL9yx
 l1fKknKZ4eQA0ekVDwRV3NPHyo+P/Jo=
X-Proofpoint-ORIG-GUID: Czo40W08Vqw6mpm4FtNk5lyLSSV7hx1z
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b192c9b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=9ed7VC2hMDD-m8O9muMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX2q8oKBbhexWp
 NJwpW+UuAqDwsTXCfFW286lbNehx3/6SHfaWHGlMnhoxpLIDrcNuMUyooiC7nbvxtECQtqJ4gup
 EnInwEO9gpsInhyt4ptCSxg+N4SXy6lre6RWn67miA3PXJ++ztUQzCvVT2M8jfdvZiHqoRaMQF9
 Wq9OxX36z82wswh/4PrLQTq/W4OfRDrb4zx0jf4SHCdFbJ8z+JfSQOs/yjYpBWFvAOeusWQfxXf
 gfb1/27fg8Yp28z4h49KvPK2XW2T0UJ/4vKSDSG7TC7ajxS1m9EJVUU0UDsYyNrO3OIrUwIOESh
 +TLT8zzZM5GiymrgJeDtMkL33QdwNkxgSXE0vgBI8X5ddGp38XIlsNgNYyc5z22oW8KYq7GsbjQ
 qIHq+MA6Caxi1ac9uc57EXRuAP/o4jlV/WfVrRL3/RjhVXQbUXCULBbO7CuTlt5NwJehbvWFIMB
 BBIIRJOKnvLT8LX/aPw==
X-Proofpoint-GUID: Czo40W08Vqw6mpm4FtNk5lyLSSV7hx1z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

On 12/6/26 12:56 PM, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
> based power monitoring and limiting capabilities for various power
> domains including System, SoC, CPU clusters, GPU, and various other
> subsystems.
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through powercap sysfs interfaces.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---

Sashiko has a number of comments

https://sashiko.dev/#/patchset/20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com

[...]
> +static void spel_system_pm_freeze(struct spel_system *sp)
> +{
> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
> +
> +		if (zone)
> +			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
> +	}
> +}
> +
> +static void spel_system_pm_restore(struct spel_system *sp)
> +{
> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
> +
> +		if (zone)
> +			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
> +	}
> +}
> +
> +static int spel_pm_freeze(struct device *dev)
> +{
> +	spel_system_pm_freeze(dev_get_drvdata(dev));

??? please don't create single-use functions 

But more importantly, you had a driver that was stuck in review
for a year, and you decided to increase the scope of it for no good
reason, only delaying it further.. I don't think we want hibernation
support until we get our feet under us

Konrad
