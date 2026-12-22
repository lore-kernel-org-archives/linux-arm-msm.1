Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942991;
	b=U+NfADOrXSk16sr7n6CHtO/waT5gmSGa1Qq1tvYhzoTrK1lozedwki8V9pB9VWZvW9uR
	 w4qBSACBzXC9SfCLGnemxN+xsPRaT5Nl/Eitzk/f7R+ttuaFq9HvH7y9o53TJFr5AIXSy
	 5oeOvbeHkD+1odcy9fMQI+iRrJeKu9Jq79DiMLqqDOvkuTVbaP88Xcbb5RNKpkJ7V+dGt
	 IdKaXcUg1kj2C17fpo1dlRx9qHiV68DP6PPy9kc63Qt8MWqO15PQKBMbj335FrfJpgWJ4
	 3JqujQlzL8XXpd6kKSsx2+DccwvJH3cmr75hSekQRw321a93LxLr9riGLgWqilZHcrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942991;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=;
	b=kY98FZ1JYERBFqjgAfNFHaCuNzeAkmI133nvM/BzcN1tdWnNT/lt2PmFam4tRIWOaDxL
	 4cZHYXDwQG4HatAhebDATHVo0irUqcFJ1W+SNkrCWZo/UxI5oPmWO/LaWtqypsO2HoCQO
	 CU/nR/9pEu9mRHFtW0Lt76xQS93k43yr7NHk/4wi4N2fS0WBXzrNnqPAAvoXbpkvJrR9i
	 fXeB56Ci9/pjlErWvSxKaHBqzDjOhRkTOQ2dQ5EALUsQe1QD9zpMsIMhKFOY/nG30ghno
	 gaA09bdjUJLui++WUrzz6WMmS2tjPUFGpcqSqJzFlC7pvFIC1UPRCbb8FKtXOSsGmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+4IVdgL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfjF9dgE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6726F606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6726F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+4IVdgL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfjF9dgE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCaLPM1541730
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=; b=K+4IVdgLdD2W7cDh
	BM4tV6l8h+9Huqc8fXk5ew+l35r4ptG6GBV0FGFDAl0RzuAT/khNWrx1qAXA9XwO
	d8P6RwCjBfvJXuy1YFxHIJieNPLXVKXGTgYWr+2GBbf9OvV7H1rRDaQdLDIvHMQm
	QbM8fGg02iNreErToNQw9fupKdtualW0/S9sQg/S+4V0f+E7HxGu4cwpcZlBkCI8
	l10ugeQKVVyYp7+DwdJr2Teernxzx+shCRmRY4CoA4wRKTcSZPs4ruo9qDlvTrHp
	VZtAm3/hf8HWsDKbhEP4cEfDnF0aBGGmicSYS/re4zIQCW0mk0nWBKQYUuxoYlaw
	Uj1KaQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ub984-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so176809685a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942989; x=1798547789; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=;
        b=jfjF9dgEIaJwO9Oz0sNNmzJ4sBEwzl5zgcF+Lagyvgw+Rq5Xf3uAlDmXheB3psMngu
         yNmO23S8e06ygjtmo11fRgHySDviuH0sJlzcr62biycGNPvq5ZLfvj7/iSZ/moOZzAoW
         k1qH3tM7Q7wM34t1lKcm9Y1HjnlxAh6ffjdLNb6IGGEBzfh98ENOg8Eo1+KJBW+DpY2h
         AgTDvPMKE+TwljOZBm3bYt1dtXdDumutHM/lXCx98fLurx2jJkQ+3fj6bhpN0+zgS+zW
         PUrfWdpuvDUWFBEIPIniayxkMJ1/o2RjTFRsADcCYywA6VEZcv4K4n5KzgaqRMUiONHT
         q8nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942989; x=1798547789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=;
        b=U1nMXHNlHpOATwxeTajKoMNy+NohY3hveSNUMVLdHqqYnvUK/2zrLIBddNrfe4W8XL
         7lsE2bmT8ahEN3NcLP3xKWim6UuLrVEZRO5bj78WAJ02GEBYKZUbxd8XUuhG4VsgVUOx
         ZdPWN4Jx3kzMglLNJobWR3fR1aT0lgCHA6hgpwZwcIKdX7au39o+UPIkpyW7ZLyLFIr4
         gPDn3t92S6bfsXicvoyzc/jGis7T7oNNRReXrG/CBti4QrKzxK9FlfTtG5cs3hopLEJg
         wP6p/W9KPC/9ovabf30R12UgUisrtVZ/nfl240NxrZ1awLcSMqmlF87w9GlQZ2VZ71SM
         ibVA==
X-Forwarded-Encrypted: i=1; AL+hErEM6WpNHGU4IwNSikEZROWKE/SDtRjvjQI1/xrG+yVCYkawRfYRpOMCNO5RTc3nKX+WbUNLR3x8Uqjr6uoM@vger.kernel.org
X-Gm-Message-State: AB4q+uF/e6KGYICJ9xWIj4cCoKLwKR/j+Na/9Uz5U/ye6buYRWDLXwsj
	XsK3W6LIfHZc8qcvmjRT6elRuPeg09aqDvhTJpJnL0pkraVoG0kA2gtwmZdRpcOc93Mfrnjv+c7
	qTVLhaQjKKbvKs0ez+i/8nGlIKP8y2zathEjWm0R8y5L7uUg5Fzws/17hRjeEvbTplJm+
X-Gm-Gg: AZFdTZdYOahwiM+vDN6RoeD4So9AMOq4Q1hTYOlQwdiucGMbCP4iQMHIvJLuDFguTv0
	gZaffzLARqCJsfU6+ZkCoxFlO+Kdyp0sQJ52C0PlrDpA3T1g3Yla/1ZI8gQdveMCf3SO3FxE359
	DJeVFWd+vSiPwKTw9obo/XzRU33WNfJ/x8sVITRI+zfHIZHzqBGia6lpbN3cc3A0ZVG5xnEmB8v
	yR3uXqpWqGqWe4iMf0d8aYih/IHWh9ce+YCmEqpyCMoWQhEbX7UnHf2A4Sk9F9lshqmikjF2yjU
	sSSGDJCHBcIy+MnamTjPiActjEfnLkhbDxTdtPbdYJLn3Bxo1qUrYB4BF8aln760fW/bw29wk33
	4B0pZlvF3D7c01yDbaOHm+zUcZEmPCsKZJeg3QOmN1nWp+AKiGoCoDeQpJlkZEfBtwpRQ7dWkbl
	vWxdmZi6LhqE0DeDsBk9jzICxn4KVJ3cZFYzgQ+z+/XdihlY4N/cgIkqfLgpu0EZF6kq4Z+UTc
X-Received: by 2002:a05:620a:4722:b0:953:41c1:7d2f with SMTP id af79cd13be357-9562ba344aamr272521385a.62.1797942989492;
        Tue, 22 Dec 2026 04:36:29 -0800 (PST)
X-Received: by 2002:a05:620a:4722:b0:953:41c1:7d2f with SMTP id af79cd13be357-9562ba344aamr272514685a.62.1797942988964;
        Tue, 22 Dec 2026 04:36:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c58b62a600sm1410100e87.13.2026.12.22.04.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:36:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:36:18 +0200
Subject: [PATCH 3/3] media: venus: venc: hold a runtime PM reference while
 queueing buffers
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
Message-Id: <20261222-venus-venc-v1-3-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
In-Reply-To: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Mansur Alisha Shaik <mansur@codeaurora.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2661;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qNg0TCGYrmdpRy6OxmYdqEKa+gyH1Fc5anUA2u0a7M0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm7Fk/57PGEbwLJ3Tq+Fi4ttXouZ/0STPB9Di
 PbFhXvmYXeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypuxQAKCRCLPIo+Aiko
 1fh2B/99RCk3xIF1o3mnBr67/hiMzuF+3+lnf5BDFNtfi2yrXvI2hyb59lT2WoJDj0x0GqlLR2f
 86N9e/13qRq4gw4Q3aggG/REqrRkZtnM72vZGGyWhE+GaH4LUanx4UaQZyhTWsgLYfdvJKlOdRA
 E7wME8PMBupHEu4WUMvCtSQHp1OlRZJuKz7tWjArKPQl1kNkoKgeyx8pShrZvOV6yELnyKUPq1J
 Cw8sWwDtTknDEL9grGfj2zysifAvKrFf3Zj7IBZzZ9Q9LcRe8BTGNa8ktJuzB3a/LEHLG4pyNY0
 lA//J8fc/kH1gddbnMexZfMdmiyRxpXD58P028TRl6AsNL3E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: QOSP-ICAmwrZFNVIlohZtp0pmTa1dZDe
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a6ece cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=r8DJsNdQXa3nwR109CoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfXxjdfWaOJUIY9
 fDLV4NCnksEXlnXZyEe9fPAW3Ja8lixq64DySbb+m7+TC8igYkJtqPz856rUCP80ZyOOxnjSGnU
 eeOj8pp5tVMKmOmdMAVTMojXtzZU28o=
X-Proofpoint-GUID: QOSP-ICAmwrZFNVIlohZtp0pmTa1dZDe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX8w6rzgGcwLZl
 0bqp38xHOLHixXwDxHGYvfeS1m6KLNcBJGERACVm/0XMupo+hgn+SHeBsCR8fWAHTl6jTCOar9n
 b54D5OFR0FI9y8it91NKanvqezRJjKfFf4FiVWlkg2YJRk3y4yndeIuN3DgVcdGdrieW8bzPA/O
 gsb4a19iXADmeROKgWUUsTpk1T8vwhfKGwo00ZUWvSs75/nN/AvEUxbzw0spmnd/+W0Q4oPLuQg
 M59J5osSTTPP/rktASz1b+YlWDbycKVpOvo+1teJYDjac//YjH5hd2D+NK9WqsPD7lrxs8I8R7k
 URtEZuzNHJrLDQa/ce6s9Y8i8GPgXIX37qB5HKNcrHHe0zaLRZGq99ykS65Ju+vjJashuWhMAbr
 MAaBKjDirgOOpDqX4PVDTm7/CeUi8YTWz+qpdJydw1qdO6lCmgIbHuLQ4vVzVD+MFIyhwn82ihL
 u7rnl2sx2xsGyI0W9dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220034

venc_vb2_buf_queue() calls venc_pm_get_put() to make sure the hardware
is powered before the buffer is handed to the firmware. The helper
resumes the device only when it is already suspended and drops the
reference right away, so it does not wait for a suspend that is in
progress and does not keep the device active while the buffer is
queued. The autosuspend can therefore gate the encoder core clock
while the firmware is processing the request.

The decoder had the same helper, and on MSM8996 that race silently
reset the SoC. Hold a runtime PM reference for the whole operation
instead. pm_runtime_resume_and_get() also waits for a suspend in
progress to complete. Drop the now unused helper.

Fixes: 3f3e877ce8ef ("media: venus: venc: Use pmruntime autosuspend")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/venc.c | 32 +++++++-------------------------
 1 file changed, 7 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index f5d49c052986..c182e90637c8 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -626,28 +626,6 @@ static int venc_pm_put(struct venus_inst *inst, bool autosuspend)
 	return ret < 0 ? ret : 0;
 }
 
-static int venc_pm_get_put(struct venus_inst *inst)
-{
-	struct venus_core *core = inst->core;
-	struct device *dev = core->dev_enc;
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
 static void venc_pm_touch(struct venus_inst *inst)
 {
 	pm_runtime_mark_last_busy(inst->core->dev_enc);
@@ -1311,8 +1289,9 @@ static void venc_vb2_buf_queue(struct vb2_buffer *vb)
 {
 	struct venus_inst *inst = vb2_get_drv_priv(vb->vb2_queue);
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	int pm_ret;
 
-	venc_pm_get_put(inst);
+	pm_ret = venc_pm_get(inst);
 
 	mutex_lock(&inst->lock);
 
@@ -1321,12 +1300,15 @@ static void venc_vb2_buf_queue(struct vb2_buffer *vb)
 		vbuf->field = V4L2_FIELD_NONE;
 		vb2_set_plane_payload(vb, 0, 0);
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
-		mutex_unlock(&inst->lock);
-		return;
+		goto unlock;
 	}
 
 	venus_helper_vb2_buf_queue(vb);
+unlock:
 	mutex_unlock(&inst->lock);
+
+	if (!pm_ret)
+		venc_pm_put(inst, true);
 }
 
 static const struct vb2_ops venc_vb2_ops = {

-- 
2.47.3

