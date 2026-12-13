Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126865;
	b=5Xa3IDzMK5BrXxC8Zbmq+hgHDhYAXhir9Bq9WSqMUcXj8iMpcHf1EIVjpX/ixMpV21KF
	 GTNtolBzDk+Dfggrs4oUzVet3GXC3om21weomGlmBHsoNT8+bYW0l8yNAd2Kc00uQPWP3
	 gtn00FQ6zNHbXxRSfJLkfx7VXZzN8Jd0AUyx6ewoIVhYm64PKfFkkPdew56w3GPokN+fC
	 s/HTlLdf/Jmn+BN3UygujXjrgVR0ygkHc0qr/6Yf62AMCRzfUrO9ilyiuXT7u8aKGsWja
	 IrZ4/mMU/K62dxI/CFzF57gor7UVYD/b0JftuXK6sEmRmkF/i4ZjolXtftXsUSyNR0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
	b=tZzVxGdwEtXz/cVDGqzip1QCqZWwr5QOsdbA5ZgELAXNRVdUuqgSwY36S1y2oSRXTWwV
	 B2F0GgDlFVqn9lfJ4K21FLgePE+u09TQVi4DfJhPJF7pAj8heQvGSetMEX0HsCAJiO+vm
	 A00V/6GWL/RDLtR4HT+tzSV0eiqhP6RUKWP6NLw5lc2es4tAhpbAfE2E2Ezw3zF3386KJ
	 INjv17+rMVOy7e0WwxKe8dTbT8nmDuYbApDwTpwWLWIB9gKE3zD2tdTKcU/fKEcHGXkB/
	 rLOPZnby1Y3+u+QRPj3NsuX5UnQQGVtFLaEVUAm8DN545qkz0YaNBD1Oee/ytfj7y/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Slcccjbo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5Bev+ee;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1541B606A68B
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1541B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Slcccjbo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5Bev+ee
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIxfck1707459
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=; b=SlcccjbooaRmS89+
	SidoAO0fRcSgyVC4sWVV9jhNMKw/j0UEaUhIvR0/3UDFFkcZBMHODAWqAW6ySzJq
	vdz2dJqaWf+iKqlOwt6e+QpP8ueS43dGR2v6Jvuy6rYlkKjCKd8QsrXxpFsJRSNr
	dKb+FF/y4s57qcwZhRebcVfGeZChQacnGtywEPYrbTFeSJEyS1hHi3MnzXnZowCb
	AvOAPaxUBFaI73HE9W9J70Un8VeGGVObeWorIB7UvIsB2QP2T6FP3sl6UYhispUi
	zAVuWgckD0t+N18EioDGb09COwWXIqhGYLmTWULgRKDyFZI29lOS6lXokQgtZyO3
	5JcBpw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61sxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e8d663d7aso70125351cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126863; x=1797731663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=K5Bev+eeH72+1whugpA2zFoqIBsljUdY09ymvc4t/gKVd/gbbgia6XlgDX8ojH7fqn
         o3Spx0t4eZhHW89pdIVrRmvcFk/WnJUcyAR955TKvRLdED4Zn2ulcMolM6PDuJ5EYQnC
         jk5uhQMVeYEQ0swQBbnycvt51JaI3yeYI0lc2fWMz49Kp5POCUlXa9bmqunPWRIvpwbg
         +JEr43JcRAbSE8FCfi6gV7UhXTmsPHgK5SKOxXkYFWjYW4qOtsLADTODbWY8YQA/njYP
         GRnMHaEb10uPEFgBg7weouxxH8JNKkcP2KqHFu3cFjjUn8yVZyIEkMgDfw4NiSxKFLDn
         MCXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126863; x=1797731663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=nZWMeiALzloRHlWpRwBIw4YHcxOdzcBq8H69203x+kY+bMzEp25Ncu13r11gSYwePs
         xnSIYFFm1DGPAvwaeCIo46yXJ7r/jZMTm3dbnKgJ5wEtjWpXvPt//UEfFNtOCZCE33jG
         x5FnMHv83pi8YN8XK1Wp6iZwRKFnXJKSE3+5Ylodk41JQyXlNAyKfR6cCLpan9VJT+Ol
         GIDnwU8RhGJsQQiO0KaWMk3EJGsbZFWIwUxMOGJMEsD6tFW+pCDY052EP7FuiBXMDpxe
         4/NIoXi73v2Gmw20OQIAHpS27x90eQp11K/0TpxPiygzvvd1SJDEbuOI+NWymHuuMS7X
         cGvg==
X-Forwarded-Encrypted: i=1; AL+hErH/05ujhEOORu7vn4elXG68ETt/CK1rGn9BjmByWLrV/WLBh+guK3vdTqLrmiymG7HxXXO/nF/g2H2BFcVf@vger.kernel.org
X-Gm-Message-State: APuU4Z/VbAPOMoHRvgXsI80HOxsyLdALLy19iERRFqRpjjpMoIgsYmbF
	wrCRoci2H7OnYQHgRWuqTkbTL0ZMnRcMA0V8vtgoEL6vr09kDmus97tJJ4ihfWveExmIrD5OW/r
	bUAbaQNyIF6RpAZKQSIew8rQddlpHypJE68SkCVaXb4m9y5If13jvBTYC27OBQ7O+/KEg
X-Gm-Gg: AZFdTZcG15WhuZo7mZhPU9GHVOpumXEWvRmwGQnfsMijaG1jb7hdx4HUV+zHGsI96/c
	CVXfxi7MHJ8T4dJJgwMKtEd9QoEpPKPbQW2EFD10udm2SAqtJ4dFq5Pck7P1tvV73L+YBoBJ8QH
	QUl4plln2Or285nU8TVmk2S7V8kl7Wk1aS1wmF7RLFA44w+a8ajYh5DSHIhvBGHDgTTeHEGAzXb
	flp8JHZ02pZ8w+fzgZ2dBxpFgh3Ln78m6GuL1n6sDZ4VM5SBYOckTsy82K3iDgmPWoI+Nx0KcMM
	Zdn6X4hesqHyOLwq6aeJERbR+/3FRxr7dda7Z2jQDyB0H/2QXBtUhAao6/UV4R21m5YK/8W+GqW
	eOl7kilsBMyLYWdixUWO9UnaGtschiSOHYGJVqRoQXb1ah55zMnGn2DVTDEHzJchzGbR3o3MoUz
	7M0VO/ptOcroQG6GmJNnPMfTc8aak4f6BS7Y6q7pYL/y7ERQ0l6P2Ul7swGYyNeg==
X-Received: by 2002:ac8:5f47:0:b0:545:bab0:e666 with SMTP id d75a77b69052e-55eab5ee0ecmr42410971cf.70.1797126863361;
        Sat, 12 Dec 2026 17:54:23 -0800 (PST)
X-Received: by 2002:ac8:5f47:0:b0:545:bab0:e666 with SMTP id d75a77b69052e-55eab5ee0ecmr42410661cf.70.1797126862857;
        Sat, 12 Dec 2026 17:54:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:57 +0200
Subject: [PATCH v3 04/15] media: iris: size QC08C buffers to fit
 field-coded pictures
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
Message-Id: <20261213-iris-vp8-v3-4-5ad9bb1e08a8@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3970;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EC0kaW6JE0iMzOclCl/BHr+BDyOyE8vGvXiUzZQGzYA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq1G7+wa6ti5Yre1G5khXNRm5CmfMEY4x3wB
 ht4hU6LTJ+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tQAKCRCLPIo+Aiko
 1dunB/9RPBvMBCuSTMyYu8rYR7iSJ+oncpaKc9/XF65d6K2uxjr9LS/v0VMJBfD6on5w+YAMG8V
 qLEb2cy9zH700Bs+/pkXkK4WbFMeCsI1M+KK9bYG09+6SgcEk5hDLfNZoZlRtlX30AMkLnK/Fqr
 jnYwCABkXXw4JIOhk/xiLPjF0kwYYB6+vb60TrlbPlnDqSgRU3q2xRas/nfntTkejS5z6bOBcY8
 zeMeWICZbJeS31iWNlkmUcilfHUWqhb1HFKeAKu3FzYS9LfhK3AIq2wGvnJUrMWqwvdeJTBy9lY
 hMFbTJ7EWmVyDP7q9/jZGsM0uzZopGsMmdpR+am2wHishS6o
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX8knKzb3qdC/5
 /Fmtk/pOtIv19/jHgE+Z759Av4aY7nviaObPb8HiXSswKAg429e2c5HXcVe3c4AOv2F5AJeZltE
 y4Yn/cau6WP5aENudXVpNKf6M9z3aLYOzslq0v2BE2YreyaxdBLVIheEoLV3td+OGsDt51lTycS
 YEGmQaTAGcx2+2t6aake6zAhOjc5C0TITwFNb/knLTsEUwWH3tu5D/QJ7aK48BhdY4Lhzn9Th6L
 D6qR4fLETGmGBvu0B4/X8Z/eIUzRdf8LGpj50hucKnbOfV29fe1alh5CIeVkbmz3lAbAgaPZ9WO
 4c3p+xsg+bDxjyFEb+uPvwNB3SEjnsYZdPFl5ammvbusXfjwuakoyMEny4ZqlPWf8+c373rYlrq
 riSlgOzwbTFUOkr9ZECsW4OmPf5DJzvS0lYBdNoiywDuJQ5QCx1HN/7HOcEkRFfooj7q5KY9Z+Z
 XRZO1FCJYyxkRcjnP3g==
X-Proofpoint-GUID: MNSDwtb0wHObj6D9sMxYTZ7Wc0dUCEf2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXxne9PS9dgicP
 rXFWDbsnKQHPk+GM6tdBO7X0TCdc5GllXlxWYI926/zWKEChZBOmsyihZQYZdL1TOkN6p3Z7c6R
 mKw2zRWSXH/4tJ+JYQIGgK/7UdMu9Es=
X-Proofpoint-ORIG-GUID: MNSDwtb0wHObj6D9sMxYTZ7Wc0dUCEf2
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dfad0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=_FsbzGpxyOgX6G1SCo4A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

Decoding interlaced content faults in the IOMMU: the firmware writes past
the end of a reconstruction (DPB) buffer. iris_yuv_buffer_size_qc08c()
lays a UBWC NV12 buffer out as one frame, but for field pictures the
hardware stores the two fields separately, each with its planes and
metadata aligned on its own, which takes more space at most sizes.

Size the buffer as the downstream driver does for both directions: up to
1920x1088, take the larger two-field layout, otherwise one frame.

Fixes: cfd71b14b0d6 ("media: iris: Add support for QC08C format for decoder")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 53 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..b5588fd8997e 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -228,40 +228,55 @@ static u32 iris_yuv_buffer_size_p010(struct iris_inst *inst)
  *
  * Note: All the alignments are hardware requirements.
  */
-static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+static u32 iris_yuv_planes_size_qc08c(u32 width, u32 height)
 {
 	u32 y_plane, uv_plane, y_stride, uv_stride;
 	u32 uv_meta_stride, uv_meta_plane;
 	u32 y_meta_stride, y_meta_plane;
-	struct v4l2_format *f = NULL;
+	u32 uv_height = DIV_ROUND_UP(height, 2);
 
-	if (inst->domain == DECODER)
-		f = inst->fmt_dst;
-	else
-		f = inst->fmt_src;
-
-	y_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width, META_STRIDE_ALIGNED >> 1),
+	y_meta_stride = ALIGN(DIV_ROUND_UP(width, META_STRIDE_ALIGNED >> 1),
 			      META_STRIDE_ALIGNED);
-	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height,
-							  META_SCANLINE_ALIGNED >> 1),
+	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(height, META_SCANLINE_ALIGNED >> 1),
 					     META_SCANLINE_ALIGNED);
 	y_meta_plane = ALIGN(y_meta_plane, PIXELS_4K);
 
-	y_stride = ALIGN(f->fmt.pix_mp.width, Y_STRIDE_ALIGN);
-	y_plane = ALIGN(y_stride * ALIGN(f->fmt.pix_mp.height, Y_SCANLINE_ALIGN), PIXELS_4K);
+	y_stride = ALIGN(width, Y_STRIDE_ALIGN);
+	y_plane = ALIGN(y_stride * ALIGN(height, Y_SCANLINE_ALIGN), PIXELS_4K);
 
-	uv_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width / 2, META_STRIDE_ALIGNED >> 2),
+	uv_meta_stride = ALIGN(DIV_ROUND_UP(width / 2, META_STRIDE_ALIGNED >> 2),
 			       META_STRIDE_ALIGNED);
-	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height / 2,
-							    META_SCANLINE_ALIGNED >> 1),
+	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(uv_height, META_SCANLINE_ALIGNED >> 1),
 					       META_SCANLINE_ALIGNED);
 	uv_meta_plane = ALIGN(uv_meta_plane, PIXELS_4K);
 
-	uv_stride = ALIGN(f->fmt.pix_mp.width, UV_STRIDE_ALIGN);
-	uv_plane = ALIGN(uv_stride * ALIGN(f->fmt.pix_mp.height / 2, UV_SCANLINE_ALIGN_QC08C),
-			 PIXELS_4K);
+	uv_stride = ALIGN(width, UV_STRIDE_ALIGN);
+	uv_plane = ALIGN(uv_stride * ALIGN(uv_height, UV_SCANLINE_ALIGN_QC08C), PIXELS_4K);
 
-	return ALIGN(y_meta_plane + y_plane + uv_meta_plane + uv_plane, PIXELS_4K);
+	return y_meta_plane + y_plane + uv_meta_plane + uv_plane;
+}
+
+static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+{
+	struct v4l2_format *f;
+	u32 width, height;
+
+	if (inst->domain == DECODER)
+		f = inst->fmt_dst;
+	else
+		f = inst->fmt_src;
+
+	width = f->fmt.pix_mp.width;
+	height = f->fmt.pix_mp.height;
+
+	/*
+	 * Up to 1080p the buffer must also fit two separately aligned fields,
+	 * which is larger than one frame.
+	 */
+	if (width <= 1920 && height <= 1920 && width * height <= 1920 * 1088)
+		return 2 * iris_yuv_planes_size_qc08c(width, DIV_ROUND_UP(height, 2));
+
+	return iris_yuv_planes_size_qc08c(width, height);
 }
 
 /*

-- 
2.47.3

