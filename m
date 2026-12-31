Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749083;
	b=myIqDwTy6PxCg3/KNHSBOzvvCUiafeoXFFGf3K1ji6mVvmyjewkLKLD92hqH1s8VtmPm
	 vRgWdhcZzK6wWhkkyqJd6T8UXhAHy6QOoOHZ8UV/8N7SxJBIjOZl6fkSPyT5zAmjq2bMI
	 e6n6rlYb2Cr7Jw4xqrSRDk+APCkpDoGuKE16siUekwyvGPi8VKChDsTuBnJXCZ/5QDgMR
	 tU2EUUh1e2vzeJmJJTN9/ksI5PAd05uEZFemrnPIr2CWkjWjxVzup1k10vN2Kci6P//7f
	 eDBwLwL40A4qgBSrXDAD2tcmtQa1MXJmRtq7OF/020aXmtLGFdR5Drh2EvNR1fuoL7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
	b=3LEHpI5FS18mRFiJz/ArIC3vWj6E2BILfj3yX2xj6WOYSGIBffRibr7eSs6A1Zgae4Oj
	 NId+d+JmR7mX/D+7whcsn/RXAafDW/u5n33I/wG8GMgXZ+Uq7m9yAIOCh+6j7VSnZS7nn
	 f8XYrUVcYIjsW1hlgUb30lA+EaUP2BLy6Re5rIh57KE5I850imxrglksQZffVNeAiEck6
	 8kr4+y3n8tOl+u7gi5zPXTIjj2pczmZIP9dY0OQNqz6TL/ZZVyAbNP1WHJICiSS8CBWRU
	 ueHYuS9r7kJa6GfiSnLIapyhubKu24BzlshErbRHwirWo6la6el4Qj9C48fGrCDeXFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygVeFS56;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C911F606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 20:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C911F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygVeFS56
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so9891944eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749082; x=1799353882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
        b=ygVeFS56Lku3879Q4S+czjefNxN3PrYwbmNM9zbNnjW7DU7SvQSDZWwbBbpToNz8Qs
         F3kUcBXC2tZPGveGA9Y/CoLljNlpH6q9/RPZ0f/urtr9QAnkOR/CSAhbRZ3JIqCGzIAT
         fB4Rb456vyVGw0EOmEiwUC6VQEG8OIDaRDfHdvasrVOSqei6YHJ0jX8PMZVfgLfawHsB
         mgBBRHePlkwyE0l2jO8ReoDxxPiT0VtARmDteeILRcQ68Bmf/V7b+6OP2E4nZirCiEtB
         +Ob52vhBy918B8szPYSkg3Z/adLwuxT8RPQwYR/HTXxbJcyZ5qQTM80RZUbLL1bjiXvT
         qloA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749082; x=1799353882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
        b=tg8qp4dIviOcRgjYuv1E+Ijks0+dujPlT4/R7RlZhrkwkCLaw9ynjJcPYRs56U8C3R
         8KfJ3VWCEf28oEv93uGO0stJMr56BW+mwoWN03ue2F3+HQGIt6TTJpAfXDYiyd+Lz5zg
         OwJ5SaRlYRiIMg/fFfmdujZ9Os0l9zyNqEWS1n5/ZgC0n//TLSws/+bk39TAu1PIOnvV
         3+/kuoVWuO35ai/VkPEgoNTMy47QcZuxsDu2FOERi+oj2HQJZaoWuE2ttXmZA2zngS9f
         wrPykBbgmmBQUPhjJWzdJEMAzlICvz5TPd3epsE9ubjuAWYkl/y1GUxedc9C3ylh9sqr
         LNQg==
X-Forwarded-Encrypted: i=1; AL+hErG47D/O8pLukHt2nnXHHGMpQZBBw0h4okb6JSYISGdVFDidMHSFpE6XuodPqGALxn+/0aM7Jm+OI46hZ5Sb@vger.kernel.org
X-Gm-Message-State: AB4q+uH4s5V7GB6Kx/9tKcAVHubpfJXUHwEhAhHlzBh6U1SYEWna+xbz
	A8H0FTGu5yNVStNVKCalQC5DvLo+nA9HNpVuU0mm5z6fzUOXNqC+Dvpg
X-Gm-Gg: AZFdTZeHuKgs48dooiyYkXpQ73ydyKD81AWCudsAeT55pPU1yGC0qr7x24S8RoQugu/
	lyfiNpViCqmdDjaqyVr6TW3Lc/6nbqHtzvaByX5/9PgCPObPNpaUQSGa6L6S1zN3F8LR1oguAny
	fsb6y2PBIgtEsTOk+75Ay+8AfB932kPmTuBjzZgSYs9oun1RxwGnMrpXz5OqX0Kp69vDNRaXukX
	b+ny+lVQeMOb8R154tOtHrcZKrci2udDKmmEA+A8sCKpF0GY7fMVfuvGdf/p4o3X7D/Lp25AHE6
	KQPJvwVKY/LRo++cgVCGa9otFEKdBDLK099nXGwEO/Zc1KvqMtLmaIWiif7QduKro/aiub7XqZC
	zyY/WsUOU17ZpVtyKv5anUlI6k3vhff006VRLPALdAZ9YxjIVpWmndPHytnoYkLy1guTpkwLW7W
	TNF5IpdrgrTDVz4F0mYB8DSBgEr3RRzj4T6wpaV/zcVoJ9sJguRwpJWl9ZXSh4ScM1RHZSN2BJI
	khugMN/TB0tXPKx4MrxxixtsiGto3ul4TzhBLTjzplRGYyDJFlk9JMEUJrwuFtRfRadiJjLz4eg
	wVSWV1A+lWC7IC/dDK2u6q/E2jgFCzMQhZU=
X-Received: by 2002:a05:7022:28b:10b0:1c3:7255:fa9 with SMTP id a92af1059eb24-1c9b5de4075mr29883953c88.9.1798749081807;
        Thu, 31 Dec 2026 12:31:21 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm107537226c88.9.2026.12.31.12.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/msm/hdmi: free the IRQ on unbind
Date: Fri,  1 Jan 2027 04:31:15 +0800
Message-ID: <20261231203115.3228281-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The HDMI IRQ is registered against the aggregate DRM device during
component bind, but msm_hdmi_unbind() destroys the workqueue and I2C
adapter while the IRQ can still fire, and sub-device removal can free
the hdmi structure with the IRQ still requested.

Free the IRQ in msm_hdmi_unbind() before tearing down the HDMI state.

Fixes: 152d394842bb ("drm/msm/hdmi: fix IRQ lifetime")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d06..c476714 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -252,9 +252,12 @@ static void msm_hdmi_unbind(struct device *dev, struct device *master,
 		void *data)
 {
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
+	struct hdmi *hdmi = priv->kms->hdmi;
 
-	if (priv->kms->hdmi) {
-		msm_hdmi_destroy(priv->kms->hdmi);
+	if (hdmi) {
+		if (hdmi->dev)
+			devm_free_irq(master, hdmi->irq, hdmi);
+		msm_hdmi_destroy(hdmi);
 		priv->kms->hdmi = NULL;
 	}
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

