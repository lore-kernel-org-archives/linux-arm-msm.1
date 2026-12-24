Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130773;
	b=G8KX7obzeHPSJgLGVUEOpYTYtF22Gyfak6wIxTsJbfrorLRAz/978NjY1g2ITV2jlHxl
	 Y9jfOk85HBDgk/bIh6EoJIzk8EqYiuyzpORC3xBraOhQ/Ia+ZfMoO3iuwz0vEOOQnV2Jw
	 K7BUbzGqMq7p/fFyFVQ1SvbvEV/+PlKxN3hvnvxuoVvGAxu6A9Yv4nNnRTCYQKHklimTm
	 m41PIV8xpGf+9bCI2i1sAg+aJ4BeU7Oflegjsx5hMqebkU4ZG0ki6uyVMApYgjpwifTv2
	 LCyfJxrzwbpcGY4W1y/WXeBwCgg1hP3hCXlq20fu/PSsVRuWAGL5heojqAvN8yoCFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
	b=xVc90/EUC7an5elshTeSXa2Ei8kLB9kBss774sJYHdgsdjTU4xNCfazxeVXcVFvDpQpy
	 jhwPp0BGF+spRiYsyF/qvPuLJo/EmVEgB0+iwM6A/kR3r8nHao1rl9yEnyPielbVWoyaV
	 ndNRkfFCHC4HHjiE56ER3n4+XPdCtqXTVH9gGYxfKfjWdrWGJW9qlcpRbjMDHy1WAGrrs
	 myUnOTtHkkcHxqpXtJ/w/FuJYDxDdSgz0anLO7B+Fq/jL4tQY59eVa/cr8fofRf9mUCgD
	 di7rp2tl0s1eGiISOVpYdFM6qXU8swNQMvsZfkjf/Y+iR2aPw3M6utoj3AyV06nvJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D601WN5/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43529606A691
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43529606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D601WN5/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso28284455e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130772; x=1798735572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
        b=D601WN5/U6QKKFSDNc3a+qmESNUJ/ZPIECSvIEfNJ1tI5+NEIU9Qx80Dzxc3UypxIg
         cNXJQNX83y00vRRvxlT6ujNZTMyHp8B6DEKZ09hMEr/bFCtOgGfB3r+GJE92Bz8Tu3Qn
         3px5gHqnl78TkjA6HKO5c3V98HFj3KtXvkGAXakYKNV/3TRxOJ4PT9nBwk9iGzpNZdU5
         KwaGa/QHyRzKxUy/falSLTiCql8npVDIM9YaiwkwLgJJcHJcMr7FGgdv5tFW1FgOt9Sa
         EdjoZLa36UBgAinSUBBN96jUj018sVja/vq6s+wp8VeWBG0Fmym0bBdO3ksZZdVmc6rp
         gIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130772; x=1798735572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
        b=Og76YT9EzRVDCjhT5fuEC8BQfy3rZxXr/mBrDR1uYlsY2n7H0WXPJmsczQghPMmU32
         TfG+4ExNrUNq6nDUpiUE0Fj/XljrX3VZ2Xbj73h3PIcwc3gorVh5x2OLLrbrOO5NealL
         A7AvOR+6i0kZHXoua0jnOehnzVlJnPZnn6NGuVP5fYd3ogo6BLdf5s4c7hzMYQ0q8pC+
         FAYIQW8//gUg0CeFrWiLUiNo3GLfWv9tvYQOiyxWUweNg+Z4i1ijhpLRV/+eLF7CuJF9
         ITgh0hvSfpjrG0yQ20e2iacEMTSZUUxaisIQtqHchF80edvmK1ZG/wEY9vPWr7Bd0nd7
         sOrA==
X-Forwarded-Encrypted: i=1; AL+hErGtfqRQoyRm4RNRckYYm+qRkOPRSiNvwojvtVLrvC0dWPCJJkqumQGOhX3Q2CbtM0dgfbTt6XrgQOPCWF5t@vger.kernel.org
X-Gm-Message-State: AB4q+uG5T6D7QoqQtqH+tZPBwtvQBsvzzOZMamfPQkjBULROzD0mPhtE
	Gr/m2dBPKF/sRRM1GHRZn+5KuOlEaFoVpigyRsQmO51RYbHbCpIUHTw0
X-Gm-Gg: AZFdTZd9TiRO+iybPwigbtpzfOYsi5Yks01ffLcGX71D7fzeoAvt/WPPPXaInoRZroI
	9K2LVzUIjTi8j4pZMQTQGJgK61vMP4q0kyvkE9GY7ySr0DwcLd/hEw5OhuM6WtXNWhPASaoat7Q
	pL+Ea5KvfNNug0YwJ3uscXQum+HgpGohvoJ/cJydWTvHHnaeHD4FOVaFL1wNp7QWH0f4dzyxpKy
	JoWj/iMTv1CdNuufjsqD2en0uH3nrwOw9uOAtKkeryDZHVaEHMACwNHhL03wrPhSnOUHkDQa5jB
	XhHyyR82005z2H5Wq1KKJ6GtVL5XdoPytgIqAEu5BHDHX50H2pwYQzR3kord33mNoBHSbNt8c7s
	x+TwxY+OWgIHrSePY/dkZ7eZyNDtFghhEWnywIXuWI7tJ/ZGyu7OLGDGOcuxjaEkfcVl80ZyxDR
	U+uWN2mbIDx5bhv8tauHXjf36quAWDO9g12JnU/kY170k/w6dS1bmyWRF1k5X6xAT9wlOD9fgPC
	WmRgUdL+UfYOptLi9eYctxxX2dLzuUS3z5NG6A29Jua7B29MquPJpYnAKU3SF1qbdyQyU5wCsJn
	r+l+S0d2mhMuB9EcIPGrFtZ7wxsvd/nkRSZp3NFX0P0wUPVOGtm73av7zyLuZMRJV7A7gYC86xm
	4KA5fy7I6/BwyCaueRO6NQVHJqACV6vhOUMPzXlRaHxdQIXCNF/jcf92Hf60cvmBqKnpWaeV8Jm
	z+btextkoPg95BxiZvnRtuzaUGH1dGdwGGmtj+fdzQVUImRJu12PYwBJs=
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr179088345e9.17.1798130771575;
        Thu, 24 Dec 2026 08:46:11 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:11 -0800 (PST)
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
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Thu, 24 Dec 2026 17:44:36 +0100
Message-ID: <20261224164554.970498-6-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- Include bit offsets in the unit addresses of cells sharing a byte.
- Reduce the size of the third ring oscillator selector to one byte.

Changes in v2
- Add the QFPROM cell for the CPR fusing revision.

v3 https://lore.kernel.org/r/20261223203117.1652562-6-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-5-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..1771130f9d5e 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

