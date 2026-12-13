Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157569;
	b=QfVEHwtA29oNGwhwFQ+tDV21Pmc8Ss3oBO1L8lVZfp8l3+hdbj45dB9/4yL3f0SwjHqx
	 V2i1IFfTRbj3syzYc7zIqEfPuaVvguzg8OvJbtJTrMXy8uBIeeXkhe/OkTotG3zz7jVvs
	 8u5F5INP/f9aYzjPYjoItFbHW6YB8NpRZTr3r3D4nVlSbgLrPF4SEw7nQiP2fz18Ryz32
	 eY1rVtoquUTql9KW5mSEZeBMFF1AVXKQdigsYIvt/7UKdaFDT/DSARytiu50Uj1zEcOli
	 cXLOgYP++F1uDscYAaaqSrpb7TdLrdKk+AKkeW5L+N6OyKwdLT4yv6sf/tfgIOCC96A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
	b=QkM0EEUn2cz+q5DLbYuFnmcHBNpmz/UEl2ZqHvlmBvmB5Eq3c5psiwehaR1JXpMK5wWi
	 nCTXYb0MQLo8nY5g74AtRMEOw4GEorNU1anEvlWYMeB1pVPnoyRzijBO5mUTeqP4Pcpba
	 bE9ZlaXHMs1HDH2XGGxUqF6C7BVbLv9ZgKVv2HYZN2peI17rYOzLHDQkEVIKs9ognQwEb
	 B0aSdcEfNIzqjaxSazNYJ2swmNlhVQxGGiGIP0a9c90Bv7gwWdvgPXcwJZJmPtyvVqlpV
	 kiEQfwcWXCt4hwig/K+IiyvkmMin4266rE6z24EU2tDmSy/eSxk6GLjwwr75GNPrhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SI99MaGg;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B36E606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B36E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SI99MaGg
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so387530166b.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157568; x=1797762368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
        b=SI99MaGgOBqy33XDvS6B1wdc4MfkQrkLQRW9t3XEXH8qiMPUKFwZ3Y0jvVR9KCGtyg
         cnWC5gyMXEbps18OyrlPsKxcw6fqlz9aD4CeuCv1S3l1R1i0tZTSq6oKOgRPWefbLnW+
         U2GsMjMCpyuWbYicXg1XcipCnUPortGUinWeN52y01pza0YtWl8UBmV3A2vEuEHg0+K2
         1v2FIMEOSjClvEwxn4GTsWIAxbBU00Q3ObmcxK2gdd8fg5FTXJtVcKSwHlkjp8BZ9mZZ
         46qd3j+vpkHp5jpKYd0ZB3eei2co6Gh7rTreF/DaA7wePiM4mUeP78GaExMq4EMZ9Bgh
         SAyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157568; x=1797762368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
        b=vkAK6mo1leVHmSJEheAGHfdAVyrNm/hMz3rFPAE10mqocq0TLlFjb9BMxbYgDPuWKT
         7aQ1+qeTw3YJu/ino65uTL2JMaqbJUHRSipR/Y49ggNXCc0XDNpoZqu/P00uaOV0s3RD
         N6es3F0dwBK3zRm0/gzvFTffuGYs7IJXnqfwjAli5TvueuVc+T2U5WW1ZB91Hauy8MtP
         a0uQj/95n4JjGJBpSQEB1oSZ8ftL44bDSOjr1wSz2Q+PIvFJi8g9K9st021fu5oO8dyd
         hRldZkFHUwjHRF+7pPCQ5JURwvOOsa6LbXDE1LR9RCwfcNn/AQ9B78HB5UXx69Tw9Jjx
         AZ/Q==
X-Forwarded-Encrypted: i=1; AL+hErHMn6KAGJsj3C+7ZDL+9OFzlcEtDTlEV6LCYxnl6SwqHeKRCHzzzBaJwidJCSphBQ/QNdajgHMozXniBZCw@vger.kernel.org
X-Gm-Message-State: AB4q+uGlFktooM/hZzxQtcS9EE8KEcIv8/e4ZmxTWCFikoNTkNSRJ8D1
	3XfHrH/pSX2wF5LamwR8/M+qSQy7XnQv+Z/mo/EisU5lKMtBUKD2wIWYLIdos6RK6R8=
X-Gm-Gg: AZFdTZfocG5IQeN6v8IuDk8JxVDKhJ0sma8qA2WgazeX84OOGWy+yQUfkZaVBiQCvNe
	lME8COGZhGYfYyeSz8T7rZtAXZkUOrtIFha2ixWy2wIYH1/9uSrCalmhjpsqA4q7nmmRT/WYfwB
	EtQogLYb+NJ1lS81dVh5E0Y/u8dgpf5LLgu4iyrVR05FCmZapRV3f8072QAqtu8XND+9PBXb2V9
	XA4XyXuapVxNkRXwxQwSEdFeYxPCkkYxH3f5IrXSmjQY8fY3GyAvrXK6Rs8IFeYK3vKDdFrkBuk
	VIqpsEwHFT56MYNkw2urwUgnp8pyyRBajabP+Rg57DHmpZADB5qDcDdsRsxirBvqxm9o2zmuTfy
	fNxtDhnOtjNIgzOaCnzqsKhJi4JoKrIjcOXOwUCWOm6rN7VtojGtyCWSUvF4EP49T/jUZWPoRED
	C8sN4cT9MFAl0ImEWJciSEIvgteDPl9XDuMZB9Zz7L/N5wTbQyvaJBJHaUQa19sOetDTc7h0DUz
	IkAM7nQLiN/CtZaLSo9P/mOCubGFMaTwEWRwlfVu4Jrh9r3atOW6XA+S/8C01qKTPFCUWplyFJX
	CRMOXs0VsvYibxsCYmyknUiL2Q==
X-Received: by 2002:a17:907:d0b:b0:c51:e671:1263 with SMTP id a640c23a62f3a-c55edd67c20mr229386666b.14.1797157567587;
        Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:06 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Sun, 13 Dec 2026 13:25:48 +0300
Message-ID: <20261213102549.870390-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

The SC8180X MDSS binding requires the generic 7 nm DSI PHY compatible,
which selects the v4.1 configuration. The downstream SDMshrike display
description identifies both PHYs as v4.0. Using the v4.0 configuration
restored readable scanout on the Huawei MateBook E Go LTE.

Allow the existing SM8150 v4.0 PHY compatible and use it in both
examples. Keep the old value as deprecated for existing device trees.
The generic 7 nm PHY schema already describes both compatibles.

An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
 Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,10 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        oneOf:
+          - const: qcom,dsi-phy-7nm-8150
+          - const: qcom,dsi-phy-7nm
+            deprecated: true
 
 unevaluatedProperties: false
 
@@ -267,7 +270,7 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +342,7 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
