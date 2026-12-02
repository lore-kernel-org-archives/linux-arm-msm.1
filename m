Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252615;
	b=Q3tNCzFdezM6hKn3rZClHhKb3LGkzrRYPRpEfeqA2Dwwohznft1Wg5rCNKSjewHnDwiz
	 7gbta4+HSdWETp7NXw4ONryQDMBQZATQQDIargzic/zb2xvEsXFGqO0K+csVNOulUVjdE
	 SzM+ZHT8aKbDUvJa1udrBIOJMMv+YVP/jdbgxjh2SUf+64RDqAiR1CMJfy39YcDeYSx//
	 NeQZyZL0kTdjkLqL9cdtRwfWJvXR8sDeTQjVmUYKzpJWIhCRKm2CwCOq408BszzCi01i7
	 d35QsJT0xYT3hv/sJ7FZEatNHUjb544cE0P79NnAICj+AXkUBuU5YZQFW9KqIo4CeWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
	b=LIziYZ0KvW9X+HIGt34gIGvUy7VkNpdYK2kjXPi19P7pGo0J3oGE/oaoBC0q0SY3l/vT
	 5C6hNDATPXpXMprxzex1PEhZ6GWe3G6mIlpvrqZyxt/xKS/FNxk5k+mrFgBQpp01KJ2uK
	 guVsFEuiLLIbhdqeOs1C/vqlW0C6gH1embfB/lK4ow1hFjryMgTNHPwEoDzScULk9jQGy
	 zhYyFXE15VEjRAF5bTc/uz3txGED6Qpk6tLBfVgABTzv16+oxEhSKGv1cR3uQLVKA8WqF
	 aNx7UqBgTiA7XBkSQ2W2D596iCn1XQYcWBzlhRdw9cg/tFCWNZzUh42JUqAWSqJbs1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3pDFqyL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D13606A699
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D13606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3pDFqyL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so9166432f8f.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252613; x=1796857413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
        b=y3pDFqyLWFjHVrK6mcthXGXBC5WpIgVZxLVlF/fSKtPhzLi5IUriNpGQuBip6wbNca
         cUjVG1WMOK9qbX2udGLzNyAoY9lIWIzHfLhrRS87xaDUDNnzu0wlYDngNjzNpwdMfCSm
         dxpqOZwA5wDEtjz/cT8bYXV3kifnb6IEwvAXTlQO0JpXfi2h05bhuA8qpN1xxASTTzku
         jFF5lKMpFrTplZKWjFG31joB/xRxLDgStXfO7gCNlL4Mkw6DjIQfe2IWIUm1D/F2o/XZ
         t2YQ6KpJfrnHBur11XzzIvQ5q7WJ9IAeRGE6Ot7XU5gngoXXkcSDiaHy29x6NlyXm6I3
         yT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252613; x=1796857413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
        b=cwsWR7n1hs0W/EAuzF1tM8pWRnFbPsO3wORdvWde4XtEle/Fa4HXzveholHgc9vmBS
         5JyD5sWKzMn8YK2AyezwOvpcDpRWboA+Oow0AIcg6JORyHIsst+j53dlIvmFBx/UXAci
         D7kxfcCZcTRoyGgP7JvWPKg5Gn3f8F7AMGTr3c8sEQL/Lyvk6JTCOfYTwFijFKSn2WEF
         1ustSeDGnfw1KG0QvViEMXFEr7aecapnFnyeLEmQM9Xv2WvtYSpmbAcgaQuu9Web5HGs
         JCpCTkFkLbXb0PcDxaUpDpvEFtx/jdGfGK32Had9h5KlkcZPfv2i0+fuOnCjHltZKqIj
         3wFw==
X-Forwarded-Encrypted: i=1; AL+hErHBdO7DsEEp7mpVRHApwcPxbk9D5N1oeKqOZC2ybdVPQphHtgzYgYWXtNBv8kAV0r95zxuPhBcIlEC5cg57@vger.kernel.org
X-Gm-Message-State: APuU4Z9uVGUyPAcVuXtizGzSIEJpVbFDS6oO2fWiHHw0LXu/ZTm0R3FB
	5t1TymaM0AuatTqpOqPRl1wrjjBymNZxyBfyZeDfYRBV5QgjJ8PLtB5I
X-Gm-Gg: AZFdTZfsOoo19rpkrYvRkTFNcX99Jaoum6qeiwivBPQW3h1IP/+vLpBVAwvl658+SC8
	qU2Tg6TFCPzIUraQ6vtFBaA7cmGNn/mSu96CU+055aQH3/dJ4Vj708xmvHiv1vVzKoDKkU5+ulE
	JF0BY1qK/5baHwviTTgrJUk6vCepsQGJyr/byhr3zUGeo1A2XgO8edvzI2AsteFSyiN4d/s6Vo9
	bTMicpY1Uzvpwa2NkfVwIipRFffgGK8qhpK6j6JfYjEiyw2ZbycseVEkgjvnmnXbHt1cJpRTFkv
	Mpip3BXqVCnvCTV0wIPV/aK01ojnaVRCsovkVB6Kjz57xpF9b4Qar2JfFIvWefIALbjDKMq6254
	Yn5CjUCnJQ8K0KZ2oZ1eOmmGzNPD2U1awmEpntSSZ5Fv0EqQFgoe3en3QMEc1q4s4JT9ekJxuHT
	T93kXoe2+F66YMczr/fiP2E6io75VrTrqkQHiN3TNmoU8u5iDcDOSok0xMzs+P7J5FDLhuEyElI
	b39D1M8N7sjQxwaa8jwCFkpXJ5AJE5H6bB0tJvNliBQSGrRqgdIHe0Iys0SRUTsQ7TI+3PMfxGY
	Orb0iVY1V5oKpvvfaDYZATZVjurmHHqxkBQjkxmg
X-Received: by 2002:a5d:64c9:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4aec8ff24c1mr71678840f8f.49.1796252613418;
        Wed, 02 Dec 2026 15:03:33 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:32 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 4/5] media: ccs: Make the source pad format follow the crop rectangle
Date: Thu,  3 Dec 2026 00:03:01 +0100
Message-ID: <0f9570f5b67395eb24bac5cb8958a21ed4ceb482.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The size of the format on the source pad of the pixel array, and on the
source pad of the sub-device that is the source of the CSI-2 bus, is that
of the crop rectangle on the same pad: the analogue crop of the pixel
array and the digital crop at the end of the pipeline, respectively. The
format was only initialised from the pixel array size or the compose
rectangle and never updated when the crop was set, so after setting such a
crop the format did not match what the sensor outputs.

As the format of a source pad can not be set from user space, and the
format of the sink pad it is linked to has to match it, link validation
fails with -EPIPE for any crop other than the full area.

Update the size of the format when the crop is set. As the size of the
pixel array format is then no longer its native size, use the native size
as the bounds for its crop.

Fixes: d8bca3ed1d70 ("media: ccs: Use sub-device active state")
Cc: stable@vger.kernel.org
Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index a4af27de5..acea07d90 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -2541,6 +2541,14 @@ static int ccs_sel_supported(struct v4l2_subdev *subdev,
 	}
 }
 
+static void ccs_get_native_size(struct ccs_subdev *ssd, struct v4l2_rect *r)
+{
+	r->top = 0;
+	r->left = 0;
+	r->width = CCS_LIM(ssd->sensor, X_ADDR_MAX) + 1;
+	r->height = CCS_LIM(ssd->sensor, Y_ADDR_MAX) + 1;
+}
+
 static int ccs_set_crop(struct v4l2_subdev *subdev,
 			const struct v4l2_subdev_client_info *ci,
 			struct v4l2_subdev_state *sd_state,
@@ -2556,7 +2564,9 @@ static int ccs_set_crop(struct v4l2_subdev *subdev,
 	comp = v4l2_subdev_state_get_compose(sd_state, ssd->sink_pad,
 					     CCS_STREAM_PIXEL);
 
-	if (sel->pad == ssd->sink_pad) {
+	if (ssd == sensor->pixel_array) {
+		ccs_get_native_size(ssd, &src_size);
+	} else if (sel->pad == ssd->sink_pad) {
 		struct v4l2_mbus_framefmt *mfmt =
 			v4l2_subdev_state_get_format(sd_state, sel->pad);
 
@@ -2579,20 +2589,21 @@ static int ccs_set_crop(struct v4l2_subdev *subdev,
 
 	*crop = sel->r;
 
-	if (ssd != sensor->pixel_array && sel->pad == CCS_PAD_SINK)
+	if (sel->pad == ssd->source_pad) {
+		struct v4l2_mbus_framefmt *fmt =
+			v4l2_subdev_state_get_format(sd_state, sel->pad,
+						     CCS_STREAM_PIXEL);
+
+		/* The size of the source pad format is that of the crop. */
+		fmt->width = crop->width;
+		fmt->height = crop->height;
+	} else {
 		ccs_propagate(subdev, sd_state, V4L2_SEL_TGT_CROP);
+	}
 
 	return 0;
 }
 
-static void ccs_get_native_size(struct ccs_subdev *ssd, struct v4l2_rect *r)
-{
-	r->top = 0;
-	r->left = 0;
-	r->width = CCS_LIM(ssd->sensor, X_ADDR_MAX) + 1;
-	r->height = CCS_LIM(ssd->sensor, Y_ADDR_MAX) + 1;
-}
-
 static int ccs_get_selection(struct v4l2_subdev *subdev,
 			     const struct v4l2_subdev_client_info *ci,
 			     struct v4l2_subdev_state *sd_state,
-- 
2.56.1

