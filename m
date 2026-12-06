Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567335;
	b=efzlhtZHThcFoS2QNNoCRSNf9ijevDyEaHO0GsQ4AsdAsw7Mjwp4qaZHN/A03VATDzsb
	 3Avxvji9FuSZ+jCtzWviza67aIaEDSaGGuNDGvtEGV4GX+CHe4iUzRdyh76+oo4xd3Jdb
	 idhuiq5Iq9ma+AnGayY7ZWlttuwUSXI0xiugfpKFU6h0Tuh7K6pedhmrftdRT/lKK6miq
	 A3i1b6NkRimWFKzGp3Ho3XN8GZH3rNX4aSUqcOaIYPl0/Vl3Jz7PP+WO7kxgkxNG8Mrf0
	 zyDwi2mYicDy02FkcCNZ8XwpBCtQSFOjFZfvCjcuVX/07wblehzlj3UvoenLDUcN8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dOpW4HoWPLfQr7F9qIciUCvYojrGCIkA1xEaEQ7gnhw=;
	b=sR7zA8gVyqPiF6elepy4RT0pQ5wAmI5m7xuihTUtJDgXukqlknNMnp0U8qNtFfo2H2i1
	 Zw6SnqjdupZU1i8UNRDMVrvboGXIBJtb82igjP1Ukdb0yXdBzGhmMFqUoJFxAvzY2T5cn
	 H6vz8IDTLxUWre8hcBFnRayTS9kVI7qD1O9o9i5BK0dXi4deUUmK7k05fQTgGN5j0alk9
	 cjXCnjYidPMaC+u50mVRvSAjz5Xo2ghYGVR9v8vHiG65Fshuwe7zmBNpt1/p03Wb1u1vi
	 xxaaFNKXTkHLMhT3RaJGlH8g8yKEya0UNV2Y3AltGp7dS+Yhn6IGF2XT8+jmvqxelXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuAzmmrx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB71B606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 14:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB71B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuAzmmrx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1500387f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 06:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567333; x=1797172133; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dOpW4HoWPLfQr7F9qIciUCvYojrGCIkA1xEaEQ7gnhw=;
        b=cuAzmmrxmDK5/Iht8U5veprAw4MZnohiJT4GeZ/4MsCyM9viU6jDEhX6qB4VUXq6S2
         pLebA+uupU05OMWh62eGlQBJKuUg+Vney0djUWbCNcCtLYlhOAZX4epgmDX0/Jx75ohi
         9ZbgqG6lEQdSeoIB1x8oAS5KJa0e25p/e1G57X2xyG9ALx3iDlXdycRDVYhyR1NMdy8t
         NQPk3I6yIInURhTEfm1Q/JTerDKzXTk6VYfvZMyc0JmLLSxMUuBiKKjatj9YnzDoFsX5
         5bKFcL627Z/nFFlMezl70LOixp+0Jf3wP/dSX5M+WgdYFYeX98MHjCNCAf03iWUbj9Gb
         IWQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567333; x=1797172133;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dOpW4HoWPLfQr7F9qIciUCvYojrGCIkA1xEaEQ7gnhw=;
        b=VD6MVNsanr2RVaAvTJ7kzWxvUp8uZ7cz6iQkBP67KQ29udolFAsMEvnkQfaoTCin/b
         1ZT+iUHlMnrQJhcNKuV5HvthS4npXuzuAvzBBIZ8JG5JnOpQMyTlFzoo0Ys7Vcm+0bn1
         08jfa7M7w26fE8IgZup8zWm7ZryAZ57b7uqKVGZOCrGfKErGv8DJf6f3eWGntBcONwj9
         pgPKPkKEXjdwA+7tzfAG9/5iGtgLhxHF7X8fiWHexaiZc2KoIim4SGQKEzt93ttfMNar
         DnoxvvcLPAx1U8/SJpIlN3Gxhb+8jgzk1yNusFLKQ4o81LvkoGLOkS9+ryUflDryN99y
         4i1A==
X-Gm-Message-State: AB4q+uHlXUPXpwPEVksOC0ANSHko5inc71n/CBA/87LeGNKS9X4Yt3WP
	vEDLX9toypAGh3n+ywLRaTHm7ZtTqFpFDOIhQk/mEIngqSVyifj6y8yE
X-Gm-Gg: AZFdTZdl5vgEW+x+Uj3THN+wQL2hU96jjeD+ht3A6G3Ne7ytynqupJH38nWu1ht7HK8
	RJkU6Koxhts/sb7o1hctLcbpe/dqtHCt/DXlvoCwMlcGyC7oOjC4qk+I6/8tFJJ/qk14xk2qwZG
	DQJar1L0otKLsPKm7+yaPkc2tuuGqkiVHJFPr49UEqEhRa48N1RHizCTaf+mdtHiiMt6ZcikBa9
	qonkcbjhk10XNlVcsTh4fQzHQiMu/bcXJvztT1FSS6Rtbo2RsS8irW4i2GL3RZEj9n71jlNuNoh
	4qhCa1jdV32QY61bFK4QbuTHhj9CzHUXPO2cQr6ucH7sBw4VDEmqRoLUmACZQbXsUgKlWvrPz6/
	PpVeEpwWF+AeIZW2vOLaylq7XH3HFpFD5Yjc9eELBj7MQzk/GfHDJur2NRuwRp8kfQWrFyg4ZdE
	8PBN2sDP6fB2fVfGwpkAhf1shqSvma9FPefWoelCCI8PKi7HRahw9h5TkS7I7ut3t5KT6uqp92c
	LQir6kP2XnZBZjW159QUe9n6sGiapPOzIjy7DFiTpI1SQiPAKDzd83JdOmuLsTN7QAWbh6OtSMu
	DAIC7kBT9QQxcmvKmEkALs3YWC2qAa/C9Jp0xGmIX1V81iKPRfUi2ItjzfOTqbWNF//jUlP2PhL
	tiXs8iQ==
X-Received: by 2002:a05:6000:22c6:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4d1e9b20852mr16411548f8f.18.1796567332812;
        Sun, 06 Dec 2026 06:28:52 -0800 (PST)
Received: from [192.168.1.4] ([148.252.128.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm18281799f8f.53.2026.12.06.06.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:28:52 -0800 (PST)
From: Dale Whinham <daleyo@gmail.com>
Date: Sun, 06 Dec 2026 14:28:46 +0000
Subject: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CQAxFr0K6tmY6AhJX3MOwwFKgRhgygwRDu
 LuAa5cvef/9BYJ4lQC3aAEvkwZ1/Qb2FAG3Zd8IarUxWGNTIksYBiKcaUAy7LygsFxMaeK0kgS
 21eCl1vko3osfh/fjKTzumd1oNYzOf47LiXbvf30iJExqqTKWLE75mjddqa8zuw6KdV2/oqW/V
 cAAAAA=
X-Change-ID: 20261121-sp11-x1p-10core-ece30a046de5
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Dale Whinham <daleyo@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796567331; l=2852;
 i=daleyo@gmail.com; s=20251214; h=from:subject:message-id;
 bh=QGST03WBMLSrIIHZJi0UWxjlpjiv+nSQNQDmeyYAjNA=;
 b=x5CRoaxLFUCMlq/TN0N/Pml60gERgDFIso/M6cB38YJVDIrqNz0rvC4wq+pV+9l/yAxUMECD8
 TN07dRq9ZLoCfadOU+RRrRumYEioj7rfqz0CtaWlEu73PETmBRhPB79
X-Developer-Key: i=daleyo@gmail.com; a=ed25519;
 pk=M4mvgx1TB2TniKaedTDsO3PbLKgFosJuegXRXPbn2Ds=

X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
marks these two GICC entries as disabled, and booting them via PSCI
fails:

  psci: failed to boot CPU7 (-22)
  psci: failed to boot CPU11 (-22)

They also show up in the cpufreq policies' related_cpus.

Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
idle power domains and their cpu-map entries, and use it for the
Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
can be deleted by reference.

Signed-off-by: Dale Whinham <daleyo@gmail.com>
---
Changes in v2:
- Label the cpu-map core nodes in hamoa.dtsi and delete them by
  reference instead of by path (Konrad)
- Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
 arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
 arch/arm64/boot/dts/qcom/x1p64100.dtsi                 | 14 ++++++++++++++
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 48f47aa6ba3c..02e1e2c80c3d 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -250,7 +250,7 @@ core2 {
 					cpu = <&cpu6>;
 				};
 
-				core3 {
+				cpu_map_cpu7: core3 {
 					cpu = <&cpu7>;
 				};
 			};
@@ -268,7 +268,7 @@ core2 {
 					cpu = <&cpu10>;
 				};
 
-				core3 {
+				cpu_map_cpu11: core3 {
 					cpu = <&cpu11>;
 				};
 			};
diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
index d96202e2afc6..cbe2c1a4adc8 100644
--- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "hamoa.dtsi"
+#include "x1p64100.dtsi"
 #include "x1-microsoft-denali.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/x1p64100.dtsi b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
new file mode 100644
index 000000000000..6f3ffdcaf246
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
+ */
+
+/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
+#include "hamoa.dtsi"
+
+/delete-node/ &cpu_map_cpu7;
+/delete-node/ &cpu_map_cpu11;
+/delete-node/ &cpu7;
+/delete-node/ &cpu11;
+/delete-node/ &cpu_pd7;
+/delete-node/ &cpu_pd11;

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261121-sp11-x1p-10core-ece30a046de5

Best regards,
--  
Dale Whinham <daleyo@gmail.com>

