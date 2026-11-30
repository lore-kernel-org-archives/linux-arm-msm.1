Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002769;
	b=IcEywv2w8dH4GakV1EmO72NsodBhT/e+t22jWuKTQcl4gUWePICslAkTGoF9wF6OD9iN
	 Ic7E/leljT6bR4HFutCFhasRtWzIgMZ95FV6PQ7VxWdM06DcS3Wd1POXw/4zk3eUQuTtW
	 vTRyfOFdEGJ8wLJN1ZY0HnxB3qZCJpZJwq3nggJUy9IpxKLKwLVDWdZavi0fZARTnTGOR
	 +WcbgYhdbP1DdCSh8lktWaFcWAbXokMnBXNRmuPzQRcUEV2OB8GXgwYG504KLCTyeLZHh
	 1ibrHOUNFv/rwzU2/iEAvJS4XWJIj92VR7ubB9jlVRYdaeupBz7J2woJHH1j2aEfYZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
	b=NhtCPf+g6FTl+oEka696cPpSxM7U1zV6NsBYM2RfGRjCx5M5KCzdpOWXZC9Has30joM0
	 Nm1mXhTy+7zloOVDwBwCSJgrBITTuOt5t+nM0xvh51inaZtQesNle8VVceBUx0NBff4fc
	 mC6vCHxktfc1q9GTANZCnz6vGKxWbtyqeVFHUlbc1DMRPfJfRzlcIoxvYFY3DAYupxbhk
	 bJaK0q5LzxWpMbcS6sws0RWWXMkaGYHVMqs/BeR+F1QjkjgFMiRQl5L/4gDQDFdZsPX4L
	 uqLbk7trIGo2ftgjGg0zQdOZu/aTjPENGbHq7t2wb1FRDlGH6zcLzRpPpmPmXVCHBBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dl+mM5HJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WajWBwG5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16420606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16420606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dl+mM5HJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WajWBwG5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0k9sw1876647
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:39:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=; b=Dl+mM5HJT9Ut3MXb
	GD09EHEatgZ3ikqA2+P9l2H/Si0NIvRoUxoFj5SO9qMjaxCaCs2AQWhzYJNH3v27
	ohT5aLiDytU8M2flSqhaweTQaT8hCz29QA7tEXTsmQAPxtaQ5wXz9ktCJofOhjbw
	1XuMx3Edy7Nkg7CnfvmUGPVSG2dUBCIZZcsi2Gwz1G7OUw1uJAqc6VAntkkjwH7V
	aQvfVXw6mz3qjpLjCCvYJ3IPAz4Q3Xma3fjcwz+Rk/BOPpz4tiU3//gSMrnfZy7v
	WrPyolLgijRlpTb97kT8nNFcXylCnS3AkQtlwqheIVk7yCw2b0O2mwvpx5JoTXMI
	rLFzzQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7ny6ca23-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:39:27 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso6824352a12.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 17:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796002767; x=1796607567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
        b=WajWBwG5xDG89ne1QXtP6JiEXpbl5VlBV5LmVEvP26ctaXWUHEKyycFAoFs2PjeWya
         R5j0+FbTzxBTju6yJYYFzNO8K75/F+ndDJCF3tD+s2Ol15tdT7C/m2jORSJVwLRuNxpM
         Km/UDkofiEW2FN2fHtc1UNh18v1pgi1SzxzquS+PVQe+1sy8M0U36cVrX6RbNSvkSlho
         dg/LhAHCCr/Fvbp4I24zqypPa+bjsVoPYGbTnoKPPPW9QEhctqMWIb3Th6drJsvO5WQv
         aZzXNiP5aAOcej7LtIv/qc+FBBZjUhMwSu+L/LGFcqYoLA3x+3mpWssfPo6fhyrmVMyI
         ZU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002767; x=1796607567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
        b=09/bhrobTG0RJjW7I7WXSj0+JAhyezHqdkq3IjJc6CYyYC9OaLO49Bz1Lbim6wVEa3
         zdJjQMd3pDDwJ5tNpWu58g4Z+O89KKXms9fVH8SunqwjoJJDYaKxHeUT98KFzjcjhTpy
         IDVyK+cI/ho+mBqIZ+Dbph97uknPM7QxyiOYDzDgNHeHtwHJ5d/XsUIqXordR93WBLHu
         piO47Rvbgj3V+m0l1riPjhkjZ6WgusTsJxe+95feF8eJ07UnYt0Jf8kKBwH5dVj7O66V
         GF6uO9TCpiUt/Te6wXX0M76cWjv8/j4lfsx8dHqyC9CDv63bVSjPr1GzMLHgPOjHz1F2
         PthA==
X-Forwarded-Encrypted: i=1; AL+hErGrZE5hdVNaCAGEf5NhybGVGFzERTgbJlNforR9WjxuhpA7Kp1zGkzqsqH7XFVxUdg8ZgengyWgUCHDygKG@vger.kernel.org
X-Gm-Message-State: APuU4Z++jZnAZ/iEQWbyZanicEvp0fMN7eEPPe2Yawj/ud3HlvrtZnts
	1WJicrAN7D8U2DZzk+8+fBBq83pH0hdCYLAGhZCggoAzad2oLBaur63AkW1yDeTqx6RO3UZP1db
	lUan/p4ubV2H+1Dna/Oh0cdY9xPjFcDjYd/pOVhlnmPaysFaF0Ih0EuzVJTgE5LYZ6xdX
X-Gm-Gg: AZFdTZcaRAt0gEEDrJ+JXrxS6tpW1EDqWB85dM/sHQvI5ZlvvqJjDRLe7QZWh9+wtQN
	CtTO+wKQHgekUECfvasJlqPG6/nLFmDVOKPYPz7RpCVWVB0put4jBvbv4zM9yj+57p/TB8wwIfn
	1QrKsCrU7ld2qiK4yKZ/itBTwZT+TZgY+8vcAC6t+6c96kSTR8cJoVnYWpI1PXw1m/hvwQ0xtRL
	RpoKOUEco96Txa2eVLqRnLs8ahvVYaNMX1gVr91NXq4g92DWGd5Q4jaNz+iQHaZ3V3f2o2XKyKk
	uRWHzptARpd4WymolwmOEVtEOZUSW+XBhUocrcXYwDd8xr90L6W3aY3T+uMTrXjDZ7CgOFSIoGJ
	i2CIDOzsrzD4TJUwBp3Ix40PZFzUDDZZnquBbw44TQoDNLB6BGxjvLxyQNBHnZIqT6ipv+EfhFx
	1P7x2l29NwJmVmZl4hj4rP0Otndhfj028MM4yFUeg=
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr3488616637.30.1796002766896;
        Sun, 29 Nov 2026 17:39:26 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr3488594637.30.1796002766399;
        Sun, 29 Nov 2026 17:39:26 -0800 (PST)
Received: from [10.133.33.220] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077babfsm16931007b3a.5.2026.11.29.17.39.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:39:25 -0800 (PST)
Message-ID: <baac9185-ee1d-4d40-9539-76b1d9e8897a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:39:14 +0800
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
Subject: Re: [PATCH 0/2] arm64: dts: qcom: sm8750: describe the TNOC AMBA
 periphid
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127113158.932414-1-xiaqinghuan@mail.ustc.edu.cn>
 <179578582079.1094405.15142623585619157958@mail.ustc.edu.cn>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <179578582079.1094405.15142623585619157958@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAwNiBTYWx0ZWRfX6F4b/Ls1ZgoP
 eizmqhZLZRVOua6QB2hIhvt0lvhogg1u7CWDE4nYKCn+8KvMeWik5Otb8Lksf4B6LWyAntTXXTi
 bVnT51Vg6EeWgyUt54WscMhGWbw3wcE=
X-Proofpoint-ORIG-GUID: R1ZPiyaOc66D97I9INZf1IRzQ7Uy6aiX
X-Authority-Analysis: v=2.4 cv=TMfQ2Fla c=1 sm=1 tr=0 ts=6b0cd3cf cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=LjxTpYr74xhinXyhrQwA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAwNiBTYWx0ZWRfX5Jmnug1FPgWT
 /MjJJgH1pp2Fv73Hf+Vq8qIEd4C8mg+xarLs8gmJnvfzs+KULudS0ZfjqNQNP5sY9hkolE4RDYd
 lBGFPYEdmhKrmrxvNmu5me2X42v8/3C/8v73QqAsOZMs8vLseVu/Rn92fCQASsfMfXzXTL7jXGb
 eJkZ2HZ9su90S4V3JMXRwpLuGXzAS8nGAtUOUmCTQMGuVZWI7YayaRSSFFBAPAoSVnEo5kqTiET
 vC+MxGmONs6dhFanfcki7jHjjtALUDOTWu2rUNJb30J6/vInNfIahUM94mp0nH4OoaAP24EZXkS
 Rda4nwIBt9V5I/hDEYzGJudNHsTKextTjKCLl+o2EYdhb/B4MNs6IZfCJkd+YiQyiN5E7MeTJU6
 EK6GVoOBi3ta+vJAN/JbBJaU0F/6IZ/vBoA8znhynMidHybd6TilvSCouN3gT6ORQvfJ7Fd1GMC
 iVy+QRHD5fYv2SZGGvQ==
X-Proofpoint-GUID: R1ZPiyaOc66D97I9INZf1IRzQ7Uy6aiX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300006

Hi Qianhui,

On 11/27/2026 9:23 PM, Qianhui Xu wrote:
> Hi Jie,
> 
> please drop my series above as a duplicate: your "[PATCH 0/4] Fix the
> TraceNoC probe issue on QCOM platform" (2026-11-18, series 1214623)
> already carries both changes I sent -- [1/4] relaxes the binding the same
> way, and [3/4] adds the very same periphid to sm8750.
> 
> The overlap, for anyone who does not want to diff it by hand:
> 
>    - 2/2 of my series: `tn@109ab000` in arch/arm64/boot/dts/qcom/sm8750.dtsi
>      gains `arm,primecell-periphid = <0x000f0c00>`; your 3/4 touches the
>      same node with the same value.
>    - 1/2 of my series: the `arm,primecell-periphid` allowance in
>      Documentation/devicetree/bindings/arm/coresight-tnoc.yaml; your 1/4
>      does the same.
> 
> Your series is clearly the better vehicle -- it covers kaanapali and
> glymur in the same pass, and it already has Abel's and Konrad's
> Reviewed-by tags.  Nothing in my copies is worth keeping.
> 

You're welcome to fix the issue. Thanks for your work on this.

Please don't hesitate to fix any issues you find in the future.

Thanks,
Jie

> One measurement you may want to fold into v2, or ignore if you already
> have it: on SM8750 hardware (Lenovo Legion Y700 Gen4, TB322FC, kernel
> 7.3.1) that TNOC instance is `tn@109ab000`, and before the property is
> present AMBA reports the device unbound; with
> `arm,primecell-periphid = <0x000f0c00>` the driver binds and all 28
> CoreSight AMBA devices on the board reach bound state (unbound count
> 28 -> 0).  That is a before/after comparison on one board, not a claim
> about your series.
> 
> Sorry for the noise, and thanks for the earlier work.
> 
> Best regards,
> Qianhui Xu
> 
> ---
> AI-assistance disclosure: this reply was drafted with an LLM coding
> assistant and reviewed and edited by me; the measurement quoted above is
> mine and reproducible; the decision to withdraw the series is mine.
> 

