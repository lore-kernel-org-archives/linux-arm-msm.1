Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252612;
	b=PpAGs/5DZ1TDL43zPXJ4IvLOXAPDDa/eB8u7IkNskqUz7jABhd4NzbY2ZSbVDXGYRt4x
	 FJMgy2WjnE7wRCoyZ6p4sit5oCTaSxwK6nW/gaSYUzpPktWSSkNC/+NgS1YHaj3qDC+c9
	 v4li8emJib5/72Y5AHX9bA3CMqeixq6L91SDGzNknNqhZDai91Xb/TjfJ+imoZ9vFrQeO
	 WXy4GdTTC8MqLnNk9EDzl3Or5qz5OH0CLb7DZ2TY00JIG4o0xeCjqWCW3vsR8ZJn99mol
	 8vhvE0sqBC59TACY6GsD7GbzUmdxTWdUZLPehgGQe7sIigmJ3u0ZKOb45YANEjyCV9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
	b=TGRhMhG3+UUo/48VPAK1MZL+dNR0lQPnLihZUJntsP+LCrZeuNh0eOykvs/Hh1qfTIMQ
	 jxjq9w3IRMSJH9L3qWFeAlAPTiEtvsoZ0WPLhuSNf7O14WrtsIxNVZyoQW/2YBGqUtfTr
	 3ohnuaWiDbBDfrbDkmkUUqzSQB5dCx286/EM2QNeKQQaHk7T/z+Pv+mr0YpO2AJiCe7yC
	 v6Ltb5a7xQag88izFK9mzrGCx46zjNxWyLkzVmzgIQCSe07KFwCLvJ4MNYn1VhzhYTJLI
	 EAoIOjKOlHk6zmvVYr3fWmLl+Iaqr/NoHVN/J1M9HGRr7YwnLih1xv1/JjM+mpyi5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1424606A68F
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1424606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2676224f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252610; x=1796857410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=lczwm7SuXNadfUdelGgzz+VCkBdL0jHgTH5NKAm5/9NKdvvjxS2+T6E4epHt2IRLPh
         iRFFAcKMtyVB6hY4MGLIw5itTN/I8jIc1xFWr3onrMUfi3en/fYueEeHu6aREZtgRNeb
         1c0xhBWnWykCscbl+cu47zinBynhjqJ1awcYAE0ICGaFlbGcAd+EaNerEPVIrRKX7Hr3
         9YLjRtSx0CFLUNvcWSb0b5R+jMvc7K7pRqhrEXCishLuot4kkFPV6V6wgw08vtyI6EMY
         ntOHbQnlRnsExuItRyj6sCYqIWfMLJp8FG/TlsyJgvaYIOUA3w2xM+1ExNo3kvgA+78d
         PG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252610; x=1796857410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=yZftrKawWivYSrVNLHi74Z7TnhAxl5hsvwnXI7u0AI22dboWm/1Y1v2dXnKFsf/vTC
         XJ6gEaA89eMMiS8Wyf38LuxoOcQE/Ie52zG7MqpVioXQTfYB3pJAb4TEE1bhDieKuTBi
         Ig/298c0j4ndYGjGQQBPSb31eJqXcGSsx7n4LcU7z6g9XaFL77OXoDEyf3C1geL7KPJZ
         C4TAwfhDITIqgyck0oJ1X0TIgFbyiM9H93w/buGixzhX54gAQhzQyWpn3pSPcSvcQeGY
         yZWUcrvA6MfZd2nki1IJ9hg+Ea6VL9Ti67Juse8RuYwkZNFJGrGe63nwjSblhlC3H821
         KRqQ==
X-Forwarded-Encrypted: i=1; AL+hErEJKIsjFCidrFiiQddcX+x/IyAcJcc3/2c4FMo9Sfbobj2aCpTwTpERgcOzoxRAlqMVRZD5cZKQjZIRGelF@vger.kernel.org
X-Gm-Message-State: APuU4Z/c0Y6x0vgfmSdIDiQ5RaOx3xaXGGNcBd0fy2rDVKKTRpFTsz3L
	hhrP7ONaQ8tFTXVrUEX8CKKDuTTgWjMlaeFW7JOakPQviXp/e2wImyC9
X-Gm-Gg: AZFdTZf25dM23c4KWS2I6Wwn/Uh1KB/vfDOPNTFqOfxtYsIFOG7XTOcSV9MBq2SG+w2
	5pN7mBINEQvqNBalFlHXZyj+Pnj2ZoXHnj9D2Sp1SCagR4ItxlSB0AS3CEglW306OIIw1JDbqH2
	w6mjykxHOn+CcBY5SeyKRjkzQ5hfJ0kSJb021TExFthSl8CTpn9qQbnJi5fI2d4+ySoDpDricwl
	nDK0tljeDH+3bO/6VfFf3bl0aDhd7XSvyl/Oj75JphKp3kCPWI4QyV1hjTvKIX7zGOe4JPJLWvz
	5P0ud/gFm9Yp+3RiQinKOppzDiRgdyPjfQ1/4b7K7cjuH1OZOuB5J12LcV5D+zbhVxe/vNNzzhk
	ihzLi8dpOMK8AkN7R8MoUdokl4bRPk5T2nXWF2QrGsr9uYT6TBvrGqqfs5GLalQ3vxUR1fPiARn
	YIB1m6XQ7m/oc3i4xHQQhqmgTcrqfrrMmqEDZpAIM8XQTiN++h1cBX1d8rZ7dsB99nUiOXzSeVC
	gRWTVrjbnbdHJAdO6J2UrfvmUA1RTtLHHa3SJ7RvMENsppzQP4h0QCOT5i2mlj6vFiOSUhRba1+
	nnA8I6nTcewZFU1HvOUoX9MXkR53crfqvmDI/0WoT/0rPy+zJyaXRd1aJbI6PQ==
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4abb47b0f64mr95538215f8f.37.1796252610257;
        Wed, 02 Dec 2026 15:03:30 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:29 -0800 (PST)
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
Subject: [PATCH v2 2/5] media: qcom: camss: Look up link frequency from the sub-device on the CSI-2 link
Date: Thu,  3 Dec 2026 00:02:59 +0100
Message-ID: <5d19d927b932406078059b4365a796e1c49f141c.1796251498.git.morf3089@gmail.com>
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

camss_find_sensor_pad() returns the pad of the first sub-device found
upstream of the CSIPHY that has the MEDIA_ENT_F_CAM_SENSOR function. This
is the pixel array for a sensor that consists of several sub-devices, such
as a MIPI CCS one, and the link frequency and the pixel rate are then
looked up from the controls of the pixel array.

The pixel array does not have a link frequency control, and the pixel rate
it has is the rate at which pixels are read out from the array, not the
one on the CSI-2 bus. The link frequency used for the CSIPHY clock and
the settle count and the pixel clock used for the VFE clock rate are then
derived from the wrong rate. On Sony IMX376 that is 800 MHz instead of
400 MHz at a 500 MHz link frequency, and the kernel warns:

  v4l2_get_link_freq_ctrl: Link frequency estimated using pixel rate:
  result might be inaccurate

The controls describing the CSI-2 bus (V4L2_CID_LINK_FREQ and the CSI-2
V4L2_CID_PIXEL_RATE) are those of the sub-device that transmits on the
bus, i.e. the one that CAMSS has bound. Return the pad of that sub-device
instead, as the other CSI-2 receiver drivers do.

For a sensor consisting of a single sub-device the result is the same.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/platform/qcom/camss/camss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index c54185c93..cf86bf04d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4513,6 +4513,10 @@ void camss_disable_clocks(int nclocks, struct camss_clock *clock)
  * camss_find_sensor_pad - Find the media pad via which the sensor is linked
  * @entity: Media entity to start searching from
  *
+ * The sensor pad is the source pad of the sub-device bound to CAMSS, i.e. the
+ * one that transmits on the CSI-2 bus. For a sensor made of several sub-devices
+ * this is not necessarily the pad of the pixel array.
+ *
  * Return a pointer to sensor media pad or NULL if not found
  */
 struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
@@ -4530,7 +4534,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
 
 		entity = pad->entity;
 
-		if (entity->function == MEDIA_ENT_F_CAM_SENSOR)
+		if (v4l2_get_subdev_hostdata(media_entity_to_v4l2_subdev(entity)))
 			return pad;
 	}
 }
-- 
2.56.1

