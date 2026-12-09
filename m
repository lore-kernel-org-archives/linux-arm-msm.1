Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791400;
	b=Gt6+rutyW04weI0NVwebJpBk93PT4gUb5JgNDxWK6vRac3t8Zp9KmPPjKltTVKrIgy7X
	 QTj61IQ+GyMnR27ZleEFtKjUkUucDyP9rP/Sj4KyZuYf67EgknyTMGZ9ds/St+XXY1EdU
	 aeVknwYbyROnZxr0Yl3Ke9V2Dcicb8nPK9xMfax+mSJGpmYxQCT674tbvMG/kJbVjY/NY
	 SmHC7qUTtUgjvI0uk6klIfi5o3RckU0Gnw5L3K1PTJCZDk4EhlsuZiSfMzWY3t2nQyphK
	 vnSUC4w8IcgAUEJKbQlk6150AlNYhhFC3p3CYFhC5C5EqdzZNeQoKHsaEmJzO/P1rKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
	b=zqxTBP+lz01J1K4nzOxwYZ5cKWoEpETl6LMrwO2aa0IuIkh640B4lvo6tGKl4GmTFZwc
	 HmhI4HEjCDfBoIxmecaltKXvmK5+50U77306GldGCc2ZX6iZ8QXDuVxH1Ye+UTX7Ykayr
	 64k0J9uS25zh+bqrBWWIe0AjbfAmQsEsr8oxI+GcRIbpTJmy0Ri4/kb87NzTi0eRD71Lp
	 OoB+hK3YVHSvvcXeHoukCm9fH7veYYfHubhxXReLM8tiReaKIUWTiTyXa8Wx3HjL2ylkl
	 Xahq0YOmeCJrM4i47bCLirsDma3cS/6DXyCbqMpkF2alsjTa+N5qtyTdnv3grt6R0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4F7606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 04:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94WHmr3869587
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 04:43:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=; b=XbXoYQtq4n/ZnIY/
	VngfaaZ3gqXGcLwR00l4ln7/d0kXWuarIirGtuYzQTli4xZb2DGQ7mkPahDdFjSq
	Q5rz1FgSiUTxnrK54FyFIDoCTf1yKY4syWoVHmX5EiG6TUqJObZj2QMVYQyKC3Lq
	sWJIUFaeYYoEy2FLexzAboeSQnzT8h0IZIvd+vqA7HKXmT+W6uSWp2NXz5dr6k6C
	MlBxTyMEpVNT2qiRNREgaKadIOw5Bl+LyFFWnN5Ie+qilR5ImhNROe7VDnBgxN+s
	UzbwoEsZRRJ9uEzwr+AcNNou9T/xAbLeRbRAod7JwZ+QZoG96QFFl8pmlfnz2aX/
	bEp05g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh19vjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:43:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso361602a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 20:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791397; x=1797396197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=T9Gf4w44v+sZyhVwQvyGFFrEC8N4/3l9p8c7tQfFn8jY5J0DnFr2mgdaSlOhlOCTK+
         mgrAxfJN84lxA1aK03aOjabQShZ5MS8+920SHLVaFp/NqAgoOAaqDuu0YsrDtN1ImD/H
         2vpp/VrTDHBPHtUvZ4HTdugGrEzHZpgtAGkYeV9uXZNfXcuZ/HX4ZiIn9CDjsziqFFbH
         /0mB9NN4hh9C0p/vixyoqQx5osJ8iOMsmk2x04BhJ6YQ0MSd7eQg4nbkIuRgOT8kY5bI
         smcDwWzaMdTGzt8lIT774Oku4HmUBVYSUpPEFS1EY4HV9vX9UJCryIYpjMO26bI9DWKY
         6bOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791397; x=1797396197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=nZg9o7nz4u8q5J5l7cV5DJjgB0WXU55jPxJLWBfEtws5ILm+hVBjZga78mXO/fdkPa
         5n+R6s2CmOMUoOQb7F0dI548bOFxX4gkdwo4tBaAm+tX1DrlcXflSurYbMRLvb0zoLHJ
         ZcsJxhzg5l6WKakXUCzvvPypqcbUtZmfnlkzYB9N/gHqeJlCOq7GCUmswHwIMuYKnzcP
         2lRyVmc7E8qL8LoX1+ervoZ5ETl8RlwFZmYNf/AhENiRmgDjtokH9AvJRgUa/Z7wMeCD
         58Ql22GGXU/l/95mmjUwiUI6TdWRrzdS8k2IUQkBUOhpyvFLE9qAUXqMCiYdMF0SpKYC
         5dyQ==
X-Forwarded-Encrypted: i=1; AL+hErGNK4wip41+tIVC2jakpIEiHokwshwpO1AeA3CjTvH+FnwYA8Kj+VUGvuHHHhgym48NiYuxtN9WOPXjLL4t@vger.kernel.org
X-Gm-Message-State: AB4q+uEKNzsjPtmk/Jxmi4kkMemBLg5V9UlGo5R+yYCTI7iOqf34fG84
	lgfQ57HuhsstlCplhnU3aqcLkrf62INe06h/nRwv03RFRLM6NmW+bHlxwczyTqegzxJRgmwoxJc
	/QiWuqL+6fxyvB1IUHtnuUOt5RpXY5/KMPkimY9CBCmtqSK1ZuQATPkxOuIXoCAKbw7jy
X-Gm-Gg: AZFdTZf4QJXmVACxMglGUQf3uwdhTnDG8M1ltbufM77HNnSBAkUOjCmxKmlpI7pMn6A
	dDe2ZV9+VkTwq8sIcNdpF9vUAjoirl74rt6l5mXnF0aUvLW09IBJ7bCg786NOXywZtIDxSOcDz/
	3QI4m4HTK3SiIv2tSNix+QtLgbvHd6BvSwHGoFJXCiGCwcsUwgm6csQHmqy8OfxK10ZT/5nRm/R
	XX4ZrF9AZffy1GyjIA6D7VC7vuE2UlNRuPSkKSqcYsstpB1K4EvUYKeLpxfAIaUg03dP538QMNA
	5IHnkh077aflFWSBVybikLd3Gh+I2x8uuUq1ro0B57WALEnx5+iBmm8zOP11GaCF61XlI9vB4fW
	5FlrdbUbFV0RPGHe6CkCtVy0qkFaCDNjK5AYnB4qqjesTQo/ASllTENqYdR/grp30lBWSCyS9RF
	iQrw4=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984690a91.32.1796791397517;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984677a91.32.1796791397055;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
Received: from [10.218.9.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm222542a91.4.2026.12.08.20.43.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:43:16 -0800 (PST)
Message-ID: <10557d9a-d36f-4b65-a41a-3a8485fcd9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:13:08 +0530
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
Subject: Re: [PATCH 02/10] i2c: qcom-geni: Clear dma_buf pointer after
 releasing DMA buffer
To: Lee Jones <lee@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Roja Rani Yarubandi <rojay@codeaurora.org>,
        Akash Asthana <akashast@codeaurora.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-3-lee@kernel.org>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <20261203183214.1939736-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bQ-ZTXT3BP7rZOi8kqqzBiGUrx2Yafig
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18dc66 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VCuK1kI2h2WpsOX7V50A:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX7DERIuky6z4A
 hW0Egf0W2lf9yCKMotkxhFDf/mmEoQGgfHPZrmP2NOHpaWDDjkp8FMZgGhmCAxKabVj+nLJgecJ
 4EMqLj2MWWl8Dd75FZ9t6vlrJHmR5jT4h2dkX0M9PXyFLNODZD/WizRYEL4bHxO36CeAaE/HyO+
 8pXpUz6fr00q6b6QAKcDdRiuidrsLpR3yeP5gyTew2G2IHbks3i4/yDSS9JBBxC8mrIHfnThREL
 u5AI8Gso3UFOUdoBHk/NSmjdX9xINQqxFiQGjGyIsiZnexI7v4vc/P3t0RujzU2yLWFU5OHkpk1
 kkKBIqNAWX/xZBpC/Cr7C9XuQej0HIF7C32KjpVUd1POET/tjABBdLdHmPm0iCQLKEHJimUyi2z
 u43DjpNbjGMNxJP3tgonA0AGCe09/eT3Hs8aniYXNXMOlMf5IXCN+zfJ/Kwt50VhETsCBffaQ/h
 m/K8nlGxSps0dcYJd5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX/+nZ7/S0vR/y
 NTEWu44Md7mGR0vQtxOeieSAjnge+pwHfLaRhRL6kgtGHddoBk5NyyEpeCa8xXp5m+8hgVWbb1r
 4mEsd4gA+kCJSI+iSysYAAa9P0gIwj4=
X-Proofpoint-GUID: bQ-ZTXT3BP7rZOi8kqqzBiGUrx2Yafig
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090015



On 12/4/2026 12:01 AM, Lee Jones wrote:
> geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
> gi2c->dma_buf without setting it back to NULL.  If a subsequent
> transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
> gi2c->dma_buf retains the stale pointer from the previous transfer,
> causing the cleanup helper to unprepare and free the buffer a second
> time.
> 
> Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.
> 
> Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
> Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
