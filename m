Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040620;
	b=wx/EwStksBEDSPWOpgfDuPilyi+UXR3H/H2M3F0a/KmQgOKE4x5NfA01uCqWcpNPP1v+
	 D24jNA89mZoxcvoUnuWHgU3n+krKtLV2c/34iP72SIL7C6w1O7ujLcz80vkOrHg4x7t/2
	 baLjdnvo4qhPFVwKbKhBD/eRc1tnvuSfUAqM0zz3ia61JgBQWpFBqJM4fzAF1gSEUF8gi
	 UR9oPOCly+Rj/lR5iXO9SPmoc50cOz4vA1BaJ6dMCNcxvUFf/9jE3dkrs/yMaKuVeqHXT
	 OOEzBhL8pkV5sLGn7g3IAbNGlih11kLGiPOQN3rc6mdesqrG6WL7dm5Fh/AOzr1ZqLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
	b=Lb3UVcwZknaORSKBd0xiMz3SgGxYJIHOsdQ2lojW78ekSPsDhwW5PMMjLwJrhhN/4qGl
	 ERY7DFxqvhpGFn/zgwHhKYIyYTjqusV4Adsfq6qlvt2u7wbAY2AIQqsaPqgRkz+N8F8P9
	 4vwmuZ3vLcb3k6HZHiHyIuahcP8pvD9KGqyZTT76N6M+5r6mGEF8jUkDTvBsuT19UplxB
	 Vy2hpbwKueQjL5oZSJh+ECHoe/1zhaG/e3xR5lIKwynSHKQ8ZWkOgNkQfX/iEz25o41Nj
	 9EQOXEnancE4+lVuVT22exrriXtIu6+cjRHTtYwchkQKfIgxDHC+Xg0fSMLyzlUc0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D54fkBCw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VFPO4gxJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE8B606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE8B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D54fkBCw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VFPO4gxJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V12r2004107
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=; b=D54fkBCwQDxLF2Hs
	6h4kP6jZd9vyXOFFD4ndE3ex1l+Jpzpc/86P3z1dOr9kWK5ux0txV26OEtp2jFcg
	RqZCAQzIQPslSQHsk5mDIhaWyb80YzttjdSCVq0QtLSdzgo9ZsNCos+jL3tVftho
	hjzh+0w7Ifi5vQRRHkAnbwLFQP0dqRJP0fy6a0ehggvl6kWgbNOFPZcV49INv9/a
	lZj6j76nv7U6afwJeLJ4CJdHrh5s1nhMwmY3lq+vlCqkSwKXmM2AmQtLV8NwCwCe
	p1knuFSDAr/e1xzx4nv5NOlWI592AQq4ZT7JNuVK3jYBGtN30qi4uufzo45bDcy5
	mvrzkw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h8de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:10:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94993a54a73so92049385a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040617; x=1796645417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
        b=VFPO4gxJu3ZirF/whSONXhz/s1Ls7Ag+TKx8pc+nMi3FKLGWBSiKCzh1idDrDM5j9q
         m1sDtYxzXzZ88VXUDIpF9nuXayWD4QSkazn1XSK8HqkT9/MPuS/95WXi7Rx29CEz2yKo
         msqEYG0ovWBlc2qv3rPQmlUOu/c4LgXyBGU/b3sWYRt088w5y+yXEFpXmx0XDDdFY3w7
         hlfSAzJN0JmemUOBKTLRkuYE7tiseyYQnvXk7FBciGn5lQ5kPt5M6ZAE56Yo2XCQYqnd
         TkvA5ry1vNbG0mS4U2OQ7cX28Z5gTFnxPCzOg3YaNdDCjxSAT/etKWFJ3PB+hXhT9UJA
         rPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040617; x=1796645417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
        b=oRX9Vf1iKUVtdpIvC9idICf58HYCxPZhukOH0qj2er8hU29yzleRxSItX6XWeFWx4w
         DyYnCGlM5vNufzNaR4K+5nTqUZgKPKUjyndCyBix05xPhY1YL4nX2gveeGB39glVi6ek
         Dyj9YTNmfM8rZH+SHNgXJMb6iE6acmeT+uwlQFyx4cuakqS18MB+Js29/qOyrCE3V0Yg
         O1cFxWZtc0PnCXPS3tWeRKlrs0ju24t8d+/DzEVrMou6pVRKRe9N/aOie86Qbp8j0ilU
         GNELp1RyZNfQ9g9WMnFwhK97Hyq12Nfl7xsNlxgFU3K//VSpHU6N7ONd0HzpvfrnxS0a
         JoVQ==
X-Gm-Message-State: APuU4Z8GAw6vwhufdD53zTF3OolZLR/J6HgjzBkhRjFY7xKFeScSIxxF
	mzCNhlN1wvWDwfYuhPCyepRypDdW2bQUJmagXHxknDDniGL2Xeiqp/3JoyTL9sertrjAbaSsFFj
	eR0GbNoEqysjMFPlMgYw8J0t/rkx1WmzSJfv48VYpOsm/5gQ5MLZSSZhM24Rb9t9NE87K
X-Gm-Gg: AZFdTZdrqw9ZqfYJRhPRUaEOpu23tN7DBa1T1Xc1whrsis/3qChc3ToQW2QTRPNDDPj
	2QiZZjfxbqwymKv2NnX2BFsckTAodKT7NhB9yUH1a1FYZ8Ux5pJUVy1CjUhgsqln1j0rFX90fbK
	2be+LoaOu0m1eQCPx/SUy8ZXhLY27rUNEKwzUhHOPeIX1Y0/EDm2P5HRsPF5gMzZWflJ4iSXOSE
	1qhEyPLmD/LkbDJ7suVOjwl3ow9cHkuUcdCIRivdbDR4gEibts9hLGJKquzIlfOsEzBClpSmEnp
	o5BuEisQPerDMcdf5Bf/AyIewWezduoKI/aGINW76yaaEyz5+mHvC08jLHjzRMudt1hEQ9SG9ly
	QnO+Dt565secCv85me3uT7+d7+hdp/D5mARpK5VpPhWK03WuyLgH4AA0zH7NbSk9hf3Q7peg=
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5446104685a.6.1796040617561;
        Mon, 30 Nov 2026 04:10:17 -0800 (PST)
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5446101185a.6.1796040617089;
        Mon, 30 Nov 2026 04:10:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022b2bsm1161537466b.83.2026.11.30.04.10.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:10:16 -0800 (PST)
Message-ID: <337eeafb-33ce-468d-ae93-7a76eb82958f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:10:12 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm7125-samsung: add grip sensor
To: Erikas Bitovtas <xerikasxx@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-sm7125-samsung-grip-sensor-v1-0-d45dd9c845e7@gmail.com>
 <20261112-sm7125-samsung-grip-sensor-v1-2-d45dd9c845e7@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-sm7125-samsung-grip-sensor-v1-2-d45dd9c845e7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: UGpqxCnNXOzW9YtNVf0G_3Kajz6MrI2C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX3o/FhHhWzM4J
 w9tUMPcIXW7XXYEv5VtMSKLBQSg8tu9lID6eBVXSW2b9a6IfmktD0M9zpdfW1C20PMtgstjR92r
 ttOaygvmXgn8vZjTiX7rZ6lkPmVVfhE=
X-Proofpoint-GUID: UGpqxCnNXOzW9YtNVf0G_3Kajz6MrI2C
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d67aa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qex7-HbQ-9tnDZ91_pMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX6pe4MooPIkfS
 hcGPU9XaAFr3OrSGrwX1tlu1Kq11d3oQXb4gijwOUM1ltT8/WT/+iU9iejtwK8Oorhe9b2M+EyI
 GFp5vW0rSj+oqHBcixRul4P1UdildvM1Ugjk1uBrpwMU4V6QAi8MBPOOmCRwYxZW+3YyAse2WOf
 PMfHLR+xb42kcrm4C9N8lzoGXv2sBJBE0Tt+JEemyYJ6o3V+9zZ7W+nXj+7OxnVzZRR1a44YHSy
 ev2vR9t6RrnxnpARBO7p7O2kRW8z8pmpFdVhjgc5rEx2GRfT7C2HlemfYlv7zyOzzicSVYAJ6Li
 F0svlxHZ9/RLzz3TbdTkcLSoRCDit90d6i/CNB8rZGoOQE0PtxPlmy2BFXPfF0XWo2dYX5KI0qO
 IbRtr/23fP+XEn7PPQBs1efmZdik4Mu7K9NcZkpe1WNmorZbLXJVgnvZqwNh2fauhHBkktfwAcT
 86DsCwbjc3U3ZsP5pTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 2:32 PM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use a Semtech SX9360 SAR sensor to detect if
> the phone has been gripped. Add this sensor to the device tree
> configuration.
> 
> No I2C bus is being muxed on GPIOs 51 and 52 on SM7125, so we bit-bang
> instead.
> 
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
