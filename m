Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126888;
	b=LS+MNqxh4Sv3N1iYk+9zYRFkAUoVj2+z+O2dtVBvr/7Bq4GJ3bDzOKGXaczwTeqvDNQN
	 DaX3rgZe1r98jdYLwi3WUQ2eJWQp10smHSF7WBVTWKATtEKLdPKJ7ytY4WBqRCNqtGNwm
	 2Vx/QQf9/4hm8gYhwgMW9tp0ZELe+pT34yOGJU2pnNm/9FmUYHYkyVXxFBZflzhyy0Fy/
	 9fxk+Oc0vwK8E6QzON3EBcXilFddn6PGJIZRQinPiVWPUD8LLQRiTysu9eAFnHHVKMrin
	 7ZQH06Qf1ut3yUiupdIFYzEWppftRNqRWtlGHtuzTzipN8vy8tqSbx1EEzF31SXxOGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=;
	b=OSiMfnFgtd9e9SlAIsMpfszxHyj5nT9z2rdG/UsdDlGlTLoui/Kh4oGIsmIWePw+sv3X
	 0pwl4RpzD7IpO7j2usZxtgcihHZjANIujZSrdWRKx+la1xaYMM23MC3d2bPlDhcNqpaa3
	 DZ4bxCPR74+5+4Vnm4gniIw8kgCgzGs2m+v3SV9pBsEGQ4Vt0fN0uk5DdNuh9mNv5jZCv
	 NTC8x5aSb8xb+cB54EUQ6gQve/6gaX81kAecMost2xLqib72/VABiZP3N/3QfnDWQikRl
	 XH8sX3UtQX5B6mXc43m4JFvehSEB2ESXdRVKcNXzlQjVUC4E9X7x60xA9FZnZ8ImB2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlRfYYQN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9zUuTTM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F51A606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F51A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlRfYYQN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9zUuTTM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIagGH1647535
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=; b=MlRfYYQN7g3eL71z
	dZzjaNvCFf+J6hLzw4AUxE2wjqZN+rwDyuWsDaeWUY8tV72AXt20VCcDNRIAnVu7
	Mu1pUhagXb1tRUe769ua8QgMTkNYNfAHmSdHSlBsFzaBo/fnUENy6Gh1qsDIZAKH
	jakEwaRRDEyswbiG8/TnQsK0ddfBuV8ok5wYuTw5YY6QnLurfECMJIyTopChBIUs
	PQ32sK4+uM/Gsa/naSi3BMbj/uolHWqP+p/U53Rdowhk53CH5WgHVV+2QNPYgNF4
	VsJrIIyslsDHFCbAy88xxSLEUJ6qspAJ6APYsiwDicnZ8ePoPjMwMHFquZORw99y
	DTpPGA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61t00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:46 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so39195411cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126886; x=1797731686; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=;
        b=i9zUuTTMRxhOL9ckymH/Omkj/C25OBQGvD1IFFhY2ikifl/E1bhIo75RaGbTNgEQxm
         eiVry7z9GFz1kshOYnXcOiS4N9M1pLvWQEfm/aeNxSZlEslVnQKBKrDMOy9D2sFRyFNX
         tEcbfVGws/kls8Nr8hVKbDouKRqRF5OOCar7RuiBo8CMWY6sNuACoDE0ZVFE9k3FE3Gs
         gtp+IHyDaAPuuzhl9qIylfvn55+RG71KPDcfkDnVpYgmIG5i3quyuh59n0FAB587sKzl
         05m0YG+SMZhkMy40NJYrPFwRSf1QYiC3UYPARDvL6F2jXXsd9DnNPTxqEs7MGGNd4Ath
         SR+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126886; x=1797731686;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=;
        b=y+I1v6p3qKJW8ZkZs5ZzpNgSHnWRdTHdwXkvyZ6/EbwnA4SYcWm3Go8aYmXAm6SWTc
         kcopEAqe/QP9JIFRhNhXvKbiHClbJd2CsMc4O6S4MTorWZ1wfD94eUTSGfsvS3WRt6Sq
         KV7yobcTLAHMhXuixWE8mVkCL8gZpiPF2Ru5rNYTlIR/v/IiSNZ0sLRNWFmvhUjEvdJo
         6wIG87eY9WDoyaDt0n8GZ6uj9Puy2mPS1DNmn5tbZoGqaqmIfSTOE34LOEZYZuCyZjWj
         qiUEN+aSEHFzvVhl4te31cwzrYfFOZ69nc+49v3r0nlBwLE9Hhv54+DZSeqYQbFAN/5i
         jZkg==
X-Forwarded-Encrypted: i=1; AL+hErFRLOaOw7vKz3WFVxgk9LSmfFDH76bD6jZw2p6Gi/E/HnmPujER6RppK2FaOKNrSN5mA4AkWU4pK7rTUCQk@vger.kernel.org
X-Gm-Message-State: APuU4Z8MLF0ISCI0fRyCOXmb5xez4rUyjOMbFfQBld21RZ0ck2oqRfbF
	+/hdp5cuwwSEFs6/cd21m7BV28vNMa5RRlxxeZBAQIVtmKs+PmopIG68JXpz0Uh44BpzD+KE0W7
	hYqIb1ocwcnZ2lYzqllaX6xLQerul2o2a0KfriR3P5uX7/XFeU3Db//nuJypHHirK/o7Z
X-Gm-Gg: AZFdTZdMY6M9yUwJZk+FPfLPT0m1NLemXUR/0YImS0kBf5qH0qbnLcYNVYDqteiHCRG
	91Ez8iRgvhMvr4iQ+RNRh5NqHYse9Ofm2Hf+jFz8TRh8gNfl0Pe4/XXKSVriFWOmrzKq0NdAcnP
	3c1D0xVodH7bwOeTqnJer+qxnFTcBHL+Q9Ei+baepYV9sBHKvTl1K18q0HjSJoM8RIUwQ3W5MGE
	FTpZ6Rk4NVL1p+0kPyha5rywwOJXQWJmRkMnfVm9yoCxM0huFrBtEXuwgTj60KM0a+ZepbRzcZR
	F4ePq7QzTxB32t6n0ltX+Zk0Sm70eR/lT+B3025JcOvSCroi4KUnSZnZvrrcDKFebslbpaN097T
	8VwJiPOhr+8vazpkdA+iEYq1nQQvme1CW3FGQAbg4OfgkSYvL2BufOtYWVQyZyQITLY+rRfwtce
	FItEO8XTrZykg4juUSQHGn/Gbb3k/QK8fP+gRD3VnNPpMe121cNVr8uno4S+y+hw==
X-Received: by 2002:ac8:5d86:0:b0:535:a5fb:645b with SMTP id d75a77b69052e-55eab5e4ffcmr44990951cf.70.1797126885486;
        Sat, 12 Dec 2026 17:54:45 -0800 (PST)
X-Received: by 2002:ac8:5d86:0:b0:535:a5fb:645b with SMTP id d75a77b69052e-55eab5e4ffcmr44990731cf.70.1797126885005;
        Sat, 12 Dec 2026 17:54:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:03 +0200
Subject: [PATCH v3 10/15] media: iris: support interlaced MPEG2 content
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
Message-Id: <20261213-iris-vp8-v3-10-5ad9bb1e08a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8047;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=akXeIGe0pKsj1Bj3ThnC0ySHOd9c4lzH1yoXe0jNIqg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq5aYRlX9HDvcas2V5OrJwI/hn1gbscNOGfd
 XDtcRMwTeKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36uQAKCRCLPIo+Aiko
 1cgPB/42oHr/ayxG4LfD4A1SLVrIeoRcfqoNvqYhXUF4wm3lCyfZAK9VUK5Vd78hCLpnfJSrxnj
 61SvA8jor5Vv24Zm1UdmMJaGl3OXCcxG3MyjovkbVj7HGOt/5V4XpFOfhjixw86xCkpL1E3Bh9+
 tk/xcpmJ4QcmF2Xh6/0P0n+C2eRH/YkDsnZu0LfmKKd4UJZmVEa4oSE9cany0++1kt8u7A6DE7X
 26ajztFW5i4Yx9b5Fr5oqaCWwTEV72cB3W5VW9GHkMJtQq2vVa7a3Zi5n1UjuW4AyscHq5bR5SO
 7KBh6pDdP3MwsI/9UGKvUSFHMJcvGfY9R8AUzbVQCLa5OQWf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX0g1VekG5+EvQ
 60cGCC6DTEIq47q3GRBdsaD9jhaslcf+NmdAjK4HThpDRvoQWh3HP1UYPY2cEfCw6dRELkIZZle
 GldSbG1obKISkBjLiFrXm3OdX90QtydgsWuaEWnonSM9BF3EHJS1w4Er4j6/MBYQd1V+FdbQVGL
 w9CmYFGtMec190C31gE0BUQHPhQI5Gd8j9WerUU+XEZTvST/4zVOYv7q/685L+v3RpeCojcc4MH
 nrQ7VgBMmoDYOeRvXEwv1t0eEfq0V6JbiNH+0qFQqh6cqY9Bh94p7DxxHNVCRZ+XUscVEXT/uR0
 VFmbupKyohl+9cYRr1/RLkJRJHKTchmki0t8oey+0RIhOnu25Xko5DHOyljAt45efU4/8PNLMwE
 DrKXkXa+gkzYRxujBrqNm2N4ay+Mb68VBoeMGjtsrINP1GwJAxN9jYInJ2Hg2gMB9ERg5J54xRx
 ff4mA9JDrYOV/bnvoOg==
X-Proofpoint-GUID: _R4DWB57Bw65hiyt5KFphG82OHyVGAhr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXyO0fSBBi+Xmo
 odBG4KvlfRcGVZ7FxEMSU+I2DqP1UX1D4g0F9L6pMbO2e2NdaW9GQwEp9I3jj23ZTMorQ8iMoP0
 Es9LgncPBYUD7AyIh/AOQ0wIGa3vLAQ=
X-Proofpoint-ORIG-GUID: _R4DWB57Bw65hiyt5KFphG82OHyVGAhr
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dfae6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=LjLmzFBkC8T4rvncs8EA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

The Gen1 firmware reports whether a decoded stream is interlaced through
the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
driver treats any interlaced content as unsupported and moves the
instance to the error state, so interlaced MPEG2, which is common, cannot
be decoded at all.

Accept interlaced MPEG2. Track the interlaced state on the instance,
report V4L2_FIELD_INTERLACED in the capture format and buffers, use a
single pipeline stage and skip the bin buffer, as the downstream driver
does. The capture field is the driver's to report, not userspace's to
choose, so it always follows the stream. On the bitstream queue accept
only the progressive and interleaved values that userspace such as
GStreamer sets from the stream, and fall back to V4L2_FIELD_NONE for
anything else.

Keep rejecting interlaced H.264: streams mixing frame and field coding
(MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
SC7280, even with all internal buffers sized as downstream does.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c            | 2 ++
 drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
 drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
 drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
 drivers/media/platform/qcom/iris/iris_vdec.c              | 7 ++++++-
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
 7 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index b5588fd8997e..5c0f76cbe828 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -922,6 +922,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	if (V4L2_TYPE_IS_CAPTURE(type)) {
 		vb2_set_plane_payload(vb2, 0, buf->data_size);
 		vbuf->sequence = inst->sequence_cap++;
+		if (inst->domain == DECODER)
+			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
 		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
 	} else {
 		vbuf->sequence = inst->sequence_out++;
diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index b8d053687906..1608d7e2fb9d 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
 	u32 work_mode = STAGE_2;
 
 	if (inst->domain == DECODER) {
-		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
-		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
+		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
+		if (inst->is_interlaced ||
+		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
 		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
 		    iris_res_is_less_than(width, height, 1280, 720))
 			work_mode = STAGE_1;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 3195cf0ffda7..8de6d86e7c66 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		num_properties_changed--;
 	} while (num_properties_changed > 0);
 
+	/* pic_struct carries progressive_only: 0 means the content is interlaced */
+	inst->is_interlaced = !event.pic_struct;
+
 	pixmp_ip->width = event.width;
 	pixmp_ip->height = event.height;
 
 	pixmp_op->width = ALIGN(event.width, 128);
 	pixmp_op->height = ALIGN(event.height, 32);
+	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
 	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
 	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
 
@@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
-	if (event.bit_depth || !event.pic_struct) {
+	if (event.bit_depth ||
+	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..fe702ebc4409 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
  * @metadata_idx: index for metadata buffer
  * @codec: codec type
  * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
+ * @is_interlaced: a flag to indicate that decoded content is interlaced
  * @last_buf_ns: start time of received input buffer for current one second FPS window
  * @frame_counter: input buffer counter for current one second FPS window
  * @frame_rate: frame rate of current instance
@@ -104,6 +105,7 @@ struct iris_inst {
 	u32				metadata_idx;
 	u32				codec;
 	bool				last_buffer_dequeued;
+	bool				is_interlaced;
 	u64				last_buf_ns;
 	u32				frame_counter;
 	u32				frame_rate;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 2d5052782975..6638a899ea31 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
 	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
 		if (vbuf->field == V4L2_FIELD_ANY)
 			vbuf->field = V4L2_FIELD_NONE;
-		if (vbuf->field != V4L2_FIELD_NONE)
-			return -EINVAL;
 	}
 
 	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 737ccad68314..2adf84aa6d8c 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -204,7 +204,11 @@ int iris_vdec_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
 		return -EINVAL;
 	}
 
-	if (pixmp->field == V4L2_FIELD_ANY)
+	if (V4L2_TYPE_IS_CAPTURE(f->type))
+		pixmp->field = inst->fmt_dst->fmt.pix_mp.field;
+	else if (pixmp->field != V4L2_FIELD_INTERLACED &&
+		 pixmp->field != V4L2_FIELD_INTERLACED_TB &&
+		 pixmp->field != V4L2_FIELD_INTERLACED_BT)
 		pixmp->field = V4L2_FIELD_NONE;
 
 	pixmp->num_planes = 1;
@@ -241,6 +245,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
 		fmt = inst->fmt_src;
 		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
 		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
+		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
 		inst->codec = fmt->fmt.pix_mp.pixelformat;
 		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
 		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index e4add2bd05e2..e74746d73ea7 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -1001,6 +1001,13 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
+	/*
+	 * The bin (scratch) buffer is not used when decoding interlaced
+	 * content.
+	 */
+	if (inst->is_interlaced)
+		return 0;
+
 	if (inst->codec == V4L2_PIX_FMT_H264)
 		return hfi_buffer_bin_h264d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_HEVC)

-- 
2.47.3

