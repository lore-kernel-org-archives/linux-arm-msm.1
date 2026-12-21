Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849553;
	b=gruQz/hPXdwqDtYpx4aAGQ5xLVtdzAsR38EM2VcvfpJsaGF1dz+ZWvwn0O8rmzj1ocFG
	 qltjNkghymSi7/9LVeBCGzXmbgUoTkGmJycs7Oq2mP9jvzK8gftM3h9MBS+GWK2J7eP5C
	 4pzmkaPhktnHLELYX6Xa8F3AZe3Rn01svAPtGq2BOJd9Jt6m9WA5yHU2BX4RrfUFDQ3BW
	 XgUgxXSqhZlolMaEufdCMI1l5N8sm50IZ/64YvwVfuHYl/waYp7cVdvh3B9HvG77AzcEG
	 d5PESiEAkoaHiR+giLFdBDR8503H7otrWWH8SnrSxzoqk5/lxoeg2eXuRJlav/q7ILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
	b=M4o4y5bWwzbK+EdL5b+Sy9JCtfnKQSlZvtXolHWhy19N7Gm35b8A6yOOhLYENosK7g28
	 pzXqnLn5aIwYfR2nBlrWuzBdDOenzYHX3F+yTaNsC/WJARj/5I+Eqky/zooFAnYp5dtuA
	 dDWbAwhSSjUFWpQoukh6RAl0W61khg21WC4NMfnGm2PGphcEyZylhveuolBPVbIS27tFe
	 Eocfd/Ges1l0eDes4FIhLE+Lds8+6OJrrN/KxNWSrf63ZnsbsK9GZ84gOqEHpaeOffei+
	 MidBv2OPTFYtn3u68vMPamjHo66SiQy/o1UOxMna7U2lmI6GZAnwj7a1nmxXyyp+utw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3L6ou9Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm89vS9b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD919606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD919606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3L6ou9Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm89vS9b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nZiF4059527
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:39:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=; b=c3L6ou9ZL/y4XCat
	vd6Y4TVrzWy2R+o3QjQVKuLbNRMR/6sIHikukfrCpp9Y7zdPQ4lx6XN0+bAEmzcg
	Y/V9uDBPG0kDqFfo9NNf54c1/z5gr/WPTqVF+Jvcgoje3nVndMKjpqMM9g/G3eFV
	uehngO/fG9Pv9nafcQjQPTBbZb6Mhe4fNFRFYWZSndezzjsnqrfI2xUTJNVwnUIP
	QPGvb5eIp+cgrzG8/sPaK5Dj4PF3PmioXprfvjn1UsLQOGqilqZqjdPIMnkPsUcU
	5pHeGIggGYGbITUvn5bFOnvIMccdba2/j6EPzo9UbioWNRK2nLCB8WY6I+E6qR43
	hW2LNA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aguk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:39:11 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9248f737ee2so679856d6.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797849551; x=1798454351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
        b=Lm89vS9bpY41UxCP0/r8R53eJP6XLhNsycY62rMRNbaJVkB9GUk0wjRH2GAz/hhgLO
         LJu7h0fQ84lRaOKA+gEeUQCrdpLMQUSBRNA9wB0kCTBTbVu91Npa1DuHk9TnhmkpbsAO
         2GVRAe//zPnPWMu3enajy84u/+bYucvdVJqf3pJaE/wkevH6dEe8bwXBKaMSJpg8VeVq
         q1+buCBTu9OAaBalWNidSm9dwgnnOXdkVr2kdDzNXAjZJiZw/RoA87xkyuOB5HCL7j0C
         M3aQweWzF2r+47+0xNbvf6KPwQh2jTkAVpQIF1Q8JoW7NmtRH/3z3Kus10LO74RnsysO
         GnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849551; x=1798454351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
        b=SjLsA/po4fXWsn5eKo+x0Nb0+FhEA4SjAHX4L2pbJRfYrqBUZIl58fJJk1WuSiZtsG
         JHtqjfHp40B2AsD4++sYnqQw61TujkdhfCoEPduE5y7G3W2OQkkSdoQAfLsa17ZeNjQp
         54MZ7x+tYcwhLRUaF5XUoIPvVo9bfx6VDIsxCFxmCDoV773zudiOfaDs+rnimNAH2te4
         cZVfe4S2zs0B99EA3bqdtnPg+RHnacOi4cpb13lS6Zjf/siK9uyU25Dru3rUZ/gbi7NO
         HAdkh8FYEWEHXbfgshGO/tx/hZEyBsyuQrG5Ms3mCoUNO0qsWG7MPykgS7y9yCLrPGui
         viXQ==
X-Forwarded-Encrypted: i=1; AL+hErGCwKutRu3ahD5qcdLoiTGrXLjPSyfACCmrz/N5OaFg+ASA2PB5CZQBzrBBzAmwE/PUYWZXopOOKKnHh0OH@vger.kernel.org
X-Gm-Message-State: AB4q+uGBmntdAjsckOXa9F5tNxDZIpjI+yGg/Y3Dpe91TwPWvdY9lul3
	TTpD3M6S1MzgFIEl93CS/uPrKWshEvIinBKERQ6k8DEVw/4/mrN8N7vLUbViCupVfmoovwM2Afh
	LoJUyGb8dhuPMMKXPtx96rAIr6nCg8GX0MEQo8u2hSNId2ROQj55zLw3GUHoFWiTDcgsj
X-Gm-Gg: AZFdTZdWkTchzY2qQTcMYwbR04jXN6eVkkcWZbZmHtsa9yCRNsl6LwH8isLwDzLzxaF
	RE+JlDf5Ed8xbSYuBx8SIjF5NQNuRZwAPwanSf+iBIc1TIV/D9DVoTPcDGmOnylakwx3PuAVOjO
	lMX09SrnVVxLRQth6rZLTG1yeU232EN8mcV97k8KxRzT8c9V9e5ipFBL3nt50fTrVPSFs4coQl1
	GCh3IpCqsqWu8OAu989K6o7uqxNr38zrwNnwcCJWvSFtD4NIkQpeJIkzAAGxaVo2xLHfZ4hKKFN
	klgga6pt9LeFFQW7e0gbgUyiNr19mEhGMxAV7H+U2kpUsD86mwcDgRTdo57W1fL7S73rWLxf/lH
	gRi/gcMSsEUVAGl9rD941ySb91SQy2HcWGlJ+r+8gEpAFefI5nUFXb69HrEUwzvDMgtlc786mKf
	Rs+0whaQ==
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id d75a77b69052e-5607b8d1892mr59737081cf.4.1797849550957;
        Mon, 21 Dec 2026 02:39:10 -0800 (PST)
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id d75a77b69052e-5607b8d1892mr59736951cf.4.1797849550545;
        Mon, 21 Dec 2026 02:39:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm160364266b.47.2026.12.21.02.39.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:39:09 -0800 (PST)
Message-ID: <1290a179-75f2-4269-94d9-f27dc39ce0a3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:39:06 +0100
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
Subject: Re: [PATCH] drm/msm/a5xx: NULL hlsqregs after crashdumper free
To: Ziheng Wei <zihengw03@163.com>, Rob Clark <robin.clark@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, stable@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261220093427.183398-1-zihengw03@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261220093427.183398-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX6v7aDQJDjAqS
 i/TMO949K5PO+SvVrW1J1afg5VxRspgykHuLNFu4tdMVGNxoAr4ZAy5ZTTyIzm/kd1ZSai1/TsG
 dShbVPZMu6DgHp9GwLzH/RlEPYp+Mfg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX959+Mb2N7JSx
 yAbNufnH729GWrX751JI6HMotKtvl63SXknDexuDWQfMd3PGHkkiQ9BGMDOuu9QuXc0sNtAm7v/
 Lx+5oVeTHCHvutj0bRHoViGtMWCTv4Ty2wWTygkdtr9MUaiWYOnEnGUFwRwmD83EutL5jx3cfRp
 oYDZKIsQRlQ2ZCJ/NeOhPyKx0gLPRxx6Zg3mZV9Fnrcx2MNLWXGBJcK2SP2Rzf80F5xF2ROh7xK
 9dXFgO0jxidLYKEwwi6Tik52x49Qkg31qQMRTyrOWcjnnaUVKW0TTE3T8Zfcw02Gb8th/4bygOc
 4hMazTOXdW7YuLynszoofR4HcO8tk87uWifudOn5cdbi+PsmzR4Drx1Rw3SUWlx7Rj+KrjurRmw
 MTm43hSSnmR2l8PkVaHey8xEXUISFEdHv/9zPLX5JiiIeIjKf9D87FUy2E7hZvOyMSwN+Z4HHW6
 2AJh75th4pt3+5HeLIQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b2901cf cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=saiNxoTd3I62sVBXaX0A:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: HRRyYW6eksfWZh6uAQCr7SHu1SFYfzNB
X-Proofpoint-ORIG-GUID: HRRyYW6eksfWZh6uAQCr7SHu1SFYfzNB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/20/26 10:34 AM, Ziheng Wei wrote:
> a5xx_gpu_state_get_hlsq_regs() allocates a5xx_state->hlsqregs and, if
> a5xx_crashdumper_run() fails, frees the buffer without clearing the
> pointer. a5xx_show() then treats the dangling pointer as valid, and
> a5xx_gpu_state_destroy() frees it again.
> 
> Set hlsqregs to NULL after the error-path kfree().
> 
> Fixes: 50f8d21863b9 ("drm/msm/adreno: Add a5xx specific registers for the GPU state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
