Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422868;
	b=R7pb+Y7UYyKFSdWOF2uUCBArVvWsMtQa+84bAHZfUMpImrrmfdfcQUqlPT7Z1Js32Fdf
	 86ehlJkAfzgkLqS1ic1dBK9WsoSsXU759LUh4c12nV11HemMQXV0KpJ3O2blJqeHEAFn2
	 Ty0azEMoHYWu5wJcip/6o4yNFV4VffyklLP13I+3QiFJ7HcPatZy7sFwEzsKQN+CAUUuD
	 e4ZVbOUcT7VebCd77WacYpETur0ahnDIaC38aXn8Zpbx0s0HIpN3wirKdtI8aS2aiQM4H
	 zjfpHyz1d+NlFoaidEyRUYRLaYbXnEikNXw0PpT4yAEsAjR6KaIdFLoAh91weJciVEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=;
	b=KX1mw+QCcfcisoNGMnXe+mGfE0iENv3oWPm0Y3OcGx1QvdeFA8ZfUS4NO7435Oo8t3K8
	 nDwNTMNv1UdEA3C79G8GOpug6mjCo5Sj7yGYR1aFeh2lXWOyHl8hk2E9CemEHzJWIG1zs
	 s4Ldtkfrk05Ri4rrV4AxD6Qq3X8ZxynMKZ1mRBB/MIivkWsOwVcNqV9JObj3/9ok7wo5T
	 vWHOc542tmneSdLPF7hyovXut0MCYyyvMOGvimz635NCXmP4HBmek+x2USMwZZSzwlNhe
	 Um8nUd53HPMzS6bGKVQKF+WNZUMK5oz3Dlo6O4uS5YiZ21HCvNnmay90QNdiTTCFFlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SX7bOi6Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZiZ0db/B";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A81606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A81606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SX7bOi6Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZiZ0db/B
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbefs259670
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=; b=SX7bOi6YirZHm5HF
	Pd9VZtbWGEcoGQjwFshOE6dAR9UBpj/3KZKZKI/4272n8XgrIphu+rfdP1OxfHAy
	+NhRqvZyHbMM0MxYsfrpmalKYBn3dtGPnH3g7o5WPzTiiEapdp1N24qVEirvjw0E
	szLRt5HkIR6XJKKcLpEGFYJpYKWIbYt7gkIW55epTHmapk8UJ6afxnIVCx/uzu6n
	iA1sRzPyxYZ+b/F2HgyIoRfWHm35ZTE/pffRGJ8zTSy15/9PhVU2WEEjAQDMbXfs
	pgXOR4KeNwJ4JD6v7g6o8uBXMYT2TN8rDPn9P4J8pyJphieo+GtylBz1f+gkwd1m
	jCVsyQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gmfw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:07:47 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so148302e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422866; x=1798027666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=;
        b=ZiZ0db/BYLKn9aQVh/cALi2hGeIjeJWQkNz20+ZSNrAg9a749CSFd3B6m/g6STeSqU
         swbjemM61zpSZkPZatgcJSisXkkvkAttH+gKAHTCac2jQn6P4fvX9qZmebZLel/N6Yyg
         UOR7/1xGiXDn3TdDMF+lJaXkIpJYX+ft/QxS5KOc4hGmNHI2CCSOMGnoqYMBF736ABTQ
         +5ZJRTSzRj1BOpeXmyAthB5vv2n75zBrNZR67Zq/oPKtKDRxSXeOGw8h8URoaOT8vcY5
         CxQPIAR5fCXWxK8cNjwqCqw1EDmVcA2ZrW1bgOhxvlrZsoCazO7y3hpHUErfwTS4XerT
         PFLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422866; x=1798027666;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GM+jIoW4Rdiu27CLa4JdFd2xEY1+jQjGEAh3+MCXjxY=;
        b=VyzPk50U3/7yQyMZ7SXFU19N6iXGkkHK0qKgo8rL7Ch80sE8WKULBvI7hxx3/eDFut
         i/Y6XsAAU4FpYt3Fc+J3pzyTWqL8dPm+VQ2237GuZOxc9djJRwSgyarSYHC/Pm6yg4Nv
         5GcNdOpYVnbEwzCcvKOajK2C/di0v0HPr8umXIf9UEZ9rUkt7cOxP84dxs4LK+oxvec0
         q7cAANyNDAlYLT0pz6As/taKs9SGn/4ztYf2bxeyeR6+xppIfFqOTwOBb+3elpTjcXev
         LkEeTtl62KXMGkWJnq1Ut4K3/OCXpS5TrVXJMFtyn6NmpZbZ8eX69K5rIgqkAgBnpqR4
         8xqQ==
X-Forwarded-Encrypted: i=1; AL+hErG0VeAQRD/haX0K77mttSl/9esWoRBJPrcl5EdT70l9iBnDxxSrhpIr4P+2lY8N2EhrKWBPIyiyO8Fvj0hS@vger.kernel.org
X-Gm-Message-State: AB4q+uGW5Y2k1URI2CbdTenjfyyPv4YMEPD0W1h8izBggd50JVSDnIVl
	9CRamAgi92LmFTMERbcMRC50A7e3Md0/zX+aOZ2vMTqADZ21eYdGkfmnx/70DSSvUr6PtKwxSoE
	oz9hn9abcSYz67rUamxEDFdktdqyHG4JzbbonezjXk49RBcNTkxEDTRckIZpqfhQVqct/KUvkhZ
	98
X-Gm-Gg: AZFdTZe8oEfngEdJuoI0ZJ/Pfqn9XHRleFqVE6lpV/rqwXlqRg1ZBDz2TmSEnQ56q+t
	9seWmejVTIJpl5fbqH+aPKJ5AbDLtPPPPWl/bdsQU0zU0K7lhmvGGyLO0zb6nCgadvVR2QLUcUn
	aXq7KYxSeI+6vxOYugLfyONiPLDC7kbjkBs8ShVTWDuqb315lp03ydo6SiSA5L20WbbFcezMvEu
	W9knUcklXddsKAt9jtzpMTeJ1mYODV3l6MlZOqKkrp9vgF8u2pDuwy9mZumi+8wjfg3S3aVLefO
	etNlZPGBcdh71AaUpoZd2ui3bFHnJEQgVCuqZ3A+pBJln4cQX8xN+L49lFwpNkjPwHjd2wtG8gX
	ZsZLSSsqmBV9N0HR7ymMcEG38EpWXhwvtUiKSndSvmSTMny3OKbFLQECyE7HzdzvPU3H48lzi2g
	gU5hVIWg==
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1252200e0c.4.1797422866461;
        Wed, 16 Dec 2026 04:07:46 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1252179e0c.4.1797422865990;
        Wed, 16 Dec 2026 04:07:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm70642966b.67.2026.12.16.04.07.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:07:45 -0800 (PST)
Message-ID: <006c13f9-036d-4e9a-a22c-a57e39462658@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:07:43 +0100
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
Subject: Re: [PATCH 2/2] soundwire: qcom: decide on clock stop when suspending
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
 <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9F0cVhMKcl6PX5BCdEtmDf9MtBUIDo2K
X-Proofpoint-GUID: 9F0cVhMKcl6PX5BCdEtmDf9MtBUIDo2K
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b227f13 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mc7-9WEbYRzqC53E5qEA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX660a5cRvaEJe
 I2eTxD/iOUjZq8ln96qg+H7M2hK2fZETyrLE+L+iQiyCMVq2O4apJJvDaVYwORTq6aNGho8S7H9
 rW72WZis29IQvQwJbPbNi21OHrYNRx4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXxgLht7wWOsXL
 wLy0J36S/xoz6Hcw9kVpgFZmgeDHBY3JIDu9Rd6UYbEa043s4tuHl79iW6U/t5vQGrYWVg/agbQ
 2x/8zctxRvTB70BQQMKscjE3ZdjL3UGMXOMJtXJ7qE0XUxgBQNqAP7x8JrnCEWTIFf72ikEogA/
 qpJwg68DpvMAGqKAEkmZfvpH1rpSvrpD3WL/qTXTvOj6qFL0N7J/j7qLNd6XTeiJKVHKs5O8HsL
 3u5eAmxLqYQ3jdO3m0d38azngyZuc8Z7bKVMDWhv0ioIEWOS/fDUnitXwRLQbCM9OZQe2lTXCAo
 5oNGTzPvIcV8SmiEBqYTlrrvtrBzDOIvwAqUnJNSybaxUaqsyO37Yxp91X9IS1OV3EGXnrBMzgO
 VzvYHHu66QTz31nck0Eb466jnwFz+rfQmn5bvIeDZlUnkE3K8Hk05VrYOAXN5cmuG057iTcQ8K/
 z4ubCgifx2l4ff1j9hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 12/16/26 12:56 PM, Dmitry Baryshkov wrote:
> On RB3 the WCD934x SoundWire link at times stays down after a runtime
> resume, and the WSA881x amplifiers on it never attach again:
> 
>   qcom-soundwire wcd934x-soundwire.4.auto: swrm_wait_for_frame_gen_enabled: link status not disconnected
>   qcom-soundwire wcd934x-soundwire.4.auto: link failed to connect
> 
> The WSA881x doesn't support clock stop, so the controller has to be reset
> and initialised again on resume. qcom_swrm_enumerate() works this out
> from the last device it enumerates: it clears clock_stop_not_supported
> and sets it again only if that device declares clk_stop_mode1. A device
> whose driver hasn't set its properties yet, or one that isn't on the bus
> at all, leaves it cleared, and the controller then stops the clock on
> suspend and resumes without the reset.
> 
> Decide on suspend instead, from all the devices of the bus, so that one
> that doesn't support clock stop always gets the reset.
> 
> Fixes: 4830bfa2c812 ("soundwire: qcom: set clk stop need reset flag at runtime")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Same as

https://lore.kernel.org/linux-arm-msm/20261213-qcom-swr-system-sleep-v4-1-1f94cd0d842d@oss.qualcomm.com/

?

Konrad
