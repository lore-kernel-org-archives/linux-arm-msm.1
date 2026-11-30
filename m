Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040853;
	b=UojRedWOfVvn9kHPZXWLQSydXfjaFCZAsfx6jAVGt1laFXUZqy/dyRb5z5qLBoOKCrrT
	 7ulc6So/NcwIUZ8FlDtyrsL0/gMHcaAQqSs9KwRuITpW22fL77J9oW/fxmxIKerjrxVQz
	 pob6/5qisUSRMIwo4BKb98wv1sjVLHwFhxraBHIMZHX6osjBsJ8Opr+PRWR0tTpb4o+gV
	 xQiFLdHnrqRSVxu+60YpfxKt4BWZKTV1VqqyPkLLwsF3UvHWcg1STJ0ZQ3ks4S1M23uHm
	 XQUVFH+CABPI/VNuOb+Kx9molIHzQfhyDDK7ZBuRaPXcWOjghn2UZnxaVWl42NAjdsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
	b=jCg9sInwaPKE4IN1kXo6Pvo9xUjnbqKsL4BhInOIpzxwzCDZDnpa+RQcFGEkosBV3Up2
	 dmwktR5TD4fzyhck2ydQQFIeVziA9ST1LU5TOfqAFyRwvOC7lB0o6zO7cbFd/6mWIqenp
	 hb7q1nDlp3J7QWuA8E1j001rIJfA0bjzOue+IqX/CBS/6AKGWmkpHbMdL3nnxVLp4e3gO
	 r+MAJy0R3oIOfqGM7MaEfPAMJSKwqTRPx6WXTwURc2WkwYfGtaTS0f/mkoyj/tirjEEMK
	 i+G9Rl+97dv9xfIYBqkQMctMtZSs8+MZyxIvqeAs9AGH2BlJGpZTaDklyJFPlSY8hbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DubQsx8/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4HO42Lc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55D6606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DubQsx8/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4HO42Lc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUC5C7F2955506
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=; b=DubQsx8/6MpTTGmA
	RfQOAuzalMmnLxxjDSkgJUKjNkmhvOHVd4x1Uu17MFe49Ipm+sNJlNPKSLvIS20g
	X9w5ptlXFH5fCNXrtMiEdZCEurAGeijzyvMPf/Z4onjcMa5qR11+Am4ghylDZh4J
	LNyixh9Xc/jEfjeLy8sQh8MJMBP9afyxd1mOiZl8h5YqBdOTrz8S7GAlUdQI4/+T
	qKy8bOAoYZREanPC3xcoKayE7YGoAothb3LlnU3RJwBHE8OltU92ynK5zvmI8U8o
	sdY2Ft3v6hrxyhUUsNEhu91QDvn+Y6qZmwV2lvoSAvqS5xbeMOXDSmSaQX0T91/b
	5VLwAA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud815c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee4ca14454so428098e0c.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040851; x=1796645651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
        b=W4HO42LcDSTx1RRYb6szuYpmck5H9TB1MCLDEvxBsHdx8S6n87nO0190J8UcJlc8qw
         hWnXz7ayV+EtRbA+Woj46wCgCSl7HM2eztDXD1nEQ7RF4NNrZgPpv0f1zyqpyHxKZE22
         pprqQ3C4xWcju1HDk41TSSQ2CGexrHXws2Us36X4tX7BntD623FiunQj+JV2InmkHDvi
         8J5o0cYs4oVk2GdjVP7J6HWNWmpWiO7oO2qN7T3Shwx1kupIYPkId0BbGsHIzuSBbIxr
         GhOVUWEx9hLcJusEuqGztgl+kEtJ0WX1oYyoLMc9pEXhu7PD10/kDOTHti12TICdEJVg
         pY6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040851; x=1796645651;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
        b=NpGiiHJYaPTlDsi3vdavdGjGVoUHbx31D/XqnTUoEYX4pshdR8VznE/Ihuwic1W/Rj
         7wA2L2XtYMfKCWiPVQridGHzvSLv0ZGDJGPa40PLMEe6RfU4ahntedz0SdpuHodwSAvq
         oSmOfXXu4y2cfhiMdfbutoRPnwsV8bEM/lf03TzllGiCB4ArEBnemc3r8RPVeoatRQqT
         zESHNt0Iy/fr9BkInsCXm5+t3PuESFLjy4KlM77PQshGpvgLhyMGkQh1SHvLa+SF7bSS
         ofLgfYs+qIIQOee8dmD2+o0ItSrnRrpo5EFNNU00PvP1gcrT2UUeYvFHZjVE3xo6s5fb
         rmnQ==
X-Forwarded-Encrypted: i=1; AL+hErF8UV81CBaphUebcAS/C9ovZyQjc+AHt6fgBee4xIB2GW+tQkaPwwQ61scv8g/fqX0cEQm91Iux+Gx6W7wt@vger.kernel.org
X-Gm-Message-State: APuU4Z/t4aGdvGuVTOSQ7LAFl7tsQxfBKNPdxeaBgQEHS+ZR1Qyv9Fk8
	BGmyrdJC0w/llx3HzXDKI/dt1ouYLCD9McMsU4W6FJIKnb2BfALuifwiqCcTYcZXjy5HU98s/m3
	7FWgt9+mJaqAxBzidXH3f/vSoKIKOV8CIaeW/r1+n21TDc75qb29QG+ieMZ5BF821dfpH
X-Gm-Gg: AZFdTZdr8cSJic7xMepIqEn9UNAb696bGjpi94xj+qebYP0pbNUJMK42r1JOJGiwTvQ
	Z1+EQowAaWNFceAP05nSTut2ubiopyGWOJwc19SUPjL1bjur+wvBZUZfwQbE75+QNovFoYwUHY2
	Zmz7D6Ych7fWTB6FK5VQoT0JLshq00moBJ9Q4S29S8xpi54nbtVG8n6weQiNNO5NQuecyVT6+9Q
	0/Ldio9Qb0GY1NIb2WS8jh2PzsGZyJuBynmTG1u4pGECtU/Yf7O+UB9xAbjUbPOrBOU37EgmFJ4
	ZP3s9wH7WKFr8Caq9CLwjtYcHB5nJIGigcUNFehGybEkXTnPyprLnwos5EJOfZ6bLBuW1w8mqIh
	qkmPE9umxkGA9ytVA2HlGrQgqAszbyqqAk2XfB0cukFKFlsupnDEADCoBQnNq7DsRtPk1fqg=
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22217351e0c.2.1796040850953;
        Mon, 30 Nov 2026 04:14:10 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22217294e0c.2.1796040850459;
        Mon, 30 Nov 2026 04:14:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6841asm1162584466b.24.2026.11.30.04.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:14:09 -0800 (PST)
Message-ID: <01b99f4a-9629-4ae4-8b07-43ef7dd36e66@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:14:06 +0100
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
Subject: Re: [PATCH v3 3/5] arm64: dts: qcom: nord-embedded: Raise i2c18 pad
 drive strength
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <20261111073121.3707030-4-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111073121.3707030-4-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfX3+Y1yd7+W4AG
 mIL1wymh0yR0+oc7wWyxZdLYJwjPgNTemICZofG/5j0tpXC9N5iBLIyud4HZw37IuLZX8I8Zfal
 9Qsjv5j+v967uDa5amEu3jpTAL+A9V4=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d6894 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=EM5pv7IvHfzd1M2C1YcA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfX8spFASJKDFZN
 qvT9/cDKb90v7k7nrzXMXkYPGDJppjtUIiCuMqgOIy/jZt80EzjFuYogNEirAF9eGAgwUFgGz01
 Y3QPzoyX/pqNITHW9ImZSSKFvalfTn3h17QRMa1K3m6mASLNyNcLpGtQhxicoc8am3bGvU9mTwu
 HvT0h/udPMwFDjdkWbADf+wintpOMW35OhlD0xufF9BbyivRCXSoacNncPUdMiX+MfsjnOY9PzK
 jRDljWXQXGDz7TietTYuRw30Lfjaz6eaWRPKo83FhSXYlFcYJ1skY3WjDI/jMpht5TqnGXSwJE9
 LfnJMM8MKsQTxvUFMDPS4KHW+/nHTVlta178Ea4WDKBjcES9pLn2FEEKU9u+tJr8f6D5IOKPYSW
 Z5qLdTDHOdScHB5JTOy5RngWUYANX1zJkN0//P3guoxmLSiPjkeTHfP/5ybjxh61psS31RnV2+n
 yIzB6sKwahr8Z2fQ3ng==
X-Proofpoint-GUID: 4-w58uxfFfPNC34cyrA6_W1BJRKAaQNh
X-Proofpoint-ORIG-GUID: 4-w58uxfFfPNC34cyrA6_W1BJRKAaQNh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300047

On 11/11/26 8:31 AM, Shawn Guo wrote:
> The i2c18 pins (gpio154/155) are configured for 2 mA. That is not
> enough on nord-ride-embedded, where i2c18 is the audio control bus
> carrying the TCA6408 expander, ADAU1979 ADC and PCM1681 DAC behind
> TXS0102 level shifters. Transfers intermittently fail with arbitration
> loss and unexpected start/stop conditions:
> 
>   geni_i2c 890000.i2c: Bus arbitration lost, clock line undriveable
>   geni_i2c 890000.i2c: Bus proto err, noisy/unexpected start/stop
>   adau1977 0-0031: probe with driver adau1977 failed with error -11
>   reg-fixed-voltage regulator-5p0-dac: setup of GPIO (default) failed: -11
> 
> The failure became much more frequent with commit 8cb5c17be3a2
> ("i2c: qcom-geni: Restore the source-clock selection policy"), which
> moves the i2c18 serial engine clock from 32 MHz to 19.2 MHz. That
> commit only changes how often the marginal signalling shows up:
> reverting it, or lowering the bus to 100 kHz, still leaves occasional
> failures in a codec unbind/bind loop. With 4 mA the loop passes
> reliably at either source clock rate.
> 
> nord-rrd uses the same level shifters and has not shown the failure
> at 2 mA, but that appears to be margin rather than a guarantee. Since
> this audio I2C arrangement is the reference design that customer
> boards will likely follow, raise the default in the shared dtsi
> instead of overriding it per board.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
