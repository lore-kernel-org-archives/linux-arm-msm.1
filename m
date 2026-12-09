Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834611;
	b=iKC4ztOAZkU6k1gyDTZqSiMNlMiwxJSu+PyVc1f//XTDANgGVH6qQvzN1rF6N1Hlsa6x
	 8BfSJcQghW2i935ouWyq+koGam7YBJyajanIWvDEZ/JqLcjSbOemnV3dvIn4tCpJe1Qb7
	 cVUK+HB9RwnYiP3V/o71M1YBtLIMXmBLJnIGrGLtUmjcPDORY8SEM369JBKAo/QghFqEV
	 fdBu8Et5MNybMEjP3HkNRbNsGaJxIyP303dkDg7prKIwXAceo99Zl5fXFdWSvhsYrHVry
	 RkTF7b1kzjVhsaSGR02ynFysK8eco3ooEZSjAcmDKUkwMM/K+o0/L3VjltFePmz6hmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
	b=SPP6B9CbgUrvtKeme4Bs2xdLcX22KOB4Mwdcb1uAjfbpCL0tNv1QqyPZFdx4FPIr5Xvg
	 dK2tuUTYkx8krIYzK+R9oayFnpRiC+l9poharGKSY30SaRYu82bpjjDtHVyGXom2NuH0q
	 LQqCPsPYeFStidfo+F3yVz0zr8bmPrghzvCSl3aNRy7ojb+5xXdqo9AzVQV3tEgsF8Wav
	 NOdd3O3Zld30AIHLyLp6FVWX6uOxtikAP6buvA0D1o6n7gBoeBETHiK74qqguK7V8FmeG
	 QF7D3GESTwRoULBPvKdXXzyP30LAJ7A5eycTGpdMnnBZcBC8gdY90T5sInZcDsl5SYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UkeRYqTr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2ZU6hw7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DE260A2623
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DE260A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UkeRYqTr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2ZU6hw7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FYV0g1098621
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:43:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LM2eVmU8likeioR/5GlD2kAE
	8eHYvR+OvftVlZFIENY=; b=UkeRYqTrOCoN3RK0du8RWe2v5cxZz//1nYXm1kwW
	VvaWQzuCheh9shRMqkHyQVxS5IHqsg30F682eeQAHVjWvvnL+mfSi/6av5yvf5kv
	rUTuc/z/v7Zgekv2MCUm0hu/HzPeZNOoJNzZqkK4IJixhgi2nJgKatjUF68WZ6I7
	5vDqjOWihGQv4oHygUzVwGHZ58a1DDYULa5z8jNeN2gPnL00Q6zaDcYJa3lm7uHV
	xiWxz69g6slApAaOXTysZOuT3jzJd2+lEq28U8xGsn3F5dClddyVuExBBJNQ1mXh
	reMT9F+3OI48XoWapnPsb/+woW5Dl9i4Y1Jlly8bhmiImg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr8jps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:43:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso17625191cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796834609; x=1797439409; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
        b=N2ZU6hw71Va6vEd2fE0L9fF08fRhoM51yO2SWyt6epHtw3C/LvyPxhfGBa+GDI689G
         U7/BcbW6WuCrBJcF6q6ZTDTkj0ZC+EzFRgNf1gienyFR1Y3U4rvE9yWNzHGqZcB6WVkO
         YN5EgbZ0n+cz+lCgKp4BhZdXQRFLNg4yKYELSc+al5YXh5HQmCcNtAQclfFeh6vLM5Nm
         maMJjI8cvUIEWjEHlLLwqvagnqaFDqa5cL6NifxxTNrbFuZntDfRyneTSjhLvTcUfUD6
         M6SruQx+EcOgoHWXdzfdV0t/ig1T6VdjgsRPBaJE8IUthKJvkg6u1+JvxfvRnrzMVqNJ
         zAag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834609; x=1797439409;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
        b=tatBP2zPFV7KvPQHg/QlUg9mLYFUcbkBAFwgK1tgIrJAIrV9OZ+wuUHcdQA3zoPbXd
         kcmAinpHnjbjkXa+8rJi0DXstjvekPt/6sOYJF3cVE+FuuR0gGH3oNKQcpLbCnWrXnZO
         h9zBNMep/spjn5H+QckyxcQhFJRcvBqZGxVw7Nh4rm83xRftNPql2R3OwKA2E1E1i00A
         K9WCO84GoOqdyikwKu8cYVaW6g0w8xKGkyYGOXmej2EAC0sPoG61kxUSVydOYR64oSt0
         ECYuVtp0G+eAUm5CScX3piWF9xKKKu+kN9kfkCsvbBEZQWm1101paBysSmbqKAfGuzUG
         GbVA==
X-Forwarded-Encrypted: i=1; AL+hErEIYfJ1IkLxBVcSqmoMs2Ayf6TIH4r6STaLp0sE5fgevkv9l+QdEeaLonU/Gw4j/e6G4dFdE0h619KN3tVh@vger.kernel.org
X-Gm-Message-State: APuU4Z8IQw2XxNDtAdKJwtI4QoYVqjjhv8bBkNjfRwMMRB80XDSLzxAT
	Wpu726i5Z4lpkVaJ3mXLEampjQh+VFn9Y6aAGgNv+9BtXvoYnFZObd53teqr5Gn1kB3T8jvr59L
	rizzQBW9THbTcJIJ1qYYiin4RxOdKoDOJi+poqspyzLqncVbGbtzX7BMfHIPfZv2z7syB
X-Gm-Gg: AZFdTZe8HPMd/5rc6i7Ys5ozKrc46AP9sxQa5iqJXtgEwSJCzxAq+IMb4WPEaihCqGK
	E+eSnpxyAbfqCI4b3eZT7uujvXIeEycNhJAovQ4jIWiI2vDow8Cgdfs2FmIDqBX3L29hCjzomuf
	esLQBD34TtnUJYJwGOyrKYoVy/vXXorT65Yd0xVEzKDkR3ZE6Hm3EUbJbF31CO0zGQn0t8OJv0D
	g6idjTj4a+vW9YUi+eYvZEBudoNE4bTwQD5qxYDU9an+XxDol5eSOXZqQ5zxSdCHwU+GcNpAkF2
	Lw25fykC+BoEVpNYX1dmsjPSmUzlLZZPIUyx581rolwoJVbvcdA3Q+Bm/JwA3RAgwXWLYU+UNno
	o1ee25IhJdfsRFckM5lJP8c7mImUKF6XwjNN1X7pvg09vPHQPfSF5U1hPKCL0PwWO1Hja
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr45974761cf.3.1796834608794;
        Wed, 09 Dec 2026 08:43:28 -0800 (PST)
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr45974271cf.3.1796834608271;
        Wed, 09 Dec 2026 08:43:28 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm43349415e9.4.2026.12.09.08.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:43:27 -0800 (PST)
Date: Wed, 9 Dec 2026 17:43:25 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Stephen Boyd <swboyd@chromium.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal/drivers/qcom/tsens: Do not arm a threshold
 outside the trip range
Message-ID: <axmFLZJuh9fJ64nZ@mai.linaro.org>
References: <20261206230508.629715-1-julius@bairaktaris.de>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206230508.629715-1-julius@bairaktaris.de>
X-Proofpoint-ORIG-GUID: _-pTVeFJmrChCDE59KtKv7E3r75fdghT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX+IBHFygA1chW
 i0RfPjdOm7SfWJncfFx1/yXcLzBZ76Rt5/E7jBezgz7HRcLhfA5m70OABW5jkIA96J9v44hTEMD
 6mphhgG0gu7MZkzEHssy8YEz+WUpVx8=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b198531 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=lUH9N0Gdr67yKwTaVhUA:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: _-pTVeFJmrChCDE59KtKv7E3r75fdghT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX6SpIOXy1TJkH
 w+GcAUXy8szmT+DozGPB2yw3DBNryE3Lr/uf0YRc8VoV2eqYtX4LUreuXBTT0jn2QWgoBny7FxB
 +2w2CJgquewqaosN85z2rMY9fyf5RDKU9RRBP6SvqkEq+HcMrGpkMW1q409h/z1F6IlTyUKL2sQ
 zyFzXWo/t2lAWYhXisCPPpO4gTOxiyfLD9Rt6KDMCKerJ1gR7xUJnbgq/lPPSTYJ7ojSNKZyYEK
 IMkFVnG0bjCRskDpVkgBihBhxAxryW+rcZ2z6bv2LB4cYubfN00cMVuxYuQ/Fb5KgMn7WTYbGjc
 /Yc3wnIBrAtm2YktpzB5iDQSKc362CDBBS68F5Z2+eoxzYNc/aw1Jcr7lfT2sTK6x9ds9K4v7MZ
 UDsFDRdiC7M2knchofrNVaAXS3qruhL3kc7QVTDf6DMEwSiAljyhg38VlS/4zdJw+OEzxjPE0Yk
 MFzgZJeBlnpbXpX/ITg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090062

On Mon, Dec 07, 2026 at 12:05:08AM +0100, Julius Bairaktaris wrote:
> tsens_set_trips() clamps both bounds of the window to trip_min_temp and
> trip_max_temp and always enables the upper and lower interrupts. With
> no trip below the temperature the thermal core passes -INT_MAX, which
> becomes trip_min_temp: 0 C on IPQ8074 and IPQ5332, -40 C on the IPs
> with ADC-coded thresholds (v0, v0.1 and v1). Once the temperature is
> below that value, the lower interrupt is asserted. The threaded handler
> calls thermal_zone_device_update(), the core computes the same window,
> thermal_zone_set_trips() returns early because nothing changed, and the
> level interrupt fires again. The same happens on the upper side, from
> trip_max_temp up to a trip above it.
> 
> On an IPQ8074 with the lower threshold of one sensor written above its
> temperature, the uplow interrupt fired 42555 times in 5 seconds, and
> the handler neither moved the threshold nor masked the interrupt.
> 
> Arm a bound only when it lies inside trip_min_temp..trip_max_temp, and
> disable the interrupt of that side otherwise. -INT_MAX and INT_MAX ask
> for no event. A trip outside the range is no longer signalled by an
> interrupt and is seen only when the zone is polled; until now it was
> reached only through the interrupt storm.
> 
> Fixes: 634e11d5b450 ("drivers: thermal: tsens: Add interrupt support")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---

Applied, thanks
