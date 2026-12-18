Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590468;
	b=O6i8+dx1FhN37tKXNIWwprbHykGbpy1FtUkhES5CKG7T5AAEAIi+fL1b2y7OQcyNfbDf
	 fDe8RuPP4Nj+O5ZdVdkbzuPP82wupWOuvXQLI3H+l0HLtELzakTEjtKMZRi8H8/L91abs
	 R3LgtqDpAbHa+fg5hq5jwEYUO4bUOTylxhLAMk4WE6pMPZEb2yDFuyruYYkPFUHPpSMcM
	 3gD83cgDkZacxyb6Mh3mzklD0CfQA+ac0Vrggh+D43vSf8Djd+rH07DA5j2vitn7Rz34R
	 BUidCjoUeH17XGF1a7y3fYqObdefT862FeunHi9aprgLzE8h6fETEZ9wfOndNvVKmUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
	b=gBXwvpLFR9/dsWR/YSy14NoLqcp2gCvSBh+TakyUe+doLYadZ+tyyzYvmp4MVfoxu7c/
	 KpUyqA3Ht2W5C+j+1yCeO6BgirXztjbTt6e+sxjqGK0YdsZ8l9l9rBQgHTtFlOKXutUV1
	 LLqTDxpe+DuPPAQp+5vdzzsAhD/o1zx/fvuB1jyVxK4sjgOQpJUFFnTVXGoXtt0nIYKy8
	 3/7ZXnFjnd2QSNZUlC/qvBPme6pWw6GQDMyTacYSpXn6n9igLAw4jvwnlwMAuTzsQfF7F
	 OMRYmMbYw6PP1X/KGzXeQyJWEWS4/UACSdK/THwxPV3ZeE6UJTnzdCKXM9dnwciU0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5551C606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5551C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6Hw923386
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=; b=FheC+9GlkQKivtLi
	Zc8V3LXlKFVQfRMefxcXedV5kVH/GmWhORfnaRvrTvudU7++/vXLdI+EZjXZbWSM
	wxLCG5vGPsxF/HrI6EvEQwaAk4DqHD63ekYeCF9Ue382EmPcFPCm5DWW6iafX2HQ
	WOoTFOuFMOVxYeXeXvpZ7L8lrV4f68wwr/TT5Y3LfCcnDg/m5DnIJvznn2xyBX6U
	zmSmT7zVJ28Eh2ao5pFnrRHXxIku4P9RxZXZwmBPgf00TOJkhRZyMJ05VqYcBB4t
	F0+A962rjvpb32STWnbTr9xZUhCtLm5ki4AjGBArBcdbv+fg33l/CVxiamT7LIOC
	UWN4hw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu6n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso31523185a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590465; x=1798195265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=irO2nMR9CY5GIEbeqVJz9SYWRjpCbkJRV9PFBTejkLByy/9yr2nlwyaZH15w+ZVcZ2
         usE6V8of4tQtXrkOzxFsQ8H0AKpZq34uuVbSTuQIZ/SirtgybIoylNTgpuyFfFlWBHfa
         Wk7b61xPKxCq9q6yLYgtnm0a/mXGyXnq1Ka1rDDZdXCjTv2shyUblVGme4jfdMXuD/iB
         btpT9soqNJDE+2LUFlAJ5e2qaYSRwuvkym7Bqx9W3B0aR312I/tjA0XGjYOuw9qbV7Sw
         H40XzhAeoCMT6JufwF2B7wzJXloh7pBw9/dawP+9wd9CXtHx8fpD1sVSQs56QiXqomEk
         cvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590465; x=1798195265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=NGKzmCUnka2M1VRavupkExST3Alac3KF/PJiLLtuH9qibilN7Ox9UOGnjJKd/c/JuM
         cDQNJ68aNF1ja5nDhXj8YmAcHFy+tXusGDzmoahaRySl9QpkxkCTFM16dH871DcVSH1U
         n4zWJvF2LsNmR7l3uM+YPCzpEv8xgYTD56064OJ+wx4pLRziQhY14htnaqgzHeG4r1ft
         FJOXYfBwb5T0iFt6IDGhu+b6o/VrIkW/uiwGQ3dKgonjcIe6z1sb58uwHb99Pd2oVlIM
         MEWlf4u5igzYS/g5TQTcY4GqrMNeXp+OFU7mf+K5cZJnacubdqQCGwVF3/pWCAf2HeL/
         duZQ==
X-Forwarded-Encrypted: i=1; AL+hErGQYrRGtT4QPihyMcdfBTO22v5BH+lQ+Y/HQ/Dxb2Ye7//uu3dn3bY6FHjT/mkcKcnGMDjIB7874l9VJOLW@vger.kernel.org
X-Gm-Message-State: AB4q+uFe4vPcztOT5QOENKrKb5v7X0lGFpOaLVHN2fu+jQ5oFSRSvfcJ
	zdrIAWGB1IpobrXS4HHV8GKXOcX7EvauTJQHa3Q5RrJb7uexMepZyYsVCjx734UUxqB++ypU/E6
	6xMSHvRv1+L+MgetQbw72cgp0is/imrVG8U6UUmunSg/8eValU6v38NPJYXjJgYxmt+wM
X-Gm-Gg: AZFdTZekkGlLIBNbRO1+tujC6eV9L/4kaiXFyr/6S3EesduGQ4rmZqiyt5cv8hP9z32
	bHi5y7F+aVlAj4JPjAWWY24yG3nHkt19htYCUj1NnvY86QvXVbYR6lj3TmQ4NKy8TjTjW6pIUah
	Nxh68KFXArx73MdM66t8f4yj3Od6JP6SnF0I0ngh9ljaZE5tbIHA4e5NhuAvQcgxUTWdTNXerlM
	W9WJK1lcVHiPfrjuK7rQ5RRb4PnFae4TxwfnPO+RZeZSW2CzHgt42FchMWC8/efgSIEgu0T1gqX
	JfGHvaKdV5nGmnRy9eoeW1qGwUV+v05sjWm6/H9kEjigCuzBnutaL3y1ubvckBaaqHQQD6SZuhN
	P2JIGonqlHvqqlnqDwfpH2R7v9AlkYK/hM35ah0z+r93svi2en5Lvj84B5EtFSsihA5T0vNGOmd
	EhAozlHw==
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811888385a.6.1797590465426;
        Fri, 18 Dec 2026 02:41:05 -0800 (PST)
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811886185a.6.1797590464892;
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3905198a12.21.2026.12.18.02.41.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Message-ID: <492e403f-8cd6-4a48-aa97-4d8a7a014e0d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:41:02 +0100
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
Subject: Re: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250dc2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=eTmPQc-1Utp_Pc0Npa0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: LOH4HkclpYRw21pvW1ipUz2exwLScMbV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX0L+vu5jg5xBO
 o0g9H/Gc7nY76afucQrzA/pn4KQ3SPYdEbDS53pKVx5ZDZvqUDJiDHM3Ud0dvDJxHEGTuNERJ5j
 /8gWNh1R0J79HNxz6EhwApPJWlJUXxXt0gI7HQDdyaXtKMSz7uoqRLCGEmAQgWLqbwQq/0vJgAl
 cEPlTYjffAlEcYL1vdHPvXKVbiVwTwFlyIWln2fJ0KSrsuTZ5iPxwucKrlXvAn2nY9S1+gpuEkU
 ajPK7K0G5y6lWxFeH50D5CdQCWO8Yd3kYx/1PMZ7/6FXymwC2EtWtOvG/mBzN0zmEN8V/ctxvNX
 ghHaaLW3ldvgLSXVwC1oN1t65bwD5X4Qe1Dj9uhkIo2AEUxD2ZBP/GS9v9j2dUz8Y4BZd/gGcem
 xVV0TWAj2kMkGu2OqgLiTPmDI6mHA2VFK5euaF8ZES/vogK4sby5eW2IqL6TFefjJrihgIoaa7p
 w/sEkDzdA8U+9wFrJTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfXyFObQXX3pixa
 OpEEvg77lZ1Mxp/t+BODuTPJutIpgoqoqhLmbLDrIuVMM/HJEZqgXnJpY/w0vOi1FzikLMXa+lG
 ZkuCSR90+osHVLjaizclhHQ42LXYqvA=
X-Proofpoint-GUID: LOH4HkclpYRw21pvW1ipUz2exwLScMbV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> If gdsc_register() fails, the power domains it has already initialized stay
> registered with genpd, while devres frees the regmap they use.
> gdsc_unregister() does not help, as it only runs after gdsc_register() has
> succeeded.
> 
> Use devm_pm_genpd_init() to remove the domains both on probe failure and on
> unbind. gdsc_unregister() still runs before that, so it only has to remove
> the provider and the subdomain links.
> 
> Also remove the links when adding the provider fails, as genpd does not
> remove a domain that still has subdomains.
> 
> Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

This reads "I didn't think of touching this area until Konrad poked
me and said it would be a good idea" whereas what happened was

"Jesse thought fixing this would be a good idea, and Konrad
suggested a different approach", which is normal during the review
process and doesn't fit this tag

> Assisted-by: Claude:claude-opus-5-5

And this, again is deprecated 

For the code:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
