Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908766;
	b=IPtA07UaW30/YgGM8waaxLLJrR2avu8TICbqjT7kvFLrlX6qYOBWsiTiCmx6orwYuDLP
	 1tiGNORHvQLVJQcTAkTU/BgLJJ+FpiWXXnJC8vvtELg8iFDbZaeIDX1mftl/ATYTOKd+4
	 SFLDoCa8oZrDm2A3W0n3eBmbmSqunFb78yw/7rYgjqxOBl4cyrkZ4l9TpGp03GF6Ch0Pp
	 l3x8qDun4vZe1R/w0XxobFC9SpmTcSH5ieI9RAodGiM5Rf/Xz8UP15z/+/Ofkbi9kgFG3
	 yfX5/rcBgd0GhjYacv4qjyjA05+aZlfD8mr0Cwl2dFGK6Qgc4rcQLbhKbmUZ4oHEoAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
	b=HxuD6hhrg5LsMeI6DdK7WadcsybE6x2Y4OjJg71XgcZhhIPCof7ei+LuaOnFhJ2UcCTk
	 9j/ofl5w63y65boYh3T27slPXILG+R+w+USJ2Y3HcFQCLOXfZZG9uXuaUO0f2vOsshODf
	 lLIRFdP2Jc5VZKtCoVRXJarbRazqQDk0MYntBMXehppeDz9LyylNlv+U9ququhiKgT0vb
	 SFKYdiR//TDJmxWStHBf7BMwlWXF3Fj3+//Nj3/4TbkOwQyhmB2GSq+gP+HwP5lL00a5E
	 QGBLgbUNSqfjq+bBBQi7Lp9j/9i3XrJQE+FBoReD+5owqusPFOHirBwdjXMjB4Sd0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JnAzy0Tu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GOw2mmY/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450B660A2617
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450B660A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JnAzy0Tu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOw2mmY/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kM1j2184492
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=; b=JnAzy0TuP21dOjbK
	GS8QYbgP2hdTyD3167Ozd9x5dCSamacPaqfA10XqaK4nG16NLI/pB0K9jqKBFbM3
	tktXhwFrTLjT3Baca4jF7ARm9CyfIM/5KqXFhV8jEjXcRiFTBncD17lIGQRbv28V
	XqWgfLgk0V34Jx0XahJbgjcUcYgdxVxPplnfD77GvBd9Vaq36xAIrvOl+RIPVN3S
	MDbUl47hNhIHulRP5nP3c7//tRGpw5Rfh43z4j6R7IsigATZ5lGIX/ftNmejQxCe
	0Nqh9EpgBkVOc4rV1gnOK7FCT7hmWX5a3FqKxWfgMGHh1QTW/WL0JIRnkzrok/2q
	0pAfBA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3geaytf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531f865af0so54940985a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908764; x=1798513564; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
        b=GOw2mmY/Wu5TgCUGMD7e851pbCS5amWjNUc+BFd+iSZj5iFEmkwFSs3o7NVxKwh4JK
         i/AOB1X6rheJFlYFmn5qoBsE8CtqSfF+06z2qnPPMjb7TqUsilwqnlKJoo0cx87lNejU
         0+j4bKj5G2z67pptyk6IwnD0i6H8YNkg613BlK5hTAAqTmWtaXZserfwTz7PLHw9taOj
         bR/mxAKDb7RryqvpHMs5PRMxTygR5hDnedPcDn3NXs55mejFInzprSR9+XkvqwI4GMdl
         gBebgfDOWJx7uvStx5DqM2VfQFHAybcDlHGLB2ryUOecE4SFwViTPzZdDH1SuCXNzIko
         Qcbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908764; x=1798513564;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
        b=Qn4F0+K5id2QtoPOb+8LYxEkZXWZtN2sVQhP7M5wnYTLQmjY/9BM7NuQp2fozkVIhn
         be5IBji8gO1KivupnxyQ36JWq+Py6WfOxWfFaoW0tRTOJNX0T4XN+abYe8YsO17naGVu
         C9/UbRqm3tzC/ZQL9AAEbNbu6DoEarubLB8g1s50laXhlFcwuqbBofC2d5WAtaY41r8O
         EJSRxNHjXFbLmt6mMqu6IK8qy4ETENEbRwPgwB5QVm2f/16asBwgHuu7FMw6BMNpcgx+
         vTwyFpyY2mTPcspChNDBta5GV2Ckduhohx+0WOwdNita3oqoIl0reM2A2gns04fDTvjH
         jzLg==
X-Forwarded-Encrypted: i=1; AL+hErHvnCH/ssHMeSwSTr5AbIxxg193fxoVKbLIGFBz5XUWFJUo7VWjPmsARwPGUE0b9d0kYszvpAk6/YCVnNnz@vger.kernel.org
X-Gm-Message-State: AB4q+uHaLImCzZ4XR993vaciY4zRLxwLWlGVINI96vSzuDpDh5ZEVbuy
	3otjgHNlbthO+RUeGuXDOGxFXtZBxZUQQtXCNwQB9K0rdSnBi1ReI7iKA6PVtnuwCz1EciQw37z
	PBpZTiVs6LKGffh/7T3S3+RkWGD6SLCoB5g69fYQAKEVs1M+JsQnQp4nFOF+m3EZArtum
X-Gm-Gg: AZFdTZfKl1bRqnuImccDW9We99kVGgAbg5qr8R7T//AE8WLQLqEx4tfsONJ49sgW/dI
	C2Fn+sjluQLRsSYcj6j1yllOP+s5VybyOq1qwaG8twhWeotImMP3Q5F6n/1nNpfLo5kiYbdF9aZ
	oZMlTs6V3GHw9/om34l0btCqQDlm9XlmkIYwISmShWoikRLlmtLQiyvRkPME9SR+TWQaGy4+77i
	UVK01T76TgLKuOsOu+2HJuRmOtum9Nm6nQn7aSW4c442EHK5F/eZ+SZSfTDl0YoYa6vPW28/7cb
	FrfaZ62KwCm+/BatWVGjUlXnKHLjTW99KhaYHfucyGS8v8fqUu26t1I1V0nfmKDFbbsOCdaXXcD
	1VBIs9GrAWRvNwjYzNWi1aacTfNRJbYG6trmAO+g4NzVAcdtiMdB55w0g4PFfxQXckRosvm+kEA
	xAy2wsnIj6S+e+0gU4ZklhoG06AixlVT6vIemZvqfszFe9dywLqzbIzmSi0A8xGt1JFlvwQiFy
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id af79cd13be357-9562a6c6051mr102732585a.26.1797908764266;
        Mon, 21 Dec 2026 19:06:04 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id af79cd13be357-9562a6c6051mr102728385a.26.1797908763720;
        Mon, 21 Dec 2026 19:06:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:06:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:38 +0200
Subject: [PATCH v2 6/7] media: venus: report the frame size of the codec
 being enumerated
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
Message-Id: <20261222-venus-8996-v2-6-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9245;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lK4hQraArrrmOH3UwGI2mVLw6Pz1Jmrz/yXNzw7r9AE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekFiibgGzSII52VqWSB0KjTmA3bYrEy8zZoE
 JHbKWIHiCuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpBQAKCRCLPIo+Aiko
 1baOB/9BiwvN3av2NNLXN2nTBWRb7xG7tpDOpV0up0HATctBGLdfWIRmgtNcU0guBqBXkKmakGU
 aZOvIQN6KRTLLlRRq/ymDanM6beORYsU/5B9Y7Vn08tCx4SMtKZ1ur+WVUlSEziAjovsJcDDweD
 cfCP+GjxYEvNusozwLL/eK2K5k7Qc6n4OgsC3iULHJr2nTsgMyMFshMSZVn/BlTMvYIt21QteMY
 i2BoAwJTVWJwKUXsQY+aQLtI40PhvFit34YNcPiXRosRo1Up03oueI8ATgw8Ui8M4SpV+rmCt/2
 juY6WvwUTBOY5mSxBy+S7GfFoNJwBN42dBvRYdlG9wJOIXlR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: XTcI8uS4W9o8MWU8cCTZq28vayqXzIi4
X-Proofpoint-GUID: XTcI8uS4W9o8MWU8cCTZq28vayqXzIi4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX+Eo3mFWadRdC
 VqdyCBUZ6Df2d1+PeY87rdPfWwpdLYpif55yaJBJwpdZLId4NhbBXUBFG4U9O00GaVdRAhAO+sx
 o1H+zD5lTAjqIq7VT/HIw+sdASinbS25go6+7+cxvm/jjrR4yp4PjAodBsPQO4UoZqIg2UkeT23
 UeD1RJovKZtaP5Nv4bXaGEjQzMOHrT6TMxuaG1XQddniy/gosLHk7YRfRBLeGGBzXa1B+mIN8Xt
 f2n0BXwHo1eI20XM+9vYCE/QNdSgCJdKNpWlNVtc2IRHgMnpouEQQNE6xpz/9eP20q0fe9h9swp
 D+vTyMm+812CQ9kW4kUt7uhPUJCwfewMwtDKXt+IUnzCb7rk1W6yUlhIpypwJX6swA7mj7ZiWuh
 WCxmt2w2Vyk7l9yozTQJfX6g4npqIWnGhdZSF0oc/FDFA0duW5wCDWK9b3KiKQ6/YBZynZywcwg
 7JuOgc0uA+RJrICktlQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b29e91d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=0qfY_6jyO9bWhK6D_-EA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX6lgws7ILPFFy
 S1j4mCIPGl2AGDtpHqdDJVbMH+TNpWw+p/cmzbPpXJsAFPuypxtuQffpbWQ2lm+GAKtLBox/NND
 0MJMRZcHzK1Hh41JdZDPklRj2/QUDNM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220009

VIDIOC_ENUM_FRAMESIZES takes the pixel format to describe from
userspace, but both vdec and venc answer it out of frame_width_min() and
friends, which resolve the capabilities through inst->hfi_codec, the
codec the instance is currently set to. Enumerating any format other
than that one therefore returns the limits of an unrelated codec: on a
freshly opened decoder, which starts out as H.264, asking about MPEG-2
reports the H.264 limits rather than the MPEG-2 ones the firmware
describes.

Resolve the capabilities through the format being enumerated instead,
falling back to the codec in use for the raw formats, which have no
codec of their own. Both drivers now share one helper, and
venus_helper_check_codec() uses the pixel format to codec mapping that
hfi.c already has instead of carrying a copy of it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/helpers.c    | 64 ++++++++++++--------------
 drivers/media/platform/qcom/venus/helpers.h    |  2 +
 drivers/media/platform/qcom/venus/hfi.c        |  4 +-
 drivers/media/platform/qcom/venus/hfi.h        |  1 +
 drivers/media/platform/qcom/venus/hfi_parser.h | 12 +++--
 drivers/media/platform/qcom/venus/vdec.c       |  7 +--
 drivers/media/platform/qcom/venus/venc.c       |  7 +--
 7 files changed, 45 insertions(+), 52 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index f09abdac68a8..7a2023883b74 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -42,43 +42,10 @@ bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt)
 {
 	struct venus_core *core = inst->core;
 	u32 session_type = inst->session_type;
-	u32 codec;
+	u32 codec = hfi_to_codec_type(v4l2_pixfmt);
 
-	switch (v4l2_pixfmt) {
-	case V4L2_PIX_FMT_H264:
-		codec = HFI_VIDEO_CODEC_H264;
-		break;
-	case V4L2_PIX_FMT_H263:
-		codec = HFI_VIDEO_CODEC_H263;
-		break;
-	case V4L2_PIX_FMT_MPEG1:
-		codec = HFI_VIDEO_CODEC_MPEG1;
-		break;
-	case V4L2_PIX_FMT_MPEG2:
-		codec = HFI_VIDEO_CODEC_MPEG2;
-		break;
-	case V4L2_PIX_FMT_MPEG4:
-		codec = HFI_VIDEO_CODEC_MPEG4;
-		break;
-	case V4L2_PIX_FMT_VC1_ANNEX_G:
-	case V4L2_PIX_FMT_VC1_ANNEX_L:
-		codec = HFI_VIDEO_CODEC_VC1;
-		break;
-	case V4L2_PIX_FMT_VP8:
-		codec = HFI_VIDEO_CODEC_VP8;
-		break;
-	case V4L2_PIX_FMT_VP9:
-		codec = HFI_VIDEO_CODEC_VP9;
-		break;
-	case V4L2_PIX_FMT_XVID:
-		codec = HFI_VIDEO_CODEC_DIVX;
-		break;
-	case V4L2_PIX_FMT_HEVC:
-		codec = HFI_VIDEO_CODEC_HEVC;
-		break;
-	default:
+	if (!codec)
 		return false;
-	}
 
 	if (session_type == VIDC_SESSION_TYPE_ENC && core->enc_codecs & codec)
 		return true;
@@ -90,6 +57,33 @@ bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt)
 }
 EXPORT_SYMBOL_GPL(venus_helper_check_codec);
 
+/*
+ * Report the frame size of the codec being enumerated, which is not
+ * necessarily the one the instance is currently set to.  A raw format maps to
+ * no codec of its own and is described by the coded format in use.
+ */
+void venus_helper_get_frame_sizes(struct venus_inst *inst, u32 v4l2_pixfmt,
+				  struct v4l2_frmsize_stepwise *fsize)
+{
+	struct venus_core *core = inst->core;
+	u32 dom = inst->session_type;
+	u32 codec = hfi_to_codec_type(v4l2_pixfmt) ?: inst->hfi_codec;
+
+	fsize->min_width = get_codec_cap(core, codec, dom,
+					 HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_MIN);
+	fsize->max_width = get_codec_cap(core, codec, dom,
+					 HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_MAX);
+	fsize->step_width = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_STEP);
+	fsize->min_height = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_MIN);
+	fsize->max_height = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_MAX);
+	fsize->step_height = get_codec_cap(core, codec, dom,
+					   HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_STEP);
+}
+EXPORT_SYMBOL_GPL(venus_helper_get_frame_sizes);
+
 static void free_dpb_buf(struct venus_inst *inst, struct intbuf *buf)
 {
 	ida_free(&inst->dpb_ids, buf->dpb_out_tag);
diff --git a/drivers/media/platform/qcom/venus/helpers.h b/drivers/media/platform/qcom/venus/helpers.h
index 358e4f39c9c0..80d623db106c 100644
--- a/drivers/media/platform/qcom/venus/helpers.h
+++ b/drivers/media/platform/qcom/venus/helpers.h
@@ -12,6 +12,8 @@ struct venus_inst;
 struct venus_core;
 
 bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt);
+void venus_helper_get_frame_sizes(struct venus_inst *inst, u32 v4l2_pixfmt,
+				  struct v4l2_frmsize_stepwise *fsize);
 struct vb2_v4l2_buffer *venus_helper_find_buf(struct venus_inst *inst,
 					      unsigned int type, u32 idx);
 void venus_helper_change_dpb_owner(struct venus_inst *inst,
diff --git a/drivers/media/platform/qcom/venus/hfi.c b/drivers/media/platform/qcom/venus/hfi.c
index 675e6fd1e9fa..76640545688a 100644
--- a/drivers/media/platform/qcom/venus/hfi.c
+++ b/drivers/media/platform/qcom/venus/hfi.c
@@ -17,7 +17,7 @@
 
 #define TIMEOUT		msecs_to_jiffies(1000)
 
-static u32 to_codec_type(u32 pixfmt)
+u32 hfi_to_codec_type(u32 pixfmt)
 {
 	switch (pixfmt) {
 	case V4L2_PIX_FMT_H264:
@@ -209,7 +209,7 @@ int hfi_session_init(struct venus_inst *inst, u32 pixfmt)
 	if (inst->state != INST_UNINIT)
 		return -EALREADY;
 
-	inst->hfi_codec = to_codec_type(pixfmt);
+	inst->hfi_codec = hfi_to_codec_type(pixfmt);
 	reinit_completion(&inst->done);
 
 	ret = ops->session_init(inst, inst->session_type, inst->hfi_codec);
diff --git a/drivers/media/platform/qcom/venus/hfi.h b/drivers/media/platform/qcom/venus/hfi.h
index 0338841d5992..e1228c6af5f2 100644
--- a/drivers/media/platform/qcom/venus/hfi.h
+++ b/drivers/media/platform/qcom/venus/hfi.h
@@ -146,6 +146,7 @@ int hfi_create(struct venus_core *core, const struct hfi_core_ops *ops);
 void hfi_destroy(struct venus_core *core);
 void hfi_reinit(struct venus_core *core);
 
+u32 hfi_to_codec_type(u32 pixfmt);
 int hfi_core_init(struct venus_core *core);
 int hfi_core_deinit(struct venus_core *core, bool blocking);
 int hfi_core_suspend(struct venus_core *core);
diff --git a/drivers/media/platform/qcom/venus/hfi_parser.h b/drivers/media/platform/qcom/venus/hfi_parser.h
index 5751d0140700..bcd11e7a9c1c 100644
--- a/drivers/media/platform/qcom/venus/hfi_parser.h
+++ b/drivers/media/platform/qcom/venus/hfi_parser.h
@@ -12,14 +12,14 @@ u32 hfi_parser(struct venus_core *core, struct venus_inst *inst,
 #define WHICH_CAP_MAX	1
 #define WHICH_CAP_STEP	2
 
-static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
+static inline u32 get_codec_cap(struct venus_core *core, u32 codec, u32 domain,
+				u32 type, u32 which)
 {
-	struct venus_core *core = inst->core;
 	struct hfi_capability *cap = NULL;
 	struct hfi_plat_caps *caps;
 	unsigned int i;
 
-	caps = venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
+	caps = venus_caps_by_codec(core, codec, domain);
 	if (!caps)
 		return 0;
 
@@ -47,6 +47,12 @@ static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
 	return 0;
 }
 
+static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
+{
+	return get_codec_cap(inst->core, inst->hfi_codec, inst->session_type,
+			     type, which);
+}
+
 static inline u32 cap_min(struct venus_inst *inst, u32 type)
 {
 	return get_cap(inst, type, WHICH_CAP_MIN);
diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 5116eecc8573..d2f4767fe976 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -536,12 +536,7 @@ static int vdec_enum_framesizes(struct file *file, void *fh,
 
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
 
-	fsize->stepwise.min_width = frame_width_min(inst);
-	fsize->stepwise.max_width = frame_width_max(inst);
-	fsize->stepwise.step_width = frame_width_step(inst);
-	fsize->stepwise.min_height = frame_height_min(inst);
-	fsize->stepwise.max_height = frame_height_max(inst);
-	fsize->stepwise.step_height = frame_height_step(inst);
+	venus_helper_get_frame_sizes(inst, fsize->pixel_format, &fsize->stepwise);
 
 	return 0;
 }
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 3c7c24dd7159..5830b8c5a813 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -456,12 +456,7 @@ static int venc_enum_framesizes(struct file *file, void *fh,
 	if (fsize->index)
 		return -EINVAL;
 
-	fsize->stepwise.min_width = frame_width_min(inst);
-	fsize->stepwise.max_width = frame_width_max(inst);
-	fsize->stepwise.step_width = frame_width_step(inst);
-	fsize->stepwise.min_height = frame_height_min(inst);
-	fsize->stepwise.max_height = frame_height_max(inst);
-	fsize->stepwise.step_height = frame_height_step(inst);
+	venus_helper_get_frame_sizes(inst, fsize->pixel_format, &fsize->stepwise);
 
 	return 0;
 }

-- 
2.47.3

