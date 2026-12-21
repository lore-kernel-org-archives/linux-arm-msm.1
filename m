Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844468;
	b=kSl96LeBIL5Jcnvv6Qqn4TGcstqPVq/62+OrL9vQVc8O2/G+HbEO5jhLwAj4rMG5ax01
	 VObcF2RMDqYK5BhgfiFMAd/nq3otEMVMTbfJP+oZGfyzyIFqrLEt4bJRepfVvNjE0IRcG
	 6IJheAQnu+IGQtcCmF4LCJwmSJyqPhTWOGJpC1+I7xe/WgxcB6CwPrdJZGexcu1ECo6Jj
	 h4AIVCOB60HBYD2cG5YkBRy2wfb1CL9+IUxAm3+osxO5PCNLsf3TXyHNMKGANWu0cf+Eq
	 AX0+ImkvvFRCU5ZaHtTSHGEHV6qVucKdkfq986Ew0JZbB5fUnRPSA1pkI0/O9E6UoEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
	b=tIROh4qhqjzdkNG61sNtPho6PC7qoN+C+qBHOWkQWDZ5N4crFErIT580eNTyjFzK+GZ3
	 2WYjoFnQazgfC4cvjgljTHe45Kxm4i4tRgfk39iaVC4VJVzBOvDs3YtTaMZxiUXpun4vB
	 cqgInxnuOE68nMaJUWPZ5DUk0My0vhuZKiuzIGjBthSbsJvgUJzyCEf13OHLJiN6mr9dy
	 Ym28SjjBw5o3dftbin/xnD+4Nx3vp7y3CJ/eqme+mbapq5s+AgqeV/xsl1Xq+2C3dG2MC
	 ZWiXSgp7yv5HuZL5WG4ubwwoTRqHrIdDWXKi9jICDtJT7WQrve5gc9gAoUw0KqtRB1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="h/2MTD1H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8UUxmyk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0EB606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0EB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h/2MTD1H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8UUxmyk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pZuI2961470
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=; b=h/2MTD1HmY+Q0dmY
	rdnSgEU0/1nIVP6WHVS8S54R4QaUFF5/aoYLYsIUAOWqrInQCREZ8jtssoRsdiNb
	UUHc/DX4HBrXzwZNqQKf0zEIyz9ib7VQJJ+BmP12L5HBizxuwSdorVd2QOmGsfEA
	1e9rjd5OHqDBAHTKBcAkevVYI0bD9+8NSoIglKWEE33Ny4mTxhTiCgK787aF5K4T
	SvnC+MjdHki8I7zTdPSj/qElWvG1xbSNpzQUVH+MwCLuLhL8FZKTgLgV7Jt7vrji
	G7EYFMFFDyNf7OdCNq5yOe+kfnJpcS/Of0b72qYfY9Po0kDjRH7PUAN9Dm+mn3XH
	9W2PfA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwm51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:27 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso2808300b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844466; x=1798449266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=B8UUxmykIJEYuZe2vZGHBtmTNu1ukofdYhRNTSWSP0q1XSICafU5uOYouo3kQHrZjZ
         djR1pk7Qqb4eksKeVDC9Oo2rOLJ3rgHG7uGJyZkEChL4dQNUTDdEhji5rGAEYkT0tS2O
         2IgJrX75ma0p1484U+mq6ip8ycMSGDeKyJDbA+L9JlILKRiH+y3ZnuavrbBvEW/C0122
         hPsBYLlTXqe1LI7v39nFgK/5pe+EzVDlilomhES9mKVQOrZBKoaDYuOyiE+opsTJWbzt
         lSHnpqKVQjiMkFgRe2oPB3lw0cH+qCTolRvSRM3ZTmsxmyw/bmySshYK8ehFXbP1ioUk
         FHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844466; x=1798449266;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=R5z9HLyh7iDsLnzdGrWJ3iFQVuBHV/a0Jn8EZqq+jZXXlpelSoB2vjXG5Mz/KT5G75
         KEPqoWeK4DegeQFcn8sTuUEJTI6wRgFXPEQBQYOYB/pF3G0bMkOORP5aU6eKROobBY+N
         vh8veKEEfzhyB21jW11FSuZV24zs1mmSBWT/MCQwSw0RRBs4tWkys6/7NII5u/Fz0A2z
         b8NFJuXnSnOwnrs49YvZ1VFggxpxYRuksEXfqqt45C330bFzzRnjx+IAwviNJU+6Lp7G
         p4lpgKDCLQwJefYctuAHFQvBk4FxxwvjjuBx2+eZ4R75BVKz3PmY4+VWCMezjSHA8PBt
         LklA==
X-Gm-Message-State: AB4q+uEswNw304n0V2lxp2QWhqEV+CrEiic8AMbLASZTdAjC+5WV1TvD
	3dR8pVXqfcgK+TSv7goitLWAbBzABjWcOQ8PlNNymfs59uBBysp3j4V8plmQMzqirIINQXHQlJZ
	NYUNNHuYT6fPrET7ZosJ0IewV4XBoIYYM9SZT87pnN0ECvpT3W8BpnBmlwIEjEoD76HNK
X-Gm-Gg: AZFdTZebzmGRazzKrTtaCUaON9/aooOhf49jcEuq5VeeRLNQ8jJDfhXGaiKTMrcJInH
	3IYQXGWucAUzP9PxBK7S8M6mp5Yn0+ZWtXMXUn85KuBrt95Tm2IEIXEiA/pO0Gdi0qcawsxrGoK
	mdxqV2vhDWYyN4yxgvyLXz1pIHq99UmcCu3Mm4o6Dybdd9xePQaB7CELDxPCq/G+/pj8NeGssUV
	SwD8W/b3OBotdGJbbi1kTxjG5f1mk/KCNCVwV+ACj4lv4fy2UA+IGMImAusDk77dpd5vb2k03He
	c2AKxWjCQcs1yWHtflQ6OCAxj1KkNhP7AaNtVIBPWpqeiRw5Ipc0lEPZ2F3qW3H4CTd9RgCIZ4C
	IpdHzcyjt0fWw89P2NgD3cEwEeTZQ3cgOFyrgcvRmZfejlLTpgFScSJDzRDWOm3gg/o8RhEDOW4
	d6HxUtZ8UgwwQff7QXsxXKzxzPkGXYPfskR4uU
X-Received: by 2002:a05:6a00:4107:b0:8e0:d480:816 with SMTP id d2e1a72fcca58-8f2460ecf93mr4014924b3a.37.1797844465865;
        Mon, 21 Dec 2026 01:14:25 -0800 (PST)
X-Received: by 2002:a05:6a00:4107:b0:8e0:d480:816 with SMTP id d2e1a72fcca58-8f2460ecf93mr4014901b3a.37.1797844465403;
        Mon, 21 Dec 2026 01:14:25 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:25 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 3/9] drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
Date: Mon, 21 Dec 2026 17:11:31 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-3-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-GUID: YzOL1ZaE4XwrsjLjzN5nSPgpU1AiA1FP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX2P4rqJhxTj3x
 HovGn76L+kcEHB253imWFlVmLYeDl4rlxip5cT/XOpdUG5piyrfyvtnLygc7f7F4ZWNcFs46Dlc
 tA9Jhgac/w/aZqedXnytoWdIwX7zQ74=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0BKZOvFWVGp9
 JhYaBFTkefu8oF3+LHnwOXOoBubiLPxuDVSxUVQSkKrBF/SIpYTC7pSubLq78mp81F+g5mW35vB
 Ui+BYPrFrfRhA6rtT8NMX9VYGQyVJ8U/r0rDW5Q6NJGZkqXTHVptr+ZNS2DKdapHke50BBu+Dff
 mWIqGPoyUkl+FgoHFBozunUz/uvtLhdthVgzCFw+o6IkDoeqaPPfm8eCzVH0EHj5kib7Bj3XK5n
 cty2TwtVjQeOfh4RZWR61cDzJlS0RMgVv76wzFFswTYSUqtVIID6Z1XmCZbp0BCkc3rL6LPYZkY
 75ca7J7hfG5SbM6jYCx8HeuZCQM9k11Y19LJETCnu0d4w9ZbWdX3oH/L1+dQkKvbpLH7g8AO1kw
 7lE4GH4eHG1gnqawzB1NFjFeDtRRQkbhL1Z1MkN1rhQNllxeI4iL5pZSn+x1jO1jieJ/Lv/6cVe
 6gtJpO/GLaT2Ir8UJBw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28edf3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: YzOL1ZaE4XwrsjLjzN5nSPgpU1AiA1FP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

a6xx_ucode_check_version() maps the SQE firmware BO with
msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
still vmapped, and freeing it warns:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Go through the common exit path instead.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..f04bb03ed7d6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1001,8 +1001,11 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 		return false;
 
 	/* A7xx is safe! */
-	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
-		return true;
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
+		ret = true;
+		goto out;
+	}
 
 	/*
 	 * Targets up to a640 (a618, a630 and a640) need to check for a

-- 
2.43.0
