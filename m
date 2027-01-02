Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888958;
	b=lxsO3ldgnXjcIlaUG2q6kKgKxbdf+mffbfRRaW0sUTbEL85xl/Ed1AB/odW9PCslgTkG
	 kVKS7WJdwpSgwUIg322FWOu7l/rJURMBp5LEdQIlnVzikQbHM+ow+08vkzHgedKu+G+RR
	 pQwTj4Bt2xpO/XGN7kAKVqVUNDPEEC6x+3DtBRvTvM1Ft5fijRhS1L/nX+HGxUVRQ9YWu
	 Qn6dk9cqADvUSgHj/UkL+JJppW7VGQppMxe8X2r+EkZb3h6CdIECoM0/CdT7Xx7h47+fj
	 Xp0rfBewn48MBWhGCzg3lrVOvJoEiZ4XcRBlnK4T2RRs91IlYdU3f0sC2zxg/BY4FlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
	b=W+ihwRCD7PwPostab/A44mAtOLGV0rwBAfPMkKl2DytZ1PyHHB0JtKgfcjutepbsPVq2
	 SD7K5aLhH9vaG6HwPGwAxHqeSD7Gud9uHLrjCjF3YKa0HYERVYxs5Y5DhTDuRhgJ9Uz76
	 lUPXO0huQZf4rPhavNAfaEX/L/lpZNSR4uvv+XBcSsnOKuu0JqBimRoQWg+eMMsC6iGFI
	 irLsG5HQDV8jlopR/HXcsAuMPsh5d8uJNYS1maQRHbQLQgLCdujXsQdy/vZBYzo2HPYRm
	 aj3c/nAFbsiiLy70De6jonb6i+AlafqLV8YTmwVAxIzfBdGX4/nRqOwCAx5fmmcI5OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDKBDO7z;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59331606A68C
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 11:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59331606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDKBDO7z
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so62764955e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 03:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888957; x=1799493757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
        b=cDKBDO7z48epG+HFgErbY6T+PNWxpcodaUFtkdlhmZRN2ElojgqYK9KoCGh5LK3zbq
         4joCapUSXjPGirOpquyeKgdEIAU0O7JMBlihO+akZS4BAoQ3oD9TqvOFrBsHaphKexlx
         mT+7QTEBfXp3z+ABkAou0RKXEteq2JFMxlISY9u2BkSvH9jxe7jQPLf8K/Zb2luJCvOF
         j8N0jg9hZtd5SoYp4YHD33QqeptyYXoU5STn0pwG/oMbMpP4XzKsByebXPVxO6TFLA28
         fVC9wyx9IedrMmCuHva7ZN+pLDEvSMYePka52PBvZ7XdGHRFYwpPTcZX1GS5ODq0qrkP
         e/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888957; x=1799493757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
        b=CRXL3Amx0CgR/HYoAX4oMLY1scfmOUnXM6RiR4jUoqxLyxDUmu5NwaQW+ki8kij3Ps
         YANUfjNhtkLx7q8QDhNmyR7ZHkscA7UXzj5x6eqi1VC+QVdAewnTPXstj31GqEtNphMc
         iHbKt1oYELrvnbp3T43daIqv73mJp3rKJHnoAuBwZeUFzYu3RPTBHywVhWAeyxSBmFJC
         3uBPDI2Q9TrcbUaW6jGIz/CKRdD1mM6EZd1JDmwd9DlCawVrYDTzBSGlWTkjQxPxTt/V
         Y2uGnVs8hcEsTutD3eXr45wIvXp8NDKgua9bgo7MweFBzVsqS+zHP4v93ClN+/iyF4Eo
         xVuA==
X-Forwarded-Encrypted: i=1; AL+hErFZTU6iEs9meQmys22rnKMB/F9LOWAcF2RJuIn1tcGL/KSb7DdTuRjSeeaXzpU7FIc7F6aPzDGOgYVsmI74@vger.kernel.org
X-Gm-Message-State: AB4q+uFY1qHCsUt3b0ZN3klh+ljCA7SYfFrf4Hb9Ybm85eLI6K2DOo5e
	I05c0y6Da60NeCi8YcvIYEDutsiuy6i7B+egXIPI7OyoYjNws/xeDeM8
X-Gm-Gg: AZFdTZf1zHH8Nim1R60L2J82CFyvZQIjVYdyc8Ufm7svskfgVISCT1WHpoPGTp8HuW1
	uPdf3SuBiyJgpiHMnemNz7BQfPz7y5yw06yr/pt38x6OIWVuVLL1TKto7hirf0oWhR5RLkgOZrT
	fvV5D9bvHMqk1zx302GrQIfG8TZfoKyvLIT5YQyVkbTREZRhBENl39PL9e04u/eCPsP9Isx8PUB
	2zUvZ8haLTSPHHj7DP7BMWQ0hW12C6KyFR9upDBbrdSVbhTMvt3DyZXdiFVZbO5DZbzw/ERFioU
	XmIU1VOjzvhCmBoqdFFhsK8UbgKD3jkClhWJFvKaJ+V7peoTmhTnE8/sJGm03qgecCraU+wXVfo
	eP2WuQmtq+g5t1ADSDm2zUueHREWicAnyFf8EQMEsJESTUvBmX86Sg/SjcP/hE10pW97hLEsY3c
	vzwXCtsaC6jKwsBRfOG1JEReAKbh+wJlCVgp/SzbZ75lt5xYX1ci8p634W7vRQIzMk9KJomU9JP
	KaoJ+Og/sBWyWFeqJxNKGO9LDI1z4oM8oLe7cNzay2ctnpq2xP7gg79fhjnldm+cVxMUs650WzP
	2i7y/DG/igb0/0I8nA7DfLDk5I3wBirsIhRlG9ay8WnX
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr566435435e9.4.1798888956598;
        Sat, 02 Jan 2027 03:22:36 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:36 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
Date: Sat,  2 Jan 2027 11:22:19 +0000
Message-ID: <20270102112221.5509-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102112221.5509-1-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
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

Add the xiaomi,pipa-nt36532 compatible for the Xiaomi Pad 6 panel. The
panel uses an NT36532 controller and requires two additional 1.3 V analog
supplies, dvddbuck and dvddldo, besides vddio.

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

