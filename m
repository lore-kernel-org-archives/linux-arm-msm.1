Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328313;
	b=J0/G6Z+P45dltM3Xomwj/UWqP3kjXv57bBi0eNPWAd/ojj7pTdOPFqIel/rGvWa6TCIK
	 24gAIpvS9reHUR+BRR4BeuxtUv2rr6qVPC8zihZWwfq/QXCeRKBGiNFkVUAdH92dHNAwp
	 xsBz7RBWiuNZLpKsI3qQ9niSJDvlFJFd8eUa/Wc1AEzlDRmSB/p+fYHv7xuqMQGn6qv0M
	 ZimY3TpPYsG3ZTbDL4x0eGk4Qae+n363+Q2l2wXewFYVHCW0Yc/v/o3xtHSm7uizJWZYF
	 rYK/xUZSJE2pGuLmV+yCLyomBvsFxuBTDXcHfd4eBfRaf76ByHVEqsMB4Hz0sGvoVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D+cf8wSl+50ZSojSKY+tB/++yFlgMcFfxyPeTWA5Ous=;
	b=MSpNp0XrXYeEtEHI5cSeIbcwyMZv5vbRWGXganmBZ5NkCc2NawSVlDlpgH3TyjYU5waN
	 JQg4L2MfbiiW+tWzvGkXDv0ECRVEd+FPMPsuWTby8WZ4V0AuhMPsVshhs1VbswxhZN9P+
	 0MV9EAQg/kZkk6d3hFWMrbztQCF9RRBRVeVSh8TcaXa9poVIBa818w1W54YIa9sD3brsi
	 LS2Sf0bJ2duBMZF6/gXRnmm3HLfOCJHPIhPwea/FthihrKPMLY60IAL7s/YqpusRhTc8c
	 cjS5/dmYNbFpBO5JaZdkMdIKJsV/eeVqsxGFPYJhQPdopYcED0xPBbzK3NwAkNG33JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvidmvap;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvRJvaOt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD78606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvidmvap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvRJvaOt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y3Yl4029583
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:51:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D+cf8wSl+50ZSojSKY+tB/++yFlgMcFfxyPeTWA5Ous=; b=Hvidmvap1IZsbWRF
	bjFcawVJ9BzpaMCyRtZE0rvIS4pTwrPk9PRjnEkgN1n0l0LX5vHgfWUDHpdGgSW2
	/FxJtbGXPL3KqXY0eLiFnkVY1XVo660EuEfF9i9qId4OlqTZ7uSkTCT4MVbzKRN8
	plJt79OGpweQDfsUF1KC4JV9qHpBa7QfLBf2tjIj+aChZKeaHHzdEUTvQpXVwT+L
	3LW5DLWg1+onNf3E2Wr6FyH7E9ZBDqJyrTVus+uwjdf/9jz7iuk/4+QrtPLt88rL
	JxaSuznG8LhhFQWA8HHmMe1TmIr9l0tSdVVWGsz2UUJxk0mo1UwZtdDc49cSaqbw
	5DcRxg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0924w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:51:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so724251cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328311; x=1797933111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+cf8wSl+50ZSojSKY+tB/++yFlgMcFfxyPeTWA5Ous=;
        b=VvRJvaOtcdbPZdrTd7PJRZRg8lxJsk01wZq8WrQpGCjsjn1wGpZjDUNVxjZqCa8g9G
         kW1kmSAtx0iy5h/sS39hhRkezExQTa9F0J4i9Wm8gIjpcR701b0xWUpNpwPwSZXHKybC
         tzVMYOuzCouZZ6SzJKjTzLpjugvPIWvpwM4D7UCS1JtJIa+IyYBlPNPi/AaMIsZ0jHxH
         Iq7VnkYEkIKHRFQiE/0yEjHwgojQuDrJNwpuGB4CovHcfZZykY8IPEW1myu4sBfr7gjL
         NGGzoPPlw3899FyIAMcFqdGTFukUii91ZHSa77sy9ZZcKL7CAYNShNifzbg02IoWgDc3
         KCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328311; x=1797933111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+cf8wSl+50ZSojSKY+tB/++yFlgMcFfxyPeTWA5Ous=;
        b=06v0rgQqrUNghcvnK/8kaaYZN+YA7ZOhGKyIFVm/hp3YNgEeLOyio8vnQDWeVs8Dbx
         kGLngj96BoS0YnIMEPXQwJbyWtn4KYdVNHbopG2FLi7k/WYXt56zm2DNu8sur0rlETaD
         mBqoSuZRQh+AsVNbhOOq2WsibMXNE97SYZJJ1kHj0aBZ4ScbzeTcKozmZqmfsObM2UJr
         NeYVY70P86cedseUCgU6IYmifNLLEPnasj6KK/2IvMZ2ZtPMctbQB6p2oXD229bKXEPX
         TxpGZQ/ZYe/fnt/h/qmUg+4LDKHuhDzf0et4EKtKecrdwNROu9G3fPVo4U1U3tpHPj1n
         kUPw==
X-Gm-Message-State: APuU4Z92mSqxuD9RkYc5gV5mSbtIT3lyE+6culxLwbYaOG+piEEAdujE
	BNsAt+YdYm9zcJe//0oj1EsBDIbekJ05ccwH/e3wf5JhWrCADizYFuSnS5o8SKZsCLoBkP/9Oo7
	YpkqTn3ddzAd+GG+St8K77r7KYcscug30sQmzqc9hFdAsYsnAI3Q6+pUMxfqHx9hDLXJR
X-Gm-Gg: AZFdTZc75mAG+aByBvt3ymbt7ma/HRFOgO4sEDXd09TzJn/juiIIhaISk69sp4Xe1VP
	zYljK7ffAP4Hhnfqfm7+vqDyV/fY8J9coYCsZyLThbn9clEUUnav/rtt2PgXrJQumUjlEXT7L7k
	LDIIns35YWz/yAeu69+ut54k9I+zO4N1K30XpdXOVuZjxfwQ8Cd1ck18FK+GByBJAU//NCge2p6
	SkwehQyYU0AiaOElr9tMBJZHP2eAYrZRMBJsJNsYMxsCb2HxGop9UKOerL0KYLmWgQ4mEDjkFm3
	MYWcvsWf9yNNseN2EqVuu2f2Jf5nLPnFM/JhFu6wrYw54Ptg9sHeSrW1wo9flZoCIWRmqIKh09U
	vraMfNcn5EDH6jPQSrzDjx1lIAmnSTjLG09iaCNwpKhBxdpJRbHcOcCYoycvidsqUsBiShfU=
X-Received: by 2002:a05:622a:7390:b0:560:370d:1426 with SMTP id d75a77b69052e-560370d1628mr1689601cf.3.1797328311228;
        Tue, 15 Dec 2026 01:51:51 -0800 (PST)
X-Received: by 2002:a05:622a:7390:b0:560:370d:1426 with SMTP id d75a77b69052e-560370d1628mr1689231cf.3.1797328310622;
        Tue, 15 Dec 2026 01:51:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d48e5sm38287066b.74.2026.12.15.01.51.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:51:49 -0800 (PST)
Message-ID: <9a38c0f7-c238-4563-bd30-c3fcf8102153@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:51:47 +0100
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
Subject: Re: [PATCH] drm/msm/adreno: skip duplicate debugfs_init on unified
 debugfs root
To: devopenm@proton.me, Rob Clark <robin.clark@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261214-b4-adreno-debugfs-dup-v1-1-0884deeac6b1@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-adreno-debugfs-dup-v1-1-0884deeac6b1@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfXz0ACr6OWQbR6
 WjnsM6r3Wln9CDy181PDmd6ye5+0qUhKTWNfl0L0ZeYNzCpCOiRlUkatig/N77l/myCz044gHmF
 wN7MR9mpiygpMOa5LOeitI89gLVkkdomMvfLnb3uLRQ8+nLsAju+DJq8UoOkNQC0ZDX8H/jbJJY
 482Y8Kif2FSHypUTwUeuZTj8aC3zLnkn57q6yIc7HpKO7fDS4dvQCtU09wLwQybYampibtMl82l
 64LLfLaqMKrCua9W33Xichk+VgvamE3MydcOaW8+Kan/SwY+IFEcwnxpXTmF80VEVd47rV8Lx7v
 B/DD1kn4/OGeMijNgWZF7ED0mfeKNwXMUevc6eUn9g8Dd1yLON+cJD0jAI4KKI0Tfi9DU9lHXkr
 L2Wv+2ywUukRvWOWheF+YBF2F9k8s9O6Z0XF4TKpxRX33OWPOJ1a+NWLNSDclELlyXouxS3+SIn
 YAMkKa3CahXPaJ1EJ6g==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210db8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=qORhRPawmhYCLg-kTQEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX8QWatjhlR0A7
 z7lUUwhe+S22LGEfzYXMe2QlZPPi2X7TaJge1WgjfvBy+X3kCPTgBFPuqA68FiwYT3/wIPmMrdO
 MMvbmXojAI6vtMdyBRoWm16SE4FVxaI=
X-Proofpoint-ORIG-GUID: 6mYQ5Fxd19OQIQt5je8pQwBHkqW3t3cr
X-Proofpoint-GUID: 6mYQ5Fxd19OQIQt5je8pQwBHkqW3t3cr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150039

On 12/14/26 12:15 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Since DRM unified minor->debugfs_root to point to dev->debugfs_root,
> dev->primary->debugfs_root and dev->render->debugfs_root reference the
> same dentry.
> 
> Calling gpu->funcs->debugfs_init() unconditionally for both
> dev->primary and dev->render causes duplicate debugfs file creation
> warnings (e.g. pfp, me, meq, roq, reset) during probe on Adreno GPUs.
> 
> Skip the dev->render debugfs_init() call when dev->render is NULL or
> shares the same debugfs_root as dev->primary.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

This is fixed on -next already

Konrad
