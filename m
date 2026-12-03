Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316836;
	b=ki/TY+B8v/snsTbAkaAofvoTh4TvfhjnOpvlvx9HlLFb7/6Z/ZLnj22eQyOmrMFbFbdT
	 T+4eoVzzg1O2M4rERIytJKY8WFFFtnDkeBpamsUUNwQvptA4itnCjXozEfniXMJA/QfmZ
	 t/tyhfYn3JyZH3nG4HF8JskOi+mzp00XsQJshEypo7XFitALg8tGnVO5TN1jqk1gp9cc4
	 d4aACWCg3Whxv+FG3L3HlXsGTvNs/Om6S4qA4el5qM2bdbjxO6oLFcTT36+2lkFjvWn8c
	 4CUjOOXmIBsDZN489TeeNJmY1HyEdOrpFRxL9ZgkwVo3riuW9z/lyD9XqraBqr7dgAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=;
	b=GIMuRF5lRnuofq8zeDVZdkwdDWJAi5VlMEP3NYmxWfDZW1Wyh23RWhNm7ZpBr7SBoGdD
	 u+e1mbRU8YsryQXNULBatTAb0qATU9iZ5A1rnhClR4+0FwZM8SD1z3IUoYyeEBW43XwNK
	 0yfJVowEcjHI0HiDDlf/8/Npw4BQaXw77yqzoZtrXF7GbEci1iJ+c8kXaYU7gXGsEppWn
	 18U/WkfqjRH4H2xXNGmBbWgPLu9qrT49AH5AS/2AxslcPBGAyg67oCxJ5z/vn37xSMBVf
	 OOeLM9ZcFYJBFokYRU1fgwUWnt5PBq3Aq+3/DBiOJLPnrRUkU3yRD5ZQTFq2p6R458w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKPqmBbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsP4ic+I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C746606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C746606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKPqmBbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsP4ic+I
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmM0H3444770
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=; b=NKPqmBbACiPdKB8J
	JEoIjb8gEuOQ3DPGCFO9VWjhNJ2m0nlAOxtdOibrH3tPSgbUR9YfTfEK1ZG5AzAh
	uaLL2I5NtI3hcuYq7q5GRPIi/3Ax4YKkcfL6vUULCgeSFuNn/4QTFRO7cgHpQfaT
	eCl4En6dWzjbO+DqNYjIWhTugXNDO8C36K6s3G24q14dlDntAUJM8A9EL6bDIj+q
	eJ6KZVVgPjABqlfhPM4wiyWoyes4y8dkQPPOpKAJC64yJtZKjpauwa0zAq5VfDu1
	i3X8n9WwC17Bvcmt9UyEuDe3/pmRpLIskwciVXnW4HUucnYa1BM952EDVc89oaX0
	2MCrdw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gawg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:54 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d27e34c97dso15041137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316834; x=1796921634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=;
        b=KsP4ic+ITHMbNa2an/qrgWT3FW6TUbmyq4jHWqy6bwyxoa/uwrMxhPbibhtW/XE8ko
         p+zJawbPKbKdfTqRJOqoVWSrgymp5DmaA1VmpXRSI4b3Qis1T1WNfY9iAnoVqxKyVISl
         YOySBfCih3BYXI57V0oFbsdHfpAzD4eN+ErAbr7A730cl3Zqkjh0ysRexkiNEcEsMeB6
         4bVZRvBR6wvCGeujRtc8wOQD+jI3KccGSmthOp3X9CnqIydfK48uraK8E92ukkGyGs5+
         8xpebKWTP3zX8lha8pnqVY6T17t49xfAECAEMf3e+V7SeMY6iv+arsJe0XwMNJe/e84l
         939Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316834; x=1796921634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=;
        b=LgFId5NOFcpYbUS68L6qOIJEsVnRR+V0cr+GPR7ajpAlRizAzVGdBVZTlXAa8xf6B2
         zBLhJ8Kl/wUhOy0u9nQr0LTF3oDR2WPMnmxaZKEdyRApK0wa9+FVC+lZTa2V5bXXXL9i
         FXMgOk2zvs8D47mTf+jcxFGKFLrz6lBd5fQDqP7n1FnfRe0Tk6GChRFb6Onm144IIj3s
         /mAf8nwZCsLArqo5eekQue+pkKmykSuniXrBsl431JVcMoEhp0E1MOG7r/AZ2Tp04aC+
         4ok6P6Ciw3phentuQBHjoypj26Exujc9t3xE3AmBOBCY1BNibzpDG+vipzBgrLzm7u0V
         JJtg==
X-Forwarded-Encrypted: i=1; AL+hErFMci/ndC6r1ct1DxL6kXo5ikpTYTrwdeXbJG8YhCwgYwU3BYqg2uqATbcAkbFTWcjTB0jLf2FdXtm3tQvd@vger.kernel.org
X-Gm-Message-State: APuU4Z8CO15jC5sZ+hJsS8k7X9iapbts9hqz4zBxGXuX2BVrUoEaU7se
	9xN5acmtQ/ZuxSxmz89qNUkKxXfmIfnSQmjbF/BlsiiH3h+ANyv1kSBZSMWAjalKHXidRt2z5S3
	lq1xvHJcOdgVP3RNk7PLNHLwVPpPjotN/Nf0ZHzw/ot4qNW7WnoDj9NqZaGpAAuvA2ire
X-Gm-Gg: AZFdTZcIi9ZFpTiutiPybcRUGXpYkN1rsKHGJHpQuhyo8CV3z/QnYNiiiMe4Lh7LxAD
	xL/DSkD8FWJP6eh6abyFyYLEA/DvgaoE0u4C86xIKbJWPntzkoVI9pU1Gu0QKIbUz1wndo9qd0p
	ylPk691vBSXaD/s+7vJ/CRyC9ZyQV1ZLlMOgqLTbBtIg/s+pm2zHLyzlzAz6u3lxG9MMg1hxxoe
	I+s4n5TwdPd3LVjrUp4tjLJwEr8xUTlXQZ54F/SERoVRdqmol9ooZaT6nm8/z9ze+wrUZR+R2PZ
	xsss6ihP5xSUeF5brsBqDoNgxnNRKqDuD/clmNZ6xTYIQ1jz2IJ7bUYgEJpapn17mElV2l7lmBb
	855fL43LNPC9lbDCsMYcnhlyCrYCm9tiGEB3SSp/jY7uIkBccXLZx65Dncmj243McUNGKzTyzab
	BFeHL3dMAGxi1KOxy5w4hw03xuAcyTSMGP8i9rJu1EJegFuxR6Jid5lCGY7JGwgSZAHlwN1Thvk
	hOortOxY3BJshLFu3TzAOMLB9t1
X-Received: by 2002:a05:6102:f86:b0:7d6:5e38:3418 with SMTP id ada2fe7eead31-7d72b361662mr25278893137.1.1796316833795;
        Thu, 03 Dec 2026 08:53:53 -0800 (PST)
X-Received: by 2002:a05:6102:f86:b0:7d6:5e38:3418 with SMTP id ada2fe7eead31-7d72b361662mr25278878137.1.1796316833284;
        Thu, 03 Dec 2026 08:53:53 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:45 +0100
Subject: [PATCH v4 10/14] media: qcom: camss: csid: Let a consumer hook
 into the frame start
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
Message-Id: <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: 1eDPM4kRC_XyZCqUnybPqL_CIUuW6hmA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXyEVeokgWnOFF
 ZPGl82ZE9A+EiBL5+m4LMB//ZmmOjf4Qp5uB+S/IWTxEhYKtqClUNoSqyfbsqe+95+CIsr/AO4o
 CTO9mnjKXqSl82zK9PZKbZW5IBd1SUeJds79YnZOfhzVVdHNe2aWFKrBfJKRCuiGdSg90QmoiX8
 3wAgVAi4T84rU2FXAhqltulaM81Z9PoRZPJkHN4jl3O49E/6Pg6Ban28SjJ1kmKwtN64ob6U89I
 xsJuUW1p7DZK9Gif/gVRtjHfrPIgU/tWtAaV6hOZzBSFNAzgZtC4DXgVyMq1Rr6p6nmt1tt1pGu
 6zNKK0uFlgsfsg6fLruI4vT4pzKKe/IuvXFpPqRdksa/OLjg8gtccLyHbIQ5VSpN6oEkUiodI4L
 QPz8eyHc8dV63hx52PeUj5BlhXSQokIX4VdQzFw/bZ/lNVwogaJivxZM6Q9W0MDv0Zm8HwnfHeV
 bFDHAvuK/qGLmpk+VSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX2NsVB8yhUx9n
 gLphtWPLl0gfmqdkX70uXY24HJlCShmdk9ne+VYv5YRJnVdmvqpo7BKiIOrBLZvmMv/c2jxzJDV
 CB/n8kZy8M0nMPTuHzi38Trk8PAPJwI=
X-Proofpoint-GUID: 1eDPM4kRC_XyZCqUnybPqL_CIUuW6hmA
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b119ea2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=govXUWdrQUeuwYonCxEA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The CSID publishes what it knows about a frame start and leaves a
consumer to read it whenever it next needs it. That is too late. By the
time the VFE handles a buffer done, the published state may already
describe a later frame, so neither the timestamp nor the sequence number
can be attributed to the buffer the VFE is completing. With two frames
in flight,

  SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2

BUF_DONE_1 reads back what SOF_2 published, and the two buffers end up
carrying the same timestamp and the same sequence number.

Add an optional callback, invoked from the CSID interrupt handler once
the SOF state describes the frame that just started, so a consumer can
act while that frame is still the one being captured. Nobody registers
one yet.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 15 +++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.h | 17 +++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index fd53e854454a6fc9d7cbe0c946a852a6f009cab3..b237eb6a47c59626f33ed8342104b333dff98e44 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1400,6 +1400,14 @@ struct csid_sof *csid_get_sof(struct media_pad *pad)
 	return &csid->sof[csid_pad_to_port(pad->index)];
 }
 
+void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv), void *priv)
+{
+	if (notify)
+		sof->priv = priv;
+
+	WRITE_ONCE(sof->notify, notify);
+}
+
 static u64 csid_timestamp_to_ns(u64 ticks)
 {
 	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
@@ -1488,6 +1496,7 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
 {
 	/* Read before the sequence number below, which arms the first SOF */
 	u64 ts = csid_hw_sof_ts(csid, id);
+	void (*notify)(void *priv);
 	struct v4l2_event event = {
 		.type = V4L2_EVENT_FRAME_SYNC,
 		.u.frame_sync.frame_sequence =
@@ -1496,6 +1505,12 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
 
 	atomic64_set(&csid->sof[id].ts, ts);
 
+	/* Internal notification */
+	notify = READ_ONCE(csid->sof[id].notify);
+	if (notify)
+		notify(csid->sof[id].priv);
+
+	/* User notification */
 	if (atomic_read(&csid->frame_sync_users))
 		v4l2_event_queue(csid->subdev.devnode, &event);
 }
diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
index 4925ea714aa74081a2b602f08696734b1087babb..53c82b0546cde02b07ffc6f841ff02b8088e3d9a 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.h
+++ b/drivers/media/platform/qcom/camss/camss-csid.h
@@ -168,10 +168,14 @@ struct csid_subdev_resources {
  * struct csid_sof - What the CSID tracks at start of frame, per src stream
  * @seq: Frame sequence number, -1 until the first SOF of the stream
  * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
+ * @notify: Consumer to tell about a frame start, NULL if nobody asked
+ * @priv: Handed to @notify
  */
 struct csid_sof {
 	atomic_t seq;
 	atomic64_t ts;
+	void (*notify)(void *priv);
+	void *priv;
 };
 
 struct csid_device {
@@ -298,4 +302,17 @@ void csid_sof_event(struct csid_device *csid, unsigned int id);
  */
 struct csid_sof *csid_get_sof(struct media_pad *pad);
 
+/*
+ * csid_set_sof_notify - Ask to be told about every start of frame
+ * @sof: SOF state of a CSID source stream, as returned by csid_get_sof()
+ * @notify: Called from the CSID interrupt handler with @sof already describing
+ *	    the frame that started, or NULL to stop being called
+ * @priv: Handed to @notify
+ *
+ * Unregistering does not wait for a call already in progress, so @notify has to
+ * cope with running once the consumer has started tearing its stream down.
+ */
+void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv),
+			 void *priv);
+
 #endif /* QC_MSM_CAMSS_CSID_H */

-- 
2.34.1

