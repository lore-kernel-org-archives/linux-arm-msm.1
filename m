Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316833;
	b=staYl1y3tbwE5//KOGf/LCinW5fQA8eH18JRwpT9diWmMR+Ds7X8bi07sFR1sY6af6mn
	 96Q5BHqebN3WxWUzr8jwLUN1fUSgttTI55Q3Q9u8MuKRx+pJP6braNhJrc7RDqE2O606c
	 VQgkyNTeE56jITe2XyaWBBlaCNaHAkixxS+bHdslP8krJRsamV+2/cy7g5rf5e6KkMjFl
	 povie1dkIoyj33/lM1SjWFbz7y8DChroj3Wy/YGUEiT/Fi53biBAovFrNVqBpxvnBLWwR
	 NuwIcqWCQoIcMRubb4oRCihSOjS3ZDwVxRGaMbQIxycAEc7l5jrYwKFvNMOrApadV/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
	b=jBiIwfrJCcu2CqDeI7ocAgBoxeKasQED/IdizThsHL3uXQkmSQ6KyWeFLrKfVp0/u2Ff
	 un8ze0HlzLx3n3+CO/+oz1TnD1gcQPxQeeH//gAFNeDDsE8f1geBK0UdEVjo4sGsxw8Qv
	 kdbpuFkB9zVOW6fxOoFcjgsXO+a0ud8n93AIB+wJ706z//rUpFlkEPTpIOFGwQQWAm/Nd
	 78yoWLrFhHadmUqw3chGmOaX8BaKUaA9cwctri6iQ1aBx+Smrah8ivZ97qPLjGAspZbqw
	 lSqOBy4dCf5hDEN71wf4MVTVwITI0Tt87nQwIuDncGfbtH0+KinifFyP991EYeG3Obg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWyet8bS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXNUUv0H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE924606A68A
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE924606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWyet8bS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXNUUv0H
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmRdQ4074268
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=; b=EWyet8bSxbRWY+Ij
	Bl2If7f+xzNbwjzP3ObRKSw6DEyMWrP5iWyTXmxTt/9t+K02B5/Th5wm7QCNnN+q
	F+n6qQfgY+euU6EhtiXaep/yIXLl1dcFBrmRsoXY7hRwKhfs8S9390ISpVw1HPPC
	D8uiNbx6iMHLZhqZ2EFFGwc1124mqkgyRgS7nrIvnx1bKZNt/xXOr2lEJqjhk6BM
	06UsoLGyupRU9snFwd0VhxOmdzmIWqts2Pr7T0+uRJQi9rk4lmi6GEXqjn5sc6ze
	YgiGRyqwecnk8xy5tJggVf7yyFlXCqz/edpZdHOuZGuIJXjlmIfZSAfM18IABDnU
	eZXbXg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7ayag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:51 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d60dcf2aso36426137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316831; x=1796921631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
        b=PXNUUv0HWQPu491VwRBpDQ9qSg9XGXX/5LXVr70XUNtQfCzI3KpVldbP4K/5TAOK+v
         1psar2fDY4qKEc6pcNGW5Yo19ZblA2ag3YknYuLimSfEyevrTs8p9lls+Au9ADKnK+b7
         dIDm3vwUFkaBiE1g3rA2OdaG/fOzccnxAzuq0nHDZrnCHeiKEdY8VCsOBAliDLxVBdl3
         qn1L9/Y0wjeVEo0Ph6FnNhVPBkMCUeDLmnB+oyCSMcpLnTSitjWXR3q1QEGsWxmF7Yvq
         +2nzVxeoq2CUQNDM2FJFBUUJsOTzvB8hHtUO+zc9/JIYg20DWQasWaG+yu2PTJnXXoEs
         GFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316831; x=1796921631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
        b=T9cM3yDorrxddHyWzgg7Nv/H/5KEhYIhkM8JyQj0jkZL6Vv3rDpTZO5eDHPsLP2RvT
         KApmjYH5wP8zAVxTbC2TNIUVW4x+mhA8Bn+GvTsZ8W2W7gKQqqEBH+s0AM81OngJJVJc
         VnYKgipxCKDSD/KnvKPTb5df1cLiJeza9xDE1SoCXb6gkekX5MeAovS8PmoGnZyqhLsk
         J6IpMAFWudAjDdCbQ6ozpl2FPSxi75ZaxGygTJnKHN4ZCz7Lc6e1jhogD9J1P/jOYL4O
         BkQcFhpjBNpQcgRit4u50ZYCMo8TfvsUvVpKMo7x7Id+8FjH8M2cf6hrgs08akvgDWHj
         FpPQ==
X-Forwarded-Encrypted: i=1; AL+hErFCmU3Mmk/BdoTrepzYFicbrUjsPGH0dET/rIaZJDXfGshZgPlizOM4KQXGNXI21oCEiPQC6qupWb0nACzQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+RwTYFqZytp5udXlQIhGXLIbpqmItyOrwITMkAw97TP/hYOycO
	aFYLGYANmFKgn2xxGIEP3rrPsTTQCDyhpdnV4yojmCoT9OjGnIGGiiNPR6/kPfx2Tsiglrp0qUz
	BWqmA5TrcyfCsIkaQfCQggGRIT2uhZXsSmd/yhbf5ASVZUbwQxkntmahUQtWaaX/fdrE6
X-Gm-Gg: AZFdTZdDDvxK5MbiMCVYyyUfKGvUr1r5kmTYheXl3q7j9ZiJ1p1rzHwnbZDofwVDt1U
	lBarb1K4A0WV6eoJJY0cXB3ybd3p5F6cq5zCakzyUmeQkBW0Hx3roiiS3/WfnVEdXJ1pXTlu5de
	JKWH+a7+FUj4zLVgB7235hYHEPQGVV8H5jqmyXVbYaTMM2/wEw2Ei87Ro+jFC4+oZcd7GogJXta
	SFeWmy9S1Duz2MRacEYibD2HfXpx4bssev1zhg76d1i/ENK5r6kuJ8v+PcAwHDtfwM1cqHWZ+ID
	3QbtVDK6L18Uwa/88oDUguIedoUlLgIhyXZwcFR+x0onnXYawAZoM98OFbaqv8200XwIZgnoeEW
	yVAMEcYbXn25PbQJhAuLKdpjwA8Q/gdrrta+Cm5uAHm5X7T7eRzOl/gNJawCnIq13zZbeLdyg42
	IAEsuwpJr2FFCe1AWujGb+sWVUR5dCVfU5PPBmexP0kUv8zPazrXbxsjQx6GNEJRkCsxR6KafZs
	pH1Wc9LMb7Kr09JUgSEgrGsYBV7
X-Received: by 2002:a05:6102:374d:b0:7cc:971a:61ee with SMTP id ada2fe7eead31-7d7393ff678mr32308368137.10.1796316831099;
        Thu, 03 Dec 2026 08:53:51 -0800 (PST)
X-Received: by 2002:a05:6102:374d:b0:7cc:971a:61ee with SMTP id ada2fe7eead31-7d7393ff678mr32308337137.10.1796316830577;
        Thu, 03 Dec 2026 08:53:50 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:43 +0100
Subject: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start of
 frame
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
Message-Id: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXyqn0xZtgEPyr
 1iRqxzwqmMFpAzWUnOEoGH235nLxs4IWS/SyPllVFNTDJXyA6h0sXclqV01nGdTGq//ne0VJEJs
 A/YT7p1+xTzXztNEkteo/kfx63Vn6AZfTHDMBNGLI0+G5hgEu6skINVgihQVAB/I5goXsFRJBIx
 Jf6e9nqDyFEjxHNMwArHpmH/TICoXN6W9WnB6zYU4tC0KOLVXSxYBXoSC6z0Px74eduUjZJY8e+
 QiOImxxl2RDbKJnYbR/mhs1cxnr2uksRvoobcz19BIFywns2bvFCbpzymX0WVXrhuzUT4ZSiSb4
 Ae7FSvHlhFZjm6oA22rM56WTcpzcWu4A/ralH8GDXsU4E2lpLeUwt5f91abqTQCvaKZzMtfsDJq
 ltKtrHEXV/CCTQnOXCnVXNhSGNvTGoDsRgrTrQ6IrjqVerOk99vkF/UgP5ZXxdxm0Bd0eoP72B9
 GhK3cz9x2CdvN8W+jOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX6LpNT/hl3+Kp
 +1iBMR9kVVkCP+bt49jIMX5GdvZa61PWej46H2r0uRIR2VXtDKkC4tXjl4ajbMNdqt6rAvCHkx+
 XKyYHlbwRt/XvhoyR/Sx/uxCvQG4Gas=
X-Proofpoint-ORIG-GUID: 5SmKnCly8RorLiSGjJUZjuCJ2sFwrvBv
X-Proofpoint-GUID: 5SmKnCly8RorLiSGjJUZjuCJ2sFwrvBv
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b119e9f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

Buffers are stamped from the write master done interrupt, once the frame
has been written out to memory, while V4L2 defines vb2_buf.timestamp as
the time the first data byte was captured. Use the SOF time the CSID
already computes instead, handed to the VFE the same way as the SOF
sequence number. Hardware without SOF tracking keeps using the buf done
time.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
 drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 75f83601da8ef671d8a9f63e8df264729bf256f2..25840100a6565aef25140c7c472cd302573c9477 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 73320bffcd48936372a2b2c4f79b09d3575bdcec..87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -474,11 +473,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];

-- 
2.34.1

