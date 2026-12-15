Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326770;
	b=N5CZEF2f2WwYBel6LvAt5IZlHBLvYwRjyJLO0lDWu3L0YtyNM4ovjsI4kk8ljSHtYAov
	 yEBp5xX2H1Yv40FDxUnsO+jG0Hi1iMZiCMjvc0C1sm8y27yENv5c9MGVcIMj3b1UzcfRd
	 mwlGIa88X7u7qxLpjYbPda+maO47PJD+6+cHvjeij/VkbgiTCKgPP+bGdo/w7AGaHAmPy
	 RX5rsTKllR/HNoIJqnMnXveVodUnuPHmM42CvYM+dlXAe3Kr+2fuVzl/kGtqCC5J+kAxE
	 /GHPYxJy1bpe2oKazvJrqLTLcLyEQmWvStykqQbqTgAkxCpITVTWaNew0upltWdG0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
	b=Wo2Sd0MfiayqWu/396PlSStN72JByDvdeBQexYqNsXwoyXjumkZsmFp6A6Z/AOewGFl4
	 oXQYHXXPdy9E9g6FRNf0rdE7VXewhjREQ+fgMCw7VSUITdIbxZnEcd0LntJG5axzjEzXm
	 4pUXvtHX0v76lW4c8Li8jA5VluiJe9j3gRcmBebOeY2HGAcsHh9P9a9IrQQC+lTzpYAtA
	 Oo33ir/1lcmDIqmmvHFvWcGRWJSsscfpTK0GIC4wV/5FyaEQXhhzxxyujykq+vYCOFwsd
	 hCtDHBRwra2D14GzFrtdQXpk4v/ZpVPvqDs85t0dIZVgpqn9EU0r3snl8DV8zhBAZ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DCB606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DCB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96C5k2763029
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=; b=oDVtXbQeoM0oblOl
	hNn7CDwqGNcBWBteRISW+TiBJs6ItqIK5WT82wZa3Ryf/r2sWMmBtMxmUOnzeIRp
	Kb42b8FcrJUPWcdCmTSkLSmqO4UEyVo7UyFV2uMpDX3k9+isXekwhnuIFENpGBcl
	BUTK659c5MAPujyKTGxsKsw/3GVOYcuUbtIAJgQAdCAhy9716l6ZvpKeiEdA/WxN
	gU/98ymm5OeQRdIu0VcgZkqvuZr5fTdW37Pmt2uL5W4J/ht21xzhDAvrKCaS2357
	IYGIPJBpGbQkNW7v7qjW3MBk17ozraN0aBbKYv8VLXrAPCleLUsq5sddlVbOyrwM
	KFb9dA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5safjy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so565201cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326768; x=1797931568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=DcmToxpftiUs/lmQTNgiBt0P51dVXkpHQm4p5nVaX/hdMS9PXh4MaQyhHYRGsFATRR
         9Nv1qG+OcsFh0ry0r8Iz5QaXgzaj+/em1e4HcjzNQi0UHu7N58iohpiCwZtfpiGuTfLr
         o36dPFe9J6hm7NTWNemEujBKXxdRUiWTammozs/1VI/1bfN+fJqCvaMWb18gUqcMR1Ql
         ea+DPMXMSOr+iexzX8n/zW1X1sxtlWrdx5LH2+PVKOUu2ht4TOQZCtbHW/HEeqs0loPQ
         UUOpz4tMh7VrVzHXKywP11s/rsTBL4Qnaek1M5SumTtNPaS6wZOAyuGrxJ5CTN4Joe6F
         oO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326768; x=1797931568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=qh5f8SXc0/zAQcjMVvpemUycJdyntDAGGmF8etwDAmszDQ4N/A1tak5PkbL9ZulcN8
         qd/KnvxZ1Un1oQiOjLjXMSnHUuXhWySWZCKezHEswo0AiIbmmqG87fZNBw0nNJnO2gNS
         moNB0m9fmGccW4Z2+utxbWdeqMmeLSBU/0r7uKkzbchG+ECH/m4skWy/6kxcTkzGR0VG
         te/A4hi4Fk0jXjlz4j0hQ6X5uoq6KAxxTXo+TQGGjJ4w6PkL0YzqYz4YOS6ODp24QOm1
         2R+BWO5iVvgOjUS7ajFDy0CUdz0zvCzuWxSXn8OnlixZiK38qbpmdSK6aEnEwKZS3VBj
         JXmQ==
X-Forwarded-Encrypted: i=1; AL+hErHEXxxktYtM4FCLZoCQG3DKUt2c0pgYY+XQboCZiSpyJZwkik6sOrQuIWiOK0CY+4yy0hZBrDl0W49FNe4U@vger.kernel.org
X-Gm-Message-State: APuU4Z9UeEAxuJtfpcIrPnfcGIUOY9FfPRovFKCjxL6rtn7BqVdW62Qj
	LxwFXnaflsoSzZQMBuU4oQpK57RjUQp5iEN/XCaR0z7dESJ7AY6VUh4zZr4xSHW2myCyXV/v5QG
	sE9X8/XuL/6Rc7Jjr+6bTDOhJTALZAX3aOix2egiIv0CZLqA4V4vPK2yjrZbjrMWWr3UG
X-Gm-Gg: AZFdTZeBXiiwBG4IljF5B0mdnetF+rmEWS6fbmVIvaHP25ktDBdurH/ActCAbv7DX9z
	GPAtkj05rz5LWOyPdJdRdg6JB8CMHkJ5GF5Z+44jy/1fcICVgIqcQJZpnh0YkDSYduypfhZFazr
	dOJNPUYmxQYSYB6o1RoZq5eU1O46nk3DooLJmuaN+JiRKYHDIKnXDerygkYtIswLkhjWBactiFx
	A2MNiIdHJchDMevIPHtRGsjmokaLIxCDijHNlGecbDVPsKI+cVq4n1K+tCHwVSKMqD3r7pUqh7V
	lnUpQB/IsBhPc5hOVdXlkxEPCGGsIAEjVlOtzNyeQXZ8FqKEmTIs5LK1nODkidJQizBLrNyd3nZ
	On/DJ+qRqi1H3PTbA82urgIzdTc9gWBGDE4rT9bdsggig8z2OvsX5RKhvxIbM9So+MSiVP7Q=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461701cf.5.1797326767899;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461161cf.5.1797326767151;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:06 -0800 (PST)
Message-ID: <3911ea27-6e56-463c-9d91-08d316a45ebf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:04 +0100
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
Subject: Re: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4R4HamrA4vXq
 3VLijrbflz1wBZOUkyOtGxOxz1XDVTtQOUihEcy7B7iM+YFlTt6pNg4g6ybCdpGU2ULAqt0MKTB
 iCEDMXvrGptT2Jh98HEQZSfXQnBJXa4=
X-Proofpoint-GUID: 8ErnxG3-PQNWh28pMqS7imVv9qFSBDRb
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2107b0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=PRGuVaguvd1y0CeYFeAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 8ErnxG3-PQNWh28pMqS7imVv9qFSBDRb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX8NEa+1rLD+KE
 JW2jNo7t2DKmi4+ZZDDtQpuNHQr5dIXTfU5K+nlCnX3NOHeH0KmBMVP34gCdn5tW0++pLcWHoGY
 2GQOEYPAIPr+ZTNoftAIvQv1fcEU4quw9T1rxxJeTg2M3Lf17xMjRqaRt5t3L46P08lO0+MFPIK
 BlA8R5Vsj6eeu275r7JEfddyOyOoOqdst5d1euc8ewPNfkbLF5FEJrfT+kYUSk9Yh5ym8QPF4JA
 r5AvyDh3LRRrmlZ9dqkUfNlpApyKuqVdXgUF/+iGi++tZOsuFCDjR95dWTFz+Pg7QBJbu0U7yT7
 7kXZWTxG1QIi2c6k2LnTssByd+Ls4Qp9K/eoBMQGuwEu6hOqo3xg4LmK3pQXrZfOPTyhCLGGcsB
 XsO/EQm0rURRbS3A37a2/DQS+LERQwivJA/b89ay/DBrBbV50zqzy3dgmyM5EkhbcfmbViAEiXH
 hdEcGF6YjtaS/IE7kfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on SHIFT6mq (axolotl) with its battery NTC
> thermistor coefficients and populate charge termination current and JEITA
> temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
