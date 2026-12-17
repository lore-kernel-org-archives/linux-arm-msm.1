Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533375;
	b=pAGf8HbVKcK3/DpExzfggS80eFwCzcKd/bRKie6RUvHwaqu3KAHc0ygNoYX85exql3IW
	 iYcpykzRK9FYZ0JamhuiN11C2Mdvzvxmjr1gcXrBAwyTWyifRhSUZP4xQgJA6JK2ttvPv
	 62YPzjP//rBR/xSYbUhCiqGnReQWKEL6XEmqpiJMSuHbr4g21MgQ8sdrAMqnBc7Q1RofZ
	 mFdPXmOEU36kAVv2fG67O7SE9uVkbgb44xynWAELhJu5NZcZ1loOgR2zKxFr6LBSW7/8j
	 vmxK2b8eaHV1NdRGndOsM00yfsqFCFYpOFtSNCgzl5jg2Ks5cvrRMksCSe3WCaOEKuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RLgLSEvH54WH873ZTC1Ap7l7zZkcz8ltEaaZ1txMx4M=;
	b=P/8nT36SeQPKEPA82YW1NL3Z8EXbT2/RN+dHrCXmv7H+gGO+QamiAdh5/CxGixB4A/EE
	 i38wdK1r5CHWfq4Er6nCjQnAKT+L2qvf30CZiGQFIXVBOzxSxnhGyjO8pGqZmS7V8C8J8
	 SkpG3UbE0KJTE3OCmGAFAO/xp3oCPm4rhKI3RaayAta8kTh0qhFtMSJQDVuQuKDijGIjc
	 RjlB5snE2WxxiDb15xRicWUIAdbFwMclGllvLJoIw0qg6ZHjXMpflKU4qUIVtrHd+mA/W
	 z8UK/pEingv4brSeXmD1+JJA5A1KDssps2qlMhO4GNZopzxefGYYaM+IQO/GNOuIIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QN6/LL2d";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="PXaYqg/+";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52A8606F3FA
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52A8606F3FA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QN6/LL2d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXaYqg/+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ViO2713787
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:49:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RLgLSEvH54W
	H873ZTC1Ap7l7zZkcz8ltEaaZ1txMx4M=; b=QN6/LL2dejcfR+xm4bYq64jHzTR
	xsZVaVohQXyf9448o7ZmTSy5QbFML8JXDS76OS3cXi77N5hODfsplE40GQsF/E/L
	Ycfk9OqZvjdryWKW6nZXxcSBphCkVA/mZVzXuRiZ+/X6bm+VId5IpjJ1vBRlKrNj
	t+WraZD7LNjyj+tbKrZm4AY3/rph8tmhpPXnTeBtJG02eVaXEHmFYFw2OpB0axUu
	SgoQGeBmTklOWC1n7tZitCPjFvBNmrhSy60P+Tn58lkzuxQacUbWfH+UH27o7sKF
	BlsA3o2tk/dmB9yLTRwG435xAYKanYOw9Vmj2xmPY/aP2ObX5kAlPXAg9vA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu6jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:49:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so10136605ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533373; x=1798138173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLgLSEvH54WH873ZTC1Ap7l7zZkcz8ltEaaZ1txMx4M=;
        b=PXaYqg/+6CKr1nZ8TDZEAn6vLOZEKUFEptPLHBiDZDLsZEM1kfIMgCo5M9qbxUBRzo
         w+j8diWBliOiGDClA3CFBP6kiK0JOsh+VitbOSgXiMSq3oUCOR2XWP8osNPJtL7gTr8f
         LGXb433NQJjCVrXL8ftUBI91iZQsb0pjmUkelVKTiK8zDRELdrTAgSqDDFV9Uokd7Htn
         zXqsLoJe2REcu7UfaD+n8JGlgqGMyF3cEBq9Ntm7TWsdT/Q3rM7C+ZAM74Qn0HtQEs5g
         lF4W1VeER0VomRn9Z+yb2D9K3F5n4TG0jhw2oY36majoMLY81hgfsrFPywpjxoXu7LkN
         ItOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533373; x=1798138173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLgLSEvH54WH873ZTC1Ap7l7zZkcz8ltEaaZ1txMx4M=;
        b=gWFBNt+icqtCKkByMbwGuk07yHQIV2hT1I+uTG9VnjI39j+7HPTckaz0F1rml+EnJC
         16gEy7DjM6rzdJFR6m5Oz9r807mJSmu+uGNwUepXvGCnhEARucGRbLKd+agNvjjtECeA
         AdtjSdywMsRaKrYVMEA5GJEpJuUN+ghAjzROH4z73UQzxdzG4vJT7pEufwB91jEmi/fx
         1fpT37o3M3erUGiJRc5CvU2cvIAyUkDTb6m9v4TtKCAyqAQ6dTnfuCO2ti83pZdz7L59
         Dc3fxTRz7nAwfJb9MXuGkE3fANzJq/nxNc4J0vtfq6izWOthhdF4MHmz5ScWXlEuLx7/
         Dtww==
X-Forwarded-Encrypted: i=1; AL+hErGlKu5KYYRdB5JR+rtMPapS9YtghxJM2Q1Mogo9ZCM7OX2IWxdw3R+Pq71G1QFk+evvhTywrS8PRERUBW2P@vger.kernel.org
X-Gm-Message-State: AB4q+uHq4EtTw88jC8yF8ehyBxduGbn1qopWRgIMd68gIjMMFp+XRRTc
	+mmHAqrpR/aE9xxCpomAa7FnPzf3Pm1SWlplUSK1AWOc0WjORWd10yqCS9nIt57MWWx/74qL5C4
	I2PdGvdE1LTWIb53cVPUzbA7tcdRBWjZ+5gHPnv1UTTbgwR54mdsoXzV7RhQYK5o+HwdLTXWT3s
	jk
X-Gm-Gg: AZFdTZdJ2jqwppizCS58iOxanXGWnJu0yPB103NFUSxfnSW+YGgyZgIAxZ2dMuGKDmS
	088mBFGnIxOWb6zWwpiTp9xh1EvG8NvA3kjc0mOrfrP2hCnLbjnO/nvROxv7iBB1e7nI+kArnD+
	14fUIwBf1smGIgfzzSdfDH8sbTyRWbL0gCa61/g8rx248Nz4bpaYtbBGesLjnuEkwzGLwoHQmAV
	eTzLrZALuVfDepe/XbqHcbI04PRKxV+2/W3nkP9yIKRgiCklmixhQpCs3vPygSzxd4Ryj5IV3b0
	/mQIbg3kcm0rgPkHzxHSrjZyR558dwZz1PkkEYQbMVHYr5Z0WartQViV4ZpCiByv9dZd5dPgVRD
	5JN/SVk2d2SrlzjauWdOONS7xuqXrarTRkyjFwzjCbH04FYASKXLJ2cdHQeVyAwpHt6BvfF97OI
	fxI/o8WN103Eg9
X-Received: by 2002:a17:903:320e:b0:2ee:81:1714 with SMTP id d9443c01a7336-2f53b494508mr28778225ad.32.1797533372139;
        Thu, 17 Dec 2026 10:49:32 -0800 (PST)
X-Received: by 2002:a17:903:320e:b0:2ee:81:1714 with SMTP id d9443c01a7336-2f53b494508mr28777985ad.32.1797533371574;
        Thu, 17 Dec 2026 10:49:31 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:31 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 24/36] media: qcom: av1e: Drain the encoder on V4L2_ENC_CMD_STOP
Date: Fri, 18 Dec 2026 00:16:12 +0530
Message-ID: <20261217184700.2460913-25-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242ebd cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=dSwmyzMUv5uE9XvmZT4A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: vG3fVS6krHIpy8tZDTSkP9QFUqRvVIkc
X-Proofpoint-GUID: vG3fVS6krHIpy8tZDTSkP9QFUqRvVIkc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1sdpdd1ueY7p
 j4GRHUAC5mQOjVqy6ugh5w9KgPXW8tSw/MVG+NMBuiYczPjF0ByV8bF8tFvZfqDq3J14Vjv6ZMq
 J3wjxMkzaFjrUAlOiXw6VkLfG6TeYPZB+f4xZoL6KLRzxCYV6EWPY92Okp2SYz2hLzk6220T6eA
 7zK+ThvZ/3KWZVxzduNf8eq2TzSq+wYBQXyfpR7iTR4qg2NjJzf1aou+u9UCY0kv4c773uko5aA
 bhvY2Qu4hkLlg285pU3JP5QNcbFOnTfzsvBldZey6R3dCEyTmN2q7eGLojNK7R6fxtAZPhmrkT4
 XAV5o4sncTAIq5wCINmRoq1EZiryQ4Tdk9IgjItoGMGQZGIsDQj8L+gpIgnuZ5UqRcPo3F+WXIV
 LWrddCrBOvGLGqP+aEUtB8mjYwYcMM+SI/SN6OqUyQlC+PXv4Q5eiF5c38Q7nL21bRN8dIyZTa3
 hk53jwliOD64d/O1QHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX+SRJ9kYPlfSZ
 geUiWziiyikWDJeoT1O5JnXfCbmEHU55S0/NdHR09c2LNlmi5KoclXl3BwnYvRgFCAWcOBFdtoP
 UmN9rDpzkXylAkPQCA5t4TXkao2Lx0w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Implement the stateful encoder drain. V4L2_ENC_CMD_STOP is held until
every queued OUTPUT buffer has been sent to the firmware, then
HFI_CMD_DRAIN is sent from the work item. When the firmware has returned
all frames before it, the next CAPTURE buffer is returned empty with
V4L2_BUF_FLAG_LAST and V4L2_EVENT_EOS is queued. If no CAPTURE buffer is
queued at that point, the next one queued is returned that way.

No job runs while draining or once drained, until V4L2_ENC_CMD_START or
a STREAMOFF/STREAMON cycle resumes the encoder.

V4L2_ENC_CMD_STOP counts the OUTPUT buffers queued by then; those are
encoded, then the DRAIN is sent. Buffers queued after STOP wait for
V4L2_ENC_CMD_START. STREAMOFF(OUTPUT) in the middle of a drain completes
it with an empty FLAG_LAST CAPTURE buffer, and STREAMON(OUTPUT) clears
the CAPTURE last-buffer state so encoding resumes.

The v4l2-mem2mem stateful encoder helpers are not used, they tie the end
of the drain to the job that takes the last OUTPUT buffer. Here a job
only queues the frame: the firmware holds frames for B-frames and
look-ahead and returns them in its own order, only the DRAIN response
tells that the last one is out.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_vidc.c | 203 ++++++++++++++++++-
 1 file changed, 200 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index c4041f2368f8..9695e6d0bb38 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -13,6 +13,7 @@
  *   STREAMON (both queues)	HFI_CMD_OPEN, properties,
  *				HFI_CMD_SESSION_GET_SEQ_HEADER, HFI_CMD_START
  *   device_run			HFI_CMD_SESSION_ENC_FRAME
+ *   V4L2_ENC_CMD_STOP		HFI_CMD_DRAIN
  *   STREAMOFF			HFI_CMD_STOP, HFI_CMD_CLOSE
  *
  * The OUTPUT queue takes linear NV12: Y plane of bytesperline x height
@@ -25,6 +26,7 @@
 #include <linux/sizes.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
+#include <media/v4l2-event.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mem2mem.h>
@@ -81,6 +83,13 @@ struct av1e_buf {
  *	scanline count.
  *	It is the crop bounds, @crop is what gets encoded.
  * @dst_min_size: CAPTURE sizeimage the FW needs for the OUTPUT format.
+ * @submitting: device_run calls between taking buffers and queuing them.
+ * @drain_pending: V4L2_ENC_CMD_STOP seen, DRAIN not sent yet.
+ * @drain_left: OUTPUT buffers queued before V4L2_ENC_CMD_STOP and not run
+ *	yet. Later ones wait until the encoder resumes.
+ * @drain_sent: DRAIN sent, waiting for its response.
+ * @stopped: drain completed, nothing is run until V4L2_ENC_CMD_START.
+ * @last_pending: drain completed with no CAPTURE buffer for FLAG_LAST.
  * @closing: release in progress, no new job is started.
  *	The IRQ thread must not queue @work either.
  */
@@ -105,10 +114,16 @@ struct av1e_inst {
 	struct list_head dst_inflight;
 	u32 num_src_inflight;
 	u32 num_dst_inflight;
+	u32 submitting;
 	u32 tag;
 	u32 sequence_out;
 	u32 sequence_cap;
 	bool started;
+	bool drain_pending;
+	u32 drain_left;
+	bool drain_sent;
+	bool stopped;
+	bool last_pending;
 	bool error;
 	bool closing;
 };
@@ -519,6 +534,45 @@ static void av1e_frame_done(struct av1e_session *sess,
 	av1e_queue_work(inst);
 }
 
+static void av1e_signal_last(struct av1e_inst *inst, struct vb2_v4l2_buffer *vbuf)
+{
+	static const struct v4l2_event eos = { .type = V4L2_EVENT_EOS };
+
+	vb2_set_plane_payload(&vbuf->vb2_buf, 0, 0);
+	vbuf->field = V4L2_FIELD_NONE;
+	vbuf->sequence = inst->sequence_cap++;
+	vbuf->flags |= V4L2_BUF_FLAG_LAST;
+
+	/* Queued first, so the event is there when the LAST buffer can be dequeued */
+	v4l2_event_queue_fh(&inst->fh, &eos);
+	vb2_buffer_done(&vbuf->vb2_buf, VB2_BUF_STATE_DONE);
+}
+
+static void av1e_drain_done(struct av1e_session *sess)
+{
+	struct av1e_inst *inst = sess->priv;
+	struct vb2_v4l2_buffer *vbuf;
+	unsigned long flags;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	/* Late, a STREAMOFF since then has ended the drain */
+	if (!inst->drain_sent) {
+		spin_unlock_irqrestore(&inst->buf_lock, flags);
+		return;
+	}
+	inst->drain_sent = false;
+	inst->stopped = true;
+	vbuf = v4l2_m2m_dst_buf_remove(inst->fh.m2m_ctx);
+	if (!vbuf)
+		inst->last_pending = true;
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	dev_dbg(inst->core->dev, "session %u: drained\n", sess->id);
+
+	if (vbuf)
+		av1e_signal_last(inst, vbuf);
+}
+
 /* Atomic context, core->sess_lock held */
 static void av1e_session_err(struct av1e_session *sess)
 {
@@ -532,9 +586,16 @@ static void av1e_session_err(struct av1e_session *sess)
 
 static const struct av1e_session_ops av1e_session_ops = {
 	.frame_done = av1e_frame_done,
+	.drain_done = av1e_drain_done,
 	.error = av1e_session_err,
 };
 
+/* Every frame before V4L2_ENC_CMD_STOP is queued, the DRAIN goes next */
+static bool av1e_at_drain(struct av1e_inst *inst)
+{
+	return inst->drain_pending && !inst->drain_left;
+}
+
 static int av1e_job_ready(void *priv)
 {
 	struct av1e_inst *inst = priv;
@@ -547,6 +608,7 @@ static int av1e_job_ready(void *priv)
 	 */
 	spin_lock_irqsave(&inst->buf_lock, flags);
 	ready = inst->started && !inst->error && !inst->closing &&
+		!inst->drain_sent && !inst->stopped && !av1e_at_drain(inst) &&
 		inst->num_src_inflight < AV1E_MAX_INFLIGHT &&
 		inst->num_dst_inflight < AV1E_MAX_INFLIGHT;
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
@@ -587,10 +649,12 @@ static void av1e_device_run(void *priv)
 	struct av1e_dyn_props dyn;
 	struct av1e_buf *src, *dst;
 	unsigned long flags;
+	bool queue_work;
 	int ret;
 
 	spin_lock_irqsave(&inst->buf_lock, flags);
-	if (!inst->started || inst->error) {
+	if (!inst->started || inst->drain_sent || inst->stopped || inst->error ||
+	    av1e_at_drain(inst)) {
 		spin_unlock_irqrestore(&inst->buf_lock, flags);
 		goto finish;
 	}
@@ -615,6 +679,9 @@ static void av1e_device_run(void *priv)
 	list_add_tail(&dst->list, &inst->dst_inflight);
 	inst->num_src_inflight++;
 	inst->num_dst_inflight++;
+	inst->submitting++;
+	if (inst->drain_pending)
+		inst->drain_left--;
 	dyn = inst->dyn;
 	memset(&inst->dyn, 0, sizeof(inst->dyn));
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
@@ -637,6 +704,7 @@ static void av1e_device_run(void *priv)
 	}
 
 	spin_lock_irqsave(&inst->buf_lock, flags);
+	inst->submitting--;
 	/* Put back what was not sent */
 	if (ret) {
 		/* With its value, unless a newer one was set since */
@@ -650,7 +718,11 @@ static void av1e_device_run(void *priv)
 		}
 		inst->dyn.inject_key_frame |= dyn.inject_key_frame;
 	}
+	queue_work = inst->drain_pending;
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	if (queue_work)
+		av1e_queue_work(inst);
 finish:
 	v4l2_m2m_job_finish(inst->core->m2m_dev, ctx);
 }
@@ -658,11 +730,38 @@ static void av1e_device_run(void *priv)
 /*
  * Re-scheduling. Runs from a work item so that neither the IRQ thread nor the
  * device_run path sends commands with each other's locks.
+ *
+ * Starts the drain too, once every frame before it is queued.
  */
 static void av1e_work(struct work_struct *work)
 {
 	struct av1e_inst *inst = container_of(work, struct av1e_inst, work);
 	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+	unsigned long flags;
+	bool drain = false;
+	int ret;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (inst->started && av1e_at_drain(inst) && !inst->submitting) {
+		inst->drain_pending = false;
+		inst->drain_sent = true;
+		drain = true;
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	if (drain) {
+		ret = av1e_session_drain(&inst->sess);
+		if (ret) {
+			dev_err(inst->core->dev, "session %u: drain failed %d\n", inst->sess.id,
+				ret);
+			spin_lock_irqsave(&inst->buf_lock, flags);
+			inst->drain_sent = false;
+			spin_unlock_irqrestore(&inst->buf_lock, flags);
+			WRITE_ONCE(inst->error, true);
+			vb2_queue_error(v4l2_m2m_get_src_vq(ctx));
+			vb2_queue_error(v4l2_m2m_get_dst_vq(ctx));
+		}
+	}
 
 	v4l2_m2m_try_schedule(ctx);
 }
@@ -733,8 +832,21 @@ static void av1e_buf_queue(struct vb2_buffer *vb)
 {
 	struct av1e_inst *inst = vb2_get_drv_priv(vb->vb2_queue);
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	unsigned long flags;
+	bool last = false;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (!V4L2_TYPE_IS_OUTPUT(vb->type) && inst->last_pending) {
+		inst->last_pending = false;
+		last = true;
+	} else {
+		/* Under buf_lock: av1e_drain_done() takes it or sets last_pending */
+		v4l2_m2m_buf_queue(inst->fh.m2m_ctx, vbuf);
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
 
-	v4l2_m2m_buf_queue(inst->fh.m2m_ctx, vbuf);
+	if (last)
+		av1e_signal_last(inst, vbuf);
 }
 
 static u32 av1e_fps_q16(const struct v4l2_fract *tpf)
@@ -825,6 +937,8 @@ static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
 	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
 		inst->sequence_out = 0;
 		other = v4l2_m2m_get_dst_vq(ctx);
+		/* Encoding resumes after a drain, CAPTURE dequeues past the LAST buffer */
+		vb2_clear_last_buffer_dequeued(other);
 	} else {
 		inst->sequence_cap = 0;
 		other = v4l2_m2m_get_src_vq(ctx);
@@ -864,6 +978,10 @@ static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	spin_lock_irqsave(&inst->buf_lock, flags);
 	inst->started = true;
+	inst->drain_pending = false;
+	inst->drain_sent = false;
+	inst->stopped = false;
+	inst->last_pending = false;
 	inst->tag = 0;
 	memset(&inst->dyn, 0, sizeof(inst->dyn));
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
@@ -874,12 +992,17 @@ static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
 static void av1e_stop_streaming(struct vb2_queue *q)
 {
 	struct av1e_inst *inst = vb2_get_drv_priv(q);
+	struct vb2_v4l2_buffer *vbuf = NULL;
 	unsigned long flags;
-	bool started;
+	bool started, draining;
 
 	spin_lock_irqsave(&inst->buf_lock, flags);
 	started = inst->started;
+	draining = inst->drain_pending || inst->drain_sent;
 	inst->started = false;
+	inst->drain_pending = false;
+	inst->drain_sent = false;
+	inst->last_pending = false;
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
 
 	/* The FW is done with every buffer afterwards */
@@ -912,8 +1035,18 @@ static void av1e_stop_streaming(struct vb2_queue *q)
 	}
 
 	spin_lock_irqsave(&inst->buf_lock, flags);
+	inst->stopped = false;
 	inst->error = false;
+	/* STREAMOFF(OUTPUT) ends a drain at once, the next CAPTURE buffer is LAST */
+	if (draining && V4L2_TYPE_IS_OUTPUT(q->type)) {
+		vbuf = v4l2_m2m_dst_buf_remove(inst->fh.m2m_ctx);
+		if (!vbuf)
+			inst->last_pending = true;
+	}
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	if (vbuf)
+		av1e_signal_last(inst, vbuf);
 }
 
 static const struct vb2_ops av1e_vb2_ops = {
@@ -1127,6 +1260,66 @@ static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2_frmsize
 	return 0;
 }
 
+/* HFI_CMD_DRAIN for STOP, resume after a drain for START */
+static int av1e_encoder_cmd(struct file *filp, void *fh, struct v4l2_encoder_cmd *ec)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+	unsigned long flags;
+	bool schedule = false;
+	int ret;
+
+	ret = v4l2_m2m_ioctl_try_encoder_cmd(filp, fh, ec);
+	if (ret)
+		return ret;
+
+	mutex_lock(&inst->lock);
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	/* A failed DRAIN leaves drain_sent set, STREAMOFF resets the session */
+	if (inst->started && READ_ONCE(inst->error))
+		ret = -EIO;
+	else if (inst->drain_pending || inst->drain_sent)
+		ret = -EBUSY;
+	if (ret)
+		goto unlock;
+
+	switch (ec->cmd) {
+	case V4L2_ENC_CMD_STOP:
+		if (inst->started && !inst->stopped) {
+			inst->drain_pending = true;
+			inst->drain_left = v4l2_m2m_num_src_bufs_ready(ctx);
+			schedule = true;
+		}
+		break;
+	case V4L2_ENC_CMD_START:
+		if (inst->stopped) {
+			inst->stopped = false;
+			inst->last_pending = false;
+			vb2_clear_last_buffer_dequeued(v4l2_m2m_get_dst_vq(ctx));
+			schedule = true;
+		}
+		break;
+	}
+unlock:
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+	mutex_unlock(&inst->lock);
+
+	if (schedule)
+		av1e_queue_work(inst);
+
+	return ret;
+}
+
+static int av1e_subscribe_event(struct v4l2_fh *fh, const struct v4l2_event_subscription *sub)
+{
+	switch (sub->type) {
+	case V4L2_EVENT_EOS:
+		return v4l2_event_subscribe(fh, sub, 2, NULL);
+	default:
+		return -EINVAL;
+	}
+}
+
 static int av1e_open(struct file *filp)
 {
 	struct av1e_core *core = video_drvdata(filp);
@@ -1244,4 +1437,8 @@ const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc = {
 	.vidioc_expbuf = v4l2_m2m_ioctl_expbuf,
 	.vidioc_streamon = v4l2_m2m_ioctl_streamon,
 	.vidioc_streamoff = v4l2_m2m_ioctl_streamoff,
+	.vidioc_try_encoder_cmd = v4l2_m2m_ioctl_try_encoder_cmd,
+	.vidioc_encoder_cmd = av1e_encoder_cmd,
+	.vidioc_subscribe_event = av1e_subscribe_event,
+	.vidioc_unsubscribe_event = v4l2_event_unsubscribe,
 };
-- 
2.43.0

