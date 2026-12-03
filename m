Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304863;
	b=34L4Bv7IRXi8+7jJE2Uy4hQQtuAfvoLnjCN4mFIJNbmuGPmPNGz4j1cdP5WWj1O+Rgr2
	 u8cFGpYdsTNcINHAmnLsCiMHWkRjpIuu5gVGKr0tNhS9Vn8Irjkl8Ed+bTspDu037CvFB
	 hfWyGaGKg6T6l48/hZerV87A9d86J43TWb0IYy2XPvz6IhTZuluuROrnOg5h5iYvW0ZXp
	 SEC7Ee6Iu4G4zhTi/K3aw7EPPLhDCJKBEres9kLgClzc3xXiJOE59rUuGz1Zadl2c7HWv
	 c6dg2EV5B/sCSlBp+7+iBuvfTDLMkivLUSo+2Wd+RCkMOyvMDBO2dUeHD6xKjazeiGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
	b=FfIMXQWpi85zVhtzjaU4v4lfWRQT4spWZ8IseNkN/j9HsV6vt3g0tWICkqMdMgLle4JJ
	 fPH2qKgs0prG04aTOklNKu4WTGk/gBEXNohTwi3C8/f/r+XZJmyVwXj/rGsR9YHToHZtp
	 X44zJ9OFOQZit7nm0FmUhpF2Ndf3RX8rO28YufbE9lInIr3xdQwUWK/Xuj+ML8OWmmeMx
	 zPkxlymhDi5K/70JH2zbrtr30OOt1YScg+ex7J4gaEtVn/RI/SJ/zXufQ1DRFI/fAbjTQ
	 QAjtSxVY5l9gb+hGdJLPkDq61INrH1UrxGxt0hiW3llDcmGUGzC1gjZjkXX0sFkSVRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DEF606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGeD91494689
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:34:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=; b=Cz0n2dKb8Epjlw86
	lRgvYhNM5V6Ywt4GV9lGwK8VHIrGWl522z3p4p0FpvC3Mw2h6qxEJ01yGVVlbvvT
	IbXY3sJ3QGoSa9Uvn6dSLlgNYPg2hOi6SVrd5wVez9WOdJg+EBu/t62IrwTQUU8j
	ALMeS3i9ep2V5zvkvtdrOAfDpuKUUNH8KkAqsVJIFz3HSn3+vnll1PXs921OW4Jq
	i0Vy5Hp8gjEleU6IGj7cB8EdTkOztJnTS155EQtBPdT41TM/AcfhmqWl0V6JQtqY
	kx4qWXMKiG5n/keXRP4rkZJ4Z4ElY6XZu23VZJnwaTxfSuAbXhM4P5h1Y9pBrZyD
	JOJ6EA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtqrt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:34:21 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecba171914so782864e0c.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304861; x=1796909661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=ghpgF99uS2W4o43kQI4qyeS7lgan7GbTZEKac/7AFlKhQFS+OGw1lIeMKJM+drFN1M
         216gVPNVlNFpscCs3N1epIaGJIXgVB63PtQZmd7lSsP+TH6fAoZMOocCW2mOpKpGA9sq
         GW2FCA68dtKntc3uZC8K2UDOPfsQlCynCMY8cNFvssCjjaqwBBGM27EIfFMgzyUcxWrm
         eX5P4UZKqGDpSQYaFAgpn5T+gwsOsRZD39pUJ1JbRAgU4w41cSHaLvzBkduLVICCOzxz
         I75jMt/OKwVIkr0ux5QeAo6hxb8zKarzSM1+O0X7J/tRYDnt7qq6bhanN3A7QoE4zNs4
         ZnNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304861; x=1796909661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=Gb6W5Q77v1T/VLEtJnfPsxUkBn+sLPd3PTSlkVJPCtW+YL80dJp4V2HkFqdw9gIc/D
         7eYwJtpiBhukvZfnsyOuN9ErIDTKzIgFkcImGsJlmHs3VQzbrTCAnq8Ai1zL0Vi982ZN
         KfaV52C4A9k2TqBDA3gQwdiIE5cLGQwuWnS+CzWT0iz0+LSQ74jxbDz+6obTpWTsiO1b
         m6wAqItmIwAkf+pUT/Tgh83C5O03avqz9wBPsKmBqzpfWkh5t3gq92ZwEJZuBdFMSfMf
         VTfqepxCve8MO6aTJ4xV4RFlk0ZGq1XNBYQibY/kqous9LwtmDxDoCdmdu2kFzgeb8oz
         fcEg==
X-Forwarded-Encrypted: i=1; AL+hErHY9ktFZ3uABPw99MaD5NVH2fOgg8B5d9k+Gy0g0K0FWIJ/Jzxdpvb9pvYj8gk+E9UBwl5Ds/mYxSP2edkQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+pu8yCJ5RpsxXW3zEJT+TgWlYB3AQHspsMaXWHgP2Wt35pZmLx
	hZrZDmCrPoYHuVVK8tTH3wwBTXzJPirNpSzuxIcr5TWecUIJE8GkOXdO/8TuFGYREdkCpJSyQJQ
	HUvMXumaz8BY6sAQlOdDDzMaB3VPSNxbX0F2Jl7fXPqrSaVgfjC8Ss4eIDrP9dnvHNEgO
X-Gm-Gg: AZFdTZfJrRwJXWefkz8A24QsXWHRP3ck5r83MgjBUeSSl8duN01OLQoqM0DSlkQxUy3
	D7aEUxrwkON3U+F1Lo3951dioxojhjKPrNlhbYgJi1ddAVnBs/cvkv+QmjzdcO3L2RvpZAkBlVM
	z2UfOhiV07g/e1HMn3ZA65cENaRTizNbCgWCFgRKn9O5dVmpZf3avxk3KkIr7yfFQfaSVXqSOMn
	H1LqXjAKUjpl8FaPvoc2ojCEoCKZDgG4lGeB8NB+z53OYuolfUwktKDjyhbA7C+UQaKjBoV7cbL
	xzcmsliEp8n8YR9SOSJmpsCSoQ2FhVj9ZQwl9pZVBraJsggrtIwi2Ou0HLBgMy5TmvbMYySearo
	YOTEz2pNSlatLCs3ZW/yNeBeJkznBB97Q8Y5BbOIMOHUKlsZxz32Znlz7F8Ho9VosbK0vuw==
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854559e0c.5.1796304860913;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854535e0c.5.1796304860386;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1466751666b.8.2026.12.03.05.34.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:19 -0800 (PST)
Message-ID: <0cd78822-ff7c-4e87-8c30-aa7cccb97f82@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:17 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm6150l: add LCDB regulators
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: oPQQIjZhcOnooGTjSszjaBkCG1IsOf2l
X-Proofpoint-GUID: oPQQIjZhcOnooGTjSszjaBkCG1IsOf2l
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b116fdd cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=nQxHGQTa9ctLxP4efbIA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX7G7xssAItTcv
 0WnRnzT4S5bYUYA1Ha/N1z+kMmN00WtPFm9kHJAvSqg6z161QOjzJoEj2S2Mua3yITzJC2NA3XC
 W7DY111DVnUIkKp305fpJ2flZ2owpcg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX3wrlh9hPpNFK
 yjU9ka/7O9Utd6kvfen83iKhXWl53IVZzAQfjU+gW1RZ4CAT/rytX7d4wnMCN2d9OTcSkXOjScw
 OvSlgi58c6RrEl5YKSHBGAjdWeR25BH6ljrSXvaDaKjuDIPICIN2V11YClMmenk4tJypSawmdpy
 rT6skU8X7ag/4onJC2PIa5x/+pQNi+EVZypHK1nWietUR1k0ortAnRnSwKz3wwfj+Dboycisep7
 qx9iL+lGii/3btMK7BrHUye2M8Tn2hA05OdOlCydrosZ585JDaiLxRqJwDeLW5TMGKaRAqfcgh/
 q0r8Un9RcWGGuWDM0zT6BS/67gpgYpz8Ocjf+i0jVMh1ElMI9hfL13OGhH9j8afdKZd2vZ4BNEN
 ArJ1T/WHV58hbvZ4usuDGTkfqwCq104hznUI3zSC9cQA2vTSxTk221f7z7dsDKeFkQR7JR2y9IX
 J53y81WDHnzIQSHMpjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Describe the LCDB block providing the LCD bias rails. Leave empty
> regulator nodes, forcing board files to provide correct voltage.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
