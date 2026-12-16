Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425293;
	b=QZPoJ/FP7cl8lOq7avaq0JA8HZuX1VS2N4JPWlAfLj3848EuuvrYTuuCEKnp3AqJ0XIr
	 RSqYgfhnsVXKLPhxxUKJ/t9ud/AykQhN9WJbjAizqZJ2M1ulbiUSUVHlQV5F72hzUrZVx
	 VanMsUfbvb+tuiQDwxRsTXcbR1odzv/3kBB+dFBOgByXZFVFO+LyxfX3mDRiii/CD1uMm
	 UZVwY+eaNUmg+BfMQVrbjGP6M/dJM8BkhCFLdmsbG+mIQUP55liReEsCLl9OALLKVLO3X
	 m9tqF6x+8gm3E+45OGO0otBC+ctmC1HEX12GDPYPChkgoTf6IAo4flGIy3hAHUc+A2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
	b=zwbz0J36C/rGw6HnVGi8WIfyafpVGqGawMGhKPmc21Pi+nWwbbYRlFBa7cstcZ/Thybt
	 mYfVkQzArZ2QWxLBAVhUl+by+2W9duTkcaB9/BYPKDireJl4G1cTussPIw0ABsyoio4Vb
	 przKvArBSNnANdSyBkk0OS4wyhpTJtP08CC9Sd+VDjcY44geyvST9B8zZ5vjp81rtbSVN
	 el49D+5+PcQ7olEgZjGayTI5rkITwn09m96v5QLEytfaFuvHcrwnG+WTUe6N4cNbv82j8
	 lvccID6LbaVXQVZoUR0K3SSrPYEic4KToitU2lJ4073c2+j9U4NCqAbKAM7WgjgYEdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MsmQPaoj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9KmfTK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CACC606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CACC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MsmQPaoj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9KmfTK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6aI3380530
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=; b=MsmQPaojtfFd5Nvg
	2rTMVFCmzzPX8n3p6kRKu8yDa9wphjYlxQvcv/M4pJKzB5D8q8/Rznt8/Ca1T6+O
	RfDTWiMDTXyYkVytxemwXIUuYlP2AqGeIgtRbYuO+zAatZwPRaOMfo0ekUIs9Bnl
	LAEtVMtxVXJRrJbB7uDZTsttvtlw4FQCaB++TL2wdKwhqxOCRgdb18/kbdvOwbLh
	Y/Lv7+07Omfpeu/Q8W0RkEjE0oLafEaH7O4Ln8NPqnRtr04GiRDZMqAf4DkmYXC1
	CZ/RjLvyAicj5J/P7pyZqO0lAMHdePcMaNlgB7ctMLrqCnwkN/prnLNty8fo+D1v
	SAeucw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a94q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so2419421cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425290; x=1798030090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
        b=c+9KmfTKf9hevGTEd0+DiuKPgJ6dkSEfMS+Sc5DnUt8oJJLOl93c2JL0KG3wIy2VfD
         /UIRKkjREd3PyRK+QWmbjT/MjiBikKsMVHlq1b97jFD4kvnGJZdyLPuY9nSfvVOC/XuO
         PR1542pffWjQ8pBU0dLrY0BaGoaKCscOO5pLCYWeMgJvktm6mHXVKUSQvOrjv8po0+E9
         imIqy/sE4+/74LfrfiOhGgFGZip0M0XbO9FKHWs4f2de8paONZIWYRs4awbHxifY2L5J
         vDYPwRcqdpCCSlFmWOxy6BaeORYtxXxnv3zJLmkqQ5wsX3SSyuS+815KFUfoJuKp+eRc
         K4Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425290; x=1798030090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
        b=Cd8A27qUTWISEHz4qf6naXPgKjExjI4kqLkf2pT0ATe9MXyq3NTXoxpQDUDUP1UtcK
         V4dtEYj6y5ll4ZjKzYXzdzZ56uT1UMn1n0XHRQl+wei1yxBMFHSte1FknuXx6XZV/vpV
         MsFqve6sy8Rch3RtFjLNA8pNA00iHEd01jooue8wgTk3P55CiuxtDWMRiKeBJafQB5MU
         Y2iESjQo5eM+YL+zimBSsQ4815LrnI0reB6CDSFYjP4N7KsyJCQYhiLtevuAVtd6oSk0
         6mQgCAjXbCWV/FIqml+Kmy8GgY+kEox2Jo4IovPXUA/B/P8k1qP1VLDXLxTRQ8od6PjV
         MOQw==
X-Gm-Message-State: AB4q+uFMpAB7Cm0yCIH6n4Id0WB+3O8KDpWg/+/msXRTPaaeTLLdel0q
	5aw2iaxiONfvoSpS0oYubNynC2vBFLtiXWGnexvypBWO8hu2BjWQ6qS70URDkMBRktLEMo9pR34
	B/l4DowsXd65Qpmly+tMfxEgBK/i3b1mXpQYNTVo+TCWOtGGyN+5lsoC9eYr6eT/tO4pU
X-Gm-Gg: AZFdTZchVLHj0vzbLQX0NYcig88uwC8SDW+zgEHT65WvWfGL5MX87OqJtT6e+26d6fS
	GtLAD22mCWmm65d5Kms4ot96IlYAW53irduvuzYjmyNy0N+q6Aex0qYOivqqB9VjdO8ShErX5ju
	urKhelTrlU00hkzm0wkf9avC0N5r1zn6QEv//oaisvS2V8UAaKXX0rxmUkBwdu+CV1dATly2fAL
	STWbDJYzcaEEN2Sc6G3a/N3EX4weOkIdP7fgR46Rr67/0vK8/B27HidwG9xurhbfo+wsB5jiEB5
	VB0NyUX3RXGy6yz8E8KG7dgzaaMKm0V+4FZKi04/X4wiwG4+l5nfCoLuv/60ChIb/rks/dLvz2C
	7RtrWHafZTELDSDLAao5sysCw/IHd2AsNwgr4/7iklknvswD2QB8sMHCLsJqW1lIDR9OgNnAWbT
	woeZzvhA==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48028581cf.0.1797425290352;
        Wed, 16 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48028301cf.0.1797425289931;
        Wed, 16 Dec 2026 04:48:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb2c0bsm76149066b.45.2026.12.16.04.48.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:48:09 -0800 (PST)
Message-ID: <3ea44c05-0536-4072-b9ba-23bfeaa3cc1e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:48:07 +0100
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
Subject: Re: [PATCH v8 05/11] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106-08-dts-v8-0-d91401955039@oss.qualcomm.com>
 <20261106-08-dts-v8-5-d91401955039@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-08-dts-v8-5-d91401955039@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22888b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nrBEOW1yvF5CWuHdwYQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: sWRQgFy7mgoJPMkF0iGKWBjsWxecqpcu
X-Proofpoint-GUID: sWRQgFy7mgoJPMkF0iGKWBjsWxecqpcu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX+1/zKa3+buGB
 9NaAYHBcg0VTbkVKlXOtnTE3bp1lH0Jpi+gXdPQGkGWtXs89EWtSKytMzuuUo1soyZv5mrnn+ak
 GtPlfxU80GiL2AR7B5eXGoIWM/9CSBU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX0CPxFO+druz6
 dsDBWn+HsfJUsyX0LS3euFz8RBaq4eZeL3gAO+GEXgzHpPU8i8df10/xJoGLPfB3ihO9ecXPacd
 +0LqjkSLHA03sv1xCEB20P2cYUgZ/jfV5ldhHvpknDymFGhLljcvkdV/d14wx4bJwGRqCYFAzDN
 nLeBheSnQLPLa+HrWaJFA68b2ONydvnkgxIIM5ze6tVqvvxQFoiHJ6cub0xNko13mpg4c2iXnI2
 dJYu5eCJ/PpK/2gdXU5jpcRcszMivMpZXSwciCirgoHS9zYhADGWuufjkH9/Z3MQwm7vSPh5Sni
 uqKEXD+EW8ETut2i+TDGQIph/fgZ+B9xI2azulQpxj7UonRxHkuAX5aXLattyY+9vZKafxX90vL
 +S6bThLHP/OYbl5kzt4Q+RusXx7Pl4xrvmpz+EscvrNgl02jXApj7Xz7RKCA4QJU2bcCqFMYmmK
 h19lNyfO+Vg4waRynXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 11/6/26 10:20 AM, Varadarajan Narayanan wrote:
> Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
> all CPU nodes.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
