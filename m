Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327983;
	b=ldG9My2yA5BvycGT3+wcIEyL9Ay3TGW0IIBdd8YFBUI/s20kS/bO3jY5SIajlbRVsSDN
	 GfotwrHTH6/haY0VqKeVMwwgbE0vEWT2VOZep5f6eJ0zvpWZ3T8yW7sz6ckJigM5iv0qZ
	 V+RaAdDPT5pmNNnUNJdTFZcB6ITdippAfW4lpUGKNDdiv4tlHIIYGZD8K2O8gt/M5/CgG
	 DaqgKJR6Wlq2eRm/Y3TX+kUOpLwZyjeo1HgBktP/vhPBmrWo5OB5xoiDj7GX836qd1vOm
	 zZwhi/QFYnDbRtPeFHBHMw+XUpK19KlHUi14D9rfPIFz1r0oOcRZUdf/+0FkJGMnqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
	b=FCg1WDKPqy92LcrJq8NdXZFFdSyT0WtMawCEre14yze2yCfKYknJ2A0NrO4acP+jWZYe
	 OWGEh5DnJcgJJJDGuFeCj0Z8ZIMOCKHXJWCFYZdMcshp2hEN/UB5AunqEJWNYNWuysOvD
	 fO0bDIt/7M2NlFkbV3xvRZxrpoF85Bgemn2snlxj6yJVKIttpZCOCDyGUfnkN4i+nsvGC
	 VpcH0w9z8iof/b/+lOYwRLgEliPmzNdkgMCMvOHc2sE5+kgHMsGHquMNmjtQ3a0DdvCvj
	 /IYpcoiN6Mf6CVdVFcfSTSZLSQZnpbCo0D9PjoGLUk5QH0EdVg4sdfCTE5el38hNDfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2786606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2786606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tv5h1465469
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
	PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
	ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
	87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
	MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
	MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
	wMxdjg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy414vr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:46:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b08c7a969so14994285a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=Ly6YZoQnUYlPq5uT4ztlZaodZDgMt1A0ziUluJ6rOgIKc0yGfsy6mn9WLMj7y64Gsf
         zxy1xOZ3H7lfOmavvDotDRD1qEZXvKi9TuiThScR+MJSvDknOqBQHR/3ILbr6cDyVp3g
         w7PfFQffcZMB6Ax4IawOVf5YaTUvQB62twEP6Sc4uWUNq1HbsXGLVB1f/PWLuWMI6wZa
         HhAFe0COGf9/kT8nhHfckJl7oHmvcLg/OMutVGjqREinftHhe3bqXBtLTZXCGQX18ePn
         qhOJVYqjBX9EEX4Kdtuklt0uQNQkmMIYu8EmiG7lURxjuK2SDVM3ESwuyJb1hK0Dam8o
         8wlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327981; x=1797932781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=ZJO8sav8/v3WIRn38GuxmzPBjUSKZZnPpupJh4yYr3w2jPDSNcCVt4zQ9FqvBVlPTe
         ySqUIlRViZp7vycKabegWh2mcTdg74y2C4K3DYpvaX6+jrAM79/TB8fLa10985eKRMJ0
         6G9t+Tu4s4Y1vXeafz+/juUmLOyV2/jj9dag/tnmvUf9po+EABqvE9djzZrppfhK/O+9
         josQLlq70aa+xfPxPWCEF6COa8DnED1CFvTudcQmOCBDBWGKKoCVlQHm8xJBLtU/uAgQ
         WYgfvZ1jI6yZ2CK2DxzSu/iiKeNmJMbxycFB/lKXUPy+l1CelLQqM31NTtgugD2hOadf
         /weQ==
X-Forwarded-Encrypted: i=1; AL+hErEfzPU5k+hfJgCbTltA0QMqXE3PkrCgZm5DFbM0+7W0avO/G3fTnr4PpOjdgUwBz+ADi+x9iOqs6HcRWgbV@vger.kernel.org
X-Gm-Message-State: APuU4Z9bqMruSqyUJD93qa4jACBz83G3MpeQqqWlFgp3UXiWoqKzp3Sw
	Axr6PMVOhLQ5e7D1b5JMh1nZzPIxlB554dVXhkhgUCb9YNgtdQlI2wqSDpErBA7HQwx/3lawZKH
	JlUb2cDH8v+Wo1sO8VhKXp1mjZNj3nUA7Yw3oVNNXPuU+tiZmt/5I8MtHcJ/9mO+fpLh/
X-Gm-Gg: AZFdTZeD40KkNlCbY5+l0wBbjhfr3LtnDopnpnDWCZyAT7sGKocazxpyIArDMq6DY0y
	wqW/1r50beD30HgWsOc/GFKbvSDZEiZpdjKGmEGlbGJYBaoUeMr/PJJPgvzDxRL+Hg6jxa6cIU8
	vVB4S0LrOM/3br/08awYQX8XEbmjUuX5RlOHdc+HqqgttsL6ZF2EgmQIK11upCvHVSRiYW+k7jD
	/3/iUMADOGkFUdSUzGkSeyF5CqRNNKZOMmkRuOvYuK2vGAYZDQvO1VipnFSJWncm0h+tTa72mqf
	o/B3UxBhuWke6MWigc0MZIaYf5CZcHni9OVKCpY4f/TsYNZSh4J0VORKyzZXxrB+pQ1muhogguO
	I+L/UqfsZLA5LQGuomXYXmMZJklCvkdTp/i6Ky/I49yXxBWumNBxchG3aFkm+novhiA/+Gzw=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247868385a.1.1797327980813;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247865385a.1.1797327980254;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b210c6d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: 0cnZw5Hk_hGJssO4X181pulT3nZ1_gMq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXwxW9ChSxX6PU
 fMBKs7x7tmCvrknhyO2f0H3gOFj/EKT+CozBEncBP+vQqf4RdBoTwjUGpnrB8v8X/mXA8VrGHt6
 R8HOgGMv8IH5epchBzvmY6YrsgGrlukQ33nkerkeaEO0K9C/IQDGWOeKYSe3yW9ETErHS0NBJ3Q
 PeeS89OcERdNLPefP6WZdYKL+662ofiCTvbHV8gVdUYm+J/aRnAZpQazZ4VfYmtp7kaFd7dSpSo
 ER93KOBFMmrJZhSRFZbjCZUpUdzAcn4veVFvfMIEsPXdd03z+o0+rYzTCFan5JckX8I5Hw0yrhy
 IWIKfekez7WFS8h2Na6i3o762OjF1eaqSZo0Ar+NV4Nv4beAls216ETiKjx6ObW0ZB2Se3/IbYS
 T2Llr34ovx3DPPnwEssnMatGzqZMakS1Q20FLbbkk7Ropx6MWfe8GklKPm4dqQx2eZUSlXjaORG
 BkAgu4PIyNuL82ouCSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX4FNBIsnJf41q
 gvEjBKI/PvrKImLbZcx8hTCbqBRKTpsbsrltn17rMApb3tld/f9hyilUVXoHt507WTJt3uDHdqs
 9ALGeWm5pwqpx/f5hbn7pDpyFrDq/rU=
X-Proofpoint-GUID: 0cnZw5Hk_hGJssO4X181pulT3nZ1_gMq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad
