Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507446;
	b=L5KS2CHkk1gHWgkKpItYBtwifeWsCJxzshLY6AYAJGM8qUZvJQaOgWFDH6j+M3tZM9hM
	 WcuvpTmpoPi2FmlZ4mVhlbHxlAO7WqITFbi2UlIoSHUqH9N+YV7MaiZ7XuV5kno6RW6hG
	 6381b0yv1eurV5ulAvoVx1Qza6hxQmEFN+l8UGfS9weNyltpXcCO1ZFkP36lXn6zD3WGN
	 EBt4Iac4lOLySZLgAo6cP7wscRPXtJkG2koVm42U6EJO8NmqqBex82Hlmamecx/iqXbCh
	 7WK2bUZhdvwtOOLtRjeyRO5K5w7F8f3haXEFFejI1cgYp4ChtTnnEhMcLhpPbkzdaMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
	b=AHxGw6Lar1eVk57hi8L5q5CrenXLhoPeV5sc1/3nbZSfTv5ellAlGsKrPHw1gb13r1t6
	 XI+mcrPWodW39Xtrn2Kmc9MVmUq7HpzsQg9ys/yk6By4t+W2jIS4QZemavy6hTBPM+keL
	 P6haVb2PQQ3sCj5FefDfV+dPmruVdj9zpXbYSiq6Vn95OaDSTK9W3555CjuLRivtOTGFf
	 VapmUBjhltlEsL6OefH2CEtABC7kxlU8jH4RDuqnwj4EBfTh4PPh/ZkA1kD+vtXjfq28i
	 UHOVrRkAhmQafS1cYpIGWMiYRQ+SkwDs4yJjNvzQka7EadUObFMcpVjT53syKBaz9mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78919606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78919606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQp9Q110676
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=; b=ARnu1cjD2NGMpHMb
	Bq51UykTTTR+OFeNU/BAYTcaQ96Iuy0VGGA5pLCq6/CnHA6FNnVOb9z5RTngSXdC
	I87yVKNZ3Xhy4TkWZfhKp6wvWTzoWrpTLmZUtG9ZBhncmSVGsLxT4oZgP9IcPObP
	vU9nS0Rj5pXfgt39p2BwVzY6JaqJimc9k9Umm5sqn1Jv82WeJ1C+m9Rc+Zi6wBBp
	ocYtx4d7tPt46+aVro5nzjPTjyJHKkG6fYzwoKIXZqV1d3+kyb+f/9C8BASQqT9A
	k0FCHYnw1hQk7qo1Q4ZIWE/0WRgwTYi1pX6/eVQVglpNV2Nv3+Smlf+X0ZCBjGJ9
	ZCYxIg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s05wc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce19537cccdso362854a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507443; cv=none;
        d=google.com; s=arc-20260327;
        b=myLeHkJ07ZVWlvaSYYLwlirCc6QXllJ8hlDb+akVgA2KplVp5DJNvFWrUKt/3Rhzo6
         8tbo6FDEvWaw9NiuPb+Ciqhxn+L9peCSOQv4vfOgHAYBlC1KhLBcokNPBtumlmd8SRyG
         12pF4nnySmkpUkj4wko05iEHVH943cniLhn2Dee0CGYFjYOm5pGl8lAKPmmP8k5gV+8c
         cJhkUsD/8uprLJ0AdS4HdpDo3iMHTzTJDR1qByi9y/bGSeoQWKKFRsdRllDXnoT3aqTi
         Tezif6APRQ5EfA7R3fErgtyoy/xPHRu4XoqBKd0DsUrCW/l/GPDBCzt0LJ9PCq8V0qtf
         TECw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        fh=1fkqVgHBxu5M5i6iJZLySrEjplc6ji4JVZ2b3yjyl0o=;
        b=HRLG0X/tHB09QzBe184Dzjk3RQUVLobiobcGZy0P0GNDF2+xBzoOIjrRQmD4XTcY8o
         ywuN2s+Vd0hasHUBnOVsRVGQh6WH25atbGKRiRYXo/TJufaVLWhcXgprW4nYXuFflx6W
         puRXc9AnlzU+G1UR3ainyHkwaWOMyUxo7y3luGeRMMYwLUTx8rlDR9RINsXV3a5B6jxU
         pXIt2d9SLOHPcuLfY2VXxwXG8aGCwG/d6KHFi6B7Rtgu8E4GPnko5pzqIiCW47Yn4IMm
         2E2bTI5qpRNLz3ZYBgzvLcCV9OWZj9xrxvb5pSb6xfG4tTbCLVLBxJMPAgyhZHc0RJGg
         0jEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507443; x=1798112243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=QWU9ZtDirr4EzbD/tZDXc6KylujSJ+YRi/fLU1qbHVGEVNlFaTbtT/zs0oa8D3NQ6B
         ERXijo2S5ZZvgwMQwpB6u8gkfdDRG4Ge8cFqtBKRc8z0rMV/e6N4y4SE4/4f1b8oDU3w
         QrJLM8s9YmJSw0+Ov4KceNNPdBsLCN0ETE+SlumwcowjwTqgKQCpT3QCCPrVBaxV8x2s
         EK7mGtSTOECulAMtomiooN91A3yJfKF/w00tCc+GpeCvK7wScypzOZHYvc34UVI78ITg
         Lrr7aL+8b07gGVATE3veDNyyeXh2Y1rzXx6HIiaBkPTQQ/oDa0a6BNtYUcmLh7LJsjMH
         Vhkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507443; x=1798112243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=hCDmQBs99GH5KDGanUCpdhemTVqfbnZBkbiqzwQs1Aiimc+tA1WE2CMJVcty+iUc31
         lsCc4QPihtwnaMCJCPNJRis2Rxq17NKFbj4nwt3Jbr0qOdjpAuCCcGj3iv+UFKMusZ9R
         kjDuO1wgh4dGUN/xylk6Z8lopDcoC8r/inlvI+kJbt5TZWohjgy5qOyJqzCZZU55zKWm
         CxcSG683U6F0c0XNBp/GAa7MibsesWvWxzrnDAOSdjcwqa3m5Crsu7XetiduXU8hCSCd
         qOzRqPdknckC2HpHvkRUMD6eulTvslkoybQnLc4qv8K3rJSe7sJIwT8QufUPRaFCZs3n
         SRPQ==
X-Forwarded-Encrypted: i=1; AL+hErFrvsE8tYFRWrq9eFrlQmNwrPJw+9AkRxw2cdnqWTOmzpTkOEAlBRP+JkzJLse8l7W1COTqqVUtiBiPpi+n@vger.kernel.org
X-Gm-Message-State: AB4q+uFOUPwpKdKfkMtxC7GxnBSYQugWP9LWsqIlva7drERoc2Lm60z7
	BhZx0/XtXvFF4NGErJPNpv2hHHPvn4hxZTJBIIufVNKiuhYajqt9w7e3ZAxhi2Jihcr9DqxO7dy
	Kuf26/j6nairgETRf4djgA0HkZkT9EDgYEz34SLWXN5NCtJE9EdCHpXPrfugKMSBTSbQ1E0sQEJ
	/gMEzJPEYmfdVdupKm4BivLiIQImXPPl14LpgQHKOpNv4=
X-Gm-Gg: AZFdTZe4QoCw+Ohp/GWISmKAnYPGwusIYv5DbRwHwNJiWWw7ETWbwYuCPh0gwlXxEt9
	S9rMqIxkK3U2gxvnExgiwTwSMxE2oe/dGSNQdYLDA/kloaFLkaPRz+xMFM54YmAUEITpZw+ZPSv
	sJOskRcI/9e6lot+I/iRqTBF0QaQ2QK3lsVfYA1nIbwJmyA+whyxx3rwk2HJ5+F7zDPDmz
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id adf61e73a8af0-429e8d9b208mr1883271637.20.1797507443394;
        Thu, 17 Dec 2026 03:37:23 -0800 (PST)
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id
 adf61e73a8af0-429e8d9b208mr1883247637.20.1797507442910; Thu, 17 Dec 2026
 03:37:22 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:10 +0100
X-Gm-Features: Aa3M54ow1wE72I5Zt0p4lrsi20a7DphG7LXFq4Hk92LlVHGrh15GBTr3MQnxJ0g
Message-ID: <CAPx+jO-q58M6GcfwHgCmu1pE+TZpBtBUm8p_7cM7-BkrM99snQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: hoEY8lVqTYxDLQJxzQoCqxXOxgooZ5mp
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23c974 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=dZbOZ2KzAAAA:8 a=VwQbUJbxAAAA:8
 a=YXFUVzDM3ZxDuwo9ByUA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: hoEY8lVqTYxDLQJxzQoCqxXOxgooZ5mp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX9anFrPmaUWN9
 B3+H1b1p6y5yGQmotYhVFTwg5vHgyACsjv25sperifpMrpkpv3dzuFSgxhSjLo/CQgAauM/eANP
 dW4LLKbfcahV4HHgvd1yaTPV1vZyi7SGJcqCBziuECUqErsuwHCnhAK//XI1DhJp8VuOFdeupzf
 Mktxq1rJ4R8iFmlPIGxSi7qKna+xzJPzKTPBZ24GtwyWkDNB7hJ1e2osa+gDDmaXWTTJ/YpeIEp
 kaazLin1kyAphDzCmKzNR+VU5euIbx4n4TQv0uq3GKlSy6ufa2zeMWui0ZiUgc6oATxSEBvx+4Q
 h/O16ch4/wB9mwVCaifD6sFZGANBT1uVgNyvB0YWqb+KBy83LVZngh9u2rzwKTL33X9DqLrRSLT
 lTkAgkzLnD7N9dobH334o1iEk4UX0D9OYk3NBdD7PPTkjrqqYVVFWsss7bDYD9MUIXa/bR/y8q2
 ryknbk8m2zcjLDDOYEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXzQN9JRkrDZq6
 ubYzgrepArnhDSNMVRl1+DfSj6wE2y1bisQie8L8592AJKswIX3GcFtkCheGNmLY7m1FCrbbo6M
 R97pWf1kDjcPq6hTllL0oXHZntpPrb4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

On Mon, Dec 14, 2026 at 11:15=E2=80=AFAM Jingyi Sun <1045704958@qq.com> wro=
te:
>
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
>
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff =3D 100 MHz,
> uV_high - uV_low =3D 100,000 uV, and max_volt_scale =3D 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
>
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
>
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reducti=
on)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/cpr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
> index 4e86ffc85a5b..a8aa3d889979 100644
> --- a/drivers/pmdomain/qcom/cpr.c
> +++ b/drivers/pmdomain/qcom/cpr.c
> @@ -1005,14 +1005,14 @@ static int cpr_interpolate(const struct corner *c=
orner, int step_volt,
>         if (f_high <=3D f_low || uV_high <=3D uV_low || f_high <=3D corne=
r->freq)
>                 return corner->uV;
>
> -       temp =3D f_diff * (uV_high - uV_low);
> +       temp =3D (u64)f_diff * (uV_high - uV_low);
>         temp =3D div64_ul(temp, f_high - f_low);
>
>         /*
>          * max_volt_scale has units of uV/MHz while freq values
>          * have units of Hz.  Divide by 1000000 to convert to.
>          */
> -       temp_limit =3D f_diff * fdata->max_volt_scale;
> +       temp_limit =3D (u64)f_diff * fdata->max_volt_scale;
>         do_div(temp_limit, 1000000);
>
>         uV =3D uV_high - min(temp, temp_limit);
> --
> 2.43.0
>
