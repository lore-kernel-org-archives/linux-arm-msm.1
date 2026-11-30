Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051143;
	b=flrJStsQS9TMA2LTUJglDS7vQf1h2Dh/Kcaq9FkTvGXaoQptxZW+E7OnEjZ41X0uEIgk
	 U01KhFs0lBXM6V+hPOXU0AXiXpGJ5v/rHSkPoosyJudmbSDTAeGgD7kPVtpI6DI3rt/vz
	 P+SVSZnqAdiWI2aPPKaAGoFEObEDUsgVW6kBk4mdVp+ELBEuqYE2kHjcOMZNjNAC8vL3J
	 5NEjjRCvWIgfxtRg3aF2BVuowcbup9owPpBVQINHqTtYWtoDXsqJdxhQpqXuwZgC9+5VA
	 rEYO4Znj0wWIYdVtilfPUkfr35gjRmCxcSjhXp0NW2wLHp7Q48brrv2FuNeZmw4iBQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
	b=q56xhFPa2tgkP0fVGgBqYLJDU9EqKY6q3SgIXLjouKk7IIdO4nzjpaZfRKXjRjAnUFiW
	 aLh31r35AplwMdOd3moa3W1lYAZ0a1N2yjva+UpTHg1UMVxLFoIKlplVZlWCuYh1esEiD
	 9+H7wXUUHuP52j5ZP+rx7sxI6p/7jGDf7W4+tBejB8EcqfGdf8qU3XyD3HJeybq5Et3s8
	 p0YcEITVqf4yCNxPo9vag3djBxY0OJw1BsuTgrzc8ocLkpR/ZiywQtLFYihSv79l6Tay3
	 6BZqEf47WhepZj241Rz0KsDUJl86bRpUbTwsA81SSP63fQSLnSVi8pmPqJ1L4Pj/99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dn9j8268;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AV4rjORV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC53606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC53606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dn9j8268;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AV4rjORV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8DYw1056878
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:05:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=; b=Dn9j82682asBGXMh
	PTSRqNBJcEkvi+Fxa+3vxPKUDrFpiJGjMEA6TgZSidIFUXpxE0NpdRQ2RPaAECH/
	6g7K2W9pJNZY/hhCGE/SuLpU6JS8PfItxkAlR2rFx/sbnrpgyadGUIFJEaVZurDD
	TXtC+fTL3Wcue/LylY1Hejt1fPfAHBdrv5mlQBRWaqOH+PIH9l2YUqBLd8iiFE5d
	Zj8ZliyYHqa12qTxaNXig07pT89bBUgkH88BUyz5nUttmax2aHaay3IJCHm8LrL2
	SNg2Woj20DaToDlnFTUdIZ6l8u8a+zvAw77rhJYsikwd1yyoHftE+PS8a39K/Hd5
	m72qhw==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhuq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:05:42 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ce11e8723so1087883b6e.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051141; x=1796655941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
        b=AV4rjORVEGOIcF4RvhMOF7r+fdJ8iTgygBVZ/8H5/LScTrmr8wM373gJhDyduuhVAr
         uRICO2MPDJKC4+SIXnZ0cZz953aI/5jHx6w3Mj7k0gj9FZkbQGB74f+lB7siWGkRNTC+
         ez6f/cM8Jje4Dt9apEN9HcJaCm3owO38TtXyOZHkif1yS1+yP1dMEiJhygxud6ADlI9w
         XSnWQEapNHeSYqU7ZeWdrxPaYzRQlvDBbwzZvwbLmDG2gVFUEjkYUZnxoFgIizGrvuHQ
         d+XX9Xis0QnkNBzrDzxs2puL9AwZ0LxUpFSAAyBCjks+HeRWxcQoV8bcOUa0EstCnYsl
         SMTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051141; x=1796655941;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
        b=R8jmVlEnVsvnCFmTXzKJm6cPBK5xeJPF07zZNi05mOtjTJYiaFPoNcbsAa0c70o6df
         67SBGzJsMUhEM/lXi0fYBbBrw2mncuAtv3Z8ffGTAobI0UjeMaFlZF3ZaUFge0+OAyMN
         itAJsRp3IESln2XPM54jdmSh5rYuI1fMNDZq/pNi/1JskUNJVuIMddBU/eE5Xq3bQotK
         rCERWue5/U9Dx1DlOBWSm70bgeO6Kfn31G/pi7Milu9tDFMp1NHLXo29OIRC3bBj+00v
         172Pd9N0eXpiwpd4pxnGeSJuXEGcX4WGW185ASKbCM9p7SuFneDHnvdAd3in0U+mjBKI
         knXg==
X-Forwarded-Encrypted: i=1; AL+hErFZqHjAJa0kpgFrrc+SwsSRkvJt8P0/whmPjhEcV0OmEvqQyP6S4Ia4kLADHMEvLexfiN56EqqbxL8llO7M@vger.kernel.org
X-Gm-Message-State: APuU4Z88fpmW3tajj75x1j2AKJGK1HbM0Q1TBbZEtvfwsnLowtn2CDLE
	GOQscyV3HQbEBB5XLOx4sMySrfxr7GzvzrRlamX60Yuj8jS7+hW/TZKjP4QEV+sTkrEaAUl2Ef2
	N9uoiUwYkONUQyMy9fi1XR29QYRlvlFLVVFpDfPB9vVnjYZh0Ylve6FsQF9GATmJgjE0M
X-Gm-Gg: AZFdTZeCyCnGegb2D4N7cJ4V69HrK/2QGg+l1395VLvseuEC9ihKL1ze+ZNRhZ1c2+l
	zsSOwSLMs7JZisDyXf4byAFNgLGXmXgB8ApsyFgK5Hp+h0bM+t6F3lRuEDvnC8Yso9GlfINDN1s
	pj0OrMOyVlFG/OlmO6HgkhUD8Wb3SnDlpxUG9Ngp2c6waRdSO4fXR+FWIg2XSTfxXlBPIRhCprC
	t1QWsRkOKy5l3MuWUcb0e6xDN8kg64moiVCs3dI7/sz4DDwzBWAmSusQ6hFkHJSOhqfCaLb7t5l
	79JJvtxdJ6vJ3w2Df9mUDU8eSCav3wsBGMokK6eNre8zUaZFKNGjv5G5VGDZljv7HUqZOgxnhvG
	7SKlVAGx/kHXM0u/BNfLGR2jH/gxwxE4t04PCCwMQyXR4NvhnA7rVh5SXkP4Iiiii5kMtx+Q=
X-Received: by 2002:a05:6808:4fcf:b0:4ea:fd9:6979 with SMTP id 5614622812f47-57a09212573mr50424548b6e.3.1796051141504;
        Mon, 30 Nov 2026 07:05:41 -0800 (PST)
X-Received: by 2002:a05:6808:4fcf:b0:4ea:fd9:6979 with SMTP id 5614622812f47-57a09212573mr50424473b6e.3.1796051140988;
        Mon, 30 Nov 2026 07:05:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm14694610a12.5.2026.11.30.07.05.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:05:40 -0800 (PST)
Message-ID: <09801366-ebb3-4f95-9b43-7b710724a030@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:05:32 +0100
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
Subject: Re: [PATCH 1/2] drm/msm: Use designated initializers for the map_ops
 tables
To: Sasha Levin <sashal@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261130141501.1793800-1-sashal@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130141501.1793800-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OSBTYWx0ZWRfX3oTYbTAz/vgB
 MnIk8s8VUjsBDMg+sZpFtkVgWngHDDqDI3oihahfHSMYF05+g1DeOY4kvvx7pWsk3hzyBblh110
 BnLxIfjARSMcZEsP3ni7voOCV/iFnUOGmfH+oUJwPnOnyy3Hkbs97fu4d9T0FafIClV9G8BKOGe
 qcuMMzb4sm6kDROf01rOXS/agty0qPpareL4pRNHuo/sv9rfo1aaHIJ6iIVl5mKNcQvnsQ5QIpS
 M/ZoYOFOAJELfI2Cw7loeMbkVdB/sJEi0ztlYkhZ4LWLF63Y9NQHPojuu0IHjDyMw/isc3fpHtF
 39kzfTkEISbqvfii2d3lY64Dz7DPyufNAAua23ml0WumzygRSdYghXMutbWEKf4cbItfAVClWFX
 iHpJwuQaEnVye4VAkc+S6C0iciqFHwoLUQ7WE3oVca13Y8ZqK5PUEGo1dU0GHa9Tu7uOM29v6mw
 dEUmXUliIwGFQynWipQ==
X-Proofpoint-ORIG-GUID: ALBcZ_Sa-GqG2ureI-XpfCHQA4XxIk1u
X-Proofpoint-GUID: ALBcZ_Sa-GqG2ureI-XpfCHQA4XxIk1u
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d90c6 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1pQmoNPzxExxY7rTXPAA:9
 a=QEXdDO2ut3YA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OSBTYWx0ZWRfX5WfzRiwd6tt1
 9DTZ2k0cEFnw/yxaj9gc8rG5ugYY7O7QNfHGtydB93RAFi9YQS5pUPe08uT17r4mkNKbGE9djKI
 W7T/sHoknox5NQd5yqIZ1ew5k4guD9o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300059

On 11/30/26 3:15 PM, Sasha Levin wrote:
> struct map_ops has only function pointers, so CONFIG_RANDSTRUCT
> randomizes its layout and it can't be initialized positionally. Builds
> with RANDSTRUCT fail on both tables:
> 
>   drivers/gpu/drm/msm/msm_iommu.c:228:2: error: a randomized struct can only be initialized with a designated initializer
>   drivers/gpu/drm/msm/msm_iommu.c:762:2: error: a randomized struct can only be initialized with a designated initializer
> 
> allmodconfig selects RANDSTRUCT_FULL when the compiler supports it and
> no Rust toolchain is available, so KernelCI's allmodconfig builds
> fail too.
> 
> Use designated initializers.
> 
> Fixes: aa20cf2a2960 ("drm/msm: Extract out map/unmap helpers")
> Fixes: 1600c10eeda0 ("drm/msm: Convert iommu map/unmap to helpers")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261130033851.XvzzLGV5-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
