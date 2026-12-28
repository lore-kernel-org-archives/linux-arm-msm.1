Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440761;
	b=jAe8/fKG2MXaA87BsGKdKB8RQpOlDzFAmNic6ol1G89mOwlXgFxlkttNcEoWnM+yhQgT
	 3dh87T4THt5bxtzMP8TnPn8R2EGlSZSrZ35OKdo818k6GVWAgpvRpjHFBcsicGaAShBet
	 YnSHfjg0Rcws2zdtzoXybdbPWe/cKZV2b7drkFiNyHpOSXbThXbXj9troPJ0GbZKrfbkQ
	 aZ6dty/l4q7S2Sc0aULxpPQIQs9jHfKJhXQkJaj+Kei52Ffj6Ke2b6gThismj12Mjv9iL
	 ZjR4L+tYVzHm0kCzUd2jSBb6P0s7w0dfsYn6qnIqR2GkSHrrKMPYcq6b9CXjJUuyNLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=;
	b=wSgSNfMkrmBlZJ/A3nHFL5xaK5fXNtQtUKsD3d38zdHLKepXBBZ+Z/B1wNnPUo0A3csH
	 QRwKBHgt5y2gR0qgHSdZ3mC3cm+e/VqG+4vgwUv7gBSrVWhNlcY9/2ycRPlrmSI0eihzP
	 PsENlM0Gd0hH3STMHpNSCIkQ+Wk5JSGMogxDude/E8vURdHSFsw2r4IZbfvewJtZYD/U8
	 ATVRTcnfOWijVOvobeKJfcqLFPWDZ1iTtTq/+J4ZeGG7X88hKG4kqgnmVmlXoVh1hqKjv
	 Ffd7MZMojZs4GDPZL9yORLTboxYIavVNofT4vhQ2CiMketXe5BaHDGNUhjZkhAzIrJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1rM15bc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYoD9+v5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F30E606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F30E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1rM15bc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYoD9+v5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3oquO2965565
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:52:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=; b=Y1rM15bcvDBx3HaL
	NTl6QS8gC7v2puC2YmVTjSWVmT/UVrGXXao53WnMY+spO715cbWuKcTDmBUAYlH9
	cklyADUoPwdrlhe5WYG2zPqlvUrsCf9Ro9hZga6Na/2r0PXMnqO5lr4B6taATCMt
	1Db44SIC4jNBeNrnj6V/j4KHRtm8QYclikZWCnEv1bE2yT9ANKHGKlQUucnIWlzG
	ySxP7plQ/GPH2UnUr/Ps4tRjJssFuwgEaoTeWo6NgXfd1qc65U4yFhNfLv5KV3hl
	1Ns2BgGMsjEqqQ8fNV6sluIR6pCSz3ZptzYBfdVS7JmqOSlKzH9Dx5F+/zgxI6ef
	TuG7XQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fccy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:52:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso6710158b3a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 22:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798440760; x=1799045560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=;
        b=eYoD9+v5pkuQe6ZfWdbCXQJ+ewdKXtqbkHwZhoQeiqJVNyXMjQKYIkU7GbuwbzedEV
         lsqlCKH4S9jvCG0I1oa+16C6cVaOx6ps9Azjq7rUI1N65KYE5ttudRKKlSSdpR1BGDI+
         I4iW1qE20jqbBcXGDNO8+KMhhQM0r5yKZl5/nz+hvh21fpEBJ6HwIMVPmcq9Vuy5Pu31
         +2yQdziffzPXnW5c5f3WeJ3NOJiJH87ssbIFTfxpz5dNq3B1BTE9zuHSGUqSKVDJilxI
         d0qhRT/HPnAla6Lw5nqvNo/t+6lAw3GQ0avWPYTKzHQ04jOnNlCDAqlovj4fQCRClkn1
         3rNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440760; x=1799045560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=;
        b=OIGT5zzf2lYjx1cUFqSdk1fbDMdzRxEDI9KHTVWnazSSNR+wkOk0/kx/18UyWkco3S
         NCJqYTjTvKy8lqrRqs8akKwxi8F0HE0p5RYYlwo0wWUhitL2lzM3hYxWCJ0tnJMy1yro
         +rYVtyJ9l+OBuKrt6y6C0LpHCFgnN3PdPjVhf1GchayIuPLbRp+iSkpFQVQRSXXlZoIP
         jUnq3LEMGp/4Y1+VlXoukRio9OcAu5qUMwAVplNA85U1wjIEaXai23ntjZpJxGdpyNRI
         84klvR+i8hL5ZoSelWu5cvZhBIHbGuJXn8LFO5UkZNhapOm80v6xjrAasjyYlTsCMlUo
         8H3g==
X-Forwarded-Encrypted: i=1; AL+hErFgkK6eqiM2yKpqTRurrEZeuPSZ4mguBGABn01AHlO7SNOtcVl5C6gvnBdV85Jd5Ywt5mjje9SL/1ntAtRy@vger.kernel.org
X-Gm-Message-State: AB4q+uFeCVbPsaywWeP6jz+LIJYMZjrKSpa/BKd3vF3JTrTih+UlUNa0
	Ed+FUZmDyMiwtv0PGSmeoFa1ilKMR87wEi34wJr2S3usGv93VtAO0US50ymK5P039dYKnOmN4Oj
	A4Gi2kn/2MKnQd0IEjFH9jY/yyuO6lTZUy/iZcUzsYMFItxBGAB4rLhYPaaqxr8QXMyyo
X-Gm-Gg: AZFdTZdPNFj553lEwJPw9OoBMbKmRutvU7z8blOLI3px8QqQThQEdv/23GegyR8x/04
	ehndKHOVQ34VUUc1aAOcb1iCfh2KMyqMH6CYon5VxMRCi13EPGIOvnszMsLePjEJ99px5Q2GB2U
	oOPeozPGU7c5UytuFPZAXH4EH7slDLCh+PsgcyKQ1QeDGaNPGDmTCS0kaw7VwncRiziZuCm7Vrj
	Fl9UIpkbgOZlUdFFGxK1YM795VIAjoGtODcTST3eHOJrbG7frxkrnla+CVoC4h+qesooCniT9mR
	1fvspAeFvV4sAIfPP6jjqMkTBJfInkNm7mzvs5sWF/6E7w5vcz2c0Ny1Dpk+FwbvszBrRI1KyWm
	nu3Dz9eGmooe+YIiqk/E8ekTgV8Chi7iiNWPPmRGOM6F1Y8CawT6NuqgAJ22km+HN4irnCgczMV
	cTcUHE29qtNwW3bo+TQkQCPxAW
X-Received: by 2002:a05:6a00:438c:b0:8e3:8df6:2d89 with SMTP id d2e1a72fcca58-8f274c0ebf2mr15143858b3a.7.1798440759656;
        Sun, 27 Dec 2026 22:52:39 -0800 (PST)
X-Received: by 2002:a05:6a00:438c:b0:8e3:8df6:2d89 with SMTP id d2e1a72fcca58-8f274c0ebf2mr15143839b3a.7.1798440759224;
        Sun, 27 Dec 2026 22:52:39 -0800 (PST)
Received: from [10.45.79.245] ([157.50.99.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm19454022b3a.34.2026.12.27.22.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 22:52:38 -0800 (PST)
Message-ID: <af203717-0515-43ea-9f84-7beb87ae374a@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 12:22:19 +0530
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Release the QMP handle on
 probe failure
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org
Cc: sibi.sankar@oss.qualcomm.com, swboyd@chromium.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
 <8dde1f28-e4c0-4c96-9539-299eaa4faa26@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <8dde1f28-e4c0-4c96-9539-299eaa4faa26@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: s7RleZ4-Dfa6ZVCPV5MVkP88x8wacPKK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX9oaApgrH1ZtD
 X5CPNDoJYRuXQV9cGI7K48S1q6f1tH608dY6oaYVJOfPQN2+DDe7YNLnkUjkZ/ylOZlPb5pXNUU
 z6KamyDIYsjzV2TQcg5MrJ5AqTmHROujUTe7XNpLDCCwCg0jzgpp6Cadk+ZC8+K/DBCFI3UjvJ7
 D9/5aHiXSMxSTexC70u1Zy3q/BD9Z9VOeqGM7IW7apmTrBf0d2JpUbwFliFj99vwnabv6wcsYKP
 kGyO1k8UnvGZLbADmkatxklMFeGAkQixeshn8whYddwGf+361vHkpjP8Ssh0RJykejJjpIYs9V8
 TAc6NjwAxkyLVc2ulJ80bHTixpoZY+DPIfq47nf7AwCxXX/Q+MWWQNPBNZKSnx6Mmq564lNMIfg
 DqdHNn91az9ylCU0oCDelVX3LVFGyH6RfORZ3as32gFL8riVXQHP/DwBUhUbraO9baszhnVVazm
 +fpP9x7JCIwZLRK53DQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX1woiUhccJf+t
 6q5Rh0PG1b+2JTJB8oiB+IctI8McXzpa7FSwCEnARDNS+zhewz4dCbEHmeaVTndNTogyO7mUdpf
 OAs583j7m0L7e/ACGXEvU6lVQPl3FmY=
X-Proofpoint-ORIG-GUID: s7RleZ4-Dfa6ZVCPV5MVkP88x8wacPKK
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b320738 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=EBmT5ew/2D8jXQgs78x71Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=tZJhFJIqOQEmncRyCOUA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280026

On 12/16/2026 4:33 PM, Konrad Dybcio wrote:
> On 12/11/26 6:28 AM, Gopikrishna Garmidi wrote:
>> q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
>> QMP device with qmp_get(). The reference is dropped by
>> qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
>> registration or rproc_add() fails later in probe, the error path removes
>> the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
>> leaks.
>>
>> Call qcom_q6v5_deinit() in the error path, after the subdevices are
>> removed. The earlier qcom_q6v5_init() failure jumps past it, as init
>> doesn't hold the reference when it fails.
> 
> Sashiko disagrees
> 
> https://sashiko.dev/#/patchset/20261211052810.4075264-1-gopikrishna.garmidi%40oss.qualcomm.com
> 

Thanks for pointing this out. Sashiko is right: qcom_q6v5_init() leaks
the QMP reference when devm_of_icc_get() fails, The leak is fixed
separately here:

https://lore.kernel.org/all/20261127064956.1950950-1-gopikrishna.garmidi@oss.qualcomm.com/

The change in this patch itself is still correct, since calling
qcom_q6v5_deinit() after a failed init would put the reference twice on
the load_state error path. I'll send a v2 with the commit message
reworded and no code changes.

> Konrad
