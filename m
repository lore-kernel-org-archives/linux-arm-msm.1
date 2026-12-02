Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205937;
	b=BUEYkVByLaeGB/YdPuKuMvKCXuknV1UJ7PSj2BReAXnAQEIjQUfuIAcOB+ksvM8dWS7T
	 TQPrSb9udea048TwEHIue1VeSMNWLu+ZIG2vJ3AdCDwN552/F//LQv7FNJuazQVvXSSZz
	 6hHfmE4+Y05lcWsuurFkJpFH/Z/u1L0sj0Zi1YCq70bN3dByY1Fni3pe9UECV3/RGitf1
	 rYxPiBdcAIfzdbxTzVrBB8H/wkwxzjuZY3+Cvw0yyP8QF6KZyhvfDDu//bbrWiabJ2k1T
	 JgeTSmeVPL0OdJC9xFndOfLu2qcpqZLg5nC8r/2xwkZfCIFZJtpnZL786oMqPBabGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/jVgUvSEiBV3b/NgPmWrw2K0B8Qss4kKePDagsgoxzc=;
	b=xqSUbPoNjC0W84UynIdg17JH/wViwkophodYi2ctWWH3J7A1vxaE5pbHA0J0Dsd55rIE
	 lBf4ZaxH841bwdHUXOmijvhN7Wi1bGGuvlm0bvHy9V+Dv7AMgEQc14qz4k5ZFsgAn54G2
	 LFepvbL0ZILbh1qh7pEeFAQXF1dC/yL911tPIFB/pC16FpTpLGsouO4qCHLAEuQxOzciK
	 aM02ThjJ4IIlNqN5CwJRhfH8HD18det1Tx0pqbP6iNhq/9pISGQMS6QD9BeuwIeK2r4S3
	 Rw1ovvSeFzjVwMY5hBw6IfeAxPraVGIFuVQtyEaT1Uo6LNZvK9eQgVYJbbCOR1jb44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xvaibmBI;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEDB606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEDB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xvaibmBI
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11771396f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205935; x=1796810735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jVgUvSEiBV3b/NgPmWrw2K0B8Qss4kKePDagsgoxzc=;
        b=xvaibmBItD60v3HdcDZ+IBeIBY33ZhgiueuRww1BrXweaR8ptPZebjzNP6MjSgo0pL
         j7+AKRWa5s7GEYxTT5GTwEWMWihNYV/E8PNAVkp5fuUlZnE+6mTueGwtkZYUCu8jGP2V
         h5kz8amY72ko/xCC58BWiYMCu92kVCjBIhNh+viuT831LRc3pp//OBV/9abzLZm2TRTN
         s96JO0ZP/4X1r5KDlSSD1fWTuC4mfFlaTFai/M58xqcy1EeWBTuwAD4UNtGgcJ7TNy2n
         aVknnAWNUF1IxDYFWN3sYvFdBsldE6PGMK8+TIcarkjqGvZdUrB1cmZVjY/QxrxQLJUq
         KKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205935; x=1796810735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/jVgUvSEiBV3b/NgPmWrw2K0B8Qss4kKePDagsgoxzc=;
        b=wYLEhVEINfvVKPItHJT0U5ORUe1Nar9wSujf8I3L8q06OMu0ENFFRyqnPDTuYypLm2
         9GS1mKUjv+frTQl0gXzRNo6NYVZ0QUunLRUE5rt52oRFNQoUSYDCFXpGXxkJIuSDw2eC
         54lgp3+bP6F2CTNFAOACpmli/Th4e9apjIIGrnnBSM937Q5hh7HwGEsj8bs7jne2m7iu
         MJpq2CmIXcHzBY4yzHFZzLytnOvALHLYOsLYxjR/yVWXD1B5dad8KvvTxSiwJjfgRp0u
         0dXTEVT2JVdpU4QsI9gLlLBQNA1ehf4TCuWHvsg84ywu43H/koSeQrt12N//MchJC7Xu
         1bvA==
X-Forwarded-Encrypted: i=1; AL+hErG160KHKUOzavB92CkHBaOPZ+MzuZXM6KLNDdiDhJ9j7w4kHgYfSl8jxGdIe4krl5spULTO9Ng0TWv4sVFm@vger.kernel.org
X-Gm-Message-State: APuU4Z9k+OogbB7DmA2UWSa9KfROA6n8MlcMhIrzKACMAhKkFqT/Uhf5
	VI1EDN3l/o/Lzm60b9EXCHeKnB3nw2i/f8sEBuKcBLysNIymjjedzd01p8bPGBm31F4=
X-Gm-Gg: AZFdTZcvUpyKSkSNZ3SvAYTBu9r5xJ/IqW6BSLAlRS/qONvXOfZF/QPL8dka2dMEAmB
	ZzUvOJNBV2UDgMBsC8IWW9QZqBM+qI7bRF5YD/fzBSwlfvYZwOPipEWQJVGU5BGB3zIs/br6t2z
	+OCNLNzoBhyZNfjR137PA4IlKC4XIz5uCkMWS+eGbiXsR3vR1gTokvB2rSw+hd+G625SCMrzLCH
	liS4uMhn/QBAh1StEJRmajLRLo6GLY7u3y5PV0k64ncHsxeM3df5OyZXhAyk06ZBo6pUgpz9VJ3
	XCSGnk0Dm+kOjbTd9KXkmbYHApKNBQ09BZoGb5GWut2OvxqEIF/KnOBsIBHiy+ukdGx4QaWdVZ6
	A9sXrtSe9iWdeYXNAKsY2xh708PniC6gzla63HlqEezkvHjp9zSp2s4vtJyo4aUwBbeTLZiBIPG
	sUpmedY+A5OwS6KShEITLkyyTAF21eL+4vtUJhi3v43R9OeV7I5PsnXtH9Sx/qjqHroigq/aHCZ
	yDyt7J9HFDjxVrbdWAIt1iGJ1lD7F0AMeyKaPYTamdxLdIzSqX+cn+ag6buJHtHP3wP6JoO7zMq
	A7NJ98H32vjBbXuFAiIivsimklbpjle7PZsZ8o00sbkuXTqH/TQ=
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr404338065e9.15.1796205934470;
        Wed, 02 Dec 2026 02:05:34 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm1044794395e9.1.2026.12.02.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:05:34 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 11:05:30 +0100
Subject: [PATCH 3/3] media: qcom: iris: venc: allow GEN2 encoding from
 10bit formats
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
Message-Id: <20261202-topic-sm8x50-iris-venc-10bit-v1-3-34673a956222@linaro.org>
References: <20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org>
In-Reply-To: <20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9801;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=jFJvlgAArtC+hRZ+MB2Z9wHSe+KvDhheqfraHZgZmgs=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+1rQOUWeGQGPPUd4JjlNpF+v5dUEBfu+1DMJCbi
 sgF7MrCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/tawAKCRB33NvayMhJ0XXVD/
 4ohhbY8pbmQOcAx+wZoFqQwVHuejdDGZxOVO/Q5HNaKviUXDiT+DxmvMGVUMLgaPYJ2BTxDtHqZELr
 OC5c5JMsBGhmrQHCD5z3NhhGHxYbt7vGO8TBS3y62IAMCFEWaf79OcmCNw5PzGzmNmlsLiofxRtvCZ
 k9OwM5yGpByJoDqMyabx1d88HKa6BLDIXbJGA0E0xIQV7oc/JvkHcTEs/ChipuVhJ3Z0ubImZs5N+l
 S6YjQNq0NvVh1FvjHhxxSMyKMJarCNfb4lqCiEWUB9XmIKdJvNvKgaZcP67mHSoIiZjWydeU5Ozz8m
 58E3hoHQWzKV8PHRetLZlAFqYzbKWK1D8IKKZOdM5kRjGyYQNUEy6RjbjDh+Uq1lLIm3RwZ4q2NgQI
 SH62PjgTwtFQZgkDkcqKDSpL4HE08a8swFT0W0nMzea0Khjeatt9VetElaCV//QnpRgE3PKFG3wyYk
 89t2XtXUIWYpeW2pT8mekg6+wA+y8oznZWFKvTWN7SBxiW0aoLSaSiK6ov+JGhKskQyC0TD+ZV6zDS
 N/w/d3ZjAMzlEGFGR5gmbKNNvV+n7guf7kqOj//ZOOM0MYwZofJvSg7KSl6VUT6b7WJLHqVLUJvf1e
 YV/2zY2tI0HyB7FYvyk/NSrwC68WYc5fvsoyveLKMpPJP/vndk1X9jMseLyg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the P010 and QC10C raw pixel formats to the encoder OUTPUT queue,
only exposing them when the platform encoder capabilities report a
10bit BIT_DEPTH support and when encoding into HEVC since, like on
the Qualcomm vendor video driver, H.264 10bit encoding is not supported.

Since the coded format is set first, filter out the 10bit raw formats
when enumerating or setting the OUTPUT queue formats, and fall back to
the equivalent 8bit raw format when switching away from HEVC.

Also set the right bytesperline for the 10bit formats, use the same
QC10C width & height alignments as the decoder so QC10C buffers produced
by the decoder can be directly imported into the encoder, and recalculate
the bitstream buffer size when the raw format changes.

Assisted-by: LLM
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c |   7 ++
 drivers/media/platform/qcom/iris/iris_venc.c     | 136 ++++++++++++++++-------
 2 files changed, 101 insertions(+), 42 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2..be4424fefc0a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -1184,6 +1184,13 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_enc[] = {
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_level,
 	},
+	{
+		.cap_id = BIT_DEPTH,
+		.min = BIT_DEPTH_8,
+		.max = BIT_DEPTH_10,
+		.step_or_mask = 1,
+		.value = BIT_DEPTH_8,
+	},
 	{
 		.cap_id = STAGE,
 		.min = STAGE_1,
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122..e77e9c14f85f 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -88,39 +88,45 @@ static const u32 iris_venc_formats_cap[] = {
 static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_NV12,
 	V4L2_PIX_FMT_QC08C,
+	V4L2_PIX_FMT_P010,
+	V4L2_PIX_FMT_QC10C,
 };
 
-static const u32 iris_venc_formats_noubwc_out[] = {
-	V4L2_PIX_FMT_NV12,
-};
+static bool iris_venc_raw_format_supported(struct iris_inst *inst, u32 pixfmt)
+{
+	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
+
+	if (!ubwc->ubwc_enc_version &&
+	    (pixfmt == V4L2_PIX_FMT_QC08C || pixfmt == V4L2_PIX_FMT_QC10C))
+		return false;
+
+	/* 10bit input is only supported when encoding into HEVC */
+	if (iris_fmt_is_10bit(pixfmt))
+		return inst->fw_caps[BIT_DEPTH].max == BIT_DEPTH_10 &&
+			inst->codec == V4L2_PIX_FMT_HEVC;
+
+	return true;
+}
 
 static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 {
-	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
-	unsigned int size, i;
-	const u32 *fmt;
+	unsigned int i;
 
 	switch (type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
-		if (ubwc->ubwc_enc_version) {
-			fmt = iris_venc_formats_out;
-			size = ARRAY_SIZE(iris_venc_formats_out);
-		} else {
-			fmt = iris_venc_formats_noubwc_out;
-			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
+		for (i = 0; i < ARRAY_SIZE(iris_venc_formats_out); i++) {
+			if (iris_venc_formats_out[i] == pixfmt)
+				return iris_venc_raw_format_supported(inst, pixfmt);
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		for (i = 0; i < ARRAY_SIZE(iris_venc_formats_cap); i++) {
+			if (iris_venc_formats_cap[i] == pixfmt)
+				return true;
+		}
 		break;
 	default:
-		return false;
-	}
-
-	for (i = 0; i < size; i++) {
-		if (fmt[i] == pixfmt)
-			return true;
+		break;
 	}
 
 	return false;
@@ -128,32 +134,26 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 
 static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
 {
-	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
-	unsigned int size;
-	const u32 *fmt;
+	unsigned int i;
 
 	switch (type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
-		if (ubwc->ubwc_enc_version) {
-			fmt = iris_venc_formats_out;
-			size = ARRAY_SIZE(iris_venc_formats_out);
-		} else {
-			fmt = iris_venc_formats_noubwc_out;
-			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
+		for (i = 0; i < ARRAY_SIZE(iris_venc_formats_out); i++) {
+			if (!iris_venc_raw_format_supported(inst, iris_venc_formats_out[i]))
+				continue;
+			if (!index--)
+				return iris_venc_formats_out[i];
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		if (index < ARRAY_SIZE(iris_venc_formats_cap))
+			return iris_venc_formats_cap[index];
 		break;
 	default:
-		return 0;
+		break;
 	}
 
-	if (index >= size)
-		return 0;
-
-	return fmt[index];
+	return 0;
 }
 
 int iris_venc_enum_fmt(struct iris_inst *inst, struct v4l2_fmtdesc *f)
@@ -220,6 +220,8 @@ int iris_venc_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
 	return 0;
 }
 
+static void iris_venc_update_input_format(struct iris_inst *inst);
+
 static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 {
 	struct v4l2_format *fmt;
@@ -232,6 +234,12 @@ static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 	if (!supported)
 		return -EINVAL;
 
+	/* Bail out if switching away from HEVC and busy */
+	if (iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat) &&
+	    f->fmt.pix_mp.pixelformat != V4L2_PIX_FMT_HEVC &&
+	    vb2_is_busy(v4l2_m2m_get_src_vq(inst->m2m_ctx)))
+		return -EBUSY;
+
 	codec_align = (f->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_HEVC) ? 32 : 16;
 
 	fmt = inst->fmt_dst;
@@ -250,7 +258,6 @@ static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 	}
 	fmt->fmt.pix_mp.num_planes = 1;
 	fmt->fmt.pix_mp.plane_fmt[0].bytesperline = 0;
-	fmt->fmt.pix_mp.plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
 
 	if (f->fmt.pix_mp.colorspace != V4L2_COLORSPACE_DEFAULT &&
 	    f->fmt.pix_mp.colorspace != V4L2_COLORSPACE_REC709)
@@ -260,10 +267,12 @@ static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 	fmt->fmt.pix_mp.ycbcr_enc = f->fmt.pix_mp.ycbcr_enc;
 	fmt->fmt.pix_mp.quantization = f->fmt.pix_mp.quantization;
 
-	inst->buffers[BUF_OUTPUT].min_count = iris_vpu_buf_count(inst, BUF_OUTPUT);
-	inst->buffers[BUF_OUTPUT].size = fmt->fmt.pix_mp.plane_fmt[0].sizeimage;
 	fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
 	inst->codec = f->fmt.pix_mp.pixelformat;
+	fmt->fmt.pix_mp.plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
+	inst->buffers[BUF_OUTPUT].min_count = iris_vpu_buf_count(inst, BUF_OUTPUT);
+	inst->buffers[BUF_OUTPUT].size = fmt->fmt.pix_mp.plane_fmt[0].sizeimage;
+	iris_venc_update_input_format(inst);
 	memcpy(f, fmt, sizeof(struct v4l2_format));
 
 	return 0;
@@ -280,11 +289,29 @@ static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f)
 
 	fmt = inst->fmt_src;
 	fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
-	fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
-	fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
 	fmt->fmt.pix_mp.num_planes = 1;
 	fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
-	fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width, 128);
+	switch (f->fmt.pix_mp.pixelformat) {
+	case V4L2_PIX_FMT_P010:
+		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline =
+			ALIGN(f->fmt.pix_mp.width * 2, 256);
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		fmt->fmt.pix_mp.width = roundup(f->fmt.pix_mp.width, 192);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 16);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline =
+			ALIGN(f->fmt.pix_mp.width * 4 / 3, 256);
+		break;
+	case V4L2_PIX_FMT_NV12:
+	case V4L2_PIX_FMT_QC08C:
+		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline =
+			ALIGN(f->fmt.pix_mp.width, 128);
+		break;
+	}
 	fmt->fmt.pix_mp.plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_INPUT);
 
 	fmt->fmt.pix_mp.colorspace = f->fmt.pix_mp.colorspace;
@@ -318,11 +345,36 @@ static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f)
 		iris_venc_s_fmt_output(inst, output_fmt);
 	}
 
+	/* The bitstream buffer size depends on the raw format bit depth */
+	output_fmt->fmt.pix_mp.plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
+	inst->buffers[BUF_OUTPUT].size = output_fmt->fmt.pix_mp.plane_fmt[0].sizeimage;
+
 	memcpy(f, fmt, sizeof(struct v4l2_format));
 
 	return 0;
 }
 
+/* Fallback input format to 8bit if we're swichting out of HEVC */
+static void iris_venc_update_input_format(struct iris_inst *inst)
+{
+	struct v4l2_format f = *inst->fmt_src;
+	u32 pixfmt = f.fmt.pix_mp.pixelformat;
+
+	if (check_format(inst, pixfmt, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE))
+		return;
+
+	if (pixfmt == V4L2_PIX_FMT_QC10C &&
+	    check_format(inst, V4L2_PIX_FMT_QC08C, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE))
+		f.fmt.pix_mp.pixelformat = V4L2_PIX_FMT_QC08C;
+	else
+		f.fmt.pix_mp.pixelformat = V4L2_PIX_FMT_NV12;
+
+	f.fmt.pix_mp.width = inst->enc_raw_width;
+	f.fmt.pix_mp.height = inst->enc_raw_height;
+
+	iris_venc_s_fmt_input(inst, &f);
+}
+
 int iris_venc_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
 {
 	struct vb2_queue *q;

-- 
2.34.1

