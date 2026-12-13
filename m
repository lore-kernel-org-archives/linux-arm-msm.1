Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126876;
	b=2CTFsehVbD7q0se4J9wdkKFiiQfBetYqhaX8QgBKzalTRHenmQJWeoq3P/9WrlosvJ29
	 XAs96tnMuwlQNXAip/wAWWnie6tQJJ4c1c0Yai7xNE8FYNkZAaKpXYfU/7qESljIeiVM6
	 Hg+GW6+CiwTt2GHgdAZnubohJN+6i9OZpN9rb2/XnypBnULlpMjUYERm9jISAjQxkYtKH
	 T4N34z9Ys6o1AbuG8pC0JWQqJyNqJS8VXCFlSckRoVpGp8a5xdXjDCvX9/eSzHH1OhnA7
	 hB1G8fBr6Ca3sCIs5Ji76UqRTg5VkTs5WTvcOHnkZJexsaZix2F6sBvWGWNKKUNSw5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
	b=eR9H1gLqvQxi8fKJyD0qKUoSpT4mzTQ/z0gPN0qg7Y8HEBJrl3E0LpNT1oSCIAwVzRGd
	 nYMFenOD9DlVlLg2UnQJUEJcOKi47P1U9XEFJzJPGACeWk3yg9hAQTyrCU4gMihffueU4
	 dKVedxXhK2ccH6lYFdFaQ7qS9tQeoEWs+jM7LhvzgepFM/CKMcNByI8slZF1L9ymdNLyR
	 Ja0092lWYLYTuRK6vOIqoV3i4I6djwhXggarsCFmFhNDcEX3j4nlVO959/4+vrcOpKrtO
	 2fVoV1ROSBTEdrU5gbmcK0Prdm7MQenZk1eSTgMnsCyBP7tvbcGU7+hCb2mfsdFBu9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyeWDxDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="inzYPyA/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285BC606A68F
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285BC606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyeWDxDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=inzYPyA/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaFOW3859536
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=; b=JyeWDxDWlN37gQTi
	xw45XtHLPyulFSIi826ERXRy1BegpYs/FKQjUgTCtvAeoFKiVYSm2muuUS2xQuCK
	K2FA64I4CGvAph3K9IHcUHGPIMVaKuuxJNYcfm28gyWBFXmVtqMtasJ+2VKFmh/8
	1Omu3J+2DOxCiSS3Jnge6ZHIvqUqDawDGYCUEp45QCC4rqH3lpOG/RPuD5O3pCLH
	msvD1t0nKnEG4ihtSWrv55ZW/0fqymqDybNjTlY4670auarPWUok/DNQcQfIQ1tF
	hpnPjIRi3oWlMhzEcpms4IINR4xLP02/AsxbF/XuX4lguTys4ALBMPShcwxgKcVr
	C5ho+g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9sw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so64863811cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126873; x=1797731673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
        b=inzYPyA/1oMgUM89au5yqpRngVRe0I6bPNdg7ecFvbwUta5gNoZWGC8GI2vVVhRREx
         ESJ3iEQUm2qR9Rd4mP3zmR2I3dgRKBj/Y8Ayr38VlbQPKDiB6MyhrfiNz1dQMjvDZW4i
         qczWbULZd6WxcHSrM0oL/yL8wchhaUesyHgYy4pme1Y3Mcj7yH0Dh9TSJnE3klHue39m
         xx1OCarlf0Cu5ZkH5AIxu8S/WVaFkNbPQ7JRxSl6ywtKrsseqBxxedsc/SFmz+CY78Wa
         9v/GkGVlPz7Sn89MnNez5dIyZfn1v7T28HK1U1BVri4oPyUh/ekmACxZA/6X7UgJk9EQ
         dGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126873; x=1797731673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
        b=YvEVcArqT7mUah0pXMZi2ZT6bX2MC2xWeLY891qf392BIAPEURqYNidCsX3NtqLn77
         3NDnFKekgq8VDHS1xcNYrbr/HjNgHP964dGINNyYnfHYCqyfdTzKE2ACWJk4X0T4VuAN
         74c3wF2Bj7DWVDWRwFEz2hf3rRilOe+GLyigDYohOZN7e8SPLyHJgXUJBT4raD92bd7K
         /+0izUh6AlAJtKnYLZuFvJhFqdKfzISCYPcwSDW8bit1ji8t48cuwpiexhP8O6S6yei8
         xJhmPcgf3hZl96xFkbmBSX8yQjQx7pj6tM0/Oo8jT60bT6GxGhLUn8VCKYqFfjf4Fe3k
         zhrw==
X-Forwarded-Encrypted: i=1; AL+hErHUelrJp3gZiz1AAP/55dyhT4OV8zPMwPgl+Z13bg/wK/DR4Lbm6bAMZjB38XILej50RNWiF1OO7rwL2/Wu@vger.kernel.org
X-Gm-Message-State: APuU4Z9Itx74RsmvVSChmg6D9UnWpdbDREKkCVO7EKgAAcSSWyl4iqmc
	D08k/2oolET+iKWE66BGBs+tH5mmu7j7z/4gNZX3RWg7e8e5i32Vka6hALCCUboRqbjiPLUBDPk
	CFmvY7DbqapLPbOIQaEZ0RHOuVz9oqJ9LOBfvUyIGIWtdAZuNv4CEWWye5AjZmFl2uh4T
X-Gm-Gg: AZFdTZeRHAGWlV9aCXDtm9NA/WjRA9VwiiFqtqkfFda51hrrE/pHDigTA9zkc1GLGDJ
	o60mG57PIyNs4gqcS9D8Qv9MqiILSqT9U9q8mBqXEYXy31UNbIC00Xz047Oq4VfVut5yirwBNCX
	cAEfspCREm6p8cTzHmuZiVC5meWc9N21RJqMawmSVnb3J4sLfQkKl2pSwt4CnG9rNfYJCteEXSM
	INyLeWVTAZcARmoHbEa0gqs4XUESGL8xKTBqfbBIwEp/4xRZX8puQ7ep1FOKTSB2rDGRxf+7qk6
	Btz/W38bHDDF7xykk/JZhV+D8Z+FCd+2ogu8cPzYdO1h+tWFMNg5c068AjedV9c/hTHy8ONHTkf
	IE337RVLhbdu4pVaXkRriGclj9w1XfjmYtyRIx7hDZ6ZQIKMeQ1mFS0jQkHXsn0GvAjsL0GYHMj
	oeX53+cNdL/jitdBdXwaGh8qRSJF0Aa3FAMO+sHkYS6WQ5UsnKt6XWMtyQ80VNsQ==
X-Received: by 2002:a05:622a:164d:b0:55b:fd16:a2b0 with SMTP id d75a77b69052e-55ea9db587amr52408291cf.70.1797126873604;
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:164d:b0:55b:fd16:a2b0 with SMTP id d75a77b69052e-55ea9db587amr52408071cf.70.1797126873161;
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:00 +0200
Subject: [PATCH v3 07/15] media: iris: support read-only controls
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
Message-Id: <20261213-iris-vp8-v3-7-5ad9bb1e08a8@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2327;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ke99eJjIGG9GCoYHQRkgxav+dIHvhAwNXHRO2eZs/CU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq38YPdLUNYIlrVqUlrD1O3iQ50ixsXRxLFN
 7mGML/OxXCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36twAKCRCLPIo+Aiko
 1eK+CACq122gVsyb9Wwi8HqCZiLY6C1pdfMon5k7Q1rbzOfeij1jk7jPCdWl2F6alPDUfpOZmQ3
 eOQgNLQcyiSNYcHF15DYqJZOJmon0podQJhRiSuYxABPS89nwVmLeV+0GDaFDopwTEtNteWB3fw
 054xlsBZj4VWAERR/XG53rCE86XnZ+NsLcpgXIWf/04lbBVmxsyDsaLB0Ka3ABlkwc+HKDbtFpg
 qK7/53oC7TTmdFYdfAOyLbMfxUGghC288qYGYH9cbPU9tBrjiuYhTtTZT6PybP1yEhAoqOTBe2H
 0Ha1rr5nYin/tFlbx4xEW1tZ97xeGUARpeH0GBsgq81Y/wwf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXweM9fNqfAIHY
 mvF7AMEbC0IhNjqV1JPf4PfS7m05N2oVUbZXO/JBoX9MGslgaVCneFp/PCaNhNsluUpklL2V/wJ
 0wcqykYlqisQNMOPM6D8mzZAHTxPrhGoOnt2yIWm4bKXwflF4ySNDLIF/kmMlkoMyHRsjtaisKi
 3q4KeX4RPXhG3dK2GXjepBLCqwstcMq309VcT87jmwheN4Cu8++Q2Ub2Nps3eiIJnLtJ2viwj1X
 D9g+cQ3r+f8oJt/VNdIkkU1mPp9lH8mLLjOv/CQR+XCESs/+05sFxrwTbgRi3P9+WZdj2Gi0ghW
 WXAMOYf/WrgJT20I7ogD4IDQsyj5C6xe4gs7Iy632MKxvTyof+4ODy+u2nt8kqRPNUN8oO6sw93
 yNEeSoHoIdqVhOOXs9+tweEvYcJntOcq/8/wA5ChBH3Yr/DTH8o+zcowBucmKNEXgo/6eQaAj17
 1ITr3XOrXYcZEmDGVlQ==
X-Proofpoint-ORIG-GUID: PA6GZjb6KbmW8ban7ipOPoMNl_a6ky0w
X-Proofpoint-GUID: PA6GZjb6KbmW8ban7ipOPoMNl_a6ky0w
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfada cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=zz1aA_tLVwifCAq67G8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX9ZYxKB2JmKfh
 GF9dYR6drLjew3qUb4nRk2JAWP7jUtWyAnKxGKogn5TmkraX20Gq0S7dVDLqnP0ty2+DEH01CUy
 B5BK8xvg2Fp/NNXCrqj26M6u8qJ4Nls=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Some decoder controls describe the bitstream rather than configure the
decoder, for example the profile and level of the stream being decoded.
Userspace cannot meaningfully set them, and the driver needs to update
them from the parameters reported by the firmware.

Add a CAP_FLAG_READ_ONLY capability flag that marks the V4L2 control
read-only. The V4L2 core already rejects writes from userspace to such
controls, so the only updates reaching the s_ctrl handler come from the
driver itself: store the value without the streaming-state checks that
apply to client-set controls, and without marking it as set by the client.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c           | 8 ++++++++
 drivers/media/platform/qcom/iris/iris_platform_common.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..f1903e028ea8 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -331,6 +331,11 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 	if (!iris_valid_cap_id(cap_id))
 		return -EINVAL;
 
+	if (ctrl->flags & V4L2_CTRL_FLAG_READ_ONLY) {
+		inst->fw_caps[cap_id].value = ctrl->val;
+		return 0;
+	}
+
 	q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	if (vb2_is_streaming(q) &&
 	    (!(inst->fw_caps[cap_id].flags & CAP_FLAG_DYNAMIC_ALLOWED)))
@@ -406,6 +411,9 @@ int iris_ctrls_init(struct iris_inst *inst)
 			goto error;
 		}
 
+		if (cap[idx].flags & CAP_FLAG_READ_ONLY)
+			ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
 		ctrl_idx++;
 	}
 
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 30cfa3d793b2..47bca539d50d 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -223,6 +223,7 @@ enum platform_inst_fw_cap_flags {
 	CAP_FLAG_CLIENT_SET		= BIT(4),
 	CAP_FLAG_BITMASK		= BIT(5),
 	CAP_FLAG_VOLATILE		= BIT(6),
+	CAP_FLAG_READ_ONLY		= BIT(7),
 };
 
 struct platform_inst_fw_cap {

-- 
2.47.3

