Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896653;
	b=4+ZiuIwquDlcPFQe0Vn4ZFW6GJmbpa/DypWanxoT3OODwqkaac0jTIpU9uV8VrzAHDsI
	 t1D7oCtJnhoRysSXp94KdAslodTq7c4VHv7khv4cKMxbiCyo6P097xNj0/DyLcAs4SQs8
	 cOOA7fNY1W9F9cOSBO4o7oWH9AtUQyF5hAFc+Mn8tyG2DIQuBcYMNOOKFNG3fzvpW+Hp4
	 lvaWRwwLlobJK/P63RAWscaFIqsBZDUkP8tEqXc8bIAagr07pqVjCB4XRgmMuN62AGwwJ
	 oMmRyvB/E2oDWFUR9z3wuN/Z0if+oPE1Y1mVHS9sG7kR7fZpt66NQY36X+yxpPUOCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkYfQd0jtIy75H8JxmP6qxCwyWIxL2uoNkrShbMxp1s=;
	b=FiXfQXXsc8HWZpKQSxZkllFu5OZOsx1DAnZwG036xuJpjYmYa5p2/CVTDracvfAFIVyL
	 iUYXrbcbyA+eO2SMGPAoz22wpZTC2urja49MnjT4dHN6VGMs+Gng0vtNJ74do3UJfQLLM
	 eRweFoBf2iPvy+pQlVRPX9WKbLxQ4xckdHyIaQvPB/Pc2K6zDbGzCUNGC2qqzTRowFNvX
	 128H7N3w18DwYTsuDLrDNRbKtUCTytTiLKHbRUMxA1LsIv7Sp8emslTSnj5F+Mi0jlyvr
	 pherA5TeA65wsDArYU3Hx4Asd4DaLVQOsQZSI4s4cE+yAN7qbpIpFyukbMAUL/BwCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2sVc4cE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4561A606A68E
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 13:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4561A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2sVc4cE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso41546965e9.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 05:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896652; x=1799501452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkYfQd0jtIy75H8JxmP6qxCwyWIxL2uoNkrShbMxp1s=;
        b=h2sVc4cE9fzlnMBegWa/orgJdl+xPjYky8pC5luFhIJkiWDy6IWbV+ZfioNMTbcYFc
         MgbRppMew7W0ErT+1aHHVvk1iiZR5lZWttBLwvk8fstcd5xK9OlpFrjlV7jioHRrdZOg
         cqFD33+Q8DoyxJbOHgSH2YuI1DgiFj1SkZG2lp8m6rdVhHo7shDmGYTni0Lx0iDCeCLg
         LgIhXSlDrPwsIhfuQ6NQvwbA1Cwer1YjO5+EeVqwSkbBUU7RJj7mtHNBM5obZMbl2mvm
         0OihypSKNNoGkCEgt6M9Ib/PTllPf84X0Gb4Y5fQNpUNkXmB/p6Fl71ANlWRzu22Eypd
         NT+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896652; x=1799501452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkYfQd0jtIy75H8JxmP6qxCwyWIxL2uoNkrShbMxp1s=;
        b=nOAqNASfmirIn9dyCoXO/3MWxZykAkCakydO2Tm3WPNQ7DHLPM3nAR2xRefFYeku9N
         qBf2jwD1DrDbZSXbr9YTptWPpz7t/jjlDOoRNQldfPg5eWh55RRy7sKt86wuGGz4/9aq
         WVJcQ+ZMWTv0XWLvZEzEwvnyxulrAgMFcv3AGWttE33onc8DeMR7ldn1dzRqtvcpWZrV
         GijaiSA5s25+ggUwg65cvByAhtV4obhoN0DFCMBCH82sLpD4hQKm8Spd62CODwPn73LE
         wFY82Pzd3ol/1+GkUV2mxAkZ3MErSNfo/yjIlGmAPOW8SsSMyccz8pv6Kb3+FF3lOlbf
         Ip8g==
X-Forwarded-Encrypted: i=1; AL+hErEz8mvS1cGkP0LZN2y53Es6y53e77JxJStqa4PSAVxVdCukyYpStaJcylayUxsqU7JZKX2QAg73HGpvh71Y@vger.kernel.org
X-Gm-Message-State: AB4q+uEA4HdApiaZs6UBW422gSuwt78DHRUV8NciLu/m57Ee2T1+0qCu
	dhvqGi+/aQnC4O+OodhFWyDCBuOvzKpqkf5TD2xB3LEmOaMPNYueSW2Q
X-Gm-Gg: AZFdTZd9iXhUuXXf3PoVyxLDS9hIFt18n1yHG9qshKwNA7uF5xRFsqd+fu3zFqTR6ZA
	INWOXLGxCaA7b7RsleM+7B4v80lNGYcKO37aJwXUwUD/PHQgBhdXX16oa9Slu28ieda5ehdJ5w/
	sLlO8I5FYLgAJtcbaV/FdWeID9nYUtrX0oFf3Wn4OYOTPNvIGXC0ttNL6WCdwBo1QtkKIOu1eMS
	rmTkifHL+ZENSu194mF+KDSce+630eHpumH6nbSvI7LqCtePkjVjTeY2wyX5CT5AZIBsA7Zlk+u
	2zo/umkYCjTsxFRjXXCCwSg3nt62ulZ3CIZtm7FI7kTjZWZz0EEOnxJ4uv4BFPhIX3wGulBN+3/
	NHX14c2XFEK6vkeDbkCncS+nPNcgtI4SWN/XP4EDCOnFOxwNWx0ncC287db5fD2kg4WQFP6AFWh
	DYMegjBCfLrjZ8QhRv7mCrqMJpOTddA8jm9uAArwwkjdfgyye49IKfkHDdPyYsQ1d1yHpe6IG7d
	VzaBReuu/KPhQ3erlbV+qHnvWPJX4vK8ZZ08akOCQ/CCr6ih8xDDmErrENfzYxTSA6K7zlV4B+5
	btZlRh/ChoYu7w2QfeTdXXoig/h6lC2ixWvwNMG/lGBK
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id 5b1f17b1804b1-4bf335730e7mr299974785e9.33.1798896651639;
        Sat, 02 Jan 2027 05:30:51 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm900657255e9.1.2027.01.02.05.30.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:30:51 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
Date: Sat,  2 Jan 2027 13:30:35 +0000
Message-ID: <20270102133037.6712-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102133037.6712-1-illania22@gmail.com>
References: <20270102133037.6712-1-illania22@gmail.com>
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

Document the xiaomi,pipa-nt36532 compatible. The Xiaomi Pad 6 panel
uses an NT36532 driver IC and requires two additional 1.3 V analog
supplies besides vddio.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../bindings/display/panel/novatek,nt36532.yaml  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
index c1ab793dd..4e56707e2 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
@@ -14,12 +14,22 @@ description: |
 
 allOf:
   - $ref: panel-common-dual.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: xiaomi,pipa-nt36532
+    then:
+      required:
+        - dvddbuck-supply
+        - dvddldo-supply
 
 properties:
   compatible:
     items:
       - enum:
           - csot,ppc100hb1-1
+          - xiaomi,pipa-nt36532
       - const: novatek,nt36532
 
   reg:
@@ -32,6 +42,12 @@ properties:
   vddio-supply:
     description: regulator that supplies the I/O voltage
 
+  dvddbuck-supply:
+    description: regulator that supplies the 1.3V analogue buck rail
+
+  dvddldo-supply:
+    description: regulator that supplies the 1.3V analogue LDO rail
+
   ports: true
 
 required:
-- 
2.98.0

