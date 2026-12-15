Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332172;
	b=xAIS2PLDQGfJMCjKbZOj8umXqqBAudrYWPrsHYFs14XkBlHyT5pUbiQ0WjJKc2/5u+N9
	 3A0WapV6WRt7ilg4QaGp3saiALUnQ48aPsMayZiU8CdJ5p/Zx/aARxo2f3JTWRC6OxCFZ
	 6Fk6hLa2Zx3hHN3UIXq7OwcQRwzcOk2bWInNUwZMU3vhCW0pj9XnsD/gt0HyyWh2VpMIG
	 3Lq7lM9bDOSHWFcxLfWDBFkx3Dvx0fJEbFIRuS9QUZWId30sbeuFC2hEzfLbeU7Z6QKVg
	 LfDNXcppJoK9QXy8egI5ZQ388swN8ZZcIrWwQknNuFOhYDHJT1awsBO/L26HvEFNPbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
	b=VXTdEZlgyU5ORFnpusdoAIRqlkI0wtQZgFrm7vaJChsCjzJAuELzFnIwdkgmZmG+94CY
	 6TQkkb56oHmLY2Q6QviO5TPXcuJTwvraNAV0AeEsx72/+V97J5d6e4O1lNOj9x1JRzWKO
	 06sXmPxlY2WE9wVtgRTwIijwmAqb3xXJpEICJqyjD+2Tcj+ZuM32pxV/Nayb611D6NRvQ
	 SnjF++BXgXyeyhb6o7S077HuiSI8SX6FVTVFJSiSb+lB2ur7YvCSkocgIbBxABHu+cSAe
	 FtBPDjSxbpMKwcHQ4GJhU3/TpeoXgcvXcz8lqtJhiaSMvXT4OtClVHlF1bIkBYX9QBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E79606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAcLCZ4029908
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=; b=pqX+odEMewbFhP4o
	uD7NXmEt/5SBgDR/JkJOa2Jl709JPhS8FRLNX18/JreQU3cF4fd25v/pp7yoqN5y
	2dYPN9ZTxJnJPOzaEFdCBoyPd2trtHxEelDyDOa+9xGXwfh5sdqJ+o9ia78lrTcB
	5mTOhhY/QNInMuHMmK8/HV+UfDCjiCVrnLIZWmaTK9wgNobpJEfMbyugnIgUJC3n
	0c7WE+BF3RCl0vfl1NMpwBzzaGtJzZsCcIqsI81H11NvnZT2R1oG7QuMAWBjK3fD
	e7WiPPE9ZXQ0aqcU4Xqgem06Q8UKuz9H80D/T4e3HJbjgaf0TeAJkI2prFOtOK7v
	skxtlQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09cu6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c4b74fe36so10146385a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332169; x=1797936969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=C7VgWnJUhjcY/FyGWk3yvDh3/c6Ktv83KvQf8SJx1I1TVMAs4wj3qJYOUEY0qxosuF
         bFbS+86uIIE/p+Cjfndmssnh7DBUFglIM7xOiRObS+X9PT6Lf8ZnwtGxhyLD1SII/aM2
         A2SEV3mcWzyIbctrFZxoh/Soo84IIegkmuzbfLaQNdJNogp/jkxeAfJCkY2cj36BUS1b
         q9SUxs+O2MLO3WKs9LG22MN/iulO9MpoJ9lltDtYK9hxFRpLB/nw/x6Gkni1LKTDoXep
         z+CzRLgL6TqvuFPPAJyasmd7PE+z5q+naZTugPKS8Rs5xZPvGmNvJC6dnHRoa7zrH1U8
         KLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332169; x=1797936969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=B73Y8jmE60KSpoPrswPG6Kkzu9DxDjy4Qhhu0saTOWpIoel7LBEniXg3ptshvz70IM
         j67z7HiYiFLlKvbS6Y02a+2Ci9dxcZWPRSLar/gMPAxBtzt2p9yGTXlGSE7HuTWpobWt
         NEHX0ukPqAheV6XB9Hu+P/jotLQQeK1j+L3gqH1W8ifEJvr28hGcEQRYe8wqywg1GGYl
         xlMr7ImiSe6Mns0cF6EhxQuONnH/q3OV0iDymUSVSAdgvGnurCxO4TkOAMWHGdIG6yrY
         TN9sLRY6aLW5C24i3Bc/1ccaDzYQiAY/30kiXu0QXOc+1Zn2ksXbIjlSjt3fHiZGvAYa
         VCfA==
X-Gm-Message-State: APuU4Z8pZ+34FffRX+X+zdrXCgjVlMe4cLm2wjgGAnLUDh12Oz/xpOwD
	GtalrGRqwT6Tsb4qAx+kVSJaf5RqxSjqqkGyc5GF7KiHNCkacBeL5+9eblbwHoc1rg3v0DTs32p
	Eg0GtJO4Lp+jWigaOYllTPAFGBVKB1cRFMyupMKoS8DbTGuPqaO2LCvl6Wd1+6uXWStYb
X-Gm-Gg: AZFdTZc86u2Ont/lI/Cvwas5fT9wb9quxHbBAm6cTn2zJSrKYiHjK91w33fJNXRScj7
	Wx6gDOmYOuBTJF1GYp4EzAMDCtz6IHMriZ4Ma70uHpMicWyI3wf3nJ6RfJhGjZU3nfPntN/W6Gk
	7aJZPRKKuRIxh0ICCl/DSvsQYqkhsFpQLomrOtPIPt/1/qDXwAq9lnLXFpX2JQvM/bbRqZoJiTS
	l0+CLDL8bPKtKUlp3OQiqrPsC9LTkkSnJQ3On0CLG7H8+gTuVBlcPw4HfgewtsjOqBJIK+FFIrR
	DplI5KwDWV9cDE+L0wuVsyLwlqPRXjFN5kJimhJq3NipYaZV05K5sx9htrQlaMQTGXfYeIUMDJ0
	Npbf4yYjr7FLqfYQRsmHzOsNzZd0GkkrYnwmaWbmUM5g9gmSF+fQjfNH7pd9/5hYC0M7Vowk=
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249344985a.1.1797332169116;
        Tue, 15 Dec 2026 02:56:09 -0800 (PST)
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249342485a.1.1797332168692;
        Tue, 15 Dec 2026 02:56:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28470sm557320a12.19.2026.12.15.02.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:56:07 -0800 (PST)
Message-ID: <a2a1279e-9ee3-439c-860d-8d46d3596342@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:56:05 +0100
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
Subject: Re: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX5hNazTL5M36Z
 gUZGLW06jn9itetr35BzhEUFW371LlTXZO42GPXLfT5jZ29QvALFJYNfo1NBe/W7194J6qaXyww
 DqHWwSMiR+F6Q7WRxdMz4cKhhHrm7plUpR5ixwfH/e29xiMp8wYLE4UKF/fNtIOhyIJh9MHgRf1
 J/HLnniSeKAOWgnU4Z5scHiwKoORQg8sT3KHLZG3EQkByFGgEyWQYL7l0GFnwxn5y1Xps8w1DSZ
 JOpI8d1uDy0JeJ4HElnQ25NLAoRH156QfYkJbKVkWZ+1bp/C46IfLyR+HJLss+VdONJJUE7NyRh
 oLmFPKw2RX+awqThmG0juXGrTgZ11lSIbt2wDamNP2FvPBA3BuceJbRjfXBbozbHIwHS3UgPjxG
 fjRg7y429P+8vPPSATy2wZezFo1kNPm4ggoBZwZSjFEVt1gn+gKiXToa6EpucAIgTdInkt7/UCB
 d6yN9DnY+hBuVjYsAug==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211cca cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=EuTBLmSbXJQZNHQ0zrEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX1R+KU9M5ybha
 vmGxA0smyXgzHiyhuwtwf0kJBh5iKokIm1a1FEmNPKttxvisGPUJ3zCrfzrskXBysd4yKZzemrd
 9ZG6HGriz3EBDb5DiJqzjvJzCIeafcA=
X-Proofpoint-ORIG-GUID: TBg7NzNVq9kqRmlNSbjCej0cBAenv6Sv
X-Proofpoint-GUID: TBg7NzNVq9kqRmlNSbjCej0cBAenv6Sv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Add the Ethernet controller node for the Talos SoC, along with its RGMII
> pin configuration.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Rebased onto talos.dtsi.
>  - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
