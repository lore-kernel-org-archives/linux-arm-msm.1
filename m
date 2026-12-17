Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504801;
	b=PTlVUG1aAfZ4Ogjk2Z3iOSXBAHmZlusg7ykKDJAShzDuZ8e63rXzO/DQ2DR+5Z+0HBDK
	 UvSj/KeSoKVs0FBIKigeYXlhXkLpFSd75lvmwmOS0dh1QsoZeRqAbIT0ZnxirYlqkimJj
	 tvHNVKowTgACqjxqCZ0m0fEWJi83EVRKJvD3918f0u+K4OD5cNXT2HfVzukSt++T8as/u
	 +6efBohECtA/HlKDuJHDXnzOOlyv5rf+xxfZubEDjTgIya0MHC/NNsiakr+JVavsLIOVU
	 JD5goqrY7sVfWfCnzHB8WPWidXEojF1xMpMaXwsENm+X2ZQF8bPH/I2CNHhhf6+RC1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=;
	b=F1pHTUdoQK+xIptRPOzoLpifBZb2dLJObzquEyaL/NF2KQ9UOavxOLIeYM5khMhpdTKZ
	 MI04Y0tu/Qzp9U5kmSjRcTeOt8Rk3FTaBZCHZj8OXpHLPY4PsveFGRwPL46YUUmi6x4Uc
	 j8s1BOH9kGiJrDTDVj9R5+1fS+GvCrEjeBFS2NVcBRw6Vb+9Oknabn38SQdgDhr5eDuRo
	 tEvJDcdAyoKjyiECWSon0bmyMsswUewpPbl2L96uvO7h2RWOYg5+8p5lRDyd85uavSXkN
	 DGCIU/efozpwJnp9pK4kDgIIqYfkocRptQ2SmXymtbryQCNWSjOIiMrB1j2QhF9aKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khHFIUMq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Idw0QAYa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23484606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23484606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khHFIUMq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Idw0QAYa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoHAe3206897
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=; b=khHFIUMq25t6zo2G
	CTIz35/G6IlAV+JOdSXFzqFrZQoEUbULh91exnSfvfn9LOf7OSIPyBfaH1rtDihQ
	G1LOksMAOfZWgxaxgt0igmnbshItbDLMODlwNWB6UuolK8fgk5Sy9ACxZDnIVo0g
	T2u8CSr7ZgXgLT7gJnN7FKDNbCQTjX9xgssfmI3PcgnW87aPa28Qbwrx5YZ5+Xx9
	caIitJQ8BnR2o6I7KJY42Db+7chczz7HBscN2OpXkAmqlHsubvKTScbY/9Ibob+B
	XzvIo5rrG3jJMJi9FmZ/U1TqP6ZuuaUApu+piwhTjcTE42RnHQNQhMN3p6GNYGRT
	/RPW6Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygubp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so114579785a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504799; x=1798109599; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=;
        b=Idw0QAYaZEJoMLGvYr2I2+SxxakNeTfMxzs19z7SaLp/6mBhc69mPL+PsYHViTfJk3
         i2dSaKG/mzOdbXVljfe10JSBFCe2ciFgyYAFU92TJR5cx4ihR6XLC0vfQb2wNh+nD8lI
         Ew7wwQF1lH2CBAiNxPBqL/R6JZ8bRuvzbVnUukkcwc5ew47OOXDFkgZ3ZpWl2Va5JpQK
         I7K1Q6wDJNKtlQEZT06KTOJqcTGBIrlORyU3AYlCxSMuXovtowVSxuIWTfnllPiiqQdP
         lbNMnE8f5/jLFkk7M+9fegFB0qdrLdx/pQKs42/sZ5Rmg0vOGfBxohZJTMLOLVrYhbrF
         nDaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504799; x=1798109599;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=;
        b=x29xUWiCnAixpBSTc9M6XNlgHhsV+vHLtycNonQMbiaq6xs+9YVRenP9sa82R7h7Jb
         RlFv6mlVYX2QI6U0LbpxH31uRntlrl8ArP3peNYeGVokbf30d9xHfpiokwP3vJK1ErQ3
         /i7439AU858dUGb+GD1EqdQol5U7JRrqDTDZDWHlbNAt6BVc1alpEFuISA/SbkA8GHWS
         zfO2ObsievrWGee/FJYhTjdFBR7YXrwA8SZnZYZ0XFpRtur23EXV9C59cTSKnnrNBYgz
         hljRO37fLdWvFcUteoHb/zUMzqv7vqgM/2KW1uFUA5TxfxltgeSb1hdl4b0U2eeMXufJ
         DeHA==
X-Forwarded-Encrypted: i=1; AL+hErGtm7tsJwjZsYAb/Y1wEhkzpb4GhR05gZAkBJtekb+oNUiEhL0fkX8PSgQktzkrQuv0MJnbrYaP1bSGjlK/@vger.kernel.org
X-Gm-Message-State: AB4q+uHI3Klyd0vNyaZ9d0MpK9jnpd9PLPUydb8Y1px50jAeHKIjMJ4f
	bHYz5PnxsgOLpd38uuyghbg3ncirKdLLBmLfp1RMdBdh3dqjrMdJ8l5HSoBKzLw2taOC0pgXmz/
	g0mXNTP1RaQPbWc1rReREz+2XiDOPSBQ5Q1oMg0i9zNM7qW2GkCJZgxJYkC3XWC2n94EP
X-Gm-Gg: AZFdTZfzb+V1Ikqs3jYcU+X2G7fRqDl2IErkmrgeMYz9wFauJ9IQf1iPzR1r2GHf13d
	qthuILRyGKOJtGiQARWxCdtETcylOoZhZCkeF+PBr+kVlbSBjfcojSMmiCLT93wsTWASCo32GdZ
	YpAb53buotf8vDxqWx8oV1Hsq1WcYzDqtNkW85HbD/k4EeTC7UjEBCLunmi3bq8fksJU+F/1jKU
	Q9gdxo0EwovocYhZPgY/IfkuL8PuYdGW/pWHJzO7B/5/TlGGrN337st7lgzPSpoY/r0Avqpmi1f
	ULdeC0MMsNAerPKa6FSWQuZ1OrI0Vgx7XGzDXj0sgSqZXm1f8SEb8HL3SuXbVbyEflstj0GlyP1
	V9Vrpnk0lV7LyLu/4VcqmNa92wTsF5cnN8ysi5FME6Ni7ZrJ6u6Ha/oBP2q5f9t0lyl2Jv3/w0S
	vhC0O4u0TbucM8kwGSln2K6Ci+kZhGvlR1a7QGqPYwHEylfaCX6ahMnaeeXKRrZO3GVsTsOhIJA
	AVQcH0cKH2V7g==
X-Received: by 2002:a05:620a:294c:b0:949:6b0d:7309 with SMTP id af79cd13be357-94f13175cecmr216240885a.75.1797504799484;
        Thu, 17 Dec 2026 02:53:19 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:949:6b0d:7309 with SMTP id af79cd13be357-94f13175cecmr216238785a.75.1797504799009;
        Thu, 17 Dec 2026 02:53:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11236636f8f.43.2026.12.17.02.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:18 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:53:16 +0100
Subject: [PATCH RFC 1/2] media: uapi: Add an entity function for test
 pattern generators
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
Message-Id: <20261217-tpg-compliance-v1-1-847ea066ea04@oss.qualcomm.com>
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
In-Reply-To: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23bf20 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ggZ2yTkKMRUvtQh4necA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXyWE7lxd/fcRi
 pIPVhYRbJwOHut/zhm106kBbSK66sIfaC/XYkGIyF4xpZhFe4Z2W8VdvlKS0f0xtG5gWsp30SyR
 1g5yX0pO1j5XiuzXPSkFrfNqnEvgFZM=
X-Proofpoint-ORIG-GUID: 3TDSWQM6SZNt520b2GSqynbYMOwWpxH2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX2ds7kcmDF0Kz
 d1Bg/LBbVV0SachaO7/Y7FrtaZ7pSQ2yxP66gwp7c2Sb0+xpO7D3YqogbccVRqJDX6SvxMpcpEX
 rz2R/uzsvxWQ9U77roINdc6bnvepHNNQAIc/XRkPp/Aj9v7f+brXzYE00wRp0673gSDbrGmOoTL
 A2mV8OoHNjTm6txwb5J3KozNRR6IxSe/lAvbBDG6VdXkEdhSNnt7BqYVkOIpIjEOcW6G9sB6xUC
 4IQkJnt8clXAntQK28A2rJAPxQI98ZywZjKnuO3HPfXPx0lTFYrjywEcJZpFp/DmoWGFkL66LMf
 zuUjNxARJIDoKYZ6uRVNJgY8oQ92zAx+EVmkwVN5kb77ex4KMXt8eBwU7GPzf1qvA4cE9E1NID6
 zkhArl7Nk4ZyC4NDY8D6W/UA/YGtiRYPx0C1/6rMnzikDvhZbcGCt4iE4Dj0aAmzRfbnHjfGDxd
 jpGhmEgS9M21N8RsXKA==
X-Proofpoint-GUID: 3TDSWQM6SZNt520b2GSqynbYMOwWpxH2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

Several camera subsystems integrate a test pattern generator (TPG) that
feeds synthetic frames into the capture pipeline. There is no entity
function describing such a block. Drivers either leave the function
unset, which is reported as MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN and flagged
as a bug by v4l2-compliance, or use MEDIA_ENT_F_CAM_SENSOR.

Neither is right. A TPG is not a camera sensor, it may not support or
emulate sensor controls such as exposure, gain or blanking, and
userspace may want to tell it apart from a regular sensor, for instance
to decide whether it should be exposed to the user as a camera.

Add MEDIA_ENT_F_TEST_PATTERN_GEN for entities that generate test
frames and have no sink pad.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
A follow-up patch to v4l-utils is needed for v4l2-compliance and
media-ctl to recognize this new entity function. Until then,
v4l2-compliance reports it as an unknown function.
---
 Documentation/userspace-api/media/mediactl/media-types.rst | 7 +++++++
 include/uapi/linux/media.h                                 | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/Documentation/userspace-api/media/mediactl/media-types.rst b/Documentation/userspace-api/media/mediactl/media-types.rst
index 4f6d1ecf2853..b565e307a98c 100644
--- a/Documentation/userspace-api/media/mediactl/media-types.rst
+++ b/Documentation/userspace-api/media/mediactl/media-types.rst
@@ -44,6 +44,7 @@ Types and flags used to represent the media graph elements
 .. _MEDIA-ENT-F-VID-IF-BRIDGE:
 .. _MEDIA-ENT-F-DV-DECODER:
 .. _MEDIA-ENT-F-DV-ENCODER:
+.. _MEDIA-ENT-F-TEST-PATTERN-GEN:
 
 .. cssclass:: longtable
 
@@ -233,6 +234,12 @@ Types and flags used to represent the media graph elements
 	  signals) and output this to a digital video output connector such
 	  as HDMI or DisplayPort.
 
+    *  -  ``MEDIA_ENT_F_TEST_PATTERN_GEN``
+       -  Test pattern generator. An entity that generates synthetic video
+	  frames, such as color bars or other test patterns, without
+	  capturing them from an image sensor or receiving them from another
+	  entity. Must have no sink pad and at least one source pad.
+
 ..  tabularcolumns:: |p{5.5cm}|p{12.0cm}|
 
 .. _media-entity-flag:
diff --git a/include/uapi/linux/media.h b/include/uapi/linux/media.h
index 2da6ae4da003..a66fef53e0dc 100644
--- a/include/uapi/linux/media.h
+++ b/include/uapi/linux/media.h
@@ -139,6 +139,11 @@ struct media_device_info {
 #define MEDIA_ENT_F_DV_DECODER			(MEDIA_ENT_F_BASE + 0x6001)
 #define MEDIA_ENT_F_DV_ENCODER			(MEDIA_ENT_F_BASE + 0x6002)
 
+/*
+ * Test pattern generator functions
+ */
+#define MEDIA_ENT_F_TEST_PATTERN_GEN		(MEDIA_ENT_F_BASE + 0x7001)
+
 /* Entity flags */
 #define MEDIA_ENT_FL_DEFAULT			(1U << 0)
 #define MEDIA_ENT_FL_CONNECTOR			(1U << 1)

-- 
2.53.0

