Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398678;
	b=z/8vuWbm9wQSor+i/8ZfpIgctphVWmufJLI/AC/Rfz2Ngrsf1Uze65yoo3F8ZQKU8Fcl
	 Q5caqm//Zr9p/0SIwFopHtpi6yrDWGlWP0d8uspT8/8L3ynHr6DARMmLyO83eFhcFwS3y
	 OMGQkC6b0z/+o/RKk5zU6n0OvbSjiFMwm0+hv5kuxR2Ci/OvTkJjHdrO8gYdWn5uoZD/r
	 7MxyTpBjGBCx/2PmjRP8xDiEq4P4jp+V9yCbdkjtarARpv9xPY+sch2BK+0apm5Ow6di+
	 /1uNhwMqe7CpUgiPMd3rsFU4G3GNQvUg7ox4vC76eGeq5kwCb/UpYqsYwcA8oBxAI/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
	b=MFy7AKjY8HaDpYHtMFbm9pjWlQrmcKeqaAGiQcI4R7M3gZRfbjJTGL3RkKrCFUv7VPyz
	 MNohLJY3Q7cfonen6mp2XdYC9bg7OYPdC1Vbb3Gv0pbTNtFEzGr2Yuc2o0GmEICSNAX/j
	 PxCb9i8xCUtAa4Tyss+6x+Qrf69x/2PtYmYOuI8SQ+67rmmTuEjGUvSAx4Pc/GYywOhUA
	 LgbTLAqPzu5wy4OsIYkwLASQB/SORpT95vfy8ExsJLolT1BItqNYclqsytPYMp24E45LN
	 /YO1/hr+ggYZMfsRlU8r82ocJTakHyx8Oai9uTZHdIRMXPB0JDlQxEi4oFQwMoYMmgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvmgvlhD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1TammJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE66606A332
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE66606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvmgvlhD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1TammJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQaS22248821
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 15:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=; b=ZvmgvlhDjfLwrtGt
	0QRHhoZ2hJGWiHAWnpN1jKfJ/EeN1i9f28nWIcLSDpaDkjdAyMhZJmsI7iGC2iPd
	yaY4XGCwjWIcTOk8n8sk6F2XGj3OMkDWPoWHCnhX7tOxmT/NDLKA79cjurHZqar7
	e1TNEeQ4yeeADcRuAqPOg2mRBOnHYCre2kxpZFG7ecBm5+nctF14YLrT3qxikVTt
	vMfA7HygRmNLMkyEIY/RkyJ02WnbLQ0QGxU/em9LN1B/LQ39EmRhzTbFsMrkicBo
	z/iTUgcYUIsKmvnqpr6B0nk2k560+EwA/YAInZVUvfGWXVjMjyyPMcHJX4J1Xyna
	fcm/LQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q1um4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:37:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so10459615ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796398676; x=1797003476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
        b=Lk1TammJ3P/SvVxsXLwZ6VmLm3QKAm0T4CUeYrYnDV9SpE2Uf6JBdZNDb1WTWKM+iQ
         APpaEzQGES+X6tJK/t0a8kFonkeOXHH7icWJ/0T6hQ01NVW6DpTCRVtjsuyTiDzavFj+
         lhC/aUaXlp1cpIk4YkChzkW+RCKyPXI9zSYTJ7Vl5KuDUsVhyPv8f9uCDVDRwIqTdhcO
         OvoRp4vvSst3dRtmjU85KjusgF/kjIkMGyWKf2lYgELAzrVLGqb+0RNIf83If3UakBL+
         43l4hFOiOJYwf3mAuLKDYyli6yEU/IMSoBHtdW8A4dOxDWT8ayE/515CgVgMZCbkgJP9
         ktbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398676; x=1797003476;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
        b=UAtHcVTZKFng1GRgUbeNmHpB+KRPnLMYU494kQhYCEnxa7G+X1exZzXCqxyrAupRpk
         JtvYCMqtIn/CEnVBmSZZYGbY1T6YNGY3LtrMy0bJgYYqoajUR0s3uE2Qx6louDkYiIE8
         DAdNAXWujQzvKkd9tQ9WNU29XrtoJNKr+ESVey9l1TdO/AFwvIWJ+23qd7+EEaliddRn
         kpKtZCDnzErkKL66ogUQJNY3enrgYKKZD/zrPrZHZfvi8zgMFtOa+Rk/pt5oz5T9ys9G
         0l9awDUDQYrHI2qswuGKnNTTxQgbj69Vks2JMQlFMVHs5dkcyrKIPl6dVhgza0hRjuIH
         EMBg==
X-Gm-Message-State: AB4q+uEC9wg2t/CEAc2fQE9kdyv8v+sf6LUhKhmliQnanNKur5Ri9unr
	63rGRzncVLgAd88XEOgOqbp7XpJTWQO5nlRCPr8q6Vv1v5DwyIUnr/7x92k6N34X45AN1BkMzfj
	L8rCAHoPfyDyRyH7B4HKgLjyRFsxKNuRx058uUoYQ4oxwiH7lpli2mVSwAcnYlOkteQf1
X-Gm-Gg: AZFdTZfoOZUEdF8nl9OxNkaDPRHh4wpCifgSd20u5ms+2z9skrfQiOZwhNnLLjpASrq
	YQBJdLkoqhNFVmJbZWAH5SlaCeqdN9waWho/Be6gJgg9E7QqA2DXMbYmkw8/dTh5VWQYisqakIH
	RYzrlVVmGFO5clAHr4Pt1jMmfdBExUWG3jyMjdxnGTa5JYi60vfRsMZtwpWBnFpKUfn7ELHJS73
	ZKJBQvEQvsvnzwDuVWlqTulk3XzacRHj3uWxzb4eIZV1wGOEPDRp3LC2jWTlwMzZHD16zrEPrYb
	t+F0IZSfmFCW0tWFbL9Fn435OgdXwRM5uVezG93o3usGfDvjUEnOZ81HHOOAR2yPkBTP8XBa1Td
	7yrDFLWlwe+ngGW9NCyFxkv23qc5Qok3q9nC2w3CrVc8bPvgu55A3sK+G1MX/sa8p4Q72GCq95X
	N7yQ==
X-Received: by 2002:a17:903:2305:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f1ba139e0amr23034875ad.15.1796398675668;
        Fri, 04 Dec 2026 07:37:55 -0800 (PST)
X-Received: by 2002:a17:903:2305:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f1ba139e0amr23034625ad.15.1796398675142;
        Fri, 04 Dec 2026 07:37:55 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm14549005ad.47.2026.12.04.07.37.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:37:54 -0800 (PST)
Message-ID: <717ef00c-e572-4d35-8139-d3688c69d323@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 21:07:50 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: shikra: Raise CPU critical trips
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX4Ti8wp8EJaiw
 JJzZEhk8jCz7XkiWKsCmuYg2v7iglMB3ScvfOWYV6aqQ7NWuwQllIU5coZXpQkrGtwK8ujnh9zR
 nA/QsGJhrGOU61tM7teaQMYwg0ptMr/8TAs9ex+BZ4JRKOBHo7F1B+jvPOcxAwP9hitSVt/Xr3X
 dbNELL2ujMpBsHUdUrISXYVb3PtZ+2xtNCZkJ5K4zG/Zbq2D9kxBrk8hMA5CetzQub7/8250rM2
 8nM4KFKIhwEPuznOvJwzEByjp+zwyAiyEvDo69VyuHDzD9+XstqTLjVxVHhLqRNf3h4Bn0uXv/H
 66ZjR4XEvtKNfVwb2iMTIDDL5mRKnLxWHrzJHpGg/VuY4No2LVJe441XC5Qgzhz8t7oOV+bdOPH
 Lb7iXUpbQrikDTza3fcZcHDZJjn7sGSvRBrWkX09DDEZQW8IDyGYBv2jRgxZoiUXvjMRC7JGaBm
 NphV7LFgL4AbtISVz9w==
X-Proofpoint-ORIG-GUID: 0h__UQjOZkVkXX8KHnep-Ka2LM9qH6UI
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12de54 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kiRkFaquz2CRADrz978A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX4GeHeExDZC6T
 aOJrf45ZPIQVSqnkrIX5uGhd8vunxSCpvTX1rBaCMHsVAm9/z5vMJ9O5PVcieipFvz2ipM25yzu
 2XALjnQ3ekyDK2kAL2k5VS4CnxfgYjs=
X-Proofpoint-GUID: 0h__UQjOZkVkXX8KHnep-Ka2LM9qH6UI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040062


On 10/25/2026 1:33 PM, Gaurav Kohli wrote:
> Shikra firmware starts CPU thermal mitigation at 115 C and also
> handles the 117 C threshold, while hardware shutdown is at 120 C. A
> Linux critical trip at 115 C overlaps the beginning of firmware
> mitigation and can shut the system down before firmware has had a
> chance to complete its thermal sequence.
> 
> Raise the CPU and CPUSS critical trips to 118 C instead. This keeps a
> Linux graceful shutdown path before the hardware cutoff while allowing
> the firmware mitigation range to run first. Leave the hot trips,
> non-CPU critical trips and GPUSS passive cooling map unchanged.
> 
> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> ---
> Changes in v2:
> - Move critical support at 118. (Abel)
> - Link to v1: https://lore.kernel.org/r/20260924-shikra_crit_trip-v1-1-730c48fa998e@oss.qualcomm.com
> ---
>   arch/arm64/boot/dts/qcom/shikra.dtsi | 14 +++++++-------
>   1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
> index c1f06f692f66..c4e1b78e2673 100644
> --- a/arch/arm64/boot/dts/qcom/shikra.dtsi
> +++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
> @@ -3756,7 +3756,7 @@ trip-point0 {
>   				};
>   
>   				cpu00-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3774,7 +3774,7 @@ trip-point0 {
>   				};
>   
>   				cpu01-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3792,7 +3792,7 @@ trip-point0 {
>   				};
>   
>   				cpu10-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3810,7 +3810,7 @@ trip-point0 {
>   				};
>   
>   				cpu11-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3828,7 +3828,7 @@ trip-point0 {
>   				};
>   
>   				cpuss0-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3968,7 +3968,7 @@ trip-point0 {
>   				};
>   
>   				cpu02-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3986,7 +3986,7 @@ trip-point0 {
>   				};
>   
>   				cpuss1-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> 
> ---
> base-commit: 3d7783543c2646af69ad65825e810060494bea21
> change-id: 20260924-shikra_crit_trip-7a11bbb66b71
> 

Gentle reminder for this change.

> Best regards,

