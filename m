Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639657;
	b=pQcDerjHq5P/ZhaytVpuBh+dDtI2zwBBlc+dW0zCA9Nuy0LhbghuUP02NbHsGQU2tUOl
	 53cUsPbr8f3AAemOcPIJZd33Lixt/L51WEhAu42dJtvYs6eO1v67W4+/l1m9gEqTVty8a
	 /TpMPe6tXoI4c+bfVBg7AMvRvx/w0a4cgzOVbPXZRh7gFpOZxblN85g6ATOdRv3FOEKZV
	 RZ3xvul54znosyyv7rvyvyZM4pdbNvnbSP0IZWiT00AXxplsL3PBOWljEhYZg44NUyq/z
	 ioPse4mMwjR2jnZu7Ad3yP+oHD/gNpdHwHoVtHvJ+lBcFNMfAl4seMPKeQSy75K806A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
	b=kstTTsk+xNwMc51+G8nYUMLPLI3L3dCGIHq3I0lUbA1WjjKkSkWVFsFVo3LbaH1u57A8
	 W/Oy9rTw8CHbU3ohrEQmaCUSgRpApeETvbSnaSIz3aqPu0XSN3bqvNOAJmDPcWjGhdJ9t
	 c968Ixh5GOBuvQA+riNBKcQzUvRPuPjuDXkep956cLxOx9xhXZRjw20LQ8JcBrprMSP84
	 45E+vttfG2/Re7O7pGEqN6tpllAqyNaCJ3eUS+n7sgVmcp19a5O0b2rW8fK3/Pwuxx8Rr
	 Iq4cFUc2gjSKc1xc9IhDtMHE9bvr369gPnMOuoNf4TMDpput7dsgUgReL3+ikCdRwtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7YAxIly;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsO44GWU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E0B606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7YAxIly;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsO44GWU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7GU840454
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=; b=o7YAxIlyCyhZXC/Y
	INwS4ogewglVDVIzirmeDcijYcO1pB0PfmXJB0ZxJMvyzB2qPdCKFJLMO3Pj1o6w
	P4cGcJ2dz0XdadAqOXXs7dWTqnKAI3Fy/XeGT0OcF5ky596DmSNa5rOOBZIvzFNF
	MrtRB1YxnvoWUeLBTlSHNsqMYIzgWrLKu+p3FO+38vWE4XuDu/hT8oxIEteJ7I+u
	2wJL4nmEIGcSLBPRjMzLGp11DAkX8yVYC++pPhP1X+nERcqP46QQEizX8Hp229nA
	gdc3x9FhmDPX7JXBl1xk7HZPzAX3VHOrUaIV/5BBW5zM0OxMjRbkWxJGAmvJQgLE
	pkDWCw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h26p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:34:15 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso6742111cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639654; x=1797244454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
        b=KsO44GWUWNjtxp87bLROYFfeQWKm1qLQYQoXBv2ge9bdKVO9AhZLQ7aZCwL1pnMBhz
         hhHKvEubeN2fwaRx/chBBjh11ElJkykj0B1kkTbX9TiBo28+RNuopljyHzlnh4/SKM5M
         LcI1e0VCtOKwrqmklTzFn0Did8+8zmBVOs28TB0c/lTzaUkBGFLnB0s2IOlvY/QLIUJm
         Km9OVWmesytHrkWZUEM5Dn3KxZU27E3aToerRcxBjHfTFYud+G2oFYKl6IZo/3NVM6+X
         iylIpaRqe5cNIyuukL+EFsbDGDXp/QFF1ThZz7rwtMeVcaX9y5JQeXK3z1DSzIX7vFat
         gdhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639654; x=1797244454;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
        b=tEb6v+snt5TezxDE+W1V2EezTeZX2NxNTV+dhlyrsGQNpRFIEy1uU7SRiwVjbMKTKx
         O3DWsCfy57Nq71LvlDGGatTUuxmMM4h33ruYnWWzIc9GQLq3pNIrQOas4XOdqnuxdQOE
         aNmtP7hcTU8Z0Yvqxxs0UknOPqs2pOyFBdJhBWgbhcK+wamcb38n8Yagc9SVrbKgGkqb
         eTnpjbPei6vJALsStzxPwF/v/wvyAiC2JmIgQieBPp83XREbFZb7Mw49lEaEJCTZb5Y7
         aMNkrCOmUGMvPheIt9YDN/oMP5JquSVb1a+I6AqbnjhLTgSM3Q7JQpid4vaJUqv1L2Wz
         hWPw==
X-Gm-Message-State: APuU4Z931oqezVY0EpQj+i6qn52x05XOUmGOQPHVPxBVmgDiZsF7Ox6g
	37M3AC3rk2AJ1GAPJQYB6oPn0H9Ki7V+fAZXucEVvVybLnR95sjW+g36iMIsDROYx2fDFNHImbo
	xNWctxLLew01babO1vwKBhzXjJ0aySs2aP7hnxzoqByoeIOqL3942qmh7TIHPb7BPxQPD
X-Gm-Gg: AZFdTZeYkAadcyS9CZNIkwxmkqPcWuF6zPHcun+6L2sjNQ0G+KPj4G+RevKiOHLfV+G
	JyMiQUgH50Vng8M7olowe0PEJJmaCP1E0mC3shWtaqDAS4xxEUyRwPFMPeOuMj4Zde9FgYVdQzq
	fW64w6zMUnNKqNcfF6z5/c4p8dnLMkoasUeKX1oRb1XgbiVLeAZDFgJYbkLm33RtZl/aoZX2RUl
	Jeo5rJ5GVCX5r2XoSfPPNvpGPwFFpQUEO31ixwobQroxcPJrU1qgo3eXWOOEiE8PhvjRA297AIv
	s66tOiQrF30tt241Fhk0/JlZ36zxuU39IzSj7AOOMQGOqAqPksOrdhIbPNJsLFz3u+OzjeoDh9V
	hOtL5dLWaGef1bgqbWBVjq8iV2ZQQzhX1O5z75GLEuwZFvClBha20HJ8h2tfVv0/IXKYYog==
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110534441cf.0.1796639654225;
        Mon, 07 Dec 2026 02:34:14 -0800 (PST)
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110534001cf.0.1796639653550;
        Mon, 07 Dec 2026 02:34:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fcf5sm399526566b.29.2026.12.07.02.34.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:34:12 -0800 (PST)
Message-ID: <9a6e206b-fb04-4c9c-8ac8-1a025769cdbc@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:34:10 +0100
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
Subject: Re: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
 <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
 <fa6ba3a9-d780-4ee9-b388-3b7a4e879903@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fa6ba3a9-d780-4ee9-b388-3b7a4e879903@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX2FS4wseJ7TfY
 0LELxol+DoeEYky8KJ29OCgslgKjzgj2GwKTiGp221x2nVOgDj0XigDgpDuoFkFh8uVs/RAbQeg
 76LFItT8y4jOg9eoYsXfsVvIrMDyeuITn57uuoteJq6WcrvfrZj6l1x/0R4ZoSVTUq1S+Sm298D
 Aq89wwwOk0aRhmPy5IBuw2ol50Wickuu6mnHkxdkmc4WJkXV43R4Frj/chHAp2PkTVdtIAfbACa
 GiU9AWkRI8bqeywAgXhLm5g6k2lRHiSiTBZOBimWhkKYTSXdMnuPHZb/iIIyYRArTvO10jai/08
 cPnqJ825iTWTo8AUSz0A7u2nB5frsgAsuVfF7o1RVfh5P+5vK74JExs3h3JshxOaCpKYj0Bmih9
 44Vh92WxtqGYSFihi+otFjdGn+tfg9o5i3/4kMgfqrkKvXvQFAwN18cCURxFR2BmL0IB5I5mQxJ
 WqAJEWCvGnhGc5NtOTg==
X-Proofpoint-ORIG-GUID: Wnsvy34wPtFsCTtgo6J2m5_SCrnracg_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX4wz/YklsvW0p
 1kso7CKhWKS/Ne/V56voGCf1UCRnFWFyi9372EnpDHx0aaEC8Y+Atx5VyhOS5uB5zsvIHrMCKyq
 8kKjBH4uZvrb3by7bmGl1FW4pQM23Kk=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168ba8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=5Xsz-dgqcaLEu_x9Q6AA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: Wnsvy34wPtFsCTtgo6J2m5_SCrnracg_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On 12/7/26 11:26 AM, Jens Glathe wrote:
> Hi Konrad,
> 
> On 12/7/26 11:23, Konrad Dybcio wrote:
>> On 12/5/26 10:55 AM, Jens Glathe via B4 Relay wrote:
>>
>> Assisted-by: Grok Bot
>> This tag has been deprecated for a while, checkpatch points that out
> 
> Okay. So only in prose?

TLDR LLMs are now treated the same way as grep. You can say you
used grep, but no one expects you to.

Konrad
