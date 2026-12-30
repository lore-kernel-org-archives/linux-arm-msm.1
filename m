Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622124;
	b=eMF9qMfIzhJoAShgrLRlETYF+Y1jI/KzftTx0RPSjK7Attn8xkVX2GCDZ7ajaxcBEV1M
	 BH2zKv2C2wSY+rexIeU1TCFWSMZy3TcbA34/+m3qoSrDKnzMppK8JaflVrdxhxeGzBbxS
	 w76/KgayWFQ/31CUXITmb0iUDV/942swu/OBx9zIyd5JVC2WaiVAaHzc9vAgjz4lR94C1
	 7b83jPqy4A+darUOic0Tug3QSgCQl1CHvRXv72Wgy7k3mSudicwhY9lu9cIEBN7NKRosP
	 k574cgKlNfT4IioutK8mL6qUrlxKMH3vmK4L0OL4VftT44VuelXusFbOcHkWOwlVNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
	b=d8QbgNra7oX9sJtc8fPRBxFnxM1I5haztlEj6+Be61zYtsHf+0H2ZCasRTOIHHbk2F9I
	 khULBxjFFSUHexHPWCKlUedpO1ofFYgmSTnWrgCUvsoPj69Eh05fsZRe/t01LUK/XioJT
	 PPSR6O5zm3xj5hutAlHbLkxw5zrUXsGrzeB9kBoKBavmxarO/uySef7isyK6sdmLa4XwC
	 cmwPYG0+7q8h5EYAwaQnZGJNNKmCfkk1F7xTmhkM6YD9FcL2fijtRKbJMlt3yZjQ1kBri
	 +o7bWW7jYTt2BgpRbFxRJ/bt0/B776AQSo+UQs8vgFCDX0FszaQmV5famWQmiG+tp0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIzvzV0G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF90606A6B9
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF90606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIzvzV0G
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aBGF2475493
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=; b=JY7D2TdltW2ipoYb
	VjIFsyBTVAktUaF4UDzk7mrbY7rKFNC7+fW8YLgTkKgLgoZZV2rm2eVv0xCFiFmn
	N7wCLHPYqD9XiaUwuB50i2VZkN5NX1vc6a4SSH4kWdwM6xJo7rfS44CcoN1/4b9M
	4mSY+R7ovgjA64/yMSJ9EnZKDutdKaMiwYwuNL5Y0vXzXKLSUIW4tlv7rn30OXGE
	XYkti0tqRnELtvhc7DdQo2VW/pRLxXD6lbkUrm9RBd1Ejuq4NU/+/hkz01xin+0u
	3oqRmuW0tJxaXJ2raKLdv9JLM9fyEKpDTTWu2o/zb7l+9RvsaJAMOojdft3qfbuB
	7sDTtg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne26d9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso7031016a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622122; x=1799226922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=jIzvzV0GUXU0w+UUS/dC1yKF9ppH0DdYpuz8rMg8damTOkV5p/P3HsYSX5jRrPdoXF
         WL5ILHmYh+jq+IdMCy7ymBL+r9iSJPd5aSUJ3NybOSaiLTZCW1b08O8+rleJ2JO6suNk
         uVO8w8XnDjVa4NuXguFwu5OsZ4WiWmadsLObNFNVCpig/NRf2NrqU255Vy+Fhcg2RLrk
         mTEE+nKSOAPujJSjQ/KKkhZKa8HT6egDVNLO/oj+F10wOlh2jSkubfFxXvLOsN/Didix
         jI1CW2MinY81BzI5v12LUsM+CbeeIgVAM9scMw2tBwBWWLrxJu5f7SRwBVzAm9eSYMpx
         Yy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622122; x=1799226922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=kCjiKdrvjIbKaLlXEHQJJAiUodkXejO+xgSBZr84o7LbhOVLKDWWotGM4mphgYbXE1
         ReW20H5DbM5W92aQL4EMGIbh9O3xsOBIjTo87FffygdU84AmLB7dyIX6DRlAXxKQXf2U
         +/0PTbYbMH2U9/j4fwVDF8kkda0qW9xd7MWi2xRpaqQbNyZ3rOxl654Lc2d1/sPf6NGd
         uZmQi7CJ7VR7aI3VHuOgQGZoUWUVzAp0JHjbjcgBj6Dha1f1gtjhWNsSIqL0CXfNL/2S
         Nl6BnXGTW+2Xsm5IvqeoJF1KFTFLgouT762nkYTTBr79mPWyfP079xZma59vKnb0Le5e
         j64Q==
X-Forwarded-Encrypted: i=1; AL+hErHfOt9fS9FuJfJVPv7DG2w/NZd9ZH0hEkSYBOChTNEdUjxXUp5g35cVm4ewgDh/zlgrkNTWmdo9vdxgKZ8T@vger.kernel.org
X-Gm-Message-State: AB4q+uFh5yReoAfXoHphtLKnll/KVf8CMHKI/3wX/8qIs+qGUnmLJVLA
	mGx0/9ApsJ5GGvYK+YM+Vi9T+mwdEWSVtt72z3tDwClejY+8It/k0BnekCWeEalM5qYG1IgfgUU
	4Csbb7LT2ahWrBuagneQMJp9MZ9us/5oUII1rPAj8Do2F+6BJKTI88Ztne4DdlS09yDNV
X-Gm-Gg: AZFdTZebJ/2t1teTb/v83MaY7d91xbVtazCvNZmGm8YNiXgghdVHa/HIJeCoZYz8IuA
	COIRPdvzoNUqr0Ob2uDXp7Pioxu4UIndaurlPtvjPOudoe/JnudoYy0oK20Cy9q87GeJiHQuypK
	+8xoH+eRophEi5msIg8EI57nbr4oM3vK8XYjoN6tgCj8ZC7miPRCtV7GH5LaF1PGF4jxRjAIIRF
	uDUTXkgVx3XWSg12rfg9v4FMWbtwd4UAmL04jKvcoBhkmt8K7SVIH33inHTSwoHoXSgV2MSrRHg
	w+0KsThfqrQOq+QTVMs/JywFeVqJwB/RHd85KYjDG9egDc+NcsGoWrJRjD3CnJ4WyBwG9hKDhEH
	57pfkfh95TB8gsSb5KEaaLSlrELhRXYRls3CzEekthKiyTN0HAPTRjDIfH1qJp4ic4/evKc3Vuy
	6UlJyyYdQ7ZsBUD5E=
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498283a91.21.1798622121903;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498268a91.21.1798622121397;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:20 -0800 (PST)
Message-ID: <e6c3272a-1e90-4f74-9871-edd358ab911a@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:16 +0530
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
Subject: Re: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290513@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290513@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tw9e2KpqtjvOn9t46H3TyJ-e1en4lhgz
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34cbaa cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cPc_VquWGQTzqMiZBr4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX15tV2nYaRvX6
 CDw1KqQww3ABG8vc7bhVhau7BeCHjAVYk6mCbx/0dp5HZe4no7TMM/F13AViD56q/uUl/DssOi8
 o9s69D16JOGFxZFoAEK40sX7aA7RHQo=
X-Proofpoint-ORIG-GUID: tw9e2KpqtjvOn9t46H3TyJ-e1en4lhgz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX3rcMlhJIUAVC
 mkGIYyXtIFRN1SBECKltSCqkJOWOGsT9sUSxpMyFXPz+vTfPCNYDwgpPSTz+yuc5u9mO0OYxroQ
 KWHbTfGu1qXWXBIUmO7njF6goTLSAPqrTM7QL/jZPEjQ9eUDzI8vXSRVGy1dGsHNz89vBw1vE5I
 fyHmutNRVJD0vFIcUtpSC4+sIbYQokRehgC9mcd0dcG8dufISnJQC6WkOmyqLJP8RzPbweHA1Av
 WVEWqAxpxUpcLCT8XT6Xp7rpW8DDHGirzI2VAdTgnyIHgk1ztx0zEFK+6zD1dqm/gGUx5hEG0gO
 +ywJjmjLXTuXSM/+tdpMII1Pq55DhQLQbsU7YssMhOcCd+MA3ccIib2nxIE52bHsFqUN60Nh0Cr
 L6Gz9BE6TGF6marWUd1gU/+FkYQ6GicOv37B+jBnw1eyRRnbALEsPMXynXuqMLkNBMrPUCUSSpk
 AImiGRMU28zpt94L7gA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:42 pm, sashiko-bot@kernel.org wrote:

>> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a bug in the original wakeup interrupt handling in
> dwc3_qcom_resume().  Should this include:
> 
>    Fixes: a4333c3a6ba9 ("usb: dwc3: Add Qualcomm DWC3 glue driver")
> 

This only hardens a failed-resume path, so I did not mark it for stable. 
Happy to add the tag if the maintainers prefer.

>>   }
> 
> [Severity: Medium]
> Can this leave port->usb2_speed out of sync with the armed DP/DM wakeup
> IRQs?
> 
> dwc3_qcom_suspend() overwrites ports[i].usb2_speed before calling
> dwc3_qcom_enable_interrupts().  If a resume during __dwc3_set_mode()
> skipped disarming IRQs because dwc->xhci was cleared, a later host suspend
> with a different USB2 speed updates usb2_speed while returning early here.
> 
> On the next host resume, dwc3_qcom_disable_port_interrupts() branches on
> the new usb2_speed and calls disable_irq_wake() and disable_irq_nosync()
> on a DP/DM IRQ that was never enabled, triggering an unbalanced wake
> disable warning in irq_set_irq_wake() while leaking the old DP/DM IRQ.
> 
> Moving the dwc3_qcom_read_usb2_speed() loop into
> dwc3_qcom_enable_interrupts() after the wakeup_irqs_armed check would keep
> port->usb2_speed consistent with the armed IRQ set.
> 

Agreed. The speed should only be sampled when the interrupts are 
actually armed, otherwise it can disagree with the armed DP/DM set. I 
will read it in dwc3_qcom_enable_interrupts(), after the 
wakeup_irqs_armed check, in the next version.

Faisal



