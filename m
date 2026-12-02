Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205935;
	b=DMtxN4qCdVR1+fSmMNWtAqeihKElrcEXlN8rKNGg1s8jZf5zI9tQUmsE/EZJ9CQ0+Jj6
	 4RXv839f/D9eLyQc/LsQOUImuS9V4Xl074Z3+q6qbypGV589HGpzYUAlAOP+jcP/evVfZ
	 9OI3aBpGiBrShdbNkOOOyGmD/zHG6oK0HKaQz5wwiFghtBGFkM7YbyOCd1iROzFhY9STi
	 Xc87YVOydxgKkTkeolbxMyeLxJvxFVIGgKzy0w/xF8h374iQTxtrUP6nfiYGqVIgXfRYt
	 Nh1ME3WP38vUbGBkj1q9HXXZopoMmsu+j9wvY3H77Yg6qRgmaK78Da0B0Nv7eErcqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OC5rx0RoSlxOo6nUxRu8QCk1BQblau7nN4q0aSkEO1s=;
	b=y1o+4+dDNNh34gqA8pXyJXZ8Svx737sE5mrHIApncoXAUCpTcPENzVjlymzaBGhcTjYT
	 Yl3p8tzixRv7MFd5zXh54398XwvdciefCyo5HEkOBbfsRHtOQx9Czky7LJtqo72UE5GtN
	 Yv7CGJ7gqW1AbQx/zaw0uRuLfKhVli+G5Ffg6sRR4zbfUaDl4dILLqzkKwGFlYv3vpAKN
	 4o7pjbisEe5+DLXy7zaqETs53xIMmNbM6zG3wNdx8V0ec9nFbMgVNqzx25U+YZiCB9bGZ
	 B2UWdmD8R+krrHVNaox6zfOpArGT7Yq0b44UaAcyXF2rtSqbOL0zhA/mjziZc+JycnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DA4dZI1R;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8898606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8898606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DA4dZI1R
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so75944745e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205933; x=1796810733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OC5rx0RoSlxOo6nUxRu8QCk1BQblau7nN4q0aSkEO1s=;
        b=DA4dZI1RI47tcUNfKBBzgYjBf5oD00/GTEeLB8H4txAEFcRaksFWUYCP3GEtsHNZ1I
         KVcfklYQ7M9sgA20GVS74ZfI10cZMnYF2nkvutjkyAlAQpJIgg3Qbl4GrYoEfZRrxC/g
         y2Ydm8UCRhKDwdYf5ttMyg115d7aBYzS5d6npH8tYPME8ZLnU6dueXMBe70jExvkU35e
         S6BKrzgKTLVjpuAG2ALsGpdPLJSQJpbEqPKo+xsFdGR3IRORXVMiKnc1pzjdOzdZp2PD
         1bu2nxQWq1lSAw+/Sch6fLxwdIN4sKjdzOeFmoUl5YzfuRLMEKb01tAq+OfYbtf6ICmo
         kCPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205933; x=1796810733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OC5rx0RoSlxOo6nUxRu8QCk1BQblau7nN4q0aSkEO1s=;
        b=edVXdY70jLnnHAZL1MCI9dnjIWuJ9kEVc/H/Fj1pVq0A2+7YZSiJ9Jhv5zsuxwGlic
         68vNicS1ZsnauE43qyLU4gcfSVGvZsK4Coni+yQOmVDctU6eUYxil5kwBi+dq4kVv1aE
         rZXqvXY5FLQ1x7ltjmKL2tXtBgKAho8MNIL5NfQmlItQ8seSAPFBWWDVV+KxSKA22/bB
         0nIDCxKWr1uUNaL74K+Al2hoDq9t4s14hNJlcgaYbtxZcNsRF5ZbbYLAdjZCscdQXVdh
         YstUJ0pmldwCyVC1EAmU3mhaA6V56017GFwuAkR7Ha7zZjSh2rchzPD5jZqlFAIT+nb5
         f6Xg==
X-Forwarded-Encrypted: i=1; AL+hErFE5Awyj4/eT0IZ8EMmLbZO5SoZHB07445ozGE/s4xuGAfYUEOE9xnUnRJUHwEWwXcwZ9DCSXwJJ36AF85n@vger.kernel.org
X-Gm-Message-State: APuU4Z9XHe2vUsrjxuDAuEWw9TLEkP1GBnZLHZBjRuaqL0kLMDKpZhBG
	Z54+P4tRifVkb0uqF1xbfOCj5jauc7SjAcUKh4eo8+dHL07yCWRiHsdJsT4XsmHOa8E=
X-Gm-Gg: AZFdTZfjIOQKrk2XDi47QaNXVDj8PHRcDzxmeQanuJogKbWwM/VwZOhojcQB2SUe38b
	wMrzLEZs3gv35MWFFqaKjiPWgIyQL3yA3PAS+XnUR2pjJokZzAdjNKkLgumJ8Dva6ZWPZPTUyj/
	ojCY79tqDojABkVXPFDD9oAakuGy5suoZfwUo0VDt2u9YBMjLL8WdFdTaqMi9rrmQielyH5kK7X
	DC1/p2xrtsxzWMdlyoSQPoBb/5JdNszzIrVQfdILofi8nKhOcB5XAsjxuFjNstNRt8l8Rango8O
	hNBtbTklow6vv26dnL4F9sOPB6sCwyaFwo7jYG3u87ZX7jUW1lq6AuzbEG2AoChQmdz/rzNQeek
	FgLsFnC+fvqO+o+YJqgC/RftpEnsvXpTLF3sPW+rVgLTUEnyGfZIdnSit8Kax+pmoP9V2VQdn9v
	3c2MrnnOr0JZ510oeN+182zvdUaUSx2BCTQXvv+uoM4hErtiN3pWalcgJK7arsboK/1vMdIgsgx
	Zynsjq9hLykDWUmaUvD/oDFqqYrIM2/A7iYVr5pjkyTHSFoAUyLl4DpB33/WlOzzmugkj2oiu8F
	eFrkRIIyJzc5BjuDr7y/Gw6LDiRLD1gWRSx1Ql8nDwQjPXr10Jk=
X-Received: by 2002:a05:600c:3b98:b0:4bb:7033:c92f with SMTP id 5b1f17b1804b1-4bb88826810mr788035605e9.11.1796205933218;
        Wed, 02 Dec 2026 02:05:33 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm1044794395e9.1.2026.12.02.02.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:05:32 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 11:05:28 +0100
Subject: [PATCH 1/3] media: qcom: iris: venc: add 10bit buffer size
 calculations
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
Message-Id: <20261202-topic-sm8x50-iris-venc-10bit-v1-1-34673a956222@linaro.org>
References: <20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org>
In-Reply-To: <20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5322;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=HYwFBi7xmidLTpJKeTUnXXUo/RerYmLyX6LuR3OfxsA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+1qtoC3UGnTSVLwQoDCqwQYLne+TlkwwHPcd6BU
 1DRPPHWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/tagAKCRB33NvayMhJ0a4oD/
 40eeojg/4pR4QcLO3D3R1IFk81J/D/B5DXt5kjkuyM5oL9Uhh2yQ5SxMszyTCM8J2/JVtmFqJQ2SJy
 fS6/xniERmyGJSV0XyVu+MhgyyctFWID8Z4Pn/PKjwYmGgVt3fK/9SBmEWyKoAajU/AsDeL0SpdEfp
 Bmc6HPpXaf9c3KUw9b3kVcxnVJV3gDmaaCIty09yTlG2cXx4+j782TaothOprfriH6w/VuPj+RFf1z
 67ZuVyBObDSU/W8Md4Xs1x0G56sfPAU45+NuPNzWh1UdSK/uk6VmgPp/nfUNw7befEcp0nYK2i2qIf
 vLCJPHGyIP3Z41kH+oZ/7uS3StCKqWQ633WWw6U9dXLt3PzubPy01ppwKWsuSHp5peIUXIbZS4J74C
 ANrXvOPgj2ViKu/yRmuPWrBYMFSI4Y4y6AFnr8Dui3UjSoge7q0ctvv+wRSf3GRH1cEIBkWTStfDdq
 K3SI9aaOhG5RA74hH2+48Z+zCNSsKr27R2ODxUbIYQ8ISySZ29STQDOr6+Kpcv2f2ss0mzd2Jx2nPe
 nHGUcTo5bAzs3g2SdI8NDL/EC0Ls/KmddJJm7BYnAlkbdyrDaZts5bhYaGBMaSiPGyaDfdpg6QGP54
 XaIW5gcM1PlZGHr7y5gArl3RtOt75QEzlRtFtEkxdVGcLgTIEI1soJVMt0sg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Encoding from P010 or QC10C (UBWC compressed P010) raw frames requires
specific buffer size calculations:
- the input frame buffers must be sized for the P010 or QC10C layout
- the LINE, SCRATCH_2 (reference frames) and VPSS internal buffers
  must be sized for 10bit pixels
- the bitstream buffer needs 25% more room for 10bit content

Match the Qualcomm vendor video driver by using the input pixel format
to select the 10bit variants of the internal buffer calculations.

Assisted-by: LLM
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     |  8 ++++++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 18 ++++++++++++------
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..78ac9579e84d 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -441,6 +441,10 @@ static u32 iris_enc_bitstream_buffer_size(struct iris_inst *inst)
 	    bitstream_size < yuv_size)
 		bitstream_size = (bitstream_size << 1);
 
+	/* 10bit content requires 25% more space */
+	if (iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat))
+		bitstream_size += bitstream_size >> 2;
+
 	return ALIGN(bitstream_size, 4096);
 }
 
@@ -473,6 +477,10 @@ int iris_get_buffer_size(struct iris_inst *inst,
 		case BUF_INPUT:
 			if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC08C)
 				return iris_yuv_buffer_size_qc08c(inst);
+			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC10C)
+				return iris_yuv_buffer_size_qc10c(inst);
+			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_P010)
+				return iris_yuv_buffer_size_p010(inst);
 			else
 				return iris_yuv_buffer_size_nv12(inst);
 		case BUF_OUTPUT:
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index a8170e5fa9e6..c376823f7d28 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -1695,8 +1695,9 @@ static u32 iris_vpu_enc_line_size(struct iris_inst *inst)
 	u32 lcu_size = 16;
 
 	if (inst->codec == V4L2_PIX_FMT_HEVC) {
+		bool ten_bit = iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
 		lcu_size = 32;
-		return hfi_buffer_line_enc(width, height, 0, num_vpp_pipes,
+		return hfi_buffer_line_enc(width, height, ten_bit, num_vpp_pipes,
 					   lcu_size, HFI_CODEC_ENCODE_HEVC);
 	}
 
@@ -1712,8 +1713,9 @@ static u32 iris_vpu33_enc_line_size(struct iris_inst *inst)
 	u32 lcu_size = 16;
 
 	if (inst->codec == V4L2_PIX_FMT_HEVC) {
+		bool ten_bit = iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
 		lcu_size = 32;
-		return hfi_buffer_line_enc_vpu33(width, height, 0, num_vpp_pipes,
+		return hfi_buffer_line_enc_vpu33(width, height, ten_bit, num_vpp_pipes,
 						 lcu_size, HFI_CODEC_ENCODE_HEVC);
 	}
 
@@ -2045,31 +2047,34 @@ static inline u32 hfi_buffer_scratch2_enc(u32 frame_width, u32 frame_height,
 
 static u32 iris_vpu_enc_scratch2_size(struct iris_inst *inst)
 {
+	bool ten_bit = iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
 	u32 frame_height = iris_vpu_enc_get_bitstream_height(inst);
 	u32 frame_width = iris_vpu_enc_get_bitstream_width(inst);
 	u32 num_ref = hfi_buffer_get_recon_count(inst);
 
-	return hfi_buffer_scratch2_enc(frame_width, frame_height, num_ref, false);
+	return hfi_buffer_scratch2_enc(frame_width, frame_height, num_ref, ten_bit);
 }
 
 static u32 iris_vpu_enc_vpss_size(struct iris_inst *inst)
 {
+	bool ten_bit = iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
 	u32 ds_enable = is_scaling_enabled(inst);
 	struct v4l2_format *f = inst->fmt_dst;
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_buffer_vpss_enc(width, height, ds_enable, 0, 0);
+	return hfi_buffer_vpss_enc(width, height, ds_enable, 0, ten_bit);
 }
 
 static u32 iris_vpu_ar50lt_enc_vpss_size(struct iris_inst *inst)
 {
+	bool ten_bit = iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
 	u32 ds_enable = is_scaling_enabled(inst);
 	struct v4l2_format *f = inst->fmt_dst;
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_buffer_vpss_enc_ar50lt(width, height, ds_enable, 0, 0);
+	return hfi_buffer_vpss_enc_ar50lt(width, height, ds_enable, 0, ten_bit);
 }
 
 static inline u32 size_dpb_opb(u32 height, u32 lcu_size)
@@ -2360,13 +2365,14 @@ static u32 hfi_vpu4x_buffer_line_enc(u32 frame_width, u32 frame_height,
 
 static u32 iris_vpu4x_enc_line_size(struct iris_inst *inst)
 {
+	bool ten_bit = iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
 	u32 num_vpp_pipes = inst->core->iris_platform_data->num_vpp_pipe;
 	u32 lcu_size = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
 	struct v4l2_format *f = inst->fmt_dst;
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_vpu4x_buffer_line_enc(width, height, 0, num_vpp_pipes,
+	return hfi_vpu4x_buffer_line_enc(width, height, ten_bit, num_vpp_pipes,
 					 lcu_size, inst->codec);
 }
 

-- 
2.34.1

