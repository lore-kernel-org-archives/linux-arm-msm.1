Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655631;
	b=pJlx4lgqPCRFbHwifd6Rb5bo0mlPFUU6nDSq0NgAW+7QT34ftCgt8iWvgYL8WF0euOTv
	 sXYmqnvtyUN5DEn7zDgufJQ3BojJ3QJrjjbTewZa+2QsoZ1PD1wu8OrU8Zu6rJduCRtBU
	 DBgfPg8jils/cxDkkjP2pXheuNZF4esUn+994BWlXxp8i6xMg555wjrBrHjLTGM+gfQ+0
	 mXxiT6eCs9Ea+RCtDSNAAoT4kdqB2jjhXaldLJI0I+wP0Trz6qAAzS4vBNoDcNos28gkm
	 juqNqVsZmmbksSSALmtCMqxpq/H6532evenT30Fxt/6QPUig/uraIGWfvYZSRVgn5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WJPiXi9QIWQqajLnytAt1mDFGytfwP95kiV4pP80jBg=;
	b=kjFQouEpElt+XKdCpH6S3hrduT1M7Ry5GG3OrOwc4HxICXN5OatxwFhT+rsKOZdd+UtR
	 9r5g9pghU94EPLqOvnKvcZoDKWo2Fint6EEQZ2rEY/sMoCio5jpTiykIQ4J0u29T4Q435
	 qe+g8Hw1tdTbsA5BMqTTeTTZwImk4SdKZ5oI5fcfOZzIMTNOFTuvsVK2wkGhm/tvNaQ8Y
	 74kdIRHd5vcSlg9Hw1zFNdw46KT5L8Q14NI1vQn9Tiw/9KStioCrwP1Iz49mY90iNR5ec
	 viC39NsPaT+3WTcLAIry5jIqBUyXh4/pTmd6IZtM7ZaMWqaEi6ejTQ6XJ08rwgZ4vDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CGeA+Ivq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fs0KbnK3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8AE606A684
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8AE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CGeA+Ivq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fs0KbnK3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQMnx3035576
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=WJPiXi9QIWQqajLnytAt1m
	DFGytfwP95kiV4pP80jBg=; b=CGeA+Ivqrj5zafuSmEpYCQBCZSWhEEPMJXUsiT
	QUBCRLaTROHwnV78gj+v1Ze/KPLqsu+ymfPt7cEzQhzhhD4X5hgG4iKv1UNf4C9N
	4BqTrrA+mlMkl2L6PH+NqodCO16dj/MAKED/ZHIU7z8iogk2wtbCxpDHe/75ulVB
	I44wqg0u7LOE8TFcwYj2sMQ63Myft2ZNGOnzf2saS3Aq1JmTpcaiNWpIJXfHqLJq
	lHtOFO0syVqAKkDif5wB9lMhcqJ+kA12gnsb1NGXlbMIQexI8WyzkMDgIpvKc6Nm
	Mvrq8V+3pJuIJB+qKOlySPI8VdYEMTsliWlxDzhNxGwnZhjQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa42jpc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7e7a760e0so27371845ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655628; x=1799260428; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WJPiXi9QIWQqajLnytAt1mDFGytfwP95kiV4pP80jBg=;
        b=Fs0KbnK3GCqeWzCwxkH0PlfU2zg9vAZu2zxPvwjyVKHSEHkhqNXNYTbE9nFUccYjsh
         7mFbTSvnHqTUpM1XJ/ejIpKhajmT3PxFcKAeSgxDLhbV5jraPDKpSq5gb8whlLINKSgU
         fj9szFboMtH3umNtXMx2Shwr3HMJUnDvR8y0DZcxPpFZejelskyioz1LbnGeA/MGy257
         Ts9nZRbZM4siuhI449GS0QXK5C8INYqcOi1HhkYwAQQyIz4yOUoQ4UcQb52IuBGdJBGR
         sVDtOhvYoBbBVH2J2BOvMU5Qu29Ze5Tw0kPMYpWGdxJDUOwF9i42ae5aCx4GSn6vzimU
         nKNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655628; x=1799260428;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WJPiXi9QIWQqajLnytAt1mDFGytfwP95kiV4pP80jBg=;
        b=NRXqiMyL+5SZIUC/HmYXokT91/MIGfE1dkmalNUsDUp2Uv/nk81UJih1azdNz/E5YJ
         YNSsN0xeTxM2egg8es52zo5PhvFynWRaIS3h7bC5HhVqp4JwYyFWirPmJdVPaTw9rHbZ
         H1T4eZQ7G2xBMIIm903cP073B+QL87VJTcJ4nBgSAPulc+IXZlxmAqbdApmpTfvRYo2c
         W/c6vBDo4tn6vJX1JJ+2fToSWe4MUB5V30zgvsdLLgBqYZHxMXh3vDa6HC4s2Sp+8F4n
         QOeKWo6VLlNOpcMLei853BwOen/UM1k75KurEsvnd+JfU8gmI4LKpJnvqh/h5zp2ytlw
         kCrg==
X-Forwarded-Encrypted: i=1; AL+hErFMt1Y5ECh5bAN26it4gBn93YJjc0/3tHAi7lGgNeykpDQwA0fzVPqFG5+Mr7s/ISltAEXYwlY2KqpMSDdo@vger.kernel.org
X-Gm-Message-State: AB4q+uHXkGVXwWuPG2lpzniP+t2PsvsxuJCIcNjFgnK8G7FfYBxlb6EC
	fMx2KKuVg9HVzcGEFdAyxm5j2MR3hhlhkYc9KEFYdLojkOz2EiG2MjLwHAGJR6/iY+gw89uboSr
	m4qp2VOBiz1vvpKxc9Ff0otW5JSE/MlDawVrGECvG5+BmsUfdXVzjOTF/k8Q6crsi6xvH
X-Gm-Gg: AZFdTZfxhbrChg1s3fLgW6bB6K9y9PX0AXL8IoKehMocyUhB4EtF/3JTNQFC38j6mby
	mf8UGuZCh+IHQGi8Vdn247mYU0ldHt8d1jqeR0ev+QgU1fm/ohLTl1sbmntv27xWEaLcV+RRx5T
	bHm2lEaScQHFHrGU3FEzHeFXm2rCnVt+bEwd/dwNPSFx4DFbZ5AtOCz5Qp+oC54lUwej3pWfxez
	i2UOZnMyVuD1XOwWadfwMExctNNuD+iEgiSteX382Z4O4u+zcLSWWe4RHSRziZlBVgdo6mg5zZN
	4d8JCTIyPOXxGSNlsr1NGbW67VNCSvr7r2hMCUxJ00iJ95eQwkdmMQtKszwLPIX8aOqHRUztNSk
	2ALa+GrV9JaznlZPgciUAJLfCNbnuqK1GDyRjNsqJI1LHCoQPWzFxWIS1lswlbi0cNUmluPcGcV
	Pa6hcM2QZ29DNgSUCPl/dD
X-Received: by 2002:a17:902:d4c3:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f7721278b4mr209885035ad.29.1798655628291;
        Wed, 30 Dec 2026 10:33:48 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f7721278b4mr209884795ad.29.1798655627769;
        Wed, 30 Dec 2026 10:33:47 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:33:47 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Subject: [PATCH v3 00/15] drm/msm/dp: add DSC support for SST and MST
Date: Thu, 31 Dec 2026 00:03:36 +0530
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIFONWsC/22Q0WrDMAxFfyX4eSq24jhxGaP/McZwbGXx1iRtl
 IaN0n+fk1AYdG+6Rj460lUwjZFY7LOrGGmOHIc+hfwpE751/QdBDCkLlGgUKgvhBIE9zAhDDx1
 PMCsJVpNRniqNRS7S19NITfxesa9vW+ZL/Ul+WlhLRxt5Gsafde6slj6hTKm1rbDUYGSCKviIE
 zD1Aahz8QjnS/TvXy1Hag9LHXu/80MnlgkzroxNE+UfzbtjKiVgrXMXirKwjTkMzLvzxR0To9t
 At811pITnOG0LiI6Y3XqJffa8TpCooT0FiOMZaKZ+YpirhDdEVlsqXV7pB/zLsvcjC2WVHLvF+
 K6aPNFrI01TKOf/B9WOCZaXOO0ztDXVqDwqF1yJsjQWawzGNr6ogg+qCK42ZNOGt1+I7DwA8wE
 AAA==
X-Change-ID: 20261219-dp-dsc-v2-on-mst-v10-94e61ce84253
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=10772;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=SPv2xkF9O2UE5dIlscGwV2lywtx3p2GfbPC748NfGUQ=;
 b=hYwKp7ues2ait88h9UlGzq4+c+fwLgoV9IU5TwEd3K2zuwGFPmBR58TLDxshUGa/ESRyV2b/c
 IRSqUnKuVswCw6VlxNLq5oYphZ5+bQ3u52LYesDgEpsP6yI55LyC8pC
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX0a/sm/BymY4M
 zdAcl0g1qtCBbKaNXHZfQWD1wBzcQaspdjURT0hc4HCtfe0kO878+KHQJkUbDEM/vbsKbQHLjGr
 O7KAXmU60SiucOotUNawidiZLuRe/lzcb2WNVjXQgYguftDJZQtyjFdc/oA/PQKBJI5Ct0V8SVt
 sRKWmRaF16rgXn06PZKVQDzKbkHcPdIOpj8/Wb9ByAo2YBvb/AxhZf5tJ0SX3S9mcGRgdgEO01/
 yWX18GM4nPQLrJWIYharMs1Z5+l6HT574UaMG2t8V6cUW4wPJB1TneH/Sx1JOQoqOU9gfBqACdz
 j3wnAhUc76iio+eyQJwcyRVY1YryCQ9cysk+jFGm0s1wmrhBRhLAEigyBI6ATjazxEz2D6A9sh8
 5xtRZsrA79G8i40F0M0V/LEoI6Riq9B8KvcXGTFmzKNFF89NTbMa1DmDz/d1QjC/065bXARD6db
 O2teZ/ZxznScPUb8dLA==
X-Proofpoint-ORIG-GUID: 4Cq3_oL9ePhv2gu8ta7EDC96Fz3XuJkr
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b354e8d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=e5mUnYsNAAAA:8 a=WUJ-W-Rqd6CQPbOcZ88A:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=TjNXssC_j7lpFel5tvFf:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX65CFuSYUfhdO
 dj5GZUf6i489lvN2DxNp/X2yes74W6TnlbV4zqlipZd6AAlshMwSetiWNJfLBsJz4xebjaQxXhs
 cubd4ZX5dV7wciLIx2Mqeq0NRaQ+4sI=
X-Proofpoint-GUID: 4Cq3_oL9ePhv2gu8ta7EDC96Fz3XuJkr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

Display Stream Compression (DSC) is required for DP modes whose
uncompressed bandwidth exceeds the physical link capacity. MSM DP does
not carry a validated DSC configuration from mode selection through DPU
resource allocation and DP stream programming, and cannot use DSC for MST
payloads.

Add a caller-owned DSC mode representation built from DPU source limits,
sink DPCD capabilities, FEC overhead, slice constraints and available link
bandwidth. Use it to program PPS, data transfer offset, transfer units and
DPU compressed interface timing while preserving uncompressed mode
selection when the mode already fits.

Extend MST atomic allocation to evaluate compressed payload candidates
across the topology, including source encoder, endpoint, branch
decompressor, throughput and downstream-link constraints. Sequence
decompression through stream enable callbacks, keep shared FEC active for
the MST topology, and clear branch state before AUX teardown.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
Changes in v3:
- Reordered FEC/DSC sequencing so source FEC starts after SEND_VIDEO/MST payload update, and reworked the video-ready wait to skip the strict READY_FOR_VIDEO poll for DSC streams in favor of polling sink FEC detection, folding in the standalone "start FEC before waiting for video ready" patch.

- Sashiko AI
  - Removed a duplicate, racy writer of REG_DP_MAINLINK_LEVELS in the audio path (dp_audio.c) that could clobber link training's value, and dropped the now-unused lane_count field.
  - Added MST-awareness to all DSC bandwidth/line-size math so MST's 4-byte MTP slot alignment and FEC payload fraction are used instead of always assuming SST.
  - Added a minimum DSC slice width, raised the minimum slice height from 2 to 8 lines, and clamped the negotiated DSC minor version against a new max_dsc_minor capability.
  - Fixed the TU calculation to clamp the FEC-derated ratio_fp to 1.0 for DSC streams, preventing valid_boundary_link from exceeding tu_size.
  - Serialized the DSC/bandwidth mode-selection check under plugged_lock and improved the mode-rejection debug trace to report the real bandwidth shortfall.
  - Added bridge-state (SST) and connector-state (MST) caching of the atomic_check()-derived DSC mode so pre_enable/enable reuse the committed decision instead of re-deriving it.
  - Replaced direct drm_connector_set_link_status_property() calls with a work-queued msm_dp_display_set_link_status_bad() to avoid a lock-order violation, and added rollback of link/PHY/FEC state on stream-on failure.
  - Fixed several MST races: staged DSC AUX/DPCD capability caching under mst_lock, skipped payload removal for streams that never added a payload, and counted DPMS-off peers toward bandwidth budgets to prevent overcommit.
  - Disabled AUX transfers before tearing down the MST topology on hot-unplug instead of after, and explicitly cleared DP_DECOMPRESSION_EN when the last stream on a branch is torn down while still connected.
- Link to v2: https://patch.msgid.link/20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com

Changes in v2:
- Rebase the series onto current linux-next with the HPD v8 and MSM DP
  MST v10 series as prerequisites.
- Rework the original 14-patch series into 16 focused patches using the
  current DRM MSM DP and DPU interfaces.
- Drop the obsolete DSI compression exports, private DPU DSC helper
  implementation, DSC engine additions, and SC7280 catalog changes from
  v1. Use the DSC infrastructure already present in the current kernel.
- Split sink FEC and DSC capability discovery into separate changes.
- Select DSC configurations using both source and sink limits and build
  compressed mode candidates during atomic modeset validation.
- Program PPS, data-transfer offset, compressed transport bytes, and DPU
  interface timing using the selected DSC configuration.
- Derive DPU DSC state from the atomic commit and flush the required DSC
  peripherals for each frame commit.
- Add DSC support for MST streams, including payload bandwidth,
  decompressor allocation, stream enable callbacks, and teardown.
- Sequence FEC and DSC explicitly during stream startup, shutdown, and
  link maintenance.
- Start FEC before the strict video-ready wait only for DSC or MST FEC
  streams, while preserving video-ready timeout handling.
- Split SST and MST DSC enablement so the existing SST connector paths
  remain unchanged.

- Link to v1: https://patch.msgid.link/1674498274-6010-1-git-send-email-quic_khsieh@quicinc.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Balaji Kalkonda (12):
      drm/msm/dp: calculate DSC candidates within source and sink limits
      drm/msm/dp: program the DSC PPS and data transfer offset
      drm/msm/dp: use DSC transport bytes in the TU calculation
      drm/msm: pass DP DSC capabilities from DPU to DP
      drm/msm/dp: build DSC mode candidates
      drm/msm/dpu: derive DP DSC state from the atomic commit
      drm/msm/dpu: program DP DSC compressed interface timing
      drm/msm/dp: sequence FEC and DSC with stream startup and teardown
      drm/msm/dpu: flush DP DSC peripherals at each frame commit
      drm/msm/dp: enable DSC for MST streams
      drm/msm/dp: sequence MST DSC with enable callbacks
      drm/msm/dp: clear MST DSC state before AUX teardown

Kuogee Hsieh (3):
      drm/msm/dp: add configure mainlink_levels base on lane number
      drm/msm/dp: read the sink FEC capability
      drm/msm/dp: cache the sink DSC capability block

 drivers/gpu/drm/msm/Kconfig                        |   1 +
 drivers/gpu/drm/msm/Makefile                       |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c        | 113 ++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h   |   1 +
 .../gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c   |  18 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c        |  12 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   5 +
 drivers/gpu/drm/msm/dp/dp_audio.c                  |  34 -
 drivers/gpu/drm/msm/dp/dp_audio.h                  |   2 -
 drivers/gpu/drm/msm/dp/dp_ctrl.c                   | 255 +++++-
 drivers/gpu/drm/msm/dp/dp_ctrl.h                   |   5 +
 drivers/gpu/drm/msm/dp/dp_display.c                | 442 +++++++++-
 drivers/gpu/drm/msm/dp/dp_display.h                |  26 +
 drivers/gpu/drm/msm/dp/dp_drm.c                    | 126 ++-
 drivers/gpu/drm/msm/dp/dp_drm.h                    |   4 +
 drivers/gpu/drm/msm/dp/dp_dsc.c                    | 268 ++++++
 drivers/gpu/drm/msm/dp/dp_dsc.h                    |  35 +
 drivers/gpu/drm/msm/dp/dp_mst_drm.c                | 896 +++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_mst_drm.h                |   5 +
 drivers/gpu/drm/msm/dp/dp_panel.c                  | 159 +++-
 drivers/gpu/drm/msm/dp/dp_panel.h                  |  15 +-
 drivers/gpu/drm/msm/dp/dp_reg.h                    |  29 +
 drivers/gpu/drm/msm/dp/dp_utils.c                  |  28 +-
 drivers/gpu/drm/msm/dp/dp_utils.h                  |   1 +
 drivers/gpu/drm/msm/msm_drv.h                      |  31 +-
 26 files changed, 2349 insertions(+), 166 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261219-dp-dsc-v2-on-mst-v10-94e61ce84253
prerequisite-message-id: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
prerequisite-patch-id: 38205d2013335920df343c240fa0afc17b987763
prerequisite-patch-id: 358e5f35d442041b88e52d8e39a564a053a0f990
prerequisite-patch-id: 9860b9acb12b1c2652e4e9f4860968a2ca3361f0
prerequisite-patch-id: 53486e695198f785401740f7f4372bdf335fb620
prerequisite-patch-id: c8e551a07553f7dc107063a1dbec1d415184f97b
prerequisite-patch-id: 1a6251919897ca5e8b12a63774a833fd8460c67a
prerequisite-patch-id: 846ab694795c6bec123d1dc46d7a53097bf594bf
prerequisite-patch-id: 2a058aa8309016f424b1d4ca19a9b20e92f4d8b6
prerequisite-patch-id: 76ea1ecf4e1d83ce2e5730aa36ed1a4524f15e56
prerequisite-message-id: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
prerequisite-patch-id: 812fa5530b955946702ada5017e5707c984b68d1
prerequisite-patch-id: b0ed971c8b0f44300646ed07d6f02f247d9af2c1
prerequisite-patch-id: 2d675a7515da435bc5962f183f14b8ff2a281645
prerequisite-patch-id: 4193036311671a86afab1e1248b607508638e9a2
prerequisite-patch-id: 7b63b75b9428c8c8d88df6aa6bfcbaa43a2fa14c
prerequisite-patch-id: 69d0a042e15a36549a4d45282774e7c854d4f3a0
prerequisite-patch-id: a0bbbbd3bb16983da4c0e096c9985faa484cd938
prerequisite-patch-id: ae5aecdc99ea99b30a26ca11765463f15b7bb9fe
prerequisite-patch-id: c5ade60a7bda866f7643935fdf83ad9a091b0c0f
prerequisite-patch-id: 186a1bcd20365cd78ca1b00e132662050e7999ee
prerequisite-patch-id: 96cf2fe907afbf396118af4ec76847d72686ecf5
prerequisite-patch-id: 0dafbb3dda5256f3eab3ce0d6d13f9b58071f019
prerequisite-patch-id: 82c5839fa68af23f081b8439fe9c848433f134fd
prerequisite-patch-id: 8d408748a3918d561d5c5797a8e1a37ab7dca783
prerequisite-patch-id: d769daede8b8101ce65e4d550198cb8c76f1d6a3
prerequisite-patch-id: 4235e4cbe6bfc14d281db2bc288edb59b53e2dfa
prerequisite-patch-id: eedde903ed52bfae8661095d97bd45a506b62dc0
prerequisite-patch-id: 473cff8bb66ff90b0a84bb60f5e5f84362eb8416
prerequisite-patch-id: 2b4aa132c8c4b313ea9385c55693856328a1a88c
prerequisite-patch-id: 81487e957944afd501b3f7bca8f7f3002da9411a
prerequisite-patch-id: bcf0e31b259eb11e09c7ebfe848bc9398f85e133
prerequisite-patch-id: 29db588897edee4fc8e8dedef67250d0a2958128
prerequisite-patch-id: c1562cb70c7b0b830604f293bfe4d4d7374371a9
prerequisite-patch-id: 9ed96d7a90770a01d34f79eac26c893d63f30621
prerequisite-patch-id: f5e4d1c002d9a732eb9165ccb9d86b25c85d22da
prerequisite-patch-id: 5724229b5c3cd84cd7632f7704c27a69ee913580
prerequisite-patch-id: fcd6ad48ce4b6e3cdaad2f15b18a344387bc8728
prerequisite-patch-id: 73859451242704eb45dc1f09117cc46c7cc9758d
prerequisite-patch-id: 3688a5297a1aa0bb28c3b7db2a3f3719c46814e5
prerequisite-patch-id: 6fca610008a7e5b099ee17498a7cbbcbf8e495f3
prerequisite-patch-id: 9cfc11b9b0a2255c76ee368496e5876272d6a2c3

Best regards,
--  
Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

