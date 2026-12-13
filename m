Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126897;
	b=5kpOnv3hslQCUU6c4UR56r63UDlW2EBMauz57/gUplpkzMLrAIW4NsicyFcZr4o9Uy6G
	 9cQcvX7WG8GCzRpFi3E5cHlKlRP4thyEELnrVi4qJlFy9a+UFS6oV0mokmzt6oMfAPFAg
	 hKOMyzYzTYfJc1uXNpTqEHuxf1fcX1/qt1CqpHbX7GNvjwb0uiLR2N9aZT2nzUrZdvpUl
	 0eIZ/pnFYd8dfnKb/pMgqsQODpeAUok+wX5ghq8ZA9Y2l3YQg0Xvjx6jyk3qDKsE3BaEz
	 J531cIcZM//FjgmKhxXreKJC+XlBkpYdOPeVn7YKopxgwA0jEaLxqjzTuECdOf6e98w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
	b=yxEWPQbZXsExUd0mb4b/lwEC4CpN97Oluo/4JlrQEd3/1b3q0Wq7PLXyX6Oey1iqm9BI
	 shieXDcZmdlgTQELAKSTwZcksyXSiC5EoXIXn0hQKdtRc3ntPm3LZw4hI2hk8uB9JOYlk
	 8CB0R+leWS40o8OrJIhFf7rIkzIk8SN+qh56LFCJuyj/VJqAiABRpIEcougCWAgNSr+JE
	 seo9m73YMaDpMa/BewwvAFnjWMrBwvCbBPyLpW05z702uQ+3mnea1TdU9GtuEkrtwybXr
	 OxeN341ZewMjetESAQeQhBvojTavRKrHz8YesKhAa75IlUyWppA7uBzwHBkXiMd0Yxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oQ/KWizA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1fgiajs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6B3606A33C
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6B3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQ/KWizA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1fgiajs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaRla3860070
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=; b=oQ/KWizA41Pb2D4d
	pa6pEIvv4ZVOKq5QhbqMRWMElhWwM+hFv93n6lKrZjBoKOR5AezfkLWCEpeEywDK
	T5WqICUWmlQOzCu1rxo1T6ahynwhB1NdKrOmctTr3ETNyJpbl2OAbKUZuK1FgomN
	svQHnWCGeJNM/Ayg+VEl3W2Qwr9dlNxG2vqAeOCFIEFtRRu4xcEeSDPd9chtXqVO
	HMGAuKOtzCtrhU+70ZpObFklfxcIZU52RFC/yXiQzub5OLK/25EqIvbEUgVeydoj
	CU75JMR3iR8/HTRpyA9Vk7+4ufP9NpssocuvEgfQKSvIBic036L4cYh3q5CMI8/d
	K5Y3Bg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9sxh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so249903385a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126895; x=1797731695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
        b=T1fgiajswxq6UANsmqg/6gSeOJEsmVpFdGXpNmsTGdYdMXtoMBqiaPyuLSXMvtflYx
         hj15j7JkJYWtN2ve/F1zN6unsw0Tny/fFbk5r9YaI6gKoMibV5z/W2CHLGewIiaBJlHn
         INr18u3vb684mh3k/w3msfbpkQceZpZS/NerD20n18iQOuw49f8XMDXZDk23UyLgbUEa
         vD8FYytouki9BgvB5GmcaR0Bydllnc6m0M1UxkwFkdJL8De8fKcIPIA4Bi4X2MyZmH7c
         uB/SXYr9lwe9A2wOv0B0jxhTPvhWnDDGj9tS3u68JekeM0wpo783EKhZBSZUsju6m+hU
         GiZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126895; x=1797731695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
        b=mVVxhOpxBO7pHBRfO4AiNdpraPGYJfv1kdwKjiZPN+nrwaH3Cmq2jJy+iTr7m8QlVb
         LgnaPmyxpRnvZFmQ2+mqnok0oRWE2D0c1mOnPp0hwKhs3Jr6Qizq44LT5U/8KPC0u9bX
         HdJZAv7MtDWeR+SeQddtZfH/zhiOnn9OKOzSEoZg3W11gXne0X29SwmA6BrEdo4RuGYO
         TfeD+ZnLBDRkMoVdFke3W4CwAct+f3HNIczgYxv4uKWyxgzGhujSbS/4pNGGcGg5PWQp
         h0I8SXiLDY+Sqb7HSICut1oap6te80zyfLcmbD3HmxBLkIusSP/HInp8W8IkRO+MWqRP
         asUw==
X-Forwarded-Encrypted: i=1; AL+hErHDczRF5M2cENcnyN+w840jkfIkb9yBsUge47Oid2jK0/TI2VAVRSvER+f5dpEJ2eVlhOpVYYphquyRTJ8n@vger.kernel.org
X-Gm-Message-State: APuU4Z8ReYALqcOQwhRNYP4WVaFW0hNrB835i5nqtdSDzw50GA3tcNJN
	kjSTjSj+2H7VCcKZIeUnOje4uOoTJOmq8RHCB7cBoYlGcjPeyV/7hKfSpfsfo9FV/SrQIWAzk0P
	Oekfqibyr6r1WdgUYLBSUTuIS4xd6JEflSoVtb93Jp0bbkQJClRdgSvxas6dMcEPKHsVH
X-Gm-Gg: AZFdTZdNQGtT5uL3vdMAMMEm0/HJfVMquCqb75z/liyp6N+Es56hdY37gaTfoI8DKx7
	k+MVBJfu/Gs2+GUbe/xTqBuVKlJgCR/6OLSj4OBtJWZ1saJ6LFlFtO5puZ+1BXFpcuvimoVPORD
	2/ElcOtiXEyeiSBux4/TcVpHe6m7gpsQmh86N7v9n2MVKAmN9e1txogdxBbE1ppOdGo9mpiZz9i
	NKrsqGggVDjjjwB+Z0BjEX9ZnXFaH5fjpZoucLcgJyjFes4NNBEF1+49F9Op1k0T1ZaWkjADTpW
	zxx3eTM4AQpG0eUXnwVgiovLH9ii2aRjie2+MpkEjDVkXFlkCHAa/P7w1pTdrnpJ4QNdH86wf2G
	y06FhIcgSQlHSeIPss0vPtTsLRIGSxqvR2iC737WavqvQ1WaWeKDKrL4uef0xOkAEJ/hLvFa4rS
	rVs51pHa0iA7sZG6OG3O0UhXBel7rmF4b+QKbHncQHQoqpJ/eg2z2TFiGIMyHG1A==
X-Received: by 2002:a05:620a:4495:b0:949:68b4:6dfd with SMTP id af79cd13be357-94b00311c4cmr397001885a.70.1797126894867;
        Sat, 12 Dec 2026 17:54:54 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:949:68b4:6dfd with SMTP id af79cd13be357-94b00311c4cmr396999785a.70.1797126894393;
        Sat, 12 Dec 2026 17:54:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:05 +0200
Subject: [PATCH v3 12/15] media: iris: accept gen1 encoder output at a
 non-zero offset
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
Message-Id: <20261213-iris-vp8-v3-12-5ad9bb1e08a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3069;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IJwGvUOPVUgwmYsztreUokSoTptOynGlO+9bbQjJ544=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq6RlVBbMXQm4fIdsV7mQG0qrILAI/jT5KSN
 M4FrAUB97qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36ugAKCRCLPIo+Aiko
 1caDB/42TXRpnusLLdWrpPzOMCRgdk8rC++G/0yJg48I/oEzRr2JGRwWZJCCQ9AX/YwaL7zpPQ/
 /BfGqTjM2vcSP8E/hJC/l5PVNcYnLeUSjQWlUZR7GP9C6DNHm9KzTrZLk4HH8EzEjj/sy9mGpcu
 L7tFsBK8GzdsXjP/0qvW9ACdqcdrLdpaghG9yfae7J06qxWEtI0x6YhzQHokbHQ/PjPffm8dToZ
 R7BN05S3HFJBMrBeDvTzVHESMiNEU16uiuxo2+dN1azR0bmffT4TV2KI9bJ4Bm2teq7gO43ZcEM
 rkOFlAMdDlkY6RE2OYE+QXANxm7ENq1t/lBn9e0IlPjFVyrp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX1c6tgOuzwMqL
 U17NTC+8tNhPwZp3CSJiLNDLvsBjnsyAraARuqVhXvK5dRhD3gt19BuqJWdbbhJkgjMASLdxe9G
 rRnoBzdSt5TuQEo8fJ8r/44HTP8Fqhjop4rL1ZAxE8qaPxQL3BtBUfCCLxGna4s5vUlODUxZdgd
 tQJfXpR6OA14b7P3CVJ8FrTsyuo7KVcZ5kBSPtLYbpriOF92hhkAZkLuySYnBcOwumhlvv+tPVW
 qSvXsC8vDorBsKxZftMWXRCs0AEQ6JvXdmc4rtNis6IN6bcs4DwkaJZaIc+Al2ASzI38qrIRZLJ
 y03kLZOYvn6KP1p0RgRemIShrBVzY2EJQedKCscS8YYZH/iBf0Ul6MN5kAQHgTwQdLpVsnXnB/a
 jMjGLYK49FFOiNU5REGWG9eJ0BZjGCyEu1V2o1ZuJbQ/8rFA+HAhYhFwc3motxR8ewZiXL2D6q9
 xKeZMqzFiQ3ELjq9bcw==
X-Proofpoint-ORIG-GUID: VnhiCQ8ibuwuqtEtf1DCIRCPb0dbkJDy
X-Proofpoint-GUID: VnhiCQ8ibuwuqtEtf1DCIRCPb0dbkJDy
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfaef cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=EC07ovgzqpr7jdem8_QA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX6DFE1J6MV1PS
 OwDPasIzeIlg2LvRBR9W/V9LtWytJ0WHdjSm6fHoR+Nnr+a1mBQu88ShKRdEnYF7JPlYQKv2FXK
 DVYqlTwTtsvarX4Qq/qNinP5rULM6nE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
and by the offset it was queued with, which is always zero, and reports
the payload from the start of the buffer. Firmware that returns the
bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
every frame dropped with "error in ftb done", and the leading bytes would
be reported as payload even if the buffer were found.

Match encoder output buffers by tag alone and report the offset through
the plane's data_offset, with bytesused covering it as V4L2 requires.
vb2 keeps data_offset across QBUF for MMAP capture buffers, so reset it
when the buffer is queued again, or the old offset would be passed back
to the firmware.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
 drivers/media/platform/qcom/iris/iris_vb2.c               | 3 +++
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 5c0f76cbe828..7be3ca14c7da 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (V4L2_TYPE_IS_CAPTURE(type)) {
-		vb2_set_plane_payload(vb2, 0, buf->data_size);
+		vb2->planes[0].data_offset = buf->data_offset;
+		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
 		vbuf->sequence = inst->sequence_cap++;
 		if (inst->domain == DECODER)
 			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 8de6d86e7c66..4d4bd5fa92d0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(buf->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (buf->index == output_tag &&
-				 buf->data_offset == offset);
+			found = buf->index == output_tag &&
+				(inst->domain == ENCODER || buf->data_offset == offset);
 
 			if (found)
 				break;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 6638a899ea31..0b0d798d024c 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -270,6 +270,9 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
 			vbuf->field = V4L2_FIELD_NONE;
 	}
 
+	if (V4L2_TYPE_IS_CAPTURE(vb->type))
+		vb->planes[0].data_offset = 0;
+
 	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
 		if (vb->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
 		    vb2_plane_size(vb, 0) < iris_get_buffer_size(inst, BUF_OUTPUT))

-- 
2.47.3

