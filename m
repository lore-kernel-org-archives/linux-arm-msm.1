Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869735;
	b=tX8Ft89SdxQ3YvMqYEN3JvwNkmN4JyhEAHYUIAXBz2vARD8rD2uIY6HbL3J8U6A85X1n
	 4mpyrW8rUkHqYi0oDM0JBE9FGR5YGaMPTEri5N2MDx4LyKOvQmOsLWzzFVsVCg9GIjdW3
	 H8FP7jYCEMyNs1XhetenaGChXaygWy3eYDKhK6wZMxgUD6Y68UNgldisBeoGrCoGqUZ//
	 AxlHfeKjKCTndfKKBUctj6cWzDi5VdqAfdp6gt4p7CJce2cJ8IfqvJlPU7XvLnZ5cu7RN
	 nkYr4UPFqQaMRlHEGSZhMbKkonc9EwmFSfE4RaOx7tflnAPx8vtS3gLK93WY1oVUZPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
	b=g8w4QD2LHphlZQ7ME7scPkIR7obf8g3KZwaZQCkq0fpjvMXTa+QXfLa3xRYwRYRCNCNM
	 l9kzgpcIossyXOSYl1RHT2p8tD5ZslzX8kO/v4yzJfTbrGtvJSbLZmMPYlCB7FkvD6XVD
	 CWuR+HE7ouSxuznHrjgZRGDCLMzZZCa605r3ZpXoc4rqqd/hASoFwbi/KBrmnPPXcGO2C
	 26p6j6sCvGbcu5eANVRyXf0fPidF7NDttKvimG0Wldl/68rWtTUeljVAMUGY8KjDYEVbS
	 cSV08fK4CzCJh5QvH8x+kf4z4j/fv4fyQDOBcC9rfwa2v2ckxvNM/0eN+In2lz2UesA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSMQwJEk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQc2Xm1e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A675606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A675606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSMQwJEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQc2Xm1e
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQNOR3824166
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=; b=TSMQwJEkU/DtL5ow
	nwwBtdMKQZkDhhpzKrnOu/6gnv6yHoNBT8SAc9idAtWIpngN3bOXWqQ+H42m+jl9
	9L7JhJsdYQSF0fXWLKbhXRXoFvELlzcr7ytTFZQdPvVxzQInIu+u/aJf+mrTPXrh
	aK/1q8+xIT2zGrnrgYthDrE8jJdGAarCnB4zfrNJ/88Jvfg7RB+5Zl1/kB5XiT2q
	2iy9Aufe/IKXDJ3nIYEnl+zpz+lG0cMtYeY+aZ0GnhHlBdDeb5lBaco7OGPNjRyM
	zx+IX5Ts2C6swLNwfOOt9boRr7Ozyj2NAxwOHOKhhv3AwKUSrJG3nc002D+vYJJv
	gn/BfA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62prbxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:15:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95275a70b81so48327885a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797869733; cv=none;
        d=google.com; s=arc-20260327;
        b=n55ISL3PkIwl7UQUfa1w1o3lEarXOcvsce4Z/Wq4B2fNLg5FUSoJ3t0Cv2IH/fYa2O
         OP9Q+iVYVnWulR9yRC6dn692irhxrxx4aaCPMgOyEtZ0+QHyS1XY3vVZvhrYgCkr4s0H
         IW4d/n/2hqWUG9+QYHSBcjTsWJiMFHxFyOVe0XtQmoXt/LQV6EmLY0gTKvfo3KzD8fje
         M9EF7cLVh7IVF2NZu0amnFTG+IJVTMwzguOKnoMC5U7WPLPmU/myzgVWI+0PmxhiVAjf
         xGx3M0hLFyobVLGVjh4vXKeC7FR3x0p+W4Do2ey9EDjPUFwzwv7kP1FmVwfbLyZPX6IP
         6W+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        fh=hp4lY/sLY8Y67nIARUSm62DJES5X6wxkatxxkJ96Sc0=;
        b=dxNKnKpYq14xpDMRkk/lsuid72vu8yEA8NZk1zLEh8tbjt44hc2GVVC5CkED1nhdM2
         2He2zNXYRNhKKtjQipsxwUWspo0INuIeVj7YXl6B+TY7A1T3R3OU7CdKflZ3+b/lSkst
         0VZ5YBNKQW6uz5AqQR1cVeaRSgm4p9h4FAz/KLfLGrcDHbsgvPFDqvPCf+AqWDaNcjMK
         sq6pL41A0WSuFFJO8XWP8geiBV+5KTN1aoz63w84z4I6NWcyR+BBwmW6xq0I8DF3EoDN
         YbXIvR3QqWxp+4RyrI+/VGFU/7JEiwu7ZzEgmIufbCkXFMCK1Ho5qR0hKIX8loP6HgG1
         V0Xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797869733; x=1798474533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        b=YQc2Xm1eUujE1mhDQ3swPcchl3E6A1JQC9GImQRREkusaIoRR2ef+UUwdpPL3QuOZ6
         YRdSjeWMHCYiEjWJ0NCkaKfgc3qAzcuhvOnYgrcMIUNSDbXbEBi+yRmC6wLq2nTZJ+5R
         luDz9wdq5wbjOmjlxigw7GXTvoHmKniDtWIttGxv/euwdH3lOK6y2loxkG58n8hG3OaL
         iRwMls2SWfGd8o0pWIZUNShdxXwkzjepQsVHwbGRKJ5chnK7IUUh96yk0PUU+NWs9rQS
         P2Yydl07yKHd6VCR6K30UErrGgRJoUIJTZs8K7K8dUyuvnxcsV7VVwbuz6qkQZyRIayQ
         eGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869733; x=1798474533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        b=aOWcz4ksYEZuWUXD/mTUdI3cuKxOMJSFaJmrlIy6azjNkYFxPvkBjJFb2hXJOLKuaO
         zoxZU/5pE+Nf2aK2ZRV+a+eJtDRTzHMVGAoJkWLsn+TJF3gL45mRYOdd3rPF+zFmI5zV
         O7uEM4BE8JpA9+xMmy+O4vwZDJfUsLOk5jC/EgFpA0abc361PB9GB5PHU0lbezgrgx5c
         KRw7N4IhbgTh4Mf3SawSjYP9NjX5umXi5FgdopPYFP7bqzXXsPadKIPyDhRaYOObWGJv
         xXjHLdEXD+a4gYgQdcNqWB2Tp/rJ/QBuoVwkg/uFQ/6tFdU+bLJYAgjRU8szHfrNS34C
         7NeQ==
X-Forwarded-Encrypted: i=1; AL+hErGMHvAPkjkYok0m9YYAXnsVH2JRIm7kaKLPWC1WxdZTkNCeEje7KCBWzuiMegumw5FMvlaQm7MqYALWxOVR@vger.kernel.org
X-Gm-Message-State: AB4q+uHb2QsHIP6iKbbdQo4FBqCEUMqTpjo9nhNUGexwPCzFEcP/AcCs
	okO/Mck8Po0tORpwWp6p9V6jJMvi/Vi0aRxvH2EYY7oAyeGbFnXDhEPOPKOD0lMzQqWfG1ArskR
	mzZ1N8zyT1hqg64gtrCHo1ljdwHMR4TVWdoVDnjUUn9ClHSH17KfNafxH3ENVojSMp0/PI7BPTY
	VpDAIq84FFb22yGO3dHHr3qjARRzsJF4jRNB1qpJAGeMk=
X-Gm-Gg: AZFdTZeNBtpwF+S12/hbjyNbx8J70rIuhxQrekj2P3FNJnYorLWtxoDoGfVmtaJV1Yd
	/OnXROQEDIRklG9CUzbXM2xTNgiY0AWQzt4iAlhTdqCdZk5bCkf8msfGRWh3M+nqXiCEko9p1Rq
	0X3gIHFw7pqx8Yj9k6CUHSIDO1hv8DCgkDIEmGZl+abc28/jeVGbNCGmtrkVxUQgsYVG6Yz53fg
	7v08/8a5oIKgxBwPocLkUhG1OlJU/dhHKZxngiB0A4WD2MYm6vS0HwbxcPdWPZxEkpI6G/d0IJM
	ISeuj83X2N8FX0ydGT/vRpTklneaY9vRtvQJ6XI=
X-Received: by 2002:a05:620a:3193:b0:94c:9bd5:fbb6 with SMTP id af79cd13be357-9559f3b887fmr112889385a.21.1797869733169;
        Mon, 21 Dec 2026 08:15:33 -0800 (PST)
X-Received: by 2002:a05:620a:3193:b0:94c:9bd5:fbb6 with SMTP id
 af79cd13be357-9559f3b887fmr112880085a.21.1797869732568; Mon, 21 Dec 2026
 08:15:32 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179474327647.103840.9539614513141118915@seu.edu.cn> <179474327837.103840.1575327107966587170@seu.edu.cn>
In-Reply-To: <179474327837.103840.1575327107966587170@seu.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:15:21 +0100
X-Gm-Features: Aa3M54rezH5KqhOhcKxxP-d4GOtF68gMmONCtvrxv8_7PnsfAKM9zwjQTDy9WM0
Message-ID: <CAFEp6-2RDVPjjsOfbgL2aC-bSMVqGiM8DzJKKpUZDGiyt0W8Lg@mail.gmail.com>
Subject: Re: [PATCH net v6 1/3] dmaengine: qcom: bam_dma: synchronize
 outstanding callbacks
To: Hongyan Xu <getshell@seu.edu.cn>
Cc: Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: E9Ay8AcBJnut9Lg8Qw-ssUqjeeXCFNqR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX7xJ+rQPN4Gqj
 9SHQQ1UguPzxihFfb8JmZ/8i6v6qgAwLqwAtVAHb78ApA/ZDhnQxXLP6vjDybfwS9v/qAB4S+/u
 Dpum6PYsKUDCrkLyF9CeZ8kUQQqWGZQ=
X-Proofpoint-ORIG-GUID: E9Ay8AcBJnut9Lg8Qw-ssUqjeeXCFNqR
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b2950a6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=Qh6-byM6EaVBkt_gezkA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX6b0czbbuCh1G
 lAWtBlZeA+6WXGx4E95F/VIeLGi1fj+tX50XmCrRoW7dt5PUZGirrJ8x0We84lz98W9xPvI9r3+
 FRfyGLUiNfLiQko7jomaOy4GlkpnFYWNaEP3EUO2NMrmn9rHFmNDLt4FTbqUCRxvXtbHZ7xk98q
 hWeeZIDnqO2KdNIE/IJB3sm9yVA/i/d2BUGLZGAo8VloIaNmCysxCSRie8HOWdIpJyyfyqxuheh
 xUELlg+O4RjsnaxjUeQC6I7TV4xFYxRU86ObdvbMYIRkRCuxcpjBheq34hJbRvj3wYm8L6LfAK1
 t2F4I+lv2o6WPPgnfxDfCSFK0ex0xU/PF66RBTwA9+7gSbrs5ZNt3xwEIIOrFu+imcUJWjhqFLC
 LUioFK8PAjLU9kJoOEbzI073ZtT/BcAIpoj82FLaxu65nx4dRwnSBBLMxvjcOTwpwR5KwLn1UeW
 Mbtk9nWGvwwuQlQj+/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210039

On Sun, Nov 15, 2026 at 12:48=E2=80=AFPM Hongyan Xu <getshell@seu.edu.cn> w=
rote:
>
> BAM uses virt-dma to invoke client callbacks from a tasklet, but
> provides no device_synchronize callback. Its terminate callback removes
> descriptors from the channel lists; it cannot wait for a callback
> already spliced into the tasklet's local list. Likewise
> vchan_free_chan_resources does not wait for that tasklet. A client using
> dmaengine_terminate_sync can therefore release callback-owned data
> before the callback returns.
>
> Implement device_synchronize with vchan_synchronize. Clients must stop
> publishing new descriptors before calling synchronous termination, as
> the DMAEngine API requires. The BAM-DMUX client-side publication
> boundary is handled separately in this series.
>
> Found by the author's in-house static analysis tool.
>
> Fixes: e7c0fe2a5c84 ("dmaengine: add Qualcomm BAM dma driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
> Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>
> Discovery: found by the author's in-house static analysis tool.
>
>  drivers/dma/qcom/bam_dma.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411..8cee883 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *ch=
an)
>         return 0;
>  }
>
> +static void bam_dma_synchronize(struct dma_chan *chan)
> +{
> +       vchan_synchronize(&to_bam_chan(chan)->vc);
> +}
> +
>  /**
>   * bam_pause - Pause DMA channel
>   * @chan: dma channel
> @@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pd=
ev)
>         bdev->common.device_pause =3D bam_pause;
>         bdev->common.device_resume =3D bam_resume;
>         bdev->common.device_terminate_all =3D bam_dma_terminate_all;
> +       bdev->common.device_synchronize =3D bam_dma_synchronize;
>         bdev->common.device_issue_pending =3D bam_issue_pending;
>         bdev->common.device_tx_status =3D bam_tx_status;
>         bdev->common.dev =3D bdev->dev;
> --
> 2.50.1.windows.1
