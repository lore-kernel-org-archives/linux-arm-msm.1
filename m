Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533442;
	b=qlno39exAl5iKW/whoeSHQIwrcvytzJ8Zv+Nu5rO9SGQ7VRsOx3lOd/co1Xev14gs/aU
	 qRaXOJzY61TR/Zrq5Yxk5WRGkKyIzKNPa12LME88PPZyM9OH3z+KaBkfXHQHBv7vKO1a7
	 M8CrMuKzFGqeFu8zSGVJzdBKBBj7S6KqC19SXPeFngzYtDgGXRX5y6mfbQvJJh9YAE4V5
	 1V+16GECZT/OOSmGvZ7oAgZzkFAAwOMEIBEAWY7YjvaNUD9DmVwOVqA0KT7hd/gB7j3fw
	 1+8Lo+qqmnXNhnzPgGYigmfxeZ7wXo04KTCubysBEX+VvLcALODX28db4WepMIAQSXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
	b=AjHWXiGSjMsExDETJK65N658h+ji8AifqOu4V+1+ynBDuqUeLY9RD7FcpQytFPGFJ92z
	 hC1kOrvKybCBiVaRP43FFhYpqb7Avnv/PPDkV7qDHOPvCTLlFDsEJ8VJK75Z9VEt/iH4/
	 48vRqdtFvPLB1OceZ0z8nrBrBO5eTjuz9RvVMUot5m2nKf8BwhhCVT6PmHb18isRtkByY
	 dPlgZV49Z+6YBskyUs0jnqLQcD43Sq719f0bQv86KdUJNYLbekldT0WfMu9iDJJbxpJmu
	 b1X4V5ahLU3aWwL00ihhKB10dU1t4/O0iY2HiK12kOzU7DpA4wBfn364Bp6Qa5Zrtwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40B0606B945
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40B0606B945
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8R9D2100925
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4C1Yxe2+1rm
	ESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=; b=kOEByb7ftef5r5wwfoxm6exY9ml
	vUmxrJKeQvGji9RwZz6xcEE+sDUZEvAOxucl/+cSGzUoB+NIy64ePoVfHNwaQ+Co
	1tOmH3HwYO+S7G84rRLmipEIk9SvHGfwDI/0r4ZAjMGagET11RE1bzxjJOZK+zih
	gXrB5AMxC+GgVgiwwy2VeXJsH5UulANBLiyKIpy+04NaBQVmGKySCKfXmEKSQ9eE
	Bwc9oRxe7GWoI13QquAZMoBMyPLQYP1TKbldYCyEPjwpirwF1VC7FhvSeV373y1L
	SXGfUCodgGz6MaGXYjYI/+HJp+IWDrQMV+Mifoc/tMu569lhpFIY4fA1nvA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvejbrg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f400b34631so13619475ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533440; x=1798138240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=E0tbDycFTeqLrG50R2LW6Q9ZPrY8/HbhzVwqKaALjF6E44gtqzcDPu68rImM1bW0Tj
         Sel9BBZLAYzlOJn4z1krrgDnPtGW2OATInbAeX/t3INZgmZNs9W0FJ46tSDCljMONdDz
         VSrg2d6/BwDNWZKlpfhHS+syBX6vOch9iuLxRDppMqgefaS95hD1+lM5QdEUYw934+34
         Aqs1hSXzlfnQKpn64x1KXBEOG1a16r4ZTiae0VVaj/jr8bFhvFweMTpfPZFYZJ3RWcCs
         hsScbM9jjmj7yl5TtyHeQHvg6MTpmPBDDpRIv0cyKFoyyXn2wWiK6bktlQhf2lpvDVZy
         xD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533440; x=1798138240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=DGJx+ihWx5Izi0vw0XirMZpFDbY2ujOe1czwnZsS45d6mR/usHz1la20Ygv+USUZke
         nrNj0jvdmywizYcV5NnJhngYLwKWzRTZgAoyQ0yLEYViR20lfDkmyJHpYcAz3zWwdYdq
         dPif92HRot++fgIgdo+D6DyOCIbpKRIKe5WXt/QX9MqZm/1mD6E/PIssuO0e/9a3kzYK
         eMsO5Qp1v6ktAUo7g4+pmVxu5du9fvvhibgpRtvAjj7aq/SGtf0sZcYsWqdFrKy5l+bB
         x5VMVEqwIizs65XXh6Nv4IVRXSHDhdHYbyIymb1u2ShMLsMr4h217knuq67hw3zH0/Mx
         5alQ==
X-Forwarded-Encrypted: i=1; AL+hErEvjDcUOhXXN4unD1yl9Dsvw8xGc8Rlc3S/hpIKpccmNR5uWO35dnFHIoApM2yk4Vl1XNqqWyaLklovBEDK@vger.kernel.org
X-Gm-Message-State: AB4q+uE8gVJLfWwfKDgGqfX5gq7lrAkw53jZDn0WyOFNlNVUNAJ0Ydrs
	7wKY78OSTLs4cYjMwCgXLA2x5lbVpV5WHH75moK7+WB0ht88Q2dNWdByV1waWFIq2ukxn70Em3F
	2Cw0L//n4AzLgR25MfenS2tMtivgoqYdQabxY+SjSdJNXQE/Ly8Advey4BcooYNdG7WmMh6meaD
	1F
X-Gm-Gg: AZFdTZdsYhaW/x+9MVU4NEtPMSVVmgvEJwTRJ5HCmGWTdHAdbQEK85zuOTRmwXNGCHs
	/9BpjA0D7oRu2/zM6S1ljKiVyPxsdVA6rvMoyrSK7fz0brH3sN0W5awU9gXG2nedhg3JAWFRYCX
	SEi5x3kUjqPFnfxh8Sz/ml5ASkZHjcoC9dbNWH2G0itiKKGn6seR1NmbkRTQmZK133J4tOqm6AF
	KjkREPcStvRHZnuMVIyfMT2Fod5GD0iRScozCDgqncziOTIa45LNP+e7wUKAOy33JpdunicbwxL
	kUAAPuYSIpR9ENIaIF3xoKK3aCszCWQNenAzlQ+kyWwSuBmyD447g1Fa3TleGVDkvnmmQnn1Xfu
	UQLAlbhMEeiXCWCUKNcbI7Efn/CNRhrEuAN2XHTlYwqVS+zckXxgA2IGiHfz/dU1jUia4oLX6Mw
	7DpRFRsWJxPbwo
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613685ad.19.1797533440440;
        Thu, 17 Dec 2026 10:50:40 -0800 (PST)
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613565ad.19.1797533439986;
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 36/36] arm64: defconfig: Enable Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:24 +0530
Message-ID: <20261217184700.2460913-37-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX7rsjUhbpGzIv
 0GKIApUAaS6SDw8SoxOOj9XIMdVXzCrQUZc/u7EIrpa+UN6dY+zQnYnrb9IHUoDBnA7ZNeQYdVd
 5ZgUXtABVZcKOpEL2GHkKQvdAic+/qI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX5totfiwW5hxd
 w39C1x2NkgwazWhIUv3rtZie4CAQRlXB3Y8VOb9okYt0yvZy81YqgU6fX84F7Sy4rv3YfDgLHnN
 Ommj+SHt915TFO2d5ByEaNlVt37IRfz/nj0u6+5OOAx2A5afkFCgUAndMeRevDOCOuC/V9WiTJG
 tck+OThDJNye0f+0OsYfgbUsfsHC/9/Ne9kChiBvYCSLmZZAcCFNpqpKRvU2gmZnNK2ucz4Pnf1
 duuyIFAfuUo30xepVypoXBV9/MNBBpkw5BxbMBXvc6Ex6TqkDem0ggXjXv2GV2Pw4Za0wMZyBZR
 rsuSUHtlwo+93m2bZwbD8mzuomIEZnuk/U7XVrxLzDv2t1W/zMbJn4CnwWsf+LXk4BvxGd1R2ZG
 46AkIfX2Cn9xaaVuE/HI1L1w3EeLVhBAQHUiX3D6mpASHQxJjgM371evD1ecJuj/P3logDAC4ce
 vJjflchtEujr8fr2a7g==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b242f01 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=e-Ul9oxPhIZJ2wh5TQEA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: Pj0HMtDxUtQJU39KP-oo8vpCVaKL6d0t
X-Proofpoint-ORIG-GUID: Pj0HMtDxUtQJU39KP-oo8vpCVaKL6d0t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170075

Enable the driver for the AV1E hardware AV1 encoder found on Qualcomm
Glymur SoCs, used on the Glymur CRD. The AV1E clock controller it needs
is already enabled by default on ARCH_QCOM.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..543e3585de60 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -941,6 +941,7 @@ CONFIG_VIDEO_IMX_MIPI_CSIS=m
 CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
+CONFIG_VIDEO_QCOM_AV1E=m
 CONFIG_VIDEO_QCOM_CAMSS=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
-- 
2.43.0

