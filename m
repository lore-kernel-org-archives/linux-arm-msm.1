Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310012;
	b=HNREGqgedLoBM1FqCWv3J1I0GxHVkyspae2SODxa0Yyk0IZoB5LXqwRDc6BNOLLxIbvA
	 lCty6R+PWpIkAGmX6ytzYMycIWdogW+g8u060Kw0vx1qxK5rdD54/xCJV5eKy/BM2BtDm
	 klA254Z1E0rf8xu/1AdbkR4oZZHexyrlXaM/23hHbVQgMY3hHaziFxcHRiZ1Vrgrc7ZIr
	 iZtxvunel7lYAspxDAzVOYJyJJ23kN3wSlacrxtuC5HVJLNENPwGvp7ZVVdnFZSNRj4+g
	 kVEuJAfCNG7bgOjLrhrUP6WQ5LiJxsa4wjbYYkGS/lb/fdQ98i5eVyufJ0YMptN+qNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
	b=aVh8orfe50ZLWeiOiP+ah09JBKOCbMdSyalw+S+f4s5xDH8YGkIcYTgBfc/ghmWC6oX0
	 fT7s6taSM1sX/+crjMUifvUZcCwYuBwvAmmhzaKvjn9hQxT5U22cqd33KGAbrW8LW+DCO
	 Fzvme881byDlK6ugf4lvm+UKEx/J8DT/SeTKsILQgtCcJyXe9VnqTpIHojFidIXPglbGQ
	 7Cb7xrFTEDaBLvsxDnfWqtkqAoPPYyHD/OvSykaO3Bc5i4rIdNuYORZ8yNUYT9pehVDXl
	 21+QtZMvRj46LsD3vCQC9XQkdWKYRgcjtl1oS3i+Cg1L+wlMF9M7AmqMJMZg2uQYcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuiyksxq;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C2E606AC74
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 15:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C2E606AC74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuiyksxq
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so6256872a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310011; x=1796914811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=cuiyksxqtsuc961tmrVSY4ir2NuCEkI1D9LMOZ6HskGfx4lfskWKEwGLzXAPnE3Ozh
         KzhnCIMHZQmI1wHbShhDZJG9JS1Ew69JqGK/wMEAF2BoMVKdblBdGdc9oairkKLftyWr
         HEZCCPdn3ThtXwgZZU2WzZVND0y4tKy39Pjv+6sRom7P+QrzanZx8q3cJmmCTT4Km7f3
         W8F9XLOrrDgR6jTY8KdBE086xUB9Qx50j78vBiiE0jQKYz4QzhTUMWzoM+fXM/S/zBRm
         ctmVIGB6xJQ7zUW6Y5CbWhlku2QSe/9JR1jRuur60V7WRu2c1P4J/8gVG/GReh6otmqw
         kuIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310011; x=1796914811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=1TAvMwm4KmDaAVUndVQFHimJ2cD8H3vD7p1LFtvT7ilIefDgDsokkI1KWcPGdmFEGF
         V2nxXG7JTtcwn0wKxsnmaA/l9ZmAwQWuHBugInHgOgcb43hZnaAtOlbUb3yDNwxtUe/T
         h+1Pn+Yxi6IiW1o/WKYyje6y4zyPVyEbsDQ+rhUbGuAGCwj630CsLBmHgAYfJgJU2lw8
         6edpXyyIgAxYRqFSLHwAl+d5316RMhAznDhiH59vTtGv4rHe0HWmMlcTYQkbU5keNnlu
         J0y5gVHJvx8muU/tsJ8MUcGqFXjifwHTLRZrNnYxMsQEm+crAyrOBsizf0xb9fB8tQmJ
         oH0Q==
X-Forwarded-Encrypted: i=1; AL+hErHmO3gPv1//+FIVWl4P/IB+kkmzAJU2BV2EKU33w8Qm0QYgb3FHFxRbmR/rLy5SMjb8PMm9QYTQ9H9Xt00v@vger.kernel.org
X-Gm-Message-State: APuU4Z9vef4M3K/S5ejwv4e2wsUkYPgfvbjNhIPZHE5QXYidnajpwBiD
	p43hWQDcT/rJHK65ucVsgoMgPeQb3Nz4M82aPAEMxH1AyJ6S8O86vX0w
X-Gm-Gg: AZFdTZcsUhY7I+hf6e4X/G+w6fiW54SAmQZAezc7v+/TQmTsznCe6bD+/mz8+OL2pKx
	gl9SZ2IbuFyERjOCd6CaAXwg1lUBV3sv6nm36ITgTkTP7j0LvqI2dsZ1uvZDzhVQ0bcwkyOqeKt
	oCxee9CgtzbbrAXkiRRbuwBJK5HtS1M4y8AJpqILtBsy/qGg9wihDELkd4X42L+2hHvfLVKER9A
	Dj5Xjko9kmvhqMPYvmZYJk+RAJZ6ryOGUar2Krwv4a9KSv5kAa/XDZb2Ll6/iz3fwdL2PtbM/fy
	Tz6vHCw0GjbQfIwIGfz6UsjD7cmlFbureVXrApM1q+KvnYnguCPs8deOxDbIsduwQvH6x8NVEdQ
	QOd9/7Xe4H6Hv3dwPw8NEC6kTC3HIjqf7nIT4CfXh/P3pcaK+t5EGffs9ll7+WysXqJLLjJbmKK
	0DIrw1RQg3LZNsFCNr54crO6L4iLDPcXGM42u3mj0aXTodQn5Udnzw7WHlUKVQxErJ1Pv2ORVD7
	rfm1ofZTn5AVb/vIIP8qPz4krdLAuPgha/WZ4mJfecw97Oovw7vyFeVcIKNUgstn2RTp01waM5T
	LJH/w2NlniJB3ZyyylwZQh5xBf/baSj5LuBeEZSmuhVJLpNOjDAR3mwG9A==
X-Received: by 2002:a17:90b:2c84:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b41c8fe256mr41609285a91.17.1796310010379;
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM
Date: Thu,  3 Dec 2026 23:59:53 +0900
Message-ID: <20261203145953.1889-3-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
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

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

The vendor devicetree for this SoC sets arm,primecell-periphid on this
node, so the registers are never read. Use the same value. The upstream
TPDM driver (0x001f0e00, mask 0x00ffff00) does not match it and no
longer binds to this TPDM. A value it matches would let its probe read
TPDM registers, which I could not test on the affected firmware.

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..ab87d6b7ad295 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4761,6 +4761,7 @@ stm_out: endpoint {
 		tpdm@10003000 {
 			compatible = "qcom,coresight-tpdm", "arm,primecell";
 			reg = <0x0 0x10003000 0x0 0x1000>;
+			arm,primecell-periphid = <0x000f0e00>;
 
 			clocks = <&aoss_qmp>;
 			clock-names = "apb_pclk";
-- 
2.53.0

