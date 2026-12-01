Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140897;
	b=BTk0jHfG1H4TKhxeUrx3H52s3DgNJHGXeFNcBqjl1Scw4bbcIQoqOfjt6ZrzrmwsBWKt
	 cakIZX55oa1oZHhgPKBrmrhNzHgmcJ5y+CmTYMKSIATEMWoiRVPx7pCZ0AI0bwioXG/o8
	 UPLdSIgfwlAKR+08vUaxFZhAFCHM/j08sA9QUo11h+VHPxITffEEwZOH/TMeUiorFwMhP
	 8iRKql5iZp8sDbzXt/lgDtEH6ctwxJckQTwN8r9RgO3WKTYmc7ujEOPqSQ+n/6ij9Nhai
	 mHQEhFhPYU/HQXprGAOmABWwmPF+XsszgRCj5aiBcqLLQQoTGQijv1ejkMFT/BebPSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
	b=aGElDeIYn5lD4uLJgu9c97W2dXHlYoCbD9J5U/Iespm7HRoLm+3G5vTwQ/FD5w1jryzK
	 nFlTPOvZcWTJ+elrS0TWU7c6o5TOyv7JcPDuGU598IJ/sK0zIGoV/9e6kP5PhHWm21FB6
	 OzrJ7YuuCsIG7Rw5WB9ZB/zbydmcMp3IHBgBBmqavQ73KU69RECYnCYgyMiv35hAnJz8n
	 daTi6FAkQqNMqiQpj0VXS416FAxO+vHlNhJxhmMpAEwYDqVwMPu6GTZTJLAyPLeFm0slk
	 +kYdm0K85zmQmXmg4xl6fOr3TDugy8ZsTR3A58G7sNZL6hWjjBDuPwADxWkQNUYTIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66312606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66312606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so13094914a12.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140896; x=1796745696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=1S8NK+3nhzA97rs7xeRQFaFl6HRfnmQyhqHRWo+UyVkUzzvgjSLxbWGfxsiTbOWpNz
         LOXX7oIQXcKygG6O/qyHXB6FiRuQHqPA2nsvmmtX/aKpv0JegcDnayq6h3ZHfVyirsaH
         RCnoLZ6nQzuXq1F620VsyU9PemKZvo3Sdye7hEXJjqLGmS5oKdktBCWxwYyOEY12wvB+
         tXmwxq30p7efZDgIZkrYOwcqHo3DmfJ1WqqjBRFvgjdZtTQklXhZweiy5M1htEAAzN0l
         NmdkAzcw1GfocqhBKMXs2rK62s0E4doKlqe2TYXvY1yewF0D7TVky7gkvL3vZoCVXlvB
         FYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140896; x=1796745696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=m0tO+xfVGRZHI5Bf+1dz5hd6z42Cpu5fvJva2D371rWKVOY6RIYvC+9p50BOso5qK/
         pKVZKBuQxZRE/Z+c7JLlWkZYE1YmpFJ7CvzI63c0MGxrs9cE5XOYwm8Ln18YLkVrgjpP
         GhTEa5K9TYqdbqUg89fOOqEGDmxPdIzgPon7L1Vo2kg2kIub82/9zCwG8mhCbwi/rEfZ
         9RQD+a2LWnRm7W8obsEeKLMbpgbDFhT7q6IXI+S9JkjkceFnId6daX8NrN1AHXlb47L+
         3npH56f0slosTtnCrESIrn5fV1YdqC1FPLs3Hg4Ddh0/rLic7q6boqxIEFHJFS6Tvasv
         nEtA==
X-Forwarded-Encrypted: i=1; AL+hErE4DxfvEVbuDZGZsKuLXnn5B5Dd3WRcV/0niRTbxaBKnQR0gQGf2b5xMSSDJRqZaVJ9kLfY+dRz/gMi8BdE@vger.kernel.org
X-Gm-Message-State: APuU4Z8P3wjPfq3itZgWGwrNeUq3Hbi4g+ivVroGn9hHjbL2H9QIctJH
	HHulUwHHet2M6t2HqNjFGQKIwoLMKZz/vHoXI8QVjTT7k8MrRwUHA3qScnjXS+lYB30=
X-Gm-Gg: AZFdTZcjrynuc4vxlsVwtBe4uS/14ng2LIvZf97o+fagNjgsB1tc9Xn64nuvZyMNG0q
	rZOiP2CoqWY9gGbAz8SuYjzXpUqYcVFfB/ntamRqDrpUN5ArVqUxkp8DyuO6HzwGSrlDVyD43Ka
	nnDcApoFzsKMFEM2KrzrgsccLyM+GFpH9mwOHZn14fyFkMfhxY3tjKVY1OQQm5RU9y4ijGlL8M0
	MbXKH8QKF6L/69qx6jCcdEC2DeNulEPL+YIEmXIMztmAbv3EHqB4JenIM5BYF+eB6u1KJM5Y5jy
	I0sxhKgRPnMNIfo73XIi1VdTvLokPIWQWi1fml/WNlGXZj0DuPzAgwM2d98FJQyIlzignlE19Xx
	LxtyMbhTcKgTCrw7Qu2I65O4WQ6uYd3U+g2xrecFGzOM4Eyda6eZuizLYi8ptBKAji/LM7iJdha
	b8PWzSNGCs/vs6IRUQQU+fS3Ed/WC1pmtkMiIKgSdNUYwypWRhwItect1Cf+BgTJFAaTlD+xbE9
	gRExODijBoswcAsAS2J9h8EjiuQWGHUISf6z50I0XmY01/LKBVpQXX5+ByUCmzILtm9XOLzjTX5
	IUb87UNNXC94x2pKZOv6vy47GpPhpzGL+Tcg98xjTNrDE8EIOoRvCXVheRTu2l5NnVe3XUqf4Gc
	aBPwuYec=
X-Received: by 2002:a05:6402:1813:b0:6bc:4863:5704 with SMTP id 4fb4d7f45d1cf-6bc48635b62mr1293522a12.31.1796140895917;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:18 +0100
Subject: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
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
Message-Id: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1920;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=H4QjsnvIbg9JkMc4Cz5Mkrg1qyb1fGwXrk0DnzQSSLo=;
 b=4DB6+6Crf8BDzdh7NkSNARwlXJsc5hP1z32Rpo2at30+4oxuFYgrzH/l96upJAv9zKltWTEnN
 B/xZarxqKCnCejgB6QCHyhu22CExxGd3WD0N2Kxp10jmaPGyh7UKKzd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
index 9c8de722601e..4d9f37915196 100644
--- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
@@ -254,16 +254,16 @@ examples:
                      <&camcc CAM_CC_CSID_CLK>,
                      <&camcc CAM_CC_CSIPHY0_CLK>,
                      <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY1_CLK>,
-                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY2_CLK>,
-                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY3_CLK>,
-                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY4_CLK>,
-                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY5_CLK>,
+                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
                      <&gcc GCC_CAMERA_HF_AXI_CLK>,
                      <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

-- 
2.56.1

