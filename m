Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331959;
	b=gPLHFZD8969KzqqG+70TO6STChktv9YFw+e3/WYBtUviGdaN4xRokdGIJRUsApOeAGbN
	 9oTBK3+FsGwWIDwH1BA1zlHpeWreS9MDMilHitUmVZNLCA3O3gWfFsMJR3sfT8auLvSs2
	 DfKgYaBFRG0/Yay49o4JIhb08u5tiSHLLSLaoy58c/HpGRCRD80vMhA5cc/zQ5eMszMpD
	 BdwUr9s8Pxl4bN+dOVivrpKi11pmIQ6nhRlCAvHR/kGB88xAtfJTgMsiwJ5tOECBSyKU+
	 nakhI3+3nWVZ24XAukqY958/edK6UlJMAbut9cmGpRWYXh9eSsadhu2Fk8UxaPHTHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=;
	b=eFznPH1ltsYNTcUkLRWxq+2v/+Cd1TctaXSk3wZJIYuClT7awFIvc4hMBsr4pDIanVOZ
	 iyKAHD6gRnHs1ldZqTpU41ndgAWRHGTg+HXlYhtyMp41vOXPKxgWZVOe+TYJc2dNClpkH
	 qKPHozColsGAWkTFz0m89dgHzbE6mD0yUs/f1xxCTOdJ5p6XzfoT4btme3K5U4I8I6p8P
	 aVyo/l4tmeZrB4M7sTh9jYeOJSSoSWiAUHUBIGUsuuKP838FM0bpi/t3OJwq2G6xo4o5X
	 WDEapdRm6CDVbxTSPm1vZfuVVjJ3Sdl0YO3j7HKYFaGo7DNJygQJn3H51gVxg3M2ZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NMEs/aQc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JA5hcIzY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8200C606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8200C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMEs/aQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JA5hcIzY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAcLBw4029908
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:52:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=; b=NMEs/aQcmT7URDWI
	LnvlHOIgTbDlkIQcF4oDYCxHfbn9qx1dWqte+9AonpPOwpoi0KNCk+8b/wIg49uZ
	2RFWFyUx3ixYeEg2bJ72PVm6O+1RWfLWJtOvVolHRE/t//x7lJ8MbtevjF1RTprx
	W4qBy0LWtQGJiGmbpBQ7Hwfnp+CXTVmKYVLkVjGqqxcdcdcCMCxqvcrFRW+LUg11
	4D+C6Xc+pMTvcUDD1xqtvKChP8aZ3PPd7OjJ0n5jF8eXqDLcRtIgUvfYl24+DJuH
	ZC0Iv6U2hdjO+d79pPm+xlwJsME6qPOiJ/QOexlNbyPGZgCa1ERJtIjk8QJKJG93
	Q996/w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09cee-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:52:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso1639031cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331958; x=1797936758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=;
        b=JA5hcIzYmnFfF2CytgXxK3BhgBE3TZf3xMcEHxC19KhYFm3rN5QI3ya/q/qfclS09e
         XKNxtMZV+f/JDUh7MM4nJktffdfdme75pcivRmOFWtO8xwVaR6+HQ2lhfayKpugdNR5v
         cvlg9c1LifA6h8reBqFuwcjWyPzqHaUVczA5gQQJ2oWW3n0RnQ1cW74Ml3iR0e+ZEML4
         g0dH90ILjenJOtmvFVkk17b6SctxQfqq+P2KjD8YpJtBDY9Jl+Y1X91EhyMUUC3hVCZd
         AAfw23qB5iWaTHcaN86icp4RoUH4C+fhE3+0aMJvyUinq3DDGOFaCxn9uN/5HgOeDUd0
         erEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331958; x=1797936758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=;
        b=xmYrpQYDy3SSTW3ViAcdqd/bj+xdG6sXFlNa/8u1+oHV8gYwytPE6CQXrKxpOh60IM
         pS8BUH4eqnpAjdXjkf8w2q52LB2w+k9NPugdjNmYBBvokTA17gYZ2J3mYf+MoRDy+cSO
         8brt1lAyEiFJ3+w29I1sIV+sd4HVQzytJLF9Ce5ZwjAMTAhGUDtPD6m9UmjamdlsCsyz
         yJRjzYNaQdKQnLWCRFWjDT2nnbFdjwe+mLdOKf/l8/dZ5++0qAOpIzV7NemodtaYVBDm
         aDTOr9TdPyIRfFaKCGS2PjMFmROPvAPU0sMWAis9PhL7pEJT2g338BnwCVNaF3jk7EVq
         Uj7w==
X-Gm-Message-State: APuU4Z9FnEH4VlDBs+TUQbLA71Up0ysaFvOYZaTWG0vPSwkWodHAgd78
	31zjgKsRJ3u8lSuXoWqpVd1c0UhqwL4EuKAwtIY3I+n5Mod+/8z313JlcrTLtsTJ0HjJOubxQEg
	+Cqn7oNTRi01bjokaAtq9o5b+dgvePC66guZPKIbPw+6fUv7ybCQNYcf5+Z+X0uHXJah5
X-Gm-Gg: AZFdTZcCcKM5cgAc4qWWSxuLYa1F629M9jYGB+JcYX67HbFVTiKlM3Fa8mM7Z/+PT2J
	fP/lZKakJ7LegnbLhx5Anc+tfJoFLRzlpPcxRWrP4t0hOSUwY7PJmnIuOeh6aT2nuc2Wpxn1QT+
	P+3fDbkwus29qc2bM3E+qSTzT8aV5hLLgjSUUlIJ4nP0/8QgT1ikN8M38QFPHM8VFgo47YekLsN
	AaC3libylHtQzXzaszrfwiDKjGLF2436wAr58y+6Rdy8+xyJoS3elUNaKcuQ3H36FX75w/mR+i6
	qQKsHtAQkmP7psksA/6Q7pLiJRfObMqjQWXdkrMSZdJIFcI/ciRON9qEZzgh09Np8MN8vU+p09w
	YQfOldYDQXqa+Y4XWkVM4c/3t521WiQ4t2PAlmVTwiMJ2TM23IMiaAkpooGVqNKbbp/Klbw8=
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr35811801cf.1.1797331957564;
        Tue, 15 Dec 2026 02:52:37 -0800 (PST)
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr35811621cf.1.1797331957114;
        Tue, 15 Dec 2026 02:52:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363ecesm44970766b.2.2026.12.15.02.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:52:36 -0800 (PST)
Message-ID: <7f094f4c-2860-4df5-91a5-e40442b59fb1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:33 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix PDC extended SPI mapping
To: hekatombe@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX2Eb0q9vfJKrE
 DZj1zXUrp+hOgAmibmgC4+K3bs5DLfted31afh+Xwo5ns5UH46RWWhdoZtUlxg5IpCAh6bFF6Zn
 bTG8yYWfHlBrWaMQjUXFK18JLvZ3lYmtyOgIiurcw9kH5d5PAg5Dq7Sm6sPbKq0GqiffCdy4wnU
 8UIc7zM+TViLBApbMRj9U2xLw7zoQHUDXNHlBCNBO8HAOONY79n4KclEyJCmcKcGzIA35AUe9tR
 g30nFVgkWQSODykQfO2edxZK4oIkFXGlUW94ty9T8uWsP1h9eXlbKWlPBTmQe+7h46RDAeeIU/R
 dTmkSOo7GhdhcAO1BKZprlUlqjv/bhLs9xdIL8wtqOWcZ7qq8am+JiRBlSY3cBGYzZerJmU3uoI
 b8na7tP1Spg6oVsjPPRqXbk7wAQYh6SMmDzifbYwQpZAjX4HctzXZEhrkzk3YMPsuSwb1cEIsfZ
 YctLp4Qg4S2ZcEA2cbw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211bf6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Cx-xa0cHTTSHXHEr9LMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX2QrlZ/rzR7zX
 Gj8gXjJZvBftKc1aXY+TyejfVQXt0WjdLRQg+TQopAyO2k7g6K98U9v3xJ7vBuJgTBAiUOaU+sR
 y3Rno5YoQIriBs2qoLcoW9dAvc4Mpgw=
X-Proofpoint-ORIG-GUID: ElqyRXh_RUNV6qOfM-MKMkNAr1FxFI1Z
X-Proofpoint-GUID: ElqyRXh_RUNV6qOfM-MKMkNAr1FxFI1Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On 12/15/26 11:39 AM, Troels Vognbjerg via B4 Relay wrote:
> From: Troels Vognbjerg <hekatombe@gmail.com>
> 
> Correct the ESPI mapping in qcom,pdc-ranges so that lid open and
> close events are reported again.
> 
> Tested on the ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA).
> 
> Fixes: d793f5346645 ("irqchip/qcom-pdc: Handle ESPIs in qcom,pdc-ranges")

This looks a little funky but is essentially true

> Signed-off-by: Troels Vognbjerg <hekatombe@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
