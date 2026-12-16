Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431179;
	b=HGakR5nS2vZ71q1yUGcroWt5RWW9J0FSUjUak4REV5l0wdXMc8PH1851oERBeHm5RDZz
	 E7kMos9xsPEbO4NAV3Imm+13+vAS3dV/R1rNKmRyA6Mzl2m2m1i2KaFBZNoxE+leYKrTQ
	 zN8o+/5W1itRPah5lnVI3BmNg4yD76CsD/yGEhiBG+CQO3rrYOe28APppKx/SPinY2/Za
	 tBiwDY8BBxYiUwVWAO/Iq3SxERWEJhyLlxeATDE8uzF2LufdowVf4TpiJ9BEwd9+8XadM
	 dv+loeCNrD+J2kWWp3bYV1qDzxcYJc6a6XVJpBJu3UrvJKghOBUqO4DknxhkGPP5uvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=;
	b=KD1/GPrrqA5MWYO+yx8kpud98Omod02Y6DcPQ0mGJpz5U36ScxMYPoWHzlIchsYIS7Jn
	 9JTpxJXCU4ZiIxEHEQVntjOiv/EKsajh9Au8JpkduIFKOjl+hgfLkXe1gMG6M6lRGxIn0
	 +P9OleV7R66x1h6EOAh5zOCLTN3tyT5tnFD7FvNwTqp0S5t/Gr+sPUmrlo4SJayIj9XJw
	 eMFBFQxr3y0DGVJen0xEGQiF4bUUTAiQ7s5fULKdeneq2vG5WQveCaqFKR+X/f6tELHCZ
	 DrXc4OV4jzFeFpPi9QY8RX0Vt8fD41GTzxTw2qxoGTOneSVwQ3QmXZuqTaGQJhxJsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GF7iHFiR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hK6SG51q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535F8606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GF7iHFiR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hK6SG51q
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF4K3909898
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:26:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=; b=GF7iHFiRLf5QiHV+
	e06sITvy5DmVQU8T5vSztpSyQAkccZkxOovkpJlUrsxWuNPQB32/+fW/j5nGlyRY
	LyghtMUGpJL1uhV6PYmPzHGwDDDdc0nU0iwmu457XMe3IhqdGsYMAUGeHrkp7rpA
	KovIegbBVvZOWldqcClTs1w7Gfhx//sAFZsB7DuKOhw8TgfECsF2Yh1WIWUtXbc9
	ZDpel6GYtYNY50rQxq2rVXrnSTFY9W8/2QtubBPK6WSp9wfZXiov72lGSEHuDERH
	1ni+KtB44jHt9OesWT3rp3iLCj4Nlq8NyLia+sKm+7YDZ3WH5wu/SFh0z/Y+++BI
	xgXD8Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh34sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:26:18 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1210f6638so163933e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431177; x=1798035977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=;
        b=hK6SG51qAWEpUUT8u4WWVqy/MzjR2EEjO8BDGMolReImodeNU1vu2GzkzdVHbib08s
         lixAo1jUKVRA/1pMy2rS+IBOyM3Tvpf4Y3qORFjlwBYBjQ/TyhBLtIfEFO6FsBMQBZCq
         dxvthoj9B6Vj9qfwkcdg/CyI1f6ReQDYJsraL7d1x5u0QqjBzZaRuW4rQ2jDzt5D/K7K
         9pjM7FZFmyb0Hs5KkNScUrDlL/liKilibM8Gb9ocItb4BwJmRcrPOH9Dqj61WlTz/+ae
         +O4oS8C9rBi9WURmdyfwYUPyyfYtBYFfnzdJ4s6P6gMIpthwGbzAwLpuMgd42+e9/7xc
         PjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431177; x=1798035977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=;
        b=z2utNeO7qIo1E6O7Hg+8XMXVf4wWI2I70J5S1UgJTPAYSaBOynUUi8aE8SXyB9AezG
         yWyaGp9nHrrP7hZWFx2H0lHYg4PsX7UTnCrAyfrogclXBcGwR0ItLJaK99OHmSb700YD
         CeJDm8FJtRFA0iuGIgEQunWBuBAvxkJhYzjFcHesG50BqWUerc+ECJkEUpp3xUO2sjF0
         CvTJxMknTJcXv3wCUoqJTIbrGix7Yq0JZG5HF5as9HsASv9KWAcvPLPvwbYOkzw9Dxog
         Wr354JcKVPycBPXaoEUeZKKQnUtuU9W95UWBwRO4bE2v+phjcfZULOWW81AF4DAtYqtu
         wW6Q==
X-Forwarded-Encrypted: i=1; AL+hErEUnQDrneinVNndk5qYnQsgGZdwjrsHaXr+gZIUwlEr2AbM1oOpxwDb1LkxrQ94e4HpDn6oA+jNsBQwXSlh@vger.kernel.org
X-Gm-Message-State: AB4q+uH8+mJ3B4tvJhjDkHes0EaSJHwcKGr0A1RoeqsiDlB8IcIvGCEQ
	27azjAlvsSBud7vcyGNOSLUgEp5MTdUwTi9+rGkHm/5Dgc9hAgnvk5b2VJe828e3+L/xms9FRoq
	EXJRvEkTYcUAQYHVeJV8zHFLL889wBEefYboAgXAvYMugoTlro/+TFQq/GNZByxbVJPhZ
X-Gm-Gg: AZFdTZdBH8AP/mMwuLKa1qxDiP5z2c2w2DOhDiI2MreJZiujD6Zi8njSd8rUMuG7CgQ
	dojKQRA7noElC4sLWwcqf1u92rdRK8A1GI7IkEeZ6qxBMAFswhoywF3Bc6VwnIbj1jQDybSGNou
	XseJWsjI2M3ZjurFtsN9ieGFjbPMWHK/fNX/WOOOspZyr2ZYmiRL9o/0Iokzmk8AIMaE1aLU+1n
	SCVygmeCvztYfgFw88TlsGpyt5UiJYK5TGOG246QkGttR5k88POVGlsy5JQ6Ul3Z5GrvkMt52JT
	ZPL06bWIKg0FbwbFoCocVxbjYmJ1rkxjXbk2+UeUYHw7etFiMRN7Km2DhzIjEipHNmUu+8CTTlC
	PAAdYZcfrsQ1f1KabZ+soP536s/PtuJskqX+zfFm9j2xiXH93KRN/kZsFMVRJikaXI9EYJWpo/F
	CqoOXOMA==
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1562357e0c.4.1797431177498;
        Wed, 16 Dec 2026 06:26:17 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1562317e0c.4.1797431177018;
        Wed, 16 Dec 2026 06:26:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb165bsm84444866b.33.2026.12.16.06.26.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:26:16 -0800 (PST)
Message-ID: <ec5bcb45-0c79-4836-a7d7-b25dbc69fb4c@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:26:14 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8450: describe the CDSP path to DDR
To: Mingxuan Guo <gmx472@qq.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: u-Ri0f8ikn3OR-Iat5UD8f0n6YlMC395
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229f8a cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8 a=S_s41_PRzDP_ZtoqZIYA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: u-Ri0f8ikn3OR-Iat5UD8f0n6YlMC395
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX48NdkNYjbV4O
 wQJ2g+iGerk9IJFpi7ArdmpKptgJpZXUyBVXacPq5P1CF3UV1uVHOFO1hM8cBCcE8YgR3FJIEUL
 1FvYJ4sAWikmIAL4U5mNMp+7UWe4kBs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXzws8K1Su6yOE
 UjkaxKfx93lsOMKXXLWbh6sr+QDBrmPGGfTFJ/SVM07I9PWeED+A2ldPP+C7+5dmFk7qcCjU2vy
 vVHbA5Un9QC5wLYhYQtbAtwaVf/daoPBIi1ZSDdnaCO4E3K8OPrA998fV1XmeP8Gy/kQ2a2cEmU
 vWAya2qE0+/kPBG5l6wbzK0Q19+pvWwDWdiVlVLXNtR7AX5VYgRqdVvSPzwaIoWxqMfsxvKxhGU
 +LyqziuP0fxJ2HAciCZFbKwixFF2KFFOzz9+WZrtOcKrPZcvyb/uB4HQM8R1C9qiVZe6J6qxcIM
 9GuXUfBnJHHDvrHFTvJofv1z+lAoLOanxXBGa/a5G3Cp5K6or2qriXmMrpOuJlW8d8mFOmjRrOY
 Fg4ZBg90lNBkmxOMXbtMKcxASdJv+dVcSpk3gBB5gQk54jYQS67UCWWQYEWjtWKcvyjzL3LFVTX
 iXEnOKFtj4OYxLGhAxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On 12/16/26 3:05 PM, Mingxuan Guo wrote:
> The CDSP needs a path through the compute NoC to DDR during boot.
> On the Xiaomi Pad 6 Pro (SM8475), firmware authentication succeeds
> but the remote processor does not signal ready. The wait times out
> with -ETIMEDOUT when no other consumer keeps the path active.
> 
> The SM8550 device tree already describes the same CDSP-to-DDR path.
> 
> Describe the path from MASTER_CDSP_PROC to SLAVE_EBI1 so the Q6v5
> driver can vote for bandwidth while preparing the CDSP and release
> the vote at handover or on failure.
> 
> Signed-off-by: Mingxuan Guo <gmx472@qq.com>
> ---

Fixes: 1172729576fb ("arm64: dts: qcom: sm8450: Add remoteproc enablers and instances")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
