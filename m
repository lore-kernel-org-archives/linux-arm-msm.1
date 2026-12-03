Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293360;
	b=0KLvFzyLkGvahkbb6RmCnsythmUdlZQpMh/z26Bkn+Bv68JDer+HcU5emFiY1jTM8H9P
	 /UJlPeJ4qxPQ9o57ZSXgoZmZdRE3/fdvwLxo3SwSQKEW5i3Xja6vPs+YDM2+/0joAbi2W
	 61gC/4N6TH9iHWaYJfXP6wIhskjTDB65dzvYUvwV4hc3L6GNPjCMDcoCMtRUD9/wGqf4O
	 jFL1Ca1MoOqrLLfKKiUzxR0igd8XUVRug3c7jVlqBctwpQ/ib5GAEy+7p+2lTOC0YwL0t
	 02EZAjwTvmgC6koZsSya4H0u1YeDJA9nFsYbzGUNk5Gr4PU05pjuSSHRVnBk6/08Qow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
	b=ToT3WipYnPbcMUL9QF5OmYn/r8NminIZ0/m8iwTJOU8kVd8LFFidiXei9r9VdfwLsKX7
	 V3HSj5JWGcUzGcWhuJPvmJTZYaZSgZU5rAsb97xXy24sYFroE90fBACvupiMpx1UvU6Kv
	 ZvTqcNBo/F7sQ6UHa4BFsYlrO/rJgv2ZQ3rtVaVzbNpkx2R19So4dd3dQ6QMZ7sR2DXkH
	 h7v3asClr2VDuAUDEPovI7LjNStOAd/IcEql2uVT+IIY9+sCer3LqqK3XwEys6l+aTHvE
	 7zb7cX1d9zo3bD4hk3PnC45UEOlS/L+W1X2dTlkffHULIQ/ir65GQhsUr+R9qgMjlnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORoJGvEn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn4Mxvy1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7A6606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7A6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORoJGvEn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn4Mxvy1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGAv51683689
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:22:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=; b=ORoJGvEnzu4qqO8c
	kLzVYQO2quW8MqY28py7o54UurTlUhN3n3VnU5IceCUhRC/X6jFM41S5MYUlfI1I
	oqdPiEb4ur6oHubn5corsRFzGqFHfxxUh8VD5h+Xo/lL5fJf9JzkSXTGwrbT5afc
	9tClJDSpUTXkiToeF3/ZPoom2Jh4chf5+LbcKgFKKsMT08CVl3uV7i+hfI9uBStP
	T9Cp/B8Ba0k2Y0c4aYJT2zn2PY10QMa29+xgEuXHfkuCRlLG2iaBSQ8o6bWFh3cn
	KeGjhGNSEZGDe7eW6Yxn72dZMkFEZC6m/UGaTY31GtHvW7kcLOTolfdkpJr5adok
	0I8w0A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dur211-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:22:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0651873abso115001475ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293358; x=1796898158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
        b=dn4Mxvy1eKlaTGAAt0s+Liw27AmFKc6RLQQEcgHmZbwaW87egf0Ll6Uu3iMw+sXrNb
         bd3qdBxGZ3Ea/40Dzw7kXsHh61iT38BaAsas2b260ilsXmKz5HzdbGPU3NMMs+32oTl+
         nUhrOO1N0bBbMnxn5eNJB0Orw5L1onW5UGgfmh+pMxltwcB7hczb0CXlpwkPQURGUq31
         cIoPS+eKXyHRp1hCIOml7l5aqX8R9EwQ0BK9La9dWuV34IUtwCIzG2Tt7okSKOqsTQlX
         q+HW/whMXSxoaH95bVD2mjeCrLUWzmwG/QvfkgriMHvqK/vqdtW7eRPfjsAK0g3fIeS7
         JCrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293358; x=1796898158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
        b=NsUXNY8Wm22WRZUUz/I1hlhxWufq3ZEFPes8QEa2BgF1mIMp6XItVOCiG8F7EHFKWM
         iFufdIl+Eh6my9Bkr4bJ3f3m99gkezL1Mral4GeYa+XyUCNjQrYEl2N71HPpjvIV2iz/
         ISt0m9+KaTPXcL5Z/owdptl7mH8KXK1ZTnpqWzl+ZTeU+J8YGIr5puMCDjZtgMm3umf+
         gMZjtb/LT1EqX1LRm+FthffQxX6SqMitzWgF4+MLVYknwqMGQM2pV1GXWaAZlDUI2Bkb
         lgTgo+JMsbkwNU3RYAdpwHnfVv766uG+nxLBoSjP7BAOp2lQzadyWq+NkANAAxv6EL0f
         kQsg==
X-Forwarded-Encrypted: i=1; AL+hErGj6ps7XwL3h4H3QvYSWtPVNnau8Yt65Le853wJSMZMrb3tWutqkt0AJ3o0x3LlrBVhPBD7gGNpvC6zZLLp@vger.kernel.org
X-Gm-Message-State: APuU4Z8lgVeqyLOmdBRAeEVIt+mzHvSBaN3vlPtm/3mS5bVnA4Ct4D5y
	G8//0LUamUeaRGgnStlAs2FzU60xS+PJ3gnjgI1oJVRCLZ4DwSMosViCKoC8jW2WOMJvquLbRPq
	YUC55T6CRDNqfl91XtEr1e81m4IGwkCGuQ0bupGdAZqKcBLavMHP9pMzosCMfRR4ZbnJG
X-Gm-Gg: AZFdTZcTASEMrVgnU6Mo6RrUDwYbKUZcetP2AClbZkGppRWbh4lLLUJhlsYueR0KAnV
	iup+wVd2uL5BhhcVtBd5Dti7MDnyujBWwqgymJCNhbSnyAMWVgwursKP8Mox5hfuMSlxZL7vjGN
	4s4/k0aKnLXcnNAn90dRC1k/LiLl70QeOwOMbDt3LhYHmGRHnDk0kw8LZ+ewbEFk+0UKOfqfAEv
	FHr53HkoisRjF8eDRQNOgUNmO7sAHLHolrA3MBEqIIdJX9BMzrJb858xFqaQnKwsxb5zE7OLk36
	MFIR1wiOjvHlRxrJJHaiTf1ylcXmSNuJ+V54sG7vm7fd+8XU3rcifmj3spvKiZhuAtk3vJOanxH
	2DiY7PZSSrQESetfB09wZh/gkO1qd+7QfHhdl6S3DtVnB2WG0YMep1/7OEFcSLrYSdONG+yoeeX
	MWi1/C
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr385296185ad.50.1796293357577;
        Thu, 03 Dec 2026 02:22:37 -0800 (PST)
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr385296025ad.50.1796293357111;
        Thu, 03 Dec 2026 02:22:37 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:36 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:06 +0530
Subject: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=3226;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=01HD7BIQ/5SD/E+CTQ/GKZnLnI78GQb3oIw5c4mX7O4=;
 b=6Yb4aDOXzMEV4LXL/O+GiXCs62NmGL3wtV4k/ch402/WwfL3YA3Ly+iLXkAihQGPxiwDl969v
 fSqXJeSOnNkC5NEJXfVS25VJ1SGnS+NetGHZ0BRmCou87r9gTdqHxfB
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-GUID: k9-BqNiVRwyh7DSGhvbCGfJRIlq_VViW
X-Proofpoint-ORIG-GUID: k9-BqNiVRwyh7DSGhvbCGfJRIlq_VViW
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b1142ee cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VtKO4MR3aCKEzW1EYd0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX6KisN1A7w60+
 7qcszOBkxgFqgFdhnrPS4D3Hg/6BMZoV74YPMLuHYHNX9FlLdpUd+rNzEXhx5PFB7tWIPpoSt4F
 XUxXPy76rx+matb7TKfAPS6XbGU0SjxQvYhZAxrztyTlq3DEbd/wMBLXRIRWZ9zTFC8HrtD3NPh
 ogIvNw6h/bWnXmW+6xpaNL1wNeyKusODi0r+G2TMGNZisrA71Wgx+5MaUpM4wFdGl/LX8LJPN6p
 OyI2DkFcwvPHxcgX9+5gGv/Yr1h/BM3WO0iWIThO3+qZxEHKjfaD3FXaTf6dNpAaeIyTba9yOVe
 Rtm54sBkdqZzNv2Z3aVmNm3FhL5kcKfJN06M7/HE1q8VRv2ccVBfqF5FLt6IFTx/qLfmqFPGE6E
 1/0XViSJ9Km/PkGjFN2Ct6mQFzKxlvKRXMundnS4XgvBoHuTEdS2uICiqFX5F2zxhMrW+HZBih5
 lIGQzxWn9esrW2VvZ0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXwHB+iR6olAmM
 iFZGbu+ylrXLI+uOP1rXq/qqF5XHpFjOdsyqd+Zl/fyf3kQatrimJ1YSeZaqlgs/awzR9X+9h4+
 4LcjklJ6/dK+Taoo7gtIaAwT1+634LM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

The decoder instance init uses the format structures right after
allocating them, without checking for NULL, so a failed allocation
crashes when a decoder node is opened. The open error paths also leak
memory. If the instance init fails after the formats were allocated,
they are not freed. If adding the session fails, the control handler is
not freed.

Return -ENOMEM when an allocation fails and free the control handler
and the formats on the error paths, in reverse order of setup. As open
now frees the formats, drop the free from the encoder instance init so
they are freed only once.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb0..2c7d173ebd0b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
+		return -ENOMEM;
 
 	inst->fw_min_count = 0;
 
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122c..0be34d63ea022 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
-	if (!inst->fmt_src || !inst->fmt_dst) {
-		kfree(inst->fmt_src);
-		kfree(inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
 		return -ENOMEM;
-	}
 
 	f = inst->fmt_dst;
 	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 05aab6e3005d5..b99375d7138cf 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -221,20 +221,21 @@ int iris_open(struct file *filp)
 	else if (inst->domain == ENCODER)
 		ret = iris_venc_inst_init(inst);
 	if (ret)
-		goto fail_m2m_ctx_release;
+		goto fail_free_fmt;
 
 	ret = iris_add_session(inst);
 	if (ret)
-		goto fail_inst_deinit;
+		goto fail_free_ctrls;
 
 	inst->fh.m2m_ctx = inst->m2m_ctx;
 
 	return 0;
 
-fail_inst_deinit:
+fail_free_ctrls:
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
+fail_free_fmt:
 	kfree(inst->fmt_src);
 	kfree(inst->fmt_dst);
-fail_m2m_ctx_release:
 	v4l2_m2m_ctx_release(inst->m2m_ctx);
 fail_m2m_release:
 	v4l2_m2m_release(inst->m2m_dev);

-- 
2.34.1

