Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336796;
	b=pblsJeQ72JAwYEgsfZBqQIuPYZV0R9vkOMSbirh+r+qvRnGas6A8q8zZxp6neCkg43dx
	 k7IXXekThpJbQmTWpdbZbKekCIIggot41YOMJk4sR7f/QSCnpXlDmYUW+dy3wkBK5L4VM
	 XDw9TytlL6wZCk+YeeVDJSZkMEBZhBxphkxl3FyTPM03SJAARXT+2Y97yazQ7MXAyPmRt
	 Miej6AMynzWnDD+VQtmvadrM4A8T+/TV/xYRgmgegzSRKk4DxHWjx+HBimS2E1qdb6NuM
	 y7UoEEA3CfyXWvcviUaSLh9Hi8mY2SfrgDG66uVvoBsV2VxN/0R8qnn3OLnXTGDF87w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
	b=gSya0xrCLlnxzz0afESoji4bJ3hf623qqaFSm4nU64SiUd6PSZ4zqqIagPEkLcDZBbuh
	 RDokXIiRdeY8E/Xgrpylo3IkzWht4En0k0taLGJkY1XNEiW9HBzeRBWX93q6ZdPSaC/XM
	 xIPzqAUIqhZTswhx07/J/UixO+dSiSEte8dvoSHQK/GXpbsnpmMt3KIdrXL0t5MCZdqrY
	 YD64Oy4BY8F3qWW+moGUUvxL3osBNSXYpa4lRDlC3h9whYcXPy7Vf0w7lZWtKLr1+jobH
	 IDYTm4cWmnTUYJKz2rb6ncjWNHz+rwF5tB0JXpxGz3PmmRPFQEcsxVmgGkdQ3lvFD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljm572gF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVyDX8BF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDD5606A69C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEDD5606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljm572gF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVyDX8BF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U8482434314
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=; b=ljm572gFXSaDlstK
	xWBdMJ6cDglLJYfygusO5u4xmIlHVev2404gwX4m/O1BRs1neHGhbD8oWNiWUCcx
	PrPgKxaPULx4ImlPgMHXWferpyPxYVsrsinmAcw+lKG7gZthhGBjlemvMVeBpYnd
	Ix8W2LNrVeyC79ia6WJg4MFf67Lp2Cnz+qZ4fi551P5u8d1a3y1dJ+IxFhybiN/Z
	hFmZlAwxi39I/h5ry4Yr9pFbhH9E762JVNfKaf1kXBQteCtSR9EmQSghRNxpu/JG
	4dvoBdAAAXDJ9rsvF372/yR9fo4udaKESiZHiwypi3S+nHdBqCBifMsA4pbyYu/F
	3sjnlw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e19bv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:13:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so765321cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336794; x=1797941594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
        b=HVyDX8BFDtBhcAbCGXXToAftApnAryBUTnmb5Q8faT87LAc4/eEe1nvfAbtBFjSXDd
         0m0PR/6hvW2FqkCVFwkU7JkHOnNXvOEV5zcSlezFZhms97eVPzD6xpKp/aG1UNvveO1x
         1BoEkQ0P1zjtB5KemUILIMBiR3vMw27jFkeb7Yb5irMObsP7amollA32DWbRDZN0Hles
         iqULSHS9eOVGtMj5rctJ9mnhYHwlOXECK2ZjSOO6LhieFL9rZMO9AJX6pgC8bak2n/Eg
         SPVKGPn8LUEYSFvcxlLp/uQJw5GAQvnWCtNIbSRzTFCqw1qfYUIWK6/2wALABLHHJlff
         mR7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336794; x=1797941594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
        b=EZns8XdY/woY2hbYfeqNZJ+B2vfI5BA7YrA7wqmfwrP1LXcRH0KefpyTjN6vM88CLY
         jjtDevGDNlNNwfFEkThQ60olguYZpUgeylLaZ/9/xuyK9S0BTxbqvbWeV0oCLN4wr+L9
         0fm441FUKOS7vYbUQUIG3yRrYDKOplPu+x/cWM1AlUoXJzPJbtFmm4q3+pMYbl7QKDlU
         cL1kfaOmSDvy0wxAAzza2OrmJloHLN81WBqHKdO4kw2v1c4YZgghdqmYLgIAwQFAhP3u
         t9fvIYi0/y5FRO17TQteAe1JLrSMAxGVUf1KXsZqLKQkbcUwfob+pc4FGWeOFoSGFGkJ
         T7HQ==
X-Gm-Message-State: AB4q+uFB0A+nQtu7FF/6yTUf42kt0lqPfVTFzrEZa07+TzmQvAIRPPHd
	7HXKUefvx6rqV2dbop3E5/aoMiERWwMDDRCMvlEO+sDUVnkbBJKtl5K/6YAHCN/XPEBLSGQCgGQ
	vNwhteH2Vgy1np+SUsnXyDktm+6doCoYVfX35lETBdAtBDL44YPA+FwSOvdwMdpmNW9Dc
X-Gm-Gg: AZFdTZfoxIclK0vgZZE3MN3v66tlQIPlOVSh4QONGBZ2N38wppM05M+RsFhwXtOoKS8
	hcc3VnocJQbjx9HFoJ2yerG58ZCrIi7ZEsH8ttgab5eQqDx1I8C9azpPasFtgxrEByH5mjnmylz
	+RdUCxYGUhJyXkI8a4Fk5bQ5M4mttQi3YQfRXrYUPkZzgMvIFn7r2kpJqcJpuH3R3MO+EQ1K246
	T+dTt6psi6lOOKqF7LDuPbGEo0N1vRr43rNZSk5704ZELCDYXimKuaVJ5hPP0Az6onWRbjAiCcy
	kNQP1+bfoknfg52wE0aTvKoaF0G5CKzxHhjn1Y5PQarGv1zRqpQkJ5ykaLDsb7hsde2YrxgLmuK
	nb+Svg8G38BWRpqukYw1ZsmNmElEXR+kfHQuyjnZ0CtLAD+mEHIr4WlGAt1xg9U0mUDOnJVI=
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr10684921cf.1.1797336793995;
        Tue, 15 Dec 2026 04:13:13 -0800 (PST)
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr10684361cf.1.1797336793458;
        Tue, 15 Dec 2026 04:13:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578929aesm52053566b.57.2026.12.15.04.13.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:13:12 -0800 (PST)
Message-ID: <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:13:09 +0100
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
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX/vcD4KwXFUOa
 XJSMQR7XPljft88IT3HJBYPgIuL40Bp1CG3pTp65i3XvThUCSdaS0RXThgw57FrTbrRuvHDnjFo
 XnQ+G/JVLcg18Jo2ZeTqSIwH41dg+98=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212edb cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MppRpmRckssD09cs1YMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 1VSUudS7K5K42xCCditnuWupul0jTDkD
X-Proofpoint-GUID: 1VSUudS7K5K42xCCditnuWupul0jTDkD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXxjUPJtvbyGnG
 mlprZLC7x9pcX7QVktVkh4p1OnlZNcJSopEbx5SxCd6XuI2Qkcaa2uIRHMoXSlrvhNbeC+neWi1
 Y0+xVyD633bzwlF3VS5LEWop07CCsSa4v7iTgcoA5op2zyIqD+4MyUx5lbBF7GCiy1izsNR83RP
 bclc4MoEvb87ZLJOBQlxicDij1MWyvotZm+QELFtoxxmi+4+XtFCVHKH+aTNn4BOvDBp+Nqol+P
 +C1wDkE2myWDy3jeTYYhUWaRMjaxBXxMvH6zNF1N3CKNW/tdDXT++aEdNXaXVbUhnt/enQ9LRG/
 i6D3yX1x5dU40MFftzcZZ4wFrxYzgGeg1bEVmpbagXtyQGthxZv84/xGjmRyfUIVF6E8XSPuprL
 ViariXX3BV0JRLnNt1Ds8jzz3699+8/z4zVEdnRaMPC3tv54r/VnvASVovbgILflFSBbLsIjR2o
 eUIXPYDl+OsKA/GJPYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
> preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
> keep gpu->vm alive, so its SMMU context bank is never released and the
> next bind of the GPU fails:
> 
>   failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28
> 
> Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
> the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
> pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
> adreno_load_gpu() and would orphan the previous BO after a failed
> hw_init.

Can we cleanup as we fail instead of a "if (maybe someone allocated
at some point)"?

> Also shut down the preemption watchdog timer, which would
> otherwise fire on the freed a6xx_gpu if a preemption is in flight at
> unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
> a recovery that would use the BOs freed right after.
> 
> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is concerned about a possible race

Konrad
