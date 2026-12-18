Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594962;
	b=dvOp9u+hCTw2U+W4SM4SZ3llP8Xj3eajNb/40Nhc69McXJFI40xC/qMU4+FMLZeBWJm7
	 9Mc26+gGQ2v8PMFtW4ISXDLudXRmt1ifgvt4Uj7m8WpzuDRK6iJmTpD2w7PBtzVYFVEH7
	 aoTPJ3s9bfkBUjZ18MglWOpc76dCHito56uYIYkS+Wd6OPMwOTpKdN0kv3Rx8d5aJcnju
	 xDsux++eh3yan++Z4qWzp+QgtjdDF9z2MZtpvURomRXVKdSnxGgKLXJQ8YNukf1AWzSB0
	 MWeo6/4ByKcYmggt/H0FuGulUwM+1ttkP72FRq9gUejSzncoy7XXqnpqqg4zcrlW49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
	b=FQPoSR1JDBWRxcuTjOjczz4JQ4hNnnVGpZzL1skVqte1VwtJCHH7uZS8H8RsOP2NhNkb
	 KVoEIhSMP/+f1A81uEfOP35XmLc/CERK4WPKS/QK3qt5DIo93zxF1k3gei2IKQzVcxkAx
	 8g2K5Zt8wrgiNPYKaH9Xv0yUHTUK0ymx7xWcjJyenLgMu6Wbb6BCU977/yyBp0Gk1V3ur
	 6mF95O8QGHwtjM0vP1y/KabZRT8W/4QTRE4sALpQy1aQ2KIodZb12+HyltxCAWaUC07p2
	 hahTfQ+WOBwgTaGDrqD3/qYoj7IAXc7RsEKDZjG6mvLypF3udFzVZtAN8NkOHAENLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPGVVsyH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRQchBbb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A67606A69C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A67606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPGVVsyH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRQchBbb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6jN173561
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=; b=PPGVVsyHZ7XNIM94
	lDNqjEbVR5OwjHrJavXLo+g9pKTA3imaqS1XWD5adBCwEMLLv0HBMUd9KSKeEOo8
	niEpRPKBjKh6wr47DFTEkj9TSd2mPd3f5GM4GOBLhcg2dMdaIfJ9848C0RvA9fOL
	VdL+bSQpwF9sxKA5uNNFKngC/iRUSfnGBSU1liAKln5c3/pIX13De9a/h6nT1Z7J
	tQZCXosFm1jjVSTOFBkZJ+4LtSnPI/5qCD9YMyu6icBMAVJMGz7mZ5QRgROQd8Pt
	09qmvSIbrHZ9rYHVXQpnUsfQ3kS8OmAqYU2E1xxzxw8gUglaJT6wNhj6a2zXKe7Y
	11MxKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmd5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495dd0f07eso420121985a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594960; x=1798199760; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
        b=QRQchBbbCsaQUCtA4AXdEqrDTwbyGz7csiw+VDgSWBTtnrWkmv/oX/WlNwzBj9HmOt
         oAqeUVKFvUDL/bBH4Mhw7yJvxGEKciEKZjTtQXq6HvZjlwidciIgB5sgA+LMRdwXJ4or
         r1bv9oBjrKubK8fC/h41pZ5zlWXFXs4RDDTY71TeV/LgNqEkg4ydiYmqE9gUylGW+UEl
         uAc9Pg+40UYWq3iHl7BjpzLeRfZe8/ZFyRiD3u3t4qjksOsKTk5CQmoqBEfTKWJA6sby
         GOZCHB3JKcHxscnA/ohlI7Ft0emvUjCpPwJSV7bmP8c/lM3+DhYhTfcgmB/kWIDpyN29
         mLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594960; x=1798199760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
        b=lzMGdd1+lB7zSQiMFhDgtejVZK65cUeooWP99XeKHAWjGH3fLYRf4QYHRHJKC9CWtS
         JtX69QAGtujEp4pgyVdGjzpabHHZ/d4t8Pofe5qHfZCrJC/TwBFcXRihRFTspfqiKAoj
         cZke7zGGW28xWRAxlBAu80ZNhbfaI+um553UA+IPxhuXV3zdWcfdD1W7NsFsTOQtvuP6
         6fWypMq1yliQ9zVfI/q/TkjlNHMSfLhmMjgOA6yzCrT7lto9MZ+T1SFCgduKD3iVQZDF
         ESr+F9afaXJeJUtJ0D6HDKrI1uPNhx3aXzJatwlC8CAzF/M+hstBdeHTdHRHUp+SlXFJ
         FQJg==
X-Forwarded-Encrypted: i=1; AL+hErFJS9bXikvxZiRdLtpoes1+eIM88kRdX9CdIOFqgF2wT5G9WJJAEhhsfno1yHUAl0khwcM8IysK22UElRz9@vger.kernel.org
X-Gm-Message-State: AB4q+uGZCH9LIEYVkn25pQejB2fva55PRsSUKdUh8urbTnk8MeksJXkW
	ZVRRXk3FqRQRgImrJ5oRJIv55QmyoiuCw9mNrYw3ofC10exGMVyxo9d2oEbqkzyriQdoqYMUuFw
	QY2fgRF9RNiuNnX7F6lfIqWFS3wufCKxYYabVSXIGylz74ZwRLznPnQG04IW17NI8oHPq
X-Gm-Gg: AZFdTZeHtWtk1RG4p6jEHSJwsCcHUPKNxOFQIbCZ2CmuDZlgZHoxaPWU1qNXsWkmpep
	QEMDKEGQfg19DnOxOmnTqqVR7vre5OAbTpy5lozJemgEGTK7YIq+lcJJdFff0i4AyI0Pt25pwK5
	ivEkrSsT7q2+qecI5LTHnSafh/KedKPrnwbKA3+u8A5yc4qdPb+C2zCQMhS3y0ZxSEBeT1juhMA
	a+fxAS0OPjdIkK3/V5s8PQrxQU5LZeTL4bkLfwxTE4bATiqRJ/gq9sxpC5j5rC9M8M8pwjtSqFa
	sG4opTXW1oDEI6cPAp4w/QVlKgXtdl4A2gl7iw/Z/lkB9JGVt7PT8/k7aMvLyrDhTT01PGtWzWF
	1NTR9/Powsac7d8E/zCZBiGSOS7tdBlsVdBn4epVJjrrRK7ARLSjPvCr6ZrSGJ9C17Xk1SSKuS2
	Mu1zVzE/x+pQP3wR+lRZizyZ8xAP6NzIzdRD07HbuR51h/OUh+IjH5wogcY4L8kWQAkECPHPIl
X-Received: by 2002:a05:620a:444d:b0:949:ba09:c68 with SMTP id af79cd13be357-94f13e1cb67mr927391685a.76.1797594960079;
        Fri, 18 Dec 2026 03:56:00 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:949:ba09:c68 with SMTP id af79cd13be357-94f13e1cb67mr927386285a.76.1797594959379;
        Fri, 18 Dec 2026 03:55:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:30 +0200
Subject: [PATCH v2 07/26] media: iris: recover from a watchdog interrupt on
 Gen1 firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-7-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KzcR0wOTWj9M8nn2B0irIjJHtb6PYCYwGJ0NOj/OjYw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR80V0DlNQI91TAp29uAaVJ+i/IDK6WM6GmAu
 6yK93PEqGOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNAAKCRCLPIo+Aiko
 1b1eB/sH3wWMTicHZqYQ/ydo6fqMKDM10Q0t9Q+8I+N54Vzfpjc9O0w2y47mMzZY4Rl4Y27rI6B
 bxJyfNrSU/3jpseGb0I3O1Wh5yMOHqZA1X8kz4P+HOqjuQoM6DQ+Io/pyuJOw8+GVXuCGXBuhhR
 muXFL3ODSFRCoZZ7JL7YpNjISH6hEMdt11VltI5Y+siCgFL38r4vxH1vgbYe7GmzLh2WA5KIdmR
 zBtFWxEkp9pKeKhkfYQtMcR/tCRZMxuMKVvYZiuPeOyOVQTlcrmjUO0zbBuVGf5nwfX1hWabWq+
 fXHIfLppDkNE0XCAG6IvwyxH8jUpkCTpqEPjA34fi5vCgyxB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: kHyLQqUpB9vIaReSldwAzX2qNvWLMLft
X-Proofpoint-GUID: kHyLQqUpB9vIaReSldwAzX2qNvWLMLft
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXywJ4DsQWwdrU
 T6IIhb/z97roWIxLqaWlvpPM/o93RE3Kf4y3/PUDL2pTdZN9H/PT2zfX9U7GQQ3ZCiUdl/hSI+z
 HHeKCB9qOqNrnxC33B911wNkNeEyUhZC5MfqRzwZb6bOq9rkJemxQmUy5hGsW3jKgkdqUBFpmz0
 mVKgBPFGCwrgCYFdQtoBsUn4RUkHeOvPqKPvZUoDELb2VBtb4omiwH3aetKOr8Euo0L3MmMzqCy
 pnAbFhTnzPF4yBf3+Ft9r6BYGPL5GOkn8QktoZwQc5vsUWwixETyp+fqC4Igi+dB6zs0V9Qb8Vv
 UYuZysx4af5SDXueA9QQdWF47P6byTuSKbASqHRARWKI56BiAUFmX7fkZbiQE//+fQpnUpmY46c
 ELGSfFqL/leg+FI9Kk95FXRj2QC7fEixqUHb3/rb9+ZyZCX7CJk+oAi4lwmL2xvVvk7vq/mrEhk
 JDu0R26VKHlLO3tz2jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3yJEjHt+RA4y
 RXQuiRsdUUO80Xvy3ln1odcSEcqbwEWtTWNy30B/PbMTlU0fKpyivuyMXcsOCkbGNLyj7tJg2Vn
 D4YUgHgFnUPXRD7JOaMbxlL3nxQPeQU=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f51 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=c9JU-02N-qKmD3hRA_4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

After a firmware crash on QRB2210 RB1 that raised the watchdog interrupt
instead of a system error message, every later session failed to open.
The interrupt thread leaves the interrupt disabled after a watchdog,
expecting the firmware to be restarted, but only the Gen2 response
handler checks for the watchdog and starts the system error handling.
On Gen1 the core stays in the INIT state with its interrupt off, so the
firmware is never restarted and every command times out.

Check for the watchdog in the Gen1 response handler as well and handle
it like a system error event.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 73fb9884098e..b6235bf2f14e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -11,6 +11,7 @@
 #include "iris_instance.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
 
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
@@ -771,6 +772,11 @@ static void iris_hfi_gen1_flush_debug_queue(struct iris_core *core, u8 *packet)
 
 void iris_hfi_gen1_response_handler(struct iris_core *core)
 {
+	if (iris_vpu_watchdog(core, core->intr_status)) {
+		iris_core_set_error(core);
+		return;
+	}
+
 	memset(core->response_packet, 0, sizeof(struct hfi_pkt_hdr));
 	while (!iris_hfi_queue_msg_read(core, core->response_packet)) {
 		iris_hfi_gen1_handle_response(core, core->response_packet);

-- 
2.47.3

