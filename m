Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335915;
	b=tW0S7I2pND/AihjaQg8KQijI/BS49ASo7CP05KJWFIaX7zhBrS0/voWIuKj9AGQR+HqB
	 KnCSmbBCVRW7EoFBv5ByZsU23NjXSGfdXSyPvtPFO3NwalDOdwLBrcE7Z3Vj+nmlN6gni
	 IOzfOeWs8GlZaHzg0vAQxbwIVnwfRbWUI2YQ7x56qgAO0eldV4OmldRU/p2UX6R/EguHt
	 CwW8sBRs7GfDj0DOlA8zCxtyru8F44e9OmeEgiOf4RffvplqWPkZl7sugbVHKIdaLv77x
	 Snc8gvHNo631I2X5y64YSa/YsF6ThQFC+FRtVK7B/T/SU69hx8w6Kb4r/sNT0l4GBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
	b=eANC6341zJX4PmSTqaEBAqyorGseqIbHcSHQUaRxfqCZ1fZZMDA5YdxfvvUcY27u9ueA
	 5BFlLuDXYZv6x7F90rhNdRWMdlCz7ldVDkHhErZjSrBADEje/9nScKwITWd0pS99zXFrC
	 SkVqQN4DWW8CZ0Sf6upNO+OCbRdpywAYlSKntV/cdzGTV/JVAw/77GEiUJETb3NVIoqG9
	 k5Q7QkwGmaDz78AVc27ZsZD9E7LW0ilcczXUGbVtBjBICb58KUA482SpaXUkmVmmJJhky
	 1orBPhEC5oQ5iUYJ7bFLfAJK/t9IPMg63TcPS5LPRPIgTWmLJpbkUbAgJRQaQka2drw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1reZlOV;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E66606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E66606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1reZlOV
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso122368166b.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335914; x=1797940714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
        b=f1reZlOVXJrUSFlqlmwpf/0qIb2vPZ2fvlmbbgRj5ThQIg8C40+X7Xrq6/o5el7AyT
         kOqhLC/Fg8ewbAJEuv6Sl3rtY5U45Jp+ViQgoqtmyyU3uwyiobcflm65dpsHHNihtyeY
         olCdnaSpuLMYtOl4yXVMTBvZ59nl7ms5PCk+jeOOM5ZyR2ZUJqZ7zYOGGVjjWmUoIhmt
         QHw3ybUnsSa9RH8aaFC5BY8uZrqJccqgOv45cH0H+nYDLTjf6A9Fwtc1wS+8XZUWUy0o
         eqHxjco0BmggprVGWO468ODeQQWqSkLGNpMdDAvrXZ1Z87Vm/3b7T47Vl7zl1u8Y0791
         kj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335914; x=1797940714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
        b=JBkwsrPK3RxYq+UlAze3lonioDbAtU3DjTM0Hwdd9mbufRXavfBsGZ8UYdHVdyO8u1
         6gHe26+wLIzr2/Z0wbO42sHuryC/6HJrMs01W4YvM1A7DXjAkZIiXsAy5gEo85+YkoeE
         05dT93TTxvKpjJqY+kmYR/6+DFh7ExzHrhLOEsoK6AzUJCM+ZXL6RlgNkzNpUJ4rmmPf
         7TZxqvkNFxgUhbA2Lcv9MS9KKFC74R3sncQrb9iD2QocgrL3gRctR9S9v1aK7b1WxnY3
         cpdqZM9/mR5UvvErtG1jhBIC2ANnNTeqJOQsdNsdZp395X5NcpXbua/wlUf1vlhsUJC2
         Fixw==
X-Forwarded-Encrypted: i=1; AL+hErHyFJoLd++6mnML1l+q125TkP0PX/zwHdat/nK5HoP1rxIeQcqMyVlCHhdAgXMTypaGZaruDNBZaaIlIr17@vger.kernel.org
X-Gm-Message-State: AB4q+uFHA8JuOIv6AjVuwENXpNRke7Wp/txjRCLgvnGHlaoAj9olJT1d
	tCntQCj/nloHIRq1LILMAvM7vkjV5oC/RwoTxZSZu3/jDdZdBIifKlC9qUpex76+E1U=
X-Gm-Gg: AZFdTZeBqXUQw5ArTSxTC9emtImZSP6kCDWOEyIeUdAnamMQkF3LxSj6xQwJKNV+Pha
	giLdsnRikt3a8DcxAjOAMfIi5fWFV8PsqocIcJ0HRNDu+spwIjhOBFuVVZmYqrR0vMW4tkfJMh7
	nRnDF3ALBn6R5D+dGlJ1gAnOd1nLig6bLljI+SaqqvL5VxddQavYXYrvQ1BKMke+lF6N6T1/gN8
	SwDBlr7o73JZpnoK2BWLN5ZQSDa7ckIENFnsEqI5SHdxZsFrDL4KIsCIUeX6tu/kr2SW/SF48mg
	95RwmaAT4ycHp0fXK7BfgE9qGYo2pVNAyJtcsbmu9O5HLuE04lovz8q97r8ySa2Hq678dv/LNQ2
	4tLyoCHAmqrZ4c9l+AqrlB5Z2zbD8VThHVseuWIQ+fYGt//wx6tQtjFsUKhlyGL4bMiS7LFJmEE
	DyXJaf8fNob3hTOkuzG4vybJGr5CqUu4beWscVx7Mbb9RLA+EXJc4s8T/8nGauxjpwcN4iN+8IQ
	YEXgrm4SONgyvvsTkYyDbLBzslbRV/eNx8ZgsrFDdmfsVb/ut4xq0g8YEIhdQsJkO6XBurMYDVj
	P1szgsRRVI6NcXxs
X-Received: by 2002:a17:907:1a88:b0:c51:f6:216a with SMTP id a640c23a62f3a-c55f39b0810mr603486066b.37.1797335913366;
        Tue, 15 Dec 2026 03:58:33 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:33 -0800 (PST)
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
Subject: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Tue, 15 Dec 2026 14:58:26 +0300
Message-ID: <20261215115827.1302369-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215115827.1302369-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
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

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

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
