Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595001;
	b=yEEEUoSm9CSaiQrvSvDeBQQruWlcmwty3OdsaBLstMwEvSsB4eVfp01tkGOepq6cBJnF
	 s6FqT/qUWLdqaYxQ1tcqHDDR0iWSdbT18svZSlrbUSH3FSXQNBUW4p+YyDqalrVTHmoBD
	 vLwVnR2c0ZFEcb3TEJdwOZJQ8v79eNssKc+w85oeMJ7m6HNEkJdoZCAJ/0hmoi30+kvp0
	 bvtqee5J+HBt3uwvZmZkQrV41hHKnx8w9eWfqWEakGHfmQnJ75GCnsVsRDB/m1EqXFUm2
	 VxczSTHiLOq+o+LzbZ17o0YjOzlI1KfwtxuBMXqNMd0B+S0iH2MW71BURz+OMoeq5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
	b=bwGkhpwjq2GOzula/GZpFZouTher4yQcoWkdaG6iv1XEeV7jbSXTWRMCUI9duA2nUtsF
	 JIr8zIvCNMKcKr4hQwScvAJFrTTC53Jb5qGY+G5c5g7o/2wWkAq40OXRxfhEX0MbuWmbR
	 jCTpeh4gePbWDTpw/kzK+qTZn2V5iNuklzkqkTbgkTfAt5VDRcC2fkdM630myhDKHAgVj
	 yWbpbZ3xmiQ0OXMOJu3inARMM3I6pN4uqREc8mCRh4VzhFjUfP9gV+hPyoLgeQvwLllhA
	 girBfwVqX2/VzriP8z2QB9Jn+YFrxcSHxWI4MSbl95lF/acBvBlkOxrnLjCwyw+2QUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmGG1qa3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1a9QUcQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC658606C36C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC658606C36C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmGG1qa3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1a9QUcQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfeq3471343
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=; b=XmGG1qa3Fa567I2E
	Z7mw9+xhWTlrPHHWM/Xr4Qazq5rwiy1iJXPFkaaNSee8eMvv52Lmd1zVjPjmUWJ5
	U+fe3EvOPhFtP0q0lplr/6ITyzPYrDycz90XvPoR5Y2nSZBfpfwYd5IJ1ME4ryM6
	srzK58ZVYWuBsI96gjZ9KVaYUcM9UpjGNHYo61vGicc3rwimLDDx1oHRSoMGEsLh
	wM7gH9Yvpm6gedEwIiphuCIa+C82YuaIqlnAgONjqgh5AcDbZ8Eq4yGyXQkVUSgr
	w8oRzG6jwdR6D3FuSCqE/DLsADLh7R+a74fuYQWD0fhYFYuD3aZU5P1gfIcaVHpc
	g5WOXw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9tgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so334288485a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594999; x=1798199799; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
        b=f1a9QUcQ8WRG83isM5X4uYiFIhWIEyr+5ijsl+BRgyR17OzPz2j0p1AQErDGeLPZU5
         xD6GL1md8S8CT0Z2bCZnC4zZr/hF/mIrcAeJe9SDhVFLA+ew60aD7loYlefteiaP5SVl
         jHlfco+IktbjrtCPxWuEeT/lOx63E0ARRiIlh4CSq7x7SDqEqQ0Fet1IfTIWHIRX70h8
         sQVieNRL/1evC+1boUyIfDZFZjMyjx4utoyGs84xI7A4/3UcXwl1inBMbfuyz0KjoHci
         WRh362HcJIv8MXlbFDCtgrA4RbbYQod8xg6R8deDn9LkoDB4Mk8kpGwWuduJngXfF87M
         H4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594999; x=1798199799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
        b=aMV2oyb+OxtbwHXKOv04esGEDycX0UL04/sGRbcXJnMIoD+/A8x8VMTbxNzsZPY6ie
         3dfNnmpAbjetg3TGy9KhUSAmL3oG7Vg84ogwU5gpE/aOa7TELqvUsOIOU7MYVL+phBmz
         C4SL0qa0vtVRqJIOzhTcaCuiKcvjZnVB3WuLouT4YQaQdwBuLitqDvqeCLYvmPIDn/F8
         FZwUutTUMISCt4DwV2C+DY97jWHMLGwW5toGlJd5bCWfbqAE9h+59ihbITqRgQyMXRR5
         oY7KBBPcxg1+30F6YThl8nP6j+Due6w3acG4YP2BFTRqAdg+QXrv9RIKGV8YuxyOKMtX
         asJQ==
X-Forwarded-Encrypted: i=1; AL+hErHL2/uvO1eP6JFPvabptpi/sxhGC98HqHHE3eEn5GEa77C2rMINVwFyp8jENKBdwPrqPrknuSgY61MCJCOF@vger.kernel.org
X-Gm-Message-State: AB4q+uGhBEcf9KPeUx6iAljpfbSNYhVoKo+UE6EuJG+QQPaGZRcYEFCa
	HVgVM2w+q/Nvv72RCmYjdD1etTZgUH2hCVAhJmGhL8pQ8drTU/FPdFwFo/Uxl+v0KZPp1jyHd/2
	S63+8ur0Zif5WQA0CbEXw/l9uXHoWVIFh2tEpa17AjptvgHAW/C2KVmRcZfJYMyLVG56q5TTA+h
	Ce
X-Gm-Gg: AZFdTZf7jSI7QjOAgnbleWTwbh3ne4jeOSTcee3oC1sG2JDZosSXAYPtedYoSzr3PGw
	FFHqeyTiMyLzCw3rlc5CFxRjuL+urifa8ciVryNkuRGbpYCGzVG99rlCiHgtiXPr26N4VZ/LqyW
	jCe/1Z/LqHiiCTX+fjEXqFWVnJYqCtW1fN1bTbTxDU+ddG3Rx47uJXAE8K89aOgD5+msnPKMIbP
	bIGJRhkB7xVAncgURDMTteV8XHU68Kt0FXcD9mR8x4H3kgKPCfzMnRuGFjTyIB//hUfRCmJDVQ7
	b5+1AckjB7+zrIuvnVNkODRbrOToPgUb34yTwJxdQ1B9df3hlETOI7kr+Db1q6c8UaqfDLTqxj4
	SKXhoZUZMLTo62Xv/yMrnkOz3iOqphkAM7HVx6thZT6sTF7kzPRzO939J+QDBEykbjEDJzqvJEq
	Xb1DxknCdwA01w+1yukbWt8HBPnund1+07E/WG81SNbs03I2IiydrnDIYvsEM7wPVzxeMHxTp9
X-Received: by 2002:a05:620a:40c6:b0:949:3365:7402 with SMTP id af79cd13be357-94f11149d91mr966975085a.17.1797594999023;
        Fri, 18 Dec 2026 03:56:39 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:949:3365:7402 with SMTP id af79cd13be357-94f11149d91mr966972985a.17.1797594998483;
        Fri, 18 Dec 2026 03:56:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:49 +0200
Subject: [PATCH v2 26/26] media: iris: decode streams down to 96x96 on
 AR50LT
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
Message-Id: <20261218-iris-gen1-fixes-v2-26-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5329;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+3xgHhi4PxASilANLXbhwSkhdtwKJuSqPtjk5ZxUp1k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8+YfAwRPkFr9POwpMiW6lAhb9ESX4pnNALb
 Q9gEFnWT4+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPgAKCRCLPIo+Aiko
 1Rd1B/4jTVuzOEdV2dR0BX5q0GN1X8PIn76n2AuS96I3+P0i+KVaJ1zr/CPGmng3SqWklEg8s/3
 cImugzBNibRbMdO7fFoLqQRuNsm6YNPhJbSUN6Ph36CGcpUJfgDc+NVKqY32NDFzd41URMeC05G
 TzNoAYty76A11rToKm6HBAmKbV3uKZcp2wLtdcAyjThj0XE3fPwBvp0jKcZPM1oZ8kS5ghscqrv
 FicaO64Q2/h7EjXYoD71IWZmCtXF1xCX9IlTPvw6Ks9mlfeDm6vORg+YIVtwq9NtaBJ6NZqBPyI
 FbW1bvk5Nr/aczIGDJx20CjHXmn4lfjSK/uie3sbwWI7JTNR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXxTMl1K3vvQW5
 ERuAHPCMKmHVKWDoVB3z2K+airhqzNuROzlfHphn8LyjsRGAHqUWId2YcgWY4cSE/aFP1Dz6zJ2
 UAiUoKcs3s66KQtlvGPGsnlHac7PDJk=
X-Proofpoint-GUID: jNX01I0wne_Sd7uuiZVw3TIGZT-RbyAS
X-Proofpoint-ORIG-GUID: jNX01I0wne_Sd7uuiZVw3TIGZT-RbyAS
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251f78 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=XtCv2XaKaBfMw8MkulwA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1GOAPtK+0KZR
 mW7YlckAyLdc6hTziRiN7m1A5gcRGqrYWcAjT6b7ZZMOh0z5gGvcccyJOoHmCf0y9N/YNxbOm25
 Nf2KyPFz06G+Z0jbeuDqSYGdg5rSK3xEkUafk8JrxO2vdMFuMz+hfqFB+/H5/yOUGPMi++eaoLp
 K+4s9wG0DghL+XvWpfuXwiEhRryNbDkZd1ZeFtJpEa6CfMvuTeCAhqAGOFAj4w7dUdiO8UMuXs0
 +sk0g0Wz1iqclGNtVh4VnCRi9TTN4xwGflQRMciOSr12fBK7I6hqEBbmpWbhzZ/dyZxL7CLsHxZ
 C8tTuJKxRiqkVsx5/oZvwHZPmDcMttgOXnsLBEVpIEYdOlfmIj/NuI7/5pR2az2osDrG7b1cFtC
 jnbyREUg6qVyHoIMr1+1jA1Cek7xRoNClaD+WBKg9WuWLnSntoQsaYsCqLd08Qrc6nxcGfO/vPi
 HbhcrpFuRTuHwQoiv+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

iris refuses to decode anything smaller than 128x128 on AR50LT, but the
decoder handles smaller streams: the vendor driver allows 96x96 for
decoding on this SoC, and H.264, HEVC and VP9 streams down to 96x96
decode correctly with both the Gen1 and the Gen2 firmware.

The encoder can't follow, as the Gen1 firmware fails to encode anything
narrower than 128 pixels. Add an optional decoder-only minimum frame
size and use it for AR50LT.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_platform_common.h     |  2 ++
 drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c |  2 ++
 drivers/media/platform/qcom/iris/iris_utils.c               | 13 +++++++++++++
 drivers/media/platform/qcom/iris/iris_utils.h               |  1 +
 drivers/media/platform/qcom/iris/iris_vb2.c                 |  3 +--
 drivers/media/platform/qcom/iris/iris_vidc.c                |  3 +--
 6 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..f8d25dac7fb7 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -117,6 +117,8 @@ struct platform_inst_caps {
 	u32 max_frame_width;
 	u32 min_frame_height;
 	u32 max_frame_height;
+	u32 min_dec_frame_width;
+	u32 min_dec_frame_height;
 	u32 max_mbpf;
 	u32 mb_cycles_vsp;
 	u32 mb_cycles_vpp;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
index 43460b82ae77..7498c4049f68 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
@@ -75,6 +75,8 @@ static struct platform_inst_caps platform_inst_cap_ar50lt = {
 	.max_frame_width = 1920,
 	.min_frame_height = 128,
 	.max_frame_height = 1920,
+	.min_dec_frame_width = 96,
+	.min_dec_frame_height = 96,
 	.max_mbpf = (1920 * 1088) / 256,
 	.mb_cycles_vpp = 440,
 	.mb_cycles_fw = 733003,
diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index e775e3ebf59e..5c070ab9b30b 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -32,6 +32,19 @@ int iris_get_mbpf(struct iris_inst *inst)
 	return NUM_MBS_PER_FRAME(height, width);
 }
 
+void iris_get_min_frame_size(struct iris_inst *inst, u32 *width, u32 *height)
+{
+	const struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
+
+	*width = caps->min_frame_width;
+	*height = caps->min_frame_height;
+
+	if (inst->domain == DECODER && caps->min_dec_frame_width) {
+		*width = caps->min_dec_frame_width;
+		*height = caps->min_dec_frame_height;
+	}
+}
+
 bool iris_split_mode_enabled(struct iris_inst *inst)
 {
 	return inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_NV12 ||
diff --git a/drivers/media/platform/qcom/iris/iris_utils.h b/drivers/media/platform/qcom/iris/iris_utils.h
index be23acc0e848..b6e61e7c9758 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.h
+++ b/drivers/media/platform/qcom/iris/iris_utils.h
@@ -44,6 +44,7 @@ static inline enum iris_buffer_type iris_v4l2_type_to_driver(u32 type)
 bool iris_res_is_less_than(u32 width, u32 height,
 			   u32 ref_width, u32 ref_height);
 int iris_get_mbpf(struct iris_inst *inst);
+void iris_get_min_frame_size(struct iris_inst *inst, u32 *width, u32 *height);
 bool iris_split_mode_enabled(struct iris_inst *inst);
 bool iris_fmt_is_8bit(u32 pixelformat);
 bool iris_fmt_is_10bit(u32 pixelformat);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 16402938aae0..c76c5b1be74b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -37,9 +37,8 @@ static int iris_check_resolution_supported(struct iris_inst *inst)
 	width = inst->fmt_src->fmt.pix_mp.width;
 	height = inst->fmt_src->fmt.pix_mp.height;
 
-	min_width = caps->min_frame_width;
+	iris_get_min_frame_size(inst, &min_width, &min_height);
 	max_width = caps->max_frame_width;
-	min_height = caps->min_frame_height;
 	max_height = caps->max_frame_height;
 
 	if (!(min_width <= width && width <= max_width) ||
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index b15bc7e5ca55..c839891a17af 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -394,10 +394,9 @@ static int iris_enum_framesizes(struct file *filp, void *fh,
 	caps = inst->core->iris_platform_data->inst_caps;
 
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
-	fsize->stepwise.min_width = caps->min_frame_width;
+	iris_get_min_frame_size(inst, &fsize->stepwise.min_width, &fsize->stepwise.min_height);
 	fsize->stepwise.max_width = caps->max_frame_width;
 	fsize->stepwise.step_width = STEP_WIDTH;
-	fsize->stepwise.min_height = caps->min_frame_height;
 	fsize->stepwise.max_height = caps->max_frame_height;
 	fsize->stepwise.step_height = STEP_HEIGHT;
 

-- 
2.47.3

