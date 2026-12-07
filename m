Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646420;
	b=1yeKOTsOPRURaUsGGZoejey/u/9dLpSR+jG2TyHc+Txk61/7teUGa/4jUyNStWFGboBs
	 6FIgUR4LZAvuI9xs1DRWrtF7jUBXUicA3hcCkSbsxeC5rlX+B9J5ors0M3zGLqvIlKYFG
	 V0gP857QH7+9RjSTWZzi/CBeVQGYbk2UH0oenH2NHBptKfhWzBaMxGNrjMMlH+aV9b7w+
	 7xnjG141BD6k6u5sQpq/y9I5OaXsGf7VpFfOYrvzsBi0x90A9JuV4G6+a4uX08NizyxSK
	 XGhPLkzRjkxa9eesNjUYQu5xi/czZKAL4hWCpX8VlFBK2PAl5rZ4MV5rDMqThci7tlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
	b=OyQt/msRxEjooh/OqGCczdPjQp5Dv3cZhsAKXNVQELHJGV1/BHak8nMH1LHPLZFkwhAR
	 Tcqjuha9BFYnolUtRzROMDrp7MOQiKjGPKQzxyQlf55OLlp5+9eUheIB68rVM8MSqamRC
	 8hX5+Mx7vefTJSQXE5wM4rF1It13dfrur6ivfP9+sH9DMPFUunyJsloSvLVIYO+uq5wjo
	 jGzj4T32Gzs92cjPX2sq+zN8oDAhbGXBkZT0AD+vS19prCdcBu+om/ryuJYgt5D5Y1Q24
	 3gLa3BW7CST8cbu0W6HUb9s62/u9f+jIO243LuzqxzUXDSRfd8WxT9amYGRaWGmBnxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcIy6m2k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVJOI5tu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA80606A686
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA80606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcIy6m2k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVJOI5tu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ArhSA3839617
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=; b=FcIy6m2kQM7DTU12
	MilUGcaYnRYq12jKBrybe2qA5VeHSgHXyMFd7fWRenc+TfwMcq1mbiNiX/FdVQCZ
	QhXF0Vnd9yS+RVM+NSQnF0tfZpPSxkr/LOHENyF+5bvpUudya3JmgBmQsEysfJVU
	tdtExjIpvmdxYHZG+78b7ZDGOC05D8mQ7q92QS2zVkxAgWDIIk5TDd0t94YGBQgm
	5lTFzspr0W0z1ZAqPILrMugp/QVgYhAUX7bUUNrL6Ael676LYtVm7v4i5QFVOoyJ
	QPQgmeC+NlCQdWWIMfKq/TAPcL2O1XID56Xw5JYbthCpMBJqP9v81cKKCDFZVLQe
	R0cZkw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8ax0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:26:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so6601691cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646417; x=1797251217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
        b=kVJOI5tuKby/u/XB8yW3JYaGnSl8exHvMMJL/GQlW2zDiZJJYHXdLHgqZ8gWs2ebyC
         q3bBBUjcpBdwkptJGGy8CUiGfVLshgI93PUvZPpQsNahOT0kKeRm84zlGzv3/kD91i2m
         8OtUEcS6id0r4qD+e3TUE+t1cWNUCslxtzddDhtT58fXMdrgIfL157uaoz3GXa5hweyr
         frZ70X8tFErDKcpnfBWyacZO0PqPumpkR5Czi2Q8QQRD1vpWJQmMChwyC9T5TPmqaaQ1
         DjepmHrlLXI7qcuoGszkiZjNpjklxdCuohNgpJStTLiHKgkiW41YRCW5lvTNrmRpSpWT
         wDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646417; x=1797251217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
        b=fDuNKbJAPWF6RZcawLycI8fXUN9BBp3S9RwMkx8n2HUU/CfqcPS6DzrDMXemR6RhQi
         6JNq4L3U8I26Mq37k58Fas2Ipnj+qhSDxAXZxLTFIZedOgv1OS371l3s16PFfa67Hoz8
         X28C3e5Jf0KOI3Sl2hrrteJhGqkOb1IesojD9j1lR6xME+JVAz1uo+4QgugExg9LL9OF
         Q/xgVSYdmpnF1iX4dE8qxYiy/37Nun+CVw6tB4ihC9RB0LNxUUO+KNGmrm9a/0BKFZL/
         A4eu1ah7HiYugIRlRf/MnJsCW22Dp1Hlt16Kcw8zJJ5ZkJ16MSNQVTr0k/GdW2dntgGG
         bVtw==
X-Forwarded-Encrypted: i=1; AL+hErF3HTPE3qs9v4B6lMoWKQeV9aTN8OWuDY8v1MtTUSnxW0b9PH5Tkj4hnoA+bs1s9Nrvq/ygq1wywr9QK+RX@vger.kernel.org
X-Gm-Message-State: APuU4Z8bm6TrE7IvSAq+NmIvZ+M342lMaC2rS7wHWI6j+YabshAAaQFl
	ORyZ3juGqVFO0QUX4WsbjhvH79zvTD4FaGEWEAObTdAnhyJGMWUsVwxT2uAEE2+xNMeGK4dZ8iM
	h3RlwDEK/e6gowZRadVG4kg/LPHWi0E2CgUrqHzmkjvJ5j1DSreBxFOiRz5FiSaOAzlTi
X-Gm-Gg: AZFdTZd5P1/3yKdclryOCysTc+fR9JK9Bq+JKNMnP2u6oc2DxLj4FB+gJUw/RFVGdTg
	X5Ca/CeF+fi18dWoh4WyY/hLMdTVcwQ4iN8bi/5FxPI/OpZPgScNCb/WkSJXhE42XPrTX04jbDE
	pAPQZoGT3Wd4x9TY52KLzRzym2RFCgbr0svpQsqoxsbSSNh9JrRyZFV1RZro/t/VO15V+A87uCI
	2klRkGHuCAgR9J0WYot3NSEVwKZFJ1IS6q2MHUzdev1PfJuRTLA3LyN+J+qNTjYiFsYI/F1BVDV
	j5tTk10VOFDmglYydjqjS7Qzepa5OXFEwdJZ82n1UQjOwo6GShuur6X3/1whDi4Qw0Yw0AlKj+t
	W15Pf0OrFhAJjOZyfakWI6nYd6o/Voiwqs/VaOjaD+xiebaKIXvPRjou9LRZ3/leAsxyCPw==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr104327361cf.2.1796646417062;
        Mon, 07 Dec 2026 04:26:57 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr104326881cf.2.1796646416324;
        Mon, 07 Dec 2026 04:26:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38049esm423491366b.19.2026.12.07.04.26.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:26:55 -0800 (PST)
Message-ID: <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:26:53 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfXwPQzEt/mKQs5
 AQCBAzrMniInf/wzNlE2qxDoyZHIn+t0o9o8H8bEw1amR887+QBLOeKL/9LElhllYOs98VLe/+V
 rmrQBi8WRLqsIo+wrYisUuWhnxJ/Du7O5ToLGcyf5bnvvIUREWlsVDxjIbjfKmouraXfokCNnHv
 zjLIes3/z8S86/FwlufhRb3YZEWlYthvwt9K4NhhnDXKUIK4uMgwp0dNX7/Qiw2KI0hxG6+IBzb
 WHuLLtrJiOZU5MGqB6gklbjQHtQ3s7QH54YLApGr6TSYpl8y2XVdalAkLkSqa/2JTglb2WHlMJ7
 j8iqQkOO6r1wu9z3OeOpRkKIu2NZ8epIeMEwkT3I/eCptFvUQluogPbhyulri5kVamUAS7Qz0nI
 vrihmnyg5N3McFzaSki7Adb/hBriQIgtwHKhmz6RUjT1SQFzTezAX8FstGFjg3Lng/4+6ArrsOy
 RlmblhrTjUBI4Epp99A==
X-Proofpoint-ORIG-GUID: q2Uw-dm37sIfaMer3-gLSeyAHKsToPWp
X-Proofpoint-GUID: q2Uw-dm37sIfaMer3-gLSeyAHKsToPWp
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16a612 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=IakulQSASaPAG_WkO5QA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX/ujpXhLiLVF+
 NK4f0vFdNv/TjvV62O2iBxnmG8sQtpAn6GPC3FXcy7Cx8TK/FLPcqjxU7WgDnp1qkKuo5ZLNQTv
 yZnsUL22BxbEn4CRTLVjH4W2irV1a2M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070039

On 12/6/26 8:30 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) node and default ipa_fw_mem
> reserved-memory region (0x98700000, 64 KiB) to sc8180x.dtsi with its
> register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states,
> qcom,gsi-loader, and IMEM sram reference.
> 
> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
> (matching the existing gpu_mem deletion).

Why though?

In parallel, I found that the GPU mem region should be the same too
(i.e. undeleted)

Konrad
