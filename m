Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639721;
	b=hpIg9Rg4aQKu727sxeoupNMZOi6OO5cakBYrctyV8t3UPilLnPRDpED1Vqjf/ZL6b617
	 bjIXbVGOI1IredfMhfAQgz16l/RhEjIJY0H9PoHhuDi1QXx5vDGy3OwhrhaHVuqCldSN6
	 AIMOeu7k5uDILRG3bswQx1dPhFbh5jnP8WMRbX4PsZNGFt8H3qJ3zxkTvVih5Bp0jGr3p
	 3wdpi3eqe453zuy1N99EGPjcE2JCXzGepf/QBJ9aRzM9z+aAvaIqxTAtxO13GhqaYIGTa
	 VvQ4VgPnfvpcGtejmdbUsAri+ovKqpHNUim9Wu/dHryY0jrHtE/FMUIerB7yfkWsmEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=;
	b=HMhjoSnbNe/jZPBzK2eH1V2R7I+jZT7axSAufxkgjV/BAB8Ed5d4D8VBloav1VC4sn4X
	 ZDH+x15jBR37j46fCqTRpEQkdQJ3ZdF1xBo1Lrojcm6AfN9W119R/etC4hgVH1Xraebdr
	 DOZ/DAdktgKhSrdXQFvOnALTC7V2pFpQZ0sB8TgcwPf4jqEpY1sbIWzqMxfXByNcWHp80
	 tiuu11w/vIZv6ryRuKdUB3LP8oIRGBUi+1XvwLHPZ6jQQyhYnxNjzpQuXHrOtxX5M9/KM
	 uFKJsR4h6MnnIlN1UFnGo8BYtZr9CqIqoLZwr+9y6TM+IwFg4IR2CbRfjWUq/bgRGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPZER3Mh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e5gE9bmR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420AE606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420AE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPZER3Mh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e5gE9bmR
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBwJ2404898
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:35:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=; b=RPZER3MhJzWLxNK6
	sBimeStWl63Mx7XVEmDLfB22q7zpsAbRaT8fmSCfeu+A9wVbg4Z3gAl+A3r1Pl3z
	j8EyPNrZFHlWiompdwGZVftwTvXb+cZF0CWb62f7ehcVTgqSYo5BjmAZ/kmi9YKK
	pxttivf5zJg37+BxFbNI9hKnsCJE85EWUQvDL4wD2S7NiqRE6wygJ0t73aempu+L
	OOQMkPacpCXS50pjTSRwsZSrVCD5m6rFQOlBYmaLTxkF8Z11S6fyzoZ/daqHmCqC
	0AFpDnlk6Bb68WY/RqQHwaVV/cvypCP/m6vdk1u23RUdhdcrKjqvj2tRSVecRf07
	gmF0+A==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sa44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:35:19 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92100ea3296so3685446d6.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639718; x=1797244518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=;
        b=e5gE9bmR5Xe+8exrMAmrB7A1pd3w1wgw4ydYIQfZ2W//EIoxH6Zum4s3JnlqvBlAuR
         /9H84egOjTH1/rcYh8wKgFSe0uupbbO2S4YbrUMYqf3BbrhVTdSdFBh4eASqdNRnBj/y
         4VHqF1CaknXbFJdjfqM0VwgKHvyV4M7prwv4xD9PCfzZXks7K00JtbaIBrtkRZ9LAsye
         4bQ27Wb4c3RKgroK2tdIA5m8cZFL7ae92zW2zJcqNbzTKj1iAPo7GZj1JLctMalV1dMS
         duNRzivPJ0YkSFo/FX2G24QbMQmh0Y1WM3nXejSYgIFtZNuGhjcwkX4I40nB7ry5wHnF
         5g3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639718; x=1797244518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=;
        b=MHOWKIcoba+jbzrCajJ6HysTNQdITlzYPZevwGd5HWFvswSKkFlBCtFmdrjmfyrgb6
         xjyNniZhXWzUjRch6b9CDkO7BrOyOdXc6umlS1fS823u53LGkkqPQygxlvJOOvoWMZvI
         APVn6Z+LpKrGEq8ZYGr9yTs8KgxsypFqlbnEfF3JcAFgAhpVe9OwMoPXCZs2IeAM3uY4
         plrDbcIqAkan3YQ0ljlh3p61W+6AgidOT8SiP6sx9Qem86KI8QAKVsy+fP4cXiO7wpf9
         CLP2aoq+TyjZlEX+mZcoZTG7wfsjREOcLe74AS9sij+/TT3f48Cy27cKOSKd6X34EWRw
         EoPQ==
X-Gm-Message-State: AB4q+uFpz+Aw7oq5kvMotmhB8fGix0F7tj66gEw+cKBDujX3Imv/1FBP
	V9VtcqUuub6pbvuP0ilDL4Oa0ezca+yqGD/5dRo6YWYUO1O9c+eqR0yo+71WSXtpAsgsPCTWWjc
	kk2M8NfZza0GZd5I3acBw5GjTvISba65Gj5rqWCPLOvLUBeDWM/uUAghJf4ABg6TZLovmIh9J7/
	Nz
X-Gm-Gg: AZFdTZc4dU+6A08417Z1fT8d91P/iWqO8AkkPfcyX25VqHXicudoRjU4X0pFu4CGLB+
	7gkd9fsuo8U37lPnl02mcbVjNB6RTtBTBqR8E1TPjQDKca+pFdnhExWkelKPavdHo2r1r+J2YtF
	jDaK9BqSC1CusdLaSkMb6wH79YDS11mCQ3Mjmw5bEGUsj5YTlqiHAMXLGpGe6SGolms6638NIVR
	dqV1RYxRQNTRX5Ry9XeHG1SYL8KamtRnz6i+1gOZHHkeO92WT9qZCb1UF3Is9LHunOULZ6D33qf
	7fFpg8FcLChB1UVs5i17RQWUwjx3fSkRLw5lQ6bGMuhCAA+pqiPnUTce8fynPJMvPPZDLnJA3rl
	oo0I3ovz0HpgHVFjQ8PtKAKC4ot4EelihP/IMFX2iTcR22DW78fAXYRXHUpWDkk0HKd35bA==
X-Received: by 2002:a05:6214:f6c:b0:91f:2208:b686 with SMTP id 6a1803df08f44-921eff14124mr151851476d6.5.1796639718431;
        Mon, 07 Dec 2026 02:35:18 -0800 (PST)
X-Received: by 2002:a05:6214:f6c:b0:91f:2208:b686 with SMTP id 6a1803df08f44-921eff14124mr151851136d6.5.1796639718051;
        Mon, 07 Dec 2026 02:35:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe56d8sm2854391a12.21.2026.12.07.02.35.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:16 -0800 (PST)
Message-ID: <4e054d40-e75c-41fa-b49a-cd3f0d485fcb@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:14 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: qcs8550-retroidpocket-nova: Enable
 panel
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-2-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-2-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxfMecTfH2idN
 EaQ8J+zFGCWTiWpM9qKpiRU90+W68F2bPD9diOSiMfFXuIL969Pf/aVfd6l4xoUdOi0V2VkeRLM
 K1LoNpowLXz/daWMtS6/PK+JkTeKgll5vrrLC0LZpWMVFEYGSyx3tPOK1XtAh3Qch/QAawq5ITi
 W7Zx6Wdefd4beh0r/6SOU+e5iLE3dFpTAld5YxPiGT5hkABLnrZeCuHNXq8NBkVy2knfAIJL8Vv
 BnuA5KIX4kY5BQWmyQHLrYOJNMLj41nqZFL38elc1T5h7NRrIG5hAtFmh3qgTJxsqMUb73w3uGZ
 45Y9uA/fOjqHxH1xwAfrDMIZ+4zHeECJKCIc38QQC2a+XQArWOIO0g681gee/f0h7bpQmoGIr5B
 8/etLXA1N0E8IEre/8PW02ibGE4ZFpluMFlU82igIjH8ZkpARfWUrkggHQjHD7Rhow3Y/++3FBr
 LNMyBObMhMLGvOwIL4g==
X-Proofpoint-ORIG-GUID: 5fl9hiy4D5PZlwpzBoWwzDaoW3V8SelJ
X-Proofpoint-GUID: 5fl9hiy4D5PZlwpzBoWwzDaoW3V8SelJ
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b168be7 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nzrgtnP3axMpPohIfhoA:9 a=QEXdDO2ut3YA:10
 a=J4saplWpJU0A:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX4S0Ffv+5k/k1
 7I53QYwlpYHrF3U9m2DW6a1Zdm4FwW5ztZnMujIUEU47dAXITjTzphyUAT1Ikfj2xPzmC0lDsoV
 RBifBirthACFShbLi7qmui3ivl/jbl0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This is supported by the Ilitek ili7836a driver.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
