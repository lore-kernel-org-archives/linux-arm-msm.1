Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252613;
	b=gJ9nHxCv15PNh0mJFkPsh0ZCdg6NLMI38LULbtebd/pgXmtLzLNZO/ghItsjOsb8k3Zr
	 S9vflocfG4Tt1KIiD3Uaj5cYP0By6Hvz2k4YMsqA0deqRCcyKhLctYmh3RF+bbAZ6qrNB
	 rbyljVWf27tjwLRbNl0H5tb+tXhzvIohCdyAYnd4xHMsPgSbC/POTj8nx+Sgf1YT2orB/
	 uTQQs1OoqYEmqS39jMdmHqblwBWDRrfeBA6JWxMuIWXyIj4wlzCd4xDjc1A5aaTqdrKWq
	 vKQ9GrhnPB6ExZzHjEYY6UfkBYe7Pp4Vg4/IEy5tqwNpn5XNTewWO45SdmTcoZNpfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
	b=EQf5Agb5lmyoojkGqLwhBJhK6coAJIDpJ2+OdUB63pZEWSycCB9m0zmJJj+fH2IC1azD
	 /J5EzAjnDtnNVAqreqW+uWRv1BEUoMsvJJtlWYkKhBW+2Nf2KPHj1z5S4LJi6M/61pXVS
	 vTXB2Iju7Bt+YbSKQXPbD+/An39TjmQfWU1kEk+5Tsv9MbbFPbsDCOz59VW9wlgDMQ+lq
	 0dSJ9rmt6evR//3BMwusQmOvX4F0jZb4ycOruYwUyqM5igmbsRtYhm02g87fGUq4ZFLkV
	 Wm2ikQQID7grPRqhUeORGDUQn5YTev+EDYhorxqU9y+Y1WCNdXqoQFe+OXfrOd82A4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C27606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C27606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so12615945f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252612; x=1796857412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=JidamSwUw772kmTr10ZjW9ksikTNlLW/mka9GINWlPL2+Y1t5tjojtFCh810lUsrBm
         yvC/nJfWn3rNlg9JRWiJmZ6/sI8MoV0gJqa06nPaTPCKjyaj6rGrhtbt/o8QoXwpZqav
         zCIdhLQWmEM9/clc9Oyc0svB4OpdrA0hdUrW2pQDuPCK/rUbkUByrgW0n0/mvbqs0KmJ
         fr/y04Xuf6tyhkfBT7XgSxVpRTENMGS5rD/ri8B4SiOhtYiwXGjBp206BSY/hCU3YI5c
         5SyX1F7cN8ZF2548DOe2zyhc3SaiAr1+N1ePronRXCGEHjOpa7+N/FSwMFDN2UEVzkvR
         6skg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252612; x=1796857412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=duOGgdwtbHEtdRTWrA4Dfi3pjEbTfaJootJOODyjlzAIK8Tdu2idwBoYXU2GgNx8RW
         hqecuRrhhR8vZ+16K3ChzfaMyoN1HLdhUz2imzDDaEksc/1ddS80KCRMK753Zfxdf1e1
         64nytd3+xW1+HyBhy1dFpWeDmZblC5v9h+nNAIxtWeDS4jjLSYmEJfnD2duQAEEI5HT6
         LvRmSqv8sjiS0ygOUZfoEUb2aaFXz3TD+IbPsQ4tfbJWacCp3b6LTbk/yv8A1YZDpMIS
         co/e6dQnKqOh9rnbWt0JALErQ8y1FAI1+1BUo6tyBWwlMtbjhkpTduV2yv7gf5pPl+A2
         M5ng==
X-Forwarded-Encrypted: i=1; AL+hErFCj6318Nm07a5CgwmScuBVnU2fwcsSHvFjcc1CqV6XyosNGeoEKFhIdlBcN65f32h/hsgeEeJQlHVZaF7d@vger.kernel.org
X-Gm-Message-State: APuU4Z/V9Jm9tPpbCV8RnQpW3DD7Z89GmouLSGeWvMNZJoaRQc2IscSn
	WPdz7kTUpR1jsc9ge2mMsUFK46RDM7Xsf9axnI02fDsvP/+eQD3a9M5u
X-Gm-Gg: AZFdTZe585wX47xWfRKAimpXN9zaEtRtDek8ZLzsiIlNPnB2kGgZnocS0nNgP5OcRXY
	g9Uu8iycvLSV7hWNwtY6RY9NTKDSO0Z6aoOoehCjCgtiYCXxvgshfH3FiT1bFHy0h5NdV2qkO47
	kY1VjV+659ii6zr/Nonw6N6HIccBIrjQWatazOfvd1XhNNuuC2k2+pczQym4hmuvC7ncTPn3HEt
	1qw+e2s2vU3rTb2iWHfEvcHBaTbhxDZVblDYQiE+GLty6BnBiYnI2syfjG2l8p7kR2qL1P4fL44
	OUqkyElRoU+KNKgFrdFR9nPr517ZgPK9iiUGQmDa+9sOzFbRddmg0s0FG10i6glYNXQ4W1nWx33
	4tVWqTfcNgpTcax8lAwO8qzwnyfEOoifiMy6HL977EaKf7I2Sb/rOCE/VXVBbg2+lOC730vt2YL
	bE8A+CeLRUuCbvXyQkM/H/qCKM8Wfh2mHMmXdJP1YTuaKGItJzKwtocOZGsvqJaX3Gxsutpuqe+
	mMtj9heaX9NGGlXtDZ4Ts9jdJJihX2mwBQyNBdXhuNn8KVYmaDSBNFfkLGhpF1iOeb0vZys5EqD
	jr8MlawY2CUj5kHg+zRVjihTNHtdp+J2QUY9H99RgDa3rDUYUwOy9LETbYd7Zw==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr63497820f8f.23.1796252611894;
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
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
Subject: [PATCH v2 3/5] media: ccs: Store the format set on a sink pad
Date: Thu,  3 Dec 2026 00:03:00 +0100
Message-ID: <affa20f865cd641d8fb38a72762594360f487ab3.1796251498.git.morf3089@gmail.com>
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

Setting the format on the sink pad of the binner or the scaler only
updated the crop and compose rectangles of the sub-device and its source
pad, the format itself was never stored in the sub-device state. Reading
the format back returned the one set up by ccs_init_state(), i.e. the
size of the pixel array, and the selection rectangles, which depend on
the size of the sink pad format, were bounded by it.

Link validation then fails with -EPIPE for any readout mode that does not
output the full pixel array: the scaler's sink pad format is the pixel
array size whereas the binner's source pad format is the binned size, and
there is no way to make the two match from user space since setting the
sink format has no effect.

Before the sub-device active state was used, the active sink format was
stored in struct ccs_subdev (sink_fmt) in ccs_set_format(). The switch to
the sub-device state dropped storing it. Store it in the state again.

Fixes: d8bca3ed1d70 ("media: ccs: Use sub-device active state")
Cc: stable@vger.kernel.org
Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index 1cc435085..a4af27de5 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -2275,6 +2275,9 @@ static int ccs_set_format(struct v4l2_subdev *subdev,
 		      CCS_LIM(sensor, MIN_Y_OUTPUT_SIZE),
 		      CCS_LIM(sensor, MAX_Y_OUTPUT_SIZE));
 
+	*v4l2_subdev_state_get_format(sd_state, ssd->sink_pad,
+				      CCS_STREAM_PIXEL) = fmt->format;
+
 	crop = v4l2_subdev_state_get_crop(sd_state, ssd->sink_pad,
 					  CCS_STREAM_PIXEL);
 
-- 
2.56.1

