Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851714;
	b=wjF3gCtbY9UkmfPR2PhxytF7mDR3B+/zmDV/f+fmiHwt7UQylWVIOy+NLH5fgh3MPSii
	 lyKlG3etHQX2HKKivIyPThYmF4/4HwsEuJmZ9rEUQQDGDqyY9INDvv5QM7BrDEXoBqfJ0
	 wa4rpK6a7WplebER/NUAOSLRPWkp4ygHhW534TeK2imDuW8pWkHZnGfUy+m0C33B5sSbg
	 Uleil0z7Tjjq+zOmWefnp6JJpNL8O/ENTIJC+LqO7m66F58EI+7bKogTdpAjSp01LTN4T
	 fSjWWX5EiCseObAbDsBqjYVENAIWpag2HAIbJtJfiBkCYERs6RzFxY+1rbUHbHx92iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
	b=m96kF0zNspNJ+qNqZcmCoAmLQGPA3q0RGmcuRm+UptVHXGE6EnwLiqtleYVcS4WQeZ8W
	 zCGnTHp0O3f8hm1a00iTxMB8gaH1hy/e9TJr465mntxlDqgCA0NWSzw3CFuAFTmensRhq
	 het6YhFjix6sFpF8tMohHH8zysCOhWEdOJIMshFyS0e+aKGDisH6Jbhp49epGfT54DqHq
	 ucSXchmKfVQYAZbIgf9cJNq7VgCiZG7t9CqD3YoTRxEtTJLoeTssIjTHhJax9RNJEqzkm
	 2zI+KY33LIwDKm3P+tCAp0Xgm0itmmRq6zS25TUhe5oiYXIXGa7g39lOdSXNqkMgkyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glfdxJXl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cgFJaofS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528BA606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528BA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glfdxJXl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cgFJaofS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nX6P4059486
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:15:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=; b=glfdxJXliz7cxQ36
	dt60bcAHvej5D6huUFajs6zhaW8Nugx4n9vdy2ny8pgkEAXE7C4shtsCXeFxAmR9
	mPDzmioKTYoN3/N7Gzt9K6sbUoYrI9txP7pybg8YG/ISwmfqoZEuDYVVzIEbbuRN
	qJMwJwNx4H0slw5p2QHKarp8/UvxSfVUtJb6oY6x4wRPkI3cnPaDYRjQOiJozSDQ
	TRCIh2jzEUpqh8Fwq4EOIuxONMNTOQrVzblORJ5u5EtgGUXdBSzejYYCSeS62JHs
	RQPFIiaJhjlJOYRMTReyzqoNRiOYTFYw7F8JzhsJ9aEB5PeQlm41WqP9qnjLEB/K
	te74nA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agyne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:15:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9537116a6dfso40505285a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851712; x=1798456512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
        b=cgFJaofSodHs5JN7qnOYv6bckBuVxc/tCEAMuWhWuKlIRtq1WpG++2zYyLJ05iPpU8
         /HMohAM1/VNhBMW1mc4nVvr43X931hPpLOEY0FE+Kucd2AHTeZbZm+WTGPttfY1MS7nI
         gzFyjhdQZ66BEDGN6KlKv5ddi6+9lg89cxNhrti9wVRkZgmUxTF8T2TqDa73dGAs5DRP
         ADSNgkjwNQuT8cgyxSn6H5W7ERHr1+cRS4bQ2MCU9cavuuCnQHOD+Mtia3xZQFVufKNy
         kzK9KSGqGERTRPk3w2MsJEeMb2lOume4ZgbvLEUpfzZUYqjLDvoft4nTxONfzxO6OJOn
         GvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851712; x=1798456512;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
        b=G3qsggtEzYuSSWZdrwPRxEL7ppEWolbXtvesqCoU4VeK20eRdNNzg8H3Z+UL8CkNRt
         vY0B7YyENwCI3f8qupexzlaxHGnVA0Y0Heo/EvYSlE/Fc7RCpaTqrXiAnw1ceKx+BXiq
         T4CPAfuD6tC5CD4yHWKdb7NoPrEEQYEoNBg5JMyMjDkCMDLcoygjjaNKzIvKd6dMUUxb
         vOg+x+ECfBpq0NkUuN9OowOnNEC2+it467w+EcUl8rFCPWy2mdFifqX4V8js/6t/cCtK
         iuW+wVFTxM9bWwOPCGffxqdpjjU3ADh1l6F75Glce32ks/0I+gTQ7q+r5UPJuqiPyvuS
         xvXg==
X-Gm-Message-State: AB4q+uElsaqgS6BzyJLjsjzIy/yBMjUHD61DjhJFV/P6GrqpHAwfXZnS
	ikcJyW3TBzAIGDdJnYLbMXMTzer3Vq8EbThAQ3WgmXAeM/Ww285cAmDBm2+ACCVCoQwyevbKC82
	oQSMQLGXs/gTZpd4AbbmDLkl1EOP8/da4MyDXthl7V0LIeYDXTHzi2pFKywD/Bfj1Rgwd
X-Gm-Gg: AZFdTZc57YZ8kozsI9v2taHwU8vs73DF2TyLZB8zgrLCw2Nzn+hg518x2O+2/WhBa/7
	l+LgbSCKPpJJSPc8spuEjNoLS5alJdU/OxlkX3zOw1jrBDVTtGfgxXJFQQmjvyRbIlfJYIalwhD
	UNUu8PklTdks6zJ09tgKrf8h0c1NgUOuqpwmaBWN/DNz/aVloaKcxXIY2nWEEUUbn13I1UW5jk6
	yIu4LeFwSairW38CwokLYLJbW4Li7YUdxm5jXTZrFWG6Fo6J+AWHLJpAVA81DUYUPypkynAoHtS
	t8OpeJvXvEu/2Uj3CJQwsT06NAgw9se/vOmRd3NOSs2Ja/h/T+62t6NcF+7droD09GHPNMYXFKe
	bUC9YTdSpcWmC8w1v4N0yI5m/lHc0RTZEt5SsnlysIPaRB+zpjTU0BiOxk/v9LXEUXEXTMDYPGG
	yiUjomew==
X-Received: by 2002:ac8:118c:0:b0:55f:df53:2577 with SMTP id d75a77b69052e-5606a6e12afmr122904391cf.5.1797851712336;
        Mon, 21 Dec 2026 03:15:12 -0800 (PST)
X-Received: by 2002:ac8:118c:0:b0:55f:df53:2577 with SMTP id d75a77b69052e-5606a6e12afmr122903711cf.5.1797851711642;
        Mon, 21 Dec 2026 03:15:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f608b1sm1893642a12.13.2026.12.21.03.15.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:15:10 -0800 (PST)
Message-ID: <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:06 +0100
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
Subject: Re: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX7B85eKnts/7i
 4oBpPzyrSvBfN9Q2ZymwXF+r3Q9f7eICr9Ujs0TaEoolnqlGCr1VWxmKfILPb2egYbROl+D3aBW
 GG3KqngorjbRYqfew/PCH8wtWtAKxes=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXwOs77STRkf1O
 XuAXaFbVH/IsXNf8NrfKJnRR7yBEcNy8gB9q/9sFo46v0W8+Cvc9DZkrDBd9UE4jzUtW28JZLce
 T/MWldw5px1bXW4Zq692rsWEBCYVSius8ieVaFONE2C9uu6fUzb0bMAoGTCIG5IZYxFgBp1ji4e
 tWBAU46Aljqrx7f7MlFUjE/lps8NQ/hwmstVgzlZRFdXs0pxhOXMu2BwNFyKxB4CNZQOc1DR/mj
 up6RU6HjEr2NcQkW8wEmqVsPpC165RUGHKbyFKQ+FnSs9INcH64RH8ksLzy0Myef5DJKOTCsDSY
 qUaaPzhGWnXhvVtTilmdGHSwAoOyfxuqI/kUyqoR66Eo7Hm9EYHPCWYn/vsfnbCoNClW9bgm9oW
 ujAenCA5pO0TTZqW610OvfowIxiRDE+Jv2OXqnflAZAmXTamfxtTwbdyPXrlBzFH4sVUStivO/N
 EEoYvWsqz0lYAXrF4Dg==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b290a40 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6cH_ks_9R6XxXeiha4QA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: jv9kDU1sCzytPWbMYF8mUrQmNzw9dEWU
X-Proofpoint-ORIG-GUID: jv9kDU1sCzytPWbMYF8mUrQmNzw9dEWU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
> (CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
> back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
> but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
> buffers of the new instance are empty, so the first GPU open after a
> rebind fails:
> 
>   *ERROR* GMU firmware initialization timed out
>   *ERROR* Couldn't power up the GPU: -110
> 
> Clear the flag when the GMU is destroyed, so that the next instance
> starts with a cold boot like after power-on. Skip the GMU wrapper and
> RGMU, which have no GMU firmware and never use the flag.
> 
> Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is concerned about races on every patch touching GPU..
Please check if they're real

Konrad
