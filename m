Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512355;
	b=R3ROgV9cVZddxTnR9q+Avx6nrWTfkwEmoT8Wh0P0W8/N3v63Vjtwkr+QaQ17mtKNwVRc
	 xjpyintH/AZFvR8Jpx2IWGbZJZuM/AAIzCE92VGGfbyMhTcWxd97kK9DeHpfbAf+k5Yjr
	 /DftL12m/EYFpGgozwzFifT0VxltNTKoBeYQ02BsvKH96TkuYCiYg6bYkAxR9InCeSRJG
	 VTUBCMWyF9QuTt5id6zTFWswWfm87f8bATKic90W8cUI/8PsspUbvxRc0WzXn2gDcZgRo
	 ZQtRW01LxETxqjHQcU9106kRJsBjkjTyh6PBInASxxQ2ClAzAjBoBeGAjmN6dk8osmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=;
	b=zRqfFpZEOvLkD9qiijgfigBYTIc9ToV0DG2x0sS1WeaOdxckKicKUXGwI5k6X+Kp8PiO
	 juVWU0IAw0u+kc4sahQSpUQua5nhJofXm3m1/Jj6BEsSpFT/vMdy4Df2ZGu4iwV7tAClx
	 U7g6tzBNJJGuQtrfuI85eajKhCD+Rvk3etV7YUCje+kmH43fpWqBvaroOertSQf22OO4r
	 DucterouEobc8DEg3xS/qlxflZkYsZ/KkRK5+BtjW9FA2Tup0kgg8iZ2U7effabsEtxW4
	 Jdkfv0AruPEa69ITeUs8NqIC9dm2fK/7N9MMl1MFb/ViioGCEjC+6sJueico6jGLx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GyimD/Dd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uwz4j+sN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BE9606A333
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 23:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BE9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GyimD/Dd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uwz4j+sN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K60BM2162714
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 23:12:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=; b=GyimD/DdXhry99nq
	pNULFdRSfFkCbZpLXE2v8dTecN19mBni/41lF+y7uFPKHbLqs6o4EhKsLLsFdEyb
	WCjLkg4Xq25uHrj9YB+38VGxZBEUxkqzG5oloHGErnQbBadTxjuDOZFo/389XSOE
	ABSXUbaiyiPKIQxEC1FJVnM9gYAEG8DsDpjssDoTqgXv2GWIww5tBnmprz5nHvzx
	UWjAvUDu4hPliSoR2//kld6clrNtdKu6308u30VVq06FCIZPYkMQ9tD2uNlpgVQw
	h//8kHoMSrLvi2kmy2lkkMvEPzZpazmw2D03BXxjd1iOEe255wrlw9419oYL0MQj
	0+pm5Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs2bm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 23:12:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso344788485a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 15:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512354; x=1797117154; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=;
        b=Uwz4j+sNAaZbSGYkNbVd0kLLfWbfXciz3/RIUG4q5v+EsIFUf+MBqlGDB1Ucla1BrR
         G/C/ctH7fKqrj9T1+vlHfRvOIQvfZUd2x4ECQLOacFFBIbdUhqi5KFP9xSOCxvrHBE0M
         x241UEORZgOuTZdlafd344BxpdylHLl3E3T486jAhpEwlNw38ehT2UlB97aHPtciJV/D
         hdWI4eX0zaP5i62QpSdo7g/JOadSB+GJ9NrG4cUWfT+cDtnXHXr3qZG/AIiaGQvPCplt
         3mxLNSROxh9xbsixJbO1pBOWRU+hX4bNtrqsewZxWpS7T623pmebHnn6ooTRngFSjvCl
         wgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512354; x=1797117154;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=;
        b=Q2N5sxyj3Ygigt22JmVV3GufAKsAAB9ydavv7Jr3ahTHrrCV/ZtqtiDCxeL1SjQSov
         2aPZbwMEBeKsMYgqV65SL6SITGyE57PjZkcjk44Q/CmIajIGtcE9zQgDTk/z/A4l08Xu
         zfpPNpI5cCVqUp74zd3sXxvY5tU/j0b8ouZBLgAyZWbT4737J6f8vAzmkzBvjU6Y7kAB
         v/fJxfEXbn2jk0dUw7n2Wq464Ll93z07Rbywqfw5q0rd5wBW54+oismEXnTMu3appwiE
         2+6344h2ImbdK0HLk17hq4+EmZlE3mUQ/Y3IVS5qe2LiJizWeaPzpBJj6RxNWrR0sSjB
         BYTQ==
X-Forwarded-Encrypted: i=1; AL+hErFHRl1m5VRMl1NnKpEY3CrgbASI9pUrN+UNN4jYMsdVal1rvJ4ZzGLDOVFCsU1Zl67LUM4glX6PCoi8VO4T@vger.kernel.org
X-Gm-Message-State: APuU4Z/g8WLo1qRU8dca15t+VM2TM0SwW+llbinLL7YbRi9Wqqr29sWS
	IPjphJrTMJpyvi7eMBBx9VIV4RP5b4PCOmxrICI9ER8cofCZ5ImDkDPBy1t1CRHWvfyCdL42kiy
	Z8Llf9AwSgVxVFrOgEYppJ0Ji/mN5sK2v1oQU0W7AsXv5Ua0KzQPXr8huVQkXB5UtlcBA0rKl1c
	Qe
X-Gm-Gg: AZFdTZftaMGj+zhezubcq6TweNFElAOY3DIR1eBFhN9S2G6pduj7o7ISKAmIrxNaM8+
	BjZZCEj820SD+AutconIGP/lP0l/E2sXuA1F4LzJaklKNfsBXyHDwLIJLBuT+PjyPm03M3BGhuC
	gfvo4gvBWrm1OWDi4O+/L/FOXRrBTqIowx3k01IBUsqGvc5RD8H15mKi6FeMhAIQ+cQlZ+HS/m5
	pAk8sxPExHaeEsEMmBPSX5m4Qv9lsamB7LHb2Cs3UAUiZpGhuDNHjSglUpnZxZrgbCdIn57e3u6
	UzXempWd7JqO9l13MzYmleNlfnozHQU05seREif+jN+vSTYWQDOE9H52Fe9t0YgOqXVbBf9K9Eg
	fjt43+Uo+C+WCEJVH73QaDnMsSz36Am6nxcIDXtse+CIp4MOxdWMk1EIUrcgXu8bbqs531nyOKf
	HXcxqreipYoy76DnLKQqiXEedxFKmmagQbEKB5i18d0SmL7txk+iVjhZhSFpBk8w==
X-Received: by 2002:a05:620a:2b9a:b0:945:d7a8:c5f4 with SMTP id af79cd13be357-94a82f21aa8mr938700185a.62.1796512353854;
        Sat, 05 Dec 2026 15:12:33 -0800 (PST)
X-Received: by 2002:a05:620a:2b9a:b0:945:d7a8:c5f4 with SMTP id af79cd13be357-94a82f21aa8mr938698685a.62.1796512353363;
        Sat, 05 Dec 2026 15:12:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:49 +0200
Subject: [PATCH 3/5] media: iris: add NV21 encoder input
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-3-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5108;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NaTlyvfVVlQTc6EduNAP1Sg0gUs+s1vS3Kkr1wT3Hsg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpROPA1OdlR/3JDByB8c+8waDRjOYhgkPjV+
 50YpyhkA2yJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUQAKCRCLPIo+Aiko
 1QesB/95lRKGLMxZRJ+GWM9O8j8/XZDGY0t42qiAJ8ndWiD1f1vTBa88qTbfxXzhcHKhu5mCKSS
 8JSdzN6R+SXO8l4UjDJSZaG+W/wS/ad//A/xIQuv9YMm0AyqYabLba31YQRcIGEkMt6QF8WeBIU
 P4xvCQ+YD49KLlzUzOdeh6aTY48edz7GQA6mY4KDSE4PmqUJZqpCihAeec8/Ehmw3sWHNdCIJTA
 VMjCQ4RKNlEyAWAw3S3d88JKmlXy0e7jweLXKzDaTDOdVQSTFzS1Z6Q6N+B76ZnCtWjpG9oHYa3
 MihUsbMponZC/qQjIDU/e/r+jDY8+eCPx6gBWbwk1i+7nsFI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX18a9j8LWNswf
 XB2VnjvKM94taJVkFmXVd0g+xSvlZIB/sQ2LZl030r0qPG/H54vAd0JU1DcFhMaaRqMNNbPcrDa
 bS7tbnrWTmR48Tv2UyBK9VvkBRQUjdoSnaxpRqTRbFicLe/VZvf8MXHnoOC/xAFnNSSSEpcYEqb
 5nFwKdNS9yKTw2deflAA7z2H7IeJ2z5sZC7vIA2I+/bO1WiHDmNG5/z7uizyn5GcXaQlW9MrO26
 hJF+io6T/y29K471NjQ/Ib3fUZLlvU2eBuFYbROEvhcY3/Ybif/KncBQ+Cn1Xs3ZysltxZUZEK4
 PrVZEZMu+pCo+lRJSSt9PbNNG9W4RVY+qdBJuM3aQ7iP5QfPhCFTWFqlG4tVovX1APEs2SNj50V
 LUJYoefOYoSRm4wRpnUkYPFInsXVdZFiLRUJG6usa6F38sgXZzjKYklPi8tB5VNEgtpspVtt2wQ
 74SERH79/0K0dqhtYAg==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b149a62 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Tg2w-9rwGG4DV8FNW6YA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX7Axcd3Tmoeyp
 ft+7bjb+LAStz2EBVUx7AuKpvUtwepqc4yQ+gGN0LCPq9hdT7L5fCppV9Z+UO+SGtrY9KA4omPf
 2ajX2nf5udYieMoIxN80ISD94/6NVgY=
X-Proofpoint-ORIG-GUID: oEYUeHMicG6Mf6KM8bZqIIcU7mq4w1TM
X-Proofpoint-GUID: oEYUeHMicG6Mf6KM8bZqIIcU7mq4w1TM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050092

The encoder firmware takes NV21 input on both HFI generations, but the
driver only offers NV12, so userspace with NV21 frames, as cameras often
produce them, has to convert every frame before encoding.

Offer NV21 as encoder input alongside NV12, with the same layout, and
pass the HFI NV21 colour format for it.

The decoder is left alone: asked for NV21 output, the firmware of both
generations still writes NV12.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  5 +--
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 38 ++++++++++++----------
 drivers/media/platform/qcom/iris/iris_venc.c       |  2 ++
 4 files changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 7a3c6fd0fdc5..2448fc453061 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -957,6 +957,8 @@ static int iris_hfi_gen1_decide_core(struct iris_inst *inst, u32 plane)
 static u32 iris_hfi_gen1_color_format(u32 pixelformat)
 {
 	switch (pixelformat) {
+	case V4L2_PIX_FMT_NV21:
+		return HFI_COLOR_FORMAT_NV21;
 	case V4L2_PIX_FMT_QC08C:
 		return HFI_COLOR_FORMAT_NV12_UBWC;
 	case V4L2_PIX_FMT_P010:
@@ -1000,8 +1002,7 @@ static int iris_hfi_gen1_set_raw_format(struct iris_inst *inst, u32 plane)
 	} else {
 		pixelformat = inst->fmt_src->fmt.pix_mp.pixelformat;
 		fmt.buffer_type = HFI_BUFFER_INPUT;
-		fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-			HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+		fmt.format = iris_hfi_gen1_color_format(pixelformat);
 		ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 	}
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 982300cf9c33..0d2a1fb79a8d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -163,6 +163,7 @@
 #define HFI_PROPERTY_PARAM_VDEC_COLOUR_SPACE		0x100300a
 #define HFI_CORE_ID_1					1
 #define HFI_COLOR_FORMAT_NV12				0x02
+#define HFI_COLOR_FORMAT_NV21				0x03
 #define HFI_COLOR_FORMAT_P010				0x4003
 #define HFI_COLOR_FORMAT_NV12_UBWC			0x8002
 #define HFI_COLOR_FORMAT_YUV420_TP10_UBWC		0xc002
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 388a36ff2b07..3ba9e1d77ab6 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -478,26 +478,27 @@ static int iris_hfi_gen2_set_colorformat(struct iris_inst *inst, u32 plane)
 	u32 port = iris_hfi_gen2_get_port(inst, plane);
 	u32 hfi_colorformat, pixelformat;
 
-	if (inst->domain == DECODER) {
+	if (inst->domain == DECODER)
 		pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
-		switch (pixelformat) {
-		case V4L2_PIX_FMT_NV12:
-			hfi_colorformat = HFI_COLOR_FMT_NV12;
-			break;
-		case V4L2_PIX_FMT_QC08C:
-			hfi_colorformat = HFI_COLOR_FMT_NV12_UBWC;
-			break;
-		case V4L2_PIX_FMT_P010:
-			hfi_colorformat = HFI_COLOR_FMT_P010;
-			break;
-		case V4L2_PIX_FMT_QC10C:
-			hfi_colorformat = HFI_COLOR_FMT_TP10_UBWC;
-			break;
-		}
-	} else {
+	else
 		pixelformat = inst->fmt_src->fmt.pix_mp.pixelformat;
-		hfi_colorformat = pixelformat == V4L2_PIX_FMT_NV12 ?
-			HFI_COLOR_FMT_NV12 : HFI_COLOR_FMT_NV12_UBWC;
+
+	switch (pixelformat) {
+	case V4L2_PIX_FMT_NV21:
+		hfi_colorformat = HFI_COLOR_FMT_NV21;
+		break;
+	case V4L2_PIX_FMT_QC08C:
+		hfi_colorformat = HFI_COLOR_FMT_NV12_UBWC;
+		break;
+	case V4L2_PIX_FMT_P010:
+		hfi_colorformat = HFI_COLOR_FMT_P010;
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		hfi_colorformat = HFI_COLOR_FMT_TP10_UBWC;
+		break;
+	default:
+		hfi_colorformat = HFI_COLOR_FMT_NV12;
+		break;
 	}
 
 	return iris_hfi_gen2_session_set_property(inst,
@@ -529,6 +530,7 @@ static int iris_hfi_gen2_set_linear_stride_scanline(struct iris_inst *inst, u32
 	scanline_uv = scanline_y / 2;
 
 	if (pixelformat != V4L2_PIX_FMT_NV12 &&
+	    pixelformat != V4L2_PIX_FMT_NV21 &&
 	    pixelformat != V4L2_PIX_FMT_P010)
 		return 0;
 
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 91749e580d5b..91e70da4d7b6 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -82,11 +82,13 @@ int iris_venc_inst_init(struct iris_inst *inst)
 
 static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
 	V4L2_PIX_FMT_QC08C,
 };
 
 static const u32 iris_venc_formats_noubwc_out[] = {
 	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
 };
 
 static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)

-- 
2.47.3

