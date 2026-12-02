Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205936;
	b=NRAT/LcUsHc9/rUVgQfUVsqtYtLVcW+4cfM4w3ByL1UMR9O6IwXxReyE70pSuVd7C5W1
	 pefouCr8yPQ2Sin4n/woo4gZY7bFxo2cwWNuUpdwBTrrkStfMZVp4V3gF+jhAdrsk1RFz
	 pYtwT7MSbid8f1m6YdQaFlKvKSVt+WAKQrVyZy7WFTJwykW20OS6VL7pseCaBYmpzdPYg
	 b/J1QFIIBE0R/7UZ2ISK9RGk0K39oFkkgRTHiXJS7VWsV/mBTdort6g3dBWlWxsVNs/H0
	 VPeSoX3nf0RCLbCQatLkSvGkRWQ5jtrX4cv8pKBg/t4iUt5IhYJt7A4F4kZeEnAqz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VX7Bs8r1xTBITJEl+GyJRus715WM5LAdw59DQR8pj38=;
	b=VGk154l99xqhbyvqA+eURl+65cxTExx3KwPhKDCytBkWi38QkC/5dsCVaSPQ3SLt/oI2
	 SOpcyt92+e3Ee8stt3LX7a4H+40/5FEE38d05R8zlbTzKLnKxnLLuGRHtObZTgNy+k/Lc
	 WVlsMUkU99t9jxdZR/oq55SrvkeXJBJHBYksqRiadKj3TAet3rTBTf2LUMy5tBdoi3FUk
	 ZF7b5JzHr5FtClvmo4it+oSo+ggTFFcIVSVa/+FmzXzYsehveJmS8L/ePVwqdFmyWQ6mQ
	 b4btlAadBkzC67n+xpeFnmxcnFzQpFZegY+a3l/Sl3qH5WSNkKhBQvBAsZZalI+SeIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LWje0Juq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5A1606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5A1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LWje0Juq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134217995e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205934; x=1796810734; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VX7Bs8r1xTBITJEl+GyJRus715WM5LAdw59DQR8pj38=;
        b=LWje0JuqMAB7Eo3EZTz3JGCmtcGxg4oE0rDSHofUGgdT8UEAVyPNAcia+Y7CHK2bUL
         Y7fKFOy/gkvN8wXqAXUUYcooNQ4Kjd6d2kTvh5stJHIxT3ZWoJLPa2KpC7bbqVxbws5O
         oM27ZJDUSHBhOh2EKjf1uPM412BvSmHNAVpUGF0F1RttT8G7jWTrqkpM1ZGKOTd7hV8R
         PDEXTKD8Pw+WUHvpvUJeD1Kbw3a+A8Q+SoWMaGksh+Y/GC6niUDTcisGC7Pc3d4d04Hu
         6f3EFxXXvZL4upZo+YAucIvLRYrYNR4PXx6OPk8AgeFDBs6MdfXnU21SP7vwkuFsAjeA
         Lxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205934; x=1796810734;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VX7Bs8r1xTBITJEl+GyJRus715WM5LAdw59DQR8pj38=;
        b=UnVoA3aLfxtMYDgIA50sZg03Fo1RNAf8sFM02LK6wIMrN1T1eLyhXGnADc5c2GO3ni
         LHCJ5WGChXyI5RRqAMsE3qI17eqsGB1OJxBDcPuYu3Er7r8w4cvm0SyySqOmIQLIpv9Y
         R8kfW8j7YncXRNYgSY+swc+Xm0XwXRAWFPJFKTUl2Ab2uVCXfgUtS3gqfQbira33K6+z
         sUPXOS4HY8/d9+z+SFSGmEOINMCBHjY+TfndFTuXYULNWGcQDq8OgOGlwJlDqN4xZAPQ
         nqbURd6xxyXv7TmQECVE+90byWRvaJhcQiUBZms82XsEQc0iWZ4Ysuzs8K8KFNyL5MGb
         jAtQ==
X-Forwarded-Encrypted: i=1; AL+hErEePPXNKV7YVhgq3bLF6izfn60Upj1PaKmaSObrkB5yGU8y8O0BzZqpqldJgzvSQoH3Ppd7+9Vf4zEPbmo3@vger.kernel.org
X-Gm-Message-State: APuU4Z/QRwliwBfx/NwrN0y8Usb0O1sRe0TOjHJXStOUts3Yy8xOBXU2
	01oGDPr7AfR2QEzvyW9vVfx5YbgmG33T6GdWgEsWKL7HfUaJ7d5JKtLWmBxvDvCuiZc=
X-Gm-Gg: AZFdTZdV1wRQOm4smajW33XZc94+ijhOL64rCnNunHYKItbl4gKCOIbnUSV0/oPKcBV
	Ul5SWOzO1/4/yE7UwwIYWDf5LTv2JM3zAi64w3/Xxk56jAqB8EGAeHy5FudzLaBlJpdV5OLi6Br
	gHMAyxS2EKf+lSHUj9190Zu0pAlyfBcD7Ndr8R6+wwidwCSVjtiNTHFkG+/Yp47uuDFbMdMrEZK
	xv80hqwrIPI5ZsJOVHILtKe6UVD3XPyQAtV/sXSlBCl/HMcaMSgwufkH44OXigLmGflvw/jhRYF
	JjZBT0OGiz7JFKtdWyR0fItnNiLMQzdZaou6zCeq8Kop0BwNtp71Q1yz/Ainx1ccPxVDAo/l+Nq
	t5uksaZkSM7NlApiP/xf2vAyJt8c6pFj3YnH0Bc6PkNEn2illX7ofq7u1jv4ojLcD0gZ7hNYIwU
	tQm7x39WvQpVffcj7+RfH9fkyFsg0SjPq3r3Y9vvAAE5ISQ1CY0pWZqPR8QyhRWzwnOLqucqVfK
	1y00cMkDZKkUvJEaJ4cSL5tVtWckRBN2jhdFZI7CthpGRRM4EtcXr4pV74D6AYEQj9aEcfV5ogh
	LFSy0wioH490MWGzPzmAhdNstBg2xoaQx13S6r5qha1fq34+hdM=
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr737008995e9.27.1796205933818;
        Wed, 02 Dec 2026 02:05:33 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm1044794395e9.1.2026.12.02.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:05:33 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 11:05:29 +0100
Subject: [PATCH 2/3] media: qcom: iris: gen2: add support for 10bit
 encoding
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
Message-Id: <20261202-topic-sm8x50-iris-venc-10bit-v1-2-34673a956222@linaro.org>
References: <20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org>
In-Reply-To: <20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7192;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cBOhZJRirz2JErFvzAsShvAagVb8EkSElVijIXuae34=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+1rVWgRuJx4kJN3Cxo5V0RdTtO8n+Y9kgOwAiuh
 DrmzPOiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/tawAKCRB33NvayMhJ0TmRD/
 0YruvbnSTMRflQ2ZhrJgbcIh/slgUNQErhBQhD56ukifqtU1a/6MBtBIeI4CBDjaeOpjVY1zUGkkVw
 PcMYEPTxSsRrgL6E2XQjnR2xdzhUuI1+D1slQG57p/2Wmq3at1XaHIkljWAAj3DvdUmNZyRi77/3m4
 uNDMv+4SwBfc90JbUuGIJqgpDSwmme3hJ9n8Y3MKTxC5a9kuK+tp1u2d4tzR9SFW4ykBipLTEiGWjW
 APHIdIvRdwY8/PqQ8D2JFeALwwmjxtzZn4uLS8ncxPPnJoDXk+PTy8+3ebX582lQVNy3UkjbenSmU1
 IaL1DO47hifwBK1QAYkPwWfznlRMDGryIncjnZS+r0vjuugoU0o/HJMVYrIoQc//uZCsoPIWFbpnj3
 tlerqqvXpmax49N/XKLVqeREQGH/SiqBbwhVV9E0sxnqeec2XcJYC+L+FIn4B9zKLdCbY/OZH8YCmI
 Ko5pHR0F/WSscXl302eaPenTI5Miivi4GMwuO4erwkehusCIX4BVZzPY5lTKAPLTP29SfDCK5wuIeH
 sk62rxnGI7dxEwdr2fj81QQJSsWEeMA8aRV1f7WEwuzl2qlVRujCGVOknYq1eEEaLyAbpUphAadF06
 JEwe5sutxBrR8DsMxFWkn0raArE/ohdPXNEZOx7CJKgqEtrSRapmshRqTEWQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the necessary plumbing into the HFI Gen2 to signal the encoder
the right 10bit input pixel format, and as done in the Qualcomm vendor
video driver:
- force the HEVC Main10 profile when encoding 10bit content
- offset the HEVC QP values by the 10bit QpBdOffset (12) since the
  firmware expects the QP values in the extended 10bit range

The linear stride & scanline calculation already handles P010 for both
the decoder and encoder, and the encoder doesn't set the UBWC stride
property, matching the vendor driver which only sets it when decoding.

Assisted-by: LLM
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 40 +++++++++++++++++-----
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 36 +++++++++----------
 2 files changed, 49 insertions(+), 27 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..cccf0a92d485 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -566,6 +566,21 @@ int iris_set_pipe(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
 					     &work_route, sizeof(u32));
 }
 
+static bool iris_venc_is_10bit(struct iris_inst *inst)
+{
+	return inst->domain == ENCODER &&
+		iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
+}
+
+/*
+ * The firmware expects 10bit QP values to be offset by the
+ * QpBdOffset (6 * (bit_depth - 8)) of the luma & chroma samples.
+ */
+static u32 iris_venc_qp_offset(struct iris_inst *inst)
+{
+	return iris_venc_is_10bit(inst) ? 12 : 0;
+}
+
 int iris_set_profile(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -575,6 +590,10 @@ int iris_set_profile(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_
 		hfi_id = inst->fw_caps[PROFILE_H264].hfi_id;
 		hfi_value = inst->fw_caps[PROFILE_H264].value;
 	} else {
+		/* Encoding 10bit content requires the Main10 profile */
+		if (iris_venc_is_10bit(inst))
+			inst->fw_caps[PROFILE_HEVC].value = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_10;
+
 		hfi_id = inst->fw_caps[PROFILE_HEVC].hfi_id;
 		hfi_value = inst->fw_caps[PROFILE_HEVC].value;
 	}
@@ -883,6 +902,7 @@ int iris_set_min_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_i
 	u32 i_frame_qp = 0, p_frame_qp = 0, b_frame_qp = 0;
 	u32 min_qp_enable = 0, client_qp_enable = 0;
 	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
+	u32 offset = iris_venc_qp_offset(inst);
 	u32 hfi_val;
 
 	if (inst->codec == V4L2_PIX_FMT_H264) {
@@ -924,11 +944,11 @@ int iris_set_min_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_i
 				 inst->fw_caps[MIN_FRAME_QP_H264].value);
 	} else {
 		i_frame_qp = max(inst->fw_caps[I_FRAME_MIN_QP_HEVC].value,
-				 inst->fw_caps[MIN_FRAME_QP_HEVC].value);
+				 inst->fw_caps[MIN_FRAME_QP_HEVC].value) + offset;
 		p_frame_qp = max(inst->fw_caps[P_FRAME_MIN_QP_HEVC].value,
-				 inst->fw_caps[MIN_FRAME_QP_HEVC].value);
+				 inst->fw_caps[MIN_FRAME_QP_HEVC].value) + offset;
 		b_frame_qp = max(inst->fw_caps[B_FRAME_MIN_QP_HEVC].value,
-				 inst->fw_caps[MIN_FRAME_QP_HEVC].value);
+				 inst->fw_caps[MIN_FRAME_QP_HEVC].value) + offset;
 	}
 
 	hfi_val = i_frame_qp | p_frame_qp << 8 | b_frame_qp << 16 | client_qp_enable << 24;
@@ -947,6 +967,7 @@ int iris_set_max_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_i
 	u32 max_qp_enable = 0, client_qp_enable;
 	u32 i_frame_qp, p_frame_qp, b_frame_qp;
 	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
+	u32 offset = iris_venc_qp_offset(inst);
 	u32 hfi_val;
 
 	if (inst->codec == V4L2_PIX_FMT_H264) {
@@ -988,11 +1009,11 @@ int iris_set_max_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_i
 				 inst->fw_caps[MAX_FRAME_QP_H264].value);
 	} else {
 		i_frame_qp = min(inst->fw_caps[I_FRAME_MAX_QP_HEVC].value,
-				 inst->fw_caps[MAX_FRAME_QP_HEVC].value);
+				 inst->fw_caps[MAX_FRAME_QP_HEVC].value) + offset;
 		p_frame_qp = min(inst->fw_caps[P_FRAME_MAX_QP_HEVC].value,
-				 inst->fw_caps[MAX_FRAME_QP_HEVC].value);
+				 inst->fw_caps[MAX_FRAME_QP_HEVC].value) + offset;
 		b_frame_qp = min(inst->fw_caps[B_FRAME_MAX_QP_HEVC].value,
-				 inst->fw_caps[MAX_FRAME_QP_HEVC].value);
+				 inst->fw_caps[MAX_FRAME_QP_HEVC].value) + offset;
 	}
 
 	hfi_val = i_frame_qp | p_frame_qp << 8 | b_frame_qp << 16 |
@@ -1011,6 +1032,7 @@ int iris_set_frame_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap
 	u32 i_qp_enable = 0, p_qp_enable = 0, b_qp_enable = 0, client_qp_enable;
 	u32 i_frame_qp, p_frame_qp, b_frame_qp;
 	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
+	u32 offset = iris_venc_qp_offset(inst);
 	struct vb2_queue *q;
 	u32 hfi_val;
 
@@ -1051,9 +1073,9 @@ int iris_set_frame_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap
 		p_frame_qp = inst->fw_caps[P_FRAME_QP_H264].value;
 		b_frame_qp = inst->fw_caps[B_FRAME_QP_H264].value;
 	} else {
-		i_frame_qp = inst->fw_caps[I_FRAME_QP_HEVC].value;
-		p_frame_qp = inst->fw_caps[P_FRAME_QP_HEVC].value;
-		b_frame_qp = inst->fw_caps[B_FRAME_QP_HEVC].value;
+		i_frame_qp = inst->fw_caps[I_FRAME_QP_HEVC].value + offset;
+		p_frame_qp = inst->fw_caps[P_FRAME_QP_HEVC].value + offset;
+		b_frame_qp = inst->fw_caps[B_FRAME_QP_HEVC].value + offset;
 	}
 
 	hfi_val = i_frame_qp | p_frame_qp << 8 | b_frame_qp << 16 |
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 388a36ff2b07..b571312bb022 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -478,26 +478,26 @@ static int iris_hfi_gen2_set_colorformat(struct iris_inst *inst, u32 plane)
 	u32 port = iris_hfi_gen2_get_port(inst, plane);
 	u32 hfi_colorformat, pixelformat;
 
-	if (inst->domain == DECODER) {
+	if (inst->domain == DECODER)
 		pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
-		switch (pixelformat) {
-		case V4L2_PIX_FMT_NV12:
-			hfi_colorformat = HFI_COLOR_FMT_NV12;
-			break;
-		case V4L2_PIX_FMT_QC08C:
-			hfi_colorformat = HFI_COLOR_FMT_NV12_UBWC;
-			break;
-		case V4L2_PIX_FMT_P010:
-			hfi_colorformat = HFI_COLOR_FMT_P010;
-			break;
-		case V4L2_PIX_FMT_QC10C:
-			hfi_colorformat = HFI_COLOR_FMT_TP10_UBWC;
-			break;
-		}
-	} else {
+	else
 		pixelformat = inst->fmt_src->fmt.pix_mp.pixelformat;
-		hfi_colorformat = pixelformat == V4L2_PIX_FMT_NV12 ?
-			HFI_COLOR_FMT_NV12 : HFI_COLOR_FMT_NV12_UBWC;
+
+	switch (pixelformat) {
+	case V4L2_PIX_FMT_NV12:
+		hfi_colorformat = HFI_COLOR_FMT_NV12;
+		break;
+	case V4L2_PIX_FMT_QC08C:
+		hfi_colorformat = HFI_COLOR_FMT_NV12_UBWC;
+		break;
+	case V4L2_PIX_FMT_P010:
+		hfi_colorformat = HFI_COLOR_FMT_P010;
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		hfi_colorformat = HFI_COLOR_FMT_TP10_UBWC;
+		break;
+	default:
+		return -EINVAL;
 	}
 
 	return iris_hfi_gen2_session_set_property(inst,

-- 
2.34.1

