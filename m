Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206484;
	b=zXhP+pbYMHbrTpg8KVMgijce7dxhVcZzA5Xtslfep/Rsb+W38DMIP61Orr9LRs/WF74Y
	 9qd4Ffc7Lq84voeaML8f2QE7/G/Go0pJZIe4i91s7/dXz7ijiu9U4QBK6odl7/ZU0zcfv
	 p72KjDLASeRav6UTfsUfHRrNuOIqJlv7siNjtJ5Ja5jvrglAOB7hvFGR2IUyRf/EPSCmF
	 pvaCx22RiC8oR73LJOg8iFHPGAe/ddCxnIPUNmNoSbvwGj5WxAVjY7fUI9jgMnSgKr/eS
	 G7/myc4ygMrVVAkcyDUQJWvErU3GFOTRfU0qW6ImvtRPuCMfjm+PV6Rf2kj+GcHLV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=b7rz76kJghnY1DCoDDr48skMB8BGlZ0NeVQl8FO3Ojk=;
	b=BO2NsopXoQ5ESdBZ30teO2c2s0HHQxuMulsQLWdlAstA66QIBt9/dohVUS77/ljfJluv
	 ivFjo52hVvtEHWttu22BufCJiYxJCTvU6+VQbskzQHd0BpvU3D4FuXVFexRakkU9P6C8e
	 +2OCDQp6gyPHn7pONUIljjvudE0QvqzmYQK+hGVBpHCgl7GSw8Gw+w/bJ8Rqo+FWt2LU8
	 ikXPGTqEYHc8DmecfOw/bQrDfK0a9YIaJMIPOnlgiGSjWzReZAdTMFCw3y/pz8lz3p1gM
	 2osOb9SM0umiT6Bs27UzE4bE83Egb1xaWoQX2P9Ce1D2clmwjC3VeAU0LxZA6uAqhzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PAc7Qmsj;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CAF606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CAF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PAc7Qmsj
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7717910f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796206483; x=1796811283; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b7rz76kJghnY1DCoDDr48skMB8BGlZ0NeVQl8FO3Ojk=;
        b=PAc7QmsjY9Jlb8CCS3xnjRFJA0O+/IxWaMlCLmdNmUirLeBn2IYyV1HopX1n1BsRW1
         OQtvN7CywH8cxNc3h3PbcV7CZP8oktZlXWUmVCcS5Cnw7Z1joJLXJrYsTzMUg/KcfoGE
         YwwU2wY49i5/mNzJgokbOCbFGj1HaaldbAkHyPKig7nh/LcLBibB30TQ9BFbniVM/Y9D
         US9ENP6ggR/WtTcZIRHypTPRhIk13fnz+R7+BdWlXdBwpxdySJ20pxeAcYQqyMbRF1SZ
         2ELjdRiL+b8kkqoKAi378+Z4j2Sxiu8GqS8i4SeoS6Hn5s/0+6lePARxgLEltDWxHTRq
         vNYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206483; x=1796811283;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b7rz76kJghnY1DCoDDr48skMB8BGlZ0NeVQl8FO3Ojk=;
        b=vGyDYHworzLmnUmTCACNwNO+48l8Iw6yaF4Bza9F/FUFXuSKYWrK1iPUmk6jOPtqpP
         KIvwVJY6zISYy3IO99yvjkRTEfE7ud7NZxoGlMn7jgua0LjiRlMrmC2+Ah7rKiEDZGnY
         2uYHIr07A5dTsl2Pq6MqJN24wG+aVzJiN/7XwKfU58o8LlXI45bADwMeKwhYZCVPb9F3
         pC9YCnt8NeL3kQYTgexAEqaUAK92ct8GEmmhv3X3faFoA7jB2JtniMsprdJ5xof/wJhP
         EqZe5eD3cxfmXBGSMfYlfGaFYsLEZdvfXwVZOJWMoqMbf7sCMAZFJV368WXq/udsphpC
         GTpA==
X-Forwarded-Encrypted: i=1; AL+hErGXlvpSO6rHERym083unXHhbkYUIfvkZKyE773tv913cmR2D50nXMXTQIdZ3SfNpNPFYAsXjavQZ6YmYDdv@vger.kernel.org
X-Gm-Message-State: APuU4Z8h/4U5DnpWPNgZZUR9/n1RJBkb5CIxLQBSVsZl6ihn658E2/10
	0Zk0H5Ehzq4jijqh5pKYis/47h8he9lixTEhq04PVPb0Gh9U422AVxx5qZ36xs0A/so=
X-Gm-Gg: AZFdTZdityp2S7XuaIP77Pbbg5K5ByoQdMaZwr32XKQmgDRSheRk4nS8IVoHcl46Bi4
	rzJMpMDDRdmqzaeWh6EFQQ5iNpj1BIwzOGVnQmHa3/42V26UodUcOxanL5G9H0Gn9dFkobIURWG
	V5kp0Yv3JQkzrSsMtS0+0EMxjTNvWdIxOYBcC4a9IRJ5il2zCfZVoQLIAWTcIOWLqb4NWKODHI3
	Dg5y/oJt0Hh2RHBcTMOYWpN88F8BLBs8SbVnYlJKs3RELeQxSEacqqGuQSaZxIm0erRFYNHLAXM
	oG45wiizh4jYA66SZ/k/dVIEe0Iv2lp4768fu7PJRxLdgWxw7YvBbZo3HAm0eOZfDVhZp24mVAm
	Uz7Ayr2k/bKx5CsM+t2LIr+kfZLBrjr94bW+5fnGtf5vazQg+rMXB38RGPjcJ+yY7WcJ7Nt20uz
	/yNRyY5ty66jYsIjeIp8Gha2IEPecCDmHFnz3K0sJOoUFLjEGpJk90+lYxUcz7j+Oz3ry7S/Mqu
	fzhYJht8Bm1JO3vvFmqh6mpa9P0C8wUG4bhYI8c96GhQaQlUmhh9DH6Ip+BXXBo5WjlMC79QU+/
	eI8BnjsCAQ6TTMQYIgS7ToJ1yBN2IE0HrbCop1o3zNgWOPkLl3Y=
X-Received: by 2002:a05:6000:455c:b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4b21d922811mr40546514f8f.17.1796206482495;
        Wed, 02 Dec 2026 02:14:42 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm2223116f8f.57.2026.12.02.02.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:14:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 11:14:39 +0100
Subject: [PATCH] media: qcom: iris: gen2: support
 V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM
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
Message-Id: <20261202-topic-sm8x50-iris-venc-8x8-transform-v1-1-8f427de3b2a4@linaro.org>
X-B4-Tracking: v=1; b=H4sIAI7vD2sC/yXNQQrCMBCF4auUWTuQRCrBq4iLJp3oCE3KTCyB0
 rsbdfPg2/xvByVhUrgOOwhtrFxyhz0NEJ9TfhDy3A3OuIvtg7WsHFEX30aDLKy4UY7om8cqU9Z
 UZEHnxtmEEM/WJ+ipVShx+93c7n/rO7wo1m8bjuMDRcLSmogAAAA=
X-Change-ID: 20261202-topic-sm8x50-iris-venc-8x8-transform-225d0bbc318f
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5813;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=up8GHhf0qnYy9zc+R2+Qbo+IpYPd3xdq1sTy9Fzx3sc=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD++RrnlYg5GN0/ntHuXvT1T0mKh7u2rnXZcqxAS4
 z3jKJiOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/vkQAKCRB33NvayMhJ0cvYD/
 9mkA1WElFFB5VTE8WxQivk8IEzQpsmOAoTuMmfcZlMW/j73GnLu1cuuHChzD/XW+Uq9UTHgQbuvATo
 UNQncelfGoeC3R6hqPxWssaChXsgWMcNPhFV2EXkduB9hTBVTf2ZA7i4LVhYfSKhK8Zw/GZitTVuFc
 YckPYNx+sk6v9wavdZWo7pOeJPTohYVSLVOG9nQXEpv9fPwpr4kJeXscgVnya2hZsvq1w/GfFp3fqp
 IHB8z/+MmoY56v+oFqMG/Ivs0fzA5b2uGX2l/lMu3Q+pjrXBhy3U/42rTS+tyk5irTSBVFdLkZbZw8
 b/y0aulpov6boRI//GIS6xZkEGrnulQ8TLV0i4cRG34ctD7FBlTqaETj9C3ZK6im7eSFL64uThgT0o
 Dt/+FWnq0R3tNy6AdZppSJ40XdZ9rS+cFQyYky87wCKaOFRjrVppMV9BhKxzK50pdWc8DKrpt4XdCt
 G8bLf+/2z2HfHMBNnxgE+gpJevVzWuxNKYj4KrcPb8iPTHzsflYpKZIfRZlcp49bBA7NEc6i059n+P
 sfZYq0SmbukLSWhfgI4ya6ItuB+IlHQREBf3XJjaIQxX+4knQQ9iMex9K4xTiRiPqTjClS7rr13Eeg
 euwQ9tFRacyXK8TC+otFN9Hbh6laXbMszJUJd8LiNLcYw2v/cpdmTq9ce22g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add support for the V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM control
to enable H.264 8x8 Transform with the HFI_PROP_8X8_TRANSFORM firmware
property. Only allow it for High Profile encodings.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 29 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_ctrls.h      |  1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 10 ++++++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 5 files changed, 42 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..2c794102a7bf 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -55,6 +55,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return GOP_SIZE;
 	case V4L2_CID_MPEG_VIDEO_H264_ENTROPY_MODE:
 		return ENTROPY_MODE;
+	case V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM:
+		return TRANSFORM_8X8;
 	case V4L2_CID_MPEG_VIDEO_H264_MIN_QP:
 		return MIN_FRAME_QP_H264;
 	case V4L2_CID_MPEG_VIDEO_HEVC_MIN_QP:
@@ -206,6 +208,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_GOP_SIZE;
 	case ENTROPY_MODE:
 		return V4L2_CID_MPEG_VIDEO_H264_ENTROPY_MODE;
+	case TRANSFORM_8X8:
+		return V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM;
 	case MIN_FRAME_QP_H264:
 		return V4L2_CID_MPEG_VIDEO_H264_MIN_QP;
 	case MIN_FRAME_QP_HEVC:
@@ -876,6 +880,31 @@ int iris_set_entropy_mode_gen2(struct iris_inst *inst, enum platform_inst_fw_cap
 				     &entropy_mode, sizeof(u32));
 }
 
+int iris_set_transform_8x8_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
+{
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+	u32 transform_8x8 = inst->fw_caps[cap_id].value;
+	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
+	u32 profile;
+
+	if (inst->codec != V4L2_PIX_FMT_H264)
+		return 0;
+
+	profile = inst->fw_caps[PROFILE_H264].value;
+
+	if (profile != V4L2_MPEG_VIDEO_H264_PROFILE_HIGH &&
+	    profile != V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH)
+		transform_8x8 = 0;
+
+	inst->fw_caps[cap_id].value = transform_8x8;
+
+	return hfi_ops->session_set_property(inst, hfi_id,
+					 HFI_HOST_FLAGS_NONE,
+				     iris_get_port_info(inst, cap_id),
+				     HFI_PAYLOAD_U32,
+				     &transform_8x8, sizeof(u32));
+}
+
 int iris_set_min_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.h b/drivers/media/platform/qcom/iris/iris_ctrls.h
index 08db80744420..6c81c14153e6 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.h
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.h
@@ -29,6 +29,7 @@ int iris_set_bitrate_mode_gen1(struct iris_inst *inst, enum platform_inst_fw_cap
 int iris_set_bitrate_mode_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_entropy_mode_gen1(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_entropy_mode_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
+int iris_set_transform_8x8_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_min_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_max_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_frame_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2..a8848ce522ed 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -357,6 +357,16 @@ static const struct platform_inst_fw_cap inst_fw_cap_milos_enc[] = {
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_entropy_mode_gen2,
 	},
+	{
+		.cap_id = TRANSFORM_8X8,
+		.min = 0,
+		.max = 1,
+		.step_or_mask = 1,
+		.value = 1,
+		.hfi_id = HFI_PROP_8X8_TRANSFORM,
+		.flags = CAP_FLAG_OUTPUT_PORT,
+		.set = iris_set_transform_8x8_gen2,
+	},
 	{
 		.cap_id = MIN_FRAME_QP_H264,
 		.min = MIN_QP_8BIT,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
index 2b8b057d35a9..10d4750c036e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
@@ -53,6 +53,7 @@
 #define HFI_PROP_LUMA_CHROMA_BIT_DEPTH		0x0300010f
 #define HFI_PROP_CODED_FRAMES			0x03000120
 #define HFI_PROP_CABAC_SESSION			0x03000121
+#define HFI_PROP_8X8_TRANSFORM			0x03000122
 #define HFI_PROP_BUFFER_HOST_MAX_COUNT		0x03000123
 #define HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT	0x03000124
 #define HFI_PROP_PIC_ORDER_CNT_TYPE		0x03000128
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..8ebd1107df00 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -158,6 +158,7 @@ enum platform_inst_fw_cap_type {
 	FRAME_RC_ENABLE,
 	GOP_SIZE,
 	ENTROPY_MODE,
+	TRANSFORM_8X8,
 	MIN_FRAME_QP_H264,
 	MIN_FRAME_QP_HEVC,
 	MAX_FRAME_QP_H264,

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-topic-sm8x50-iris-venc-8x8-transform-225d0bbc318f

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

