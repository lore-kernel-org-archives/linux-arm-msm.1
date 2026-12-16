Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462956;
	b=wbqr+a4N6QMvWN/catdlSTi0Bp1e78GsYkVxtoVhgG08HGWuwYaRfaLcY5XKeQwH7Cmz
	 53P61ASYIbYPqw9jvPZNWv1SYQFRIBUDa0FUNxCrY+Qtre+9YSu4QnTQfSFNhWz3mtS1D
	 LHGe82OwwKORhohylPCNSkurszyWcARIwuensfFksUvQ4/ceGaY+3vdMwX6m1JyLZlP78
	 e/bPx9pe1RZ0iSDB957LkF/iw+2OgzmPRlGKEYJMSSxIq2NEL2nkJK1sh9c2ut8w4g15w
	 5bYjMeKku5jBXyBKVmF1JyfavbyLiRWEAxY18H6iP/tlX8d+wiA9iPgArZtzJQ9T59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
	b=cuSo967TJNpjTR/DJpFxj4jjtb++iJI5Yx59/KDq8WpCsJALGLblqbX1SPOl9O0DMqFs
	 rJ6u7PoZX47TlYK1+4XBvFo/8JXxT8FAEAgOIz2ZomKua/2VBbr94HlUeOER3UUYbLyBk
	 QJ6Q/PLwVYx3rf6NikGA7ZRychSmffFq8ljNLjGxfNdsKJgBGh9i8UiZJmHLFC4BhALnz
	 eCT6wnxzhTf8coBg/LuequDLH8Ef+kx1WF4uRWEs5l+aAqxanseHxp4SnsZoPZJIYvBdJ
	 Z6dGRSvhZfUW5hji2jm8Sgp5w1oUXgmXTGOkyd8ZlL0wkHTrCRIJ2ewRTAO+W3TFDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMlvnIHm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HcbwrQYf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09848606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09848606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMlvnIHm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HcbwrQYf
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6mgw3166700
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=; b=pMlvnIHmhAKT86m1
	RcO2yjPS41zau6P2xdqmy51q1IYW8zBON6thrH/wWPCaK/RZHdN+tsHzrvooewbI
	/Nv04GtOtIKr8EGg2tHthbWB3legg1rDSwLj1rhCW+RJMv+IOnJkGVm4976+kRnH
	TrWb8KCGjlm3XAd6xOeSGXUMORRpFyyWTQ71pocXuCC9zpULgpGq8QHaGKG1FExK
	o/RTSDgR4ASDdPU2+l3cpu8FRM6oST/7wkr2MPL2C2DGdw5D9Mhn3BIPQ5+V8NQX
	vshUfYiOoVmy7tOTDnyJo2BNEQ6mVouTLleIzzg1uVL7mZgArrzcVx9ZS+VU6Lvw
	7uyHQA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so29856585a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462954; x=1798067754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
        b=HcbwrQYfk2/kxGnd222U5Y/0X7rzX1+K2f50/a3BI3aBurFhr+XZ9Zsb0aOrsciAGJ
         QsjuOcTD0cW+YnK1e9l/68FPFdXRyhZebrI94epP3Sjwyf4OIFocqa1QObi+kdmI5Maf
         J/8b5GACvqYYspZheqn+l7uPC7nZ2UkNh23iLIL9ekH8xytJ1n1gJzwKZG0AuwPNP3Cq
         faya6F2ykdySim8hxzWdBSy3Fydb4ZEse4xJ2wpX8C6pMl6wp2avFCfpJSQXdRYdqsJR
         QHlFRFp6rFeKGJ873mA8ToR1Yv682fS3F8GMAylR6BdmWEd4pR+SB/Si3F5m4Hh3X27H
         Bw6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462954; x=1798067754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
        b=mFpVzW+oNPGJmEgu2lghMogH9QlJeAge5Vl6KN92z8w14WEfeKLYfXTw/t+dj1HqAk
         PnNMP36JxI3OG13PEKnJp1eZ9iDpwcXICQL6DhKDd+rgWlwFFW22DqV2IZ38zWJbwUiQ
         7zrepEBX4d9GMkGsyjX7cdsTpTJNOK3mPLlsFjNWW6eQFdOl0mY17na8WR5DX/mBBolS
         2nyNy6jiz+PMmZgoe3McjqCAdiQfciYootRxbLneRirLRBdN6ISSmlZ+hPE52fBSlsl5
         Z8Onaz6YTwb0Aq/8PYNOAZd9f0vBQj9fJk1NENI6coUkwPbK56szGjeKEEPPLcKu03pd
         56qQ==
X-Forwarded-Encrypted: i=1; AL+hErGfOvkV4DQZ3bWkOuzG2SHPkrAiiI7olcHshPRWHgxh2rZW8TrZ9XLvVz9/n2QsRBaw5eaQMds4rQjwWVd2@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ9jWmuneVvACmGCwK+qUZAJ3c5ZB46MZQ9vQAzF0CVXyjNSww
	pSH3zOP1ty9NLf+92dM8b5ZumcGreQhDg3ROaD42qsTK57+1hqcpmXYr8yXIC/pxxDRSi+8Wtlm
	NlQWpzlXBrZ5uY30DGWHjKCEYmaR7JH3nwUWV4TMwKiB6W9jnMizXHLoqFspWJ8Uzn+Yu
X-Gm-Gg: AZFdTZeTvYK/EUg8f2VvqeiThdq8h8UQVCJC5fuAeyuK/+xzK2V7kVwMFfVwucrIEUI
	vc6OCP7OW3fSR9IYIryQgveRzKDcg773RIVmR2dCaXJ6wBUtahJQb6yFy116KUuG+rR5OBvW7z7
	H7LgdvXLQcazvkCQGC2+4UP9nDIyPT7IL0pmU09hvGBJu2H4VlGuiliC3R9aQrNfPQkvRKyZ27j
	5BuKADYqmD7v6W5QObGaV9uz+NBKKWBnjpoZB1HUkLlkBh6DqoNGTs0FRU+5vyslomXU7yRmigM
	LRl44hKyuFkOTAN093CkZwpW/eZYZEEDraGw8diGfvyUl1SRQ9awR+tOM+5u4Ha3yq5jaz4KvOz
	ZrLFJJCHmamJftY1F2r7v1t7qNJ5GuJ50sbGzGKAbvu2zkDPFLWpd5vm9PT7l1HjP0avJ180Py1
	XnfFXGtZlFKrzGLKX8H0eV+81VK5/KAF76rgJMnadUGyj0eKyZED+bZSAMBTZPLyBb20Sc0gKF
X-Received: by 2002:a05:620a:4112:b0:93f:309a:ba5 with SMTP id af79cd13be357-94edc275290mr77871385a.47.1797462953979;
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
X-Received: by 2002:a05:620a:4112:b0:93f:309a:ba5 with SMTP id af79cd13be357-94edc275290mr77862385a.47.1797462953363;
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:54 +0200
Subject: [PATCH 23/27] media: iris: release internal buffers before ending
 a Gen1 session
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
Message-Id: <20261217-iris-gen1-fixes-v1-23-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3618;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t2sXJA44XaAE2zcx29fVU6M6JczLH7pqGMEiC10tQbY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydPEvt283F4T5hE6oma5xl0VwV3+QTPahC5nm819pz
 s5XM2HqZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE7imz/49SNX/atjNdUPHB
 ZOHbpfEHehXOn9wvsy15WX9l4L2jdtvyHy7e+Fhg80Gm9wvWKipzWFl9r0qbWy48v1X5WuulWVm
 XpvfLNTJOYGOMnpGc029t454avHvJ/wdKE2WP6WV2WGl4hAiZqC0K7ar3nTj/5e6KsNKsZiGWNw
 1/ehILve8bstw42zZ7cqPlo48TVmhIrJqwLiskbXvVl9kLsvs+SjBZSC3hTZvdLRKUHRW1rzOl+
 2DNrEt535klG1Iy5/UrdKdrTrxVsF6mpzdC43rFZ451AtY6FQF9pyNfGM9SD3eV/Sxft+bH2VVZ
 /2e8Tcpc2K+xpSrFOu/g2Tf76zWvnU/MYjiWc+Hfo5s3AQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: PRYzLxxeshlOPEP6jzK6_kougLqSLLeF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX81jyc6LQh+IW
 H0K6dWVFZWNxWHjjXxsAqrC3bURpwsFuuUXNMNSdaq7qrNgdjXkA8VfvvmKAwLdNUmuLzx/2rz/
 4rsw5muksG/65zcr7tRCj2RoFCOH/Y8Xkwi74wRJ5bHIm1kyCq4cGxswdPfD02N1i75NXff31Qa
 9orGRkHEdmraz/CkJ3Dqf8GeUiWg3yO4RLyzPR4RfARAJk0i3mtPfKepqziuMAPOUpCJ8xHY8wY
 4IJ4makqiAz42IbvZf9/L7B7HLQ3tisAAZU68/IkI6z0XCx5zGaQO74ZTMa4iHPytyeRA3OkznC
 4PuoGGuGzvwKLkhv9j5qExAZogw5e77B8/EckddWqAR7+lOE+rLYeT5m/t0Dpwt5pwjfNkLWJAr
 cblbcoVSQge7lc2meQHhYmVgGbOhPPipLRAS5sGomO1pgo5c0plHqdZHlfTcA9YJgmYyxqQK/E2
 tDb2Pjog+d70fYs28mA==
X-Proofpoint-GUID: PRYzLxxeshlOPEP6jzK6_kougLqSLLeF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2gwkWcWhAWaO
 A/r60DIce4EB5IMJL4NfrDLrJJG3Kjd427OPBb68gIz2Uc1As5nwkXsyBBg2z5rRL7nRO30DYMN
 z8dKr5bYA9rzKjbSmWfABClnwfahrYY=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231bab cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Rz0lQbsa2VGvP0_A61gA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When a Gen1 session is closed, the driver sends SYS_SESSION_END and then
frees the scratch and persist buffers it registered with SET_BUFFERS,
without ever releasing them to the firmware. The firmware is left with
references to memory the driver has already unmapped and reuses for the
next sessions.

Release every internal buffer the firmware still holds before ending
the session, as the venus driver does on the same firmware.

Fixes: 73702f45db81 ("media: iris: allocate, initialize and queue internal buffers")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 23 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  2 ++
 3 files changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 949b7fb7fc69..73d9212ad020 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -746,6 +746,29 @@ static int iris_release_internal_buffers(struct iris_inst *inst,
 	return 0;
 }
 
+int iris_release_queued_internal_buffers(struct iris_inst *inst)
+{
+	const u32 planes[] = { V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
+			       V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE };
+	const u32 *internal_buf_type;
+	u32 i, j, internal_buffer_count;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(planes); i++) {
+		iris_get_int_buf_tbl(inst, planes[i], &internal_buf_type,
+				     &internal_buffer_count);
+
+		for (j = 0; j < internal_buffer_count; j++) {
+			ret = iris_release_internal_buffers(inst, internal_buf_type[j]);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return iris_release_internal_buffers(inst, inst->domain == DECODER ?
+					     BUF_PERSIST : BUF_ARP);
+}
+
 static int iris_release_input_internal_buffers(struct iris_inst *inst)
 {
 	const u32 *internal_buf_type;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index a2e90cd05dfe..996cd38fc800 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -114,6 +114,7 @@ int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
+int iris_release_queued_internal_buffers(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index f26a68973eff..a84c16fcdb6b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -143,6 +143,8 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 {
 	struct hfi_session_pkt packet;
 
+	iris_release_queued_internal_buffers(inst);
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

