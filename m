Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499709;
	b=Gkj2Pfs6giR7Dc3P7mQBp0QtQzvr2sYS7gHxoMSmF2Tgbtu/EyLrPzvhsu4Gfjb960Di
	 RW1clwi1z/7solSJeSpDTo1s3hXiQCR9yUm6zyOLqcarR/S+8in3hjO/Rnh5yUZTwJ4IT
	 4ZN1icfYphqYiC/zIiwhmTDTR1m+v8InzLRIJFabwO+cEEwkZWPYqeXA21zgWbVgN/i2Q
	 A1/YC+VWm/FYz1zG0BkSRx6AeXs4WmaOl2Iw1s2VIQt2MvvHXn2wNoM5mIsTmslhA3zWF
	 xDuww16SV7nTcNlRud4fYK37imxsOEZCe4vBEfjMK9NL4WRd33uz6KmrlJ09/84rl7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
	b=LqiiUSoBhH9lN6H70fuTXd+tJD69Ti9TGraHc2nXynDDp3yk5gjyBBaHIfffqw15/uVm
	 UIV9+4Nt0GMdfSrAHjguSLBix/eohF9QRlOBg8msg8ES4yN5VwVsqH6lTZpqyE46f9U2S
	 ovZf1Yn25vfHWOX0j6ojgmCAUVYaddlqYwgvtUIcVTQWJRu0B/lrBq2UBIiIZZxHm1KEY
	 1p9SWE/sq3NuUntySuBQHxyVJcVd/uyaPlemTBvGeaJGIsVnI4sdyqzVeFDnzrK7Bg0Sv
	 WPF+AflN7wpcA8YpK+4tTHy5irSubH+Vg3ylmhV95xvjV22ZxOwG6cQifrv2S+xckMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvYXtAlK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4oDaAzS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE712606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE712606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvYXtAlK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4oDaAzS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bkTd1417594
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=; b=CvYXtAlKEtaOuigV
	hRC9b7p1o+VBLQL33QKkXnc4953SqAbj8ItAICz0DwDEK1ZENVyg7KKPQPEj5UP1
	l9hRZTqXSp4Qg9+sBPhJTOxTlShIXa4oQP7evJLO3P1wdRTIU61VSDBsHOciXinU
	5X+OtWMSpDuoDzmAjLLUpuqHdffj62HA3Xw/to3gO2nxJ6sKlU78ca0jI7vKzGtv
	IKh1BL2Bt03ii2CmWPywZobdGIr+Yo+m/6kLCwU19UvVI+8y8ip8/hhqO3oOwM4B
	vgS2ansyMT6rC43X0mahH29sjNNMmodCFCc6DlP468widOF069Yy3PiLAI/C03zz
	Mz5tkQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxrvw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so867051cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499707; x=1798104507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
        b=h4oDaAzSfZTHAJ7liN/jojlQbG+3vnIc7fb29Vb0xEYzDn0czHAjU8C4TwjZDggmx3
         rF/0iBbvfibJDGjc/ItTyI4L6X8SJ94bQQWDduPGC8K/EeKGx7kvA244QWhsi0P1SCFx
         nBH0Vj/CEMl2KD8G5BaPJINty4dq+JSqwtWIvN4ttjNOS5ndxUm3SMJwJmernrPY3my2
         aqu92595EjEdI+/04h1jejoB5Nx3Vw/K9TuCYq/Ej70MmKngirc9IdeTIs2aN/6this9
         BlgBAgqHTWgFJwg6ApN20u1Eugg2Y3ghUWUbAhwycKyMQTJ58aFADFmDfieaZjGu9bwl
         065Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499707; x=1798104507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
        b=F1wgWjD1jpzBH2+PTeDhRkQTZuHJicdOgD8/nc+oKd5895hB1pWGsLJZokHkOKJ+0s
         Newu/RomgpFawtdls22nuuoibw/pGM4PHiAtQjhW+gTTqqQBBrHRikK4G5iNeN1j1PGA
         Us0XoQK+VMortgUIEZaaffBeTwuzOJE4pkUX/MBS32Kayt8vHuGKymnqEH1qvdpWyCHn
         RqZ6TZrqPdDlySdd7Lytf9Xp1QP+sGziV1Wc7e9grhtnzt0cKIKydMFgo2O7bccFzP0C
         wYqbU6m228VxPd5Hq/OmM2568m+tdunibMma9oYLKDpHI1rvzrMUBv3N4pQMr4rhySGv
         icAQ==
X-Gm-Message-State: AB4q+uEvxmO+JP1XAJDRZWJ9BYnvoiJFxk6EYoX7UfrogZqVUUkEdn3c
	h/Ppw3+sczakCi8GRPko8rYko4HVULYFud7qdUPw4eRj96K7w8xWysfKmG86yGrEmJiDVVNapld
	z9Y+XJdBaACcBw57JIzcIkBMdp3i1YiIAiXgrIZ+Gk8341el5dj7z1p7N8+3fK99kuHpe
X-Gm-Gg: AZFdTZeqna60YAgALWRT+h1pvamXkZ3X7vt5Dwd4gCopUhOr4uggT/u9wGueCxhh15j
	TEskJFH/aFGO81BjV8+4EHNJVPoIKwSKjh8NpgHk/dn4mHlqFvW75FiXDwVAJVT7IVurwsNdN4k
	BTMxxVDKw50ocrWf6w96ZRZ7l2Eee76dJB9zJc4CheRh9keCFRyGigWX2euiK9vr2ebCL0lYK05
	fziBAXP281H9azEjaLouZstt7JFhZrxpM80AroMudUi6pkwGrQXlL1UW0cuYkrZlOutRDqOmIdr
	b6G4cl/TuMkAwToHAsD/enHMclbOKf58gp5rDJbEbZUrAGWKsXJsN088lLM490HrhVoVsCydmOM
	5UyUzfixvEG79lNKthQkRuELqNM9Nr80dBw9MxJ2vqar5i7L5ZlDHFprlICvJrAFOhrVfFTQmy/
	xNw6QnDw==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr24005711cf.0.1797499706732;
        Thu, 17 Dec 2026 01:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr24005351cf.0.1797499706184;
        Thu, 17 Dec 2026 01:28:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm26987366b.58.2026.12.17.01.28.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:25 -0800 (PST)
Message-ID: <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:22 +0100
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
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23ab3b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Zr94wooNp8FjXh98CXkA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 2zjGi1wACuO9Mj7CSIM61ir5WXHh3Tds
X-Proofpoint-GUID: 2zjGi1wACuO9Mj7CSIM61ir5WXHh3Tds
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX5piLfwNtbg4y
 v1Z/pUCNh2bvwE9I+4MP9amUloZ9XyqIpAOXvh5Mg/d004sJmbCrV7jRo9EJxFed6utAMHYS6RX
 166QOHHcbxT+p7E+593LTCxuiv6ygy/KX11vyf3gNLq3BREa9bmg0psjC4z7hbozDS9p3VfUi1S
 O6+mNRnkRNk4pjeL+ZrIwzd01y20aXywhjcW1B0aKmNE8vLr0psuj4FKTXK9/CBo/HAhyb0Cxyr
 3oa9QTcGOsc6wwoAY30ICqKnx7sW5fROhprqNf0UWxW458HuaYJ9SA/amtLskLokDm30ZGIkMe7
 xOLy4VCTDetbUVdvBGcJD/3J/2Wl+0A4cnanMvsvXD7HvnhX3R8ycm/WXlt9rQDIf+RbPegnsWA
 DLv7+SAPLNHVjaGm8wgZnKRUpqSbWlwMVyxg1pF5rmUH2YeuSzavX+vw8VpDxqbUOdTTFRqXIKF
 Oif5Wan3lh61bmNaUig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX15D8y7vnCT5q
 6fogPRMTaKSB+uPRjZ/lwaPPsZ3TrjL5LKQGtGs6N0GEDOqZRao34OCCtCXBG6aP2Twy0anEtga
 Ux8id7EZlBgJpOKMJM6YqiZ4EnoLMZA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Unlike the rest of the A650 family, the A620 does not get its PDC set up
> by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
> sequence, the RSC never acks the second power-up ("Unable to power on
> the GPU RSC") and the device hangs.
> 
> Program the sequence from the driver on A620. Like the downstream kgsl
> driver, also program the VRM command when cmd-db has a vrm.soc
> resource. Add adreno_is_a620() for the selection.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

The Sashiko comment claiming this write end up being inert on the
RPMH side is intriguing..

For a quick test, if you drop this commit, do you observe any
change in behavior?

Konrad
