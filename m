Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131412;
	b=YkP2uv9VynLtteB5oF8Sh51sDk4zOcCmRDOi0RVLkWk4VU2ryfxRFscDya6DdMAgozS8
	 68ctPxT9HzM4l1si+q35mOTC3HzX5c18LmRKaqz/dV7BGvqhlzL9C8AKZIbzIDRKCuEhJ
	 LUwR+/O4lYY1F6iolQPg/tH9HSyEvdH9AzC98V0muwINmgUW1vAJTz/OuV9nF8Poi7Ve1
	 1v/ikQ+ZWGv2XBR2Zl8MTtHHcETviYeHm+HgJr+/nRG6vqIbqWAlrwWJj5+BYj5ullIMc
	 9KqpkoQWeqbmHa5Lj2I7rLF/jJknMFMqw0zsljdnMthBQ8oW8yhCylyTpxZD5kOGegg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=;
	b=srjuxQe/3eQupVGv/y9moeWj3I71+o9U8l7Z69GMkNAUVVGUjMya9svbGQfC+ebAvkNP
	 AUPGpGQ8Anvt/lbxnFWEi4rpuNF7yzsAsrdVRXfzflPbaMs6MSEjWwTYfUtVwxPOlIrVf
	 wSBBCzZ1mbGl1o6Aaw9oDNmMxRYcIyzF0By2ovaQAjs6rglEpLP+Anmt6RoYJ2BKOg5cN
	 aaYxItV2HGbBQRLCRpzw2/SsGgbJ2MFdO6fsIVbOMuuM9iDIhLSTSjwcJehbxG1o9VxO9
	 LR1GqRpUQgeagDHXwfbVJUVoOb7S7a+MBJHoL/9HMlbUfpghq0bB1Y2vw+xE/Q3t5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZaQFU4o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxtcExTS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B272C606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B272C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZaQFU4o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxtcExTS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1jeh1301728
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=; b=RZaQFU4o0UVvLUsu
	mVP/dPHMOeEAvizVJepjrhrxGztl4SXS7bIp7MsMkNQJQX+yv4+0loMQFefKCVPy
	OA5xNe5QO/VMLSktujeAgU8v1JZDjcN7P1N0v5HafPjqDczF5NxgQiDcMrYzA4vl
	NVdYXSJkaj84uguhHYLeLJjYBF56MuQ6lOgcSv3d7dPM9dqAjALjTL8TtyHpde9S
	Ej1aIsz8kktEdFOGgYP0zUGUpTMqrs2tsu4IichOy0QgqYWNxCvVRE7J4Qnvka9m
	IZx8wNviozWHqLVSqnKhKOm7mOgPl6MTmwAWb9ggQmVWmQYtJjo5lmKweHZ7OUzd
	9rzx9Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21kxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:23:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso12980411cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131410; x=1796736210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=;
        b=WxtcExTSxyfD0DCjtPAOrycaZ4alHzhiFL9+Iq5DDr8ZoVETV7mtMo8hNf90NIFqsr
         5+HSBbC3WIV0vyW17ZoTth+WoljwC4wDKA2t+8cz7LAT1kbZy3ExLfNkpIGSKYJV8v2x
         i5QE9U6gyklOZWt/VIZerbvP1D3eq5JxNLVIhhvfasBIRB2UiUdNFiB5Uf8O3fn/D0Gz
         rHAwNtv8HVwA0WCuxRDW1K6fhaNMrNFELQN1WpAA64CwODj/0n7VS+KOLuNkjZj9liKM
         5UaGgCL8ZbVvhYYLf76oiqEfV7C/9KZfPeT4mwzyrFokko/Qx0rO85uh1V931wlX2fzm
         SW7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131410; x=1796736210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=;
        b=xv+kH4SP6dBUwXPhk3gSf+xxf/5ywpF1Dv0HgpVlsWly/2WloLdBnA/+UuGZy3n1QK
         vLuAY6X0DAzwyfQcxONa5CiOpm1mDGp6BJ21Y0asUZmRxZHoNWjfqMlmBt8Xe9qEo9Vz
         AozfX0F3Xzap+b0M7BAuRl8zPtszNXeo97WkyIUP+3PrdrUZSBiMJ5zitetWg88ICKX5
         /Uts56KkvKlfr9f60ST7YafnmUApW7cTEQKRUYk/0QOW6SGAdFH9Bk3kmGu1+YXZx/cA
         k4ASaGKNicT/8ixrVhR/gXVRNY/XWIseV+mrBOnkA3u9JKmm3h7S0iOr+LP0nybfNw5Z
         R3XA==
X-Forwarded-Encrypted: i=1; AL+hErE8q9CWILb+hhTdKU4FyOZ0jj0l2el8EEcEzU7Zr83Zu6tORMJQjuc+kgwxDgT9hRPvkx0S11LTyNHIwbY7@vger.kernel.org
X-Gm-Message-State: APuU4Z9yrEWHrtGsBE2fr/I/0H5PcsmRZ3TBMaaiOapnCxHAoOLd9qT1
	hAZGNhXEesHGoZQkdhJ09k9EhtX1GOJLi5Asr5m7URnqjYsRL7x+dyg0FhH34oakzACAMMYbIsS
	32XVnrNXUw/ZX0224aiV4ONbEansIXz4hYt23cmz/2ySadjqPoO5s/m7e5c0Aggq075Cd
X-Gm-Gg: AZFdTZeqqpcTCU7JAYxs+bifl4LqbW4E4SSJJCseTnYNxc7dVLn7ZlP3lvU7TXxXQwq
	4ztPbz612xYrvnklfhcC2l2DaF2kLvfLb49U6frP02IDkHUZ79Z0QSijdxYsnDpEFXOPKNxlOCE
	5Lx2+05vNoc9CT+Wt8Hfs7//lKu2UM+aaYFikwBW/9vJOgv+oiguPWYaN7UGa639mFHOS8kBsJ0
	e4pXPsGp9H4wp5oOP9TwkceoNml9HcjsvGaItvG3eHAOFJ5cJ+Ym3VKoAx9ihdUwhhU2kVTa90H
	5qE20QQ6HDFLdY+q969c+07Oyk+BMbJx/00oSoJv8PJ18dT98dd6Ehe2YXk8XweOaqF1MZzpi0E
	ttUbwR45an52IJQgGoF+tQBpilzTjjaI+j9YYJcxqsPQ/jFGt1tQDA44lcWRx9FUWn3Uyjg==
X-Received: by 2002:a05:622a:955:10b0:55c:395c:610 with SMTP id d75a77b69052e-55d76a7a5c2mr646489221cf.4.1796131410040;
        Tue, 01 Dec 2026 05:23:30 -0800 (PST)
X-Received: by 2002:a05:622a:955:10b0:55c:395c:610 with SMTP id d75a77b69052e-55d76a7a5c2mr646488661cf.4.1796131409419;
        Tue, 01 Dec 2026 05:23:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd081f29sm9002038e87.84.2026.12.01.05.23.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:23:28 -0800 (PST)
Message-ID: <687e27bb-f432-43d8-abd0-c5870a1c0a80@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:23:26 +0100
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
Subject: Re: [PATCH] irqchip/qcom-mpm: Fix potential stale power domain on
 probe failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, tglx@kernel.org
Cc: radu@rendec.net, shawn.guo@linaro.org, maz@kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eca52 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=JzrJ_Sg-2Mb9xXUzIV4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: xettadW3M-gpysStN3INdZzFBIyvwRAt
X-Proofpoint-ORIG-GUID: xettadW3M-gpysStN3INdZzFBIyvwRAt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX/Zo6rVAEWd+l
 wGZVo5ASulMkOMJKytXbj6PmZyKYc0XadaZwmZ2jvzRzUQWIvlmuOsanG4TrGiDoVftnrMDbL22
 edbBbj7gLwbCPhPjPRCgEi8MU2C2vTU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX8Gdysjfa6z5h
 Kc77GLc+27wO5Yt0ZGW9cL1XX5S4g9lpniz+zmKVv+plUk9tXCJ4OD1lR3LUlCgs3r+LOjX9M00
 IgPiJdKCPTh8gcKgWVyadEjQn9HM1OF10A2n6r+2lb6bjz/aYbCspD2aoQ4Qwf81/P2f6fFQjnE
 VV7cwJXzO4djHE7DWXhsFq984YbTX8jpowkVrmBCvajOWm641m+LzMg1BVWV+vTelG8LfXzTLJf
 GnseSjKx5Kbu6VEq3ZexxVFh3ZPw8WQNP7DHHek+HCa4Xuav/SaOpYcqkB67A2iBjAiX64ePQlV
 o3IO/dlUEUCP+iLwo64CQ0+52hZlsB8qFxHV3dpzttPKc76HiSbpA+mTUL2tsoX8kUrIlO0yN7R
 /CJMTLuGvcMJM9rZMHEETRgwZxv+Eiyi9zYbpuThE8dgJ/YyqZ2Ypxdkbl5VQd+NlHW2J6ec7QW
 3uWmuKoJ3Soxi+WeFZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:31 PM, Guangshuo Li wrote:
> Failures after registering the power-domain provider leave it pointing
> to managed storage that probe cleanup frees. The mailbox allocation
> failure also skips removing the domain itself.
> 
> Unregister the provider and remove the domain on these error paths.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: a6199bb514d8 ("irqchip: Add Qualcomm MPM controller driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
