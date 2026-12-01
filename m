Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132925;
	b=V3cm2gBsqWgrNgXUJZrump/H0aJ5QUDeIoBWa/1ghtY+/ngDHuw9EtOf2tXlbeM6MBJk
	 cwJ1uTRAMlO/cpk0q2slnHT+QTG4uizYwFrwHgfWBScWi9SBTp4uHTd3hw7GQ87CaymP6
	 gjzskh1U4mkUWaTSuWOMFX9K9+1/kvrpzfjBEwlqlXXsAaDaHEgeHqNOsHruZvvv/RoPj
	 9cBdjZSDu7DcrKKKvifXvu8G4SHUAS5MWntDlCBDddRfcB97u7Pk72RjPthG3IjS9lT/z
	 X69WE2sk1585Jpp+k/Tn7IH+EyUBmHNyRSZqn2FrPHwHxQa2JOSyaCdDbESE5OOlt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
	b=ax1PQ8K0JkBECOi1DjlbTt6huIbPxNqlhBpoG07DmRQIy+R0khDlluUMFnNMVGEEEgrj
	 dhHf3Lwkqb4ThxnubSLUUh9Edbx+czRy4GY5WdB3pOjNgvK29tcsSinq6L6GBnPtvTeaF
	 6YSnhMfwrIoV+0KGcApCfr62YHWxRKhblNXooVxbHdrCsSy/B16L0BYKfdqCIUG55K4vR
	 /tphMP8VG+6iEKU5I9xm44/ac2ZMFBHZz9OS3wkm3eYK3DEsfVl2dgMEDIHbx3KN6sytn
	 x9VtSk4PQMu6FC2fb0IrIRb/5ps8SSK9rvn0VrhqmfAFswHA8+JsB+YA2pV2t6yWdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEvDReKo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEBLbgbh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A27606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A27606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEvDReKo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEBLbgbh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1WF71826100
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=; b=LEvDReKoakjctlU/
	n5Uam41ghk/VX3IPJ118kSBaJlpouU/r0AUI5vGtL6ojKgg0U01UasJRXk8WIOo1
	TFPLHsfKKH6oZIXSF/eCCHFb+z988sJSvzy7stLp5ZrLgxI+CceALf74sf/8vsPc
	Ss87jFH87rFVZNEb3Dkg7CoQyRsdYTWB9KCtbQq8GfMy1potL6UYfsaiboDB3/qI
	TOYEGr4w4/93nOO9IhShIWeOtMByjvL4vBPvSRcHDe+B7/ff0nJammvqgyv0N8u+
	XJntUycXx2eHOmCFo6SZDi2gmARESWx15s2PUv73hKbIqnyR9vbAwJvw1NeegYVg
	F4h4EQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4t48w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:48:43 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d1f86515so439983137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132923; x=1796737723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
        b=HEBLbgbhIlIq3QPcG8d7qwYKJoutf4AXqYdIsTy1lnfz9Bltvv75MYA2aBybHjLiNv
         lb3rF6LCEs0YxBFVizgXZHvm/5VMXOmsOsMStOPz2oUo6PylTgRPR+BaKwmSMfYOSg4y
         cePWRmAa3Lw0kPVzJOIZ/yTfm2Q9PZBb5FN/EJW1mwWK0o3QIfHunkLEFCrYmTrSD/Uu
         oEL/EW9ojh9AevYUD9vtC+8CtpsrrUfLRu3e0b2xBpPdSWrgbVBGFrNb8SEQBwmo1cQI
         R5bzrKMzH8QKNIpNE6K62GnKnLh/F+kIA1Fx6hsmA5XQxI7fmI0At+PSqFaT8LA4KIpk
         uYyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132923; x=1796737723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
        b=RrLpbmUcKqa2zVslqoaRW+JG+ZFFrrKQBb2yajf5J7UfKNGoAR6P7AyMz2wdGE4ObT
         YYhobVSEBiGcoTPwMOdHFItxaV7nriOv8iiEaaUZsXDG7ZQ1MXwbj2rXYm9DXx615CNp
         G8Oadhm45cNhnDVzaFy615BGtSufi5XiQ+idewv9UtXpbTrfXYTcLhEyxJuy+TSjvdlP
         NWJ2Pr85YyR7uUhTxPVnnOuFWpAhku7/w7p1gtImVe+dj1v/YkqdQqi+9Kp01VBj6tg4
         pGLCEWwFtdsO4AU/GOP/9AV1e9Z+16jbTuwSPt+I1ZyW6iU6tEnPgwUFq8Wc65rdnjZm
         1Tgw==
X-Forwarded-Encrypted: i=1; AL+hErEbe5FYFqTQ9QYhe6uufyA6LzW4FZ9+2k0ZGw0pRZdjZMhzcJORd3dyGYPv4yAbb3EtNpYyohuOg6LW5iMH@vger.kernel.org
X-Gm-Message-State: APuU4Z9iOsaXZQc1msniJmAARamcbbs+0LEDcwE5AiEeMdbM89Ty4g+U
	oKOybrPrETX4jhkUbAli20o3EuT71YyGFQLxC7uKYBR1T5F7nNuEdPdlP/QZLCOaMab5YENiOC7
	u86kq1jqIOxZpV9TKceT4jV8iDinbqEMUDY4Z6qVnIyd3WXfMroReic7zVtegsWKRUPL4hcYoSr
	5N
X-Gm-Gg: AZFdTZcBkRkVWmkxz2VuZ/tVqLrW73TOUEuAEe0L28O+jhK7nU7YEZphztpbAudYIDJ
	unQDxMnsBs1EVx2mfVPX7qmOqWKSBpOb1SKTs57uZOku1FwNzye4rIA90Fa8UP4qSdNkNspmDJ5
	9K/+j8XF0aHhoN6Y7UxTa4AgqBENlVZjHQ3OLq6g4kUz2i4d5MR0vi1oTdfIrjLy0nHCwSVzEX9
	5C98Jl44WQY9HwFDTv1S7DFHRPF/GBPZJ4LJ/ec3K/Q2o0HQ/eW6O1OXPS1McaeTo1ev0Whv6Mk
	BNoDeodsFrPOk95oLho71fvZe3ohJHCBpIn9VUBB4R959rfQt/y7j1R1UP8ipEV+dOkVBJaDllP
	8XFW8/h7P8GDmDN23Z6qTqy8DtmspltH0CCkXBvJDibREn0eWsPlDfvhuZD6I2v/jR9YLfw==
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26822523e0c.5.1796132922868;
        Tue, 01 Dec 2026 05:48:42 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26822488e0c.5.1796132922296;
        Tue, 01 Dec 2026 05:48:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1252990266b.53.2026.12.01.05.48.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:48:41 -0800 (PST)
Message-ID: <bce1819f-c3f4-40e7-9a37-1697300a86db@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:48:39 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable
 external cap for MICBIAS1
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
 <20261129001334.988276-2-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129001334.988276-2-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX48KLjMHH8h7v
 OSh2xwVLYHr4um9kDw4MjjpJxBIfQWI4m8mC2DPVTBsGfWXwseTipod1ek3CsfGrgMamlU7yO1l
 XBpsJ77PlufF/yD8cb18O9cleB+H7TJebplk88wHB6ZwG2xbPd7sbOJ2avTbccnWhElgWXPsWZO
 Jds0lVYxiKxGM2iY+ThpS4LX8b5+EZkQxAY4E01gWS8DgSyimNyr/TyYWnA9K7dlic8tyNVc349
 YCxUICn3Ud6cYBwbs/bprJU9zV1p/l7gKSQzVHvRlZy/Vf//Do+sy3av/0taYBcRmYKZL2YSFUc
 agROsyAiQeFYxXyWN5sWZKOoQYfi44RJKONnzv1mhpv5V8f0+AvTQmAdQF++AXqwV5Vx/OTtinb
 YgYxlKJPr5DwTN/elOQbnp5JJhwm9pGsur2fLy8DTFCKifCKX426F5ZHCeBFOC55XbCbBXLVeCj
 oTkgd1kWNyz0Gf/v7kg==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ed03b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=U4I-awG7RyVy9Lx_oC0A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX7X5d1T+hCTFp
 Jiy62DXqRw4QIjZN/g4BH6+hDEhAbfG2t91LdmLnLEt+2YisuVfz+rWO4E7haS/XgWnpNNQYFBB
 jAf3k6k9eRdZS4f19en3sMdNW9gAljQ=
X-Proofpoint-GUID: WSYVOcuAQnpZ0i-R27RqaFhM204E88WL
X-Proofpoint-ORIG-GUID: WSYVOcuAQnpZ0i-R27RqaFhM204E88WL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010054

On 11/29/26 1:13 AM, Vladimir Bely wrote:
> The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
> MICBIAS1 (matching the downstream vendor devicetree). Without
> qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
> (noise floor ~1850 vs ~55 with the property enabled, tested on
> SM-A300F).
> 
> Enable qcom,micbias1-ext-cap on &pm8916_codec.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
