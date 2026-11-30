Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045605;
	b=IaHEr4p686p0Gu/W/3DEQ3kOtwQI6/2YPhVITyuxtxFwhZhoyWkesxWv8oiztXAQSfcp
	 X919H5mDB7I2HUFdSrDo386C1qyHLJ9PVgSM9QTNsQW25IpcRb/QKpGvm0A3uCZnigaRc
	 JHGfCaKhuJyf5qRICMGWKdzQhpOAgKE4AnwZkPO2U3+9D+ph8G0EetGEYVdh2CjLB+3kK
	 XtbGHNPyVqROdvs4HQmiFK0rwkyAU7zfXsytmobhWb3gMhYy+q8zI3KklzmtdHAXgMVC2
	 aLTq38igqc11Ps6FwGoHi9G38FdwgyEFldNicSywIY48nGVMPeKsBdg0PA+5fVIwN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=;
	b=0epw37xShvkx/HygmzF2/GLQhPCU29slbgS+WuWpLPULUhX/5A8sb6zhwmncDmPvAOoO
	 QW8uS47T3boUZYZ+EhB8Isc41NLbmqSS32jtDd1e7MIGPHa/VOzaGge+v9R/LSauaL3wH
	 nS54MKvb9ssaSRDiXIEnEUkTeEcrYdgJBXzfHDv5O+eGb5uZ1Oz5LEsO8+6ygP7HPtcIm
	 57HaCh5dlMmT+GxTxw8IVrTcoPhGRV4Vadcg7gfLlW7+CApTLdn/Oq7MBghpvk3oVDSFg
	 8x8DsEdRwsGys9lerMo6PEsiEJHnALb2CqHULKlDSkS/D49RaUiincN9BVL8NnZWiIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKZYQRyL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMGPAR3r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AB2606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AB2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKZYQRyL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMGPAR3r
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8heS3501384
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:33:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=; b=mKZYQRyLn8edBF+f
	YVEbZPUinYxes+qZPTpUwDh1vhRYc2soJj4ePSObckHvDqNOQqlUQqNsyRtbP6nW
	bZ0PmO7k/cbBjcWABQlByqX3RwP0m1yU2P6oc1X2WmIfaRg8/qQlzFdzc7zgKQ9O
	Cpbnj9cEdLZTYyFJ5iq2YofOxf7bPw31t2YRmkLHZNtNFiIlpBAbc/7535T6HD4p
	LMQm5ZR1i5Zd5FsZpj50mRp2B9WEbKgLN/UFDuMgd6f+W+uRf8ynQCLA3IRbe406
	dZ/jTbb+WUzy48zGK5tcWjWCDzXaEpm2nywLhgmzo9mRDi3Djut9eaDIl61li5/R
	GcW+yA==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphw01-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:33:03 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5734c551a7aso1442519b6e.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045583; x=1796650383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=;
        b=MMGPAR3rsFkVdvaAEn4kMJv007XNc++tlIS7EQ2eCqwAqBQZPavaYgE8JXMu2B9wDF
         QE6HpCi93dL28/somuClrDNbss8QFzhoSIPpU8Uhgt1MfIzl9lZcFi546NQAUrKEno2a
         ShmeCwpHWtDbAJXKYWa7fHbm1ZOE1zm9qB1F42wrAS+pqYP7tsD02J6xCSdLOtC05DdY
         lE+WqcAWnaggUxpqFNTLU73TKDJoPT+3APyXWOvQm7pGiZ+GfSw3UCYx5jyIfet5J9qq
         W7pWOunjtndu4SZAHKKvJaVFBjWyFtkQQqQgg9jvFd8iF147Qv6iUdznX8UW1H07vXS/
         rGBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045583; x=1796650383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=;
        b=B+f4nL2VNVqfXeOY8vprLyciU5+ZVbwtcchRww2BoqgEkhSEYcYDR2tA/JTj9ma+k3
         6R2NwM4F3RokHiZCzTYrFoiLsXWP1GbmLSH6KJiUjPQT6NvaUbwDiZrBtLcSv1UGz+Yx
         TQigWVD2HiEZKUvUkqw/ZhqXrr7J14WbtCXDCJw8HvG9emRtw8zaNMOcJiHGwPuhda2y
         0RU1ZD1Mw8ut4k22ERn3/Y49qWzH6Hpko9qlZCIQ+8HI9NybMVO3C4Q2+SP/5UcYaRp8
         PX748GZX9Fu7p7n/S4Ho23cgAhFRVx3tKdT2hg9+aTIL+IyZ6gY7jhRvch8ddi2hkQSZ
         PQzw==
X-Forwarded-Encrypted: i=1; AL+hErHWmuIqcUP0NsCMxuA/p2sqQqKmOEciQov44Xj0VfRRlf37WshUZdhRRcMamKxXPpriYYkJHqxj4dyi2k9T@vger.kernel.org
X-Gm-Message-State: APuU4Z9/woppi9FspgcqNWl9YXaY95/ZvRzLtA2ndLs8BjfigcMZ0zat
	1od0kC+Glx/LABAdKU4QYBdS1W2PiywFah5liPn3NT4XaC2DIYPWiAOMc+wB2jhl2y2dz+uYeQH
	BZaOa6KlgsdB35PBIxbuccuzjp6FUzKHN7Cn4KNQ1XIzUW0S5pQIhHtIYJViozEXat26f
X-Gm-Gg: AZFdTZdxVFPWOoouEf7xVS+Xd+XFgdnGiLGFt4WRAhvY9bVt/4mcToCui7WsgeFHyXp
	VTITndCAjH+yjg8YYcVH0WKn1HeH/eD3PNmRkxvyWLdxzC0S+UpPJtWI49GOed6bdJqd43VzVdc
	CqTDl+cpjErZomDJStTEvs3GuBuV8M4CFV1b4c6mJpWmnFxGqWvBz33IfSbM1R89pgr51VlMJn0
	LLengpR/Gbir1e6weIhEtOLTf7G9V+lZ14xfaXj0rwe8wtapsw1xaOV+9i/O6/M9zxAnBEnj+Hk
	w49Lu9eQ5CIf7mDgdZUIY7QQEajbCGCgg/sPqtlDmHWja6E2IKF63baEZ3dXtAfg1mTHA3OP8O7
	GmTh3/hd1hPnvjsFsE68UNGh5oCvmY1NC/Pg5M+GSwvuqlcp85EbNVn7GFHP/YGUJQRnC4js=
X-Received: by 2002:a05:6830:6e10:b0:862:b558:4c04 with SMTP id 46e09a7af769-86314fe3616mr47159066a34.0.1796045582646;
        Mon, 30 Nov 2026 05:33:02 -0800 (PST)
X-Received: by 2002:a05:6830:6e10:b0:862:b558:4c04 with SMTP id 46e09a7af769-86314fe3616mr47159029a34.0.1796045582273;
        Mon, 30 Nov 2026 05:33:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1155512066b.11.2026.11.30.05.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:33:01 -0800 (PST)
Message-ID: <88f4e071-0ffd-49b2-8326-5a64aeec8947@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:32:59 +0100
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
Subject: Re: [PATCH] regulator: qcom-refgen: select the MMIO regmap backend
To: Pengpeng Hou <hppiscas@163.com>, lgirdwood@gmail.com
Cc: broonie@kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261130131710.81970-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131710.81970-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ONozdB7jDFTJAjkhz6C7tTMFnTQP6Yvj
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d7b0f cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=81n0RDKEhK3WceDd460A:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX2vyPdcqgaBxy
 5iGxuDesDU2Y7riIUYSguzoqDk2j2ALeYlWhHlxBunrCq6xheU59z9jOwF1lrXHJd6/T2aF37f0
 zq4soQCSqYjaTgdRIxf5Q3xCbEOuCLc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX2oSawx6Y5s13
 /RRdrnKZDmq9g7/ML/d0T9AuDnmcI1cF4laRSgCGmnCoNYlJfmMcDwIcmsEGp/XCcE2VBsllo47
 8rLYANwT0pxiyKt7E2pQ/wer+g3vTCN6Oc1wWwMDPf/rFIWsteOOxINoe8vu3kV5iS0MZUMJg3u
 uiTTvCcU6zckwXO7AYEDOJp9TJIC3mrwMjnOi9NxfWkQME1gnS/oCbhZC2I38K2wW0aJvcaRQbb
 KJR+C6C1Fk01qEekVhDOMovMi8JWDlPSv/e6Ti0sA3P6njYK/UXEZIhEVCMciCAOiiJuzkhp6d3
 X4Bx0k967HgRaBmk5iuJWj5GAoNurDK1VGI904BnosbaBqLcR4mTMFimcfhLKEE9ajLo9XK53cV
 zD47dqu8pgGIIjdw0e1dRxOF7qqnCVzBXEfpdKZpcDOc3jgfPEjisR2Iqt81SSlOhcDk8i0h2Vn
 B33wyF55v1Sjtez9dNQ==
X-Proofpoint-GUID: ONozdB7jDFTJAjkhz6C7tTMFnTQP6Yvj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:17 PM, Pengpeng Hou wrote:
> The REFGEN regulator driver creates an MMIO regmap but depends only
> on the regmap core. That core dependency does not provide the MMIO
> backend, so the driver can be selected with REGMAP_MMIO disabled and
> fail to link.
> 
> Replace the dependency on REGMAP with a selection of REGMAP_MMIO.
> The backend enables the core; retaining the old dependency while
> selecting the backend would introduce a recursive configuration
> dependency.

I don't think that's quite true

Konrad
