Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134843;
	b=XfhsE8hXEceEuu1LaT7q/JahSUxFJGJ8cZKV/OKF3Qfab4EKjc/CwAD4vcv5CI6zB+N6
	 Vkqqq/T36lp/nyljqekc1VDPdm7fpZWaJ05MkXC9jNplD/xuGB6WwVBXCKkum1H0caJCT
	 mo2lEhy4i2a1TD8CiUr7vtRdt0ZhIRAflwKbwZ14wv6+sllEqavATUQ6AMLSulqLq80cX
	 lKNNiTQ3+V1DbiNgyOwCbOiSqDtCnmTgYG3RX39DWabGnOIPaSxKaBqNp+85/zttvxoz6
	 8ZORgTBROFMNIDOL6z08OX9roGoJMFsSw+y/IGCOQFbYCXRaw9OWhvaTC88vcisRDrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
	b=I1pqfGMQX8agt2UVV5PKluJLnDCJMbB+wFJ685ukp6QFImoMl2Z9J9WEyqO1fi4Gli1t
	 gb4k/9ZFTAhGO+Vx9F4dHPco1GMwcaxhZW05UpnYo8MFejH46HPFomMlajO/MXDb5/1Jy
	 kjAjjUYsyoyIosMgGNIXGyA7mNLOw63kgS1kzoX069BOAyMA5IszrFBAx3SbXBk8wcchQ
	 0VJ8jcTM6fBVbwHIsw4c3kkPYghU9GZ50ejnRyK5OVtsoyB0pOJDgIG/nPztyXPgNuNfN
	 Y4VWCPf+nJ9k9sS+rvmy5D+2Xx4zeX01jfohsEyb/IbIy661sjJPkkfgMVS8vyEuhHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASbKrcu0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbPrQXf8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DB2606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DB2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASbKrcu0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbPrQXf8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1a9f1172502
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=; b=ASbKrcu0UyvDYpWG
	O5z2rdEyoLz8CW9JyWCjHt3ZbRxqqutrBl23DFTdIEsMhBe58ZQM9pcuAog9VF7E
	71j0GZQIc1bBfb8KTibWs7tTLfQrk0nDAsJeMIApNgqYG6KqtM3foEkYwha8BLMV
	DV19ko4cJ9CHCM2YlzWwQ00We+sn/WwXYA+5197GLicRnVKElWxv30mfIg8eNAdO
	vmjtSZ0hsFa9pMCvD9xX9lTeHszRex80zi+E9vKgbO5GYuf2+VqWIq7Ll0JLrAZy
	FxEGyaPaPyOmqGD/6OfnJj331DLqMB3wdodXQgqKvfpFFumyrWyDeEMfqf/39qkP
	sMnPWw==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2dwt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:20:41 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4eb0b989f0eso14083300b6e.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134841; cv=none;
        d=google.com; s=arc-20260327;
        b=IqtJg5hVVk+81EQCFyRe59gN6xZR4CWma1rmYO5t9KNI8tafIwDorbM3Gao1beQpXk
         NxF20lkYjAKj7d42RMWcuBh73ZzvHlqdo+Wi3y+wmRMrhh66GIRbB/rUddbFAmF5Fsjy
         COhddvC5G0UqNjELFSH1Zxd/zE4x3qbTYa0EmtTgYabCAV1GMBhC7R+4JfJPZ8HTVSDp
         RoDP2Bwh30C5xNTmJKK8qq2X22MpXhjXBYPH05xIEHVn0VgizMCZ5zOlXYK7SA0lRZuL
         JXAriQFHrBUEZTb4EOjWUUpNGOveO/UDRBunu1dmrWDGkBLZlHXThd0bsecQ+txyebzX
         yHlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        fh=b+O9c91OrKWdhSfSTaLT45ERs1i4cOQhIB+fFzkbrRc=;
        b=Qz12bpoWGlKy3QRy9hWpkjF5OwCeCxLWbdZ/B0IQdXupKWMVJPyVrb5P4F1bG34TPU
         3Lc0mPS6gZTlPWsO7/N35Kfb+6VjCGxP/cxVyyVhewTvmSy5c77jTGN7KQFS1HgR3K/1
         dJ7S8yyVsbjd9hUjY+U+fr9EK1QWyjdXnrMKCbIzcqZ4D39XVx7dTBZViQ4GHyHC5z3h
         vJLn4wXU/WhxMGVq1dRqBY5L5Klw4l3hailrrwWnyM1oGTIOQgjTwMkXs5R+gs2EDBSN
         5Wccbzb3piNyQ/TfuwZq1PmPOASDmm3YPZvFWVxGNjTfhnq0zvxloKtFQUzarwkbtWgy
         Y3/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796134841; x=1796739641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        b=gbPrQXf8oXULIfZ9Oy7Gm0GF4vyH166ap5M/8X+mbZV4yaof5tKONfRUNjNiE/31gL
         +sjLmau+hD8ugstA5idz0X5zsNC+hgLqv4a6zMwyhSq0cR2n/KoqweQG/ctprKDlexKv
         JSbsp1h5b6flLgPLjU8BeabBzdDPb2hLgaCxjzVEYeKrrRblFYXSllyRTJyv3x04a0e+
         hu52PtvF1nvD+DX5zBIt/dHg3WolJFf3nfEtxwOtwUYSbnmU97fQEpN6qy1Wx/zFVDjF
         /Cll7NTfxsV+avBolXTtcDQ6pqnVYXeDqCueFPUFtuEhMA8R6R5oLjN1INpSAOOHtwG8
         Draw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134841; x=1796739641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        b=hzsjF5NkR58/e/OikTX7QDIgMkXy9Xz9rjlryUpyfhxMqDfG/VP+3r0q5itMs/1m/t
         7mPEUWqtaWwGMCvqovQuZxbJvKJQHtDdPqH0qneknb39qgIEkIuwe4RBT9xms826Jgi7
         bqhZ2Oyj5BjDfbQbV5jbeApsQ0dhC9amn0mAjZs28skJzsQ/2kAMoZZUSh7/1lLm6oWJ
         2zRCZT8G/gEPRQJjIXG2Dn81bERKyLMHDeZQ+OEz47HTqgsDsdpxjRmSRAUyujusNtSv
         zNhLUKME2CuFwfhWwBAEzc+xR8naOhcVAth3lW5KIj5nq2d9+Gf0cztRxQpRIai376JD
         m/DQ==
X-Forwarded-Encrypted: i=1; AL+hErH4eiIv8RfbKgVKaYUav0DUneMFKkivEwNppcSJq2fVWV05wChUz0YH7kB49cKdST3wWssHYAc8MPFuDmFE@vger.kernel.org
X-Gm-Message-State: APuU4Z+heAnrqvBRnjcupR4KKA2B1k+sa7pyV/ZvM5X+6BDotlsgRAVc
	CBwbwpcfQzRfQAhkkM54Q/rnZCvnyTpPZDQuEerCfyq8t5ph6TjqhzFb9XcYorQGn9UgNS920ip
	UVwCDSIHZNpzxXzbK6B0vKSOyZZOiTBxnl8DAcd+TsEpjxndsBMxjhDmwfaPzYXNRro/w03MbO2
	8C6/FcjBSwexViOEWnJTy/5rsF7pqh9HRSX50ZJYBiaRUXtLDKBWC87g==
X-Gm-Gg: AZFdTZfxaCzlB4mDu3DOwHdj0eAxH1FFwJGUJoW/yMImDBmAxGgpiflcLsjCHNU+qE4
	pz1gbDLmTxbM+uD7jP5bRlPuuo29CH4XTdaj67R2oeFVlfDUEaL4KwNgHWeoyVYRCioIBUiSkGh
	6YVMAARUtOzUPDW3ukYZQp0L+Wk8FD41rc8hOJkdgLzHacxkBOOspt89F59riz4DWqRPWHVmq3N
	JR1wfSXvnEnIGDvHw+sehyrahOn5U+EoQJ33U8litMaOFT3YbxHBhZQi4aBhd0AI9kM7WOlrMY=
X-Received: by 2002:a05:6808:3026:b0:571:d883:d551 with SMTP id 5614622812f47-579789ceb9fmr27247508b6e.2.1796134840943;
        Tue, 01 Dec 2026 06:20:40 -0800 (PST)
X-Received: by 2002:a05:6808:3026:b0:571:d883:d551 with SMTP id
 5614622812f47-579789ceb9fmr27247475b6e.2.1796134840253; Tue, 01 Dec 2026
 06:20:40 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-1-e4b6ad98ce9c@oss.qualcomm.com> <db12d1dd-d4dc-4272-858e-4a338410e352@oss.qualcomm.com>
In-Reply-To: <db12d1dd-d4dc-4272-858e-4a338410e352@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:20:25 +0100
X-Gm-Features: Aa3M54pFzHBA0OmLCCSuBhvFqnH76zp-LeSEb10fXzUELk1P6sf7bAPyQH2TMMI
Message-ID: <CAFEp6-1J5_MqRR2_dsTYPfuUK67xBKDE0vku+QPrsw8p7373Xg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] media: qcom: camss: csid: Add an operation to read
 the SOF timestamp
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX5k3lrRwapOuo
 btSbOkb1PVigf2ETYy9Iz+WxDLQE1bPGMRi227dAQyA04wMenH69yFfde5bwq1KEVQaP9BDCXYR
 XEw2cYRPm7Xa9nBcOtXiiJcCsIL8+PJLaLKS6s6VxtAGIJOt9aq71RzbsrtGM+wJS6GVfrcZnSO
 Gid0ARk16nghJoQG8jd5Bn7tlAVXHmAvorpkR0iWK8PCpEhDuEazF+4Qw25EcOOvbtggSceI/do
 RiBZWaQBhPAHBEKQX3+xEKX0dVliTY3S+NIHhk6LdqsQg9Ogz2eWrAnZBOHCvefjaK+JtCoXz/O
 OEAx0QktMRaoOr2NKV/gKBH8XL0MeGH6vjM1svZDRmNB3niLITwWco7xpDB39XdAAj6bUdF30G5
 u5zOsEyvP9jRp8q5MuhsF/F21+BX+tz7TTWU2rmO8rGz+NactpQXStt9JiPjKJhUw2scoAN0ump
 hwUfHlgZBHAWWDRahkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX9vkLzzw9qIcH
 RkvHilLTep83Yswc4OjSkwP9J9f5PA8HKK9qnofeLuqCmblq8gczaVaOarF3V4kb8BTs+nUlNOT
 YJkPs1peOCRy2ggwRmPchD0mFofAVAc=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ed7ba cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=n8IlR8rfZ27013JM:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=i4Wmwefv-WSC_MBCiJoA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: zQZZIWy-YPk4LKE9JaQzCPpQ43cLsa-x
X-Proofpoint-GUID: zQZZIWy-YPk4LKE9JaQzCPpQ43cLsa-x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010056

On Tue, Dec 1, 2026 at 12:19=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 11/27/2026 6:11 PM, Loic Poulain wrote:
> > Modern CSID revisions latch the global timestamp counter at SOF. That
> > counter is the ARM architected counter, so correlating it with
> > CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
> > into the time the frame actually started, rather than the time the
> > interrupt handler ran.
> >
> > Add a hardware operation returning that counter value and do the
> > correlation in one place, leaving a CSID revision with nothing to do bu=
t
> > read its own registers. Keep the result for the frame being captured so
> > a consumer can pick it up the same way it already picks up the SOF
> > sequence number. Revisions not implementing the operation keep reportin=
g
> > the time the SOF interrupt was handled.
> >
> > Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-csid.c | 112 +++++++++++++++++=
+++++++-
> >  drivers/media/platform/qcom/camss/camss-csid.h |  19 +++++
> >  2 files changed, 129 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/m=
edia/platform/qcom/camss/camss-csid.c
> > index 588122beec854ae5b78de9997b68c7a81d4207e1..436478fe1f65642ff11ae37=
07df726d619801a8d 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.c
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> > @@ -8,14 +8,17 @@
> >   * Copyright (C) 2015-2018 Linaro Ltd.
> >   */
> >  #include <linux/clk.h>
> > +#include <linux/clocksource_ids.h>
> >  #include <linux/completion.h>
> >  #include <linux/interrupt.h>
> >  #include <linux/io.h>
> >  #include <linux/kernel.h>
> > +#include <linux/math64.h>
> >  #include <linux/of.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/regulator/consumer.h>
> > +#include <linux/timekeeping.h>
> >  #include <media/media-entity.h>
> >  #include <media/mipi-csi2.h>
> >  #include <media/v4l2-device.h>
> > @@ -37,6 +40,16 @@
> >
> >  #define LANE_CFG_BITWIDTH 4
> >
> > +/*
> > + * The CSID latches the global timestamp counter on SOF. That counter =
is
> > + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> > + */
> > +#define CSID_TIMESTAMP_WIDTH 56
> > +#define CSID_TIMESTAMP_MASK  GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> > +#define CSID_TIMESTAMP_NS_MUL        10000   /* NSEC_PER_SEC / 19.2 MH=
z, reduced */
> > +#define CSID_TIMESTAMP_NS_DIV        192
> > +#define CSID_TIMESTAMP_MAX_AGE_NS    (2 * NSEC_PER_MSEC)
>
> I am not sure if we need to move this in to per csid hw implementation. B=
ut as of today
> all of the hw use the same timer/precission i think i am ok with this as =
well. Just do
> add note.
>
> > +
> >  #define MSM_CSID_NAME "msm_csid"
> >
> >  const char * const csid_testgen_modes[] =3D {
> > @@ -779,9 +792,11 @@ static int csid_set_stream(struct v4l2_subdev *sd,=
 int enable)
> >       }
> >
> >       if (csid->phy.need_vc_update) {
> > -             /* Set to -1 as we want to do atomic_inc_return to read *=
/
> > -             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> > +             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> > +                     /* Set to -1 as we want to do atomic_inc_return t=
o read */
> >                       atomic_set(&csid->sof_seq[i], -1);
> > +                     atomic64_set(&csid->sof_ts[i], 0);
> > +             }
> >
> >               csid->res->hw_ops->configure_stream(csid, enable);
> >               csid->phy.need_vc_update =3D false;
> > @@ -1370,14 +1385,107 @@ atomic_t *csid_get_sof_seq(struct media_pad *p=
ad)
> >       return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
> >  }
> >
> > +atomic64_t *csid_get_sof_ts(struct media_pad *pad)
> > +{
> > +     struct csid_device *csid;
> > +
> > +     if (!pad || pad->index < MSM_CSID_PAD_FIRST_SRC)
> > +             return NULL;
> > +
> > +     csid =3D v4l2_get_subdevdata(media_entity_to_v4l2_subdev(pad->ent=
ity));
> > +     if (!csid->res->frame_sync_en)
> > +             return NULL;
> > +
> > +     return &csid->sof_ts[pad->index - MSM_CSID_PAD_FIRST_SRC];
>
> In the multistream patches i have added helper pad to port which does thi=
s
> conversino maybe can be taken as part of this series since i belive
> will be taken before multistream implementation.

Ok I will look at this.

>
> > +}
> > +
> > +static u64 csid_timestamp_to_ns(u64 ticks)
> > +{
> > +     return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTA=
MP_NS_DIV);
> > +}
> > +
> > +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 t=
icks)
>
> Some comment of the function will be good to mention that if arch counter=
 is not
> available it will return just the monotonic timestamp.

Ack.

>
> > +{
> > +     struct system_time_snapshot snap;
> > +     u64 delta, delta_ns, now;
> > +
> > +     ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
> > +
> > +     if (!snap.valid) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, no c=
lock snapshot\n",
> > +                           csid->id);
> > +             return ktime_get_ns();
> > +     }
> > +
> > +     now =3D ktime_to_ns(snap.systime);
> > +
> > +     /*
> > +      * Translating requires reading the counter the CSID latched from=
.
> > +      * If timekeeping is driven by something else there is nothing to
> > +      * correlate against, so report the time this event was handled.
> > +      * Below CSID means clock-source ID.
> > +      */
> > +     if (snap.cs_id !=3D CSID_ARM_ARCH_COUNTER) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, inva=
lid clock source (%d)\n",
> > +                           csid->id, snap.cs_id);
> > +             return now;
> > +     }
> > +
> > +     /* How long ago, in counter ticks, the timestamp was latched */
> > +     delta =3D (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
> > +     delta_ns =3D csid_timestamp_to_ns(delta);
> > +
> > +     /* Fall back rather than reporting a nonsensical timestamp */
> > +     if (delta_ns > now) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: SOF timestamp predates CLOCK_MONOT=
ONIC, ignoring\n",
> > +                           csid->id);
> > +             return now;
> > +     }
> > +
> > +     if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
> > +             dev_warn_ratelimited(csid->camss->dev,
> > +                                  "CSID%u: Too slow! SOF timestamp is =
%llu us old\n",
> > +                                  csid->id, delta_ns / NSEC_PER_USEC);
> > +
> > +     return now - delta_ns;
> > +}
> > +
> > +static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
> > +{
> > +     const struct csid_hw_ops *hw_ops =3D csid->res->hw_ops;
> > +     u64 ticks;
> > +
> > +     if (!hw_ops->sof_ts)
> > +             return ktime_get_ns();
> > +
> > +     ticks =3D hw_ops->sof_ts(csid, id);
> > +
> > +     /*
> > +      * For double-buffered CSID registers, the CSID configuration is
> > +      * only latched on the first SOF, so no timestamp is captured for
> > +      * that first SOF.
> > +      */
> > +     if (!ticks && atomic_read(&csid->sof_seq[id]) =3D=3D -1)
> > +             return ktime_get_ns();
> > +
> > +     return csid_timestamp_to_monotonic(csid, ticks);
> > +}
> > +
> >  void csid_sof_event(struct csid_device *csid, unsigned int id)
> >  {
> > +     /* Read before the sequence number below, which arms the first SO=
F */
> > +     u64 ts =3D csid_hw_sof_ts(csid, id);
> >       struct v4l2_event event =3D {
> >               .type =3D V4L2_EVENT_FRAME_SYNC,
> >               .u.frame_sync.frame_sequence =3D
> >                       atomic_inc_return(&csid->sof_seq[id]),
> >       };
> >
> > +     atomic64_set(&csid->sof_ts[id], ts);
> > +
> >       if (atomic_read(&csid->frame_sync_users))
> >               v4l2_event_queue(csid->subdev.devnode, &event);
> >  }
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/m=
edia/platform/qcom/camss/camss-csid.h
> > index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..f7c0935ea25cee5ac87cca4=
70803a7391c12f9f0 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.h
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> > @@ -111,6 +111,15 @@ struct csid_hw_ops {
> >        */
> >       int (*reset)(struct csid_device *csid);
> >
> > +     /*
> > +      * sof_ts - Read the counter value the hardware latched at SOF
> > +      * @csid: CSID device
> > +      * @id: CSID src-stream ID
> > +      *
> > +      * Return the raw counter value of the most recent SOF
> > +      */
> > +     u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
> > +
> >       /*
> >        * src_pad_code - Pick an output/src format based on the input/si=
nk format
> >        * @csid: CSID device
> > @@ -179,6 +188,7 @@ struct csid_device {
> >       const struct csid_subdev_resources *res;
> >       atomic_t frame_sync_users;
> >       atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> > +     atomic64_t sof_ts[MSM_CSID_MAX_SRC_STREAMS];
>
> I think we should group those two in structure
>
> struct {
>         atomic_t seq;
>         atomic64_t ts;
> } sof_info[MSM_CSID_MAX_SRC_STREAMS]
>
> I believe it may grow in the future. I am not sure if _info is needed it =
can be just sof.

Ok, looks like a good idea.

Thanks,
Loic

>
> ~Gjorgji
>
