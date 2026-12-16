Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421182;
	b=vLl3XzlJtH9+RIbW+kgjxtnFL+uwUjmuNQhhXcIWbMai9YiJ/4sqQkWLGHorEbMXX/AO
	 haP7EBdpp2T/EyKKXcKv8O940KKUvFNDJVthx/NVZpHGaxlSj5ZyjeesyY1c16CPsv14v
	 t7ozM9dRwaIZ7OuOt68owE6FYJPcQUZ3XhthVesXFraoWPY9s7gjOCyxSPA6rKztPI+3a
	 BUHPYEadqI33B6jYl6v61GJYs96tQ2daN6LuEz391YhfDIiVSs/UbxB3nCrGxrt9OhpSg
	 h2JRWqy4aX0BGJ/790oAm0RS9WwYe3YSTJxL/D/ffve3/J+DrVNDpMN6i7BSp1O0AXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
	b=AO+i99EJNvZRjfkCTrl933SpOGx0I/kK8Q7llrroDSQ7jnMZPy1vTz3XL+VU8nRvYkli
	 DL6jnOjW1ZwIrs84o6eB6QmnoHSu9X9cahEaq2RwlniaAnkk2H+iVqJ39bc//3Q8CQ6K2
	 F7qGmurB0HcGbq8oXCuJlUy3T2nXMorlMwtJ444OJfMNkodtK+11mDv80HVkygtVU6rbJ
	 k09iNGOTDfRMCJOmmpjHvjShgm8iQ3kl+hafvHYaDkVvgrHdr2f2bx7xWNiOqhid6yLD+
	 iz8ArXbx1IZ15aum3cFTnibPl/m7qETbMI48qQv10xMzBYAzvaUQN7kqReTejrjuQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcyLgUWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZFy3k8r5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DB0606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcyLgUWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZFy3k8r5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKYF1405498
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:39:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=; b=ZcyLgUWw9wmHQvNb
	AXMQp+1A5kk9mNsvzNqR9bdayGwixBn5IerRYnENtkxjVNBdVdoa+xrrWFB7alvN
	G9H8aeue/LqXiapJGwHcm6Q9nY+kiknFd2TZysQokWHnZzIcDa/tohuXuuKCQxxS
	sLDb0ijIyKjWGLOD+fHf2zTGkHUPyiWcVef+tq/NqLwTnJJburhgvCUu/gLs+hCP
	t5dYtTftsnkPhLfcfFmJ/0U1njVVYtkqrDHtRTOgd/Q0H2V8JEpd7wg3Mc7e7sGU
	GotQtenDOs2JQXRpOaL/eO26sBxsb+PE3AylQuSvzd8m/gqMDMvQesoLPD2cZBbb
	3wq8Sw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bham-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:39:40 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eafd730b4so3448241cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421180; x=1798025980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
        b=ZFy3k8r5dxa1OgNUt2w1IznKz/4R7Lhg9csDU5S82uYwu2rdIDXKrP+dPOyeOgP94r
         Q3iPLd8Kn+2YakqQwRqQDiS52i1dh8PdElMfVOntEWgEWhybBmk6C7TTax2PLFSh8i+R
         z6/ir3bikLfdOJuCMmcezacN0pg/mgqTkpPHCshMpoUmY0TA/3DbqgD75l8ALfHMtx8I
         PNzoRgxwb7AvAqhre+RYQQDfdQDv+9YZtfGkz436qttmmmzEs+OXECsnqlk8rEpHPMrD
         3I5Fo8JlO2o3Rhh4JJ7bTUw8hdnNEemXb64eo+uuMdOfQ9YVnnukEDnOyS/TvsoTXabY
         cSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421180; x=1798025980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
        b=vsU59kcQy/mESxm+kV59Fhpe35/FaXbVXh1pSauK3bcLr7RykmlSfkcY3vYrMKBXGT
         PirUDEeAJcz5O7ZjQwpnjTbebun4djwAlpIZDS8jAiB0B2MJxW9AiD6ucKIJp6VBl7iS
         E95Axj/e7Pd2Xeaigu69LSJRcJh9Mk9jFK30/D+NIMAvhbyRWCz8dKIpSWkRfpyPYaoB
         17vqRf1IJYMlPPr9jI16UZ9cVe+AhDWJ6YaRRRUWflbmCpb4enGVrKQ84+HcSZOk95IQ
         SfZ2IYRZ620PcOcNH6obIOw9UmQF8NqOi8FZjRpilFBKzML8uwCke1bsKLyUjH8iguXy
         mj7Q==
X-Gm-Message-State: AB4q+uFXjnA2mFURN5KFv6PwF2/5Noi0LRk1tKUTnDLzo3gTkoWdVmrf
	tJX9959qTyFP/U4LmjjeFiVIBK9Q+BYBy/1b/Fm9K6nM4AkRcATiVo5XLYYR+0HdbpyLQPP/Snb
	3yZ7Qzf3g0Fh5Ts2tRoxfpcaiGRID9otLGFWmbOTJ7+H/gcOoz2xp6Nbl5RVbzcGEVlfK
X-Gm-Gg: AZFdTZcqEpQkzQxSU5EtNl3Nr2JRzVUOejxQ/U4kNkSf6tdqmudBZ1CphRXAzCEsuLQ
	CC2/uYCYQnirHgyt9/mcGNrSvOQ5qWU1nsR/SrRUX66tEL2u+hUr7xaTEivMDcKpRXj7DMOpAZ2
	fTKbV8RbXlhrpWG48zomFxWwMLv+8b/vqB9d43VHzYlD0raCTjEc//mJpUZfDxriu53AONl73UF
	mDB2YHBI7rQLd+yfcYtSXO+npbgxPEVlqgqJciP1GblWL/tqjSkN1KpFhYAE77YkxigXN9xG3H2
	wOt1vXYad0wvDTVGhl3tS/miJguc7NDnPeuMKX5TUAUfGDCSoP3odXSe5RqfIFEczhfgF88i7Yl
	CCjwzvrMSSUVZAGBpo2trPlGNvcsvg1U1XHj7tsvCg7l1l4IqLD65tOmlI54HIyFNUHx3VQ3lqF
	n50CSWPg==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58839491cf.3.1797421179870;
        Wed, 16 Dec 2026 03:39:39 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58839251cf.3.1797421179470;
        Wed, 16 Dec 2026 03:39:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1bd9sm71346766b.42.2026.12.16.03.39.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:39:38 -0800 (PST)
Message-ID: <2002607b-036e-451b-a53f-8579dad55e30@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:39:37 +0100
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
Subject: Re: [PATCH] backlight: qcom-wled: apply CABC config when strings
 match bootloader
To: devopenm@proton.me, Lee Jones <lee@kernel.org>,
        Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org
References: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXwVuVz+NrmTvw
 5nGnv6kYYut18h3noByzz2AGf9DmXe9kBzDGdyLtKlXuHG6FH7XvUvKEVeJ6u2ITcKSmFnwRuPy
 feBY0bKQkLmqwzEwiRv6SeP4l7tXdCQ=
X-Proofpoint-GUID: S2UpXbfwOVI5Afsy_LkJCM8-CxVte46E
X-Proofpoint-ORIG-GUID: S2UpXbfwOVI5Afsy_LkJCM8-CxVte46E
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22787d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=RxfGKH2TrToiC8y-SawA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXwfQvOD268bbq
 ldBSlllZPrSpX6/K61dTUY4CX9FjCgzgxSbW9ZuIIakdgu5eVIuBcZkQnwW2FL540iFIrnqcUWS
 Me99b35hikNJlUXhqFC4SwbWvl7JmB2Rcik02aowxSVK4/SKZPqIV1yaKUOnvLRmjBn1dG8CV7J
 G0+fqGCqPsqfGC7mvzyB7LG8zMBssnaMFNlwNbYMtcnt7UJzHAc4JmZpwabzBrZa44EldqV8qHl
 /Hv1Hy7MmSeC2FVrQZTRzp41yMcqTTHLSBhkZhc2NsU4Sa461jJHoA5d4yad/OmlT25ZT19Nc41
 av7O/aDR1dJfB2Kat1FjCJoGr5SuknM8J2HvDs4PTTfK+WUmGJArMj1u2NS+FDmh/RoXUm08gIg
 J1sq2gEN4c/ldnHUE2HXEw6x0aqQjsMT98e+IdgYpeWY1A8ITh+0PkWDaPv6r46W68j4gPiHWQI
 eRgk0lmRvi36u3UhYcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/14/26 6:18 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> In wled4_setup(), when sink_cfg == sink_en (because the bootloader
> already enabled the same LED strings), the function returns early after
> wled_auto_detection_at_init() without calling wled4_cabc_config() or
> toggling the sync bit.
> 
> Call wled4_cabc_config(wled, wled->cfg.cabc) and
> wled->wled_sync_toggle(wled) before the early return so DT CABC
> configuration takes effect even when the bootloader pre-configured the
> same strings.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  drivers/video/backlight/qcom-wled.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
> index a95eb6736..e41102d56 100644
> --- a/drivers/video/backlight/qcom-wled.c
> +++ b/drivers/video/backlight/qcom-wled.c
> @@ -1063,6 +1063,14 @@ static int wled4_setup(struct wled *wled)
>  	}
>  
>  	if (sink_cfg == sink_en) {
> +		rc = wled4_cabc_config(wled, wled->cfg.cabc);
> +		if (rc < 0)
> +			return rc;

Is that OK to take place with WLED enabled? Other existing paths
only do it with REG_MOD_EN=0

I'm not sure who to ask.. perhaps +Kamal does?

Konrad
