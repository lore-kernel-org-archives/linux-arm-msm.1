Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645890;
	b=VQOGPfK51k7E4PTHyPNYyjFBfZhVccZ+JgHeklMvpLpB/to0tXxt5LtKB/DBLfMintzf
	 Sx0d9ruonuUCAgMCMsPDPjHfqvw0wim423d3uW5jNzaGQ9uqG8rrx8PD0q+KkKYYX9B24
	 NUUZr8IECSbWGlWYv6G8+dzxpfspCVgFrSf2A6Z7CTw9AWlL4kqTs9u0FXuuDHDMMY1uX
	 we7hrErxa3tlaVS/IPgBFbclDrq4GaWsOKfvO25b8JG2iNN17FcAoVQc9APbAsCBSAT0r
	 ip8Pj6C0BcoueUdol/yXpT5Y553gXAVF9vAoPkW0rOlYKWrdNgjAFER3LBCEnhmroPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
	b=Pf+ZCGgUfPzRIjqcdKuH4Q/9rojZVXE/gkwfgjHcHj4ESF0qcmxEQXyToZR6uzm+yY9O
	 c8RxU9vyJervi4/U1cFcqSpCITTPXktcsDnbAj69d3KwhoLhuSMUpKul0gIgZefPRHkdA
	 7uxDKQryHKTM+QjmcUfp95wvjc+r1vG46ea045u5oD1oKwxx7UMa04WZoEixS86CICyfo
	 wAcv+o9wovWqX3AvZ5k5zPSzSbK4wnrvfs8icyObrGrl6Zhf4OawXdwTrI/mzItHG9FM7
	 EwSoUTfkIU4bsmcPWk5MsUyU/FbbAuCX48nEk2uUCGmB37BoT5+fiYHoJi+4V8eMNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJDEbJL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0cliH0c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135A9606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJDEbJL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0cliH0c
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjRpT3090614
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=; b=eJDEbJL0NE25D+A4
	sApKWYqA0HIMchfBQ/V6yjQkEN6tO9O4piIiSNSjAwDWdcoPRgkpzlqnE1zqfAxA
	qjOjS/zjO+HK1EG+J73lS/XlpeliJHI1VJXe9ciUPY6rGNdcw3PX60vYohgnI346
	9DP2uFh/kgCcoFYJy7eyS6os30iAzAbnJPphX3wbMerbcWUO+U0AiLAQ8gRW5qt+
	ZAf2CtXOlAeziTUngqKLI6OMvi35uKS6ES6bHcfRJ7jZk3WmnDzvtnOYrWDqgIIz
	NDPRfsEmsq+q+10fezbfqDalLn7jg7in9+qdmM5BY9cXfc6+t7lZUeE+U0f1TEFx
	xgvmyg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaygbcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:18:07 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso5614021cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645886; x=1797250686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
        b=j0cliH0cgR/N1IbAAWjKNbSpZIyjv+93eck1xm6C2BbH5aQ3Ae1DeWZeXKHDUBsTed
         5n8mUFJKY+6EEckIiOPd/DZfIOJxCWbf2M1ESyPnvBJJEr6SDtpquHrGytW5G8qBzKtE
         a5rOEHSStV7MjnvUF/pxLhhZivAgVOk7Zb8g6zpudn96xJ3Lp+iEoXGoO6F01zkGwU36
         tNBcrOQ9WnuTUPJBNSYp0Bqept9xr4GCh+lXW5PGmxq78PUutNsF/QgXih4jB3bzwLm3
         kV1oBeT+vGyOECVnoBzx8k6kUjjNiDVhBUBPENcQ5VaCIsn5MLYA8oxpifHniyTSU5Rs
         WzfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645886; x=1797250686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
        b=P2TavyhacPW5qHK5QpNlx2FYlxcs9ezhwmdapsRMJftaLZa77GLGb38ZbJWowDW288
         e6L8YJgX5RECutsCWE3iKzo05aNONNT+CFD2m3iQFZTf1ueUFIYRe38hD7h2lPO7TUuN
         opBCXd7vel4T9EL6vYe8b//U/mzYw03G7awaaiVg36v/P628GsHYGGg95e5Gpfw/VYA1
         PZnLC3u00pKQY1F1CcusGIhNexvXpgWtNaose3F9CYNZBB7QCI/8/6r3+7hvCO8CyVZJ
         PFfaj4q57w7dilRjKflJsWLrOvdvFjo/vCMUUjtSGRyxJDRIsro3YR6+LVYBQ+OJ3ji2
         okDg==
X-Gm-Message-State: APuU4Z/aE7bx2y9AMiPVerp7nwo1d/+i42yXc6OJyjne3n26M1aQCv8n
	puJtB/wAqKV0Oqq0bPEP7f4Ftyac+smwpX9Kxn6POC056ADWZOFvAGHag8wCJwrEh2zJ7iUMiHD
	AS2zFTlcQnlPb1Aj+hp7EdQi4mO03J3PL8cWgPpFQiexBEwpSZzT5pWBlPPL3VvGbwXaKHOg4FY
	ts
X-Gm-Gg: AZFdTZcx0D+HJmSR3QgIHKNtGG39Ml+Ug5dSx5r9LOXLLI1hGWIPwxNdH8Sm1ckAF/S
	pWXqHzHdfZ7AcBhQwaw0QdoNErFK23e4jzea39yIG+mg+vWgUbWxpmQLeum9LQxJteeBmCIYsq1
	lDerWY4fQzLngPI2y3trzzVwYYnJv5/X5WcRhfpxX0TiG1Yz0ED8yhth5w0cvXp3FO1PJr//QOi
	b9MF0CKZUC3U1LRMY9U8bBTa3Z68ApPtQTKi5tRUHSMMTbjz5XA8I6u9OPafVCivK5YZBg3V6MC
	iI8DFVHWqy7DUFNR4MugnmkzJ4nFCe2/ZFjeL/2fEMsnyQpeWzQgY2PomszLqeHBcw7/YiR75ib
	D3EDvxU+/gROtOJOatgvze9GRCfJVd5FR4FY5UsFyXpJtzVVN5W3DSCmXJI2CsPJmkF2nNg==
X-Received: by 2002:ac8:6746:0:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e45fdddf3mr120790281cf.1.1796645886304;
        Mon, 07 Dec 2026 04:18:06 -0800 (PST)
X-Received: by 2002:ac8:6746:0:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e45fdddf3mr120789881cf.1.1796645885729;
        Mon, 07 Dec 2026 04:18:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd40sm424697566b.20.2026.12.07.04.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:18:05 -0800 (PST)
Message-ID: <4100c849-7533-4885-a9e1-12360e132dab@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:02 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen
 interrupt flags
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX15I54KLacQWP
 2mOud9/9iD6hssk0NWe6LE8tcqNV2ElAdKBgjSBh8fJpzz/hdrNndFDODNcdlW2W40I3YAdxTmP
 4X+OmeuqAkiFYKSSCTSxAnz396nYo312QbdjIsIZDzRZV9FW0kWLz5INWokdz1tDMbUlh4l0TXY
 EkLpqvmHZiyF9e45AEJLKK16nb2McZRjz+OTyHYf9tdoDBkP0UDUiE8U6jwNZllHgrxELJ7F5hq
 km2QWowHHCHBMsXqBp9nPZQ9a9NJCvrrqZoEQOIfuYX8ohc7ba27VypQArQVYeQ/UNpv3N0MyFK
 JDTCiPaM0VH55caO8ZidH8w4HMABmt7b+DxZxm3+MX9wuDxx65sN6aGxEbm/qGfOJ6nJ1z1Mtij
 Wo4GgAJTXvJS4ntklVX3drS/vtK2ALZyRzwRDdMfCQpxnbKZYlnCIf7yzpPbhY2A5yjVzVaK51b
 ZHboGCaEzchu5fYnZqg==
X-Proofpoint-GUID: H-zY2fucXfWaI4M1uUiCvR-3k-Ay4T5D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX2QbzPhAlfUPr
 C9NFAy+T30XdTj39y3vugb+MF5uVNRZ7Bvgb5JdARUQRcNtFVr9R2QQl5qlzWAnyh0Nbnqbi1k4
 nsmPvh48GKg7JT+IUKKfXbdTG1VSVWs=
X-Proofpoint-ORIG-GUID: H-zY2fucXfWaI4M1uUiCvR-3k-Ay4T5D
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16a3ff cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=ZEkBDfZtAAAA:8 a=y7z0p-OAobzuFpQvzpMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Interrupt flags 0x2008 looks like some downstream copy-paste, because
> generic GPIOLIB code, used by Qualcomm pin controller drivers, ignores
> flags outside of IRQ_TYPE_SENSE_MASK.  Probably the intention was to
> pass just 0x8, so IRQ_TYPE_LEVEL_LOW.
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Hm, other DTs generally set EDGE_FALLING

Konrad
