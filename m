Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238757;
	b=5dB0UjbFSVp+EBqXdJ0iiDc9XuhHS82Pa9fIfZE29tzGMSXnNryExOJF7uIC7tz5iMfF
	 ejes9wMrxaj/cftrygcpNDziJD3OI0iU6xk0327SMb8oWAz24mfd0ZkJUW1+0qYw/4msb
	 HzyPfmUuIBTDY/2nq7lI4NULUW4EVwn4yDRMtRO1QhoqG89ADvfiMJURGJS0NucoJlMlx
	 1YXL1KyzYh2rIVsWrtUQyI8HTNg+KYZKp+Pambvl9mHLVT0T64an58d4EsmyGX5rojumX
	 EBdFJ0oIRhXeKDDBDOfbWI3rZQsUeWLzVXMx+ZNvPfMr0pIUw46e+aF34cD5GFGciaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
	b=e3+GTdVwCwcpJ1JhDxgJ+qZLk9VenX3WN/lonPekxt4fVNZzyMAEWDKs4pytb83eOkXz
	 cgoehntMAsV5umEeg3QErtd+ZZzNu+u/WMO7ukbC9LNAhBe9XMs0ZNcZ7pYcDOSsKqDkK
	 Mz38Vl5ITGgMGeLFsW64M2fiyc8ap0W7j40sdnBew90zBJPAD+uVggeZ8jlflyPHJQRmI
	 iGfGEj41oVA8K7Ytex5LPlWMuBhx6cqURPEOmBwyd4I6rfBjoBThJDTTib+0SXSTnK9sW
	 nV6RIjqwvosz1kSDajImKOCEhBAAiRg3KlPBDuS1IuYUthLiaYLXTZPDsYpdbS98UlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Kni9qo/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FD6606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FD6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kni9qo/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VMYA1449874
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=; b=Kni9qo/y2zPx41qN
	0g7dtJthKlyjBbMXwlP5+5iiSzohOzpIxhuW8Hyy3U4cUXGLZcSfPiSJs588JQri
	MaYM5WY9KxixeajJ0AdPdQFyMd7vw6gVR2LEhWU/JMYcS/sWv8Wab9VoiOGUbPRl
	50RIwqkjz6bh891VyrKVx8XHfv8tzZXEYc3eBDqjCc1401xHPxC+Vcu7oURdcpr+
	mgBZGiU7N3Lu6eGlne3r1yMt5VRKILNISXPmv83zdx4H+cuVparHxv+D455guQdp
	wm5p6ztIMynLSzJSh81lNTHwRFUXrkrYlLSmEU0vZLoczLQpgZKuppXozean1Ei6
	g3rWtA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhd751-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:59:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c4b74fe36so3771985a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 00:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238755; x=1797843555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=XRyBipk6yR9Vf8LsMI2JoANtAfQS67jUFd76/pPmzT/beP7jVpLQQOFsXDxD6ZLoyZ
         YCoS6MfXeFmnoD/jw8cKK32P+Gh+JGawOnfKRVLOhCTYFiWQh8SZn3T9fIEdb1eThTx5
         lAN153WlxtzYYidYQcY62TrVLVUp4a6CqfkGmcn1ysNLZzoGqU+FQQBQlf57BwbINYha
         6ZEIaCMchNrE5teE9pM5TUBqmQMQnMUeF48MOhhbURlCSgVqSD5fAYL0z5QF4OSK6hdv
         wDV51fQMF5RP9TJK4J/W/kG44Dwx4ZyS3JeSJAIsiGfdJ+hYwKTUcdkM+AtV0JBqXAM/
         q4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238755; x=1797843555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=QSN3qqX4lJOKYEIgXFOR8lIZfaBT20B9BcOWVCn1VWqSmIA7QiUAMWVFQsNphFHZ+g
         l8qb2eFRl+1s3PGnZ1mc6Xy2QSBQF3fs7Yuia4Ws133PT0j3gZphO6Be4lSWd+xMddke
         DnVTF8qcCUKk6/hRCSZZVP78EoYe/RKsFUroiU7m1vG+08lZFScunv+A/W4Sh7i+r3Yv
         aKEFMmMjbGGfF5+Y35vmdQoT15ROOI/fEn09ONOt3y8Mm+wX5bKBMIBNrTGZYVDpC3mh
         1cEZx1fvVKdVjakmG2tTWRJ+YaBxbGr00VMKr+AiptoQDUOhoB4xXYKNBUDsbXSd0DFY
         pApA==
X-Forwarded-Encrypted: i=1; AL+hErGMwKn/gqt4dddlwnqxUXBh23tbo6EKP5uPI02Aad1fI+1CkbHQ1VqtPpB3IzHiG45YT4oK57jh93BJbvmq@vger.kernel.org
X-Gm-Message-State: AB4q+uGH4waa9MEuTph20PfcLUQqq8i+AMsFamxpLcnx2NVODpcAe+YM
	P2CC6fgMXaWenW32Hma+eg585RLQJzBmCZA9AKXGDp4LMnTbg9bE5hIS/RzQvWG+S6/ArH/yxip
	gCvi77Oopftqo3DO6eydFmduM6qHvvUq9k5nsENPwEB2wXFJOeynWy188/QPbEx+hSFF2
X-Gm-Gg: AZFdTZcwtiWAdBRYaLRO0pVv/KjHrjtdU6kBXRJBBLOcWvUwKtsG4KbnEAJT6fEmbst
	XrSVx8RWLelpAxXOtJepCHG7TLh5xo+4xf0dpMMgQjzHOXLS5WMNF6fnvqOcx9TF9u3dybVbRMx
	FQImDsWBpdwCjjZaVo6H3kP5xGoa9XbrOSUJPtITj2Z2GHXclLS45442wVzqk0yAXmUFKGHwTv8
	HojovaIg3OlnT1QH/lUaAu0bpuPS72QWckS5PDGvhrfECUv1q8I2aNwNnroFibq9Tao6HmYFGSj
	pScyniiIX9NsS9i42lSzeaf1/T/YB8hbOT4L4qxnsbXdwiyNkXOX8djl+NB0jr0LLcGopJmVOvW
	2tEvVOpfq9BYSfFBSOUseJZIJ8p4kBDf/XDBpD1v9sRte00/wtVIj7IIgeFx3B9UApQcOeL4=
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317316d6.3.1797238755218;
        Mon, 14 Dec 2026 00:59:15 -0800 (PST)
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317096d6.3.1797238754827;
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c4ff79a6c3sm1196594a12.35.2026.12.14.00.59.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Message-ID: <55522f1a-973b-40cb-b2da-73bd94d48d91@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:59:11 +0100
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
Subject: Re: [PATCH 1/4] media: qcom: iris: Fix runtime PM refcount underflow
 on cmd write failure
To: gollusciolorenzo@gmail.com,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX9jbXWFs4Lo2V
 BOvBraHYMdGB3GN2bp9ZB5/rAoxSA3WC9PrsKgqmUXddw8iPBWTy8RR1SWTLFgTFhjKwzmMPsjj
 P+1VwEcS+8bzNQHofV3DmZRlISn0+30htyFBxbC++cNOAm8nq66XbKjU0vKtnjW/2qux8QqUXjT
 XV+OX3X54E6l7MY+6ZIZZb6BB/fBrWpze5iLEahr3QYCkfDMKrIpRwbaUOTYfxtsVBXbyCJ6Cjj
 rFSPW16bIbyGZfKGpoBPMl0tiFX4/bcwTem46RPjH6bSnZj4x8l0iVZ3sYruKH0aWCQNsKSsrrU
 qj6LouPGq3bI8/wc4z3MGFWEq/K9Go5nsoVw+/OtjziW5rUQi/nDdt8o8AtXmD9IfIIzvZOC+E4
 U8PMkMtpP08egifOrjvC1ni3JRLqunH+MtrNgZTpsjDonQIO12iLBoOWgonAlT8RqGIuY9Jxj1+
 KJTy30ri8Gfp/RNtj6A==
X-Proofpoint-GUID: fjob6UY44KFxAAtr00ApmRAUfKdvJEuP
X-Proofpoint-ORIG-GUID: fjob6UY44KFxAAtr00ApmRAUfKdvJEuP
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1fafe3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hsrUSjEl9m-Z1vchMD0A:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX6WNBrgo7AreM
 uMXrHuCJJhSXQm+nVIMgLr3hqaMcpUM5cilxjdLRyv1AGLcP1lILbac0jQu4ToxzBhgdaNAdmwr
 eZ9wq0Hz/p8MvE/9wnR5jXS8e5tyyWU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/13/26 11:59 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> pm_runtime_resume_and_get() already drops its runtime PM reference on
> error. Jumping to the exit label in iris_hfi_queue_cmd_write() calls
> pm_runtime_put_sync() a second time and underflows the usage count.
> 
> Return the error directly when pm_runtime_resume_and_get() fails.
> 
> Fixes: bb8a95aa038e ("media: iris: implement power management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
