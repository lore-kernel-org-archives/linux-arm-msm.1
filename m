Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117480;
	b=p6Ur67Jo2ewHoOUkLwh+0peZvMKyeEwrO3O8stZvx+g7cXxHF3EfgKb+6BfhiQB2iYz7
	 aw7zscwbck56GP+IF5niLGwKL5VBwU6GmvIYY2tvSGwJFEA5KhsKXljc1suRTSAQKHJP9
	 6cVKy10UAUGU7EQS+NWjIx2FUA2VkJ0S8B+UDqC+TcllQC0PNywiJMUBhCBWz6O9+z4V+
	 kT28SqG/V9eM9j3PH7ac4h1Hcj5MlWi749Iqy+Cxvvd4SASbsIxAfy4Sl/7dH/lqFNAMl
	 Vf/4J8Kh+17S9Ufu+K7tz5hWkzUME8qQwGpnDo1+ODlIVeYJqHvMD6dQayzKlxWoxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
	b=AHLDFFcZNC27AV+80jR/fTUrWQF0jNbP1hmUnC51YamcRFw2qGMqA7hAQiMyTg9IsgLP
	 x9eSeaMLCOMTgHl0nNxKeH9DWCp7oy4ZDrvjg62v5VyLOcARBEWvdqIFfrqrj6r16IG0t
	 KdYt7ijdi9X7/2mvSGFjcANgDB1SXl/9WlP7oe/zKLFgNl6tnb7CHxVCd5hVExmJwDJ0p
	 VAZBvzSs89HHSXoyoerGSNDM31JadO+XeEcxuKCk90yre89ed/Qs5rRbGJ2tvyX2NYG/I
	 EyYf/xTn6qBYcs31xGdqIc/fTYAetfC74V4f+RlwvfrRI2NvwZ5Ho3jABYmog1VznZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ar3n5Pm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtnxFTdi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADE6606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADE6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ar3n5Pm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtnxFTdi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCLbY733229094
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=; b=ar3n5Pm3E8FxTmqr
	OsrguKneedwq58WjSE0mKENurOWiU6zU3Jal7obomW0jvLpVH44YI6AB+Q5gT6EP
	rYJXEakgYgaEi+CgdjbN1Gy+1cPMG/V9XW5cABwJALT3VVIAa/yPG7gjy9CPEY0F
	5QYHhQkFKVoQSm7HvNcQhxGrtHQ0NjusQ6q1fZgX74DL1fyNj+wn6KFxhS0P4uQf
	9L79SqOTeJay22IixSKveZcuwpk8ZzhR+JPIFIqqf+2LtMTEH/KzmbTQeNmcAG7+
	qUFM5vBHI6FIiNHCd2Pe98CKSLKsat1nNZF5ZaCKHCQYqQc6g9HTG7qtMkemaXPu
	lA5WrQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqsm2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso26661131cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117478; x=1797722278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
        b=WtnxFTdivE/NiQmhiznDXKycFUaJzOE3fETqukLAhufvPsGN/eAlxOPKqn189Uyb60
         9qpSTsnPrrbyVXU51giVXIapsVFHkX6LJaOyzl5TeFAi4yb/jLP1Gmrwu94oluGpePen
         xVaDZT9QyPbYJQ4EZF+pR4FdaewxgeegEDhQTAyEIEqILkMqRAsq0hJwYQxPLSSUgIEH
         5YQNf7ohqnLgIep77XRYEiZIZXuWN3TXe6xg+WnTz4gux7FrFne3wthFYzYeG5uqFcPp
         ZpZao8lYqyQ9hH3M4nBYMtrWlBNMhKM9AZjTl2LzrBN3sMQJAI8T5/LkUs8nhLNCahKp
         NONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117478; x=1797722278;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
        b=AIB3cRcWdWEytYNblRWR3GezOHrwn5Ety423FY8ZYWTAOd+ISrdds/jKIBGuDj7xJ3
         9Fdk7PMlImpHDBh9sps1JdezlPCPS+bj7GqNMapTva8SatsTQqwlA7SumDHsH9v7dN4Q
         K7sBiemkfI5GmTcKT2eoW1eJ45OPQT/KfdFNT8pWUw9Gry6Y3ujhy/srG7c+pEVPXyGC
         l1DRUBYka8ro07U6eL342rE7tMTemYp9nbLqHOhTBGMKc3lGwwvelbyGpm485FBFPpqG
         w/Wexf4l+cKhz6lC7aHV2KfhJZxyty6ky2/xlwgtPiKiKQ+6Iv2wZAeTlmNsR/OvEwRr
         OqHQ==
X-Forwarded-Encrypted: i=1; AL+hErF23d2S2MLymROfDbLv4NnvzppaxLAZgzWfEaQJaKW+cWTAKjoXv12235GYL/upgMPVP1gMAQJPo9WmWJMK@vger.kernel.org
X-Gm-Message-State: APuU4Z9sMhypWeHXOXLP49Lk87/bfglErKrqwqnz/ZFYwlHKl7a+j4tn
	YvIzoz3iy9M0eTl1AkNa9zu5W5Bs2ywj2y5caJjmZraocLnFA6T+mfyijxcQRAXrqLpK2bN1Lut
	FHjEpyQ0QIcVBIzUMcTAeiZiYm+N6r1YwJS6VEJeC/5GBcnVS/5H/lM8GCWCf3vPLGSmP
X-Gm-Gg: AZFdTZen02L60YvPdGkQ/ILXGNXaYa6Pnp0fr+Y7QBScW2qgdDmyX3zGogXvQUI0yJt
	zHvhfTN/Oel76Fjb9V/Br4sBD9bhT+ozceHpzhV3z9L/Zeso5OFE07oHvCdsmz4YiTukfklkesL
	Si/hFHHA0riR3SdTxcvDdg+vlQ7ZYR0QjtVWmBP+bF2Ufa5norwYFBsHvJJk9tFmuKeli+09iZQ
	NWBCJYqjq9APivaD0f+kohPSIWzI925S0XQyP9phPBjKSRf1Bf7rwrjecersjgD2W76UrZFjPys
	afBX7nb+QSK1SpqVKYRQZZeJIrKaB34yNfI3SJ5rGEA+1yReOX70I2gsJAXZ9lW1VNQaHuLd6dm
	ZuGjtRo2jNXO4r8mWnLb0RFlsOMDychi8U+JD9QljRByyqVkAOsLZ8CKssUt5QhMY+2Y62C1kiZ
	eMwNbHtbJcCQZXfO/D9sRK+J7cmVy/kA7WE8Jdn7i3H3o8xILe1uem9/ArhRKsRQ==
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id d75a77b69052e-55eab59835dmr38532421cf.36.1797117477499;
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id d75a77b69052e-55eab59835dmr38532071cf.36.1797117477000;
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Jesse Casco <jesse.casco@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
Date: Sun, 13 Dec 2026 01:17:33 +0200
Message-ID: <179711279307.3092400.517920434993027117.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127210857.65336-1-jesse.casco@gmail.com>
References: <20261127210857.65336-1-jesse.casco@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: sWTRz0Nv8E2x98TiJhqwcXapxfCoTf68
X-Proofpoint-ORIG-GUID: sWTRz0Nv8E2x98TiJhqwcXapxfCoTf68
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dd626 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=e5mUnYsNAAAA:8
 a=CdNp1lbvjaq8dpN0bTsA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5aVLWyJO4pW4
 PkSadcOWNRYMfiYdMxwIUpCnEvimZpnlhYTdj+WKrMULfAcTjZDDeQ+85HIdr1pBxEY2y2t9YRb
 GrgbNTNo1LqSudz56NhvmCwt3NCqNo4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3HhRNIgQBxxd
 odGRrwllwy+uCj/ARBtVewWF8fi8IyB/8/UaIz8k/ibUNXpIYjdktvIkCwmW5rPkeIxME6HcktB
 lK+4a+olGYyBnKFA6o/LW6FxEjZFpRMCXJp1V03OIoDp4cnAFMCk1Y4ZRxV0WjMcKMz1IQD2kdn
 MjYHaV6GAK1ARc75Labym9Ijg0qHS8wpOhc8GWUiwhy2rsUZTiWaaeWvBZf2w6mEj02YgFOcR4Z
 Mw/S8wIuJuTLWfjKCj0PMBh2C74WrWlAZZ5vOwq3lq7fmOw9ke0G1xo9BOcFY4XbJNUyG9cOhPO
 k/o6koxPVcchbmspD3HlcAgPT6QWIG1yM+QJw0Ji9GUYUmNSrwNywM4faiA+1Qo5tbqu19E4oVY
 6BKD2OoQHq0t6wNgoRmF4Covl88c+hyZeKtWjKeCsiYNfsKpHKrJ7wOmcHvKOrlzxuW10esPuM4
 AaXHQB8h5btJDJS5jWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 27 Nov 2026 16:08:57 -0500, Jesse Casco wrote:
> The Glymur DPU catalog defines eight DSPP blocks (DSPP_0..DSPP_7), but
> only LM_0..LM_3 set .dspp. When a CRTC requests a DSPP per mixer (e.g.
> for a CTM or gamma LUT), any third display assigned to LM_4..LM_7 fails
> resource reservation:
> 
>   LM_4, invalid DSPP_-1
>   failed to reserve hw resources: -119
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8c2f7b2381c

Best regards,
-- 
With best wishes
Dmitry


