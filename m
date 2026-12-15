Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308852;
	b=lvY1oNy1L+bXcj45OFbiXsevQqOZSl7yC+e8u0gPUvh8PJPIMxlMqfd9tq8kFSS4YGcJ
	 X65onEUaEfMDcYOvL/pXSBfVymniA/9uVsoX7yrmx4pxHa1qaqIYnkM4V82kMDmTcdTcM
	 ctJFAGHzBm51NusY/nX7GYVdHjvbChYjsDOKV8T0n7xn6y+RNmCJl1gCUPPpoUULVgDWE
	 VpFuc4cOr4+Cqm8aoiGzPPaLDKYbheI4goTIa+GgUnZI8yhd3DeHm673M52OnNTj/uyMZ
	 5pOB+vxBKKpMlCVRT+QqUe7DnfmDG8Y3jJEL0NiH0mmtOKNcbfcwgct+1l17L7L7IxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=BDwdj4ixKxafR1dKa1AhfEFncY5LHjQDAjwIYTLH20yTBKSNBVqJ6ZyzLfhbu1MrVZt9
	 KN4bNlgSK4teNjQftR/vTs1NmK0dkkSzgxPsd3+/UWvC+H+gpqoNz2jLV9ZJDIVaZfqew
	 8mjthnhIUJ0fApl9z2sfK2jFOYe+OHf92dBhXOGpbXCp/IbJvIzO8pIATE+1XxwCPUXux
	 QBCDmcLBBvMd3J7ygK636X6lZ4tspRHMjPnJBkMJ0WRJ5ptNQ5FWXcZL66I4gNnlrYLr3
	 QCTsbD9/+0FS6wFkFKRmbQj7gy9Z+GumiYN1F2FChJdbxa+ywor8m3MJGk3tZTUMcCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179FB606A327
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179FB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so163791f8f.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308850; x=1797913650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=x7sjG1os4irsdkpgRyxZcuGxKX1bCeYEUpExlrUFB+TEp/UQra97/eb47KngVQzWX9
         EcHAhglQv3A5hLsR3vZK/6x5pHIYRHVw5kvZzanT2HY9lCxAY9JDEqyabPN9qNaIgwvN
         vNJhTP+R11IcwJuK3FuHeVT3bYKGmV03+8OX3pIDFFJokiri/SBftnVgDXUzDpW2xMLC
         TT+aTjEUpvBV11QyJeAsA91IWVos8enEtqvnAmWjvC5urkQQkQekQji482tY7cXWx5Jb
         nFVpARI6sxmXMnuelhXoiQAWwE4/l2I/WsxXBkscr/2KpeQGUzX2jRJOBruuY5svwIwU
         3mBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308850; x=1797913650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=2yg1Q1W/K3Hqymf8fnT3N4UP+ZoaQ6x5N90dPBsOrpbOjYmdRtMFBy/fJ8NlY7N6a6
         8LElM5vMF08+Vld7mx/818YF9WGpV+z4n1QkKUtHlDD213eQA7e+IeZoFL4A00M0U9WP
         xJ0cmmeeXqg4bdy35x28/wEi3SDfStK44+S9y8chwYl3BuJnODHSYuWZeU32Ph9B+UKe
         V02bb3Y0eaSmyiRpqDO6MvQ0iW6TtpSLCDcUzvyU/eS/iRLvyMdZcLHHsp1ei9iL5IFN
         aLY7q6cnfIwzb890iRRG5Lj8xPWBCO35/XF2eRm6xsckP7sIej8tE7BoN/U+HEO+haXe
         /cQg==
X-Gm-Message-State: AB4q+uHRonFtM+JJXAH5DRdr5MqlsR0KzuhxhLSttVDwZXNSpHnhWa4r
	OjM5rPKwdYjAgw1BWsA27/Q0nqDNoNgfOBDs2k4IKyutoQYuES/2GtgCm/aHHlQSGxA=
X-Gm-Gg: AZFdTZfwt16fgjkABl7tE0A8XyTMS62SpGsUeT+D+yfFB7BLgtjR2K5JRisBynH0uZ+
	jXxKLqYHXwbvUEF6fumCXDc/T3iXaMtddA5GhOfz69swXge9RQ5ttrvSZpDr7yYYjJFtUeTX6XP
	YiHIXVtcaK0L/7uDNuIbbpAU9Kenq+BqmCqH1+ACbF20K6weHRr4EyjTR8JPkpL7d2lt9U1yQ6v
	+hhpt5+GY+zjIdqjfbu1sb1f1JAtunJJMNt2NBKRIuLu8VqNsMaS1eVxk5y8hIvQRyvW6k80lak
	U1ktRBGpODdAU5URRFTAL9FC+0fs3/1CPAPxs6HZTaao78hjxCP1W22W7nhqOGAofIglfQrnaM5
	SHMxouKGiiNBGaU4LS4XLiwILtb8Lcd65GfB+gtv7FxC9wDvZecN2jO9fP7O/ejqBUlbTn9QZvP
	IlcRnnklVVNskkDCGh42I0uSgAr+ddZeJA09oWR8lw3NfsvoQK8nQojuKnVe1OF0t3X3mr1z+Qg
	WxllNRyhkEWy6R62xSK5BADW8luLxlsyAzqkQS6wPFAeE20aEutJX/KhBMdh2hbGsNr5+BRrDsP
	sxTj3OCeC1XlBGqvHIILIVYhfouUkTH1qOvEoiFsVAjUEMBLX4QsGTP1c3V8voTtnYCUeBlepan
	yc72NJ7vToFNsi77CV34pcTw=
X-Received: by 2002:a05:6000:1a8b:b0:4e4:a3dd:f5df with SMTP id ffacd0b85a97d-4e555145bccmr13504845f8f.6.1797308850501;
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v8 1/6] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Tue, 15 Dec 2026 05:27:21 +0100
Message-Id: <20261215042726.73674-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

