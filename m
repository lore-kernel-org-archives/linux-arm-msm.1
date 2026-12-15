Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343154;
	b=rftAD8kIy5nOv/Dr57ndIg8zYaCUB5uMrX7cZmqGHfLefUiF+4zPCQBbTH6RAxjEbdeJ
	 W9m+D3RTk7GKCXawRn9P8W67dNWcEj1YiJ362M5L5paUltamwKXcwSm411J+93Y0PFSxg
	 OLT/VKsKAFUIqrqcySS5ILnvtt4Pvdu8DbWByAHw65TQyoNqKu3eqBLnpWNGaCCymE23w
	 GT7FbXHSr1x9yhnhj7GwQRyx38/h/GXmxWtmmHb0/Xdai0rVCvUlS1wDTWkiFmacQj+2x
	 NeFeWADvb1PIOpvQaDWIbwSVt8zYIVFKG3kKdacCo1AhPnw64TPfBhwtSA3B91qmaPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
	b=OWx2+q12BxKtKEkyx+AFZXKLLox6XP1A7St7Z2FW1/gHJiL2rxVZG4LNxW4h46nlKk40
	 c0rKecuiAGjDtZvCpFBwrY1I68A+7Pu8fFgb2S7aYX9wLVYCuo9O0VFvEHgeAa6sqJLA8
	 M9NQg521tE6ovGP6bfHV3LieubbG2qojbj3idy9sEBNEbn12gkJXrHrcqfNbEeBv+7dgj
	 dLhlcEMrUzgyK1m94dwvIJRTlkSlSENGSiNTuudYV48YI0oEIeFiz5UhxJy3q/u3P3VjO
	 qsDfcsM1bsSaiDoIeeLhTErx3quOTuK9HccF75oh1qB7ycPPuhFJ+715tP8FWLSrOGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLPDqwuy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOHiKDgA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAF0606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAF0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLPDqwuy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOHiKDgA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1D5V2602856
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=; b=YLPDqwuyX0Cr/7Rx
	9kFkN6FdJcOr2ATkeSDVpdCQkzUf7+aHMLH2PghZQgrxGUXQkuWRqAcQsz0Ss8RL
	P+svkmjr8qPEEGoOZ6b8FfGrPsH0et5LOc8nrESOpPCRxp6UllKNdY3107D77P9X
	uPX4GcCJQIju7VXx+bTBhUYQ7+Myq3Zjfn/AxOdsEp34IGrt7Si2adCnB18+EHjN
	u7M6+2793G4ZlkcbL34mTzcxc5oyUMqrNnbU3q958+yIRdb6uuAZXcq1HFWsIdZ4
	BHoYM1jsVy1YtT1Bqi8n5u/CZwFh580DFK9Fy0KucXnsykDI4qbK4WlpZgXuVj1L
	OEhURQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1vdp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso189919785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:59:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343152; cv=none;
        d=google.com; s=arc-20260327;
        b=CwUwVESFrOTJ+QBWI93JcMglukYjlMm2wF9WBaO1L+8pK6usqhOupilXHT+l4l5Uht
         85Kj1IPNxzgryI8TTGzL8NaR9+u+nE+7X+U9gyW8sqqJDhMqNjgiGhlJe+IWe+jFmB7p
         lf6tFS4fXGUCLidYTH0HgOImif/HD6wZev13+fkpcD+W1q714IgIM9+KZ3lCN5RkAifJ
         HgikSy4P6VsphW2341tOiJDdB90sHCkdEYjN/9rj1wqXy8eouBP8D4tNRGIi6cKizuxd
         dWR00XNYxHjq09rW4lKlCdPk3xPcYyhuB5jRS5s9U61pk+ncV2lsC7UdloJoAxPX73Kl
         nVsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        fh=W5WHBH9HnvZ0hL0smxFZY/EmyLHQoNSRaXuUCGiYqw4=;
        b=nRgDbgFr6lJw82qFct2oaTXQdaXmuKb3v+qcCWWhSirJKZRpY5TMSOCNQxUuzLQk/j
         ZuhZOMDf9H/OVviTHkfazZ89++jwkHcyajy4VjIvR/wzJcvDeVBe1KdMDIwcomZCXV3+
         tA7ospM+3AY3FNjZHYG8AijQGCbaCVNKs8LLb9ZYWXCVmXM9VdKzCbvPcV8SzRBgAi9t
         4oLGS18fzUjM12zUha+/lTMCGmBtSUM2Dj7wPZiboHHvadpqtL5NXbea4BNmHK7M/XZV
         oqwbpeGIA2dneDHrsvkMDph7sdFwCyLZl9XJPR/zocEakoExKzX07DH5wFU2Or7m9Jfq
         xRWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343152; x=1797947952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        b=UOHiKDgADqmqoIQ1A5jf68CHYBmevlqkfc0g44vjGHUPPHNjDDsnzBLYNX5IHtORGV
         wMtlE8QAGFHLjRwYHyUX6//gORKbv+f8bHDKqp/QiBVhH6DQAvG3ci+444oUZQ6zuNUn
         a44LlEIDUur7hDkPD59dI7YozCdRJAIUcN9te23qdix86V4Eu9x8LLtwNtLX5+ljdnZK
         LhkECiK6R8cT20rZ4chP2IC6Aso0bWq2P2MJhtZqT96xv/JEyru2cYQdH62GhywDztnH
         PI0X2hBkDISt4cr9iknFqHmWAgaahEWMYJLO3GT+rYHEZen4nJbrHPgI5qkhYP6DXAv6
         O7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343152; x=1797947952;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        b=lWIocNQQ63nHe2m+WbWFgqDuSjeFh5ZRT7QfsBXe5T2S179LiRgDAEyfkTkUJ/6LNJ
         R6x9cf2aS/OtL8v7+4kz3vwVa5DicRMPG1Q8Q+5qeWD0CgcfvI1WKwkneEov2d9UWmwY
         7Be29Q5Su+OadJMJl6nDvIfw3ui30jtwsHZ4NBYWBAa8wFaH9jF6dv68KAs0qE7r7+Iu
         0/AlwBNTRP/377AVeDnU1wLhATVOvehE6FNZL9jXChg9XCjLMhFUTzUTlfF4BhzCcOOP
         k6P1BWFyJdd3Brj5RAiEsYJAQfqsXGayhYWPc4JZEIdNFfYxM/S1z8qJfR/CymjZIEEU
         CTcw==
X-Forwarded-Encrypted: i=1; AL+hErFMwHRYpXDLd+7i2vxCkvsjkVq8vFJ0AnLxb91oPa25OjyRy5+kZwDM9J9Qy08B2L9xVpk+2cAmPbMxfnHv@vger.kernel.org
X-Gm-Message-State: AB4q+uH4RQqx7tPb4xLxngYBv0mWHPtH8/WqWbTfTgJ4dfJiXO1cCaz9
	MNcLjXwZFPl9SdXEi8xtLGE6PgQX3qb87V6TciAczbisCOAv+xfhtRY2vDQTgDLLNnc+RW+fivu
	v5J9H4RXLYlz1LkCrjk5xXpc6KF23jdKrH8Cx9u/D7RluK5Ouk2XP2/QGkJgGA7C7TxiySJAmjl
	wK3Te4bsJu1H1/CbsX11xH7N2oShiS75yRbkYwvPjG+mo=
X-Gm-Gg: AZFdTZd3O7mcuwh4B3F/QrhiAnowWsMvXhjUHx/Ukt43R73pYRXYdO/S+jDuLDvA5Jv
	NoMi5ppmS9+cVsy0mcuZjsfVh7PQ6LlbD0RLc99HllRe/0reHW8DM9TFrIW5dAnuGNGu9Ay+hhk
	DWk/B4uEsioA7GI8qCBcTI2fQtKRvURvmIH1AxEy4rmcu82qWZiaJrwOpNfClqIgBMY4Eg5D8sw
	9kQ2a42CZqaBxd7GOwx+x6WgISLGWd3DZ1VPOJ1L8pnsDvRu6xHSujqjL5HnFGgwnTzmFUUVd9I
	w7s1m5ciWRBO9QxMn0BnmA3R4y96g6/lm5TKpBI=
X-Received: by 2002:a05:620a:40c1:b0:949:6f45:8244 with SMTP id af79cd13be357-94cad3b7c56mr416689285a.40.1797343151757;
        Tue, 15 Dec 2026 05:59:11 -0800 (PST)
X-Received: by 2002:a05:620a:40c1:b0:949:6f45:8244 with SMTP id
 af79cd13be357-94cad3b7c56mr416685685a.40.1797343151347; Tue, 15 Dec 2026
 05:59:11 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:58:59 +0100
X-Gm-Features: Aa3M54qwPfJjjXBiRgAOpKYevNxiD-AWw8w97dgKF996VhiXbx9bqCtVwcA8FEQ
Message-ID: <CAFEp6-04-Lta3Z9KH=Z0mQ8F52Px_WWxg8Udgu2H+5RvcQxqSg@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2147b0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=LEQQVRREmqwPgwDVj0YA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2YNqtFO8tO9r
 qrcM/lH2wUmStb+Ox72pecwaRqdEDKqnnpO5MLZEdm8aSKFBDXV3QuEu0aYNioIYH/y68pDusVw
 nQP4TsiAT/h3/Gu5bduMXCXoW3L/1T71OrFo5QwqK+SL0ih/tfON6o+CjDV6hyBH9OF/KCiuJe1
 HNsQ/h/vxVyuZyC+pkCn+U66H7cDJshhRGvYWZgbjFk2ZCVcsvn0LVCHtIlGj546ZDmU5CjiEEm
 E+Qwun6NNdfRe7/Z7D8p38hPMnCg/hNllBIy0cvEgXA6L6R87QoMI8NBo6aOfWuvTahiC+0vRQd
 EI17Y4ArsfBDf/xe9uq+xUQStndgG86vVZaKKcQLcfwpcVqbMcBH2sNsyEuLlx+GkcvA9h4WZjK
 nteKyMUaTPvW+Ye/Oa7fp8kY8sSgVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX/wrMUHl+0Zoc
 sQmR/B7cIkffMen7shQAQZ3SSDspktQwHhEAwQigKAEjbk8sVRJ5wc5csApeBzmzg8kNtmjF77g
 Nh057k2OmOC2fiD/Xp2O5e6mGfIyG/M=
X-Proofpoint-GUID: B15nvT-ABONol8mJvm4ktm2gt77ifHdT
X-Proofpoint-ORIG-GUID: B15nvT-ABONol8mJvm4ktm2gt77ifHdT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

On Tue, Dec 15, 2026 at 2:12=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> When icc_set_bw() fails in camss_runtime_resume(), bandwidth votes on
> earlier paths stay active. Runtime PM leaves the device suspended and
> skips camss_runtime_suspend(), so nothing clears them.
>
> Clear the earlier interconnect paths in reverse order before removing
> the CPU latency QoS request and returning the error.
>
> Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration su=
pport")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

This is theoretically correct.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada..f0125792e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6528,13 +6528,19 @@ static int __maybe_unused camss_runtime_resume(st=
ruct device *dev)
>                 ret =3D icc_set_bw(camss->icc_path[i],
>                                  icc_res[i].icc_bw_tbl.avg,
>                                  icc_res[i].icc_bw_tbl.peak);
> -               if (ret) {
> -                       cpu_latency_qos_remove_request(&camss->cpu_latenc=
y);
> -                       return ret;
> -               }
> +               if (ret)
> +                       goto err_icc_set_bw;
>         }
>
>         return 0;
> +
> +err_icc_set_bw:
> +       while (i--)
> +               icc_set_bw(camss->icc_path[i], 0, 0);
> +
> +       cpu_latency_qos_remove_request(&camss->cpu_latency);
> +
> +       return ret;
>  }
>
>  static const struct dev_pm_ops camss_pm_ops =3D {
>
> --
> 2.56.1
>
>
