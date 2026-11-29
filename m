Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975338;
	b=fUS+aTDU7CiLd0Qe+0n6+WSOr1fPR44/4efUiat1m/B6/R2HWz90Fe2FkaIWBpWqfesV
	 CvTxgeM/sMOgG3Uj5GC2VYX8ugqzKuQdXbyNjwCr+szG4u2S6ODe756IVCJEBCDvwSJoF
	 UwlRf6WAJTH1CvvgXfq9Cs090pZpNm6ko0Ke5UOE976vAWwE4nKV4p5i1UriTSmA2mRZD
	 Z/S5C7kH07vLPd2tCOvztStis5KVS9P/KqEZj6FWfP/v8XKbF6PWFmLWllFwk9S4CTrpj
	 xlN8Xlropi1mDsHbE00kXCEhOUJCL0ZuUfPlUH2OONE8cab+muGLi8UIKMprBaEDSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4t/HF1295YMsUgvj2lBBt/TZqZQPtxpWJFYb9vnMB+A=;
	b=28khEnsJiDLLbZ630Rp8Fh9w5k30hP0bP1rQSPq/tHo34ZPGmHycVJoYbeq1wtLwqrht
	 XrxhLjxBloPzffUK1QGYEOxcPXI3SxPKjxn5VuyuAiJs3FT8mj54tkDRKGqbtxcU5SVxf
	 GNs9mSepl/YCpBr7qAzCdtvYzVZdIXOp+Y1HXaxbkoIYq8EBgJekm0A6EP0DqgS/PuzKL
	 jhQncyo3fSVoRRb8NiliT+VBeL5OXeDg7NhzJDauvf37iAwd3ZuRGGyIV2Kd0JMrJ4nku
	 SLhRq6Fuxwx1iC+YUYLO1lQhOegr+lInoy4j1drJ/jIJCT26qyixNaGi7cLNJTBR/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=aiN0ZrVx;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC07D606A33B
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 18:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC07D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=aiN0ZrVx
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 9B3203F2BB
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 18:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1795975329;
	bh=4t/HF1295YMsUgvj2lBBt/TZqZQPtxpWJFYb9vnMB+A=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc;
	b=aiN0ZrVxa/pS/JfUjVmpabDHgUlOi+FCpe3xlfJU/dE+nRx7x9lJjOhz4x1tPMnFH
	 irEpze2CA2P1hL2rx6i4HU8FqDeqUi1q1XePpyU+R8g1lUo/lETeppKMMmL8WhEULV
	 sL9XFlXO1xymiKd0Rgwwblis0ecKV9bV7v8kkSsmhCW2PxtZAMfT2izZ/5DTZc0K5T
	 mjGEsdUWKpgTeFkxHZO5WPmrrneOhp/+o9PAyc8mDVClzdAlmNgifOTdH3p2og/mF5
	 l163iB34yHoLyzjjjfEs6jtofkZEHgnTs2ibF8UlujxpS4gf7YVLxyHB54o9598ZOG
	 qu3kHq6QncJoUFjGIM0f+BFFizU6AI5ZP4dxfq52S7Rq6qYoKxCAO+rjRpkuKoyZMV
	 BbFqCwiALcnG/qLsg7/YTaGK3WGAk46Bl3Mvlhj7Z0tGLNLM7YpNkXC49qdQhmgXni
	 oQKQ5bqbaSGxumP650kZQUkukxF9guANFSpMIUcjEyLHUyfZdvSWmvW6hu2pPtHsxk
	 kt2jG/7FvXupbwaL2xXDVk6xibAF4hnpyjqupRV/nXjMlC9bCApHdZMfHHBlz/YBqk
	 5FAhHFXWhqtDgjqbOcCqwVtWUMgzl4RD4lnzJmvhQwO+ggDGFjWl+Q+uQk9IujLsL7
	 gQGiXFZ7LRT6i55/v2FRzDEQ=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso73969685e9.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 10:02:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975329; x=1796580129;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4t/HF1295YMsUgvj2lBBt/TZqZQPtxpWJFYb9vnMB+A=;
        b=lzjYzeP7KJPoPTOBHhef0hJC4O+sKSP0TePT51jSj8V//GRI/ZyunOY8++AT4adbOm
         5N6xlbm/hv2HCpF3PDjl8eJxRlJwwNJrbZdGjL66HqMQHIEiqOhk01lg9/cW3IOYLgWt
         9JWzHbprxmEDxLPJcrPohg2H+ZHopFieEExX3FEB3zRWSalsJeiwwSMl27rW94LHoG+4
         WZtbpq58mvBgG7FFP78m8658cfO8PkbwCmVmGyGfneaN5qZ8uGh3X2JmB6e5cJ0BMZAr
         gHR9My52eYoMiXrxGxYlg8JwheRdA84XEqKP8uKMv/M/Q7lpwvT6Lx7UP+Quub2Rg5Dq
         ktcw==
X-Forwarded-Encrypted: i=1; AL+hErGqD/i/sG2Sv201ByFJWLJDuLsAsdIxN/uD1+y5/gcs3oo+hfFS7lQT1eQPGZs3Ih6Kttl+s19RnZEln+3a@vger.kernel.org
X-Gm-Message-State: APuU4Z9KTD7K6jXCzOHDblkewIGwoleF37xoVnZT3qWBoJ7CLoHOjB77
	oiTP1ub+w0wYx2vAI1Ng7Amtjez4BCEo52673nCPQwOyiZORnxbHTmJ574gDzLuhPtWwyzb1jhk
	3mDcQ004ChvkRyB6wbL7r4WdbpJAEwAUJnHInWbXGkEy0xYHtbYUOsHBgCbHwZ/9A3dS0NcjdDM
	HKU3zrczA=
X-Gm-Gg: AZFdTZf46OW71OymISmP7rFr9w+3A4OUo+ThHHsT7p45Tjrgq7aJNmGAIyFodqER2Ci
	GUIZSrEnD4cgle5DVBKlErTjgeXSibRk3QQIriRUv5+5mE6PDnWGK8gkV6YsmB5oQnJVQF4JU9N
	Wt0ldzhSPQrVygg6PYtDkISSJh6YwtH/PtS/6iPf1u6iSiv++Ff0QWMD7ic6zDl1uuaySydDeia
	Yw/GxD1ub3sh9yq9YhKNPLADYeNaJ0hed5lkWUAET+u3MKPTDRxyoBtjxZosqwEX5sdD9fc1Sds
	UUQvKqFLEQEObU31ZoWSYJSGteB32JmTXPKBI3CCYTvsPYxHbrMJh87uui4F0Y73NI20nYGzqfO
	VBVmq2q2Cv/wFHOpWnH8HKEAvYc28eonxHTahqoIv6TNn3xMemW3jznLeg10zo5vBj65cERKl5M
	sLdRdLtWkj4Z9Co2gD9PdABxpHiBk=
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id 5b1f17b1804b1-4bb88921468mr607578605e9.19.1795975328360;
        Sun, 29 Nov 2026 10:02:08 -0800 (PST)
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id 5b1f17b1804b1-4bb88921468mr607578135e9.19.1795975328042;
        Sun, 29 Nov 2026 10:02:08 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-76-124.dynamic.mnet-online.de. [93.104.76.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm969436675e9.3.2026.11.29.10.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:02:07 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Sun, 29 Nov 2026 19:02:02 +0100
Subject: [PATCH] arm64: dts: qcom: x1-denali: Rename firmware to
 adsp/cdsp_dtbs.elf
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
Message-Id: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs2YSW40Ir0Jc1PavDoFCpt4Sw
 rtbdfktzlkpQwWZumolxVOyzKnA1BX5m0tXsIRisjt7NMa2HJDcKBxFp5dTcHIT+GCi3zcnG5o
 YqKSLIsr7t+3Pf+fHZYC/f1+0bR+yxsXkeAAAAA==
X-Change-ID: 20261129-denali-firmware-name-41fc3782d7fd
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_de_Bretagne?= <jerome.debretagne@gmail.com>, 
 Dale Whinham <daleyo@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1502;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=53fs5HeMmRzl61TzXRH6HiY1TE7/PK8aAFxSIE3xn3k=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDGiea6HSh4UBo43BGo3MP6mzQ10ao8bgQWMXR
 BEhlFG8hCKJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCawxongAKCRATSY8DLM/p
 2iriD/40qHjYKsCi4lqDNd3H7hSxO3hvtHmcMa1k7Q0zC7zlPq7w2TNj/VYcvzTSmQ0k7ZuHe9L
 9qUBn8b8tgBfsAVubSQPSSClCFzFisI7HfMGh6KyDkxCc3Y4Y30XMbmKqR7psNl5a5TYBPDY7xi
 0vDyzu8JRPV29fNQTv5i5xIVE4ibFUek8DQ+9TErlqZqPe+jreq41ZZ+NECFyb4UWoiJC3CpxBj
 tDhVXrjsRZkACVMeP7p184QZjicxrqXn2EhGzKmHZVA7gZnPUI6DlDljkNuPGphJDPDT3TOimid
 q2hOs7O/W/p/96ySLisUzXNI6Drkz3/O3ovguk0Z7F2StkTGYaCI/iZORM5t2YWwCUxul8wyoZj
 x0Fzjkb9pUr72KJWum8Gv0GaPSBUoqS78No5zBm7lewz86PZ6JF1eOJ9zwNIrPANjxP6SUC0WT2
 3NNkffvXljF0UcrzOigelWpBUSZOU+dzHaLJ9uKf1gTgtHkF743JXAqp0xBcJWuooqZeFPPTy5r
 FiPxonSI1fSoadjZ1QQ5z7MM7OpY/mU330m66b2bWW3fnN6e8SNO/2FAH4jOVzXsMhbEevHvEuE
 037A/NCNwZvvXifi2fjHpniDbdjUtSTTNDux+tghmzL5mYIrrqUS7/gA+32arxQK9QAMXwTdnXU
 lK5M9HEHvpp6dfw==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

Microsoft Denali currently uses a different remoteproc firmware name than
all the other Snapdragon X based WoA laptops. Change it to match the
Windows firmware name as we do for other devices in the tree, see commit
983833061d95 ("arm64: dts: qcom: x1e80100-romulus: Update firmware nodes")

Fixes: 0d72ccaa1e84 ("arm64: dts: qcom: Add support for X1-based Surface Pro 11")
Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
index c15e9fbec197f..cc7cbd46c0d7e 100644
--- a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
@@ -1107,14 +1107,14 @@ &qupv3_2 {
 
 &remoteproc_adsp {
 	firmware-name = "qcom/x1e80100/microsoft/Denali/qcadsp8380.mbn",
-			"qcom/x1e80100/microsoft/Denali/adsp_dtb.mbn";
+			"qcom/x1e80100/microsoft/Denali/adsp_dtbs.elf";
 
 	status = "okay";
 };
 
 &remoteproc_cdsp {
 	firmware-name = "qcom/x1e80100/microsoft/Denali/qccdsp8380.mbn",
-			"qcom/x1e80100/microsoft/Denali/cdsp_dtb.mbn";
+			"qcom/x1e80100/microsoft/Denali/cdsp_dtbs.elf";
 
 	status = "okay";
 };

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261129-denali-firmware-name-41fc3782d7fd

Best regards,
--  
Tobias Heider <tobias.heider@canonical.com>

