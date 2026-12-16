Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463152;
	b=J6ScVtupAdQCRU53YbbCwOKMnL8JC4i62ex6MpdnLEEd1K21XFIRB+hWcIgSDwKOPliU
	 Gs9p72Uf3+EU/02/mzCEyZsMYrWChuCS/j0TxlDjpDfwF8DjZEuX3pubF9VU0Z15RZZGI
	 F9KbsH+OOeoZf+22qn3mYlxDeqgxfdVXO5K8RWYj1RpZRP2aYYcugkcexv+19dNmmIRqM
	 UAJe/AmQDTNvjGppf1V4BgldsILrGv0uT1l+uk5YbdwGGwVInH5GR2IJW4V7WJBLLOvtb
	 DMMuVXa4mel2T2iCh6gYqBPvskpV4RKF+PLWh379RVowUxo46Rm3cmVzYJ8TYzf4muw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
	b=qQ4gCbglDaZND3gwwPtiydhUBGTTu+TdkZ2MD50jLbJWENSgTcu9zbEdQXEEEukpDWNX
	 a3fGnD+yYdZMWANwzYApHgtLcfVyrhUQCB0TQ3/jZ7udYWjNDS+cI98arVWzofCWPc1FR
	 HJZmnhp5qcuDohCkK7K75FLl6qhgaPGVv7eP/x5IPUb2UwOaqgmCtHdTv1efzHpFYeAVq
	 sbVG3197rCuNHNRp6vjZyhs+mMBvys1mDFsns9nvLuErVj9a9/GGsxY1EVi4GL560XniP
	 OqseZgRDT8VFiPbB5NcXICzaaYy+6sGAGWi3ZzwHvZpa5A/ptUwwT/QAkDxv1DrDmtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNLMPbMm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChyQB9Qp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B58606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B58606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNLMPbMm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChyQB9Qp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6xTC2040082
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3ZNKHNk0cdKwtu/KUovopH
	GB9r4vnKOMh+1LxZbncHU=; b=RNLMPbMmwhbQtiDWhVdQzRMZZ1dELP/3lBB/tS
	RzEzoR0orAqvX3LJEo80k2WdO7YbxvyXhx0+U3mzxn7VmqOJlZT7mGYPJ6gwYp3g
	y85X8rH3ucc3n4ALL5FMomUKRX9aZ8u8n5H686ZrJmdGh52ILa57iIMWJJWQRWKA
	r9Uru7M3ilNP1yCq2ONH5ITMTDyz01xa81J8FDofuHZEiTAKm5oVoCAB/yUuUb/c
	P6hNIMnPZe5ActWf5XsT2AtoR/Xb4RKO3w7Nvp5qc/61nUtSjRL1R+aU/nGfyDcU
	Cb9QOiOtBSH1wb0GKfWhy5XTPTCtZZGdCkFqurx+n9sd+Haw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9269-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so96347a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463149; x=1798067949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
        b=ChyQB9Qpq+/wQ9yIQ+Ul2E2wiFBMLqyuSmvjF55moHs6VPqEPP2WmyvgQa3Rf0is8l
         BCVtptAewxMFHuDkoEHf9y+cGftFedtNhDiagMXsdCLtOb5Jv/fMeWBAL4Cz99GikjwG
         046sdLD0CgRFWwcYf5NzZVfIJjjcu4d3zlIg46UdNK+MSeujnt+HEyek6IrN8okFfjZw
         TWSBFJxNQoyBP2GsruvgfrfwoQPhrG+pUWdstFvRFZin8RN7XVelZB96fsqgFJ/hIUIv
         h/90nb5fNTaQrCjJBlXmKJD5MIs06J2qC7HMNCpwTDs1ySFlpthouzquS5a8tXqlhX6P
         TU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463149; x=1798067949;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
        b=R25vLE05SK/AriyKDLeyfhsDH6O6eaqdtgUv3RdFW8AQOGI6aDb+y6iioiSI2rb3Fz
         6xRKF6ZnzW2jePMlTPXT+fOpO12G3jbtdbVbB2cAik9gdcc2TA/NB2QBpcteih76pGG/
         vffqb0g3oIvo8aUjJ9OQ0uCsZHzVw/wCvzoRJrCjN0sWZ7XO0ehgtok8b73mqhUogX63
         WDXG31XcFINGuW0n3qWVNkEAd/RX8bFkNUATOg63sjbXXJe4yyleDI48hE+scLVlTlBo
         3E1EhDoFi7ZawN/Rva+aigNY7JxgOvJwed6kU/V9IJGgFuAeEDQIFs5Ce4pk7tLRkkex
         cb+Q==
X-Forwarded-Encrypted: i=1; AL+hErENAbaIlSTvaiCLTNMnQCO2C5pAadLI8g/oGz8xTnyP3mTS0h/Kw3s+5p0eHTDcJf6bI23n0TFeQObf+fHY@vger.kernel.org
X-Gm-Message-State: AB4q+uFxUUsR6PKD1nDk/D0yMa+Haqr/L1DRIlseBlGIzAvzr88TaND/
	cuyM2c30TceeXMMsk0tadPnHBh0XqZw5Vn2mCxWYweVlfAu9VT/waSALl+EQIaD3PPmW2f13MXL
	Vs65V3DPskyAAZTxVO20s33WOehX4BgMjk6x8FHQZtfSNWSka4PIre1+d9aZJ0mYJXIUM
X-Gm-Gg: AZFdTZcLx9Eao+mjq3gXz7WhXaJ+j4Np81AGp973WcCYc8f/svzpsll893GMYPRpdN0
	Dd7IhqwpyF4fj2fTSLqh7uiPFADFMR/njPKGsk8YrQLafadHsskFbPpp8kvIGoC66HGUnlv4NmZ
	KUQCyGt6b3ENbSBeshKna5mDDpM15mf7KEy+m6xBiZGGJ/HSOFnMYQv8ezt3EcBOYxL/O831XBr
	csl7M0SDcJh6/04+wj2RUzumI56xkNm/uhS+8G1cEh5bDYq97nSTrhp/VBzVRj6JvvbAXm9f1QQ
	oMae6/CqtedMnOjEfufMpPNrQrOqMMWtcWWvGlAPsl1gml7KrVQk+nAxqAyFqDnzCn0OxRwRQnv
	mzG6eypOBYR+rH8FHejSsi9mO9jk3JvUb2zVqOW0P1+bIfxNvZMB4f0RBHMVIMBObcR9+3Ufyn2
	aNYd5LQPl4QwUM9gu8k5UzsuqjveN+eIX7F7RoMGunLDEecyuhn2NqYjzfsLPwj9dVFAQnhP0g
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id 98e67ed59e1d1-3b96981a37emr308123a91.31.1797463149347;
        Wed, 16 Dec 2026 15:19:09 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id 98e67ed59e1d1-3b96981a37emr308105a91.31.1797463148926;
        Wed, 16 Dec 2026 15:19:08 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96d777485sm7499a91.1.2026.12.16.15.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:08 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Marijn Suijten <marijn.suijten@somainline.org>,
        Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
        Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH v2 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Wed, 16 Dec 2026 15:18:45 -0800
Message-ID: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: 0cX7dTkGtCXOt142xtE4A6RsWRy-fHEO
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b231c6e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=I43Fi3qS6dOzkz3fjb4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxOShQ4jeaS8O
 GenN5gIIzfBVONpct2zl77nc7/CSbRUCzfP6/DodSfvTC02msPC15cnTO5kmMEesFCaqSJJwYJ4
 76jCR2T0B45TeZTavSRoV0+j25/KhjI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwPVZHiVdcuub
 5BO/MLx2+9im7qsubp/rzCvk2ACD9OdP6FSc3rZ2o6MvLzfikbxdegRQaT6psU5d3WOKeEj3yR0
 uiCtYBAdbgA7methoEE76enbSB3Rz30v0hDtdrE1EPSj5Db2vouvHorVV6NHOOOvPrfNmJQKNLV
 WGitg4KHkOCiEu7waxIoY44sfGZOyQWMuvGa00Jk1YwqyIglkwA0xLEA7pzO9S2jw37DuQvEGOQ
 CZw3tLgQluyqzG/FXjtVGNB5MArrEuY3v2KVhQ1tc1r0hcP/25YcOTJxiMM94bR+mPYuHr6Skkc
 cwmcuXTR0iWCem4kagIQ1FKtF6iGn0C1HEDAHFRJ7OcsPOvuiVwXtDsHQynHr4WrBhY2Y6YOlPo
 FxsPTMbsvePhJREdgWgDA6PtAt8kaOnMJDbPkrodHbDi3wgJ1j9W3uWNlDindHwPMfYukB4Xzwl
 lGxNNS64WNjR9EzXKCw==
X-Proofpoint-ORIG-GUID: 0cX7dTkGtCXOt142xtE4A6RsWRy-fHEO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

The first two patches are small additions to dma_fence/sync_file used
later in the series.

v2:
- Collect tags
- Use dma_fence_get_stub()
- Link to v1: https://lore.kernel.org/dri-devel/20261215223743.233144-1-robin.clark@oss.qualcomm.com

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

