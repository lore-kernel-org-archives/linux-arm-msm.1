Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269251;
	b=ch1PtEKusGMqrxY1TKJFGypYVMKuOhcI2Aicj7cJi3KM8Zy4yfg+t5EHPfB5QkO87xEq
	 bQ8GJhol1DAOsCvt7ewH7eArBBliLhhpIOKGxJP69iVIGyEOdkz2D6WLnEDiOjhOy/KSI
	 9Xp32kADmlBihm58AOfif25XE/SROU6bG8DLCeXg6ZFNrEdnWRFHcb+kunoL+SVQf6uCp
	 7eVnyiJDqEj4Ij211AnrQiIO0nntkAaTkyQG0yTAURisZixhPCjF3n7bOOlZaezBD3NaC
	 McIdug8g9HScFmpEAATBMIdRjmtYKqb0sjXlDzKRyJ5KG0aWe0tZ9nFHaL953ZZiD7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
	b=BBmQ0zASOZkHfOp27QuEpMi0oVhngT/qsiEUUOQ0H7jvlRfFZlJrBQWGQufS1VgXX0pO
	 Q0Ik52ShyksAweIJlENn7RszIdgj4oN2gz0Y3CE25Mq2ahl9pWSFVfUSlDebMDJMscU9T
	 ffAdi7Jm2zAsn8Wa/GGdFjvcrxrbsaLZxr0J0OQ4lnj08M0qrdCggpTznsGXsxOSb/Wjj
	 O37XD6WRPddSQA6k94J7aMkqpQIC55yzaPZSaRkYOoN0YU1cipvR6q5VVy8Wxcw2+hhBJ
	 sJ3TnDLKXuRLo2cIAs/fkvbED+UHQRsOWz5a+Y66ufbN0x28emNbzL/ybnWj8jTOttQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7jbvD2x;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEB7606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEB7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7jbvD2x
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c554563b826so51192866b.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269249; x=1797874049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
        b=z7jbvD2x8vPgmeh5oeQ3fRAFGfFNtVBJIRwqexPmy2EVlMacG+p5Xxa5UCeGgHks7j
         +qrRVkhEsJoBC+KrBOqbAf7rb2aZRKZ8TbzC2kINCxXc7acL6EIxff+TxcDwEuGfU+9r
         34CSUCkD4ISd/RRa5I8plLZyGhsz8Wt9LoWEZkB7Zm/8lub1sAl+JyF0AEAhu85CQUll
         WOo/TdCuF9qy51Cf+ZtXcRMyd4yjMlu2nRxGsmzBq5g3PLsuAL5KOC2H8hGHrRXnOf4O
         QUDwDc1MeBZGOexHtxCRA70n/dU+sqouj+K/4imGYYGQuOo4bgwdsGozW5jPZGOU2kNW
         uDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269249; x=1797874049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
        b=IM60+B1zRn8iF8zt6R+fGVyw/Y9mcbMMv0KDqNOV84L8Z2+TBJD4jsIN3kHWxEaqwc
         nx87aiPm4VAzO8UpCWvR3qp4dTCara0TIXwfaHoDKUNjBy/S4HZ70M67CIW+L0X53hco
         S0pIIdMLOWMGwpNnfc8G/qunur91XKwZkMbAVF/ygsSBeyeU6NDRfKcn9My29hDq3LtS
         Qgt9qMBxwyuPAjVZYwXWEWIJtp+tIRWoGFDL63j9v9eyNi4p8fIrCnkTOpNd5GFmV6LZ
         JqmZ8ZNSp7YIrcGlvC+kRDV1rlDSvMjkVAo5lVCXfJDuUGr9R+xJnSnc2lzHELK+EYWD
         WYag==
X-Gm-Message-State: AB4q+uHdf9itQjeqSlrZnWCy/wXX8XyoIlExah0jQkcch6acQ1OgPlo+
	1lfdZM5iZqT5P1ib3Vyzl/tKOmbLJpsvpJclut0D8sr3hOcg4Tvabw0+
X-Gm-Gg: AZFdTZcCWhlsMlbPdUMAdLIBDAv0HqjNxcz0MN6P2qyEwMfWqQP9IryqIBe3PN++qKF
	qzsUZo5tDTymR0Nofv1eNidvs8OxTpcD5tLLR685hgOHU8rh7KGVa6Io/ODJk00SrzIOugOWtG1
	PwnFxSLObQ8KddXhfE7Z6azjipAcdB27UG5izfTz4BEaECY4meQYqWVOkC/p7YJk7m+ApOp44AO
	lrmEewIoTBtvBcqc4KVrmqcqQHQh5ZRx4tlv+RE0VNqYxPJcBcNmqbD79yv1TxZbhHuV1zqiC3w
	lHXI/gwRyZBS7SXWHBe7O0dMEpoXZQdNDT0aUW02LdJexvmoNbQDt74jzD2/Wxz+pEyPyj64rq9
	8/rFsaOKYZ1Nww5jEaeC1sfbFymPcukfy2nH0kKStlBoho4RBLfNPo9wNw8Kl95zF2xxnPQ7/Vw
	6RKYrmpa/5x+NwGYbA5SwcgBXlsihh66fDpopVv9TStXJo8Lr83dev27LZBdPlEBAHTtpb12Tau
	J5zMmTPcF44G1XBYqtIyX4Ow/7+N+akfYqVxgve9SQhsEAZ3her7IOwzFjNamnsX6auKvn8OBBx
	DBx/p7Ozt2jIfi7wmi96NTCjrm+68/VOpsia7oZvk1+eNa4pE76d1ni6oxyotGUohMYRfmWanmW
	35sj8posg3UwRqBeZXlHwGql6RX5lv+ut0fPvrDKa3jrwhP3loQ==
X-Received: by 2002:a17:906:6451:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5639bd2e20mr64358166b.9.1797269249061;
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:28 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 2/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add PM8350C flash LEDs
Date: Mon, 14 Dec 2026 18:27:21 +0100
Message-ID: <20261214172723.674944-3-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214172723.674944-1-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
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

The PM8350C flash LED controller drives the rear flash LED, connected to
channels 1 and 4, and the front flash LED, connected to channels 2 and
3. Enable the controller and describe both LEDs.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index b47d3cfcb0f1..c99d90c38625 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -759,6 +759,30 @@ key_vol_up: key-vol-up-n-state {
 	};
 };
 
+&pm8350c_flash {
+	status = "okay";
+
+	led-0 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_WHITE>;
+		led-sources = <1>, <4>;
+		led-max-microamp = <1000000>;
+		flash-max-microamp = <1425000>;
+		flash-max-timeout-us = <1280000>;
+		function-enumerator = <0>;
+	};
+
+	led-1 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_WHITE>;
+		led-sources = <2>, <3>;
+		led-max-microamp = <600000>;
+		flash-max-microamp = <600000>;
+		flash-max-timeout-us = <1280000>;
+		function-enumerator = <1>;
+	};
+};
+
 &pmk8350_adc_tm {
 	status = "okay";
 
-- 
2.55.0

