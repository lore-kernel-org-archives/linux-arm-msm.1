Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039471;
	b=JvyHcZSazmDEOhBMXW5qtvQa4Lj9PDbUpzrmELuw27bQLviXFq5q/xR3Gf6OK9dfyGEv
	 0SMsOGm5eQim2UGmakNCcuR9D5uhaIqDMuuJBBgpGmcJX30pTnqWE2KmQ6g9+NPa0yUgT
	 cYrMnOSPuE6efSJlS2+Sd1Th0q3lAMu0ST1oMxAWMEGF2ZYtdUjtMKXLZX/gIUwUej8+k
	 NlCoIknkqMpI0UObg+LvsWQIKttazb1/XiFLxgTeJ4zpqMpnAOWWNSR5DQUFlRtgrBGQO
	 TIlQGVjtT7LBP87IlZ0FJRx9xQjLyQArY7YRUUUD5R3GqHPM+2eqC441obLkax9wZ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
	b=Y6D3DZY1LqSn0FPi4d23UMa2dW04aOJpwoBN/Q1S3b/VOwos1ZH1P7IiSzGZhe+JDKrD
	 LkWwglgzaTnlrxCBXPMBpkEGIRYcsbQQf3ADpW7/dg6Ln8zSLmeaFlYm8HtItJ5+AMV0M
	 GiRSHDttmEJxK2QNj52Wla8v5tHhJ9QUkv1LbtSbdyVfCn0mDGmvrnSaRPt94cPQtRj75
	 Zr2dlUv8zuDUg6RQzaGzh8DEIqwHtHk+P0vFrHThIHfId06pMEjKnsDBZt3OvbhVWsNJE
	 2M1yjFXqGoAPMELeOgIsCrnD61iNgwlCvqwlvxYGvnProXG92kZmKK5I6wnnpOFTOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeE6KEZW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQ7t8LZ6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C37C606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 15:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C37C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeE6KEZW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQ7t8LZ6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaQXD3452332
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 15:24:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=; b=De
	E6KEZWdnqFrQQE3WZCEhwE8vEOimUtr3zJUhDLPCTcSm7syQVkWs+7/92QkUw7JI
	8umGmpQ9dw7KtQ2SE+0GXqKGNHY7LeCdsRZltWdxnBC/Aj3LXL0ydnFwF8AKRSbX
	Cc1H16G6jMgnJRyd0R1/qSXdX9l5n5F7s25AP+MI1B93hMP7dZ8AGgwFIFKVVdlG
	iZFZLCiv+nhxqqA9/OVo3tNFM3ooJszwS+JqLzp5scL+f4edF2NM2tP1mqX16QET
	mxRzmXLahGkD2netkU3OmYmLkqXVeQcv9jcx6w5GPbUkaq19pxiNUBg3NZdVccCV
	Qh+YL4HwbGhU30/k90/A==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5tbcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 15:24:30 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6820ec094d4so2849315d50.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798039469; x=1798644269; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
        b=FQ7t8LZ6OouUzCtKEXWHe2V+bK3BZItWTIZ+6vjb75FCQBW7JJ2/oEH1e06BcTaXdf
         shcUXqe11iN6tQ2yt1shS1BnvAbck0n1BkGNJOc+1JYjeBEWpLUSv3ngrlt0qIY3OqcU
         um91Irvfyv3a8/sJaVsGpSazQDXptsM6ZtJ2sur0XA80nJ6pPNlRhRLH4mETSPwE4CI/
         tI/M1tUMlx2IEm0Qenk7WW7VAPqeZwniS+oMphSPgF6VqTXPGMgaLbdnt4ocxF6rWJ47
         CPxvP/jZD/8vdT4q94KCmT+tIRmWSjw1FF+uKFs+9FR8VsL3Aty8mkbCVh+zrLVNbfI5
         BZWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039469; x=1798644269;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
        b=HsUaCu+G2AGqEL3bhyuYtCwv+YFeeZiA0Zo9O5aTn2AkWII1IpZfti2jClMJfQghJM
         GyNNdgrBOXdfXu4VBs2DetXmRcmR6aEWQgMfzMzVSo4svbCHBrgmn8taxmIpSIMga4V/
         gNSvr6JxapcIVhUXaJCiKLo8sqZZ0TnqkvdKvSOfP68qxVWEMgLvv/YeOZ9OtFWK9div
         Mi8X1lEfofxdnRY144/bQgOckuxpIW1L2KMwDbqHXNf5+a0P+sbYI0A9TBXRrYayHypF
         52XlRDYpi8GlNmAU+kV5yyo0OElHnZuJ/NtK8jfbgPOqPjElfsUIVRsAUNdXc8QAI39K
         yMOw==
X-Forwarded-Encrypted: i=1; AL+hErFIg2HbfCJbDAYEpd13Wg8ODaholr1Ie1LThSylQHTJIMZ2lUDBf4lpaLCDZ6umjaFtADv/kT15eC/4UfKo@vger.kernel.org
X-Gm-Message-State: AB4q+uGZraH0EBHnkRxf7xMklaTqPRLWhIxspmwjUd0F01hs+8iUAwB5
	k3OaKTUewgdS8BqaDvTuZ/fOciRKBrOnds+6XvPCBmuUmIxdF7j21KDI6TmLZegKQw8MJ73UXJd
	25AFtou+k6wqCjR1f6i0+3sUfLGem8MOcBc9oPJjAQqo/Us+tlNoX6CHnT95gJplBRCln
X-Gm-Gg: AZFdTZc+Y5yONvkO7pjBcmM43xoKOvYSXDLjJwbx+AZMtXRnVsNhbjunmmaAVmWZAxJ
	/olncsEPqCwNAauBiJDQDft7hJL6/095apf25miZ/9vDg43DmwXiw+ryStFTVCO6cBzHGfWg1+P
	hu0iBl5Fdgvz9xdcoeB8PyKBCTD85YBXD5P+rLfoVpEIDOPEEBMOREFpDyjl/qOPeThK89gTgbA
	h9+Zrfcb9KzPBAamBGYhvC3pnL8a4ESOHB2Qr8yqWXARGaIFrFnwjs/vFbOOgeiQOXuVVTYsqOd
	GTWtq9Z2Kpd2pX+bZ5Qkj06B32WLkZjYk4S2DgnpkYCRBnADFEf0SORbqzlwLuR7G36zrN17ZNi
	1JA2ByeOtbH+8vQeKRwfuPWt7XHhOmf8GeKnX7mIzZChf3cqmc3tpaGzA4cQZp3tdwq/MGytGvt
	HUlw7E2GseIuwTOPv28cVd6LFXXzP4WwaYB61szDogjL7kHJOWpqOWtvk=
X-Received: by 2002:a05:690e:13cb:b0:682:8de:519c with SMTP id 956f58d0204a3-6820eba1a2bmr1670345d50.95.1798039469078;
        Wed, 23 Dec 2026 07:24:29 -0800 (PST)
X-Received: by 2002:a05:690e:13cb:b0:682:8de:519c with SMTP id 956f58d0204a3-6820eba1a2bmr1670334d50.95.1798039468449;
        Wed, 23 Dec 2026 07:24:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6e29sm5730009d50.8.2026.12.23.07.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:24:27 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Fabricio Akio <fabricioakio@gmail.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/arm-smmu: Fix interconnect hooks assigned to wrong impl struct
In-Reply-To: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
References: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 10:24:27 -0500
Message-ID: <179803946763.33873.17570688648482780350@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfX41u4MXnM9ErX
 UwqQPQi4lnsDmAzVnaHNDD1KL5eqZFEczpCM+GyuH+YqD7KALulu/+1MHW9GX9UllE3MNx3S5X2
 sfJHdjR5N5QUtFrA9E/Qzzxpjm3RlIiSUzGmBqzPHmRItmszudSuCZD92D5Kj3zsssd7aPmuq6p
 11ujEmq4NAableuY7r6ip3bCgptNerb9lVAOGD4fVMa8+h27boqCoQyNrIocv7UcLJ2FW+Qa33X
 xGs6Q/VwD98L41zECEW8TaOhCyZsk2oO2y/DtkQDW3CLH4UY+YwCw8z5Zsz8ZxAeP1E5nz+4W7b
 WZrLiKd8YC7r8V1ZZx/W8+rojb6hrtkQPAu3RQlPIqSiQAZgh3To17/18pxSD5TdZk3NpMfkQ6y
 nAopYvVT1+XLXvFBKxCa2jrChtSOfbRU9RXo8RaRwOGP43rWpag4CiuP5zIE9D/VGmxJhAIJhY1
 3vkNfrhhrRWbR57BuPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfXzi6X+HEqOW1I
 mNAc9gFN8XuTbgcQyxIEnvzPo3AVTKQGTsSxaszB2QQzQOe+QbRDL02ToiRld33jDkmiREWJlZX
 bLaRXGYNTXcW8Jt4HY7sABnvWBjnbZo=
X-Proofpoint-GUID: 1PKbMLj6t0GNSt9oVoDMY6Tr6c0rICpp
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2be7ae cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=JDqJr-3GTbhpcMmxW48A:9 a=uujmmnXaIg8lM0-o0HFK:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-ORIG-GUID: 1PKbMLj6t0GNSt9oVoDMY6Tr6c0rICpp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230059
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Wed, Dec 23, 2026 at 01:48:42PM +0530, Bibek Kumar Patro wrote:

[...]

> Move the hooks to the correct struct.

Tested the same change on the Eliza EVK and Arduino VENTUNO Q running
next-20261221 plus your v5 device tree patches for the two SoCs and a
lab device tree for EL2.

Without it, the GPU SMMU never votes in 20 runtime resumes:
https://lava.infra.foundries.io/scheduler/job/741784#L2025
https://lava.infra.foundries.io/scheduler/job/742029#L2225

With it, the vote is set in 20 of 20 and dropped on runtime suspend:
https://lava.infra.foundries.io/scheduler/job/741790#L2042
https://lava.infra.foundries.io/scheduler/job/742030#L2253

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
