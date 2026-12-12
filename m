Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117488;
	b=2ZmZpwPAUn34sgb1/ypACFlTV6v0wuo2nYZ97ha0Wp9hEUlB2UCiYIp/991+X8rkHzqA
	 LlL/v4s4TK2c14Xi/qeaB6DWxfJq/0rmhyQ0pbnBNEvzzIjuIqtr4ozkLY0d17uV5LKT7
	 gBi0+NtUbgyApCf9C0wCXCPn+xFnRbib2DGA5YQyp6knhOoPauJj2AgFSCSjapuYZNqxK
	 6SR8Zu8Wzg231+0KRBDHZlqSXOI3GH5eFPG6b9KahmuU+hkOsDv8LYbOrNETdNADuZ6by
	 FVmddfT8v76E7vJtPT8c/zled/icO3Pza6oKjHhNg9sJsqVUktVGIDDM6axepNn8Rbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
	b=mLSlMdnnGqfpWvt4eZLPr4dA4oFp2RoJrGotH8jMSz92mQ3UeHj0MzDRJCSqOErx48fU
	 ZlQ8TXd+TGfgQp/wiYiOD7RWTz4nF9vcWL1GbUSS0wDv4qJ07dH/PMPGWlK3UoxExdb7w
	 3NGWYa/mSvEGCTtnHVi65BHu1PFQ5wvLBWtx6quKMMHc+BxnrUNnleOerI+vydb/Cg0KT
	 I5Aj6nVADhhV3y3GiHoadiTGeAh1wIlWrWaK2EFMnp0jLhiYVfQeywnhkXJDB8NfxupQF
	 i49qg/NkNGeYCfMmZG9LJxtLiBJXcculJ9sFodEQtNxFP7o4v7rmXXJfOQ2u+vVm/4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJWo21Ih;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SitSloq/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768E8606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768E8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJWo21Ih;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SitSloq/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaiGU071454
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=; b=NJWo21IhM5xp6dpD
	WY9JOMl252VfadWZviT/q3pW7rYYj2+PZsyk5FKDbYqvgEPCxJMxshU7RIbgCv4n
	VRNgOCCYypNqMyggWa+/OWKo6bitb7MkfkygKPNlbtzck5nJveDHDPIabWi+YZJA
	4CduF9w/jbC6LRWFaj7+MpxL6IB3VsdYk+mOq59XrRM0C7cUTj5YCk/3XO8Gzuj1
	kdUqypO/8p3w3MEpOW7WH2IKMpVZCKnhMWuiW5ZzVcqBy8tHX6DTcSvrxWj3DDFH
	AeIw3Mz5fIPLvltI5DMnM6L8DJ/4z6W4lu9LX58opUOqjR8yq/7NxghGzJw9qKst
	y2bZqg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso60787441cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117486; x=1797722286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
        b=SitSloq/5hs7UfLSjTBBtnGHXLozSKKOFfYr1SjWAzmNPce6qf8k8KoD31Jgwv+cqJ
         b1D5A449dn1vN0b4OZ35YFWe7ohIWkAynNbJRWTCkRXxkL0HJBidLHgcMhCPnXbQqumD
         NbUd2R98N2Cn80/bbLDPYmEffguK+YYH52LU0Q/vJBTF3QuwfdU3MhIpPgT6NK+PPOei
         96o+yW35/ZQLnY5hfQ7k+SZl6UTV5k+Hn84rbSRbDAFetUJPpcHi9XZhZDQg1BqvH8s0
         zlkJR+IsXwqZMwya6iu5Hf8AtzlUOuDBfQjeyq3hdHaZgSvA5RJ2eYlUoSFbt/LsX8Xx
         QYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117486; x=1797722286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
        b=vI8nxB28gfYQ1T4vlX4fKLwGKvJbegmpXZSx59iAjs4MjhSk6ZeTlJYisLstTJSJZf
         M7s/79YfIXrl/oYTaqblZSKYvkVoW6t9TxlfzeULy8VVuO6x4WP7MIQR/IOJYy/Y5i67
         NAljPWfDNpcOFiSCgRJdu/wYRB3XobAkt96VeuX9x5NLRLlaKrDnJ1BN9KB8wsgwvz14
         W1pFM6VdGc4qXpp5njajp+k+ICnrtE5ABRgV1a9LTS4v8U8hdNbbt8bmvTZMi/xnOKx+
         P6H7mN3Ss5p5G84vPUQ2gzf2ZfgHvnr22yBRZ2oMLvLDpy45JmeKn0z9ObrbEdrWgq6Z
         3Ovw==
X-Gm-Message-State: APuU4Z/IIFbWE5N3FYiBem2hJbNoKtmAaZCb3+/PH9enLCyYgr7P5d9L
	IFeB2lhK9DWR87yz9tpQRbca4FPs0p7G49TXGcfTYl/VwTekNoH7tB6gGfBnlTHYC+Weok4rLqX
	V78Xg9Toe6Wp/Icq66gMpDkcdC9kJS2XTpAonazaT6R7o97CYWzNBj47k/rU1UsHoZLkm
X-Gm-Gg: AZFdTZdTIEnDkwnmO4xMoh80zb3DPHeGJwEDyOJswJ0q9FveXQZVmPKTWhAcdBrxQbW
	+Uc6Va8T4kD+ZzNEPPlGzqBXpohvzLf4aC10FQdalOX9fqnLeqLFzKlBE3FjYqD1uKVBKezy0oL
	/zOmXL1QyHKi8NF307f9UyiEhzjrOZcJDkf8R8umbMmSVFehuCBnPQ1cWW0q2riPrjIni1vACMA
	r9DewsN6nsHUyVT4ae1iLkwTfbHdNK6m2Tcyh/iJMy24XuUb7Pib5315L7cqM7QEAEZrIfVkTup
	lOcsCmpI6wV3rjJAlu98/cWWiP8JzkfyEgmn3OP4SSnAAR3Gx7XNeH4MzqIoJ8gmcaVbNkmZOyk
	PNw1oQsuG3w1CKR6yNyh4RWUUODSIb66EivtOTokCfRE9jLmC6r/6XfJuB9nCvtpKMLMVIkPe2b
	ZMW7jFLDuUq1iSDeUpcmwpr5gumSS8ZgHMTFINm5KNRKPsvFZ+Rfa3iHM7/1ojhg==
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id d75a77b69052e-55ea9d9fb5fmr44666281cf.56.1797117485959;
        Sat, 12 Dec 2026 15:18:05 -0800 (PST)
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id d75a77b69052e-55ea9d9fb5fmr44665961cf.56.1797117485590;
        Sat, 12 Dec 2026 15:18:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] drm/msm/dpu: fix pipe ordering for source-split planes
Date: Sun, 13 Dec 2026 01:17:36 +0200
Message-ID: <179711279338.3092400.6855722388820782859.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com>
References: <20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5prFEDpgha7r
 iXGZdvRZa8WVa2X9vQAiX/rTmOFKaiHU1zLHuwVmyC08j/md+JyAwBi3WwFND9+0e1sZLikyHXF
 NA54skLKxXSeOfkgnlqTlBoDSbBfQNw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwHFIV/+7Efyw
 qbShwPjtRJ1kdh+J0Zc9CEaDomETECGgbY2iBXJ0k4Q3AKNj0KCMcnfcesGTxf4dry3sAmYk4kg
 Xb3aQ3ElQGE1ry2IJ5Dem/VWmXrrZlu2rk+RdQ1tyVlxVVWdWjqwZVuIYHOQpj/ceHjNDwuFpk+
 gZH8WYAoU5b/VunGHRacK1CjWw6t6tYo8Q2u4ChyJh5EfHMVlF8iX67qji2Gg+LT+ezvCHBR+sq
 UVlTuYsnpVp3n1QmrbPZpw1PwCxSgerD01lZPLNALQpMiNVWIGVv4W9zJS+vyo1InnXXbGzHOp5
 E5ZquJcmpPZoqtrqckWMJJLxyARqSi/wGDapLFdVNCxPrte9WSbeCe8hE6nxzrPP3l3qIrAhniv
 JozO2dEjfNMyw84vEIDbKmy8T+WrCuHaLLOh1Db/Uzv4biiugP7hiNLvNnZebt/eBrUxP1slgQP
 baELtwO2xV6UC0bi/ZQ==
X-Proofpoint-GUID: LP3mvdGjbQPGDgwdghOA7-KBUu2q6kLX
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd62e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=qhrKElLkX85EGPOKy8sA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: LP3mvdGjbQPGDgwdghOA7-KBUu2q6kLX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Sat, 10 Oct 2026 19:08:20 +0530, Mahadevan P wrote:
> Virtual planes can use two SSPPs when a plane exceeds the single-pipe
> width or clock limit and parallel multirect cannot be used. The pair
> can contain different SSPP types, depending on resource availability.
> 
> This series handles source split ordering for those pairs:
> 
> 1. Keep the higher priority SSPP on the left before DPU 5.0.
> 2. Add the SRC_SPLIT_ORDER operation for DPU 5.0 through 12.x.
> 3. Program the order from the destination X positions, clearing the bit
>    for the left source and sources without a sibling.
> 4. Add the operation for the DPU 13.x SSPP rectangle banks.
> 
> [...]

Applied to msm-next, thanks!

[1/4] drm/msm/dpu: keep SSPP priority order for split planes on DPU < 5.0
      https://gitlab.freedesktop.org/lumag/msm/-/commit/e79dd7ce5a14

Best regards,
-- 
With best wishes
Dmitry


