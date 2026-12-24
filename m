Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130774;
	b=0GUYJXvwDgMEFvxikrhugUq2AUO9Q+bXMili1f3qQOF1tKeUBVcbvn5VQoP1FfcniSCy
	 uEahXHBEIC6+phd3Qzo28Z1O5HeGDfOzKAWpIv6UUHM0R8jhVc9RbatRZyMaxCd/S9jvW
	 ogxNPTr3+vi3pATRKHv9Oy2Nx6N2MrE1FX3TS6vMSHzHnZT5Yg6lyt0yD9uWPz1awFo5m
	 9FzN11BXwKtKN3r5vVCtQWbPUTkCJOuzK88RUEZXF4rhSj+LolNHmGDkAYNYKI/vys+0m
	 NllpyH2FbnTTyUr8kfnFJBgdjOX8sQMKqltRcib163g75J45Dwlv2ysLmJvOLyFlP2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
	b=mokIC55DnqhrkWxcJqvVrAOgRXGyyvuoxbrS7JrH6FtEtjJBa9TyVWxahSpdOhddIirV
	 cTwv5sNwEvpc/TVlmaIUX9pNfNF95jW56hpQaZRmh7oMNUWnCeV1qinCxYxq3TWUd/41U
	 DtwgGgT3GvRK4hyVNZpxdYthyPguwagIDS/PnPBRUeSfI+vXDDqYpbMf2nvMVqgVmSY+e
	 rNQY2tJbRg4UNXfbYDPF7aPjZAGJELxKTBY8Gkx5XI9lUtKG2jrgPyAVsawGTDQtFMcJm
	 eX+pAdTJ5NUX/BsMGrdgmvW3xQ3mj8KkFiiHz08EGv8L9GyklQyiMXBfXTFvmd40IZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B702606A6BD
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B702606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so21977155e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130773; x=1798735573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=oYrxjLNlSoWIE7TEp6NnjnDfiy3WSZt4fcQQsWZW4BPiO7x3YOrMctGYqaHG3QV8VY
         1M5UWMX0EARK8TvJ6A5xPDnVHLYr3sxIsgrE68GlJZ1+Ezeo3WPfyKSc7Vz1OKwQYK+f
         6SiDaLsvEZIabGN9swIosv2f+wwX49HukA8yozDth9/3VNpsV35RsCrQNy1qITl4nyhI
         BD9AeZVMbA3amR6inISM/B+NkG7u1cfncyB8ZvCNPYDYWHN/pqK8YiutL0G/xUGRAa6l
         H+2OyRAABStLMVrw1AZVngo6sYht5Q4TLwstsKbNgL0hblGPs6IwQ8xpuv7Hpc8k2tbO
         GUWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130773; x=1798735573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=fIs8XfZfR0yvQ/qtfMzsJTznt9S2j/iHI3ePNdsWUqbD38XZVJQDxb8x5Tqp/aNWfT
         iKUIUpX1qSpPyDO5yEanAtwRT6/3lW8jy5V/eMMhvfGEpkGPxcpIruIcZLxKZxRFZ/ge
         M2x/HI2ll9z+euxsrtbfxriUUMfPQk8zb5zF4v0X2cKCYhpiYOUrqF//nhyrGROF17M8
         qnpgAc9O+r/Zh5iw6rtmcRiYZZcjduMS8EQd/2J0eTNF4JGUnCjnNno64BtbOFaYzWKN
         Gl4Sg1p0E61vBq2Q78ZCPaAnifkHW27NjojJR5Oav8V36MYsJKxTAbFSK2tuSp/bXORQ
         NPDw==
X-Forwarded-Encrypted: i=1; AL+hErEA9z/2p+OBMD9BVjqtY+fIFljTtZk2LoO7QNQwMI2wcISwh2f4ANXU/m0KPRPrfvWVbYwgT6FHP01Rn0l2@vger.kernel.org
X-Gm-Message-State: AB4q+uFOnl7TlAnJc2CugCOzr7ug2/gdGMhgyq6Eg6cl5BpyeWTq9vAk
	+cKcZDFZmYqWl2n2ny9jyEF8UEGCnDkk1NRp4BX0zk59dZcRxoTBvv/m
X-Gm-Gg: AZFdTZd/jy5PvS0e2TA1e6Er98RN2DSilcdz4ObSZDQYI1/Z2gjGR7tGp5W1M+KDf3b
	vR1RPIYeOIMb1MNHfSa/GoJir77gU4t1MExClSI2YyCHKT8G1eckuSeielGud+6r6356YBQFQwk
	YbbSCArcg/23HE9dkPFDGdWTKqTNf42WaXPeUkbpemPW8XQmuqUtlDoSe8pZYUMeBaWmDNnVIBY
	SSLx+iN0/2vTyxuzpzfaOr00KBGeyL5LnLZ+Ywv1UVvbOVeyE/p/aMiTnXbNWD+KenIj/gwek8r
	Koj8PLyLW7I2fh5LuuepLqx+6EUfOrfkw2wa3eoStfBN7Xz/VJw608H5N4VYPn4qlEPdWeg+Hxq
	ETQT4gQHsRbCKp6ww9FDmPVxuyUejJt8Dk+EHfNVjrdsNBTbo5MEOAnHumxPLpQHUdTkzAwSQ33
	O9MBAdw/3J4wl0asHROVQBPY/AgGcRssGq9gpW1G97Aw2+1yA0/o9uQJsmrY/kySeWOJDuIHyHc
	0KspY7nzhwhcBR0PbyrU8o85ZvvnbGh3FAPdNkpTKLi4m3jM8pzK5ndYzcy7BDlIWY4aJ3BBHGG
	/DIup00YSDDs1qH1GP9hSjQBgit6ovi6fz6eBrJpDIUUFla8gSgoPGtrhMo7gF8/aoAFsg/yQcs
	fRytelwTsZ91hGsi2x4IKFglxS5dH4z8xVNmlGLK7pd4OFL/cdZwMIC6STIQndXaKwuIN7/mWfa
	GzSZ2cU2iNrO70k/uzR5miNvQnr/qXD936FfVH7+fuAHK3b1fqGYkbyd8=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr166439355e9.24.1798130772833;
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Thu, 24 Dec 2026 17:44:37 +0100
Message-ID: <20261224164554.970498-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

