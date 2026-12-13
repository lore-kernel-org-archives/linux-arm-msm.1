Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126862;
	b=PgAHhhDXKuikCa2BTxbnuw+ZAOB8POP5Jcwo454PqQS1vXfNiNukzGXlPUsolJbtLQ6R
	 3vaMtDb5j+5XCTSlFgjN+rSu71LNEMDwOdMdI6DW2GOnso9Mls6/kqznC12LhK+8xedRp
	 XDdgQHvEvuxd2EOjJijl7jn71SM6LfRclLi//SF3U1wpiTc547oNnPq2Z89UGyId5j6zM
	 HNnKNH480l0id3rWZ2jCG6kp0Fp7yCDnN9V2E1bxA46IFVi1AgJEI6oP9G8Vr748Ogwvd
	 ZnIkZIJ6UXNQIBVkX8l1aSSxXCMCdpD9UXK6bneBNv6r4uGOtx9QGxiLCAOvSEpsvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=;
	b=xrOjFJjMO64HckAx9KTlZt1jUGYdEDXfVSWSVOAES63rxnenDjyXyBvGVqnVJX9sOIXq
	 DNWkGkMGjBDyvcN6FOyI/yZng2BefzHE49shy99khp3hj+3kTTiYT3sYqB1lGplTYByY6
	 rJBsYcXnQ8FtdqwHEyec8Bz7orACX6q0srAE3RSNX2McDmnk5r4ru2YDdJH9ENddi2sO+
	 YAmwzacFwpZXpwdGacuqiEgQThgYNtn5yfRszQpLY3DLB1hEhnlWRaVRZX4SVdbvxMiuG
	 /znQGcwak2BEzwOsh7IJra1lVPrNWamksSRS73vxubmWoScjqSo/RfDH5e7U7Iqdg9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lgX/uJL8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tj5jmeQY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF6F606A336
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF6F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgX/uJL8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tj5jmeQY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaRlF3860070
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=; b=lgX/uJL8WM11SHCB
	ZmmJIi/qluFnRCEtn32Hh0h19GFN1cdD6zv2kUTBKzBCszUB6EiLzwHtfhpVuhV6
	dD4sgaeOPNPX8M0B2Ztj5aS88hkHzUad390E63MM2DaqUje9pop0LJ0eiJ4TtF2J
	KyHqCn7T3F4uVCYO9oTIysnY96u1r7Rs2Mw/ATePw026Tz7DRoj6DNS9Mv1h2Yyc
	XMbR0gNXUf098Nvu+Aq5Tg5etceIW+KUtBKw6BSmGG4/yO8/pxXg8hBhaFyCr0dM
	HO5edMYAkqUBdqhQ+J6TiMcGzakmFvKanNAg3qJibyJZR/TQ4Qc6M2EAd+o7kwQ1
	R02xLQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9svn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eae7c48b3so10448571cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126860; x=1797731660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=;
        b=Tj5jmeQY9ibBQ+8+chRF1gKaOMPT0HvsDCVkFInqqdGnVMshjtpIg8OatXuYRywSXa
         WgsTZghnIBPXgjbhc/SJTRwb+g4OtuhW+qBYyn1fWgUaSiZ4hlhdDBlF1iZTMdyn3lCp
         qaRtWLmQaIkhe19HLoM7aYbYwbi74D18VuMW1P1pMiNvrU4XqEOie2eZk+mqM6xho48v
         APHRpLuziVqBme/uYOYUezGoEf91JBPfglyP+13wzUXJyg1mdEVqlvFRHBCOVVw/vpxl
         2M6o9NNqLXuRbXGuAYwGIh2qttmrQD4ls51GD/NiXyLGyPzAj4HgcEjt4v9gca1PXa6x
         Md9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126860; x=1797731660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=;
        b=norC/F0gntbVxXH4h9mtTjlFHpweWf32ccy8P5zinWdfmuA12NIwmDiYuTXSG+CnVz
         W7hTU8zDuP2WQpaGR+tHCHwC6b2oV5ObnUS9IjbLS3uoeopzYZ/86bgx39RPBXBBnMnn
         TjKN3Ea30INxqjBxmlfEDOzM1ycf8UA0hZUp/La+hJuhPm7VEgHMvqS/n6LKQMJ0GxWa
         y1gwJoL3PwGD1X+Z5HevLQfIFY8cSIW/w5MfC8cj5423LMQ7UlOwzwvjoOEFRjwqmaO5
         Duf0WpojHsgzauqbTJGiRl7tb3HXsRQ1/aSRH8jezJc16dowmY1+yfJ0BJhXGSW9AmAd
         SxcQ==
X-Forwarded-Encrypted: i=1; AL+hErHH9kY74W+9U0OOCf0z7G/E5mfZ2VQK74O2kD0P7LLjMrSjRmdZeOyihtRXoPOndT0DkETDbbTq4EGsN9rB@vger.kernel.org
X-Gm-Message-State: APuU4Z/4uh5f0gEuHTVXucoWGaZNADLQJmUsRjU/BhX082XQjVy4Jsnk
	c9l+et/2dfZLyIsmeAFcjjBWPWGDOeg33kGs6ZAsb1fmGs2Ywpermtf8+eAnCNVmPfishf/TQ8Z
	YRo4S9b0OOc2auwjir7EET62CRp6xMbMSesWzQgxItvuzeGLQC+Lc+FwUwOyJY5WP6UYr
X-Gm-Gg: AZFdTZeAO9w1QVYP2nN3ofjJz8IhzKwjB+++U3TBKFBJvpvaGoOp/C68EXAhmvaUUS6
	3hfO2GO9r0MGF+3Zyoue7xpFPZZWNjg/fPHXKvAI8WstHuPtg0J8nYVuK4urQpUe2XqBBTAnaEv
	Q7gbfQZxgu+nKCCaR0xCDrwBSegm7aCD2we3BJPMr4iLYhwVV8Naznp8ZQNn13yBD82QZdW8A4p
	L8DjmVtDg6K1pZN1atR0Z6889DORwHdR+2nlLG20ozKJWwpRHbg0vi1qWrAq8cRGMDSSBWbVCZR
	Fe6n/TDB6LPbH0rH2AIks0xzqQwuO7HPDdYLgj/oVrRSGy17tLneRSRLfg3+qsu0fY0sml4NdNh
	mxhJ1o+p4Y+6LHpXncUV/OUiG0Z6F6oaSv0wOt2bhOyHW9YtYd+mpm1lw0LJrEmqvCXPVdWWSbZ
	DML3fKoNehdfiwlQy+4WHbFlTBml7UaAXJHF9KUHlGvyG/aIYXYOcOZxzmKSKkLg==
X-Received: by 2002:ac8:5d07:0:b0:55c:e3fe:1638 with SMTP id d75a77b69052e-55eab59c444mr45631731cf.38.1797126860023;
        Sat, 12 Dec 2026 17:54:20 -0800 (PST)
X-Received: by 2002:ac8:5d07:0:b0:55c:e3fe:1638 with SMTP id d75a77b69052e-55eab59c444mr45631461cf.38.1797126859579;
        Sat, 12 Dec 2026 17:54:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:56 +0200
Subject: [PATCH v3 03/15] media: iris: default the Gen1 encoder level to a
 usable value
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
Message-Id: <20261213-iris-vp8-v3-3-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2873;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RyvtxSXjAVCg6UjUr6yfljWbbHvldZ5ZaWjkfL7nPtY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq18g5YC9n809dLNwA8+CegwFnSitQOJ8HyK
 CCOp+ppLOOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tQAKCRCLPIo+Aiko
 1bsZB/9HZE7NDFF+g7zxIqL+F7Kf1PxY6iDkurDyn69skmF+K2fDvBKUfEGEoeRp18YO5HgG+j7
 YxJeZiYhgcIg8ILNTf+OgsIN8srOn4ObtbbQ2GUyWiygXZo9E7MYsQ3/xgR+JJHweUfNjqCmTiN
 4FB+USeistXWQ+xDHWc15PJ7LBM/wZN6kmssEokbl2jYEc+p1+0b9R6iFslRRcHSGba9CmW/nIf
 oaO137e4epHB/SRgOHvdSiCbFMHQl4z6KqYUuWU3xqHhEHrXr4eMAvkY01xm0o+KDGK7queuL0v
 5MGo1Om2m1dsF3XqQoq3DJv8+MeT0dRH4mkiwU07ab9V5jJv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX1OPzUh5WykwP
 SCOwxx8YBphy0/L/xMLyd9AIdm4jyGXoUIDBd5AiXWsGn+IjXgWjm5/qtFaOM6ibJjRnuhPAXJW
 ObOduUHShwgELZI4ub3vECHYx3P1hWJpGHM7W25hIQUEyLqXxyj9Jm69kfFG/atUF5+r1HdcGLT
 bKfveBpbMnYyMsdwT3YtausG5DcWPDpMmhSZUqg/dOqD3TIkifiDgGRfS/MTwCIkVTDWvl9dTLy
 9FdA+f0uoSAd8L6YGxP2A+zajD7ldzYguj8v3+wRb5W83331/e0Hhdd1Xm1+/eOHvcCItWUzCtj
 Ya3RiMMNiN3L0FKeSmVd8vmDuGGmYQDcv7c0M2lZh099kELnbtIkZtGKxTqd3rng6tDBQt9t3KR
 Zn/0hX91dlO+mfcPXFt/1VTwsVcQ113SM+kNx+jz0/6URQB2LE5Y/Y3P4+juw4COGsBpVOHX+eb
 D1qcRtjo7f0TPfMTWpA==
X-Proofpoint-ORIG-GUID: 2K2TGmovUKmugvoPZbr0K7mMLQirH3Zb
X-Proofpoint-GUID: 2K2TGmovUKmugvoPZbr0K7mMLQirH3Zb
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfacc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=jFFAhm7mRXDX04LRVPcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX3uDminCgSs6F
 tPjsfgsx/g2vhy5c2iFK//LIw+TYS8+zuPFHed0YpOAIzUB9c+SBbS6qJKCfcGrt8FMjhh4nvze
 q5YnFKPhs/+6YlISXZThvYijtLeL854=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 encoder H.264 and HEVC level controls default to level 1. Now
that the level is translated to its HFI value, unless userspace sets the
level, every Gen1 stream is encoded as level 1, which only allows tiny
frames (176x144 for H.264): a 1280x720 stream claims a level it exceeds
many times over, which strict decoders may refuse.

Default the level to the highest one the core is meant for, as the
Gen2 platforms do: 5.1 for SM8250-class cores, 4.2 (H.264) and 4.1
(HEVC) for AR50_LITE.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 1f87cef986ef..c377ae1f84db 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -89,7 +89,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_1),
-		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_5_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -111,7 +111,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2),
-		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -512,7 +512,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
-		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -528,7 +528,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
-		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,

-- 
2.47.3

