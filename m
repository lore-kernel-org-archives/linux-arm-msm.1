Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027170;
	b=Z1s1Pfe0YnHVfPyw/f3awjc3rUuEO0ifgb5+EqcN2KPWlhEHZ3jpg4msl2CF5Z5xZXb7
	 e2L4AT2YpZOl94nU4FqVErjU5yvHafPVNOz2KVE8PljlBCxvT8fR34QOwBfBUsH/yMohY
	 2h0MO9cgoY28DGZ0yFuRFXFDoqEcRA+SV/JPgLvwogpS0OlyJwhK4Tk5QH94WMrpwbYYJ
	 QMKIraTBlQ67YTWwbkYyhvrKqbZsKd1K89nymzsULS4+MR7NTRvUIltecp/ajh6jlJsj6
	 8GPBjnevLLW//NEhFMFG9aVTu7gUpdUaQiKRpSaYvwaTGQgpDNt05zA8AJkYoibAPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
	b=yhODJ298fX1bxl18v4QZhCdcuaag6uC8OJYT1VjZ92mv/dca/PVqTp/2CO/52IBAJ0Nd
	 HreZ8aY6cvf9MeomW6bR6Hmr6lW1J+q93nxRobtOsxRCMIkcGJWEHN0gunaLE6OtfdiOj
	 BE8MGJ21utk9jLyUUI1NrWSofjwlD2afF9nVdHygHh7EDc7st2wPC8cBPYOo5EBtW3eM+
	 KaNj5df+8Md2KFjguU2hcevdwSR5AHlLSBaRDlq4BKNK7GQuYNPSYg7QETmGVE8AaOzz+
	 3eS+Z5aYGRUISFsEE8GMYwY9B1zsJjDBsZ6SIjptPayC86Enw22PENSG3t+lX3qXNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YyWI/Y2m";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzXaTV9v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC42E606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC42E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyWI/Y2m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzXaTV9v
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBKuhbT1764990
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=; b=YyWI/Y2m1DUdUcEi
	t1IbumSepi2tRu0sij9aZSdLaByOUMhpciBJpkknCyTXAzB0Yg/9mEz2F6ABR0v3
	mBzbq/AVaI55b9UTXxIcY4imJLd0B7JL1omXDyN6ptjs9vUg6gz4R6tpWIuKml28
	wWUDHX1lCGNi3UdUDWULEmWO5Bx9NzBKg3ncDrIYeK/pS9SPRP1zxLceEso+XSuE
	HjxWXjGZNO1yOztzAht0pco5/lfDsxJPqAuPQEOOyeKcnCPe0zIaAAvi3BCQl/cA
	QDPIxMyOEpAM4/VtJC8TRNCIMWHmAGl6X0dtIMXeey+i9bmdISW6oarrk/xoZmb9
	bVlqog==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgrnfrahy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so26510711cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797027168; x=1797631968; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
        b=CzXaTV9vtKHJ+leVzTFLgJzyumQFYGhSaEB/+dl5kd5rfXQoDf6Q70gvE6IjTlLkj9
         Uart4lf7x4Akc4mxULxWlqRYpeM0zQfgevwR8O5GBzydlshBp2SrmgooM8uNfd21xQ+/
         /mOXOiefoLBVkGSb8hNbGmHAuYUfQ3ImL0vKv3Bus5wACXlDMZhMsl5bV2u5SkrtrhWX
         0D4ViM1GY8dRFncGTOCKnDuJFkYVHc6rGIvrdRMG2nC4jM/dtkV5P9tYRuC01ugv/PmA
         v8WyZfTpRfytXGLhWza8PvB4+P+1FK8njrLKkF8xASpl8Nkd3lsKVCLQKvhBAjfXHn7Z
         xc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027168; x=1797631968;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
        b=u483ntnWfaYzYIDLKI/U3YggPT2uzTT2K4NyWJrlSkQbZv3fwBZCfxhHUE9o/dXrXn
         b6aDYJ35beV6W6ednzd/DSYpsbUCWk3UgqT6+4F0l0FiJr865MnbUJ0YhaMnzeHlIL1Z
         YjB4VlXPtTk7sjbrdfO3ReK/fkNpXtZxqYQdkom273cgn3/2Y6+v7HEsu9oCyzxz9D31
         8KZekrukGXfW+IiEB5LWFpi70Dal9+B3amKChw4B7nxBrT4jO+hT05CyWUEfFwu8lkiR
         JF3znmjixGEvWeVN7eaoe8gMJ0tYEc3qJuOB++0bZJ/AopZAo7rXb5HiHnjXv87931Tn
         /YRg==
X-Forwarded-Encrypted: i=1; AL+hErGjEKpYZtsjIKO4wOvlRYmUODktXI4XqXZV8YIYiqi2bcUYFFRGGUMfJ9lq1QSP23ReEshM39npTwr7tlN6@vger.kernel.org
X-Gm-Message-State: APuU4Z9jDDw53xhIWljfoUoXrkhwdSiBZ1z+cFpBwaFnlLKiog+HNYli
	qXevGn36+DXEXmiZUXL0FoM5oOxtsKvr6DOoY/vzNG+u2zwoOZHGFY/6WvDRbQVY3C1KrFMfmDf
	ixtp+0SKuT3pu4zTEkxKAoIuuEB2UhRS+cVbDE0JUP/uuD02QAwn9/9w1UMmEZWv7x/5s
X-Gm-Gg: AZFdTZeFqUnFnBMTCrUMRJl19Lh4Z8he6EpszABig3tHN+eOhENtzW0yWZnf4ZHRjVj
	elTfwgbU7lzj+8akJZtMUzYboPtv9faU3bDoCrpqdtt+0Gao6Z5ofzicOU/mAQ9LNcCj9cldhG2
	fAT9Cv6VxIH/wTn8dH5K/9HUAmzXx0ITSHoXeDZq7nQlwp9YsTBZRoSzMtVPGNi6DcpBXkKLtT5
	WQJ65HnwTgh6ZNkqaUZmzOzXVjaQf7JCf0bY1dMpL396p09Ltkw9W3u/pOOeVmJpOm8I0rewTad
	Cyp4n6dX9SCH316zK26651kPI7WpUki1xHzxNG+PWCQ92fGeVhK7aEYpjBWJlD4TpDOrOtHpV85
	BJgQhCxvur9qcmilxTc6dgbyZPAZGS22fLaDuafHnm+kFoJP7MkzQDRbMx93GETezIDie1w/9AY
	oVJ561B8Beio2xK3HKZgljpqKeqzc6CjF6yCq+dWy1epx/W1oouB3QTmvdmQtFnFzcbugtcPw3e
	IOduEM=
X-Received: by 2002:a05:622a:589:b0:530:de54:ff67 with SMTP id d75a77b69052e-55e990de20cmr70587811cf.50.1797027168089;
        Fri, 11 Dec 2026 14:12:48 -0800 (PST)
X-Received: by 2002:a05:622a:589:b0:530:de54:ff67 with SMTP id d75a77b69052e-55e990de20cmr70587591cf.50.1797027167701;
        Fri, 11 Dec 2026 14:12:47 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ad69fesm53184755e9.2.2026.12.11.14.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:12:46 -0800 (PST)
Date: Fri, 11 Dec 2026 23:12:45 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] ASoC: codecs: lpass-va-macro: manage clocks in
 runtime PM
Message-ID: <axx1XWtgAsYoC38Q@tern>
References: <20260928-xo-sd-runtimepm-v1-final-v1-0-e3ebade3aeb7@oss.qualcomm.com>
 <20260928-xo-sd-runtimepm-v1-final-v1-3-e3ebade3aeb7@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20260928-xo-sd-runtimepm-v1-final-v1-3-e3ebade3aeb7@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX2+D0eYxUHuEE
 Z3l3CboRtvd5wwNZwMtohdaKkTGhmKVYJFwlfNkMF+CIMadRjkqj/bFr0g3fG/6eTKsELqC3wd2
 svfPDfJH92j+WJ2UxE0JbPyZOd0tp2c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX5uxEbgdKP5wT
 zXY4MVAy+/hpfknsgH69Tefpu6mr++HFxPdYFMzTP6hMDslLJjRBShrpfbAeEUAVSw8Y57LND3z
 NkTiLYk9Nn/vHW3GQNLx7jdgf8IO9Fqs1pA6G3xP62nLOVpjMqSXRS7Ty8x0pFIJoJrtJXpvoTD
 oOyvSYNcid4jPVc4uTZAQsb/KeQQLIxaNsfKFtRI7T7oBWkhvFyi5xj8LT5uzgOLCOnP6cQ2+hY
 A/UffdqGRa5FhfE8ztYEOOZSWxwT4iQjiyVFnrSFuypEFF4HwRSazP/CVRMZWTka/+FWb4wVpxK
 +0F+oGyLRPiS3L1KUjgRxIVdOfA1dt+hJQWxI8KRYKKdFZC9MHyLsnp+xrIH5P5hC45e4+4pnEV
 2lu9q2ILAz7+eAh7RMtDQT4ofhJHD8oOuUkTEwoxEIOsnQFuLhEnfUtrXi/wpY1H/HVqllpaOal
 Y51GfEwQQ+8dMAznNXg==
X-Proofpoint-GUID: eOgfqI5543UrHQDyoFNiRkwD7vsP9TEc
X-Proofpoint-ORIG-GUID: eOgfqI5543UrHQDyoFNiRkwD7vsP9TEc
X-Authority-Analysis: v=2.4 cv=ZeiIpcVA c=1 sm=1 tr=0 ts=6b1c7561 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=mGo0GQXuc9ojm4a-PlEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 phishscore=0 suspectscore=0 malwarescore=0 bulkscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110088

Hi Ajay,

On Mon, Sep 28, 2026 at 04:02:21PM +0530, Ajay Kumar Nandam wrote:
> Replace PM clock framework usage with explicit clock prepare/enable and
> disable/unprepare operations from runtime PM callbacks. This keeps the VA
> macro clock prepare state tied to the runtime PM active state, so idle
> suspend can release parent clock votes.

On the Glymur CRD, this patch also fixes a full SoC reset: on v7.4-rc4
and v7.4-rc6, ADSP crash recovery with the LPASS audio stack loaded
resets the board (PSHOLD) while audio is being torn down, even with no
fastrpc client attached. Blocking the LPASS audio modules avoids it.

I bisected the qcom-next audio branch, where this series is carried, to
this patch as the first good commit. Then on mainline, each boot doing
ADSP crash recoveries (remoteproc debugfs "crash"):

  fastrpc daemons stopped, 3 recoveries per boot:
    v7.4-rc4:                0/3 boots without a reset
    v7.4-rc4 + this patch:   3/3

  fastrpc daemons running, 10 recoveries per boot:
    v7.4-rc6:                0/3
    v7.4-rc6 + this patch:   3/5 (the remaining resets are a fastrpc
                             issue, fixed separately)

It applies cleanly to v7.4-rc4 on its own, without the rest of the
series.

As it's queued in Mark's for-7.5 branch (7b982a5e39b1), v7.4 will
ship with the reset. Would you consider asking for it to be handled
as a fix, or requesting a backport to 7.4.y once it reaches mainline?
You'd know better than me whether it's safe without the rest of the
series; in my testing it was.

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD

Thanks,
- Loïc
