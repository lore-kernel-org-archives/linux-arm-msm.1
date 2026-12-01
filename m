Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141303;
	b=MWsMMtmrDHXoVlzmobEYqOsFKP7GV0CFMBhiWwAGzyUgACJ+bXikLGiRSssmcQNh/b2G
	 puWzoADzbb3aR+JsMesD/1ajptbhRbVgr/AssZJVNlSU5Cj1uIori3znFx0G05JJveSPI
	 Ovhye79/sV2i/7vF+HLTkh1K5LoDH4w/6DbnA4W5hPrX/pqX93Jfm0HrOlrJpnfdP7ZMb
	 M5vNv073Go1uYe9Uxl9wNcTLaMYrDUy9ADViFsojjVX2bKLZs23WquekNNzqmb4dn1/+H
	 +vZXyb28UzkGxnCBvOl/9rT58lVFF7uSD6SYD6tGHeScnk+6+a9DoZpOMYmvGPgFgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
	b=lJ2RQysXeRiao9QyT7RCt698j3nnj0+OdXyWqATi/hIOGoU2ZivFpQh8cWvePITf4o5o
	 hZkkFd28VJoARUFB4dgIO7V/NJ5pIZFiqaBWc8FpUuDQX3k+neX6f8GOFs5fCEtNF8pw7
	 MlAmflnRP4ZiNqsVpq5e6taBtLRDYvjmVpTVzlHr7mGXqPvOhAhS9op1p7DTWwtPupWcY
	 o3hlxZbZXWx4ZVz0zPAs7rdYC3syZs6Ddnk1ZijCYfbXJ4mup+RWqGso624CGZIaCrobW
	 Q6s1eOf1or+x4/t78GJA0wPAKxc8wYqfRR5W8mp5ed8LQoDl+rV9O5mDJ1D5qTgIQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0206C606A6B5
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0206C606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8629c7cc36eso6743900a34.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796141302; x=1796746102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=3EWwgHq1SxN+O0Vz0eggF7Wvfc7BmUKOX1VHY1c4PgT8VlBZ7bOtj1cwmfBuZ5r7lU
         vI6hhIX8VzGfEU2d48sAfvpiPwPIcw6uwg0NJ7StTjuoASeAiMU07LdTQE/Tbe3jTHiG
         VdKzWPxMKR7N/3e0PMdMgPaFi5YHS350ABh30d2Yy+tolfHjJxrkJV8aThG9XRnYD1OL
         cLJpV1FAjTrJDHSB3XO0UeUXR7uFv4scEAm6q/aTZ4uAOYd8Gs0HKJHWkOw4H0+A7qUn
         ZAHwk52/8+hs4V+vZ62tgyyNRUoVlGTsi891JgekBgEOk4jNWbrGJj2PfI/NRXR6QKlM
         8WEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141302; x=1796746102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=HKe7m3+stGXWbwhwfP6kg3Yuyjzi2CV8vO112hxcPTxCEp9DedFLina7rxBkaetuIc
         zO5MKq1IYesJort7+Y/iNX9xUwCPAVDDHZ2JyswWqWbkvqQ6+8UStuHJ6CKsO5RLRzR4
         VVa0yIZ62oLgEb2bWDaPRM5XR4LbNeAmfOzaZTWkFVk0mrG+OjuzFE8FaYGgovrHSy1J
         WlK+SejhM6xZC1BrfFvBLLm/PoQEoG1hAYt869kuUukERvyZR0v2g6oBcWCLnGvrBO9c
         iRiWlEvBO5Yz8GiqLuirkI3obpjoSCn36w9c7QSJ/vJWx8Tl3KWsxNB87Z0yPtjUIWQG
         nSVA==
X-Forwarded-Encrypted: i=1; AL+hErEjApMYLWuc2zy1mLarQEhpUoaLQKdQrJD9m4h+YircWARhOLQTUZZ9aTKXRLpBQohBEGr8eNa7UfTvPNRY@vger.kernel.org
X-Gm-Message-State: APuU4Z+4TXiDBxv26bx4mvXz2CVsJtkG8MSY7IEIc3NSWewhnIkmpS7S
	w/kzoGp+HbSHkLfPJEEbs86FDkmxiZ+8yhEo6jUBRAaYismnF96H1VmLOM35Rs2ZHIw=
X-Gm-Gg: AZFdTZdg4gLeRfcmJClW+Dc/Da2vEpvrdx4pG61splJhspmudNS+Nods+n0MR2130E/
	dRVB+1qATjNtnTXEWul+wO/0F7CrTspJEkCS+nQRur6lqmGV8aArrJF8oTOAN5k8tb64JUIWJbv
	68LvVDLcgqx3O/nZBB1A0pWqzE3rEm3my3snO3Gm26jTcBYfuX9BLxoG/J6WL3uNclXM3SX1Ma0
	9zQBe9JQyk/rUIlvBNAZQfvXeCOcckOhMtVHtIbVHZRXSU7FH0aiFeXMrZYIoi6jKEo62dSvvOh
	KIxvw7MF8Rf77lVpxvB9Z4VoUg/nAZ3EAxizlujBEGvgw+67gIiUd8JtV3tkbK+1xmvTswVs7TB
	LhOfASy7sl537YyqeVpd4YXG+RoLUfDWdleowe9drXm2YXwjypKLZ1K3fD0Is2Mk2VD+/EyjaK9
	ND67veVEhgS8mX0c7djUcNcfdngczjCX7w6dvBOZvCn0ti5FKbBfC+lhxzd+d5aTksvZNt4cZr+
	SgDLtB3hmDseSQV+EfGUtee0FivXA+5HFeit0SayoQW2ogWQkeQBYkw/JX+1QkRzdoAV/Fj3M3C
	sL/CmRcMjO0a5ODqzmEVqdLFHVkcRNYtXrjiGA==
X-Received: by 2002:a05:6830:43a4:b0:862:9239:b5f4 with SMTP id 46e09a7af769-86315a0a4e1mr40582106a34.28.1796141301898;
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm27182439a34.20.2026.12.01.08.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Tue,  1 Dec 2026 10:08:09 -0600
Message-ID: <20261201160810.2422466-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v4: - The 25 MHz clock node is no longer defined as inside the PCI switch
      within the TC9564.  It's a board-level oscillator.
    - Added Lorenzo's Reviewed-by tag.

 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466b..87035745b6720 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -969,6 +976,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

