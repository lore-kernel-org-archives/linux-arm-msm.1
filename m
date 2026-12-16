Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458837;
	b=u9tNRAIKw5DmFUPE6F2ogJ+kaUI1Bgw25rd2LCAJVfDVA5VjcGCMzETWckUSBFnCAMLm
	 qAHhM8UvHEO/ClRMxMEvIJBZJrOv4iUm7cZbZiL2o01fXjsFu/ayVyhY0NSvQ2g+bnDdX
	 SHq39kXHDMTLeoyihRDMBTnJ2Tj8+p4KQj2Mivy07H4963aEM9KwwARQkFIF2CNZ8Tl5P
	 iv0yXrlXoWnhj8Xf/xQ2n7c4tJMT6SlBXJ3LK3yWPywFNiEQ2Uu3G8sN1kg61zuKziqMV
	 Q2s+28ScD0N9xwHaGNCsDa4aDBPQXyIQqvkrz22kKYFN9gU/ZYsKek/vjgDskoH2Oxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
	b=EvbVwuI8Rio5SOc31SinmcyzhNewERVq724CFJEMN3jEphkxTXRtrj+RhXM6bwBEu4si
	 sA7crQJnbG0Gihj9NPul3Fvhq5kA/EBeSDhLemxE0BRent7byKhZKLMXtXOD6tCiVgcM0
	 gIW05P2WNqOMHtzcuH4JdcdvPmwtDJvzATuU1VSJUrekAI9dR5DnhKZ8z6jjFKwFVUkbW
	 Iud9xbJ6A6hymtoYycj4+TmBcFl0Gh9S++/4UN+yPchd5jt/UAPlczUCY7zVN7/fDWZbR
	 DIYIuK71QBW2yymCn5rM2ZQZp3FnbcpBzhvuweE6ZSpCip44/4onQwLu2G1xSIhJ9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lIdsLG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xg4MfncM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113CB606A332
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113CB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lIdsLG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xg4MfncM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fDW3467237
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KJpjkai2YDgaRSx+PHnIWY
	EbrY3OxA47FTmtBltTZzE=; b=Y9lIdsLG4yzh5FPwHxrm+YGMRASPs+4LSwBbNX
	rtE6OkTa4x31t1p67xvMUzhydcQuHdLxJLD2JPh/hs8QZpwDU/96X+X1OooSlutG
	oBJz2ziHWgfvOI22kYLqvmRXAIwfp6yoLdN9KE2GlVA//72QZ3BATegrYZBI44ZP
	nYoKV7hLnNgykA4iQZcxrwuo+xWEIM1BOw1ro2X8kRBX6BVpbGGqdSb69lISQ5tM
	RZ6zHP8A1esMG1NTYU4A0OLTZsQX9D58p3mqY3qXkRwwNLHid4TtTv52C8Fb6D1m
	TiJx9Un+4GEj08aM4LbeQz5ZNfyueivTLN8xaWql8jrmwvwg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csyqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so11613a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458835; x=1798063635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
        b=Xg4MfncMsf+CIlhcTaD72YEKfTrWx5gsQZ6gS2hEq784y+rDF90jevhQnqeC/+C50/
         aphyEE1+YJNeHgG+dTBC86yIG/eURwwcE3XhsKkcid6zUjT4YoEwgHxrlirOibOXIXT/
         JFfJdmk70CzKcneq21MgVY/SE8SGrstx4bqdUvVCqJz/GuGbO/a5SHLEodyxh+NFV8mT
         07hJZ8uIFbE7WU1ryOtzbX6yO9JQ0ENnvOSPDs0TmDHlLUPi8xHO5ch5wO+HMEFM8JB2
         B5zzyc/2JxGqj7xCD0LvfctkIKbqq29eQ/qhGIh8VpNfPvvYCNJA/3Jfvxnycj0V5gUU
         21Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458835; x=1798063635;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
        b=UvF7K7MbjvxmJrp4IMWE1fDT2v2DnIOzflETHGdtCq4VlgcEC/YwBvoipgZIyeTFYi
         xGTb3NYjdHfxiVkkZpmTOCCrmARRFCg0G3b1WbkZ1/2XOPRS2cjd4RmLCICG/8hiJ2Yx
         aQPGkwAovKIDDNeeH6F2Y2hUa4lXC9HQGrAnHGSpmAo0As9x/Vh6oBMdmEbR3Ie/DQN9
         3vVYTKsIDCqBnklQR8UgqcqDobMKqpOY1RSECNOoF+Kw5vO7rsraUOZZmBqx3fPSC2eG
         lA6fYEUAzskdlt4O9FHfORzMat6NscZNZ28AzdvBRYFJav0wd4uCkxZmu6hOYjd/72Ny
         LoIQ==
X-Forwarded-Encrypted: i=1; AL+hErG5wO+Y1R6xc9ZsyGygW/dJ66EJLQjuohfsDV/fX1yLdGnQMwNQPf3HnnRODATMAblB1nnN0auzpnvSHNOc@vger.kernel.org
X-Gm-Message-State: AB4q+uHWPz5ql3mT+X+OeEZg2UJ25Te4WMzvgp8j7/DDkctjh+Xxe0Ui
	kG9y2o5k/7SeVJVyV6AwFSThfBXTyC3dEwQd62eo/59gX2tebf+YrbehphgCRewv4xwIlSu1jSg
	foyVe3yWn6ZHq43Ho2hxFd7s1jRIiyt+mT9XE1l8Enel8H2Ebyk2DMs+FFWxze5Z7auzf
X-Gm-Gg: AZFdTZd6L9Cu+fjmi7RJ1mMbDqh28UeXgGE3gUfIAimVZxp/OEoqC0IeCgvLA+VKhfv
	x+MtaSj/y/JmvoqVOMR0V9ShIVCHo0i+SACyWiSDv9EPLxnnRX7FaIWUmVdoBYn74HWimWxdyAJ
	H8qsjCu5KQiHOt/hI96SJdHb7NoZRCmfdDSTx3gbLwtDuFgZAmtJTvmT2Youyvq8smYK4t4CK3I
	mEWTX4jRXVGo3jTgr57mZL8xNpOLnWnSR8COgcw5nxvu8wM29trelYa2GCBtY9TPealBQZHhwGO
	1g+XuWpnmTQL4SDAZYMc6u2YZdhUaCPPw5C6u0Zmu1SK183akkMyFNppHRuY7mEIOYINzYtL47o
	W3SrWDPgKl9Opnjge52kZOd92tpEJEMjpJd8zDQcOm6pzDzYZ/DQHw00HFyORO+GH/b6rCPOJbN
	dSL0pbPQW1wNKRw3iZAgPKKX3Sg3ehj0Rstw19aY8zJnLNdge7LbpVmeQlHvL2uLKQttWU/jsM
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b9691fc89cmr169811a91.2.1797458834584;
        Wed, 16 Dec 2026 14:07:14 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b9691fc89cmr169796a91.2.1797458834074;
        Wed, 16 Dec 2026 14:07:14 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm6194212b3a.14.2026.12.16.14.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:13 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v5 0/7] drm/gem: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:50 -0800
Message-ID: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b230b93 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pmFJFYhysnllom5_MlAA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXz9/7APOZKt8x
 64uBqHfHrdKFWrAyPveWei9AMPKOA84N6wgfaolgZu5XO4twVt64chsoWRo2KRm4CGZIjMAW+99
 zexgaQJLJpNs9SkqjkjQ7Y3tLkfsjUU=
X-Proofpoint-ORIG-GUID: ULRM1nck1PlKihbmi_wtuwxOMjVNNKsG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX2W9a4T4nMjw5
 qaAoRXraI863wHwLJD8pQKFXAS8qo+jCoPjuPI03OciKttHs78//YQBLMN8qX2AMEK3+vQ4yP6K
 gUr6GlAPgf4FRWxyoorzFBBeenNh2xLiTCqbTdSDaBqMlxn9grmnXfjG2vqLpUTWRJC44nrsYoX
 V1mEjoSuJKudCONInkOBHL15vdHwZTedevT/nBBMsw2+nUZPeQSUHAceSR+xoN/MJJzbg7a3tyR
 g8m69uVVs6erAGjjUMHI4kiO0oOZO/78r/W3R2FSSHxJBAxeXdUBXVK8t0oAc4ZcWn4UJpiJNpX
 HPaH/OB22kczrzw/uc+Z+JGU2KhC/zkw/eG271wGZ339bv94gBRVY6OdE5CuLRwgWiSD4NlUaP7
 PUI4Oq2K+QQ8p4fdRPdkp+j85gNg2kwQhrrUW8ZQtrIBu+droyRa96HzHya1fOBdig1a/nObV/G
 E2lDbsYzX/FNoGAMBbg==
X-Proofpoint-GUID: ULRM1nck1PlKihbmi_wtuwxOMjVNNKsG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160088

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++-----------------
 drivers/gpu/drm/drm_prime.c  | 160 +++++++++++++----------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 116 insertions(+), 202 deletions(-)

-- 
2.56.1

