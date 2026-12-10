Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946154;
	b=a2nC02uTi8CJZVnn6KCNMU7iN+67SW22ru2Zkbld7RLsTW3l8NcAUD6CosIZFCRW4A5S
	 /zB5Isem41nLqDSPp4s08vATg7KkizaalF8GJE428xq/Xq70mwGUMOrWQmPh8AIqadeTR
	 3jOdkIMMhcK298ffAh9WwdjU5mJkdd8z/ZTGLzelwXX7gdXVg/GfQQS7Y33yBbefidxGC
	 mqeFveTkRHdeF8snSpvtGiuu5MiVg1cO8wUjXJRD7/qIkGxJmDGuIx0Exx+npbQnXwapk
	 Doiae9/czStv38LMF9zARjtWz0ROLBdFZ44DtKWO+LiBCOFL/TOQgTMQd4XcHMaTzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
	b=KaSLsetsSlerbWyh8RvXlANN4OPLifLQjkn0gZVxIFSIKubPSAg+3X8gYF4RlpU751oL
	 lHAOOcRp44Crmtn/2UuyFbQANjhZ2YpeGOa9aGGxNDQNsUG1Z8ZvXvhPwN7/OmPVTD5C6
	 SRYj1t41LVEeSI3nkt/ql9zkhbEaZS+OvEjh2eIXRpoPsmaIhZMWtmxNXCfAVv1hWW8Vf
	 bO/oIohpnRbKmY7EkHpvAjMfkEPIDjPrfGYxjZXMcVqVYm34DPqcGfZpEOj0pP4T3HiBG
	 ZwWE+w5M8dLa9jJnsVuy5QATdrG6n9MNP6Max7hxoDMwoDa2r+Kx/pJ2zCQP5IGfsHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aIDypvbm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0Jgo+xr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DA4606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aIDypvbm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0Jgo+xr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKt9X81528346
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7
	q393G+78=; b=aIDypvbmkQtby9QspKvgBkPRv2GpEnKyWAwgyx/8nj9/rKYO7rA
	tZic8gvKxaeTh1jYAheHMSyYOneqsvreXEmjwavEHSBZgnmDKKa+xbL4OahlWmRQ
	j3NxbSI5SPwtwBKEaNgc/sQMnYQZNtynwW3013iq41ZWYy47NLrTMswJtUDazPYT
	yj6le9FEgNHDH0b0TPNRE2rJWmOmp6zqIPBMsEvXgvJn0BVRBJ3cFiEMW0KiAflv
	+jb8eXVD2a8XqwkZt3v1ZT7kzisZV86taYYh6PCyKpqhab7g0KFp5jOBOwZega5C
	c9QZC28O63dzo8NbUjQZh1Qzrvg/HzOE31Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htgg5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:31 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so3838475ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946151; x=1797550951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
        b=K0Jgo+xrYcWYrK/VEJ9YE9pO+IvvL66BgtfHhXq22htxbYxexc6Lp7cq8d7xZj2FB7
         4wNqaN0ZxRNFJW8sTRWjq1O1TscII72EqKEfhmf3OOZ0061kc+5rvDKYbHOb2kLYYAnx
         Sj3xNao6xTLAh5YSbAMw61hxkhGwrikkEHOWkxdTG+CM+WxHo7AuJDX9VC0oRVZEnl9x
         JoASkJ/UNppSYc/qT9c0v+B5c734I11j48+hHdh7sKapQKlyyKYYtzxpv0sqUqb52cFr
         iAiej36z2LqRKZE20qPvSruK2YmKEM46WSfl8Z1/WHBrajzIt2rFqspLgnl/DPQz/a2F
         fXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946151; x=1797550951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
        b=Y6fc/OuPRMhinY07oG2zjLa5AWZHSba5xd8YdrGuNYdNLfdNO5Ixhp/qXT1lF7wTZ0
         8MbroXnIuOw85UNeLef196J9nWaau92RVJkHAl3urhj2Z+kcgAIdGYa7IxWKmDz7Pn0F
         3Ya0mXgBzfNZAHA66JPBiCA1CWcquTn75Os0nOaNweLjYTwQFqcaE5lhBO+MDzqH52Ll
         isWWQlYuP/+JP20Li1ap+y6HLKdYIvB/kYS92Uss6ak54WHjfj40RHcVNbR/RBXNjiCk
         YEYwE03KOtDMvUa6NxUv4cx+c/g5yNmTBNsJ53exy5JTyaRNqYUft1yKm1dn8lr9WMmK
         +/gA==
X-Forwarded-Encrypted: i=1; AL+hErEaSh3S82bktkSsIzjZixt250aYQJtcYmTS02rnfdwT/pclw+fcB3Kct7HEbtf8bOENhMfjG8VvzGfXbPFW@vger.kernel.org
X-Gm-Message-State: AB4q+uEqxUfa6JA/NgHrwS1qHdY34urKeUXgG4onb5wGus8nFSX7B8jw
	UgP0q66OG+FK3bCW3Euxuwou12AEnPF02lUoUprrAVUhmq+BegAaeG+8uNmimEwgJ234HjARJHV
	nWx6H5NsNMej0qaFzMCVfhcrrtUM6LWgUF68lAUNBMJXgdvOLC0GoJ1+1qpKlwHI47hGG
X-Gm-Gg: AZFdTZcVOeuqx2JG0FGOdERPAWIeT1cldNL18mQvT7SbctxwSz/jDGdgt+EoGsN082e
	PVOgYliD9p5g/9tMgGU2z5Xlh9MOyA33VtJIc+4SEclmahkJH2co9g4hfSCS1HcIoIDYhw2xkbo
	ilmwHdU6FlAcF+HGJcgrKObFWs5c4oIRfeoR/SwsbNZMhwpJz51Cxq9MOdwlz922xGYkknz8Zq6
	VeLWpNC5+NTLqJa+Oy7E6i+F6p3CAGxOZuToJWVJyeUmumQNxBQCIbxikN2gkYeT3khA5vO7z2I
	d7jGXcBHD32xB4w0rusihp0FfX6zu9bVExt/YijRvi6WHk0COx6QNo754vBnDS8Y1BoSFIZoaof
	7VVfeno82ud/rL2OlKymVr9qgeYq5y+bNyhZhyH5FHXmRXl/q9J0PSHDjeiI9kfTjilW3xK8HkD
	HahkeRLQXj6VhhlGgQ3/qVJJVEGe7rAcuQIcSpfoqX3uWVknZeo0ISZHv1qDPw
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f47ba08ee5mr9093345ad.45.1796946150891;
        Thu, 10 Dec 2026 15:42:30 -0800 (PST)
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f47ba08ee5mr9093145ad.45.1796946150458;
        Thu, 10 Dec 2026 15:42:30 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm3130245ad.5.2026.12.10.15.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:29 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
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
Subject: [PATCH v3 0/7] drm/gem: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:07 -0800
Message-ID: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX/dIhUjVYgm6D
 6GKVC5a/SRW5QUaBDrxsY3lM4L3cpEIx6rLqZSi+RywJ+sDp2wSVEKR0xlGFTE8OLL2mpsyZ0sC
 CHaxqn+tPlJ8o7rJtgapjneCqIQouou7KLc9nx2kBUt1fp7OIAZNn3Et9LJcEBp7C+XVswB3vAl
 MyY31fBhUh4i4xnV2rpHp8sneiwqrA4mQfOHj+2sfME2Q5A41a5G1y43dMHzDHU6cmwQtPM7bWh
 4kezxePD4qXQk8nlzleMwJCA2iFjP9px6qUYzPFfg14mHVmWHSFMIhELsmNpOOUwnvSzXOKazDN
 ChCX/ygMRUaxQAuaBgNB5xErTMLHb4HWTa42PLjp6qxaek06hCWakLpiPp+2FhmpGHKaDaVo60x
 ie6cM135n3G8Y/D4yrDHocLxKPZql3LmF866hoH9DxbBhOVbSsBfhV/6ZpsnZl7AQT3da8vlU0a
 GamIK++0XX/plKpmk5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX377rEV+UtC36
 yCnkSrGFDnCtkGtyqvP+610hVIGCPJ4bhgfNBBE51VO7nj9ySOD0K/KgHaQ6GPLmbN1ggOhl/5i
 Kk7S/z68d0Dlk1uboEIUSjIBN6cOv8U=
X-Proofpoint-ORIG-GUID: Ys55OzYdJf8ITduU5ix5Aux72Qdxui6c
X-Proofpoint-GUID: Ys55OzYdJf8ITduU5ix5Aux72Qdxui6c
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b38e7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pmFJFYhysnllom5_MlAA:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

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

 drivers/gpu/drm/drm_client.c |  20 +++----
 drivers/gpu/drm/drm_gem.c    | 102 ++++++++++++-----------------------
 drivers/gpu/drm/drm_prime.c  |  62 ++++++++-------------
 include/drm/drm_gem.h        |   4 ++
 include/linux/dma-buf.h      |   2 +
 5 files changed, 67 insertions(+), 123 deletions(-)

-- 
2.56.1

