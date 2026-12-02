Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225215;
	b=ugAWWKIpMKiNc3cEflAg/kJQFUAu79FNQGdfPHfLIImT25XOhUuxfHQM0WkJ9UuFgwm1
	 n5vdKfrxDBwEwhYhtaSX6j6N2qx8+dBNDxU971yaOcKRnr/fqwxVpNpHdXRc3+zPrq+XQ
	 N4gBUisSqx3aExWxu5vk3bdDwDS6gliA+l9qdqKGzISXsXtOGfN36L2cwJjZW2bh9II0v
	 B6T2S9c5VZ2GypasUK/gEVBKSN1C3qyL6mqfFMPVtyjjp4dciiKnb3jK48pCsg1vx51gr
	 XOSkgXBrAVgc1KS5zb2pjFtWsKjnMR2olRk7+Q/rjB12CO0n/xbOw6lUEjl9TAVsK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
	b=crqEZjSOegzjckhoYZvPJxpx0+JLTNHN2bhL1frhc6O+pwXWepfHfu3qkFHDhNk8nvjO
	 5IbiuwWJJ+JPPHZwOb46ZidzVGkgzE6yS57kFR2jrXwyLyclqZflF25tq2ivfOS2kuZzJ
	 XTyR9BpwT+46U2BZ0oCBstGaFjY0YwtDHw5myRATErAu1myB89gaKGtBbZbON390XB4jn
	 yrMuuU47Esfc7DC+VBSP5v9ACHTjAogWTt+uT+dASS2kNnaHSkRUIhEMgrYxo7njUftw2
	 k+4W1GMEAi04/YSO/O9bHWRXo5/L96JwhX2Hqcmic6EJD+5aJep8HXP9dS/v+ww/0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EE1606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EE1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQNTX670268
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=; b=EzXM0Vdi0y8wM/4x
	a20zJNkmCSQAQu/Au4o5KbYKePcxeUtAqtagGD+sycIzsEDgW+HOYMWn6pkpGeyK
	1Vb7FCS/BNuRNYxLMCCcTBrQN2d8z57pa/2o+2sGd7uI/Oa4BqVf3oc4Kni/gk6x
	VuBcMf4LQbJqGEyo7ma3vLarPxLfVk7aUeNNweMADJ64c+61aiibEmHK2R6gfSZD
	mLNS/lj+n158tb8nqGCzwRCKvyFqJH6067WMV7HYcXsiR7vEDq+DYOGKZ5wHDfCN
	dpTicLydxw9pvlzECbrlxjSKfVfYQAe0oV3T3SsdneUmnjLq48P2875SW3STC39+
	rMnzWg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y0tse-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:26:54 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde00369ef5so8102293a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225213; x=1796830013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=TheINbPyb0jetEdzC8hBzhWkvDWUzd14q9hBRVZOHzBrYJuV6Go6q4ryGoRLraCEuO
         +zWa8tmpZmZ2h8ibaZHfB4cwO+qlG8VEbw/BOkC8AjIZBdF6ML82YvywVBW6VKXPGyRC
         Wr5Vro6yNEBcoo/oF/W+GHtPufTM/5qCudOS6gA8G31Sr84tOIZ9kjUzc5OA3ww9jf81
         mNoZuZE6uju9LrkS4Hc30yHNlYqM7QmpygeUa1LH+arPi1i8Hh+cgSS0of5DgmF6ukeP
         NWMTyanxA9yLLBdoS1gx2OJwCZG2MWs/pQD/56Subc4yOz3cPoH99IbwBdwO0I+Vbb7a
         Pffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225213; x=1796830013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=guXcECfa5+aUQj6LkA9zYJv+YPw5tYXuH1A6HW229mCLi8Oiwk2pHfnTowZ/TMR2rI
         4sW6DwlPoMAsr15XLZbnPg0u02RjU+o+dY006EOD31eUAeYqRDoGV1b2atoOCHy57zb7
         +u2PVgICQ/8pseJNwpnDRZdKybKOaqJb82tkEFD9vF7gZEQaywukmkqoCBWjEU8i/c0J
         UAJVRjRjjzc7d0aMsWwItWssddVSHIRPXUdNDYnNxFLdVAFOd+7aA+JAJrS62f0bNXMR
         YzT5gfhYs0exKaQ1weo6x1jVhxBvvRpApEGkaseF0/gAsWjJDeXS4vl9WVfZmsL9ntLE
         J7Og==
X-Forwarded-Encrypted: i=1; AL+hErGr7t2R8fnLioE+5yAzOnTkfNm1OR14Nd6Ts7SbXv67dcb5K8EQmWQt9M8kYqLzK6/AxlCquXR+OTZqunKt@vger.kernel.org
X-Gm-Message-State: APuU4Z9xMLvuYmEUTkCBFXod/meIHx3QGe/IKTa0uAhdsXQkG6U7cQL7
	bu2NMNlUdr2oZ59D8QngU9sUO328tPjDJwRTwFkJSMw996MX7IWi8gxIfFQ/3Dfc5uDAfk/Uq3S
	peXCljlEV2RsJsVZuU9hA6ZE9cN8KaXJXCR5v5TfHF0dn4OuSE83e6+MfR6zyQuGfFDG/
X-Gm-Gg: AZFdTZcqhQL8Y2vvh5T0RIvDL3cgvTtaftBJSmfhRY1tIjQePo+J6vbSo+rLWMF1GdU
	CpoVKlgkin4Xol2/Wmcg95u0dFKvFZHIOrkeo/R/K33Qt7ITfsUZ9Sagn4chnnnCDAwb2Q64y7h
	vzFaCDq7rI28nwZlbaHFNbnAlCGJrvxTmr/lWrnHm8wIjidIcKxKe0pBadt1/Cn7Fu0K6Htx8bc
	i/cgraOaCpv6IngcYiJnB4t70iVTPzudVpziGPmr7LBhqKLkBAofMBEZhFuaJft+8hWqgZcvxM9
	XvVT4BKlK+8DpN/Lhr6+9jaZLGeZ1VADoS5zYUjJuEIeLqw4J9l020t4gPRXhebH4lfNwLEOaMJ
	a2Ztf1jDEp1FPZPRYGiChUav/jcSZfQNbbiChzDa35ELXrSD3WqXxlb7IoNWXKrqashprrw==
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920374637.51.1796225213040;
        Wed, 02 Dec 2026 07:26:53 -0800 (PST)
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920340637.51.1796225212571;
        Wed, 02 Dec 2026 07:26:52 -0800 (PST)
Received: from [192.168.1.7] ([171.76.84.208])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1978238b3a.46.2026.12.02.07.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:26:51 -0800 (PST)
Message-ID: <f95e068b-5399-48c1-8f49-ba78a81638b3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:56:45 +0530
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
Subject: Re: [PATCH v4 0/4] Add Glymur OOBMSS support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 2z2lvm-c20IBm7o7Ae4VB6qvxlzyZioe
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b1038be cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=OyzArudPuOgJlSNyNVsO4g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=l1NJMO6dMT_wKzPAuRQA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXwxT3zOtMmjG/
 H/sqyt9TjnY5YFVQnwvn/3nIKIF6/3Os/sL0maR3qBqtgIIYsEmjWU80LtkGJoizRL4WYyhuJLM
 +reVSwe6Owo9ljgwEs/PEpEYl0CbfWigVIJWF0VRtCFoYc+74rvxfCphbyG6l2dChDjSoNTh2zN
 cHUgIKFwXadLhdL3acDzOMjvRTbC6i8n4aQs66XXhAOnCTleC5o5Gmeh88/aJagEQAQUrLEsns8
 qheTXlbz+TmXUxJ0vtqt0tbO863Xbjdjv+PGIIdUM2HEiIkeg0a1jS/dNFigg9dW0sKcgc8hUsC
 NtxOmYxl3V4272zD4byOMej9qS468OGGveOop0prSvluR1mR3RxxaefVK3M+wkiHjIJjkCjcZxZ
 Gsw7It3BJPVfaJ6cV8idmGXx7dbQtWM2t56k7jcUgT/pytmKvURDfQkfoSwhfKwSanbG5sGfGQe
 XFsHBMPNSadRLnqnZdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX1CUgMq1hZ5e3
 QHUAOOsAlPzLzxE7gT9SG4yO2HMMnK2ECFMpeYcfXMk46OjL7H6JEv7Nhq70h+T5JMOZm41EF16
 i2Ws9bRxoL6AKEQtED7IPL3l1WcxPhw=
X-Proofpoint-GUID: 2z2lvm-c20IBm7o7Ae4VB6qvxlzyZioe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020061



On 12/2/2026 5:07 PM, Konrad Dybcio wrote:
> On 11/26/26 8:13 AM, Anvesh Jain P wrote:
>> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
>> processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
> 
> Sashiko has some lifetime concerns
> 
> Konrad

Hi Konrad,

Thanks for pointing this out.

As noted in my v3 replies, some of these lifetime and error handling
gaps predate this series, and the secondary image support exposes the
same paths. I have addressed the issues specifically introduced by this
series, including the authentication failure unwind and coredump segment
registration.

We will address all remaining Sashiko findings in separate follow-up
patches, covering firmware cleanup, shutdown error propagation, and
decrypt shutdown polling.

-- 
Best Regards,
Anvesh

