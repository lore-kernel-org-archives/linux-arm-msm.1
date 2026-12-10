Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893170;
	b=rpDk4/YuqAkrA9D6bKIQoENBZAiISIeRnZs4k2zu5LH84NpxLsH8AMPyuOcxD1tbX+v8
	 lPNNjzcCfwMQPJl9h9Y6KXXl9oDdgPHt+V2Eg+NeZaP2aY5CRj4FlFTs9Gh3jkgKcG5JN
	 tyr+4jKH7JQcjhrVRjeIkTiiBzV5LsxEs17CPQt2mgofC1U/qraH4E0GEczDGqTVpJKvl
	 EuwlNgg+0GE/RksXctS+4jdzbG0jmFPKfYzBcUq/RLVj4/2TTeJNy6ZTHpc4qibOgRBHe
	 qD9QPBCsafr/vOY1mIhxuFJWhJfNBwlWvGCkdAErw7AWMv+81KpWDVGmSfeSopcOmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=;
	b=ADnMvZ2KXiv60Xa/h6dh827Am9p8Q06fcsrvjtYgrASvQL7UAuvOd6nxx8AruLg1J2+5
	 GJO87lI8GDiUUopqH/NZ9PIfYNXU7cJYV+6jIs0TY9T5DXOiUlEqD+/nMrrPUOqwrFr+F
	 8z1yMfO2iOC7YzH0Q9IKYPgt7j6QCm9gKxK8GlyX6Ee1Lxs4IyPABro9WJHJsbtZ70W+2
	 gtwVjqopHomNNWgFCtSWoDIenH6xMH7uhupJR4LRy3T0m+a6Nh6+f3AriQO9Ju8kwSJ2v
	 Exc+Alu4dGHEaJ+iQ08dTyjRI8v/8RY/tM0TFc5u+0T8KlRAjV53QMWGGJnKqhdPcMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCglGZLr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7jiHRZD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B86606A69E
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B86606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCglGZLr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7jiHRZD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6ocwq2749104
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=; b=DCglGZLrtpz7crI6
	KrDlHaBrnpj7ab4ggTiinZr0jq59+YsJuuRSt19F39GSz9ipEGjC/2PhI+rpsvqc
	Tt5QgwsEPpuz5n/2bJyVDdEoeeiZ/cknOpeae9w2N6XOhKxI/dhViGjBkWArUBEs
	Qu9gWI/UxCU0HaZ9aWncCHoFsJ9fZeWR4SsUOgN8FMiF+RognG/3d/8quoHozAi+
	pcN5xkbu8DAe6dqu48KxsaRRsUx/aw4X8DfdOvxkmO7Vq7QGDiJSu39yjixkFqXf
	q7Y9OFw6CZTFP+k6ynjlBjKjG+KYTek3M8+YO9i1YZlUrauds+pYPVqC27NvZk1O
	zTRSFA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbd4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:59:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so3510441cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796893169; x=1797497969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=;
        b=F7jiHRZDScupT1kcYxI7530I01996yUkgHopQJyFUmrCui6MQCfPTQzBQA1AiuFVUg
         9kfmRdL8UHXG6zw21MVdB+WYqYTkPaQzRrolVz1GJkLk+vAVzbQh2YAL4jj49vUQqP/A
         s8r3kgvrlQTarBnbo78BsDsFvLChKCCCZyivNIqmli9KItTLXuCoirsppS5fEPqnS7lo
         On4U2l3BiNHszIii0kmL6JcyBLlT0/b4r0K/pQLxoTl57uMxQHWDnksG1KlWu0hTHFTR
         S+wzfE2gaZeAMKpq8Rvp9Giy/okMJNcI4YNfzNidPKHDB6dP4tXUHoaIue8uDi4Ynp84
         b6Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893169; x=1797497969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=;
        b=xeLu/xFuEYJYb4T965Nonw0bL/keL3/gL/Y7vyTo7FFQZopv7UNkysO9FHBQzlbYBL
         KyGqGAHfBBihxcPZxAmDvUo7WyTVkAqUmc4VDOuWst16b9Asn1xGdAuB7m+zrQCz8UTj
         mDLvLVCg95ck6oA3u4zVrzO16jpYZbABRew+SFvvCKNfVIxasoB4mK7/DDLN8rvHYD+s
         /U7nSS4qYmnGcvamcYj2wmPz4VYGc/h3XN9pfCtQ492e5tA+TEz8AVvUN1k/jXCMmevF
         i9nF3vQQKd0PO+EdZaZYhwLg+STjv5NuR8a6PDLkXYZLZbgGI1vP3VRd5gTFGqCfserm
         tJ4g==
X-Forwarded-Encrypted: i=1; AL+hErEDaZ5YlhQDXyEFZv173lUKCa0A8nw+IXf3WZux00oOG4JJG5xcocnZxhIQGHs4jFFb8m8bgk/7bNkJXvdk@vger.kernel.org
X-Gm-Message-State: APuU4Z/BzKK7+JBqIgvmVod+hIui46HdhIWZbrbVhWuRJj+2ttBnmO6G
	I8s1NyJgG7YDidC6e8Xdrx6xsC6JPpq+J61Inmsvh5WDnYZ0cnazBP5a3epZOEMW5fGV1vhHnaX
	kNq6BMvd9QJT+GIpYVXc2b9Whi6pmvfwc5OjrfUbfZdPkKIYf2bJVQ10ls9Kq/J6MNtXV
X-Gm-Gg: AZFdTZdVB38cJtcu7F3TSivpC9opXm9mSDwI9t+JoPvmEoqiYqg5Hq/PxB7y9TJ3nlT
	zieC1Zz8NHRGX/BLY7Hgc/ACiO1oFriEVrxuRR1L+LB5h7xm71XSOsJ4eXO9I04JTnbHGLAvILq
	j62T6dEXReARkjcQLRmHmPTCzpaleUpq3r9ZsFZXvDacnjW6Uy79fZF+yaoTnmJNfeZvQSAzpD1
	CMDnwQpVCyyVSyuhFkG7D7LjVzfmAGj+nQBG/pqgutnQ754zrl/QfZBGLSelY++db4mOL/G3sK7
	WIPEavBgrB6l/aRPpnd0JKo1sG2Uy44ctAfVatB7PW6J9YsyCC8JhQe3AhOkZ+EpOVK0nPblZx/
	Ja0jMs3M6FZgfV18AT3XGGU1CGi1oJ2DQImKEP5Zb2A+9W/D6sG0xK7hY0LoPwO98WMaKQoM=
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr57146881cf.5.1796893168301;
        Thu, 10 Dec 2026 00:59:28 -0800 (PST)
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr57146751cf.5.1796893167849;
        Thu, 10 Dec 2026 00:59:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c4d539sm166754466b.59.2026.12.10.00.59.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:59:27 -0800 (PST)
Message-ID: <7b1adf6e-937b-40e0-bd54-9f6e387f8195@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:59:24 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
 <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
 <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
 <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
 <a549d812-9a44-47ad-9a8f-f414a3a4d1b3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a549d812-9a44-47ad-9a8f-f414a3a4d1b3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX6Qeq0Kw8SCq5
 S2VsNQtrPT6FDEsHPRN5fYlaHSfmZbeWbly4PHl2oxqS5yVOKujldj0CVEnEJQnjKML8AAttOE9
 bPMIaQ573S3So4TCS8U2rtdVeow05Is=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a69f1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=uBCImAqJoy6dynf9zykA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: tj8kpt_GECZ_pSHxVMvhefgzvSw6SK0C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX5TzFNi0Gnt34
 Qfn8u/7g7CYSymA66ypXwohWcAPsGB65u7KkgYaYU8fISIsE1RVmryuiSmUru3uFh2AKNdWPdgn
 v9dpHWr17Luydl/dFLqvo5dW48UuT2iHJzLJpXZWhJD8/UQH5OC3Wa9QWJcYCIU9PDL6zNh2tcU
 yaN8UVIeZPJOm0oqPcvvB8im6vGDns6gpupKv53uJKS+NphVPitWR00sEO4CCc4PFLjgXP8X2o2
 zkUNqoyO/XTWmLMXbHk3coGRXFRH1QSh6eRG94+vqLpo3Y0obvyWfsSsy6M6niQddzGaMR0SuHz
 5dMqPwj3NuTawXcgl1wlXItVHsb0jme9fzRqSLXfpcdhR/f31UNRvceWL3MDYLc9J9q+af4XvO9
 hq6b6nhO4RjYbdAQu8r1D4pYoagCfspGjORfumdsBQgZlVuzKm99ItizA31UmLfbcLvSXFCGeVK
 YWryEW6ALcVn2jHKn0A==
X-Proofpoint-ORIG-GUID: tj8kpt_GECZ_pSHxVMvhefgzvSw6SK0C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100035

On 12/10/26 9:53 AM, Yijie Yang wrote:
> 
> 
> On 12/10/2026 4:42 PM, Konrad Dybcio wrote:
>> On 12/10/26 3:57 AM, Yijie Yang wrote:
>>>
>>>
>>> On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
>>>> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>>>>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>>>
>>>>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>>>>
>>>>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>>> ---
>>>>
>>>> But why if this commit has been in -next for a while:
>>>>
>>>> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")
>>>
>>> It has been merged together with the board DTS.
>>
>> Correct, so what is the reason for sending this very patch that
>> adds a "bare" maili compatible?
> 
> It was sent upstream before the DT for pd-mapper to have its binding.

OK it was merged the same day that this was sent, I see, sorry

Konrad
