Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649455;
	b=3HTU4GNwdaxv2nziUPBZPbzLb1x604s98zNYLI0sCNULGY+nw7UkWIc5hUbo9DUx0X4u
	 pzmJJjNlBSK80vdGYGo6V71FyvtO96/3AphAQ4fI303t3NhAqv+0I6QWjyU2cNlSLo/os
	 Nr536oG00a3Sqp1FJ6DoCoME5v5zfkxkAvvT1CKPPwyrIudyB6XCKbS6UFLE84eNlEgnK
	 5vpHeSeRETsdtTHCSNjeTI4DCQ1EL9h8tJ2zNR3M+3i769aDStjeBTMnYCzF4S6SEbOmc
	 gRmMtq0fhR99kGyMQF57FDgXZSysq1r29kjeiBx7WDmiceca4pNHbWokbdY2NoLtRiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
	b=uLEPRZlYV/lf8uCtjHiEjMLyjQ/DatGzke8YpEPiowcmwPxxrTvh/DzcxuLS3kd9SxaS
	 /0mPAN0g/dKcwQw8GTQ7lcUz8BTcXAlXn3nUcp07tWP/380k9k8OErHIocL7X6qL98ACJ
	 BaUBIVpcZ9iLqRJyrygtSJgvfg7LhLgStJLm9bpzXQ2ebIY1uxAlmGhBMCkh7ONtpOV1P
	 M36lHgGL20p2yZCyaiuJz4QECpnnbv7DD1iLoUhA52Lq56XAdDnOP1Tkbm8BMPnQZ8iYE
	 ETzTyp0zc9fxB+x8mYicHN6pJj/2Amlsih/eKecDHmaopU5l9v3mNBtpjDnl4aTwHwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfdf+GjA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j/MnLfvR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1E9606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfdf+GjA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j/MnLfvR
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQEOs2404955
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 13:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=; b=Xfdf+GjAa4KlKhSg
	G8JAV6awuQssaWiTrOnIFuA/RAxHNsX6YPA4d87rBIScd6d4K8q0AhUfESC/dgYM
	RyELAzTEVyLCNmVDbSHxTmU3iqhyrFWy5v41lIncDRfSKpT0hVNVAtODgbGMfE7o
	tuMowSHvVb+e885SGF3sibGHNuxL35bYzertFhGGiBs4YOBtU0xqiEVcwJpVO0Pp
	9W6dUkMIDifKcyv83m+Tv9KQmeGtIzY/jniKQdpGaX9fUxtS4o7C0vxrnHbyPiKs
	nEvhLRmvaWYaaBKqA+aLS2QT8UNKCFt/bPQ9OyBCNNw5Hsbpa0gyD58GqWWSzAB8
	+OQyKA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sw17-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 13:17:33 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f15942731so54227241.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649452; x=1797254252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
        b=j/MnLfvRa0rbfaDnupp75qRaoD9ZuMyOPbTjn/pZHp3/00RJoVs+NGTU13MrQ3jGLU
         Nd/Y0NuctEGMy/apm2wpqgTcfFxfqKGPwP9nJviyVt7AOp34TAX4atPht3styaSnjEJA
         X+COVUFEiWlEKNIYruNs2a0dGM+L0XhDvTa5P0s1fgo+QyC/rP+bI9S19I34sCFm+o3h
         w7tJVYQldiVuW/vQwuZlfy5hePU/Glsq5Thm4ebOdRU5xYQlwGf/bZu7kJZhm8f7yHbK
         1OKseITaUYI95zjrAWli3uev7PN1BjVQ1dQzvTuKGjFfqgUHtk0zv/ykhfCAV82Sfeag
         X31w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649452; x=1797254252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
        b=Sap2ijpXLZLsV3Sq4VV5/onh0C6gBVb3ZWCCqlsy4g4gRutWTyFwCreaAT3T7b+i8Z
         ERX4WKBEpjqYarzEeJ8HmwDDqa6zPkZiSu5YcqJryGGc7XJD1YQ3xQRE4xiqfO0TFYgE
         mfcnGw4nMyKbDrZihejUseQr7MbMHlR5N5Z2gBgxppCnM/JfCqSFKvBg3bRivNZd47MR
         /ZBEpEl/THsXHU1608raBXfYgH+jYXECcySrI5+LX5LvvJeAYpcQLPevcKyDAACAxBoB
         mzwihDPKmLduN37CDOC1ala6zXhxxEAuzFIkQg0gqeyTGP3ydPbwb9QTqVaqpuVTSbup
         LWHA==
X-Forwarded-Encrypted: i=1; AL+hErGqfYcGjJ5YLlgZygI2D4xgdaWcemgM1JJDl9q3LUHMPpcjUOyWXy0dWN+ZmuOiz9xZb4fGQHHOSxVpECbE@vger.kernel.org
X-Gm-Message-State: AB4q+uFdSRKk9/igKY4sKx4kZp6dxDecqm+w/L70P+ms94Z/NOCyUV0O
	VpLWbRW5JZfVW8UAj8FfRXRJCPIWt+YxtJmi5w4cFpodJophzLVg//2YKdcz3OVcsZl5ffwRsfY
	TItGLM3PIyAl1xa5L9esIkldmCKnn9CNbuETc8Ct4ZMnVRiNPbXgQeeF8uX0iWHJi0VnG
X-Gm-Gg: AZFdTZdHIFReSZoP7hRMWULZqYmIeMSTnlWBGOg1eiPXLgcBE4oz2BkH+zauSD67Zms
	ZFGU/hjUX333qw8LCkU3HC4Wr7rj2kbMiZX/GXBgjyTrpSf6Jz2s6aWW1oM6T/BPbU4OVkJry4w
	VAn0ceRZO556khMT2Oar7GASGtSZXXHKP1c4vZg4uuB8xn/LJVaqGU5ShNq06FLf0tOd21DVDtY
	8PG5xQrBoKr+W9c4dSQifc8H9QQnh6JXmeuFM0WAif4VPwu4VB5sq9Ak8EjJ1PJoo+1BIZSvF9M
	0BAz8Plc19wLGIbVnnL69TOeu9uspNhvE5kdXsqC5do1eKHb7yMEaBs31NE95FUaB4VKWAs2Sw1
	5p5+hM4rW8tEDFEDsTPxkk0S4ETWYw4VQppztVMuJ9kRUrUUdzb1YRt4rVxq7e1JBlez+qA==
X-Received: by 2002:a05:6102:a18f:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db13e5be90mr1714176137.3.1796649452336;
        Mon, 07 Dec 2026 05:17:32 -0800 (PST)
X-Received: by 2002:a05:6102:a18f:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db13e5be90mr1714157137.3.1796649451874;
        Mon, 07 Dec 2026 05:17:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3f85sm3179873a12.4.2026.12.07.05.17.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:17:31 -0800 (PST)
Message-ID: <71707848-50f7-44f7-8a9c-7a16a8d294db@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:17:29 +0100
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
Subject: Re: [PATCH] clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register
 offsets
To: 0x200kb@gmail.com, Jerome Brunet <jbrunet+clk@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXwCqq5mzX88Lk
 1Krw6Z8CzSG2XtwB6/Sgh1I72GVYguq0AwD35HL78y4T1fL+UH7qmF2M92cbucu+XGnUrr4EAZx
 Ogqy4VNp0h7Msa68ozMvg9G/DIOQjpj3pTmRPAQh2w8OtGP1Xs9jQYpZfRFr4vJaNwsnyMPNdvk
 kUtILDvKV4eWIrjnTBD4+hHy4CN17u/Z5DAfLi74IUeWQVP/59QPrQn8d3NZAjQCFu/Fp8V8smp
 LnW5ILRHPBVuF2UcYW16wW2tt0GNPEcagFyvef1o6Gp2RkRqlAZohyJZ67uZBf4LHHdMmYQOp/v
 ZAy77l7HojfmGGpE6s97+JllsKBz99yD2ldKE5oLhu+4FedGkGgkWQjraJPGfZQG/Pj0f0i+qEh
 FoWvTym13BNGBo439/xfPg/kAcraQ13KCfN0bupQXn2VDw5nkfpwA/EKB2GJ1zbyrfH8OMG8FY+
 0kEP2i7Ndobe3LmEYVA==
X-Proofpoint-ORIG-GUID: 42bzGhGubNq8ubiBpeQcIx0TL3qGUEIy
X-Proofpoint-GUID: 42bzGhGubNq8ubiBpeQcIx0TL3qGUEIy
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16b1ed cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=--LMsirMEU9vzoA_lfwA:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX/tJkvcGStys4
 shmj1LP5nsCjVt0eWcn3VQCgmoAEVzIsV+KjyDQ7HQWL+1OJO7O3ZMwZBIL4qSdwSRXBT/4WaYO
 mv0QC6UDkyqJB41ux/gTI5tW5Ob0irs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070042

On 12/7/26 2:07 PM, Bin Kong via B4 Relay wrote:
> From: Bin Kong <0x200kb@gmail.com>
> 
> vfe_src declares an M/N counter (.mn) but omits .md_reg and sets .ns_reg
> to 0x0108. On MSM8960 MMCC, VFE_MD is located at offset 0x0108 and VFE_NS
> at offset 0x010c, so rate updates overwrite VFE_MD with NS fields and
> leave VFE_NS unprogrammed.
> 
> Set .ns_reg to 0x010c and .md_reg to 0x0108.
> 
> Tested on Nokia Lumia 1020 (MSM8960) while bringing up VFE33 camera
> capture; before this change vfe_src rate updates failed to program VFE_NS.
> 
> Fixes: 6d00b56fe8c6 ("clk: qcom: Add support for MSM8960's multimedia clock controller (MMCC)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
