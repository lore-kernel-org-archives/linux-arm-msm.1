Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130753;
	b=y8OnVAc9FIyTEeYQEJA/+sjJuvFFekxmgewAlIniMoSMY0R/JNfts81Vd9bkP99m+ML7
	 uZHLGH/7WNlHpaPEk33nH1/5q1xUtDUeaSJHxwEQV/p25JUAh97vds+PryoVhY8q/8iVW
	 f2Y/1KjymAcj1iqzoeUJM32PIfGa/YJJBspG4vawJgDJiGnh/qHnosueUTo3Nd8Ep5h82
	 AnTj8yjdEqNt1gSAubg0eShm4fPWW4ogycwh/yoXEeLYbGofeTmLMajf5A522+UctMSBG
	 kEC0RiPXrHt+tfE/qR/QY/Kq/HEJWTZddqjuPLwvF5RLcH1y3MznyafqDA9jFdv+DyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
	b=EBoiUKwpV8BDoRLLFmdTUFTbqmfF7hhNfTpkUk50keKnEhJZvuRMBwFXlRVCDYjpD/3o
	 K8OH42xmAVbfEGrBaroSEabpbvL1j+f0jvpaUV7XLyPLIzK/Jel41ebQ8zx0btehqpHnO
	 jxspj+kUDg5d0hKh6fCQuHqWKWrKiqPspEhpnce+QbGiMUDHVbxoEDKyTCqQsybEYiFgc
	 tR//GdG/wh4kuVaBVKbZihMX9SRN2gIEmb0CSXiFa82TQtN7HWrl3ru8u4u9g3nGq4hEb
	 oliNu/c9DtUcIwT4NQrTBcAJo6jN0UwgKoXNYLCIDl78eZmHXHQBqRdqWlVMFEJJW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D698606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D698606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so80876375e9.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130752; x=1796735552; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=jEW1V2aJkmdd65Rt1H21gmjCrNmt1YBpg+RbDGKLiqwGuiJWFCfYr8BtkDimfEzt6I
         F5IDCGzz9MzKoiznT7Hh+IMVLYuG2OcxtiANa2AXxsntbY8oKijWcyYX5ng40wk/LLs9
         oHr2WYNK2tAXEZPcV4nKT72jctM7HrECOw/Pw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130752; x=1796735552;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=z0tGYc4Ia/LqXl6QBffa/zCcPqEV1lCPR3qoIm8DVode7nmUZbuQnje+TCq5Tsfc56
         IPl/VPKtxSN6vhXZH0i2TWVJDr2l6fL345x3ACil9kAMyI/VrRvM+J4wedZXgmwacVHQ
         zyzVSP0Xw66NWZuaBT+DB1rWnjYpAtG/Np297lGmQtgcbavi0LXtTVzMnJozX1kcPqj1
         lUbP87TiZftdMrIl9i97DFL89Zi+YWQ4dtTkki6XkULIDnk9sL8QbK8eppm6sJYmLxEL
         sPAjUOfvOUCDjjMxkScHM48vrv0MxoA69pIRbkh2BkyyjFlk9xpunm9DhA3YR+D6tuSI
         40bA==
X-Forwarded-Encrypted: i=1; AL+hErGnzxXmb3O9wB8pdWA1kOg1bIF9lybsP1TX3yGCvTbIhg1XCR5AnLrsv0p9mpHtRbbBZw1MVk7rvN/1isjs@vger.kernel.org
X-Gm-Message-State: APuU4Z+goHIEIVEwQ3yKCCIqwEKfBSGUCVXKsWGPsXpPn6fYa98HlCZp
	x10pDf2lwEn1MhMK5S8ri5fAxdzTAc8GgCbbErDiqmc3iyejNlU7ESnLpQTlAktPAaK8g5wBLeY
	tgUSk14brBuFafIBodfK/vpKu7shEveCHLSnJ8XosRRLHQCz+M3UFCJiHDw4s
X-Gm-Gg: AZFdTZf8+iynPILRj73dJaImFSlQLQpBImk3u2eh9oZwoIrW+6iTDnJwrVibegA7TWK
	SOAfuyJgcK87QOOHG+HLNiFNMtaBHvkCukdI68Cd/fiJlC2H+Mhvx7XjZe8skp4/ViazLBSjIaC
	J7l0lcxCHWJnLbVnjHvi8TbcJ4HkF5DqQWlt/UCl/zEPKrb7u2Lkcc1oPQGyiGj42J9JUA9O9bB
	r/A0tSooh94zjbFeQ5iBhvXSOE7L+xAQe8EhP3nY5/9kmPhV09GR6pW6HqThlCWTxOrwb5AR7bR
	3UQrcjY0ieejH0zvfAw4W4MN4Mf2OGXrTi3xKyWLIhQiwhP3yz+AZiX6rZcHL8BUwNTFMV9lkPD
	MB07XbaKsHvsxJqaiqlFUY4D31Rq5lQj48aYkBcHSurCP+KMEmg1AX1FVLHq2+m4QT7MUfx7JrU
	St26Eyi+hol3fXQ5aiwQMOTQnXohvWtmdmItCXfiBtMCTyuued9sHqpZfpVWQ1xeWvygJKbERSw
	++zaHwazuSLucVIQVXtRdxC7ZSfIgrwkKOLzkd6HCoeFU7zrJwUiQQ9gDD9TzzRE/t0AUZRPupP
	/5ccELAtCqhuwuEoZA+plzX5VAswGOQzwmWNYt8g5OYKXXL4W72xQdkSIxr1cw==
X-Received: by 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bb887c3afamr783584545e9.3.1796130751671;
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 4/6] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Tue,  1 Dec 2026 14:12:07 +0100
Message-ID: <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The ANX7625 driver registers an hdmi-codec device when
analogix,audio-enable is set, so boards wire the bridge into a sound
card as a DAI provider. The binding does not allow #sound-dai-cells,
and with additionalProperties: false any DT doing this fails
dtbs_check.

Allow #sound-dai-cells with a value of 1. The cell selects the
hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
today. This matches other hdmi-codec bridges such as lontium,lt9611.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
index 6ad466952c02..e9eff7b43806 100644
--- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
@@ -21,6 +21,9 @@ properties:
   reg:
     maxItems: 1
 
+  "#sound-dai-cells":
+    const: 1
+
   interrupts:
     description: used for interrupt pin B8.
     maxItems: 1
@@ -226,6 +229,7 @@ examples:
             vdd10-supply = <&pp1000_mipibrdg>;
             vdd18-supply = <&pp1800_mipibrdg>;
             vdd33-supply = <&pp3300_mipibrdg>;
+            #sound-dai-cells = <1>;
             analogix,audio-enable;
             analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
             analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
