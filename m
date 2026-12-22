Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908750;
	b=nd2u5ra4QGgPDUEhbGh9alsiQPYCosPJHXvhAIsJmNqNebdddiFBO4gRxxJPVdbuU5wN
	 iojb1j+ZsymCoQ0AJBeQm+YDAyIjxHbd25u8JXN+DjN+sFiRaa8I19ObYkpBTAzbnYpdp
	 8r1vUjLopMZOvYHSO8zd3e9pBAkqSijNBqEKdH557wa+652AK3TFDSMUO5hsvLkDIes5W
	 WYeKbp6kz3tdu0apvwIDeke0W1j0BwuT66l+CPhNOg74NzB0qdaC21ccf8xPTnCKX6Ov5
	 IG0sgudTXiT85ZtwWkx2BoFVZPZWDIF6F82M1eYxVE6tt3rZa3STZ4P/Vs8bE1rjv+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=;
	b=bEOQVUi3vT2gLIu2yi7JKYXMP3KhUw4i58ESP7bgVxzC7AGt/rJqac/tKLz69Irs+vZX
	 1axnX3W0Iz0Ib0rSc14NT9TMyisqWbT510vaDcwMlUwM05hFIlPuxUPoPYNMERkGcyMfu
	 kEt3FzWBx5hBPvJ4+LJ4+WPdygA6LrpTkE3E43AjmWZaSAwvQ95xYRWb+kvh57US3LDIz
	 QMv452YcB0hoZIBiqcaPh41fqeHSKt/r5S/pvg4hsaflSfpZUDLpMrsHdj2zHn17NSqgB
	 I+w6YewKUSuWAo2Q/veWbW4L+ZmxL3+stW9h3tb5e+cI1asgRrz1E0bSW+KiSqN063g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wo8nA9hb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWSABTRt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D058606A6A3
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D058606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wo8nA9hb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWSABTRt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0ju3I509365
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=; b=Wo8nA9hbBmrPqbMn
	MeOn9ku/h+xVo7AuOdV/Mh7qX02YjNdtr4FiqxylEvYcffjrwEYx3erDGs3AIShH
	FEnQLR0Xq8Ent/hRAD8dUjdAa4B3WaITl54ZJnHM4XwDQB7NYL0QBHTioGb+Cxek
	PE06Jo8lG6n6DWqSeJzZ6Ysnw5Oj/QmM+JsYYhmeaLvRWue84ZqoYV35RZCEICvb
	BHt/zKN1+2K0KgVbmBhTDItgdSINPFebWkAWsdeGWM0MWsIO0VYIkwwhYuntkKUp
	iKq4NAEIk5dC6IBF+IGYpKE3zrSqwh4m6npCI/pEseixTKtL0/ldN98N8oO5Dykx
	zFQIrw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnguuw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531089004bso51996885a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908748; x=1798513548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=;
        b=FWSABTRtaqDFnpROBZcIf9ZtbZG/2bQVs0xWYq8ONfGHMiTAe4rHUbTv2QrKwGZnnH
         TINpOZC+mPH5rLX37zeReQW1ZbLatxtwkm9DLhL/xHURnOiv3z9lB3rtc5O/h6w7r/7Z
         0Lj+O1Igc0tzd+DwN1BWGZWk0+dRblRG2mIi1h0UkPCMBoOYf4w4gz77fF+tTxZH41FX
         XBHvBUD5YqpZT8ig+bG9gNJEwmiSE/s0TEZjraDGpTvjwlOhwLwVwxPsQIN4RD0Okxk+
         5KrfPtyZPTUn7oqwJGeqdY9IR8FkuBubYbOOw0efe/tumNAzF5+B83ESdstW9klvgmy/
         Yl4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908748; x=1798513548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=;
        b=pqA86HnHUmtnZmzehEOl2tf/cbwmzXLl6QOLDqhZrGSSQtCgCant35BplfkxS5mL0K
         sTWyLlgYK2TnD/KM424yALHsKDDieTFnJw59lZ3UiTZw+fBarsn8bZwPFFBpo02z7O17
         odpmAJ5hPJ9SqNikN/+Nr3CbIY071qb2fXaDd4u6gV0lJ8rG7Xb+fZWomyoIVfXbNNbe
         eNs1T1NQOje2W6J/fcaH6PtY83S27VBOm/8vZYQTN1Uyb80Nuc+xgN9121VvMWkC0HLh
         nW3TOo+jnpfYwbbCooMJlKLMg0CQJ7Np7u35V1tREpmDT8REahaE3bgXh2cevb9W16Nc
         IFZQ==
X-Forwarded-Encrypted: i=1; AL+hErHpWG6NcY5CW1+x2LoB/h2IBQhEtoX0WPADFKqC3h+VlnrJDfB1JUcEFYBDRDSVKTUi7U7PDmDdyezThUxm@vger.kernel.org
X-Gm-Message-State: AB4q+uFG5JPg3LIpOVzcEJb0l+NwzP8D1XrGGw5NMA1/+RRm1xALyTTx
	UCrcUFWorfsHE8C25picisqJbEgZe5xz3F83/kZHfeanBzD7Oh2CU+Lqk3aoXlUOhvZmW1v5Ji/
	jz20mL8Akd0G7zW44lVSFJwOPl4297RQdC6TgJTFjSnYmdweNV+/WRkAwj8HupchNmJqm
X-Gm-Gg: AZFdTZcSIC7R4DkDh/fpySspUGE3Bgww1CltI5HwLdYMoEoEScQ2Zi3dIotqswj0EQ6
	f8rHf+hT5RGlry7Y4L6ajsgU4Lc1x6KsAn8+Rpejlh1TE/64izcSLmpVaojnN9NW3y9ZpP+0g/m
	60mAjkuVsGlYEuJIZHY3kJkEyx5cEFBTmkKTJmSYwhK+4+O6m2n0YTR2H3JeOSfDDOXyyvyVE6R
	sRZ0Ns4VoNyixHGILplxUv8zp02bMKTCXIzm401VtezDd/vmtnExu6ixwORiO+5x/sHOrhz2q3g
	2fo/NX6JkK/sjSQxuJO7oMSwCvk+u92SqLSLCFlfXRZHWPy+31VgH2KES49ajEpAKq3B1i3ZuOm
	4JcXENteZEBrGdhxX85MC1IgSUsns/YMvMkF8UfxwsTXO/IJ8LhwJexLIaM85ChFtGx7oIZPSY4
	TEUFfiBvpd2QsInX2q9znNiooFzjvB6EL0K4xjOfAhT//A20Znx+Zp2B8Ukb/FUGsQJZ+0DqSg
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr391890485a.17.1797908748271;
        Mon, 21 Dec 2026 19:05:48 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr391888185a.17.1797908747797;
        Mon, 21 Dec 2026 19:05:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:33 +0200
Subject: [PATCH v2 1/7] media: venus: vdec: hold a runtime PM reference
 while talking to the firmware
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
Message-Id: <20261222-venus-8996-v2-1-08c60b614b83@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3626;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=axYYuuZY/F3yLN23e5HT3YX/AoOjhOe2UUctVKhTTs0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekCPAKB+Wh8ez2xPogTm26y2IID/HK1PCKrH
 tNbvTyO55qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpAgAKCRCLPIo+Aiko
 1ZWdB/wL+iI8XQQtx9rvnY6aFEt45chvOW6j9aIpJEZ3QYqB7INzHhTY+PMPVkmOt6z8x/Az6+P
 RKQiU1Zo+spUA/gvbdIZDVZHmLbo7Zt5hikqTv0TRrxZFFnk+OUgyAtl79ipCdLX8bM3gKLU6mJ
 rL3tb4MjmwfpS/x2+UqXmjdh2+kJewffOsTgexkYf7SbDyWyaDBKzwCWmChoWouNEWMZSrfL/Kz
 NhL4w2DW5x0otnOyAd5/gZcbureyR/EPPyRfaGL5U9KjjL5mBNvtDnd9SgU9ACiPlIV9xHQbx2z
 KDrihfTsmF6YBadTxPxqEa1Wa45xRekfuOkKLJUdHdLj8kCR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: M13zei0PEbvtk1mn8YRlyn-9KKehNtFM
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b29e90d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=yWd_1A2k7PQyZuTM2D8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX+0qUi68+q8Bn
 sqp8tYUc5rhrCWOHm4LoDZDkaOz2IUzB0lAG8ACWLHYDfkenjjmomm7XZFL6OQtvV3krArVT5us
 8/4c73K7L5iQplRf+ZBQnOe0Fi0t4ZU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX9Db4RmXhO6Hm
 7vM26rNZG3oE1U+9RVDpgkDYb745J7B0jPMp7J9pYlfErqcMiNKJjSTsXXjzufvo+jDaBBsuS2A
 3Hmz117HMLadM379x0wzB5mooqXFlrW2ZAhBHSB0M6TrDczYWlUcokVRSj94buIUIFPwb7jNRjj
 Cx71PZlZK0t7hB3YAV8Uh8JBhMQ6rMhb7ld7lGwOy2eF3GqiGeSFlv21xoDtg7geJDHxjkONWa8
 HFdy5Gz1+a2/35INacIqJfFi7ZLEWX9jFC1F3z+14mF+oiD1qIBPnlf7phmueXngdssKiNX30fO
 6vDrlURWSdyBkGD+iVkEaodWrn6zI5GKKdVJHsZjL/+5ZnE+m3nchrZAAO529SiUuUWJn5JtAC9
 cTgTceR2V5InXzwJxiI8AqJQxUaF+oRDTW+zKAlPbk0Ol1gdh+z06snhWsseTF5OBd43YN4XC6q
 Mqqv9wD2IU9lf8asxag==
X-Proofpoint-GUID: M13zei0PEbvtk1mn8YRlyn-9KKehNtFM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

On MSM8996 the board resets without any kernel message while decoding
VP9 streams that change resolution (vp90-2-14-resize-fp-tiles-*). The
reset hits when userspace starts reconfiguring the capture queue about
two seconds after the resolution change event, which matches the
decoder's runtime PM autosuspend delay.

vdec_stop_streaming() and vdec_vb2_buf_queue() call vdec_pm_get_put()
to make sure the hardware is powered before they send commands to the
firmware. The helper resumes the device only when it is already
suspended and drops the reference right away. It does not wait for a
suspend that is in progress and does not keep the device active while
the commands are processed, so the autosuspend can run concurrently.
On Venus 3xx vdec_power_v3() then gates the vcodec0 core clock under
the firmware's feet and the next access to it hangs the SoC.

Hold a runtime PM reference for the whole operation instead.
pm_runtime_resume_and_get() also waits for a suspend in progress to
complete. Drop the now unused helper.

Fixes: 63342afea65e ("media: venus: vdec: Use pmruntime autosuspend")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 38 ++++++++++----------------------
 1 file changed, 12 insertions(+), 26 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index fbc832cd6830..0ad2ea719f8e 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -700,28 +700,6 @@ static int vdec_pm_put(struct venus_inst *inst, bool autosuspend)
 	return ret < 0 ? ret : 0;
 }
 
-static int vdec_pm_get_put(struct venus_inst *inst)
-{
-	struct venus_core *core = inst->core;
-	struct device *dev = core->dev_dec;
-	int ret = 0;
-
-	mutex_lock(&core->pm_lock);
-
-	if (pm_runtime_suspended(dev)) {
-		ret = pm_runtime_resume_and_get(dev);
-		if (ret < 0)
-			goto error;
-
-		pm_runtime_put_autosuspend(dev);
-	}
-
-error:
-	mutex_unlock(&core->pm_lock);
-
-	return ret < 0 ? ret : 0;
-}
-
 static void vdec_pm_touch(struct venus_inst *inst)
 {
 	pm_runtime_mark_last_busy(inst->core->dev_dec);
@@ -1345,8 +1323,9 @@ static void vdec_stop_streaming(struct vb2_queue *q)
 {
 	struct venus_inst *inst = vb2_get_drv_priv(q);
 	int ret = -EINVAL;
+	int pm_ret;
 
-	vdec_pm_get_put(inst);
+	pm_ret = vdec_pm_get(inst);
 
 	mutex_lock(&inst->lock);
 
@@ -1368,6 +1347,9 @@ static void vdec_stop_streaming(struct vb2_queue *q)
 		dev_err(inst->core->dev_dec, "dec: failed to stop streaming: %d\n", ret);
 
 	mutex_unlock(&inst->lock);
+
+	if (!pm_ret)
+		vdec_pm_put(inst, true);
 }
 
 static void vdec_session_release(struct venus_inst *inst)
@@ -1437,8 +1419,9 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 	struct venus_inst *inst = vb2_get_drv_priv(vb->vb2_queue);
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
 	static const struct v4l2_event eos = { .type = V4L2_EVENT_EOS };
+	int pm_ret;
 
-	vdec_pm_get_put(inst);
+	pm_ret = vdec_pm_get(inst);
 
 	mutex_lock(&inst->lock);
 
@@ -1451,12 +1434,15 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
 		v4l2_event_queue_fh(&inst->fh, &eos);
 		inst->next_buf_last = false;
-		mutex_unlock(&inst->lock);
-		return;
+		goto unlock;
 	}
 
 	venus_helper_vb2_buf_queue(vb);
+unlock:
 	mutex_unlock(&inst->lock);
+
+	if (!pm_ret)
+		vdec_pm_put(inst, true);
 }
 
 static const struct vb2_ops vdec_vb2_ops = {

-- 
2.47.3

