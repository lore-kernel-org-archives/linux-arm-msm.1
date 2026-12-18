Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555280;
	b=XuoPX5FfkW9l3XwpAk9ly/3ud+LoZ/l+spyDmVnzOrpYFl0oZanrDlBwee+65+7VsYIy
	 iMNcDyCsIqd46fuvWfWPZTlyWwWI8bDMXaEkAC9bj1fwoQnMPqB7ACOc+ZluG/yH3lGSz
	 K1dzZYNTrLpYDkcFhnRPOcBdJhU3uAN6mzb5NdB57RPwdUn9AA/w2i7RsM1LcSIGEDEin
	 E/mBv47SbCf7Bwe7DPq1w2SMFiau8ZMP9XQoh4hPKE/b6PhnKW/DubMmiFrIVd92tu9dq
	 B5YnIrVbxQ4TyaIItUuEeC1IZfinnff3SbdgpM5j8gQkFVO608yB5gTG5/DMGC7k7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
	b=DiJ4GofvHgJwQG7saM860+X+xMi8iTTN/YKr6NcaF3uwPXkroLgQ1yzxZ39RaRTwfcVn
	 UPLnM3OA3XTYstPNxblAcY1ouJdjbi4htoXPWhBuDs8+bVilqtxac2c3C0SgcQQp3sxhG
	 bLQnSMXLxi/jxfnUtXXOKGyqGnh3fDtjjbushG3/pibzTYK1PKgHyTUMoj7qAG2QRdaYm
	 mWs9I4Z/iej9FhRP42vFTxldQsZBlc8mM/OplCpe6yzmkLbzyljgSqeR0IKeeWmVqux8c
	 i/8siaQAEyAHkAs7CCDCXmvWwWNrxVJgQRHnlK/TeUlUnN1hzIYaaDKG5/RwPlEqcVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvE3e5zN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D74606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvE3e5zN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so13545925e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555278; x=1798160078; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
        b=BvE3e5zNKBo/j0uDEFZnbn3mEAIdJi7/Lr9egxYbhU5NKlRZrOk1MS1KcJZLyntDWx
         G41XvZYeTWZ9NLbAtKhCTkJ5hCvSECHcq5/9RRBW5wiybDN1wb9WStxXkTQT9n50UAqH
         vZvf0iBrzKa4LkPkc3diu0QlDz+ZVKp7aI9RRdosWUMx0PtEjRDfTl/87g5D6jJ3m3G+
         GCnDvPsGWGEJvB8QaCg9eXxUxRnGkUlf2PiVsOCDGMYEysTjXKMv6uRh9KbD/0whk41W
         S2ZFNtoCJbcmmj2Vrv2PFcS8uYgwsuPhd2YbqMQ7pzNFpJHTiK/8E0NB1MnOx7MIe841
         zKnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555278; x=1798160078;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
        b=jIh6MF8CTJjY1hOiZYGKNU00XLWPa643IQ0bIT9wJIl/GQrjgTCB+ynrk8ZFugH1pb
         SzIVcJHMOxKs8NCt+YJOqosuWO/YbciTj/cnZzMbEtLYgjBrjotCLx8VKc5Acb17N+0k
         iovm8kOrAJ16ZoWN7rXhV5aYdH5Vr2AEJRIO2FpXTvDx0x4+tH63ztVhZq3OoPZWKx2C
         umPZ1/iEbW+AXfpdc07MXkgfPwB210QDg0H9NB6OgEiTs4NjqW3ZBBqJoCjITTLsaEoo
         R5Csv0ffg5urVv/XYxmPL9DDDNcTG12M/9xN2O09sHU9Mo5ZQYCnOPx4BWHbQZjI7Pls
         XdcQ==
X-Gm-Message-State: AB4q+uHxc7lIqgLzmSWdI2fbdtB5rbUbtjbZvEld6Y3BU+ip6NIgktjm
	sdh2Rr9i1XbMi5IoA2R5tc3oxdL5sFLSZBbRWEzm1xc3MWyS/Uz07KS8
X-Gm-Gg: AZFdTZcRidj0yTR7Y588hIl8SjAniFByNGGItnIKhAEYjqf/1+aOLrTtCLhTi1u8yCT
	AoZwCXCLUj0PuuVyu/HNreFdzZcr6uFglqGCazbwhavrVvznEjUUK4U7j/20H1asBm0RtUtKswr
	WivkMZZoUOg+md9xdK3a8y4v04izmkoiYH7tZt1yM2dxdyJGMBKXj/q3YAe2blnONSP8JFPEX7B
	isLOqHeIem/7ZplPmLULCzhHU1ABXcZIhphZ3ESeDVhvLmVUwHDeoajCCheNHia5nRPaDM6bMxo
	dcC/UFUCYovfA1xHHOqwbKdvJk8YC3dTiLBJotLulNsRHOP2p0xRTBuSfeSwKHpeEVhha9Oilv7
	GzhoWlED6XCye+nINLw8ky9oklVIp233P5mkKF3O68yTI+rW1VaAahN3N5Sb9GXRVkdIJh5+AVD
	B4LN2FCN48zwPJ6/gWx5JBukF4NdQPdUguntNce4mkTOcng+Mf5mgOyhEMPIIz6BiaDJvX58B1p
	TT0tnkifsvDfLsAnNkCRddvXXB9qOG4Kb+UEnYx+R5pB9UZOB/S1UW3hHEi2URIlxdefd/I6I7J
	Mqr1IYOkJIP0JIoe2t+aFegRsOoFy1WJPycXtTGRBoWUdIcEEWg3MPFxHmvEGowjVM2tS1RAKsZ
	dD+5S6A==
X-Received: by 2002:a05:600c:4e12:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd9e0aedd3mr63583935e9.5.1797555277965;
        Thu, 17 Dec 2026 16:54:37 -0800 (PST)
Received: from [192.168.1.7] ([148.252.128.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c673sm15075451f8f.26.2026.12.17.16.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:54:36 -0800 (PST)
From: Dale Whinham <daleyo@gmail.com>
Date: Fri, 18 Dec 2026 00:54:50 +0000
Subject: [PATCH v3] arm64: dts: qcom: Add hamoa-10core dtsi with fused-off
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
Message-Id: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBQFr0K6tqa/QCWuuIdxUdoP1AglLTYYw
 t1tcaGJcTnJm3kr8egMenLOVuIwGG/sGCE/ZET1cuyQGh2ZcMYFAAfqJwC6wESBKeuQosKcSVY
 IjSWJ1uSwNctevFzf7B/NDdWcMmnRGz9b99wvA6Td/3oACrRsUVcKq0KoU90N0tyPyg4k1QP/+
 JyJX59HPwcpuGbYlKz69rdtewFFDuYMAAEAAA==
X-Change-ID: 20261121-sp11-x1p-10core-ece30a046de5
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jizhou Tong <fqwqf@fqwqf.xyz>, 
 Haipeng Lin <jimmie.lin@gmail.com>, Dale Whinham <daleyo@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797555291; l=3209;
 i=daleyo@gmail.com; s=20251214; h=from:subject:message-id;
 bh=nKgRiJXTqkX/4v+Inrewkqu2N1ODFHnSgIfyCXGUmus=;
 b=3w0v29A3tVBWskTpDi0IR+A8c+YzwJ1ZgcUaKCoQtAQmtp2IL10q61PovwJBCkqmN5V1Fz/QP
 2PLBseuKHWpDJ+h5kmyyzvGJ+PiewfMkOsjpIv6udNepizivouTVnTY
X-Developer-Key: i=daleyo@gmail.com; a=ed25519;
 pk=M4mvgx1TB2TniKaedTDsO3PbLKgFosJuegXRXPbn2Ds=

The 10-core hamoa binnings (e.g. X1P64100) have the last core of
clusters 1 and 2 (MPIDR 0x10300 and 0x20300) fused off. The Surface
Pro 11 LCD MADT marks these two GICC entries as disabled, and booting
them via PSCI fails:

  psci: failed to boot CPU7 (-22)
  psci: failed to boot CPU11 (-22)

They also show up in the cpufreq policies' related_cpus.

Add a hamoa-10core.dtsi on top of hamoa.dtsi that drops cpu7, cpu11,
their idle power domains and their cpu-map entries, and use it for the
Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
can be deleted by reference.

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2
Signed-off-by: Dale Whinham <daleyo@gmail.com>
---
Changes in v3:
- Rename x1p64100.dtsi to hamoa-10core.dtsi (Konrad)
- Collect Tested-by tags
- Link to v2: https://patch.msgid.link/20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com

Changes in v2:
- Label the cpu-map core nodes in hamoa.dtsi and delete them by
  reference instead of by path (Konrad)
- Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
---
 arch/arm64/boot/dts/qcom/hamoa-10core.dtsi             | 14 ++++++++++++++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
 arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi b/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi
new file mode 100644
index 000000000000..106ba41c8ae1
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
+ */
+
+/* 10-core hamoa binning, the last core of clusters 1 and 2 is fused off */
+#include "hamoa.dtsi"
+
+/delete-node/ &cpu_map_cpu7;
+/delete-node/ &cpu_map_cpu11;
+/delete-node/ &cpu7;
+/delete-node/ &cpu11;
+/delete-node/ &cpu_pd7;
+/delete-node/ &cpu_pd11;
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
index d96202e2afc6..93bed167157f 100644
--- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "hamoa.dtsi"
+#include "hamoa-10core.dtsi"
 #include "x1-microsoft-denali.dtsi"
 
 / {

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261121-sp11-x1p-10core-ece30a046de5

Best regards,
--  
Dale Whinham <daleyo@gmail.com>

