Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330303;
	b=HcUAxTXvHfvjUWTmZlEaUWSN3DD74a8pDNkM/KeGVozbKI0f1pAsEZqLqrLdsXawtLOx
	 ZGShtquK/q0vaageNPTu+qSMpHfjiqmn4HPdNz1yHtHd19o5fQXjVycT+zC57OP8e85NK
	 tId85k+aJjeMfU3BFJKbBln3yQUhGr+xtc8RVCcrGMpVhc6jb6nzMjNNy6nh9rwLZWaKX
	 2GvC9PYnLczfT6uKzJDxhueXONrwcZhQ6YBhWuWhM6mD9z99OQgOdutQszWCryBRB3HTk
	 R4T1DJrclcCnDBNFf57ItSqZct5zWeDtLIFlYla2bmSseyvgbg6W+huQvaPpXzPSROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QpHbuPgFj+mZ71ne9+7OIXKL5pTeIJxaNfgE38yOfnM=;
	b=bPem8piCbvWLaaVdObAcM4+vxzu2ILnioyBWcDTmtPlpwW0X7jc8kuRm2N+QB0ZGjp03
	 yQLxWkRf2jj6B9yEQNjwJnYb/hnNs070KzI1anWsncz4i0AIpfy11vJJdRNcjsOIHf1gK
	 1/64oUDGtmBokWQ3N+IOjO+A4HKhKfPf4ohBfhWcFp9nP+SwradswqJkFSyqB7E2qQwus
	 tv6/2I/Bbt3ziK0PSuB6ADh/zpyfRuQajSZhz6Sqh7W/CRH/GbQo85hFam68/LtrbpxSr
	 ScFp0CBca0LnqajT232Jfzoq0wCG0yWer8sbsnHiNGs2y5ETrPMwE1BDmuWphiaPebQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LNw0aSWz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGWmy6pR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE404606A69D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE404606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LNw0aSWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGWmy6pR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6s7S144710
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QpHbuPgFj+mZ71ne9+7OIXKL5pTeIJxaNfgE38yOfnM=; b=LNw0aSWzQQuB7uqR
	0H9sZnQluf8qh/MiJfJJOzCQN7JPxfI/xINFWnq8n1Mx2u9NQaqu9/9gl2eu/IuF
	M3PHIrZNJ5q7igPBF92waiWZOW7V1u85286u6Y90AYnrYLoRYPlQl6W0LEnRshU6
	oDhqiEH8NR0ADUq1JoTYeeCfEftjRHcC+L48nZk05LFBEiITWXgd7n4eOt9OiKON
	chR7g1a0xfa/orsI+1RxA3LHZA8rUbzvEco2TT/U0vvESgq30EUYjXB2qoFk6fM8
	4pgDSBaxP501oVMqrRujljv6TZgk8xMeikr6bh06ikukbl0kYUmdtGhTEDW15/Oz
	U1zGiA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhb6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea074cb4fso6631451cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330301; x=1797935101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QpHbuPgFj+mZ71ne9+7OIXKL5pTeIJxaNfgE38yOfnM=;
        b=SGWmy6pRdQv/8eHaDgvuRqvmqXeViBjAoOmvtDubgyLqTX2qEJ9yyEgrsz5higBudn
         wHD1DrKTZ2SKG2ffmtULBxf7dGx9qUDBQnS+BlJud94mFUQ3Cdde6SjyzB0QuqSMVthb
         6ZkkGJ7lXOgQbT2Tmlivpdz/OMK2jy9BZp0W29Kw5hFzeccZSJsMD4bqYh2JO9dKZKSV
         7ele9h4cKQ+hBEuMYujrscbAqfYoTf4nfxDMXgfmvshtglCQT149m9bVWipOowWScyQW
         U23TJ/Wn41FrSYO0iw7UNnpa1XQ9yeMUxAW6wkoU+HNow8tA+Ny/r6JVEKN9pu+t41BL
         1o4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330301; x=1797935101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QpHbuPgFj+mZ71ne9+7OIXKL5pTeIJxaNfgE38yOfnM=;
        b=hoH4I8RCzleDtyipu4Q/x7dFkz/RIhC7nDTkWDI+Vu8IkUalg/qztKhDCg98FgcWFG
         LAktq/9GWcbhDidcUk001Xy/0H9TYWDyv+cAb4O8A2cztmcM+oUORWXiXl5C/NkxssLL
         T7zALiknt6PKAyaNuDJ6vKOvAx3Z9Iird5DVfyNhPl1tbWhsPDSRXw6m8N4tiFc4SKbl
         1r+k3ef55cYgPivcJEiyr1Fva4kqDv0iM0fKqFQV/7Xe9XEkhu9PNK75CulL/Q4f8m6L
         lztcc+Y2o9ShadMKiuO/NyUxwjfY6i1uQa6SZg+UQYWmZ9awwpeaKkaz5tqsqueV662d
         JdVQ==
X-Forwarded-Encrypted: i=1; AL+hErG/f0sAnjKWF96n6JDZaPJ1hY88JNZOicaChL9UJDQH5YQIEnihJGKdwv0wlfXrFbAPnGQpm73cWnuKwCGf@vger.kernel.org
X-Gm-Message-State: APuU4Z9xeZstjLfWDI5KeGm7UBfXxoUWb4R0qxBMZFKPcAMJ4PfCPkC0
	qXGQCnZOAPVhCAc+oiYlN/cd5uQwU8L6Cu8Flm5eHw1sIK3CwgDvJnIYJncsDmtn3H3PGYZKz9z
	yk57FuKtFQzcoxZIFN5hcnuUNeT/NeXFeAD45CnYg+Q2yhSwl4In/OrDzLUuOBRcIfKy/
X-Gm-Gg: AZFdTZfdYybm1A+UNENZEB86AbgsySvmuvhxAiDAihoq8fPN/sMb0AUjqk+hD/StKRD
	uAdmXL+JEcVlZJ8YMyzb55z2sN+VfXq934Om/Tf5c7qX85zuxmXHdpKZuYZhKypV41ihW64u50q
	rsAFD9fnzDBiZTjJdv+pLxdsI9a0ACh3Ii70yYApMIs86/SamOMSV+/L1v1JGuMswc4zd9FHv7n
	BX95+DU5qL9Stw0wONODsyJ5i5+XBrv5PHLtRDce2OLGSESm8MisbsizgpEqqf261xDs2HJe7Nr
	BNov8dmT3RDY+7ZWuLIajiVdvnHUCeDynU4YUWWr9HFwRo+i/C505Z3HcdApnWrfg8Tug7k6glL
	pAid8YpnMrCpnCyZ/szBz2kiaFyCUQAR4WjmMSa5CewXsKMKDKEYSgaJBg1H9KjdmFTJT99KC5k
	HGRwWRYMWbXWIkh4Mpq8fffPPpXMSq/HSh4jr5qINN7ZoUnqHhQJW5RBuEYbOHlgk4AWeRQS/J5
	Nu5rv850WF9240HBv88dmUdtIqHPpfCrP+0alc=
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr108414371cf.14.1797330300782;
        Tue, 15 Dec 2026 02:25:00 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr108414001cf.14.1797330300130;
        Tue, 15 Dec 2026 02:25:00 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:24:59 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:53 +0100
Subject: [PATCH v5 02/15] media: qcom: camss: csid: Add an operation to
 read the SOF timestamp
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
Message-Id: <20261215-camss-hw-ts-v5-2-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: eqeANcXjFRb3pCO4sFRe4w3dbyeDF6G-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX4s0ILhjHTbiP
 eSTc5OKVLzPRdcz7sblLRKfB0+ruM0IhpSwfwxxmnO/RIVCgKkp3kWAm54F5Rnd8RaR1NnMqr8w
 0+V1bH9rhiXHgNDDt9jYhq988UUgJvhI0iWE8SfeXdk7AUkP/nhqwmwmfG/c0Yh1jMtODzmguFv
 PWl4Ci9h9KySy8RnJl2UFabi2gsU7mKND7cmzHUuBvOP6xc/rrVIJDqZ3xpjxe8qYGdAWD3knvF
 1m0t8E5TkuAe+Ei3hPUGUWSvYDbmQsvrPZzHFamhLNZ8H5i0EjxHw3zoG9932IID87OcdgP9XmT
 RE9RGdXUqIYAc4HR0DXZXUirQGD6slY0zs4bN9eLtwus36XjtLNKmqp/FXjYBcJHyAjnhLCSg7b
 c6eCOycJSz4U25yx2unmDgdqhwwOauCgV3jAtFEOKValbcJrFB7gTrBA1LC6UK6h41CllBTGpos
 Nb/RrCJF5pqufkPsiwA==
X-Proofpoint-ORIG-GUID: eqeANcXjFRb3pCO4sFRe4w3dbyeDF6G-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX1DodhiQI9FV6
 rlvZgvMUlRMG1Ah7bXIluq9XvUJcbvuYuz2cRD35gvgics404j5fPR1qAuPA2P0F6d9FZOOusuq
 wd41fFHGcJAMLUtbOUtKqYtEZnKOoU0=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21157d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=n8IlR8rfZ27013JM:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=KaY8RL6EcPY_d2WMAOkA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

Modern CSID revisions latch the global timestamp counter at SOF. That
counter is the ARM architected counter, so correlating it with
CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
into the time the frame actually started, rather than the time the
interrupt handler ran.

Add a hardware operation returning that counter value and do the
correlation in one place, leaving a CSID revision with nothing to do but
read its own registers. Keep the result for the frame being captured so
a consumer can pick it up the same way it already picks up the SOF
sequence number. Revisions not implementing the operation keep reporting
the time the SOF interrupt was handled.

Fill the frame sync event timestamp with that time too. The V4L2 core
replaces the field with the queueing time today, so this has no effect
yet and the core change letting a driver provide it comes separately,
but the driver then needs no further change. The buffer timestamp is
left alone here, a later patch moves it onto the same value.

Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c    | 123 ++++++++++++++++++++--
 drivers/media/platform/qcom/camss/camss-csid.h    |  27 ++++-
 drivers/media/platform/qcom/camss/camss-vfe-17x.c |   4 +-
 drivers/media/platform/qcom/camss/camss-vfe.c     |   6 +-
 drivers/media/platform/qcom/camss/camss-vfe.h     |   2 +-
 5 files changed, 146 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index 4a8a8295a9e9cd07e6152adfb8776bcb638af9ca..4d435407c8e6e9c5fd86c22bf1972e39169d36b5 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -8,14 +8,17 @@
  * Copyright (C) 2015-2018 Linaro Ltd.
  */
 #include <linux/clk.h>
+#include <linux/clocksource_ids.h>
 #include <linux/completion.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
+#include <linux/timekeeping.h>
 #include <media/media-entity.h>
 #include <media/mipi-csi2.h>
 #include <media/v4l2-device.h>
@@ -37,6 +40,20 @@
 
 #define LANE_CFG_BITWIDTH 4
 
+/*
+ * The CSID latches the global timestamp counter on SOF. That counter is
+ * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
+ *
+ * Every CSID revision implementing this latches that same counter, so the
+ * width and the rate are kept here. A revision latching something else
+ * would have to describe it from its own implementation instead.
+ */
+#define CSID_TIMESTAMP_WIDTH	56
+#define CSID_TIMESTAMP_MASK	GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
+#define CSID_TIMESTAMP_NS_MUL	10000	/* NSEC_PER_SEC / 19.2 MHz, reduced */
+#define CSID_TIMESTAMP_NS_DIV	192
+#define CSID_TIMESTAMP_MAX_AGE_NS	(2 * NSEC_PER_MSEC)
+
 #define MSM_CSID_NAME "msm_csid"
 
 const char * const csid_testgen_modes[] = {
@@ -775,9 +792,11 @@ static int csid_set_stream(struct v4l2_subdev *sd, int enable)
 	}
 
 	if (csid->phy.need_vc_update) {
-		/* Set to -1 as we want to do atomic_inc_return to read */
-		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
-			atomic_set(&csid->sof_seq[i], -1);
+		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
+			/* Set to -1 as we want to do atomic_inc_return to read */
+			atomic_set(&csid->sof[i].seq, -1);
+			atomic64_set(&csid->sof[i].ts, 0);
+		}
 
 		csid->res->hw_ops->configure_stream(csid, enable);
 		csid->phy.need_vc_update = false;
@@ -1362,7 +1381,7 @@ static inline unsigned int csid_pad_to_port(u32 pad)
 	return pad - MSM_CSID_PAD_FIRST_SRC;
 }
 
-atomic_t *csid_get_sof_seq(struct media_pad *pad)
+struct csid_sof *csid_get_sof(struct media_pad *pad)
 {
 	struct csid_device *csid;
 
@@ -1373,17 +1392,109 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[csid_pad_to_port(pad->index)];
+	return &csid->sof[csid_pad_to_port(pad->index)];
+}
+
+static u64 csid_timestamp_to_ns(u64 ticks)
+{
+	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
+}
+
+/*
+ * csid_timestamp_to_monotonic - Turn a latched counter value into a timestamp
+ * @csid: CSID device
+ * @ticks: Counter value the hardware latched
+ *
+ * Return @ticks expressed on CLOCK_MONOTONIC, or simply the CLOCK_MONOTONIC
+ * time of this call if the architected counter isn't what drives timekeeping,
+ * as there is then nothing to correlate the latched value against.
+ */
+static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 ticks)
+{
+	struct system_time_snapshot snap;
+	u64 delta, delta_ns, now;
+
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
+
+	if (!snap.valid) {
+		dev_warn_once(csid->camss->dev,
+			      "CSID%u: Can't use hardware timestamp, no clock snapshot\n",
+			      csid->id);
+		return ktime_get_ns();
+	}
+
+	now = ktime_to_ns(snap.systime);
+
+	/*
+	 * Translating requires reading the counter the CSID latched from.
+	 * If timekeeping is driven by something else there is nothing to
+	 * correlate against, so report the time this event was handled.
+	 * Below CSID means clock-source ID.
+	 */
+	if (snap.cs_id != CSID_ARM_ARCH_COUNTER) {
+		dev_warn_once(csid->camss->dev,
+			      "CSID%u: Can't use hardware timestamp, invalid clock source (%d)\n",
+			      csid->id, snap.cs_id);
+		return now;
+	}
+
+	/* How long ago, in counter ticks, the timestamp was latched */
+	delta = (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
+	delta_ns = csid_timestamp_to_ns(delta);
+
+	/* Fall back rather than reporting a nonsensical timestamp */
+	if (delta_ns > now) {
+		dev_warn_once(csid->camss->dev,
+			      "CSID%u: SOF timestamp predates CLOCK_MONOTONIC, ignoring\n",
+			      csid->id);
+		return now;
+	}
+
+	if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
+		dev_warn_ratelimited(csid->camss->dev,
+				     "CSID%u: Too slow! SOF timestamp is %llu us old\n",
+				     csid->id, delta_ns / NSEC_PER_USEC);
+
+	return now - delta_ns;
+}
+
+static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
+{
+	const struct csid_hw_ops *hw_ops = csid->res->hw_ops;
+	u64 ticks;
+
+	if (!hw_ops->sof_ts)
+		return ktime_get_ns();
+
+	ticks = hw_ops->sof_ts(csid, id);
+
+	/*
+	 * For double-buffered CSID registers, the CSID configuration is
+	 * only latched on the first SOF, so no timestamp is captured for
+	 * that first SOF.
+	 */
+	if (!ticks && atomic_read(&csid->sof[id].seq) == -1)
+		return ktime_get_ns();
+
+	return csid_timestamp_to_monotonic(csid, ticks);
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)
 {
+	/* Read before the sequence number below, which arms the first SOF */
+	u64 ts = csid_hw_sof_ts(csid, id);
+	struct timespec64 sof = ns_to_timespec64(ts);
 	struct v4l2_event event = {
 		.type = V4L2_EVENT_FRAME_SYNC,
+		/* Ignored until the core takes a driver provided timestamp */
+		.timestamp.tv_sec = sof.tv_sec,
+		.timestamp.tv_nsec = sof.tv_nsec,
 		.u.frame_sync.frame_sequence =
-			atomic_inc_return(&csid->sof_seq[id]),
+			atomic_inc_return(&csid->sof[id].seq),
 	};
 
+	atomic64_set(&csid->sof[id].ts, ts);
+
 	if (atomic_read(&csid->frame_sync_users))
 		v4l2_event_queue(csid->subdev.devnode, &event);
 }
diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
index a0a4ec41e9264c285a4a510b4e903a7316da1f63..e9c22b985011431766bcf3c7b45834ba6532a6da 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.h
+++ b/drivers/media/platform/qcom/camss/camss-csid.h
@@ -111,6 +111,15 @@ struct csid_hw_ops {
 	 */
 	int (*reset)(struct csid_device *csid);
 
+	/*
+	 * sof_ts - Read the counter value the hardware latched at SOF
+	 * @csid: CSID device
+	 * @id: CSID src-stream ID
+	 *
+	 * Return the raw counter value of the most recent SOF
+	 */
+	u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
+
 	/*
 	 * src_pad_code - Pick an output/src format based on the input/sink format
 	 * @csid: CSID device
@@ -156,6 +165,16 @@ struct csid_subdev_resources {
 	u8 id;
 };
 
+/*
+ * struct csid_sof - What the CSID tracks at start of frame, per src stream
+ * @seq: Frame sequence number, -1 until the first SOF of the stream
+ * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
+ */
+struct csid_sof {
+	atomic_t seq;
+	atomic64_t ts;
+};
+
 struct csid_device {
 	struct camss *camss;
 	u8 id;
@@ -179,7 +198,7 @@ struct csid_device {
 	struct v4l2_ctrl *testgen_mode;
 	const struct csid_subdev_resources *res;
 	atomic_t frame_sync_users;
-	atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
+	struct csid_sof sof[MSM_CSID_MAX_SRC_STREAMS];
 };
 
 struct camss_subdev_resources;
@@ -272,13 +291,13 @@ u32 csid_src_pad_code(struct csid_device *csid, u32 sink_code,
 void csid_sof_event(struct csid_device *csid, unsigned int id);
 
 /*
- * csid_get_sof_seq - Get a pointer to the SOF frame sequence variable.
+ * csid_get_sof - Get a pointer to the SOF state of a CSID source stream
  * @pad: Remote pad of a consumer's sink pad
  *
- * Return the counter or NULL if @pad isn't a CSID or the CSID doesn't support
+ * Return the state or NULL if @pad isn't a CSID or the CSID doesn't support
  * SOF tracking.
  */
-atomic_t *csid_get_sof_seq(struct media_pad *pad);
+struct csid_sof *csid_get_sof(struct media_pad *pad);
 
 /*
  * csid_index - Get the index of a CSI decoder
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 9606236046629c2210740d829bbf5f55cbc09f1a..d5777b93cca97ab6643ab15a9d4627e09cc50208 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -491,8 +491,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	}
 
 	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof_seq)
-		ready_buf->vb.sequence = atomic_read(line->sof_seq);
+	if (line->sof)
+		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
 	else
 		ready_buf->vb.sequence = output->sequence++;
 
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 3225174c063eb1b351d00d6f369c0c5c80a0b587..9b95a64e1b578797162db5b7f1a33c23d6f5e968 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -457,8 +457,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	}
 
 	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof_seq)
-		ready_buf->vb.sequence = atomic_read(line->sof_seq);
+	if (line->sof)
+		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
 	else
 		ready_buf->vb.sequence = output->sequence++;
 
@@ -500,7 +500,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
 	unsigned int i;
 
 	csid_pad = media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_SINK]);
-	line->sof_seq = csid_get_sof_seq(csid_pad);
+	line->sof = csid_get_sof(csid_pad);
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index c37526caf9a6fc052c3f4ab4215e635167f6da95..b0921e348f2c73a5533c196400c70da187be2cee 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -94,7 +94,7 @@ struct vfe_line {
 	struct vfe_output output;
 	const struct camss_format_info *formats;
 	unsigned int nformats;
-	atomic_t *sof_seq;
+	struct csid_sof *sof;
 };
 
 struct vfe_device;

-- 
2.34.1

