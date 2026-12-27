Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376100;
	b=BkeSRX7jHjJdZg1l3pOHMrvKkZP8twGydqO+OI8apG/QVHQYWa4i70V8r70YD8/L/Ipy
	 i9AG1QUEMaS3NDFNdzWQC5LrN2wh/yoANwjP8nJ7eNn61IFKJrfttPjsxC+gjD4otRY7Y
	 L//hTsu4qFw8ncNCkfiAKfYvYy65j50Rv6lfx2Qah4HEYPlwjiDoi7BGCFcmKIqaXN9Ok
	 9+aVqTRp6yiWXcywJ/tNdWTd2DwH8Lk4qCsmVILe081TiVKKwhG/li5gHVDxiDLR5RIV7
	 Dqrvlkc5U4c5mzdeOPZVKEjw1UzIUTc2TAtvsJw4pF0xlLE9uEmJPSxqZSA4Y4qLb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
	b=Vu5+VHMc6JdTpxqzgm5rwOT5FJ0MXu+oA09jFEjdMXtVFg4bUWGNPdNRhsB5mOIfQFJx
	 T8Svyz2KeIEGLfKgR7KPOO4eRhQiMirybSF53Mw+dZrXblUQikA70ynEy1UktcSPFI9IZ
	 Sg+gNtLryDOVZoGUcL9kTnAxM8A6iSbC2uBJt6kxiNT53Gq1bIKsymaZF0H9ejdFoKzv7
	 yXbF/A6CwZuIMoCNSJby1hX2YVmx86SHysfZxPsAn9wNgSmhAAU7VM9mP8sDHaI9v8rq7
	 jNDbAethC0KsNjOf4RCAj4dXA7wMhJt7+55IMzyzXlj59ai1vufQ6MFy1tpvMnzAxxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YRbf/v2l";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB2B606A321
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB2B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRbf/v2l
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso8412427eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376099; x=1798980899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
        b=YRbf/v2lue48ejybAVGpX7aUYpSmJ6RQ6h1UTpaY+OgqwEwIO6JOdouQzHMVDvZV4y
         dU7WH/zh4YWAwcT5l/GfMeiYcYdkjmhM7Gh/QIistWuWhi4eUipwf5h+LKbKaU1/SZVQ
         D5DQdO1EJ2rWucXTj7WdR4IwCMbOmCC7AEQrSbPcxleoOGO62ABSdIRYuZwzdHTbOpX4
         5DgJdxOSjBWYC34jopxcP2rISO/T7Vpz1wfR8Dhrmj0A3Ct3W0hXU5l2qG7pOiTFIEu9
         vO6IM0Sq/gJP8PPSfMWBKcLAFcxR9ZLe50xrXLjvOKZzc1VZ/bTfVXtHnG1UEDiDtRSM
         Rh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376099; x=1798980899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
        b=wHBmF9E1aLuBS5GZyGYT1pphuJwwsrcInINs0EDX9YJprtwEK+k/2dTpetKtqW3lNF
         ZcmeO3WT9/woAmU+p7Y2lp3fayO7e8Fyvh/ZW1Mxnl6USN6NxI73cuGI4PdRXYxgM35q
         /sziye4b0ehv6uyHqxQgvMV5IqTcG8mMYNiWtLOPV0/lZ+DrKdlccki0EKjRw6ITtNzj
         RScBZz5w07VML6vse9PXs4e6mXwvO4KhSIOypuclgAhmyFFAMuJYiPmz8DaTEoDGc32+
         +8ylbflwyZPy5orrNKZUKkbb0Tj/mpCLEfBZb1N234zKhY+upH8i/DA9l8vNNigyLGhT
         awsg==
X-Forwarded-Encrypted: i=1; AL+hErHEhGnBD2RUDUfoa8g1HBk+sQ1v0cB15JaFnBDTPTrrqfrbre5UayAoPHacS1Y6rg1D6mRfPobOBmjI24km@vger.kernel.org
X-Gm-Message-State: AB4q+uHBqXXiqyRwD9fReZYykhElow1oTQQ6DbK8fqNycguHY1od1HpM
	cCFmSmzOjZaSRI3g7A5bwauqHzm7fTrfmxdFFsafK4BauKSspiV55QiB
X-Gm-Gg: AZFdTZdU3fgZZET2l/Zp+e7yAyKzmCWzGxxz+d3n5rFiKfdHNbTR9wJgyYHm7Q4BOIJ
	+BltX5DCP6BeGj+S5TZEY+HgP/bDNBzMzDwvj4mxf+h5VGKj+h+jP/eCALl7GJ8R2tKtkZhf4f/
	1z2x0pcu8GDBciiGhdVCnYKNQYB1O+HSLSyli5oYXuEl9xnVh8Rc90eZF1mxf5Yl/JJJgSTqFNJ
	5uNdvQ5e5L4ZkUZZQqNQF00zTDeuiZTy6Erk3qJeDLTw4uTFtC49ND6Em7mibsGm3FBPmgoAd3u
	Z/eUmbZXyI3GTEGP9ADfz1NkecxBh8wkqNC/M7/fjCpDC9Qp4ssgyWYPpuSm4J+1u+mmr3nRjhY
	niL1woyEUXifzEtGaqwcu3WIQzYD0yN+G3iqpYB8YMFkY26hOxPPH0kk0G9+X982muA2gRJ8oNH
	m+D7axxZp/ZOIQ7XlVEMaYqPI3JlutnKJmj+R/8uj/y3WcizWshySsSvsdEEBOoav3BiZpI6ZAO
	cuzOdxGFYn2JScMv8uyxB61FboTBdxW9xBPHwSD2+2dGykK3o/jWvjxlj4q2GVPzkhar5exHNE1
	d2iL//b2nRMcmuHEjn9wLddB4QUXT4yPb7U7+GfTmdRFGaOE8FH41DZzrIHt4SJ+Lm5rFe063ZA
	9UiBZqRGp3ALVbXtgHRM9RQNIh6zfB2kMH8ZUYFPESub8NjQKrLOmm/lch2Rd6cCp+ezly41ccY
	4XbaPu9vzbHA==
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr27992983eec.14.1798376099377;
        Sun, 27 Dec 2026 04:54:59 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:59 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] dt-bindings: display: panel: samsung,atna33xc20: Document ATNA60KJ02
Date: Sun, 27 Dec 2026 18:24:31 +0530
Message-ID: <20261227125433.396-4-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

The Samsung ATNA60KJ02 is a 16.0" WUXGA (1920x1200 pixels) eDP AMOLED
panel, found in the HP OmniBook 5 Laptop 16-bf1xxx. Like the other
panels in this binding, it uses the ATNA33XC20 power sequencing.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../devicetree/bindings/display/panel/samsung,atna33xc20.yaml   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
index 27536eeaed8..1f5548e6756 100644
--- a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
+++ b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
@@ -37,6 +37,8 @@ properties:
               - samsung,atna56ac03
               # Samsung 16.0" 3K (2880x1800 pixels) eDP AMOLED panel
               - samsung,atna60cl08
+              # Samsung 16.0" WUXGA (1920x1200 pixels) eDP AMOLED panel
+              - samsung,atna60kj02
           - const: samsung,atna33xc20
 
   enable-gpios: true
-- 
2.53.0

