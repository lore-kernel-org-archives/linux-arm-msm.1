Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290526;
	b=HwbST4F4JVmAg+sjj+CvOnv63tUM6r4G4VD/yliRwzVSnK/S8Xb8ETi1La93otHlLY2L
	 Z9KX0A0iwhXu8fYfqTGPuOJMunqP1VtTF6OSAU1NO/JibTzE0UKal0phHISA/AelOJs9o
	 +rX2UXNrvQmJauwbdP+dMXAwzs+M0ZZ8Mx/5Jd/yDdWeY+fVkUT6dO/5cgR5sR8z2MMGp
	 9fKD2gmzKL5HItwOoeW2ZGDMznrUOIp1Y4a+rlsTmr83WXz6m8W0XVBfg4s0EorJGpDYw
	 3LionnCHYQA0Fru9C7zwCqByLsoF0nNGzP4EpnG1WMyRr7zMFMMoAiZxCePeuXiZrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
	b=RIRwsQD9pPit+Mut8tcAPKdeh3OZOiRfoGmz0AUuvKeQZDXeNMfjNx4N+odrf3hM/fZg
	 GiexR0NhlDJ6sc57A6vTrN7Dg0mbzHizS/UeB9rdrxEuk2NuiiV6uDMI/Wba6UPNi+iY3
	 ZUsQPdKksz9ms/zwkTSjxiA1taJnzFm7axb+Su0xT+RuLmYCC9a2F1sQeZW3BCwUxxHYI
	 r+XEGigCDDPTwklrWTw2AtALs2uPIJVs1kSvKDksozwKnTySDIasTWHtJspuPDoAjhBzR
	 NpJ/9L6J1yvsW/wNy2gy0Oj9LugqSlUDENWNbuECP5qcOarVG7uNO+28xzINDpwfbRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGF4TxeP;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585DD606A320
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585DD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGF4TxeP
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c3441515fso512842385a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 05:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290525; x=1798895325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
        b=PGF4TxePfLugx4M/xi6n9+ITNRo283fHqJE0o+j1TvqylD1hLR8e1eXaq9dFhJrqOl
         YlloTAdKBNP/Xnkjox8gI5o2Y6PKi5+yrfZCSjf9Q8z9RZ2rqu3B4NsUglSZqr13Qhcf
         nr26mv9UTMFo0S22cPAPL+D+TM6p3M46B4mA4ppxFD06O5wXdn4s6TavUS/+OF2rDCk3
         j1TBzerD3RE7qjeV1pO2sN5sby4GhSj6erm67To7cjNgfSjCjj1gDTPyV+LYsGkFYRl6
         NEAvXjZ0t3gbISoUoBurIHvLwJKywc1hohlf3i0Vn8f8F3jVi5dkNKSQgKl7eF5w+Xmr
         9yZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290525; x=1798895325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
        b=z1RRED1poBtMaLWg3nAOygeBvO44F/wrIVEpaouAx0grDBlZQ/RhGxwtYLcYYgQoGi
         0pzI54DNJMDq8TUYsysXm2c1OeFV7c1SvBCiRK7y7tAKAVypri8goXKeRZN0Mha8NqdW
         qtDTfH6WzUwPH2d2L7o4dzDm4+YOI+l/WVdy2bTO5ysm8gMnqLFI+JUouw99ECHj8F2v
         ePAkzG1sMyHyionQehmCKAywvyvdv4rOrnbc8ADQ0XZKxNCoZfSuoq0GxShbYGVhMvLK
         Knh0mbaHYQkY3HK/zh8DRq+vaWa7qJX/loY1yS8PDoqatwmlKvPeeKkCY6mHCN9AgB45
         bN8g==
X-Forwarded-Encrypted: i=1; AL+hErE5nMRqmgnI5KWp275wzAXkcg+HLFEpZL5eanjq4f5hTOvbGm3Do/jPdGf/Fikv4BuLQL4GYk41TqNVz7/E@vger.kernel.org
X-Gm-Message-State: AB4q+uE+jOoGAz+C/OX0g2c9Bf2hTup8VVvvUQese+uLgXDLCo3+eOLo
	XwRmwp80/2oMVMDQC/4L5eChK5yGZUVXO6n2qfqE8L7ABVZhoSlo9rvB3mR4RzTuFqo=
X-Gm-Gg: AZFdTZcQ7lHkn0KLyV/Q33ylzGVEK7Cz4ZkC6FGO+JBKJlIODgRr2kn5F0iR4ORhZHm
	c4/VGYA8e+PZJakSmepEx7WEnyPQYuvCmFJG8vB8X2aSLLBLImEXpYzfeVIHvSfsDiwA46IPPY/
	itpmRgO2McPcIix/pooK3R0L4yUsCH2v6u3W6F0if8VJuPa4Ih6IrPn/UHSnKZyYwU3SD0Em4DG
	5+9W+oewxTUYOXrnME2iYsyIIT0Tgg5GO2Ubyjt4NWgHA2hZ0z+r0wI/4w+os5uAQfntj5XO1Kt
	IgZM/e2gQr1TRy9aKImBe5tGaMnZMOg2uwhzJQ61XpvLhj5muP0/yjqyQCakoLUAnW5NZUDipGU
	4f5V33+Jjh/oUEihspkQN7kNbkj5PURRf+YXemJGJXYhdXdqFIbPtx4rMdU4Ci+j/hoL1KZskBI
	n/HzUlh1/QpllvNXkwYOfId4BLSaX5krC2vlN9pL2dMN7cgdOLaHBi1Pvk3ovN8FVlFEo4p6XAS
	OvOEN//V4+8fnGRDR68fnHZ0Nh9gC2X68mlX6pQGTNOYsER/GDEEGeGEcGRLzT9ex04hvMMlWAH
	fbMDS3tu8I6tW5MK4ORWSYXg9Lg=
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr2648280785a.25.1798290525390;
        Sat, 26 Dec 2026 05:08:45 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm1637072285a.29.2026.12.26.05.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:45 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: hamoa: wire aoss_qmp on rpmh-stats
Date: Sat, 26 Dec 2026 08:08:43 -0500
Message-ID: <20261226130843.25875-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

qcom_stats uses the AOSS QMP mailbox (qcom,qmp) to sync DDR frequency
residency counters into MSG RAM before exposing ddr_stats in debugfs.
Without qcom,qmp on sram@c3f0000, /sys/kernel/debug/qcom_stats/ddr_stats
reports zero durations for all frequencies and DDR low-power states.

Wire qcom,qmp = <&aoss_qmp> on the qcom,rpmh-stats node in hamoa.dtsi.

Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Verified on Dell XPS 13 9345 (X1E-80-100): /sys/kernel/debug/qcom_stats/ddr_stats
now reports live DDR LPM and frequency residency ticks (200-4224 MHz).

base-commit: fe13a9e3e62e (qcom/for-next)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6282,6 +6282,7 @@
 		sram@c3f0000 {
 			compatible = "qcom,rpmh-stats";
 			reg = <0 0x0c3f0000 0 0x400>;
+			qcom,qmp = <&aoss_qmp>;
 		};
 
 		spmi: arbiter@c400000 {
-- 
2.56.1
