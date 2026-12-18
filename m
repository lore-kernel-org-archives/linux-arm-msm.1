Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593237;
	b=iD8/1wczTtl74l50vvytYEnG2ugp1me+fnO7RAPGmMM4LSOmMxHG7ZlaIj2RintrnqL3
	 00fVpJw0mn01Eh7WchQbT/sUBWDx3g6FWEjToWU0iGHcPAm4GLkp8VVsEeJxLMZ1zCfPi
	 WdhHVKwVsyCdkd20vtf4xM9knhdZTLfIEqAxLSR62ol4mfMEQ6rrm0i67koGlKiohky8r
	 xJi05D4WMlBED/HzaxGYJ90HaHGW/GA6ZiheuPGcyu+W5fRDrXQW2kE9rLw7iVPM1gdty
	 LW9EZGlrkqxgnYtKU8hDl4F15zsTsfq3jgGlMi395ELk9WGS+lcdEPmF5xJoeLzSIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=;
	b=LQ7ThZYx+VGxJiWg4bNCdjOKfOiComCTbgOhZ6rmnlt3gWyNqdIL/+WBKMgtr999UYYS
	 mBn9vgDjDpT1LxMg+JiXRBu2c0EfCYeKjSDvGfz0/WTj8k8mpRs36ZSpjXo65w0UfO+7J
	 49lrqqclzm3lonEHEtuzmoC6mD49D/KFOahH0tpHazhVR+tY7QoRaoOv6NHUCLZf/mw4K
	 W4BIR1hk3Io6bSD+J4SvMXZtkllXsYaULOPfwvQZUdD8CuGryV0NN8jCBIRA+uZ5R54rm
	 4aGU61U8Kldkd72ENIH5AqA1k7bivp2roz7bhzvUF8PIq3Apwf6c+guxKZvsaHMt6jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JYlI5/E5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ7vcwZO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E210D60A2635
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E210D60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JYlI5/E5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ7vcwZO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PspZ1844289
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=; b=JYlI5/E5KcH28KYc
	Ah3ohEAS8vG66U9qv/0wm+SAIA02ls2pSLhrZcBNG7IVCXHUYQ4KkfOY5XDsy8cz
	1ZziNnIQ7DxHBr5PNk2ZV2kmT1BETkOg6CjdJ9c+i8ZixFhfg/19T/pAGWnc7Nb5
	/ASnCFnMEjOBRXQICH5+nw9luDHQXgNiUH1oEzRZ/oh1lUDppheTEf/arrKWUOYo
	O/XW40nnzuKBX6+idBux6UHqeeD4mW3E7bMmL7CrhJa9hC7HTBrgV+kWToymDjSH
	l2hRd0doQufype7/dvFhCUcoGeOUILT0vtsVpJrm4M26JLRqx6rXYd+AYe02nf3F
	SWr5kQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp17a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f2fafeaso283760185a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593235; x=1798198035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=;
        b=QJ7vcwZOpv6EJ2EiR4/6LrRZIgPOH7WoipBW4X0cl6oNAVzW2G91yGOQNC7rZVgHWx
         g2eHgQL8hqU+Oq4E0SBwV63ijlNazSEqxkMLlCI3M3Yi2WbC9f2xU92eq0SY3frINQG1
         tux12X0YxdnWHZnNiJIa2YcVFS8QSOrCMs+ALNhCQdriCvQdtPmaSxgIpcIuAOr5sdOQ
         8RPuHmU46C7AQVJZAU8Q7FuwN9LFd/UzgV81C2t3lEgW5R/DFbYoQk2iMLOOxf16hBNU
         jGRofpAYn4PIgccRMGsXgpVEcOErSd+WWOE4saHKRSeCHPtzfi/cH9WvirdU9UzdQ6kh
         UdtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593235; x=1798198035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=;
        b=B1zoyJTk4KNrIsG17b2kp52DUBjfipfcs1tgoPrD3AxCX5QmCAJK6RmCJxrtf1u3dn
         AO5BkUVR22ABc2hpBBH5qTSdYyi8KzwdsRb05ZSffP34Q0SkvYJQ9WuFMXTgBUK/yw4C
         BAkAZQnGDZA8sa7vijaWKdZnZndXxUeiYznFBh86DaTGScsU5cI7oNPzTamA5k8YD16/
         cFd3u6K5iKz154o8wfWJG+DSQIe1He983us4HLNRd0Q9gHMt2tR1imdSz4G93nJNYAK7
         PBubHRzu1QYIgivYSLiN/r12aPLUwP1TZ/37jPlbK5tOZfMQOI+wufKAMIXUaPWS1uQk
         Th2A==
X-Forwarded-Encrypted: i=1; AL+hErG2oVRLYopyLX40Z5EqkROoa7lEd09hJaOgIXm34ZRwIVUMF0JLmxvbFurUIBQXCQTd8nItKcXdiyKHeQkd@vger.kernel.org
X-Gm-Message-State: AB4q+uF21x0a4kTP0TOgjA6ejLgILae0AvK2Y+fxHg52TLk9zYyX0m93
	4B8UdmBC8kImcog7pxIiBDqtf9AiZALzErx66lZIxbK8Bsb4sfwiXou2TL/Sy7jV8jEHkqEssjk
	Hhs0VxEYacE9qtzCnnLjDDwtXzFzQkTnH4OoU+VjUNhtm7CJD3fh2FRBCsEcoAEa6JlxL
X-Gm-Gg: AZFdTZetvYL2g6mYm6ern1W0XEiCNfGk3BtqcsRSPBKH63Ai3s4HIlRlduSlaIsaKsO
	KnaDqhw4Dw77a/zs4Tq1OTuVWxQZw6v3b3PbD+ZNTsb+AaXicZ95vFau+g0mYZZkxBYGIf3C7TP
	T7PSsE6KIwyTaGzTkI/W5i+jscDm3GmXUdRq7uoUl200zptl0cvgslZi5bbVwr5uXfgM2CfPeBM
	HttLHUBP2Eptlvd3l2lzuIwF9VUHbqKoCUrgQz1R/8DuUe1KVJ2I+PHLPtJpMuzBs+Sho5fAZ78
	TCU8RvUZY+3oduWZIlzbNx2hao0s12QpGR86uDMjkE+YOsNJXy/amZ2pGdEUWF0LgUwIDBYJ/rZ
	JVmYCT/AiGLxtTS2L3EcUFZ0XfkYkMQYE+t8AGur/LhD67tgY6rBcoPf0oJR9XEq5roa9Z4BztV
	mn2oOLlkesp8iqp+opqo2dGtUjRkJm4tOMPTto4noi9+HupamD/9UVxy/unsIM2wgt+LT6bSRw
X-Received: by 2002:a05:620a:40c7:b0:94c:96de:9e54 with SMTP id af79cd13be357-9504d137047mr367874585a.21.1797593235081;
        Fri, 18 Dec 2026 03:27:15 -0800 (PST)
X-Received: by 2002:a05:620a:40c7:b0:94c:96de:9e54 with SMTP id af79cd13be357-9504d137047mr367869185a.21.1797593234314;
        Fri, 18 Dec 2026 03:27:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:48 +0200
Subject: [PATCH 07/11] media: iris: add SC7180 support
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
Message-Id: <20261218-iris-sc7180-v1-7-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10811;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KGK9IP+5g8iR2wv/LDJjCZIN7vkId0XFX3AuOp85mJo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRiBNXSLu3jJXwyP8lBNSdr5jJhmsI81aEJO+
 0fp4igJyM6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYgQAKCRCLPIo+Aiko
 1bfYB/4iNzG4Y3USk8MEgm/XkN8/j4DjkBjb71ZixzwyRvZqQxuTBN7HTwoZfBDmZQH6StX0YRh
 yECKQ/o6IoKBj+V8otr/li9aDzOHDZz2YTF13nHCx7IS7YpbyDoFsF/gn3zSaMrW5lm4vsL0j3i
 GLZT4kK8VOfKuLMmlFab+20XnEK4NEOrHMR7LAqnLwUX08cu2H01RTrGX2PyzeyZ488lin9/DoJ
 HbKpiZtAO1MaiClW6cQ0DqhP+aN9xhQP7L01vsJKiOzhX8k3o7jAA0zwNAH3xVNM2TFo8nEWhwd
 9KP06dPV6ilYRAzGZqhQn3pJkmekYIWS70Z0dq7BVK2Q6Sr1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: y_Xj09ZSDEODnltYuzdd0NB9iMXko_sJ
X-Proofpoint-ORIG-GUID: y_Xj09ZSDEODnltYuzdd0NB9iMXko_sJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/HAXL/IZmLf3
 AdQjfhqfnbCkv9hgjkOlCKyIwi1NOI8SGVr9Wg9R3oS0YoBX1tcdpZoErowsTXPuwaTr/GHdqIh
 Go9Ab6NalmgZcaAzw6x7BfxruuBy1MAimliXRCWKtfsAuap/Xa78g1RRg/1Y5t1oSxwMntorVtE
 icYQOGPL48SL+GOuNNBBPh7oi6mVggfGbIKmu51K/FxTyRn128NJ08j52u7xjnHtje+3ITxI7Pw
 XO8hgCh7GEQIpdeCfx6Q8fFODyAXOKpogqxSbB95oVsxa8g5OiQRSTcBqaCCo4v9L5XN+IyDGuv
 Lrkq/geaE98HocExzcusUUHkBoZ2FqFmvs3nJ5enaJ2BaHOlmBzpehEHc9seM85g4Shrf2g/H2c
 zeeDkxeLf6X5dnkfV9G1vQvvRsmdKuqo2e8/zzYDY+ZowX4HUShUkoUt2GWDTpZVoE88zLcprj2
 RFT/1bQkMR7q3AY6/7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX0PKTq/6OtOe9
 QxzFgtEbnraY1jBiUW5YVxMuETomhv3uh+vjnxsUGyJyFXMPB7/TtABKLpC2z0myWeaHIn0QEGs
 nlHQfzgbcbbL20HugSY5ql6NtkFp34E=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b251893 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=oXMzh3RUaZBh-FnUk5oA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

Handle SC7180 (and QCS615, which uses it as a fallback) in the Iris driver.
The firmware (qcom/venus-5.4/venus.mbn) speaks HFI 4xx: like on AR50_LITE
the internal buffer sizes are queried from the firmware and the work route
is not configured, while the encoder has the same capabilities as on
SM8250. Stop the Venus driver from probing these devices if Iris is
enabled.

Unlike the later cores, the AR50 firmware raises a system error on VP9
decoding sessions if the uncompressed plane constraints are set. Venus
doesn't set them on these cores either, so leave them out of the AR50
decoder configuration.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/Makefile          |   1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   |  54 +++++++++++
 .../platform/qcom/iris/iris_platform_common.h      |   2 +
 .../platform/qcom/iris/iris_platform_vpu_ar50.c    | 104 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
 drivers/media/platform/qcom/venus/core.c           |   4 +-
 6 files changed, 167 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
index 2533fd461eb6..cb699d79bb1f 100644
--- a/drivers/media/platform/qcom/iris/Makefile
+++ b/drivers/media/platform/qcom/iris/Makefile
@@ -14,6 +14,7 @@ qcom-iris-objs += iris_buffer.o \
              iris_hfi_queue.o \
              iris_platform_vpu2.o \
              iris_platform_vpu3x.o \
+             iris_platform_vpu_ar50.o \
              iris_platform_vpu_ar50lt.o \
              iris_power.o \
              iris_probe.o \
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 857507ec7c6f..681d04131b37 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -850,3 +850,57 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
 	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
 };
+
+static const u32 iris_hfi_gen1_ar50_vdec_input_config_param[] = {
+	HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
+	HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
+	HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL,
+	HFI_PROPERTY_PARAM_VDEC_MULTI_STREAM,
+	HFI_PROPERTY_PARAM_FRAME_SIZE,
+	HFI_PROPERTY_PARAM_BUFFER_SIZE_ACTUAL,
+	HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE,
+	HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT,
+};
+
+static const u32 iris_hfi_gen1_ar50_venc_input_config_param[] = {
+	HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
+	HFI_PROPERTY_CONFIG_FRAME_RATE,
+	HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,
+	HFI_PROPERTY_PARAM_FRAME_SIZE,
+	HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
+	HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL,
+	HFI_PROPERTY_PARAM_BUFFER_SIZE_ACTUAL,
+};
+
+static const u32 iris_hfi_gen1_ar50_dec_ip_int_buf_tbl[] = {
+	BUF_BIN,
+	BUF_SCRATCH_1,
+	BUF_SCRATCH_2,
+};
+
+const struct iris_firmware_data iris_hfi_gen1_ar50_data = {
+	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
+
+	.query_buffer_requirements = true,
+
+	.inst_fw_caps_dec = iris_inst_fw_cap_gen1_ar50lt_dec,
+	.inst_fw_caps_dec_size = ARRAY_SIZE(iris_inst_fw_cap_gen1_ar50lt_dec),
+	.inst_fw_caps_enc = inst_fw_cap_sm8250_enc,
+	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_sm8250_enc),
+
+	.dec_input_config_params_default =
+		iris_hfi_gen1_ar50_vdec_input_config_param,
+	.dec_input_config_params_default_size =
+		ARRAY_SIZE(iris_hfi_gen1_ar50_vdec_input_config_param),
+	.enc_input_config_params = iris_hfi_gen1_ar50_venc_input_config_param,
+	.enc_input_config_params_size =
+		ARRAY_SIZE(iris_hfi_gen1_ar50_venc_input_config_param),
+
+	.dec_ip_int_buf_tbl = iris_hfi_gen1_ar50_dec_ip_int_buf_tbl,
+	.dec_ip_int_buf_tbl_size = ARRAY_SIZE(iris_hfi_gen1_ar50_dec_ip_int_buf_tbl),
+	.dec_op_int_buf_tbl = sm8250_dec_op_int_buf_tbl,
+	.dec_op_int_buf_tbl_size = ARRAY_SIZE(sm8250_dec_op_int_buf_tbl),
+
+	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
+	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
+};
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..2c3f42db9ed3 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -55,6 +55,7 @@ enum pipe_type {
 };
 
 extern const struct iris_firmware_data iris_hfi_gen1_data;
+extern const struct iris_firmware_data iris_hfi_gen1_ar50_data;
 extern const struct iris_firmware_data iris_hfi_gen1_ar50lt_data;
 extern const struct iris_firmware_data iris_hfi_gen2_data;
 extern const struct iris_firmware_data iris_hfi_milos_data;
@@ -65,6 +66,7 @@ extern const struct platform_inst_slice_caps iris_ar50lt_slice_caps;
 extern const struct iris_platform_data milos_data;
 extern const struct iris_platform_data qcm2290_data;
 extern const struct iris_platform_data qcs8300_data;
+extern const struct iris_platform_data sc7180_data;
 extern const struct iris_platform_data sc7280_data;
 extern const struct iris_platform_data sm8250_data;
 extern const struct iris_platform_data sm8550_data;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c
new file mode 100644
index 000000000000..58deb4a8b32e
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "iris_core.h"
+#include "iris_ctrls.h"
+#include "iris_hfi_gen1.h"
+#include "iris_hfi_gen1_defines.h"
+#include "iris_platform_common.h"
+#include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
+
+#define WRAPPER_INTR_STATUS_A2HWD_BMSK	BIT(4)
+
+static const struct iris_firmware_desc iris_venus_5_4_desc = {
+	.firmware_data = &iris_hfi_gen1_ar50_data,
+	.get_vpu_buffer_size = iris_vpu_ar50lt_gen1_buf_size,
+	.fwname = "qcom/venus-5.4/venus.mbn",
+};
+
+static const u32 iris_fmts_ar50_dec[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+	V4L2_PIX_FMT_VP9,
+};
+
+static const char * const iris_pmdomain_table_ar50[] = { "venus", "vcodec0" };
+
+static const struct platform_clk_data iris_clk_table_ar50[] = {
+	{IRIS_CTRL_CLK,   "core"         },
+	{IRIS_AHB_CLK,    "iface"        },
+	{IRIS_AXI_CLK,    "bus"          },
+	{IRIS_HW_CLK,     "vcodec0_core" },
+	{IRIS_HW_AHB_CLK, "vcodec0_bus"  },
+};
+
+static const char * const iris_opp_clk_table_ar50[] = {
+	"vcodec0_core",
+	NULL,
+};
+
+static const struct bw_info sc7180_bw_table_dec[] = {
+	{ ((4096 * 2160) / 256) * 30, 1386000 },
+	{ ((1920 * 1080) / 256) * 60,  865000 },
+	{ ((1920 * 1080) / 256) * 30,  530000 },
+};
+
+static const struct icc_info sc7180_icc_table[] = {
+	{ "cpu-cfg",    1000, 1000    },
+	{ "video-mem",  1000, 1875000 },
+};
+
+static const char * const sc7180_opp_pd_table[] = { "cx" };
+
+static const struct tz_cp_config sc7180_tz_cp_config[] = {
+	{
+		.cp_start = 0,
+		.cp_size = 0x70800000,
+		.cp_nonpixel_start = 0x01000000,
+		.cp_nonpixel_size = 0x24800000,
+	},
+};
+
+static struct platform_inst_caps sc7180_inst_caps = {
+	.min_frame_width = 96,
+	.max_frame_width = 4096,
+	.min_frame_height = 96,
+	.max_frame_height = 4096,
+	.max_mbpf = (4096 * 2304) / 256,
+	.mb_cycles_vsp = 10,
+	.mb_cycles_vpp = 200,
+	.max_frame_rate = 120,
+	.max_operating_rate = 120,
+};
+
+const struct iris_platform_data sc7180_data = {
+	.firmware_desc_gen1 = &iris_venus_5_4_desc,
+	.vpu_ops = &iris_vpu_ar50_ops,
+	.icc_tbl = sc7180_icc_table,
+	.icc_tbl_size = ARRAY_SIZE(sc7180_icc_table),
+	.bw_tbl_dec = sc7180_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(sc7180_bw_table_dec),
+	.pmdomain_tbl = iris_pmdomain_table_ar50,
+	.pmdomain_tbl_size = ARRAY_SIZE(iris_pmdomain_table_ar50),
+	.opp_pd_tbl = sc7180_opp_pd_table,
+	.opp_pd_tbl_size = ARRAY_SIZE(sc7180_opp_pd_table),
+	.clk_tbl = iris_clk_table_ar50,
+	.clk_tbl_size = ARRAY_SIZE(iris_clk_table_ar50),
+	.opp_clk_tbl = iris_opp_clk_table_ar50,
+	/* Upper bound of DMA address range */
+	.dma_mask = 0xe0000000 - 1,
+	.inst_iris_fmts = iris_fmts_ar50_dec,
+	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_ar50_dec),
+	.inst_caps = &sc7180_inst_caps,
+	.tz_cp_config_data = sc7180_tz_cp_config,
+	.tz_cp_config_data_size = ARRAY_SIZE(sc7180_tz_cp_config),
+	.num_vpp_pipe = 1,
+	.wd_intr_mask = WRAPPER_INTR_STATUS_A2HWD_BMSK,
+	.icc_ib_multiplier = 1,
+	.max_session_count = 16,
+	.max_core_mbpf = ((4096 * 2176) / 256) * 2,
+	.max_core_mbps = ((4096 * 2176) / 256) * 30 + ((1920 * 1088) / 256) * 30,
+};
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c6b9c4..0ac61f7deca8 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -430,6 +430,10 @@ static const struct of_device_id iris_dt_match[] = {
 		.compatible = "qcom,qcs8300-iris",
 		.data = &qcs8300_data,
 	},
+	{
+		.compatible = "qcom,sc7180-venus",
+		.data = &sc7180_data,
+	},
 	{
 		.compatible = "qcom,sc7280-venus",
 		.data = &sc7280_data,
diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..fac5d75d5801 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -1004,6 +1004,7 @@ static const struct venus_resources sdm845_res_v2 = {
 	.enc_nodename = "video-core1",
 };
 
+#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 static const struct freq_tbl sc7180_freq_table[] = {
 	{  0, 500000000 },
 	{  0, 434000000 },
@@ -1055,7 +1056,6 @@ static const struct venus_resources sc7180_res = {
 	.enc_nodename = "video-encoder",
 };
 
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 static const struct freq_tbl sm8250_freq_table[] = {
 	{ 0, 444000000 },
 	{ 0, 366000000 },
@@ -1237,8 +1237,8 @@ static const struct of_device_id venus_dt_match[] = {
 	{ .compatible = "qcom,msm8998-venus", .data = &msm8998_res, },
 #if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 	{ .compatible = "qcom,qcm2290-venus", .data = &qcm2290_res, },
-#endif
 	{ .compatible = "qcom,sc7180-venus", .data = &sc7180_res, },
+#endif
 	{ .compatible = "qcom,sdm660-venus", .data = &sdm660_res, },
 	{ .compatible = "qcom,sdm845-venus", .data = &sdm845_res, },
 	{ .compatible = "qcom,sdm845-venus-v2", .data = &sdm845_res_v2, },

-- 
2.47.3

