Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986795;
	b=ILe32iQix5IRjhcsuaT2semrfdAatue9rUChNMrJcn5u1k6THSN0Dlfl9Mt/kchGVlsP
	 83skm86luKaujakLCjgYWZAu+9ulOO6SESre1Ugnz1iLCKK5IWXgQqWKvnYbQmXSxP9C2
	 Q86a4+crTzxj2WLdmkic98YQ8Iqs37Ic/rCQ7QssWgO0J/cBJcLJ8Id2/tMFUIHycyQIV
	 RNyxpWO/y8lNndlNfVr/nztSTdmxXFa+SIC/AjDUQjMU6OKYct6hf4WvicaPaRFliOTR3
	 k/en+xEURJ7n3BAOlSPrG+h8n+aQRST2RuHV1cU0q7hiqiXXRO+hkRKXnqk8fg7+LcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
	b=DdDa/YU9lWH5miowY4dJC3CAEpFSio1b+Ru97Fbqt85WEn9IBJC6eX6QmawWpjHJ7aYk
	 b71DPaksTgonBA1F58h4BKuKrGRXQrWRsSEaOe0xTvKBDgwctml41K6IZyHWEvnsNJ5Yw
	 peYA1CXnf02L6JVg7cgwpldPLiLclk7CsccchajRhogQ2evlJ3sCbQ5jXLP7mFmYcvhdH
	 Qb2D0c6p2BUuCmSz0kxrlWuHgnRYzqyqnSa5JEjR/of51g1p9y8tJ8jY+bd8+uIlMgebr
	 SdIut0S04bXoNROQ2G/OufDCMbUZ4UdjeFDMWlyWcRtfQns8ONWyljgDYthcoGs7IHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F1D606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F1D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCYY3115204
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=; b=bxEZ1iNSGi4XmFVC
	nEyvcufsSS6M5JZ6MgQVMO2sBCzjPWlywZbysR5SeYaHIPV/NrHK9ZfkKzc70tbb
	Nd0ewtlI71dl5Snx9aWwuBy2xj/n85cADBrEmYzfv6LQrSgmTQBrTepUugbF5Yf7
	HyHnJnlA/PelhzplsmfBpxtkPndX3F/gbkxcfulL+t2imJNQidn6cRVmBlD081xh
	01IQ6igH5rUHXr4IKLy3WdKAzVZoxDehJ0t2LsU51mvyLckk028cygPyiXCiQK90
	7+UvFmGbBVXWSF4jwhxYJ69LfTQAFPx1Ce5t02svsRTG4Dsm8zB0AtSa4o8B8AfR
	WtvrHg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjq6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:59:53 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so2675831cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986793; x=1797591593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=LjmAtKwy6dIYHqh8qpVytIUhMMfRC3Znq4Vnw3ZSjNt1x7pUYcJ7LDz+z/aa9x42RB
         7JXsAOMuAQLyv7rUQ8ZFeYDAAeY+fjNOMdM1yKW3p3nVAauqBIzv/F1yy2DD+ZriIK1z
         OOaLbmtKodgu92TS5ueqKlQDuu3XXRbpA1BtdqSeL9qsUtlorjWXQndfj8HeZ7qcOcJ9
         LlyFOPtHBSC+btlV7pl88qs3S6MDIclwOn8aEsYunVPvmPlqfWQx7DU9Xi5oQfEbBaI7
         gu5cG3KRx7OjXavaKee/ksXh+62T2nd6FSCkTttknn3dEUphqyzBv+QlAucFKOgBPXQF
         eN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986793; x=1797591593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=q5YqV+moYVY9HQUuAhpzYvvW5002A1yUGwuaToQH/A7qfkgaa97r0MgwQzWNI5P/3N
         1OBFCQQxtKOQjpUWzkEUHwHj/RGUKNCdUMI8OeM65Cc1nF50+YykSM4lG0XBcQZq/uJj
         ho3cYtm1aTnlaEE6fDEm1qP6CnZ0lMIAvwJdy0q6gpeGFyfCrHrahEqTJMfa5LryKCE3
         u+rOzIVF6XAHXZitGesaXHh93r5/KolagiDddrxqJJ4k5qIaI2aKQ2YBuV3XycA04c2N
         ZIDWgj5LtmRK17FtO2In4UQMDk2DOydAAS96QJbaZs0t4vuocWDubDC66kLNRjwuT7af
         St9Q==
X-Gm-Message-State: APuU4Z9/ZZ/H8zJAAE1AuJz962xiFplBQOTe0VxFEZoBcEBU46JcHUZq
	NTKfvgbs+BqIldpg61/m9ipuKPEovOtAROpW0T+TmR9N6WQzo2ZgjhcpBvpK93fvDvWIkoTYJKp
	dYGJfjiN5KVPdB6KoscMq6m+beQB3DbG4jsyzOzR23FdwGMZPtXJ2cEgmofuZyp3/POlF
X-Gm-Gg: AZFdTZdWuLczsOI7VYej+RI7LPEcgfwXur6Tt+ImnucO8PApnL2FfOnD2QDw1BKYLir
	G2kOkxy2JPtpeBWgZ5kgSzfmFg3PXftejgLz0FuOl2YBImWeMLfdgAXj53FNt8Rtwxj+lTF/Jbl
	0TFFeqOzUkHvQVsQkWptoEhjZOXPsHLo2OXrG+resv1G8Vkqm9edXOl3bDwiZloh76i+ppDTDP0
	mYp2c8Hd7dI96N0zckJyUvWcSyhEekMEN+gtbTWXrms1+1BvSI9WO0rFBsBtCYO8/E/U+5RPDYH
	87PsEFT5Xlw4KIi5vcqcOs4jf9FbgCxKZ1b/mAtfsZXDJurWO80mEDrDqbMLBDlIyMEtdCH/OSP
	RkNxvZAsR7fj9OXP3fWtWvR3EguIVnG1U0JIZjHZdYSlWjG8MA0BUuGPnYuMo5IM77MO3AyI=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049681cf.0.1796986793334;
        Fri, 11 Dec 2026 02:59:53 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049071cf.0.1796986792453;
        Fri, 11 Dec 2026 02:59:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm68237066b.48.2026.12.11.02.59.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:51 -0800 (PST)
Message-ID: <650a7ad1-6540-49fd-adf1-5880351b66f0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:49 +0100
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
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the
 sleep clock frequency
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXwHlRQS5SGpN7
 34fT3fTkhDPzg77UrHSjx0E/orxWDQfr0yEm0DBxfDz3A78LH14mgGsQmhbmZrD1PJDcGZ30CFS
 MQ7eGKSwjjOH1yjN/4tR1657d8LISDB9XDy/KMnEJ3ns6UjKZJj6V6l23tHEttxVS5yaTQTR9rW
 k6Bx41Zq0DSClnmokXCuR60bNRyG7dK4vONQsHWzTjAdyMnpn2V29S2nt2Bqp9a63BqWQJik/p9
 lJP71LxHxjtbGlLuQwSw3tWQ5+eTo2Hiy/2/SVd76QDE9ktFHLVtVamSNo4vRwqRn2WchLsGz9L
 XK8SG/GA3KKHXQXSlg4bhbZ17krPuvob7sYkB+b6bOedAG6uXSxhLgiTDMMH9tMPFutpxH+0u9a
 DCjHwGVmO72x9fti38TTH6dy0gKKMpdDLDinztVEszD3piD9qKr8oB710Wlf8jNL1Z9PUL/GlSD
 XM7KTHvm/V/jVN/UYwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX/cPsdcghTfsL
 bGqrOEpEcJJVDicBCu4k+BBG2rdxVnZoixrUe23x7nx/ZS3ytNNRtzdh3dtqfzFkE4M1/g4iMI+
 gQUOEN09T6Y+zWvvbdrkxUgPZ56KnBE=
X-Proofpoint-ORIG-GUID: m9E8MxHmbh2RpZTz2QOwfeHwtPBXCSpv
X-Proofpoint-GUID: m9E8MxHmbh2RpZTz2QOwfeHwtPBXCSpv
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd7a9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cZc3kA9R-qXKObxrICkA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The sleep clock on SM8550 runs at 32.764 kHz, as corrected for the
> other SM8550 boards in commit e59334a088c3 ("arm64: dts: qcom: sm8550:
> correct sleep clock frequency"). Use the same value here.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
