Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807842;
	b=kk0WICbqTZ4dFuURMfZaFZnsI+Gdfh4VWiJbBlRTyZ4wVHSJBFAwi2SKrvZd3xFjiR/i
	 olCrVWMqVUfMgS0LOpQzKdFSq2F8WGX37tvpHgoBGUTfG+6ZK/1eusGmvxzxZOa61ZTMT
	 wBbMy4+yNKl1J6JqvVBzhFvcPjsxwisJdFmf7N16E2UoX4CvOmOv/VBjAD/tKlHCNZnRD
	 +yIFL2fdLQImlkIRXkAI1Q1qAUrJ1f26ZBWRB+/7wHud3sGoJ2S+AfB1uCwtkCUUUDAlu
	 +mSwe3wl4+AFW6XezGTfcAnXifrg069mVL2Wi5CCRjPcdYbkjm9IvdCYFrmDei/ku3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
	b=WPa1k4P+YBfTSFgUD+XpXj4gaSdWOlfj7XwyT6shiIJxcNWlBFfAFeHrol7YnbnaszS3
	 ucIWKPU1BlTjI/F1Er/A5yFB0oImfhghjec1w+WfOgG2YEmobAuC3Zva515aFtHRADfTf
	 6xCslmihHYaptej4bG61oTqEbGaJ/G5LgL5eufKb1G/P1mFcU2faREKeTObIWQ5zADptp
	 g/QH1yr9NxYLFFCDWL9LCBNAQhkNaC5hPOetG3o1fl07qSjEgyHNlPjktfo9p67v1tXhX
	 2knQj71BQ/E4obzMaBuAVTFXkRKVg32iLLh753qSDdNEe90vurrKMjFGuZkpdMIGO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROb6nvQJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud7wvH1j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC761606A683
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 12:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC761606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROb6nvQJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud7wvH1j
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701AnHnS532332
	for <linux-arm-msm@vger.kernel.org>; Fri, 1 Jan 2027 12:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=yGfXoRWUSU5Vl
	JW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=; b=ROb6nvQJt6p8PH5rOh/WmT2mk6Fhl
	KDWQSfG+sdfALhbCeSRuKpDhYO4Szg4GHihZ5YWN4BZXCm3bjPHIEo3VTl0wRlCE
	g4LYsMuL8b5UV7u9sD06buE1cZw0+OtwcjKig2bKsrV6qOtzDz9gpzKyElHp77fq
	RTpsZm5qzBq0EgkEiuvFcAq5O3R8ptn4jkgkuYVfaKSuThUWt19iMXpAJYNP8TAM
	TqM3oYTro72p4gvnqSIViN0qhTWw0nluyRjgXnVlsw0ro38PBqw5ITKiF3tclpid
	I2+fRnF/YvYW+QSgBvsFNfec3vwVvl2sLeCf9X3gzIu2fsinEerjAVlPw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jx6s28j29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 12:50:35 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b979379868so47206467b3.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 04:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798807835; x=1799412635; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
        b=Ud7wvH1jshA2TLeKz6hp0vPZmUz7isj4lbnUJoDIZ4sdCAQ/BRA78ecj1inrEN3kmt
         oTOwzAYdpr1lQUIjS2s5r8YXsAt+58oZy70up0NUmYNj1yerwhdYwx5iIBSx9HqPVZh3
         Gg0nKY203ogeHLWPNTPJl0ky7jOUFkKkwSSBugyLNZZuLxfCwhVk4PTtTLl0iep2kMjP
         bradcpAIqO6qLo4qKKINniIqbIjpKQEZLncUpEkUtXF6888aUZY3R2vsA9oE969wf+Pi
         RAOqfkUNy6+s9fmTQgx3UUG9g33YoNX5y/A6PyoTkB8JrnO+N1u9xJd7RmdoE6PLgS72
         WkDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807835; x=1799412635;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
        b=r9senPan7sx4k7BAzxdwEbZQx0W4hdvvSlAVfJwRFQqTIXsSKYrN+7BHYmrVIyONrW
         NKcEprzurp5mJJdxsqO33NrquRnjHALi3xuyxP+NiqP3ehcYwSrkRAKAIx8w3iTDOXy+
         H1RxupW8ykgPjDMOJ0hj9lyAHaszbrkKHh9drzxHehmxfBtChf8uEtNr2gva0HiqUuht
         PsmebFLUtxNkz8Ur4UQwXhbMAFJyhaCk5fdSlJ5LeASyK8ZNxfL4MulnLyamw3N/660a
         YEcEsBpkNWJifXhLrVOLe4JsxXM2D++kFubEecFjw8OQKPS+5qXW1oSOk1yrO8N9D9Zd
         Y4Jg==
X-Forwarded-Encrypted: i=1; AL+hErHZw7WJCcl3YRVokbRV1Nlaw0ezSimFkNmxMMc/e3gyw5DUnzi1YA3kisByftzqoMGRMUDqb06CfVsMURZm@vger.kernel.org
X-Gm-Message-State: AB4q+uEJXKZVisCFEjKugT97KnhodEKhOT5RGf8Yvl28+lp7tifC/KK0
	Z7GaIg1F84lzktlOnUf9adYvC5KhOP3EOdYgv/sv4fxo7t/UMLqwwwhntMoTNbV1uKQpFyi+nOO
	H0gUT7qL3PU0Uszdcny8RmlJmiAYXy6rfDFS6TC/VjbCV7NGKBKp5VTMq+yNx33penkvk
X-Gm-Gg: AZFdTZd1fUX3t3UmG8JRiUohYh19X2QEHV1JQs2UxIvKMBVisQ53vmokXFEfKhxSQwu
	v/6i6UWUO4+2He1DQl0aNMfYmov3KRU/TXn8yep6H2wwiayYiTYys36mFbB/HjXN03mV51uX9yD
	X9RKc/g1ch6BIYbjx+93nweffGQKpx9L8z4QE3syWQ+5rWPwC9TiD7wDPJspcRafDcTpScONMME
	tBNjf0FlZrrPcxY9K+vlMIg8C7vRmeL94ig+XHWSY8csK3Y6pOWjPFwUJPHOgg7D9sXHGfS41FG
	nVb1P8tfqpampYH+0jAvl2yoPGVBwv17g2dS2ozjH+bSVwVajVYC+Wkfliop4gcPk3+bmyKpM8O
	Yk9vsTlR4lNnwXIu/TyKmZiuBH89V0dEH9s0m9FxuMEGPqb4StRZu/8rNwJ0MJQNjFvfugs8/e2
	LZ7qOaCkLxnX5seZSbnhCwbCMUDE7fznW1/KSwj0nCrWQQ8GTN+cjSRxMSdA==
X-Received: by 2002:a05:690c:7108:b0:8b9:49c6:d2f0 with SMTP id 00721157ae682-8b949c6e9e2mr61484897b3.64.1798807834843;
        Fri, 01 Jan 2027 04:50:34 -0800 (PST)
X-Received: by 2002:a05:690c:7108:b0:8b9:49c6:d2f0 with SMTP id 00721157ae682-8b949c6e9e2mr61484837b3.64.1798807834265;
        Fri, 01 Jan 2027 04:50:34 -0800 (PST)
Received: from [100.117.202.52] (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d9418392sm17302859d50.3.2027.01.01.04.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:50:33 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>, srini@kernel.org
Cc: ekansh.gupta@oss.qualcomm.com, arnd@arndb.de, gregkh@linuxfoundation.org,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel is removed
In-Reply-To: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Fri, 01 Jan 2027 07:50:27 -0500
Message-ID: <179880782715.805945.1762672129112989336@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: ziLCGYs8ECVqGZJVzCV-rDtQg-r9Wedg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MCBTYWx0ZWRfX4lvC5TroGBUB
 AOmE3YQnJjQYL9G/xrYrege/yQ1GfiklXMHlnoMyon+xylA6TLvoWy5OxcAHUiFHYPoKICuxCEq
 r1M5for4WoLvMGBepUw1ouwSqyYIPLZM9WID14WpXaidNIGAwpqI2LiUPpkPJuVwJucJVU6KPz+
 UIzbpkDtckMeagc9jdK3VGh93Dyj4JqYuHn7CB5RoGSCi6i8s2CAI4UldPLf4WTeBF55bGDfA/X
 g91R2fLeXbXO7ilYEErJdupmQZTi+xkQw+rpIe5Vf0NeNh/RnnbUeRFCcatEQwI1zh9x88KpZfl
 JFH5bMsAV+ZTaK5fzGAVq2b21ACX4TEZdVOCoRnrvJCyIhvD4ATY5vTR6N+j1esv3jdg+lVlxZF
 mhRDnuj2yz8/TBSPbyunTeBFtmMdqHlwM8zNR4pyDfxkJFSET8qYLxe1o2gDh5I/GmXacusMZcm
 mpvpo+7OCyTxUXgtD+A==
X-Proofpoint-GUID: ziLCGYs8ECVqGZJVzCV-rDtQg-r9Wedg
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MCBTYWx0ZWRfXwGSzXSe2d1BI
 DWi4MFa56u2ZP4t5i92eM2+VKfVZWbWuP8tXOrnjVOzJqiHRykG/AqRy6fq52c/63gEFumC1wxF
 ugDtf5przvm8I4fI7CBEgIvXKObwXYE=
X-Authority-Analysis: v=2.4 cv=atMnmiZV c=1 sm=1 tr=0 ts=6b37a11b cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=SneaQWK73k8xkoA2:21 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10
 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=JS8U3uj1XcDpNDs9vDYA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010050
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 24, 2026 at 10:06:47PM +0000, Ramon Jesus Miranda wrote:
> A fastrpc_user outlives the channel while its file is open. Its maps and
> buffers are then released through session devices that
> fastrpc_rpmsg_remove() has already removed and that have lost their
> IOMMU
> [...]

I tried this on a Maili MTP. Crashing the CDSP while fastrpc still holds
buffers used to oops in fastrpc_buf_free every time, and with your patch
the kernel survives it.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
