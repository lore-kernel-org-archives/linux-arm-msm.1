Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255214;
	b=mY+HpXnI8TTFeDPE0mkgeNqYGMB9EiZJ6HBQ4riN6+CTtbuvvtn/K29Kt5GNBTKInZy0
	 f3JAz/unGHAiqhfVzszRiu4m2RpHaNJbS+FccVb2KJ2pAjQdXgkpWBM+NyqfpdyGEeW/M
	 n6HSJzuosCPT+fci076G87XSR5utF+ZOPJY0mM41TQUhLPpbOOCPjN6iH2r2SMMsq+/jp
	 XB71pW7YY+kMWVOumoridCAh6fyD4CMbSyIMTQ1IJEeXZroMc0Sg5YF8PpefdaX/iNhTZ
	 nvIkkQD87CYshVgcQP/BSTBI9ExMy4oQNPjnBHqZBXBRpzbSfHJsoqYHv/mO9w8dHIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
	b=oKJ58nRYePApIR95ORE6mG0kepiNh6bCxTgvlYxPNVAsakM5YT4I+UmNFtBVREiUfXEH
	 UPlmblubXa6fK6QneS4XEsvi1Dka+zL0ZKxeR2x1V1waRjQ/pIU6wHVOpFaSWB/cHEEkK
	 67hkioYF8hQHY1Ug1X0C8x2ndWHnPKsFOMpSQkt9H6xUZ99N9NZoGe14endONaAwGOFDE
	 lWAf6oURGcFABXiszApQ8EAK8NevWWWdooV3gGwn+OLEWStJRWiUmOGu5kYlGwr4CeFyx
	 nzw0Bz/7PkQhKtF0PnvXVY8yRjzBbdxw0XGcULXMuO5GZX0wn1X2XG+g3tBccWUt75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txG1n0sK;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF24606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF24606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txG1n0sK
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so105644695e9.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255212; x=1796860012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
        b=txG1n0sKjnA3oyandcL2srd49hXxxDlfa45ANstCtYMvW8yFFYTXJKEWa3QdBnS7jh
         p2NOMb0KpZ9oHLbG7z1Eou1wcWnpBoCeM4k96moCxOiLiiLZfGRD62cLlOyar9OMtf1k
         zxFtdDKpBbqzGS1rDTlfhgLVIfh6351ajbp+zZH64rQ7UeTSyKehWf4c2EV3USgqrsO1
         QSCvcLOqG1F9ZQOk9xtoEuQmn8hNFjjRBtyrzpQG0ZBBnboSJOtXyWS7vI0Ksg4qSpVA
         qL3dVq/NwAme31z1VuKiYj2JZKWZWMLHbdyrXajgS81Q/qYlowDJkl93PKRIRF/sFWhf
         pz9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255212; x=1796860012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
        b=0rnnXudxaZnMB6av41ArhCicB/b6IPsGJxX47UTH8TK6o22Opmms19wH3RGr6kBziW
         PJd/tUQRGPGNjPxy7CXbD9dQkErt8EKS1KIZffU3vVk6dQHIvKwSrU/5HtYT9HPuYqmG
         y8pYuuCU2SOhQWnn3xtTTwqfaZETLnYHiEh2BIlvUhK9z0QEEz2Rlh7Ii80BU0AP0/Vp
         3ays/1+a34JV4Ezw1dFwz1dUgdVc398VwH62OAqEWn/1zReiuDczEl2E8W5hj+qSyAZJ
         Z+5uPYqJhRszH/6MdqMlWW92PLh/DjekMZENjX7xs6AbjhfPPeEV6xu5vWO9vCSeOJo3
         ESCQ==
X-Forwarded-Encrypted: i=1; AL+hErFWxvBbAzuGNkEKwUG33g3ldPVCfKeH2Fa+3yOx52QwjgedFRN4GY6JWzpsNiDZ12+qduNyrZj45nrNtnxB@vger.kernel.org
X-Gm-Message-State: APuU4Z8pw3Z/xm1bPifErgWXjxYqF5UJPme/ts2PlbKI2xGxRGutOFTT
	9JMv2GRnM4wTVkHeYP1ydCqYvNZPZlv86DHY4DJbpeGJmQnejM2cPbo=
X-Gm-Gg: AZFdTZfcuRDiYBs5QCY/gFPEpGVJLx1goVR3j7aGzFDr1xMjGDH4CdzmJV780kW4fsW
	auybApCzIlhf/FER3molCNcJeKVrPsn2OXA3LJOE8KoIRvtFLVTZOA3P1oU5F9GJCIxxXNUaZ5u
	OZiHhk2j6aMZnptG3xEAMHlzgJgK3k9aQVnucBIGCgPRvVQ0QIi9Xww1MqCOBBtEk/zw5X2Lxlb
	jL0i5J1Mj7j9f1ETMp0RDPJqsnRUIBEJNYHoAKx0nBvEPL1xzSTwExQmMO5BuoxLsrm2ztc01Jh
	1nSW99pBcXOLIaa7CSgZipqGt3Zj06atqJkruxRZ66x1VKLHQ0CkWbm3xnu63Y/A1LIE8og6zkZ
	wmc7cEpK/wXl/G9OKTGhV7lsS/tp8NCht6xK76ixLkFklslK/g0RaJLhyXsSqgidnXcBMXmKpCq
	WhKsuE7eVYWTFvQjTpda0ftm8FE8A1r++8N4khMbN0yJtgFqYeVYm0k4co8NVJRpHJQGn6j/tqc
	Cz7f1gQ97Rfne2Wia/MwHWOAWmjTnVBj+ngpn9ifsKRg8NCYQfQfoVD2c3MM2jXYM8ikTM7c1TK
	vbusHnAcyRkzn24D6krSMOqVRjwInZy9kerr7YHnH9UasMK4Kl/bGPJ93YiPi5b95Gz/dbAc1ZW
	vfuna2yLt+Bn1CzM=
X-Received: by 2002:a05:600c:a087:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bb887fe887mr821557025e9.8.1796255211565;
        Wed, 02 Dec 2026 15:46:51 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:51 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 02/11] drm/msm/dp: reset cached link_info before reading DPCD capabilities
Date: Thu,  3 Dec 2026 00:46:31 +0100
Message-Id: <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
rates table") guarded the drm_dp_max_link_rate() fallback in
msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
SUPPORTED_LINK_RATES entries take precedence when present.

However, link_info is not cleared across hotplug cycles. Once a monitor
has been connected and link_info->rate is non-zero, unplugging it and
connecting a different DisplayPort sink skips the fallback and reuses
stale rate, use_rate_set, and capability flags from the previous sink.

Zero out link_info before parsing DPCD capabilities.

Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index d3468b73fdc3..e633afdf2b47 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	msm_dp_panel->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
 	link_info = &msm_dp_panel->link_info;
+	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
 	major = (link_info->revision >> 4) & 0x0f;
 	minor = link_info->revision & 0x0f;
-- 
2.25.1

