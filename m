Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586391;
	b=lpcMu7DGuDiQAqkqPOswdp/K7rKyL0dZkvEmi20dzVHFN4QBayoUX49G1mzbbDjK7rbZ
	 T9OLRmcrGhhShvwqqaGthrUkwmEyMB9IFL/HDGPVF5NSOEvdcYCB2u5VrSARPTC5FNOOB
	 jC75jInLvxd6MGvV/3ldh71xeHvMGXsMvKV+oFHGLaibE3zoT87aYnQZb17zOtn2mBRyM
	 0f2nHXr0QzzKD7TLt0kYjfwDJD0Evnc89UX77RdWulL0cPTEX+wVElSmWodb615x7TTNW
	 g6MzwKkPp9K59qOgZRM+ASYe/rtEJrKEqi+Si0CaaX2clDrjVMQpJgA1py20Lopp3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=;
	b=T9XI58SDY6MCadeCiDkuhh9mOFtHoao2WBPUx5oCcwvbTm/a0SqQFUFKADofaGV5uRCA
	 8+sbnJGkXqdiz1cEbLPv2viO/+t7fZYtdwK46JwvL4tarMiK9Icr4K03i+86UEzsIZfy7
	 BP3M3kCF+T+f0+z9DDE/29QH9A0ocFxr47qGmoJWPCUUU90PYSbYhsS4MoVXRuEk/9+Jo
	 aXpePA9huWnfNneP/fNv2F0XllfEhkUQI4/zGWo0S71i1LCuwMJVElBApqdEENR1aL7dk
	 ZkURKqYU07mUAHv/tAjJGAWcMTOy5lUswtH6crmCdQf3A7jpTeDJ6b75eH7JNMvRcQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hrI01jBZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PesmNm7T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D871606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D871606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hrI01jBZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PesmNm7T
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwwq1470340
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=; b=hrI01jBZ0T7bO9Wy
	iJy6111JKnqVzPUw4/L4lDPCVsX91BJcsRsIo+QEnY+r3LtZfC8Qh5gUTwAfgWaE
	d61oX6WvCvqmbiM2n1g1X5RezlbKA+mQ5I+A0/e12VbHkCWLSwjkFSAkrIRxv3qX
	RFrLp+OWVW2EdeeK5AvWM9rt+VmnF0NNXS/o0AG1wcRJLxyhxW0G+1lJr/oypnKd
	flFjx5aVjYi9dJZBYvPbgaBRGZ68zO697PN30iBcoEP1NDCkkN0oP0UPYYaLva3g
	pr0qa7FDSEFuquK8UwOj8dfwSeKHKaiWCtsyu5H/Z0tS5iPlmIKXxhbq8FuJkTTG
	zigh2Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59kn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:33:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53b32627eso26673565ad.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586389; x=1798191189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=;
        b=PesmNm7TTKTASK8aqVLxpbYAv3jinzTYHBE0y/ALOoBOebA0Wb+UU8BQ2vtkmx8ZQ8
         atR9TBLYYYW7fpuhVVf4Vo1coCeB/frrYMr8FcrpZA07FYI5p6Iqud2zztVz3JrME30y
         u4HN36OOtOxvtKUez/+EKFx2s7uU0xtc0ZsJTSMyEzhFXDiodBzvSBKT8/9a5Z2oqnZ2
         QEJYdAAFoB28UHQVfAEXR6YdmLFWHBimCiG7z8jPnkl2H5JzSejaRqHiPUBV95Bq1Yig
         sCt7pn6Rytxr2coL7oPK4UfCI9wphSvBmCjk7Zz6CXk0vuEmfDlyXD9vHVNbf9GjCh9q
         L9Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586389; x=1798191189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=;
        b=sSnP6LtO/QFlpyusgTiAk+eZT8YNLSWBekGnT1WQ4+7i6EYgOIP8jFfcah1gy36pBO
         uUf1CHfIKqLDH0UiZjDjZ+JBQdGhxDu5cvf27BIynha/LR3kASQa6EsHCQww6Upar7Jq
         vNVrjavcG90HYb5bPQJbEJ65bhkqqdR3fiZFdnV6JS38n9Ksb9MaaKFEbovZd1YO/L3r
         XaniFrhXwqMyN3ZzbcBMvrDW5zpZwemlMA/BnBGfa4nq5XhQmXFh1Dj/qVcjdSyDDiwU
         PQteN2NlnFW11FlR5TgPsLGt6SBy8MVssNkFJZupRJI14q8uwwd8SRK+kwcUwBRQXWEb
         k79g==
X-Gm-Message-State: AB4q+uH7V+HlIFtjpyrK0lsz8AALNTQQa0mnww1Wg0HP14sTRQFXu7F2
	YC31njAHKYppkis7t8VDYWg6XjwZKGHikenLwjkeZNuP6qi/K5kzRnVnm15l8wzh7qA72GEz6dO
	zlkFADk4e9cUd+pJFGr9vSpdmc0ohaY+Nf1yT1UGfd4S2YC0s0H7l5c9J50jx6J8vALsY
X-Gm-Gg: AZFdTZfYc2lHl3pI0Zp3SZD7gz4X+9t7gb1BZrETrn0tZnmzJfZnOUtbL075tg392lR
	DyxiA5LgD08M7vBkFi3n3wzwmqW2sKedurwXRQN4iWDBFX4HQvuVmGo4z5teTvVyF0Vra9MlTQA
	uTuRtC5KS5LHQeV6dd1mvt73Hv4d7b9sGmNk1SWjlb7/rKx9/utWw3W+uLQ/wFXMlBwBRgC+lap
	Qo8cYWJBL8fvz50PFkFUWbqFkn1ujsI/Xf+BPpjBObUl2ANKa6VjpdEMVWE8f2ZXEtF3uVxstFD
	yMXl8X5NzOM84zrGHcKco4jcs6BJ4t4ifyieFfb9fDQ2hYDCg9JN3GLj+5y853o92BqfhCHxrh7
	sENIZL1gQA7lzwF8ghkLO3kEHgqOWg1tVxt/sW9rkFSo0U6xR/RBMoOPO8NgWdyz/W8/tXuEQ2w
	gDV+B4zmM7hOOKGuZEJcd7++hVhYbRThsOX8Pm0C7x+oreHoWZCsNg4ZPjFzNIZgQoUvo73S13E
	AxT
X-Received: by 2002:a17:902:e54d:b0:2f5:65d5:8030 with SMTP id d9443c01a7336-2f565d58182mr21596275ad.32.1797586388815;
        Fri, 18 Dec 2026 01:33:08 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f5:65d5:8030 with SMTP id d9443c01a7336-2f565d58182mr21596085ad.32.1797586388356;
        Fri, 18 Dec 2026 01:33:08 -0800 (PST)
Received: from [10.79.117.70] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56697sm91256595ad.30.2026.12.18.01.33.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:33:08 -0800 (PST)
Message-ID: <7cd2f7bf-0fc4-4f72-b8c2-f92744721320@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:03:03 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-cqs-som: Add firmware-name to
 QUPv3 nodes
To: Xueyao An <xueyao.an@oss.qualcomm.com>, andersson@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, konradybcio@kernel.org,
        robh@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        abelvesa@kernel.org
References: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX2G0/I9+Yhi+a
 cMdy1TqND96h/trxC34fVuw6UHh7ZRRYWPClvL+IL8YVHrAIg/VnpBVVK73BWuMifoZO0I7EEXj
 MdUlqx4nyPwZd18pybGy7Ti6AuvmcViFNndHbwB5INP1BxcL2tqT0lnIkMRGqdulr1E3YlYTNfJ
 WzLVWXwGakWqFUJ3rKgsrg4bcIfa4Q139VspcElsY24WBPek2wYLyO6o/Fl3bfcf5wpAS7jjFSz
 FdkfSPKuHhqpTamHTMGYGXd/H4hC591eEejY+qOyx6vgdZHIwSkPDqpdR5miURdA0qOk6GaIVLF
 bqLqzMkH6Pec7kJzGEtRcJlAr8N7V3bMaR1NcGNMi9CA9xEa75Dfi2ZCNnqrPzxMjw5xBlABw7P
 pF5AGeWCQKBbxmf7detvo104zOqs04zDFoCqQDtARfVQ2pV/tFfrr2DO/+spvmOfBSpSCIgJkoN
 8GGGGuLovqFoiimxw/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX0BEW/b6K6hFb
 PFwOFHWblWhJs5R6UHiKTi6a/73i3ISevj6go9+mjYrCa7HLyMsM6JK12Z3Z2IOr+OeVaKnsUAh
 igRClnYSuVxLXZb0GGS5i0Cinuqh6W0=
X-Proofpoint-ORIG-GUID: YZfkoKJhUXFrxIUKLp3eEP0n4nwzzOZf
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24fdd5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=p2Cfwfr0kbKsI_I96uAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: YZfkoKJhUXFrxIUKLp3eEP0n4nwzzOZf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On 12/18/2026 2:55 PM, Xueyao An wrote:
> Traditionally, firmware loading for Serial Engines (SE) in the QUP hardware
> of Qualcomm SoCs has been managed by TrustZone (TZ). While this approach
> ensures secure SE assignment and access control, it limits flexibility for
> developers who need to enable various protocols on different SEs.
> 
> Add the firmware-name property to QUPv3 nodes in the device tree to enable
> firmware loading from the Linux environment. Handle SE assignments and
> access control permissions directly within Linux, removing the dependency
> on TrustZone.
> 
> Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi b/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
> index a378a500d9e0..e40250c5d071 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
> @@ -394,6 +394,18 @@ &remoteproc_cdsp {
>  	status = "okay";
>  };
>  
> +&qupv3_1 {
> +	firmware-name = "qcom/eliza/qupv3fw.elf";
> +
> +	status = "okay";
> +};
> +
> +&qupv3_2 {
> +	firmware-name = "qcom/eliza/qupv3fw.elf";
> +
> +	status = "okay";
> +};
> +
>  &tlmm {
>  	gpio-reserved-ranges = <20 4>,   /* NFC SPI */
>  			       <111 2>,  /* WCN UART1 */
> 
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-linux-next-a73a1a0ce925
> 
> Best regards,

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

