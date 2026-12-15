Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374273;
	b=rwBVeUAECIxcXQjPrxzhaAdPhDl2/yBGhnbREZ6UIBr8VyLbreketm9TGI94UQyThdfK
	 GPRQWppAlAPkW3oyPIUMTCNnw3e+GmHEIY4c83UR+ddMcoOPnrgswitakmagvzLdgW/Yi
	 hoVd28t2+4I4JBd+EzjboZ1u5xe//huE+6wqChAjEMqAYSBO/jqqifMvGIi+xxwt8DhBC
	 MSr/UAeA5dti7E0yRnERQOXw8jWK3PmPA3y7SQm+4Q2EYisLF6Id3kkzG8J25+rPKJTmo
	 73AYGYTk+lJrz84uKFGVp4Qu4rL3q6IbhoJd8ukDT/qb1cVHITkkijs8GnQbT4QkKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
	b=XVtjk6NMR97I2FRzSKow5AY6dV9KopC2HEgs0YK6MO6676kZ3E7iixkKUxyp5uRYmYQw
	 TVnzp4C6Ve76YKp8JVrZVqckJwX/iACfBlfMLDFdT8hBrIgYnXK4qHNjJmebSId9g9s2d
	 yNrthpOOCou+A1uplQk3nT7675U+YOkDLHKLYG112bFDm8hyOcIi1vn9HZhNpx58vtD+l
	 NqF4zjAY+AQfIwOEycEPQNGv5PApHfD7X42kK9yZ4ldYe5B0TQFPzrsZFs2kabZblHwfy
	 9fUIJ0PRauEBloCYA/JyMrqMwpJToOtijuxLpUSRLMnfXsRg08/fQj/yyMhjk1nukbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWyC3cAU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihiRDlRq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984AD606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWyC3cAU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihiRDlRq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGtmG1009501
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEym
	xUA1N1Os=; b=nWyC3cAUqB7Fi4/7xYz/SL871jSckt8MOIgkN3WkOfZ4DtPV8CT
	EEpvEebo78TCOCcYv6eyawteXLGJ9uiFYvYZM5ZJ7kxnN/o/cfdXTZSyLpNJuhW3
	EuPe1/sYiwQ0GAWpILnAqQm/5vD+ZhAQBH1VwNAKHn4cLtuh6M2Jt3DRTJm3gUHz
	FF5LTt1eyFcAUhxsM2YqetUEpGsDo0irn/Jd5wJaNQnaeNaXEqIewpxG74alzi/E
	y79TSUAVbm34HMb1Ti6ru5+h4FaMfcGMsc3fZwTSWh0XXjNBnyFC/D3YavLc78GK
	con1YiVqFLiHKJMJmsR6UeJMmDT+O2GITgQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8spff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:51 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so9608385ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374270; x=1797979070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
        b=ihiRDlRqyZ1P5YmEcO8QVteMYhGEIwNsFF4iKghFUL+gtbI2i/idmvpXTrHG6Fix1D
         7kKQ2mBGv5XSGxcclFZwTHwtXZj+3PWcprEbxSJNNs1rs2NQ+fryLFH2mcssDtrOUb8e
         Ph17Iwm9Ffll3z0bSrmxyItdg31Nk1LG6B5BOaliYemPVgyHTsiwe6HndUvtysQlostV
         xPIPcMac+cb7pttWhD4NHoeTPNl4ssAGerZZKCEtHKDjMomT+QfOOX8WTtisxda58D7j
         u7IjR5UVEHdDMlDdpbv9sSMW5S7ZsjGf0d5os7Bgf8+py1k/QSvls4PUh+mgbtDJw3vW
         pihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374270; x=1797979070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
        b=xjZMNz35MD+4frTb0nFJ6zUGjNoIrKIn6K4QTLnjJP0eIv4VFUyU5H3NTLvqtpILJu
         jfToFrKg0UCQUadYQfWQcjmH/v0WaA54gHIDURUZfwslhjv4qsY4NFCD8PgUWzXwUZAe
         8bHJS2EKCG1LpmU2J8OjiqQ+GQlhRtdSb+BanWWxKkqZ16gpiKO6+TlediRKEe3wOySi
         220ntoBn36qkw5YF21SlERcXey3k4h2pCBmrAKKqpmVMmbl2O8NX3UCLkARJyX2kBLe7
         uZbUf99mlddd08Dkv/tZ5oQwXMeHPuTidtIucFpEQcMUvvcBNx8ZI3PonhJGkYtwiaCG
         ONUA==
X-Gm-Message-State: AB4q+uHGqVqXiRhSrJZmdvMW0KhsCeiw1boQuHzkkFHG4OJ/FSjp7MU8
	X4uLOrGJc5PvZvY/AD8i4AMWM6doGtyuKRslbCyN4XddBNzSLaRqQfivWuDYVWGsqTDPFvxUHNi
	loQF7iii85BNZH4Gk/u7jLdXKdD3W0RgY8inY50LRU0ygkiwkvzoq37jD3f4AXtxGfgga
X-Gm-Gg: AZFdTZfQN4ap49j7BaoFao5mPLYBKgY26qZi2LVOVyB0uQ+XUVoWKkl/KoOfq2Op/tA
	rS2veCrIuhAfOe8+e0pwQI8/QxNgivbbQ1cOkI+ysLZYPACdc3a1Ws11UwBP6N0sLwlEc0kfz2T
	bE035FIj2Z8g2DHs3UpXUM7iG8CsHn0FV6xERgAHXBWS2PBSz/rfRlawAe7P3D/qwH8lc7hz3TV
	kPYtt16hMtXB3xSNeZhHGf8+jIAf1UGeaFK8QdUD7WpsUb586FA98BIZh98sdODcZb4UUdjAaxZ
	L9VAvaLa3T/7zIZlFi0HbyhfxIZWC/rOscemYSZQbWc0vgQz9DCyMUKzgbdEW3Rk5UW5mUmfap7
	wlN3LgNt9mRub7V1QoYAvXIvWzIGBPg7pWz+4UbW2ealfgtTRp3k3evFsAkeup79ecfZdYFMAc5
	A7J6qn05bDQWV1o2s7YAh47zLLf52iO8b91ChiU3whp8mYsX76cW6JFx3ugd8K
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f51f2f85dbmr5615575ad.72.1797374270511;
        Tue, 15 Dec 2026 14:37:50 -0800 (PST)
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f51f2f85dbmr5615465ad.72.1797374269984;
        Tue, 15 Dec 2026 14:37:49 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e4b3asm28605295ad.8.2026.12.15.14.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:49 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Marijn Suijten <marijn.suijten@somainline.org>,
        Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
        Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Tue, 15 Dec 2026 14:37:31 -0800
Message-ID: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21c13f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=I43Fi3qS6dOzkz3fjb4A:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 17UjZvkU0k_ML1_H2TwGCx8q9jt609AR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX/4F+++IdZIzs
 Hi57ndZHdxHwFiXN5QT9hq+rXJvcRwNcbuo5yA0irvLQbK7ymxWoSGN/f+djRGc9EEMq3wtKpVO
 M8SOfKGKsBA7yHoudaENzJkRu6/ZoPU=
X-Proofpoint-ORIG-GUID: 17UjZvkU0k_ML1_H2TwGCx8q9jt609AR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxxIcAS6bqk42
 XUUR5GfmjgrDUjuTMwPd4rzFeq2J9yj8ZH68ZHDxvLtubc7flWpICWtJGqN4imguR8M3vWqJMLB
 O5b5mzGwH+kRzzCHta6nGJpJt+YuSWNrKhF3wJZ+iLVMsZL/wQS+S7h768gbhm7fL7PxelXHrNU
 TC7b3a263BxuZh/MQgYYd+3zj0nvznCg5/SkaV8OJDkEU6FAtX5+hu0J0pQaREUX3mt2yH7W8X5
 zxw+91z3QLv3Xxpd0keVF3LpiXzQEU4kQu4yn0M/2DfV6LzN0G1eMJsgboRdmLZVcx2+0JvAfOO
 bHJl6y/Fzms1PVmQKf8pjdlTSCVZPEP4mfskMJcxw+EoAElt15pjq2WFwbj0mxQXgOCK68Xnrrv
 /Ml6ZN3Cp1rTuOTmG4v46pXlM0BuStzbQdhmkhK0Q2DmA67FpVsf75fxXiaHHIErLHdYYZFW4kd
 nFHsog0FBgwvtPZbpkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150090

The first two patches are small additions to dma_fence/sync_file used
later in the series.

Jiwoo Kim (1):
  drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs

Rob Clark (6):
  dma-buf/dma-fence: Add cleanup helper
  dma-buf/sync-file: Allow split allocation/initialization
  drm/msm/gem: Split sync_file alloc/init
  drm/msm/gem: Fix leaked obj in error path cleanup
  drm/msm/gem: Move unusable status under the VM's lock
  drm/msm/gem: Add VMA map_fence

 drivers/dma-buf/sync_file.c       |  30 +++++-
 drivers/gpu/drm/msm/msm_gem.h     |  46 +++++++--
 drivers/gpu/drm/msm/msm_gem_vma.c | 154 ++++++++++++++++++++++++------
 include/linux/dma-fence.h         |   2 +
 include/linux/sync_file.h         |   2 +
 5 files changed, 195 insertions(+), 39 deletions(-)

-- 
2.56.1

