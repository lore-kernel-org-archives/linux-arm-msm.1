Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428325;
	b=Rv28yKwl02fuQTt9S4vfB8H8PZDDbNq/OLc2ym1LQuaKOkJv3ICIuZXLWGwFSkYkvm10
	 UiFQ4bau0o7olG8brUnDts6IJkQTfln76eO1YXecoyB0L/k4FrPpijS7bO9e5t0VCB0rF
	 NCUCn61noyb62F8Njtiv+Yw7gyobH/jAK/Wc5MzQTk1KbnkVnwaj59yvxtc4GytPFyxhT
	 zpuSVpWZy8WitbsTLcwfE4GyOtfZcFxwsE/CPwt14kKQNv3bOqTGBVKz2zr5fkTZ9/pgV
	 GCdYQPYf9cOS7OjreQwemJM6xM605sQT/4O8zaDEwZPMoSoQ7wUme+KmC4AY22MuajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
	b=kfwxIvSwC8ejwSSn17ZpWzVQXdG9H4FaownwCl+EDJSx7GNVe7IsDS/c8zec7NQPAQhV
	 p+6r/NppAOG0DMCUx6zH5l5aH1WUlCpadvHQ1BUgxsweXlhDuiLEA1Pl4gSB2cp4xpK5W
	 kzkD4XoXcBaTuqdwaEeIiq4Xs8Ie40ZebHYl5bNdKYtA/b41nCtUdhTHK9QvWF7OQ8eeC
	 9nHSG3O3HaGuE3lfRIYR52rAclR0q7ccqrV54q+j19oGHp5AJ/BsZdXtm1AEumnbd3S8X
	 /vnptgOWjFTm5kQdcdmTiKLJRORmvnHphEq4VJiRPXVLeHMNr3/VbTj35gF07r9ugvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F20606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F20606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso1446072eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428324; x=1797033124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=h7gnESaHuAFrMLckHovgRhG/bKXlmVmDK2HVWTp3fiBh5fZzLE8hM3TQ4eK73gxpWj
         Gp+Mt5wbQpXjyUfWL6stJAywqu6XZjRMZ/kZZbJSjqmirrLg7GhL9tw8+19G6yyWh/Qx
         lDPeZFJErHLggWKPK/g7xBjYOlHpcPqlpLcx2tjARwPiBmAUtP5vV9vvNH1CqJrsATDk
         fEEEeiAi5hzBwT/4nT+ShO5nWciNrUXTlUBhgHGtgvxhUxk4jG+erjDKzZlqdrMijE5f
         A9NovyqF93KiED4NmJIiay6GYJ+S2Nghk4y7PzyvXtkl/nusk+auuyH+GchWjHBvoPXX
         OjaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428324; x=1797033124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=S4VcBSUnGrKr7ybz1YUp11M9oHMdY2rDHgi5b00121X/CbXgG1SqlUwsux7al9vifu
         HqvWZqjAQ7ZRSZf+6Zs6fXt5H9+zAFiN1ZplHXla47hu/6wAftAAxYy4NJJi0SwQ46EJ
         v+gpypL1FQevvcWF7O52wEzY7id4H1m3LcOxclHIg5qQiVzFjIaTVKWWy7KDjL5akIE6
         0+Ho2n5EkDIDga5ZwTqNBCGjL75fcCMgUK7XI48MSKG+WqWBn14tbeQ+BPRmT65f2/QH
         NkTFwg4IHVKyHvcGcxNyv9BvrS2Hl5vCNnC5VuclH9cD852wgk6K7zqf7aHR+EhE/Uul
         W/wQ==
X-Forwarded-Encrypted: i=1; AL+hErH8jK4TRN/Fe4QUO608YkB9B1cnHkadohtwACm7+YbkQw5cZWUwBqrobjBZmbKdgrQq+9Ll1J35CK0WkjB9@vger.kernel.org
X-Gm-Message-State: AB4q+uFHufUgt8K876Vzcsi7Tuxgy49r/Oim6+5WJ7pckcith1SO8t84
	6y/Fc+dGr51cqPfCbz7RI2XqZCkmhgaVjgciKPeHZe86+UUgF+xhZQzG
X-Gm-Gg: AZFdTZdqftNES3BxMyB2P8Oy2xfGJtf8hNMokhIbbQHOiWE5cyQClpi6bVEuENbsQx1
	dMjQqM38O7f0wmFT5OzKZcVLTZjeo4Q8/I/Bm/sHdqWaK9r/hwR00HynnE+kFudEoQCucPMfZcj
	6Pdty6T6ZjFlyGCdFIjHU6Omz9t+2L1G8SGxkVtANMBsUPaFvHDJSKfb3VBLIqS7pDd3o4hAdKc
	yM2I2tMHUiIZPmR1jXnkUhOcTaalUk875NmXGJGpS+FmWvqwOU33CWYQamwcZ269zogDlkFHZM9
	8pji1XnJRSONbu6B4NGafY6JPnod/gqsfZP6cWAtutO6W9z/2tN9JqMZqU6U0kr+kwOdHALKKZx
	p8hvRa4d9N0MqnewcM8RxcYXz9FdRBAVeNoxNvVwL/QQEmwzo7e+Lp7bWwOFf27xlH/3cSpjf20
	tafENPJje5KyrmCPiYK4798TIWUCW2qsm4aqvZDyKgoRd5T4y8kpznTCYm5ZWoOpelX+I/Jf/ey
	q0GyiXIUcPezFQkhawBotFwP+8hnluUSfm1txhxm73iDrw9v7XoFrXMO8bmosifVu7BJ9rX7h2I
	zSGw2HVde6LXWcr2C08QGavhPsCQQ5grKosZZAN9VdNgNSSFAmwqGumezgcLz249TU0JPWBnp0x
	7Tueb1A==
X-Received: by 2002:a05:7301:f2e:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38742a0b7ebmr5627226eec.0.1796428323906;
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm11499796eec.15.2026.12.04.15.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Kel Modderman <kelvmod@gmail.com>,
	Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: venus: Skip the IOVA reservation when the range is already reserved
Date: Sat,  5 Dec 2026 09:51:39 +1000
Message-ID: <20261204235141.1264368-3-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204235141.1264368-1-kelvmod@gmail.com>
References: <20261204235141.1264368-1-kelvmod@gmail.com>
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

venus_reserve_iova_region() has the same problem as Iris: when the
device tree already reserves IOVA 0 to 0x25800000 for the video codec
with an "iommu-addresses" reserved-memory node, dma_iova_try_alloc()
can't get the range and the probe fails with -ENOMEM.

Skip the reservation when an IOMMU_RESV_RESERVED region already covers
it, as for Iris.

Claude Code (Claude Opus 5.5) wrote this change and its changelog
together with the Iris one. It is compile-tested only.

Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
Cc: stable@vger.kernel.org
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index 7087af32060..07d216e8c05 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -7,6 +7,7 @@
 #include <linux/interconnect.h>
 #include <linux/io.h>
 #include <linux/ioctl.h>
+#include <linux/iommu.h>
 #include <linux/delay.h>
 #include <linux/devcoredump.h>
 #include <linux/list.h>
@@ -385,6 +386,26 @@ static void venus_unreserve_iova_region(struct device *dev, struct dma_iova_stat
 		dma_iova_free(dev, &state[i]);
 }
 
+static bool venus_iova_region_reserved(struct device *dev, unsigned long start,
+				       unsigned long size)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	bool reserved = false;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	list_for_each_entry(region, &resv_regions, list) {
+		if (region->type == IOMMU_RESV_RESERVED && region->start <= start &&
+		    region->start + region->length >= start + size) {
+			reserved = true;
+			break;
+		}
+	}
+	iommu_put_resv_regions(dev, &resv_regions);
+
+	return reserved;
+}
+
 static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state **iova_state,
 				     unsigned long start, unsigned long size)
 {
@@ -398,6 +419,11 @@ static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state *
 	if (!state)
 		return ret;
 
+	if (venus_iova_region_reserved(dev, start, size)) {
+		*iova_state = state;
+		return 0;
+	}
+
 	end = start + size;
 	rem = end - max(start, PAGE_SIZE);
 	dev->bus_dma_limit = end - 1;
-- 
2.55.0

