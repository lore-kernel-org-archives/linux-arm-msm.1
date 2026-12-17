Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530404;
	b=zZaT2E3re+yIgqutfgt69P8rOTU+HmZLk9LQsIxNfXNExRnhLgbfwVhcmOUBJPj0pkDc
	 JFz0LHTtbtlxOuavRVZIiTcmd0P9N15nkxX9Qq2imfgOrR3HJf5H1JixDrDKr5hVZwoDc
	 JzvWYHKVP0NITXs5IPIDaD18rQjm11/CMfVkaEcCqjLnLgYmjyk7qJXRy+sRRgZJVPkyY
	 ge7IraGM4S2rvY63w8L4bu5J5H9RRo3eVtTjrwubhyaIWb1tsZ9Oe9wlKOOkJKzkX7GFV
	 MfYKRcHZMN7upPbN1pAdaS+eLgEZvmfDJuyUDFMn3occumtglmVuD1vzf29rtWEfNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
	b=NKOxVyu0hZlXQUfIGo259+Bgo9cYvZlmj8x/Cdf/CFVLu3EkeWFm9caeAT99ecYYQJDO
	 xddYtN+mh0Fw9lNKgvI+he+rjikuvWj9XkmDb2AJMBZ2d1w9jFmcTz9OmkIKculKSNvcf
	 MWy00N4sl4+fcJt/Txbums1J0SH/GGOxEBAuLLwIdk7AodnmgWeHjjNwnRcgiCmdKmp6M
	 vdKvxsZPj2vH1zx9Jr3QlvteecCaCzyun6gczBgkWmt37/RhP+yrEnEPyXODwe/wvzAnI
	 kN3jB0fmfICAOhQEvBiI2w/nK2BUUFOQfs2zQIpXPLaMYvn3ol82bOqy2Ne1VrWCNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iF+KeGNb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRhSNehh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065D3606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065D3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iF+KeGNb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRhSNehh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8hY74074233
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R6Hzbh47l403TriOuVCLdA
	4lWu8hso8eToruy7agJ5U=; b=iF+KeGNbTRIi/6z5kf6fdFGtt+f2oIAZE5QRKK
	ZYmcvWDRKRUd15s4HaFIlg27Ykdjw3tNc578YanS+gRmKh7+qLEaG7AGDDR0Husf
	InADtjt0ttb5Zu/qEwFBr9/MgJ5MbAlPV6XtNENjiCAHt6rz2UEwOnw6eCwVrbNs
	n3td1sKL6BzdhXyTbo3fUAy6/+K4YLSum5h0mykUwos8R4V1X/lH1tTChm3dDyDk
	lbArnQbVDyyW+63J6MA2duImEEI5MaXq0qBJtS+cZ5c198GF2We28MqoWCnurkER
	wepd2kTcDBKB5CLvxtSLAsxzoxcnqiLdjq8iG87Yw9wuI2ng==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq68v6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so8797805ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530401; x=1798135201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
        b=KRhSNehh0EcXOxNELCe3fNMZ0uh6miO76dak3C4g29hWVeP/MhS0dgb1CquH0SkJ/p
         8cpPQWFXC0SLHQPG36oF6RbNJfBquGKSa9f3EYnrF68ktc8lgnfGGC2fwKa8mp4+HdGJ
         0SD0LcQPmapByr1I4vcQdBVr5ElxlBXKLjHPlBGM5R2h3+HYjIJUAbTpicdgTjNyV3mp
         gMPQp0Shknv89+1A2HYqr19rRaLgtXJ2ktMmj2GXj7CZWS5+KyMOTTK8UBK3l+njUUdO
         cBpNYrhDk4ATFAfU/PVzzjKj2F1qW+keUrp5s6ITfF+ZPDuIKR1tFodES4Nis9nUMJ4c
         rrrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530401; x=1798135201;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
        b=Ay18eQ0gxclKjYqJTN7EeScoT4QZDkXcCo004oT6uAY5iu1MXQjH/pdpqOpylyPtOe
         NGl0YKnrRuUrft1aDWR3qcl9nEXbQQ9EJfTs6xfn+S4uy7HMvGxbfJKzZjy3Vkn8aw+g
         EcNTVr79uoSs0178lRwLXwdRE8WkzIW0NwA7PjUWhFxbz9fZ/Hu0cYcF2hW8fQn7/xBw
         pImPdyhoJ6t79Azj+D6Q7hssw0tvSTFrv9TIxOjaEbq3vag7EM0I9RhDvQ0Wd2Y1qq4o
         Qzc/Y/WEfUcFAQ0E0y3qkO6EuCfLbyXalJK3qDvrPvQS3+wUowfDyd4IotqA2wlzPfi0
         61rA==
X-Forwarded-Encrypted: i=1; AL+hErFIvkFVzXDiawwIk+ZAhh0t5cRtse5oyr3cj6FJXGZrAMmM1kbjrbj08chtohQFXtlQ+4zOtHIrQEsRnrOp@vger.kernel.org
X-Gm-Message-State: AB4q+uFj2PVkSbi7X/pfnb7118CVMNZVc73TItCdOclb7UKvgIAeXcqZ
	Qko0yVY4JiDYfQWrpGuHmzI+lHbERxWm6I+7UF8+vzfat0S8NO88NO0bLk5bbtbIspDEEKNswR0
	yditRkmU0GSCiTaJviNDhS/rI77BN7ei4XXkL6N0fiM6jMpuKRtqAvMN9jnGLPmm2K5QT
X-Gm-Gg: AZFdTZcUv+JmNQEWOsG9tAAyvpTxPnxzurofy2imeLRLPJ9BxU8Cag9UbOAEokcTAWn
	twpQ5r+VhSINljWhO5R3pN3LYtgOihbLaOLrGQjqFxYLP/9Wup7/1imnL8Ef6wOodqNGXBPJWf1
	dRfcwuH/Cn/iviujpZD7woeiqu3RtzgIi6ND+osOReb2jHjzTwKMDWvg9wzot4P4+Ooh8p98395
	0ye6swAhRehd5vQmE6vG03khcuUB7YQAxVsit1KUmoPaTlss8qZOC6eGr2nvEAb4H6SPDyslJIw
	NBu4tiSlImByRUE4f0u9mhTu+GRuetj9YEkFfFPEMueSsM0FY79sO5reCMpa0fX0bN0z5DKYwuf
	YeRVbJoeaXUkE5pqoR9qwmm9BD22c2J4mxaCHpdaoACMUymqk00ewAjKSFJ56qP45QvOgcVD9nd
	DJRxOBAM6Azk2PwOhbvaBGzswfa025TcTVNxT52lmEmKop3xxjK55a1xKYelalSO8bvj0vi0E=
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id d9443c01a7336-2f5490220e8mr24628225ad.41.1797530401324;
        Thu, 17 Dec 2026 10:00:01 -0800 (PST)
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id d9443c01a7336-2f5490220e8mr24627885ad.41.1797530400686;
        Thu, 17 Dec 2026 10:00:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b20sm83750415ad.20.2026.12.17.10.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:00 -0800 (PST)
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
Subject: [PATCH v6 0/7] drm/gem: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:46 -0800
Message-ID: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX6R+PiPw17gYh
 rYvoaj0SONTw7gEY08E/u+uu1T1P/MX87w24LJawBP3hwbl2yIG+rgqjcpGli1dnBsf9fSkIC1e
 P89UpD2jyGHnZEotNgIxw5ay9ySXLob5RT9VZ2REJfQncTuIY9bDdHeQiAVRmeZpQmk+k3ghh9k
 Z7IS9WosEenrDyoMK1oi8GI2/I5JE0y6GRd7X9qtAE7OBYR6FFluhaSZk5gdqVYRM7P9O+msw20
 VnpqUI2OvuOFz6bQIvFEe8JgCTh+3Cnc1W0MElnKI+HDMs3EpBfOTFVIfIpAbvFtVeQoa8/sXb4
 /kQEMBJSARjvV1iO78L2thQTcQr72Nr/GMig6xt0vJ/l1sGDvCYzfhWjmkqLyX2nToWsKSXSbiM
 RsZD7Iye3a8G1peAZCRr8X6V/0pFiv8pLikH3Nf6t9d1XMEcdkKIbc9DTLN9l8J4eU0lmO96eB2
 KnLx8DRVRsujY1o7SZw==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b242322 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VK4QIWsOcLTfjITZmJwA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX29vNW71niE5l
 r/6Ox+ghBzMbfVo/G9aVzP+FvOGy/l07sk9MzJvweyyfzJ5q4ICa9GVMTTVLR3A5abqa09Gl7oM
 9a+HhKyXNK2SJt7oVIkKMgrBxMWWO+o=
X-Proofpoint-ORIG-GUID: eOvKOuqkL1VRpF_ckXh3ly_47vSVNIhR
X-Proofpoint-GUID: eOvKOuqkL1VRpF_ckXh3ly_47vSVNIhR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

(only change in v6 is commit msg on the last patch)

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

