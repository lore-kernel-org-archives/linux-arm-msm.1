Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594996;
	b=ndSVJzu9k06zve28tZsi9aFE8KFOCXEiT4rhdDHmChyoXIzWjKmEqpdwxzUN5HIFKNMw
	 RoVaOrbLPRtP683T346UyPpCqtATxgBmdxy5MlyrLoKRgK6ymsoTuRafAwtl0fwoxSPV9
	 KVAyAN/rtHzWRuvIJzpmqWYe88xGyClAVpkptzPnMIWTkfb8FalPvFGDvO8pWnQ3S+F/Y
	 9Nwpt//EOlToy2xHsumFGD0tbrOysaSHXfKTL9XN+EEpoh+TIHuTh7xFgaWHmTgd+Amwx
	 t+Zn2fjZQPH2uNFtxfcfXjSsUcuo0tKQxFIrNqklBCRazYib9pxN//3xYnDZ55OugQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
	b=40IF5+JEkoyyjH1I9FGhtLrZQqni/aV39V/zCDE41GscH93i3iilen7IkgEVVgitiAUF
	 SDYF/prEQgPyBrKiEghSKSG/I2TUbeVMpcsnWg0Dj11r1gtqcrEJmcewfk1TQekqQzo0l
	 0X+UVVD4jxyH17sVMyyBb1eVTVHkOTOM3ZtR0RhUg9ADCQIndItCz2o1LfxLshFaEWeUm
	 gARIhvDz+KHiID+T9dI9wTSu+YOVmF5NulJCZkEKmx3zKJrScDGlZcxMFmL5l6eygm9eC
	 fSdViPOSGJuG+91uHVSSl55oPbbWBmxOVmouxRyJi7IijIU4MgEfyUeWlb4VlZ6k8qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjnbYbrU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDXbH88g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D543960A6F5A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D543960A6F5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjnbYbrU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDXbH88g
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg41P173456
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=; b=pjnbYbrUBa/JMfNc
	XSMq0QNtZON7s71/f4AEy1dMMTrSj7AHT1r1rl3MCIp6nu+wamEAQL/0iAEI5UuP
	iSZ/LXkQ668H8KznBlLRQnCG5CjQOEwocvDt7E8M/n/uap15fyGCf6VIC79jgikg
	wqxGxnV+STGS5BWp4t9N3A/KvmCbNwa9IK+FNWXNnmuqhbcAZhKIksEa/t3lE4de
	3zn+IkYBHCJdDU3BXbWjdXyG/vo+XqzCL3Q/W/NgXdgtF3GApFMYEz+KeqANdb2I
	+4hJP8nkmIMv4NI0CJOHH6TK1MQc0+SUOuv8iCjGNy0Ep58XgyKYI93fUXqi6LWE
	aMDcMg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso176736485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594994; x=1798199794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
        b=YDXbH88gjWb/hoyGs7HQ/0LvR8OINGU8uONhPgtq8LTUpB7u0MeG5N8oOKEUuhLg6J
         n1WbMVMK6XbMDNWDHV8ZdGqRoARMcBWb3RKRkG8Ux28PMrsYjV7MBZC5Z+WVxX2ANeSt
         Qo8zEjJy/Hv1rQiy1u+sgS9Y/bylB88Txatrrq7Xzo2VcIoGb1XAXvQeNQ0bu/w8dqPp
         Rc6ma6et8E2fDtuk2Q8kuc4euTmbe3nDOVbPjSY6OOUd4G/fy7YUYCGCFjr/3HzGZP2K
         vhiKwVkrIVu9XWppbERKNVuwK7IvBVDDq5iPKJJB8KCbCa2LeF74CtU4hdAZEZ/ot5Xx
         AAYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594994; x=1798199794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
        b=Da7Tq7pe7kHdBdWGojwcXgcbZy3DbPnniQiYSN01OW71UbeKcIQEwUDxVwvVdn1KAB
         SDV5R9BDyt8hL5iW5vBCHxVZyiCFqDFiaMo4BdtVwYUq+UalvxHGSdrt9q8FkPiKhFwu
         KeXwolPdEJSOm5vUQ12JDAzYN9Fp5YxP9QWT/4owoVLW69LZymarOHqV4ckQMYEgKM4W
         zolSMDpR5etaEyMPho/OIUNtMex2Ju2/EJ/+r7wBT3fH6smkgrDpXda2oPIo3O8xydqY
         UnmCQm33f84hbkeLeP/pyHeBnZTjAI+wyRWzlfda6lCv9gyxtPfHKLqMOLMEteomiOLH
         lpCw==
X-Forwarded-Encrypted: i=1; AL+hErHABbC28wX3Ux2kHzV0cWRXyHwXY3GYhSs+1h6rs8D9sfFOlWJu402od69TVDJUiUUp8qweAAlH9CxiEIRf@vger.kernel.org
X-Gm-Message-State: AB4q+uGbqOeUa8p+FjjPHHlSqS9LrV+ax9A3/io/SNuEidKd+ZAtGUa/
	jIbM7p83AqRn9m2faNx6Z+AbmZzgGzPjmF+tDLphKcCo+SBzin0DC8RbvUHj39nL4kwnScJydOG
	4eJuEHW2QQVJdM0eaGKjAI9VaKz9IdUhqDiRlPS6lEsClQvA68bg1bnJmHYdGUybWWD/cnij8I2
	+s
X-Gm-Gg: AZFdTZdKvjVOaHJ1O/QbFhrZcVvEFgRUPFjZjIIc7BCKl2iBPzclVZXh/8KwifAywAj
	t7Su9ZkdVU+8IQ0YBODukdQXSQOVcIYsdh4bYp18sGr1djYwxM4DoE2sMR8AT2J6kfCD2wsvgi5
	ReeI3TV6KFyrMWat6s53DPxsSN1Sfqv+Rxcjjz//0tsU4O/qjUroxSOJEZKlsJB804GOlt4Yypf
	cmJGHPM+Oq8wclN8lWAyd/RGoXCCjF7rPkrMR0TBieDxopc54RZtqyPU/F8b8I/9CcSrHQk3Tss
	obswTGwdXDqDznVz1EZGYA+q7S1BlZoDbBAGkPiaINjqM0C79dY/fWJsbR3y4lV+OD7PNckakBX
	uAeIfRX47JlLYY4w9he+o0kLFP/DRuM+zLYxin7TgkVQgp6Owv/J+9j9sV1TQ3dOo+5QlPevzfD
	HOT0Cb4f0NzRthBh7Okqi9eWM7xlSH4ZRuOYSetEmx5tMwQrQlIqKEA9YBasy37TvrD77A8Doe
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr1193895185a.34.1797594993584;
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr1193892685a.34.1797594993090;
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:46 +0200
Subject: [PATCH v2 23/26] media: iris: release internal buffers before
 ending a Gen1 session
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
Message-Id: <20261218-iris-gen1-fixes-v2-23-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5719;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iFGgjEbMvNFeNDtwk2qmZRw/Mb+HAzVXwwtpDi0AhVg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR89Y4Uppe16+cBEkHbJ1n+yjib0izL7mpUXd
 xRk1h9QQLSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPQAKCRCLPIo+Aiko
 1WE9B/4qXyvVESgvV53bMp1yNCVc5aWnH8bErxbn5u9EwIVpS7L+NBBTAMmWKglFf0wxvkDSLZp
 ed4HpRTObeG4yHEEIv8G/GkMMuk6RfLfSynE4l4NsXUyQoSCsfWWNdIu1S9/tR0K/liHyhPjr6S
 YKQCJAV62eaiJQSS5tppkq5WEs1d/3LZ3c9dnQYoIwCQ5ChPIJYaPDdSAb4lJ6lsSya15JxBED6
 cPnRe+pdNHrZmgXMDEBXkkZgiiRY40u6LEUsIIY23HtUW3HknN1gbLHe4hyv/jK+5J0/EkrYYkf
 j428enppNuKLzs56ioqh7uIprHHNn4RIeIZrj99q7czOzoev
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: xyWWc2rkQGHwherG9NWGc_iG6u3ct-ku
X-Proofpoint-GUID: xyWWc2rkQGHwherG9NWGc_iG6u3ct-ku
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXw4844R6dxBlW
 Oe7pmlPLjzRd6LyJL/WMVVgkdrUUU6dpuZTYckTtb+Edetf+DCPdXO8GMLgVuhMAN6qicNc8mfw
 2TbZfdV1w1dbq7whfweAiB3ZAhohOruuyrn/M/a8a8j0g7HhVB/zHTEJ73rWFiEoy/cli83OPaw
 vBwvC166F76cwu4Dj7VBKNhmAmNiXrEjq+/dmmfqqIGGW5DQ2RmY6FL8dvAGC6OTOH33Q//L/2F
 r6+tqAn0ZvJF8VAxPoXH1ZKhNblS3+wLfHllS/iIuQnh/f9j/Trgp95GXEiYM7M/F4ITdjS3ewU
 7OQH5410/YszLBhHF4gpXoAzBaU1sgMln7XK3cyQ0gKleeYlrcJymFR4P5z/jy0gk8WjtIWQPOy
 daQKvbrPwsijPPoOg7R/8jGGe0+pjALeWlXlcK3ZWx960AMWOVIHL6fIIOr4hsgIWkK9dkFnEBE
 VK81EI0VxCHW0z0QlPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5gFZeJ5oS4OI
 E0IPmWPZm5AYZkvkLDNVxzo+82I3MEM1N+KSb9dChtl92ViJf5SVcVuLGHOXZJCFYUteb19LxjZ
 hsZkwvNbgWzbEyD77MwOLIlNmP5SXBo=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f73 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=vxPBB8VmUKHOYRW0FwwA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

When a Gen1 session is closed, the driver sends SYS_SESSION_END and then
frees the scratch and persist buffers it registered with SET_BUFFERS,
without ever releasing them to the firmware. The firmware is left with
references to memory the driver has already unmapped and reuses for the
next sessions.

Release every internal buffer the firmware still holds before ending
the session, as the venus driver does on the same firmware. A failed
release must not keep the other buffers from being released.

The release waits for the firmware with the instance lock dropped, so
another thread can free the next buffer in the list meanwhile. Look the
next one up again after each release. Also re-arm the completion for each
command, so that a late response to an earlier one isn't taken for the
answer, and keep a buffer the firmware refused to release until the
session has ended.

Fixes: 73702f45db81 ("media: iris: allocate, initialize and queue internal buffers")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 38 ++++++++++++++++++----
 drivers/media/platform/qcom/iris/iris_buffer.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  8 ++++-
 3 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 6137666ed7d7..fb406bf4ea11 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -743,19 +743,27 @@ int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane)
 	return iris_destroy_internal_buffers(inst, plane, false);
 }
 
+static struct iris_buffer *iris_next_queued_buffer(struct iris_buffers *buffers)
+{
+	struct iris_buffer *buffer;
+
+	list_for_each_entry(buffer, &buffers->list, list)
+		if (buffer->attr & BUF_ATTR_QUEUED && !(buffer->attr & BUF_ATTR_PENDING_RELEASE))
+			return buffer;
+
+	return NULL;
+}
+
 static int iris_release_internal_buffers(struct iris_inst *inst,
 					 enum iris_buffer_type buffer_type)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	struct iris_buffers *buffers = &inst->buffers[buffer_type];
-	struct iris_buffer *buffer, *next;
+	struct iris_buffer *buffer;
 	int ret;
 
-	list_for_each_entry_safe(buffer, next, &buffers->list, list) {
-		if (buffer->attr & BUF_ATTR_PENDING_RELEASE)
-			continue;
-		if (!(buffer->attr & BUF_ATTR_QUEUED))
-			continue;
+	/* the release may drop inst->lock, so start over for every buffer */
+	while ((buffer = iris_next_queued_buffer(buffers))) {
 		buffer->attr |= BUF_ATTR_PENDING_RELEASE;
 		ret = hfi_ops->session_release_buf(inst, buffer);
 		if (ret) {
@@ -767,6 +775,24 @@ static int iris_release_internal_buffers(struct iris_inst *inst,
 	return 0;
 }
 
+void iris_release_queued_internal_buffers(struct iris_inst *inst)
+{
+	const u32 planes[] = { V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
+			       V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE };
+	const u32 *internal_buf_type;
+	u32 i, j, internal_buffer_count;
+
+	for (i = 0; i < ARRAY_SIZE(planes); i++) {
+		iris_get_int_buf_tbl(inst, planes[i], &internal_buf_type,
+				     &internal_buffer_count);
+
+		for (j = 0; j < internal_buffer_count; j++)
+			iris_release_internal_buffers(inst, internal_buf_type[j]);
+	}
+
+	iris_release_internal_buffers(inst, inst->domain == DECODER ? BUF_PERSIST : BUF_ARP);
+}
+
 static int iris_release_input_internal_buffers(struct iris_inst *inst)
 {
 	const u32 *internal_buf_type;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index cf6e27f79f7d..3fb8f4e78a8f 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -118,6 +118,7 @@ int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffe
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_free_retired_dpbs(struct iris_inst *inst);
+void iris_release_queued_internal_buffers(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index c540323d00f0..df497e60dcb5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -143,6 +143,10 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 {
 	struct hfi_session_pkt packet;
 
+	iris_release_queued_internal_buffers(inst);
+
+	reinit_completion(&inst->completion);
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
@@ -451,12 +455,14 @@ static int iris_hfi_gen1_session_unset_buffers(struct iris_inst *inst, struct ir
 	pkt->response_req = true;
 	pkt->buffer_type = buffer_type;
 
+	reinit_completion(&inst->completion);
+
 	ret = iris_hfi_queue_cmd_write(inst, pkt, pkt->shdr.hdr.size);
 	if (ret)
 		goto exit;
 
 	ret = iris_wait_for_session_response(inst, false);
-	if (!ret)
+	if (!ret && inst->state != IRIS_INST_ERROR)
 		iris_destroy_internal_buffer(inst, buf);
 
 exit:

-- 
2.47.3

