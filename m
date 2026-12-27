Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406740;
	b=OlcBUFpCVjcRzyh+HFOlTdKsZwI6/LLoZpAkWxjOheum7ycO/4NIikaPfmRg8RZz4qan
	 IoXNsAln4A/VwZdiz3aKeyRdW/4VqSLEVONWonf7PUFktsmQ/C5XhyTKPFAvjSv6fk1Ju
	 BBWZ6DwPIcViqFbHXjhikdUjM6DNJlRrP2vwrzIH9k0HWd7kD/FXSAcvV9L8qpJsjhMGo
	 pd2XqWJXNCyj098fq7MLIJinZjr0iSwuPQcHA1fOOvGc+IJwxcT2TmY1kQwbz8CjeVpHT
	 +aRJEHPYGFVZKH0Mh+vdErXhBjMr3R8rz5NQfbAXI91d185pSn+v9KEpJzcPiH/4AKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=;
	b=393lcGK1V8CtGSYfBkjOR6olRlE+dwDvzPRrTx7n0oQo52vKmRPTiE3i6EhuklRaMzm8
	 82GpFlVkukNiJCW1QhFHy3h3ZdrSg5svWTBsUYGbQhUlxiumAlSVeOtyUnVcHfgRGNP6+
	 QFiVYjFfAU52GR4gEQAvT0a5+rxvd8NdAp3fi8eLREykNVitqzPS7c6dThduG1OWhD6Qq
	 JYoFEIYcHF9y669yaLyKk0pwSeZjX3NdYq1j2P1z5oi3FA396HzyP9LWLnWDEcBjYen9m
	 ftcpQbefkKo/mYQg39hbgCYLQAPhb7wD1KuUdbUZ6PK1e5YAnwAHLM7zDkhkeFLEWhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4zHEXy0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSLxGU1A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340A6606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4zHEXy0;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSLxGU1A
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1FHm022523
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:25:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=; b=K4
	zHEXy0YrZ+RQ+yLzfi5r3e05p/Y2fwcorhj7GiHLDE/TCR/X1Mp7Z2dvur1JUTrs
	YCIR37/IuEYN6LK+xkrhPlQkWR5BXL9Rwe/mxgvmM2SdxfDFCmDtTy7yeAXlCsVN
	bBZKZXOhO6MhWy9C7vvOMnkDz6Y1kyLS5CobFg+tiDNS7l5ieQidmtnAOB1Nruei
	FWCu+lyjewFst13+fulejRrdAJhrEMP0L6OLk163CSbnGli4+PifJYwUN6ZyId6e
	1RLJH0A78K/7B1wmeWnGnKbiANUgCRiXKCxT32FYk9hondENo8gLwcEiG16iskc3
	+a5lM+MK7e+sTRzvoXiw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9u20j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:25:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9534bc86563so542094185a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 13:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798406738; x=1799011538; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=;
        b=XSLxGU1ApHz0TG5dL8s98jUg8GUHHmuZtiZvqUGxm6OS35Oae+tzZ0j9TBAh8k+Xd7
         mK0VFduqPaU8/TssoZhaFLa95qaftdSc2/1R466kud/D5RpIf4wZFhfFvWoIWWBYIrWo
         tojGGd0JNhPgLnqWOHS5qbeIdKxW1NiOH7xzOvtSFbmPL3AjdQ7Y4vfVCegcfzF6hUvj
         6osTHvGwEBhWxu+5csYPUsDtbS4cUhhlQxUlYwDOO0vJbP6NcfUy+r5AhxyFEqSX3XHF
         7ng3BO8FaNd/+KJGTN9suHbZ6icbAa6hRjCyNWfQtZTBfw9Hk2NvFaV0BOQuLvUNMgtd
         Y4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406738; x=1799011538;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=;
        b=sWLueccd9vGzdLGX/OQxw1DhdzVgCURxkpniXDa+ZiiyzXM3hvwE883fnneLgD45xG
         sGJyANKhDIZy7GTFmOcJA7F7WPapgae8HAuL69iNB5ggeYMxe2TMBMJxiMmxwC9ryJnH
         W4gs1RSrCvyc6AlRFShsgy4eLaSqlhCT6df4cJ8ergASPNrFLWCilFxm2StrKT6QXTR3
         Wx6OAcGHyS42nlSewN2r9jZMOKQKF/Rr1FfvPoL82mm4H8z5vCU2swPiiBbyKp7ESSJ4
         XjEWQa9eK1K0xuakKCXC7TwRPvWPH2L2kirUAyQXPVCy45e0Z6ZFOAvsNn5wcpK9BsaK
         C6Jw==
X-Gm-Message-State: AB4q+uGw0WwIj+AKxosZAsUUEacaPi2d4Kkwx2lLf9aMGCRjdZK9RdcX
	HEOL1jnbMgfVF/d3X6j/RSrsebL1vCxUDgTC6+tc5y+mR14C/r//ShycxKuxvocEOzdKauDf4w+
	Rqbg1V2bUBO98GTfQ0Ds9NMTOw3JlXs24fAmFtr8Fqx37y6RDJ8OS2iYl81YFR3GtIO9k
X-Gm-Gg: AZFdTZfYX9LD7gDsd5jc1enwQ4rU38rTPsVGT2GBto9F8XCBjDd1mIv9jahAbTzztB5
	NiVOPo9sFWS5SeNb1zhgo33QzbEQjULbmqkgUyeFoZw1QB28pYdFUPb84iCOwP/MrVxYR7KgdoN
	5MdLm6JEB4i5sJeviD4NB12vEwTWDHRPnJnoKMvlsRWOZWJVRV/OnY1FPnU+ruWXiXEjpYN34v1
	64PchgUZZydnWDCD2pGcxgAVoRfA3AYseCrjKEbRC3lV5gGUCm08LiO7o8ituNbPUBOAepSjQxo
	vwODNc/H1MpgTlfY5ptWudQ+wP43WYJVn0H7xmZIsr4U7y2CcZa+ovAQ7sxppnDFhy7bwJC5iAA
	4vck/kyfh7e0RE6I4DGt2EMafTd5+5T3Tv46yCU31pBhObIx/dXs9NTuG077IMrqgZKGlqXu/UI
	yNip6Wvva19u3R+SsaSsaerPs6f3U+1lDQAMnR2wlgO1DL3SQJNR3u6HSP0g53qxA0rSwoYtJZ
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3142801685a.4.1798406738123;
        Sun, 27 Dec 2026 13:25:38 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3142799585a.4.1798406737702;
        Sun, 27 Dec 2026 13:25:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d414f262sm1986521e87.62.2026.12.27.13.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:25:35 -0800 (PST)
Date: Sun, 27 Dec 2026 23:25:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: ath11k@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Subject: ath11k-firmware: WCN6855: hw2.1: Add BDF for SM8450-HDK
Message-ID: <uhinnszru3e3xaylxrq6i6gcj5gdo2hlzi27yty62iiu5xoz4l@67k66ioprzlz>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b318253 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=dx8UMRIerZ8-ayNZ_xwA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: BQ33hZWkAGOzTah6iExRWCXvmimUn_9G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NSBTYWx0ZWRfX9fHhlnF+wqqa
 TFUj110d9yprZXK75r3wSXXqD/FDSjthFsFFPWdO7ZShF98ztH1QovUJCkTa97F0MYaDq9My98S
 +IHu44sJE0tR6fkvGGn50hK1/c57bO8EUBmKVUKSMoctrHz7l6tlyoBHKHLHbPolJKCe/fZ767R
 moD0RfYqQSQ/Twz2bFCyHhU6DEy4CBiGNMzQeMuW/Z2p2/tiOwxvd9l+xf6D1iKA7XyLwNtTPx9
 W/lqNaNeJTy+Ox/ZBpvpD3KauH/ZxCIJ/q5BQMwPGn74UuI375G/IMhnvilN0WxYrrUSGwpSY2+
 h4rWsgEZpgr+8RgY4mcbD4gBQcvlhD/eYI9LfeLqgz7GGFTcDraYQpfV9Izh8m+eAUWoszicbHc
 CttZBgPzQAnNfl+9CeQVmvy4L90OuzU5mxuxgKX6+cxTAD8iOLd/nuTF1LRlwzPjQ1cYw7b1Yj8
 yeNyww3wpZyQuQ9eACg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NSBTYWx0ZWRfX7/b45qjI3SiZ
 oXlO5Oiw5UlIQ0cSIo2G+inBelKNnYv/T5MtDNTVllDoIwtYU8/VkDFbLjo7HM1yMKDrUy8q3O6
 wEgRRQ836NZ8EMx80QzV2J3Fcpcwe/c=
X-Proofpoint-GUID: BQ33hZWkAGOzTah6iExRWCXvmimUn_9G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270085

Hi,

This is the board file to be used with the Qualcomm / Lantronix SM8450
Hardware Development Kit. The DT enabling WiFi on this board was merged
in 6.13 and it didn't specify the calibration variant. In order to
reduce a risk of possible clash, I've sent a patch adding board-specific
calibration variant. Note this BDF works only with the nfa765 firmware
(WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1). Trying to load
it with the standard firmware crashes it
(WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41).
The patch to use nfa765 firmware for SM8450 HDK has been submitted
separately.

* description for what hardware this is

 - development kit for Qualcomm SM8450 platforms.

* origin of the board file

 - extracted from the firmware partition on the device

* ids to be used with the board file

  - WCN6855 hw 2.1
    * bus=pci,vendor=17cb,device=1103,subsystem-vendor=17cb,subsystem-device=0108,qmi-chip-id=2,qmi-board-id=167,variant=QC_SM8450_HDK
    * bus=pci,vendor=17cb,device=1103,subsystem-vendor=17cb,subsystem-device=0108,qmi-chip-id=2,qmi-board-id=167
      md5sum ca53e0ee13ac9c46987a0ce970735646
      sha256sum 0b1dcf97c65c23d983bf3c126f69f634550e5d8371c546cc1219722c9f8359f5

-- 
With best wishes
Dmitry
