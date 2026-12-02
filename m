Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252610;
	b=dYYlKtkDc9SAxWWnhmzs0EfvOpB3g4ryMmMfe1jEadpnxMQCZaeatWn3ik/GF2Pktl8j
	 acwc81h6ehsxgMrc+RkHX4yTQ8/oOdAaeQejCla+IIc202+MZToL3h8AVVDi5jxc86RuV
	 qVC93PNHdifYEDtsUs1OoHipCyeuRAfSi3I0cJc25OyaGOanIWE4G32nBlCV6MIZ4BwD+
	 xm9ObkrXoI2hg3RXv1uh7VBOp7i2rjqOWPlN/vPVw8VgX7W5dJ8aoEapiMCNgYkfhu/o9
	 Fso4QTCTh6maQCyuU5ePLzc/EZRkWIIwfEN5AnKxIif+GQaAip37BZz9Z2aWmgndL/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qt6FpgVhtq8bWY4WaFvek0WId5PZ3GtllPvitMx419E=;
	b=eHGOVYdqTc8k5qYm0RKqnzde27PQ3CdPUK279Rgbf+Jo4CPYPzHxtJXFgKSmmeX4QfVl
	 9SGFXQ0u2L29gKCAluOzXahUvzZiPZk3iYOLPwqkt7nSZ9ki7wqj3oYKk0D4g5WFmllCn
	 9Kdg9D64E7Zr1m21Uei28x81GKDIm30Ul69deuSKiDyqtruG+uWHC9Jq3hx1q3TSm8xPA
	 8YhzLVQ0dmZqW2EDdRpYIITxvR44ZaQuyCyq0CJTDJSRWbGAnPvD53wUc/maPghvMPUyq
	 i8fRJe4TwOhTOjZD5HTKhsKiP4OfMHn3SrV+fgh3S3B01fAhBbGkDNhrwdEQCgq3xIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWx4CeQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457C4606A689
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457C4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWx4CeQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso185129f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252609; x=1796857409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qt6FpgVhtq8bWY4WaFvek0WId5PZ3GtllPvitMx419E=;
        b=RnWx4CeQQIrJJ8biiei3cF4Cb6HeAiOqwdvURFOshL/36q7khLRlr1v6f0BVZHqflT
         OilQ+dh9x29vRD4QgSqimX7ly+n79P8Nz7Z3+Q8JJJ3wQgRS3x/GAUzmMJZVJrk0StRI
         e4vnOMHaIa7nRvf2C9kSFsxa65Pl+BRRvcqHkHZrH50v7JdSHlR5EHWRW1jDUIvBIlf+
         lSKK7QA8xsTQ1yLZzlnDl1qJXjXPIz28s3hrHa4BR7uVfGvBwFzpi6iMiBrh0aZcWpQR
         wel5/QAsJxNvgBRZ+CaNfoQ9ixT1nQyaWX1LwnLSSLH7mXMT02GVZJo5bIHjk/mUKns7
         Z1tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252609; x=1796857409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qt6FpgVhtq8bWY4WaFvek0WId5PZ3GtllPvitMx419E=;
        b=oWNIJtiVNPwKLeTGg82Uy8T6vNZcK2K2/cKc31D9r2whMBxZ2bN75/ryApdCw8pOUN
         cFQI6BKtaV8VwgQXzi3P7e57d8H8iRPDyB6x0/33aYPfe+Oz7fqjVvudy0mZo+n70qTT
         J6joqJ38zNsCPndrIJFiPLInY0YoSQ2ZqZXr+ocZONHXifBQ02F7Mz0HQfJ3EaiH26Ty
         v4X4vg2QcB4gJagZp7Tjlq1Z2fWITYIyyDwSohaNIWAGo5VXobLUCYBOgHcsuLwnzJVb
         opaW003+kuPsJSjNEw/U8hagCZB3ZxNk8iNC7/FEkgaWMTuOZvGsuZxGK7NShF7RBBlN
         RJ2A==
X-Forwarded-Encrypted: i=1; AL+hErEGHNONdfamQwM/zbDP0Xnoa777Ukm5iODj29O2+0Pb+eF/QphkSh2pKvyDIcY3M4nmQqewiRHrFOSbTbHB@vger.kernel.org
X-Gm-Message-State: APuU4Z+my3POAm0cqzOOMIVFWKeUfE7Sq+Jx1PBfPskD5hAekZQPRjdV
	hTa3qkF5nNeEaTSd+q5niFra4kUSTc2NXjs9P75X5omGvmXfaUZIGQrF
X-Gm-Gg: AZFdTZe0IU2OGjo9RsEJUcmgIbpO/WrRlpZ2/THSboeov2kpWLMqwhXah8AICyqpPCP
	Y8l7tmS9f9IGmKOi7jRPHICwUAwa9X46H11PMk3qEKnDXiT0uZIi7Lkiy9np5kYjT2/rHB6D9ah
	MCDR78ZTkgwTMSlgj9yXVvJrtSXH6hrrQ+A7vkvOgpRfBYKjYALFvilNEB3daxyheWZK4Kcuuxc
	o98pNWLyQiZ5KClyVRVRiRbPdrCxLOqpCaGC+A3z5F9dU7R3Y1sitsv3ZVJEVf/KV48yia0MW/C
	/HvzWrMdLJ3aTzaV7/Mk095YhJHLe5kqpzGTT3a6Tkohcf7//CI8IUdH40KNNEJ0dWSZKnuQqsk
	40AHCl1ALEMAGgY7Ej1f2gjigG19CogaN6b86eCeTJPKq/Ep9ZOtBTgOterOikaoIISaOMaFyLa
	boOrPVGXTbuFovMRzOxOEhIXQq7G6rQlriGGWf5CKw5p7RdSedN9m3oy3fAZcc1sLMfUsX+acpw
	jNx9dUu2PgR3lnl90p3/pEbFbgHLL18qSEFWZMy7omTj+EeHP+dqjeiPj9l0GMh79eiwmUykXhb
	2QaEKu2kOfmYDt4U6YLLaSDvVXDEXZYTn1nfqBUt
X-Received: by 2002:a5d:5955:0:b0:493:72f7:1d5b with SMTP id ffacd0b85a97d-4cf4c994b17mr220536f8f.29.1796252608615;
        Wed, 02 Dec 2026 15:03:28 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:28 -0800 (PST)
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
Subject: [PATCH v2 1/5] media: qcom: camss: Don't stream sub-devices upstream of the sensor
Date: Thu,  3 Dec 2026 00:02:58 +0100
Message-ID: <26622f24a0976cffcba708f78dff43c5e733554c.1796251498.git.morf3089@gmail.com>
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

video_start_streaming() and video_stop_streaming() walk the media
pipeline from the video node upstream and call s_stream on every
sub-device they find, including every sub-device behind the one that is
linked to the CSIPHY. That is fine for a sensor that is a single
sub-device, but a sensor that consists of several sub-devices gets
s_stream called on each of them, not just on the one that is linked to
the CSIPHY.

The MIPI CCS driver is such a sensor: it exposes a pixel array, a binner
and a scaler sub-device, and the scaler (or the binner when there is no
scaler) is the one linked to the CSIPHY. Streaming is started by that
sub-device and covers the whole sensor. Calling s_stream also on the
binner and on the pixel array is at best redundant and, as the CCS
enable_streams operation only accepts the sensor's source pad, makes the
pixel array fail with -EINVAL, so streaming cannot be started.

This is not specific to CCS. Other drivers that have a sensor on one end
of a pipeline, e.g. ipu3-cio2, rkisp1, ti-cal, ipu6 and rcar-vin, start
only the sub-device that is directly connected to them and leave
propagating the start request upstream to that sub-device.

Do the same in CAMSS: after the first sub-device that is not part of CAMSS
(i.e. the one that was bound by the async notifier, which is the one whose
host private data points to the CSIPHY), stop walking the pipeline.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 0852eb6f1..93fb9b933 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -284,6 +284,14 @@ static int video_start_streaming(struct vb2_queue *q, unsigned int count)
 		ret = v4l2_subdev_call(subdev, video, s_stream, 1);
 		if (ret < 0 && ret != -ENOIOCTLCMD)
 			goto error;
+
+		/*
+		 * Only the sub-device bound to CAMSS has host private data set
+		 * (to the CSIPHY). It is responsible for starting whatever is
+		 * upstream of it, e.g. the other sub-devices of a CCS sensor.
+		 */
+		if (v4l2_get_subdev_hostdata(subdev))
+			break;
 	}
 
 	return 0;
@@ -325,6 +333,9 @@ static void video_stop_streaming(struct vb2_queue *q)
 			dev_err(video->camss->dev, "Video pipeline stop failed: %d\n", ret);
 			return;
 		}
+
+		if (v4l2_get_subdev_hostdata(subdev))
+			break;
 	}
 
 	video_device_pipeline_stop(vdev);
-- 
2.56.1

