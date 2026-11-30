Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028386;
	b=wLmStKQsYnwef7AYI3FoXXtMGZJMMFFhxIlM8p98sbaS1ysoJV8X0LA5Zz4pRk+UDMY9
	 7yhP3Gzjq5/L6OB9I04PBvSNn3eUM3gtY/r2UAHw7f47m/Fswz+gtw5kY9YGVavaJ4532
	 P4gYRZXuxXz9cea0zNbyXrDgdMP0vtSSRwFQygcDp7yP3Ou3dV/gxVjxegKp0gnd5x1hd
	 7yaeMDUxM1MqC1lOXC+U6wkDDB/vzV8MUhfrii3tb56JF3xIC0psZAb6lXo85SGQmxFzP
	 DUIyWzSoPUAbbLlmLLqlUJEH8YXQjQMnBtVZcQaYLN2EPcHQ7QILTCO/p2roFwPk9Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZOptZw/y7XaQE9tVIJvFaLnq8y3aMYCwlwpJGp99BEQ=;
	b=YxYl1c/GrT81drHRLZ41ItbFqjb+DQ1LXLAmtAil6iol30SSdLe/2m2DyeVuiInUh3aD
	 my7k3ppYokKZyTzPZzNh2AELcg0Ysa9n5wAC+SPTc0tyIP6XkZuxGRhxlZ1ho3wl7Ls1a
	 F7fyVmfjJyORWAAD8VQtQ6bFbAXbV5gAsut1ODQzREi+9D57eBMzcQdGLgp75Bg7BVe6E
	 5KEA5pEk/hRFVuZkgb5NZ6VkgiqH32UCBLfo+bRWbYl+GsYGUns4cnoaV0PcIdHkVe54o
	 cT7trm8L2Eak8IEJTwg5GJFJclRgYpTi6wixdwnJSvK+d6DInpD7u+muLJxtCqUZTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ody+dt6X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGBSVD+M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D357B606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D357B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ody+dt6X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGBSVD+M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GMsb1808466
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:46:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZOptZw/y7XaQE9tVIJvFaLnq8y3aMYCwlwpJGp99BEQ=; b=ody+dt6X4MPoQKP9
	s25nHzjqgqK60VqZNlJk+tSw9GOI+vY/V0PnWpsGnd3gwgTbgmZpUuuN9ksF/q9M
	JN4zxLiFSBYvpqqAp523RT+UcKC2m7Uh3iV7PLPjp/EpTRqFIhgSDTFNrvfmjrOu
	XOdBx1zemVawmV9B4owIqwS6NCdphGv2NqUe89y+O4MjcHlTzx6JrbroVQhB9mCW
	ZTxIgH2fJNrRlb5/DTllRn2r9rPUC+HkvMIgii2P3Wn2OdouPolHZiAf1ccQwjWb
	f431etT0mMX1l4Nsubk8/xQhPHTs7OD5zO6Oy/cs70H1VstcPYcSwNOECFrxzvJg
	nezjYQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5fqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:46:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16671861cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028384; x=1796633184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOptZw/y7XaQE9tVIJvFaLnq8y3aMYCwlwpJGp99BEQ=;
        b=KGBSVD+MpvRJ1pcvX3Bb9xShcbcp+13IRtWqAVcGAdbUyljXpJcr4JJPwvgX4Rc4RY
         CNFDv87+S9SLZhPKkY/UvTHpcXVplLn/0TRZXmiMkAAtnVySUolYs9aSMV7FYNU2FxRX
         rVkEopt6JXIdQAKoX9boU0CCWQSBQTbipEnlagFqApjFT+mbmqq2q7cLshrqCMoAU2Tc
         foUajwSRMFC4U/HbnHKWume16CzZM2umwrrqblChyoXjaWgjnGvVbpqEksMR3jX+dIdp
         vqG1i5Xj0vcSExMEvLlTTZ3hIIxtzLxqc9uTqCG4r0AMWEmhLdyO3gLqj7JmlBuAbO06
         jaCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028384; x=1796633184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOptZw/y7XaQE9tVIJvFaLnq8y3aMYCwlwpJGp99BEQ=;
        b=WzzTj5kBhyE2w07yyJY/KRW9qwLK0QMHCLh8qZ2Ngh8WBS2/ruUuHPwg8il7If+2FW
         pM+vkLEm3Zp9zzSfQqnZMUoRxHzN5WRiZkQ5m6XfYwDe+WZm/yEWVeqqfaHrUUpesmsU
         EECqI+D4IRTLvWFq72YuL40x8zOdf5yjC/wG77NnyzhkLh2QGPWhV4FOKWBT6YV1p3OA
         xyTaYpfq3GuR4zRdbvOHBnBCe1/PaPIee0fSnLIYpesRlDbSoqDoFREq29VhnSw2gdlT
         0sxSDAUBlePoZ6VB/YD43uVEix/Gu8sgVo8zSLNIGgXud990eO79t2PtKNsqU5J0DwrI
         pCRA==
X-Gm-Message-State: APuU4Z87Rw5wVzu5yVmgUCWGBzZcwcxLWYrxK6IzdiJf23CtHFSr1STy
	Pr0DXqk8F/V0KgVwKsNNxXyLNzfeeKU5Q779oMnO+uBnxJ8jeruyM6NnXWfUlkt8V+P1PJwx7s9
	hjBMYwEqmgI/ufzxU4w+6U0bbFQdssPaB3UW0dzbcgMO39dR0fRU75MNptSxfZTynR8DZ
X-Gm-Gg: AZFdTZf0cXMarOPBUnUqPmzfJnfR8EDDaVVNTvsLjEvV2Y4wCqj8PktRZsKe/BsjPwN
	HhMhVRN7rYj1ywI/7oi861U0ykIx99IrpzdxplMvJrWeZ7532Mcp/OxUrGYJUulQd8hi0tGE/cz
	nKsW3Ilyuq7Q5oaHfaDXTYu+0b4ESb6asSNkVJ7MG2IbVvPtp6SaAD5J4S41QPZPzYcxIut3n0W
	xHbrJLTE5R9rcK1qO7KwmZfgCVvAzQymMEaPuijOqL/O0d/xrypKxMoM+2m3zOB71ojJSaOWcW8
	6hGTWrQOIqFge6MPFNXGNSYIW97+rI1hRfI56vo09dkHTw/iSAvi8KPEQ0Jy1vC0R7BTtnClspQ
	5+D9qUF+bpy/ZiYuQJpj+ESfMSPxd6xAMmG4yeaAANJNCwRQDlZTq8XP6Wi90wU1EAVmWdRQ=
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4747986585a.3.1796028384190;
        Mon, 30 Nov 2026 00:46:24 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4747983985a.3.1796028383663;
        Mon, 30 Nov 2026 00:46:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9dc7asm1149416266b.41.2026.11.30.00.46.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:46:22 -0800 (PST)
Message-ID: <55b0439b-c30e-40eb-b6f7-13629d5117b2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:46:20 +0100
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
Subject: Re: [PATCH v4 04/14] drm/msm: order the display snapshot sources
 around its worker
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Archit Taneja <architt@codeaurora.org>,
        Kalyan Thota <quic_kalyant@quicinc.com>,
        Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
 <20261127-msm-kms-destroy-fixes-v4-4-242b0a3f8e47@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-4-242b0a3f8e47@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX1fduhoHJsUed
 C7QsIXojWnrrQLXdicB9sZBVcAGRYJrzHAZcoGIt2TCASfs+vgUVXnhpvoqQnU2lczVegD3o1YE
 EkAu3PJZn3Q6mEgK+l8CpXftMJWaEAqi+rbK24gDe82Z//uCebQnTrmftbRoWNFL7glboRbvZdW
 yfLwuyZyf5otnRL3iYYxWInI2lDPCDYQVyxlraO7ZtXIqNaXb3pmI/ygDBon/8/AVcz1kUwqDcw
 L3l4ulInVUSP5zrw7mYKUqA5m4tNIUrrv2Sk0Nyd+8XPUETacf7fP69wK1Wt8BYxwtWIP4qYFXU
 5//r8ABzvsPYgaBQ9Vi9KgJdDQSHsSwOCIeQb1jALe4j7WAcK4D8Jmu3SlX4ILJqksdEW9j33KW
 EAn9NbeYtQ3wTTP8EcVHF67CZcXXRFi1imf7sIourK1rqHFKbmNiLvSWoulsg4MrZYgcE/PVbLq
 vpDm6lzX8/DA0BhiI0Q==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d37e0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-IXtRQx2n3FGC9RCwc4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXworJ5GfUvKdV
 GYeR3S8SZhZlo9L/5TO9rYe/xyVxJbboQvo9ghhiO1NhqIfxWxIimAtbypY2exPOZ1ea6Qq2FxD
 FVjl1Cqoq5ygeaMIUgVz00JtSev3bp8=
X-Proofpoint-GUID: XH8iuLP7hsHp6MvWwECmzuqiUtc39wsP
X-Proofpoint-ORIG-GUID: XH8iuLP7hsHp6MvWwECmzuqiUtc39wsP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On 11/27/26 8:44 PM, Dmitry Baryshkov wrote:
> The display snapshot work is queued on kms->dump_worker by the IOMMU
> fault handler of the KMS and by the DPU interrupt handlers, but neither
> of them follows the lifetime of the worker:
> 
>  - the fault handler is registered by msm_kms_init_vm() in the middle of
>    kms_init() and is never unregistered, so a fault during kms_init(),
>    or in the error path of msm_drm_kms_init(), dumps a KMS which is
>    still being set up or already being torn down, and a fault after
>    msm_drm_kms_uninit() queues the work on a destroyed worker;
> 
>  - msm_drm_kms_uninit() destroys the worker before it uninstalls the
>    interrupt handlers, so an underrun or a timeout in between queues the
>    work on a destroyed worker as well.
> 
> Start the sources only once the KMS is fully set up and stop them before
> the worker goes away: register the fault handler as the last step of
> msm_drm_kms_init(), unregister it first thing in msm_drm_kms_uninit(),
> and destroy the worker after the interrupts have been uninstalled but
> before the KMS itself, so that the dumps still pending run against an
> intact KMS.
> 
> A fault during kms_init() therefore no longer produces a dump; the KMS
> is not complete enough to describe one at that point. The handler is
> cleared with the kms argument left in place, so that a fault handler
> already running still gets a valid one.
> 
> Fixes: 2ec5b3dc18ba ("drm/msm: add disp snapshot points across dpu driver")
> Fixes: eabba31a839a ("drm/msm: register a fault handler for display mmu faults")
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has concerns

Konrad
