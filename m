Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126905;
	b=grjxi5uD6ZvWHatcQ+83mmpLQpxE9QwdPpixgXHxEiJFUhdmZktsQcCHUAn5uSng+hdn
	 ER3OQhx/G6Z+In5lwHKpfn4r1kNzUZqyoBSMk534bGDemkCU+wXIQGv7YBczMiRgOSFJ3
	 wd/3P2UfyIo4UDSlM+HNqhZEJELhiKoq6W9/CJuKkhOg9GXeHY0UAFOPiG8NhVN2QJuqV
	 fGQmshsrokqN2r8eUEQbQysysao9jMGzJ4Pfr83DAaAim3qNHJ6ZED23Ew/5sSwXpx6Fy
	 1At0G3kPbj0JmNR5Zj3SFEeNeBrbD8Qe2uQ2tOYMniMk00CyjIWj9Cf0TChPuf4KNWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
	b=QWReoTHnD5brv4ZkMHXJklydkMrI4iRWmzesE3o6I6FSJm8HQF/AmPKPkRzvgt/5liPt
	 NoROOHoz6wozw1H0qgdC7sVtN/bSsWNhu0OkHorz0koA2R0SkLnssDgE7B3u1xMATCPUt
	 w3NThufeSBDXpghn0OlKvPY+hVPpg2gcj8KSF9snE9qJfdFLb+gjmUmhFB6+bwu9a/7z5
	 MOPZIwRQgVH0CK+81LuwLE0KorbK4vRg2cPi/r5/vihBOvnPB0+/op0NPa9HO2KShcO/A
	 g26T7/cFLTf6FZIZaDP4ThPPX5kGMy4k+UNjL+pAN8zWa9sF50ySOEvS2LReUVg4lhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wxf4S5q2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AW7lPW/8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A83606A687
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A83606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wxf4S5q2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AW7lPW/8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbMS8830287
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=; b=Wxf4S5q2SJEN+BPI
	RFer1Y+VVLZ2D4PM+bzL64LoMZa/o8gEI2ZE5JYO2j5pFMjafWLe2dxlydL3VDUP
	axGqD92AFVgx/Aj4PGQFdHMLAvMGEl2kvp+hxXoiM2lpVQBjv4rRlG05ADYa9MLk
	z8/ZvGsBSW6ZFEgv1m0chkbzmTQ7P3mECgnpVOiQ8MUD/p1af2BwcxP2YGAzfnHc
	s+bOVVww0BO9c5491vK7Q1cvoAQ7oEPhn44FXD3HeL7sWkyHLra990E+579E34qE
	8PEBDOvIbbZSIKsJxvKhxDVreL9e0Od8LpFKHlH+Df/f4c1mIEgfgM3bCAs1XL6m
	clvamA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9v3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:55:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c5cbc838aso59890141cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126903; x=1797731703; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
        b=AW7lPW/831jjozlWGzcS73WIOt/e+NFld4yG/CAyeaNdrbeRgwAdYrdtdg0GlKJByy
         K6w0TCwBTFwFUGo3aF6bwZgkLn2ASnmbfz7EZ1r3WHdv67xhsjGSwJdGP5qt08Q/VFHs
         Jzy3MKhlQ7JAG7iQ94sQOyM0leCl3AO+MqWSJsJBNmeqm7IUvuigXMz/uc44/6bmBhnf
         oN5FmMzGFIwEeRFmHgQBYcBXKN7Oi5zwgLgQEwYNmq4uY4cxMRjoWjA9kSzvgm5ulxfw
         IsXn4g+u6dz9utgmfXtStO8qUz9gsIM5iYwKljEiWSzX/HDh7WtwLKAVaM37xsLnBtPo
         vyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126903; x=1797731703;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
        b=l0uC2xxBWeq0BLD1he6mw6C262gs9Dk7HPGF7xc/BeA5hvjGfjkWf7D1/N0w/E2m/k
         O3rfNwiAwl8gclfVdpeIMNnhueZDUGUgVdMuMHiegAGG8V/1bbd9l8FZgWQHmHTHRgyE
         TKN4fDBZTLj9XT+WpPYKgxVRuu/chKQ1bDdcEcqzkcyfP+FIGiqWweDyl3DMFnXZwvQu
         bMCzwlgktHL2UBjXKWQgq3LVQoAPyakYCvG1nSEx1dVZF+PvWe8Q/Qnrv3pdU5FJljcj
         coYzUL1Yve9Vwd5UlY31Ka71To2Eeg4PZYcqooCh0t2XyrkQv26Fr6Tj4joCsGZXf1i8
         jCig==
X-Forwarded-Encrypted: i=1; AL+hErEkfnGmBPC09LTe8HV7P5mmR4WjZeoMrZGM/mgiCRroA/ifM2tHtidvxztFGLsya/oo+GcZtrFBTtXmBfrC@vger.kernel.org
X-Gm-Message-State: APuU4Z/o4a09GX+hEK9+JfYvKsplFcTI2TGC2kZpPxX5akAvS3h3WLWn
	02gG0MIH9ziqAtbGreluPf61BL1GWWUAzAfaUIz/pcvAkBivWFNI14s5219HFau4VT2bL47PSDu
	l96XQyhA0nAWxhSa/YHdE1dz4Zl3u7q1a6AgjYchpyCYpnAFh1N5ajLjM1shFE5pZSGww
X-Gm-Gg: AZFdTZd0kXZIYCMaG7qPEaQUTZIsD0w+wKtWJKJWYEbTPaYCkAty3dNCBSIY+rarpZO
	9bgKgczrCRlG9DLIfz+lwMZ6ECfanq+7pxdaXTM3og4X/SiE/GhcYYBoUqKl+yjg1AX2Xzy3r0q
	9AbtI2xdoO5uXtekEu6NFAWyInyrCSH16/BsTRCSm9ILy151Vb4W4UqeNBxOlbKVxYDKsLvoJea
	HHlJKldCnyzv9XlVb/iXrrixL1wyc3WPTXoN81GWo8kgtwMCXSqsZ1ZCyhX2QQtOWaQEFayUMLD
	gmjhM24u+YBjSOSdxsrWyzyQ8HYfpu8cQwEW+550hGO7EYG0yAPk3JKyA1gq2yosgFSD5D9lG3r
	ZZpDmPEzpVdmlMdsdqbemJuhjBFW3MwT1fN6a+gImvcjzkjrkxmfVllECRD2ItPkWfJjrgw8O+o
	eCOSaaBBATU/PBEQwR4DZ5UlyfTpRvSZqASvvfiJilBoxLMiBYNnVzIXIDPHn+pQ==
X-Received: by 2002:ac8:5d48:0:b0:55f:2513:fa33 with SMTP id d75a77b69052e-55f2513fc8emr7604161cf.42.1797126903370;
        Sat, 12 Dec 2026 17:55:03 -0800 (PST)
X-Received: by 2002:ac8:5d48:0:b0:55f:2513:fa33 with SMTP id d75a77b69052e-55f2513fc8emr7603941cf.42.1797126902855;
        Sat, 12 Dec 2026 17:55:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:55:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:08 +0200
Subject: [PATCH v3 15/15] media: iris: decode interlaced H.264 on AR50LT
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
Message-Id: <20261213-iris-vp8-v3-15-5ad9bb1e08a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3380;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Py+5b4+CPqtQi/Mymi3WhuPcWoHmh+vzfRfC7XMOR24=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq8RlHkTDRM43mLepFnKd3L+zITmfpQg9W+R
 jpHxpPXM36JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36vAAKCRCLPIo+Aiko
 1Zw+B/4/jwSPZAve7q2Pjh1pEktCxUuhrqZHd/Yu/8ORzVOO2hJdExXE7HhdvzFd5PykbXgUWXW
 P4zyaMvXlcEwxJ/Fw6eZ3S4NLRUJ5nA7b53CXLxT0t0Im++s29+wLbXz2SV97P+x9yWlCJQrrBn
 e7daFeRqnAtpW0JoZAyDfogakLtV7hYigzA2rrS+CiXT6u0pYhyoU5bkEtzxPjcHDHnHlGcr1Xz
 gqdIaeEiVLOH8vCa+Fz8r2ftRBm04C/doEFGh1anFgBN4hpvjY1tpVxnrkasau2pfm+2pEmaq4K
 AjkTSpuG1g4oT9gR5gkRePuPae+AiZpuO8SfHAkaQa9r3gqZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX6f9pYVyUFTLi
 XoMhoUGSfK+ouKH+vubAzf5s+bb+RW/D+H8PUwMhXaI9cyxi64k1rWbx9kn15ICChQd70i+P0y7
 u68xJ367XA6NTC/g3RVGvGw7XtCmQGNqD1IAgZDzHuIMJ7Hc4oP6xiwENEWzDyDjAnEiINa2132
 35AVscZTWLM9L0HaxNLGK3mhaIqj9AG3nryjikI8ZuyHH5eg48BLzs8yqcMnTYPZjyvSrBmyVuj
 Kdv2S3S3W6VNWqk90bcXmnFHyP7Y55LNzUNMviG5+wpDjt7rV4fHBPXJVjZ05C/MhbwQDMwSrXi
 w18ErkDOC85BB12748YE1nIy1k+5PZ0kBG2m3X7pZVu2btzn5VZigGgry9G9zejatftm1GXxzBX
 aOWShQUy4bb7fDMqw1RzSlDWTxu3ZGvC2RRmszPypp6kbIqsKrVaF9ciDlcbgZjowdujNhLCblD
 yHiRhEf3PLFW847uHpQ==
X-Proofpoint-GUID: e_Fi2-7mPaYI02sbck3oiQp4wBEtv9_v
X-Proofpoint-ORIG-GUID: e_Fi2-7mPaYI02sbck3oiQp4wBEtv9_v
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dfaf8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=u7bP3Xkq4ooM85MRzpEA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX/Mm8PS7p6ynO
 9xMudpWtJwneN0LmKRKQvUSnpXIczQwEm6Dy+NBVj8GftDH4tcjvCH8bkBGr62IkQF3Tv1jDBt/
 RynadHNP9rJ05kreVzXtewtjDfOPl+0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 decoder refuses every interlaced H.264 stream at the sequence
change, because MBAFF and PAFF streams crash the firmware on SM8250 and
SC7280. The AR50LT firmware doesn't have that problem: with the check
lifted, RB1 and RB2 decode all 48 interlaced vectors of the JVT-AVC_V1
and JVT-FR-EXT suites bit-exactly through FFmpeg, field, MBAFF and PAFF
alike, without a single firmware error, and venus already decodes them
on the same SoC. GStreamer decodes all of them but the three labelled
Extended, which it refuses at negotiation.

Let the platform say whether its firmware decodes interlaced H.264 and
only refuse such streams where it doesn't. The firmware reports a stream
as possibly interlaced without telling field pictures from MBAFF or
PAFF, so SM8250 and SC7280 keep refusing all of them.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c          | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 +++-
 drivers/media/platform/qcom/iris/iris_platform_common.h   | 3 +++
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 8073e98e2a8d..78b84e2a6eb9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -1076,6 +1076,7 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
 
 	.query_buffer_requirements = true,
+	.h264_interlaced = true,
 
 	.inst_fw_caps_dec = iris_inst_fw_cap_gen1_ar50lt_dec,
 	.inst_fw_caps_dec_size = ARRAY_SIZE(iris_inst_fw_cap_gen1_ar50lt_dec),
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index f7b49f22ded1..3bbfa34b8b8f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -295,7 +295,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
 	if (event.bit_depth ||
-	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
+	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2 &&
+	     !(inst->codec == V4L2_PIX_FMT_H264 &&
+	       core->iris_firmware_data->h264_interlaced))) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index a949feb6202f..5449cac25fb9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -277,6 +277,9 @@ struct iris_firmware_data {
 	/* Query buffer sizes from the firmware (pre-Iris HFI Gen1 platforms). */
 	bool query_buffer_requirements;
 
+	/* The firmware decodes interlaced H.264, including MBAFF and PAFF. */
+	bool h264_interlaced;
+
 	const struct platform_inst_fw_cap *inst_fw_caps_dec;
 	u32 inst_fw_caps_dec_size;
 	const struct platform_inst_fw_cap *inst_fw_caps_enc;

-- 
2.47.3

