Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337034;
	b=OaubEM0S9ePw54eVp3u3G0+FhciscX2vJIKJtrQvKUkO17HK56aCz4VDzUM6GDIHzQA6
	 4ddwIecJMBpAwmU4RE/F15jIwFY064LuA/yX+YFRxYw14nA+QK0Ykv6wzEMvkVaIug1Jp
	 xLnqr/pQliRg1HfB4NZg4M3tg5cZ0GJPD2xthYCH/vCEJmdcjAdZ43Z1btqypCUu9/5el
	 qXZ/NuAC+Ks2FFFP6UTt6agmwihHqktFld7gZnhyaogXFvHVmyLYMgnk3x9cyXQnGVvKm
	 FTz1IMXiJsG0N5ct0caW/TNUH5DnrOry9KnlnG5PaPrY9Xbp7K92jVUP7GkGl5l1r0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
	b=nNpsk5SJS/le4I2BuK7E7g/u5dvOz8UVo/iahf7HYviVv0at0IzGlL5um7jcTCXKD+k5
	 Y47buvKd0VJJcePnPM646R5A7gaoMaN8w8Kv6Q1zsw6Dc/CYrnEScTJLPK6dBY44Gsi1M
	 TufqHan2Ak8m3/uIVRqMfP8S0C85F6EoIJtUk7pUa6bt26AkFP5fn/VkUf8MpYg0MpRkG
	 vL11XaEfJ3CxcP+Y47X1wL4edsuiA4MSdLc4GNUY0OtuKDgKZ/QOA2yKUzBTWmsv6PRcK
	 Ac9BOMPf1oA8jTp3nlU7aF9fnWZoHDVWrO4FhVygGvqYlmDEBMQ27eoQWmeaAmIKfmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fHSG6GOJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hwfo3U3u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A554606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A554606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fHSG6GOJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hwfo3U3u
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAdLSY4029563
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=; b=fHSG6GOJvnIEohj1
	j8EJ0gAvANdX8Ft6pBQg9tgLYEXWEJzlx64mObDUrTEwIhCqVw1MN4Ww0rVljGt1
	7UQ6OqGOIz1flI1vw3eIAbg/KlWC8Tu8q4B02clmvLylyzbGbiorcHiXAhioRicv
	uUjFKlot9RE8Vs2OnlYYxU89slRnAdJbFsnHBHLxCvj0MBlHsrYNZrs9vHV17klb
	YWm5iX8Zib3EIerbGAkVLLugNU7a5VULGIGnCPtoKapBOLL3RpQmrpYc53bbUVeK
	kMBP7+j+Tx6KQHUJtt+qeeu4nQc4j1ko87UHLLiGeaWMnN6S+SXCVKiKPdqQenfV
	lVlRNw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09rkx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:17:12 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0282786c5so28107e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337031; x=1797941831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
        b=hwfo3U3uDWdJsD0RZIpQJnKmmgk4TNjLfTo+jruI0K8BQbk/K4idN4OAu73utQUrfR
         2EIui1Robidxd0Cw5eQYygalR88ilV7uUkPl81Rku9Fobm5jFgs12hBt65bYsRI2lEu9
         m7s1kdLGQ8H2XDbf+54c5ltYJDTa4CWF49omCXYodgeTOyef8P81yJXWWxXNF5ABpQFU
         3cSChto8U3tqG4NKB86hgL5i8jZpF5I7qiYYAG0jpshwuVYVPcOJnNBCgHF91p986gY/
         zsHED1YmFFNP5oAdaCq8Qy0IMCet37kWIs2O7BkJUqCAev2CDO3QtJ9FNZRAwF565kRU
         33Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337031; x=1797941831;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
        b=VoS59G3uFg3Bz4zgJAgA20hr3IzEJj1xkVCtllxD/WMKgyRVkFx/BIf94cZogsnQHT
         4yCzkmKPeiv9Fv7i66Bwu69QIobTAUiBTtVxZ+jRB7y2ARpf/iAVuOaUI09stJt+X6zE
         CyCOKZ/eY9b5zO2713bTFBa4kA9fWo9mRJ519zE8tcJKU+7hHwwwbKU9Urt/X2Mn4p7B
         gGzp97QTIeagMGPdUKuCm+tgsDgng6uvhJZCzOJu8GOZhZTPzMF6FY57BeRPXDRFxdDO
         BLB12JkItl1/s4LLJzqGqjtGc83pWFV7B8tnAe/gTVDvJC0+QP19EOu/x75vhi6cpquH
         XaaA==
X-Gm-Message-State: AB4q+uGjd/Kl7rUVRnU8uqgcIiv6fSbDpI3n4rkXTlFlJOr05M5sriax
	/gcjSJKhuSOjqNv/lBPSOX+fLEsSlRBoAqA4XXYYs4nz27nvHSyzxF2PSN/qHrb3X/a4YZO5Ciw
	rhnacSytI5Xb8lr6fak/SvS2Q9o5i2sEHob8Hm2PEjI81yFID5olmh9smL//2EN+JD1Oe
X-Gm-Gg: AZFdTZcgxjBAScgZzymtOm30AvjXImLXBhuvDgHnBVNYo/78UzyMMoTIuhQB0v0JHH3
	VJwI1UK/axzkvGWDYluJP1cbOQevmLGk3rHnVjpEFJrT5rgt3Cuj9RCuKxTLORWfxzNedm/kHwn
	wzYcbXMREVRRRGlK5kdUOqRjvRM+WAcw94oxDIB4nnOtR1YOK8OL01qAL1inIO/0JluTzBFyevw
	3lUhZvKFXhXRcYaboWBQ2mrJho279DMT8M2jrBRLv0+Phs7DGVgPcBLinPEBNkyv4zGwtZjmpf8
	V2BHZO+Cq2yfihRPDyvBey3TJ3t8FEqQyTaoFUtf4t2MEjm3NhXm7mhYbMg/hp9p0qijBsMuPkV
	z96OCvl6VGK5qUAmWZue0ZYNqa3/zNp3G5kp2DooS7YeAQKO2PR6z75VWpTK7eJUQOeNnlqI=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr6178936e0c.4.1797337031303;
        Tue, 15 Dec 2026 04:17:11 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr6178898e0c.4.1797337030848;
        Tue, 15 Dec 2026 04:17:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363eb0sm53891066b.4.2026.12.15.04.17.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:17:10 -0800 (PST)
Message-ID: <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:17:07 +0100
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
Subject: Re: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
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
 <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXx8Rn/zacP30k
 4wJXkkbzjr+fMhUeH/JxIcYyeWPLSq8N22livyQ3MnmwkOPKFSJiRJ/wJxR8uPpfHqAXB3jBtVr
 /g0PAoCo1dVg6gXcY5q/pp1XVEqaOX8qrz/JQ3PJecT/Ky3F576cGzc+hVtGsRZJ0iZdh069u19
 HDjUsnRBf5pQpjlMpphNF4UYsS5HcMn960q21UfEj58WwfPtvjylr5eZIZiK3bi8F6jn6BcTVc3
 yfY7IXsv0FP4o+tF5qkzdcN1Ihj3WLRw4r/oMyllgdn9CId5akq9dHz6z6spzVKMOfNwJ97U8tw
 QaM7Dsj9ZDMMpVzkPtLeIjecWJOUp3GKH4NyvUicMLU+FTC4rQSAPfk7aSLIDUh2/buyZbGvflE
 GlUzhw0lnGZeHZ4QNVc5beliV8OR3WO3nA6VaFMVGPv2Vr55DyKAIp6g8IZYg6DkjZEDjWzinMH
 hDLK2ZGKeTp1YIvH6Ow==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b212fc8 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=baIlw1Zp5k7f4dbZrEUA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX7nheU+zluHjY
 kUyck9xOlBN1w5M0L5lC79o8s+xAIyRuO+10prmIArLIxhd/PhmB2b1ONyKRg8QNTJ0Ec/XLUB2
 7+TO1irycz0FP0qR7+BnkBWerN18AWc=
X-Proofpoint-ORIG-GUID: OoOC6GWBE8PVKZCb7dVfPW7iealyT9_v
X-Proofpoint-GUID: OoOC6GWBE8PVKZCb7dVfPW7iealyT9_v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
> CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
> as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
> while the icache/dcache/dummy buffers of the new instance are empty, so
> the first GPU open after a rebind fails:
> 
>   *ERROR* GMU firmware initialization timed out
>   *ERROR* Couldn't power up the GPU: -110
> 
> Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
> instance starts with a cold boot like after power-on.
> 
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> index 48f61b62b58a..90d4bd72f9ad 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
>  
>  	mutex_unlock(&gmu->lock);
>  
> +	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
> +		int ret = pm_runtime_resume_and_get(gmu->dev);
> +
> +		if (!ret) {
> +			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> +			if (!ret) {
> +				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);

This differs between gens:

        /* Turn on TCM (Tightly Coupled Memory) retention */
        if (adreno_is_a7xx(adreno_gpu))
                a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 1);
        else if (!adreno_is_a8xx(adreno_gpu))
                gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);


Konrad
