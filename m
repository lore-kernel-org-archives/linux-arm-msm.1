Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342157;
	b=Modq1ruhH0EMVw3k9gGZ5OjXAspZqFO6f/TPtugh9sbstjIds/EJXkQugJaxVNRBrTmh
	 PA5gZ/VEoHZHzRvDRNWcRLhwdy4H9eF/QsmYXB1sI0eSbk6uYfbfhKi5kN5Vs39B+O90Q
	 D1anQBa4o3NOatCfQGkhhLMJP2r0ZU0qa27IAmTKWf+C3Z3B4UemrILAWxY52pk9GWLQl
	 EYgdxn6uNxN0IBhCfLq/De3HCZCz31o+BgoGAEvSELIo8ozq+X/h2pvyFby5Vj5nRiJTB
	 L8WGFT7n3kwFoL7umTrZHso8eiqLEsAOfgPex9YOiOWTUN6ndrUkMPX+nkSJQ/rfcAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=;
	b=csIZS2Ck+ZzORfuGao01Qj8KvKOw1FN7LR6X+ByIwSKpl4ARb9awCoSvf9KOX9lkiXfL
	 IdlCnkdJL6n4/FqauFXWlExkeuZlvhgQaRaDAGW49EOHo1g7dX4UornatdR97lw1JJo6B
	 puYCm/+F/9T6oeVlgJwnZKMJGSAWXmR+jbOnB9t4NEcCH6QUtnzCuUJdNuGMXktCQORAS
	 hYAkWgjnhiE0mS8uoMd9OboPUTFKlh67NneLVviDEl7kwNlsxc9WVH7rdeP577EgOicAY
	 bJxsyOuWszQPp7zTYyMaeAfdsh67fU+CVwW9W2xZ9ZzmE/PJp1a8KxXmDV1wWyLkQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIHieNDd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST2UiK2t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C762F606A69B
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 23:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C762F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIHieNDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST2UiK2t
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6GDP1682706
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 23:55:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=; b=IIHieNDdFjhhFV3s
	VmATMqfqqJ2znhVyAnXYxetOsmltQaHb99U/1jsOvNxR072aYh654154czckeyej
	n48Do4GPINDtnNvA3s/vStVHCWqnCElFLT2uXYhdclNTiwpoaV72l+hg8+hXRnN+
	yXQQbzyOJKJUrh2hK9nckpz3SvwxF1u7dgcA0O5DqiRyI7oniTfJaAYgWRJb7Aak
	cDeOxaiu4oCUK4EhLbGPMCX6FOwdYpYilM6UY03w5JDqnSQMly+FVxuMv3dEUAIq
	9DQg8RZOlhOcKxgiNiwjOstNVutESnOYWjW/A0ardJxnn84z5zJly5hduEkjtc3+
	i9Nq9Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21rpms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:55:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso58465eec.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 15:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342155; x=1796946955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=;
        b=ST2UiK2t1F9GbEmtau3IKjIsNKLKe3InruaoS00AE1s2CcB/BaB+tSt6H9gxO9+nKJ
         aOF4K5Kh9KHU9QEIKMhuiopDwZEoD/mU03/K7/9ebrym2BAOCiF6fBbSSEYnjd3nHWuJ
         ZpiQSydBHjDeOPeaRdWfLTyXwYi8J0Of11gZXM5GTLRp0tAVisDTYQLwHK539nGJsZyu
         n6nYfkksc0SYfTGb2lrcddofRkQe0PGW/Ip40sOaDfav8xvZ8hnmddGZlAl2VgEc03iI
         yijeS52yaEWKkIFEv9wJ1sjHDMp++GHlMVUg43ZMP//3UT9DRkR+2iOfiCHD9ve6WAq1
         NcgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342155; x=1796946955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=;
        b=xvlJ0TbKvqwxQniAJu94GMknWCuf7B2Z0yFu2Qitl5JJS9TwZ/nt/rlXLDBiGeeaH7
         3vRvL+8eXT1m6VKcp+Qngq9EE6qKaNHPXe+ZZi1hTGAyvYustRpjBRfSH2b6bMZE+ZXU
         ElT/SV2/G4teIOLYu/VQ8Kq7jU8MIS71+RjjotRPtZ/FEg0ke0Jx51muBU6ksK8RbCMB
         B9q/PcSx3asiGg/ARkihKrmgsrKZRvoWSgHi0k3y6MDLChFivt6clkmfY8lZp8k4RkiP
         COg14OLgwEEv+vgfZrTXBOiwZzf7uOYovH98jxc8sOcnPYCZ2ruicHeBVxcaa9eppP/O
         3h3w==
X-Forwarded-Encrypted: i=1; AL+hErEPNNYXjH6+zwkcyQ7BLiVH1ixSnD43Ou070NiVjpy22C2qGPDItibb+phbZJr7rD7erE2FAziq1KYume6G@vger.kernel.org
X-Gm-Message-State: APuU4Z/nuDNkwgkh7nX4OstD6gBhL66P5tyJs+pc3GS5fTpIPBkk9aIe
	VWu0Uq6OMoFSH0U8wGmsw8fmECoLeH9e5h0Dmt10T4AqPkt6v70ccoBG/U+pG+HksD3Ise8vG9M
	WR/Y6feqfxlwxxPU9Evo97+s4Yx/Mb8kCwJpv5hjCA62yQ68ZXQVvPaLJQsESlJpGu3C/
X-Gm-Gg: AZFdTZeto4k7Y3dfCcvEvnJllUfpzqEkyRzqEGGQXbp8Wz6aYnLxozWcC64WFG/IDeu
	fDPw8MCnNLaywWqlfKZ6BEYJ09tJg3hpf1RR2ucb8WvrtPc6awzPZG0yhEh4t9PLr6GGg6vUlUs
	DokFeSPf/U29wOOnPWZVKaJSplcvWJYZ8Hv4mY0HeUXPShtaXLaYaeFSpBVj/3Tj0MjOpmOCxQd
	QXD8BSEccvZbm6o6loJu9tY/hIW45lTuZONrtS9tlTdZFBqK2DSjA7357UO+8wkkrQgYJLA8gTo
	GtHB9d2zeaPq9MlCTvbYiCPE9EQE7lDhTqN1MUyLs7zjTJr+AbNt253LFQKGoXe8tyc6KFA9xue
	hLW0GalCmg8puIQgmFC4FE8jGatjYdarU0eSZXcfvA3r8rZXay1Ve2Vg8pHTW4fEaNgenZsTSTR
	hxcr2rrann5ew7TetAyt6OhL33+upBowd4
X-Received: by 2002:a05:7301:d80e:10b0:385:1a45:47b3 with SMTP id 5a478bee46e88-3875206638bmr550980eec.1.1796342154586;
        Thu, 03 Dec 2026 15:55:54 -0800 (PST)
X-Received: by 2002:a05:7301:d80e:10b0:385:1a45:47b3 with SMTP id 5a478bee46e88-3875206638bmr550941eec.1.1796342153858;
        Thu, 03 Dec 2026 15:55:53 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:53 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:46 -0800
Subject: [PATCH v13 3/6] media: iris: Add ROI delta QP control support for
 HFI Gen2 encoders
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
Message-Id: <20261203-enc_roi_enable-v13-3-d10229418161@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=7553;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=hyDkmqnsjtw+B5+GYZdm+ebAePj3TBH1KSBJ4qdRNus=;
 b=wQzjcu0X1RWE1ALaRqu5Ess5hN+xrX2wm0JsUjdKQRXhXEPqQuv60bQme1qg3T9bEkNXPv4c1
 Re/WuRGjoLHDxxpO9/jKj6SifxrDfqe3u4Hd9iIyhmTWgr7pPr4lpCL
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX/Ag7loZfOo3S
 gA5YelX2jMXK6MBZIz+x/PlpgINhmqisWyCPCWKO14vcXZ2Fiem9IqBJBKjvWvDg/CUvujByx5i
 7jf88v3saHC4tQZAc1LWT2sgSy2wt6FraHQ+LHEvi2h3pek4zJ5jBYwod8S2bGZGFM9CAvLzsPk
 aUXc3iGKvlz9duYvXM3N8JtNijLbA4SltIkemE/uWxofR9GqYRXUZZG//83YdrCzX9SLDjH92zH
 NjxXISzidRiI1JcS4abgmJRrS5msHlfv/09vbKT22HK7Pc5AEA9TbFA98YgSYnyO0rZsmEhghaZ
 UUxYJdFmgne5gDmi+MNSiH22dlHIrtjSI++9N6H3DVjqT4dWM8Yt948aBu3umNfpMHm5mTnq5+k
 rgLmXXXw2Rg+UgP+yHjBlOtZbWdUsEMuOS2yPddrcs23igSMYH+qQXmNEdtloEk7Qf4kfAmIjBo
 mgK/1SRbDPckg8O+53w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX46SmbOgM0uIO
 +lU+EyMM3oVbzMIjpKEuzpN0l7F/iwSvFC+MAjH/jeJmUc9L0jvG2BZQtD3qNyvR7VfeyBZgZO9
 Iwr2EWCYZM8WeltodmnZQp+RtVh6Dtk=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b12018b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=uxVkaJQCnwIzyWVbueAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 8xmeSV5NPm77toL_tVf4ipthgoo7DdFf
X-Proofpoint-ORIG-GUID: 8xmeSV5NPm77toL_tVf4ipthgoo7DdFf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

Add ROI support to the Iris encoder driver for HFI Gen2 based targets.

- Add control infrastructure, ROI_PARAMS and MB_SIZE capability IDs to
  platform_inst_fw_cap_type. Extend struct platform_inst_fw_cap with
  p_array and elems fields to hold a pointer to the per-frame
  delta QP array and its element count, set during s_ctrl.
- Register V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP as a dynamic S8
  array control (max dims = 139264 entries, supporting resolution of
  8192x4352 at 16x16 MB granularity).
  Register V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE as a read-only U8
  control; g_volatile_ctrl returns 32 for HEVC and 16 for H.264.
- Define HFI_PROP_ROI_INFO and hook ROI_PARAMS to iris_set_roi_params().

Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 70 +++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 13 ++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  5 ++
 4 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f81f080ffbe91569d38e954ad15a1..d97fe50d48860b0f26b71d328a704f3804b1d93d 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -163,6 +163,10 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return SLICE_MAX_BYTES;
 	case V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB:
 		return SLICE_MAX_MB;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		return ROI_PARAMS;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:
+		return MB_SIZE;
 	default:
 		return INST_FW_CAP_MAX;
 	}
@@ -314,6 +318,10 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_BYTES;
 	case SLICE_MAX_MB:
 		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB;
+	case ROI_PARAMS:
+		return V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP;
+	case MB_SIZE:
+		return V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE;
 	default:
 		return 0;
 	}
@@ -340,6 +348,14 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 
 	inst->fw_caps[cap_id].value = ctrl->val;
 
+	if (inst->fw_caps[cap_id].flags & CAP_FLAG_CUSTOM) {
+		if (cap_id == ROI_PARAMS) {
+			inst->fw_caps[cap_id].p_array =
+				(const void *)ctrl->p_new.p;
+			inst->fw_caps[cap_id].elems = ctrl->new_elems;
+		}
+	}
+
 	if (vb2_is_streaming(q)) {
 		if (cap[cap_id].set)
 			cap[cap_id].set(inst, cap_id);
@@ -348,8 +364,53 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 	return 0;
 }
 
+static int iris_get_roi_mb_size(struct iris_inst *inst)
+{
+	return inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
+}
+
+static int iris_op_g_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct iris_inst *inst = container_of(ctrl->handler, struct iris_inst, ctrl_handler);
+	enum platform_inst_fw_cap_type cap_id;
+
+	cap_id = iris_get_cap_id(ctrl->id);
+	if (!iris_valid_cap_id(cap_id))
+		return -EINVAL;
+
+	if (cap_id == MB_SIZE)
+		ctrl->val = iris_get_roi_mb_size(inst);
+
+	return 0;
+}
+
 static const struct v4l2_ctrl_ops iris_ctrl_ops = {
 	.s_ctrl = iris_op_s_ctrl,
+	.g_volatile_ctrl = iris_op_g_ctrl,
+};
+
+static const struct v4l2_ctrl_config roi_mbqp_cfg = {
+	.ops = &iris_ctrl_ops,
+	.id = V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP,
+	.name = "Enc Mb ROI Delta QP",
+	.type = V4L2_CTRL_TYPE_S8,
+	.dims = {139264}, /* Max MBPF = 8192 * 4352 / 256 */
+	.min = -31,
+	.max = 30,
+	.def = 0,
+	.step = 1,
+	.flags = V4L2_CTRL_FLAG_DYNAMIC_ARRAY,
+};
+
+static const struct v4l2_ctrl_config roi_mbqp_size = {
+	.ops = &iris_ctrl_ops,
+	.id = V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE,
+	.name = "ROI Mb size",
+	.type = V4L2_CTRL_TYPE_U8,
+	.min = 16,
+	.max = 32,
+	.def = 16,
+	.step = 1,
 };
 
 int iris_ctrls_init(struct iris_inst *inst)
@@ -374,7 +435,7 @@ int iris_ctrls_init(struct iris_inst *inst)
 		return ret;
 
 	for (idx = 1; idx < INST_FW_CAP_MAX; idx++) {
-		struct v4l2_ctrl *ctrl;
+		struct v4l2_ctrl *ctrl = NULL;
 
 		v4l2_id = iris_get_v4l2_id(cap[idx].cap_id);
 		if (!v4l2_id)
@@ -392,6 +453,13 @@ int iris_ctrls_init(struct iris_inst *inst)
 						      cap[idx].max,
 						      ~(cap[idx].step_or_mask),
 						      cap[idx].value);
+		} else if (cap[idx].flags & CAP_FLAG_CUSTOM) {
+			if (cap[idx].cap_id == ROI_PARAMS)
+				ctrl = v4l2_ctrl_new_custom(&inst->ctrl_handler,
+							    &roi_mbqp_cfg, NULL);
+			if (cap[idx].cap_id == MB_SIZE)
+				ctrl = v4l2_ctrl_new_custom(&inst->ctrl_handler,
+							    &roi_mbqp_size, NULL);
 		} else {
 			ctrl = v4l2_ctrl_new_std(&inst->ctrl_handler,
 						 &iris_ctrl_ops,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2be11582a6b81da3104b6273f7250..0f4c6f955f4f408c45c50796332b47c116f52982 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -1815,6 +1815,19 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_enc[] = {
 		.hfi_id = HFI_PROP_MULTI_SLICE_MB_COUNT,
 		.flags = CAP_FLAG_OUTPUT_PORT,
 	},
+	{
+		.cap_id = ROI_PARAMS,
+		.step_or_mask = 1,
+		.p_array = NULL,
+		.hfi_id = HFI_PROP_ROI_INFO,
+		.flags = CAP_FLAG_INPUT_PORT | CAP_FLAG_CUSTOM |
+			 CAP_FLAG_DYNAMIC_ALLOWED,
+	},
+	{
+		.cap_id = MB_SIZE,
+		.step_or_mask = 1,
+		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_CUSTOM,
+	},
 };
 
 static const u32 sm8550_vdec_input_config_params_default[] = {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
index 2b8b057d35a9bc4d611fc9251c95762316a21062..2394213d8272b53bf6a1cff9574dc93f6830fc8c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
@@ -135,6 +135,7 @@ enum hfi_flip {
 #define HFI_PROP_DEC_START_FROM_RAP_FRAME	0x03000169
 #define HFI_PROP_NO_OUTPUT			0x0300016a
 #define HFI_PROP_BUFFER_MARK			0x0300016c
+#define HFI_PROP_ROI_INFO			0x03000173
 #define HFI_PROP_WORST_COMPRESSION_RATIO	0x03000174
 #define HFI_PROP_WORST_COMPLEXITY_FACTOR	0x03000175
 #define HFI_PROP_RAW_RESOLUTION		0x03000178
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375abc6f803f98272619ecde8ea7873..72a7bd5a7570f53a73037d49736e95664af180a5 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -211,6 +211,8 @@ enum platform_inst_fw_cap_type {
 	SLICE_MODE,
 	SLICE_MAX_BYTES,
 	SLICE_MAX_MB,
+	ROI_PARAMS,
+	MB_SIZE,
 	INST_FW_CAP_MAX,
 };
 
@@ -222,6 +224,7 @@ enum platform_inst_fw_cap_flags {
 	CAP_FLAG_CLIENT_SET		= BIT(4),
 	CAP_FLAG_BITMASK		= BIT(5),
 	CAP_FLAG_VOLATILE		= BIT(6),
+	CAP_FLAG_CUSTOM			= BIT(7),
 };
 
 struct platform_inst_fw_cap {
@@ -231,6 +234,8 @@ struct platform_inst_fw_cap {
 	s64 step_or_mask;
 	s64 value;
 	u32 hfi_id;
+	const void *p_array;
+	u32 elems;
 	enum platform_inst_fw_cap_flags flags;
 	int (*set)(struct iris_inst *inst,
 		   enum platform_inst_fw_cap_type cap_id);

-- 
2.34.1

