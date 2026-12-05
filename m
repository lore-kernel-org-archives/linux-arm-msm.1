Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510807;
	b=q6EEaFjWP1gt8tosyJbxPujX0HUTeZ4/6TUZOq3//X3vC3HJfgSfxNhk0noFePVv4dYW
	 mShinzuL2+iYm4a88L+CyY+nX04PYgJhhQEF9ZMWeP9BtiW7y5rpJ4yKf6Q8V5qVJJX/L
	 QovbIqI7qYip9yLrDAEaLJf4NcO58fnKWozH8OHvSkk+xP/EzsrpqRfrlR76BiVhCamrC
	 b2Yo83GvrRWUfdO8+zCTNqR5VkeRi9w9hfrzWogk3bVO2f5JgChwTvF+jHQUSQXicyzTB
	 KDg6nmh80A5FjqMblf7caeEzm9w9J65o3jwNOkNFcQ9nlqvvnq749bVyRil7uUg/2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
	b=ghUGe8eZTdxh0vYrM7QJeO+VzLmSab1q1ZZO4NA1h6aNw39VZIVFoLPMJXal2JrmoaZF
	 rOw0Qgx0puDxghUs3GQdyhk3CoJkfN6ON2j1JyhvJgsXEd4DWbBvLEF3ac8Z553UhCn4E
	 Ho2ap9lTFYMJoPa5gaUR/CO0b6uq83kYtM/Jog9qS8aPJVTwLxfROyUmTjJvfRtKPMLWP
	 HrJvZnBoybx7WwE9IqiThQbP8bg2zQp+N3tUddIl/ZqzeiG2IjxoB12+wV731sn4EQiWz
	 9NriCCraXBGeHEHT82Jgk/PIKi1qkw7VNTc1/LkO0DXMZqrYWowukxocLO0s64ZxPFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7LxmJLm;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E86606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 22:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E86606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7LxmJLm
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso856858f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 14:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510804; x=1797115604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
        b=x7LxmJLmHjDv4e3mgvYEa/oCfkfUt5BzxRTVayo42wOWBjjp1r8N1Z4kskFQz5t0lD
         rVI1F1wek6Jc2ylhkl6l+oM87yyk36Yss+Pwa7LI8Z2KLytD/1arSMtL7cI7/oAbYYEr
         GXLYEtUjcYClJQ23vKKht0jDVj7FKU0eCyLnrKYKWOSV9h/nOyrKNhxqRAIk3z4uVMHx
         uURH+QUPALGFuAy6LDyP1Ueblme5Rk7gIx1YWj9YvujbQqRtgfj2PL9UBnp67NIAIlFh
         mXBZfp730NJaz5guJk+auQ+/bgnsyAHnVbruDzHrYHLGDlx9F4rNjTojyZr4t8ZIt8i1
         ub2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510804; x=1797115604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
        b=KjxY362aXDG1XhR6ewL7rePf3js07Ed6YfY79QC2uNDMzsj2o4K670CZlzAHDQuo/M
         My1E3LFp/VrUEmM8s5fRxVvwT7+sgrfgtAkVGUtjFOBU/9vdCaKa4ItlUqWzb++IqEp6
         f46//ylMlIVaB7QhUhHMSX7Msns4HTlkf91fATh1wIesVQfNa2Zn2QSWIMC70HJWmTUA
         p1EASFdpywwtrussBwW40bqwuNfPzK09uyg0qhfftpfEsUY0f6U2Zn4ZId0jj5Qjditv
         ScLVaZ0UtbdXHnlB+X4KVKpEjVuv+MMuRhsiqGMAhY04YwG7ftsU16QxXey+/xTG/+54
         knng==
X-Gm-Message-State: AB4q+uHF7k4Z0WfE0TTrTq1m4y/HYRhuRNgMsKCIIqkiMj0XtqpHuNCH
	fjFTqCWc2CPokn/CFL6x66+1YorOQDc3CLn8oP2mwfKRctQWrVPweYpg
X-Gm-Gg: AZFdTZeLvS5IkJJUiZJC44t8r5UpEXruB1fADkbZgqvc1KhgelM5+qFOEaGVWorhXsi
	0vEDgVXEQVw9iwBQVAlhm6h3DPWZJnGT93DSWe/PcfhUQgNBFzf16nmwRHrAeYf6VhTWA6K7zfE
	j+0mk8s4fym47l0aRYsoB47drG1XNt5TZpDMiGYG/0djpfDADeUddFxiJtk5XWPRUhl56ug9n7W
	sXFklXKtqSiGoYK0J6LW6pSYLJ8xnwYGB8TRn9VH8/yRhk6KKrRoyKgB7tD3v/mDLeNt4T8bZ3Y
	rT27KmqHeKMTwYkziXj74U2WQTE+pCM8BxDNOJVqU7IocQIMQfKXHiE4eeajqykDqN5KS5jtNn9
	9KGcbPe0hs4T6jYRgK22WPpi3Squ8g+j//okks4aJtjoD/PleLAJS4teYeXvnu1FKmAWZVL6aQ0
	9qy1Kj1yMCGH1w8BhvDKjn5KBEPL3OG1qnTQ9shm4bgWjfx4TFzzwvnqzwepFFLTnO0JwARlGpz
	oDjER+BB8DnzS0A0ClyE916NZeTf39M489Z1TgwbbiWyCMM7o37oDR/rIc31GSUFL0M2zdIsrTD
	zI2QzuQiKXfdN48xinx2tlaeHzzq2Fe2rGhV2sCGTUtilvhWVqTx
X-Received: by 2002:a5d:64c6:0:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4d5a2ed6850mr4393121f8f.46.1796510804307;
        Sat, 05 Dec 2026 14:46:44 -0800 (PST)
Received: from vivobook-s16.fritz.box ([2a02:908:e843:d680:368a:524:e2d9:f797])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm13345587f8f.20.2026.12.05.14.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:46:43 -0800 (PST)
From: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Subject: [PATCH v3 1/2] arm64: dts: qcom: hamoa: add labels to the CPU thermal zones
Date: Sat,  5 Dec 2026 23:45:53 +0100
Message-ID: <20261205224621.950012-2-ingo.kubbilun@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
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

Board device trees that add trip points or cooling maps to the CPU
thermal zones currently have to reference them by path. Add labels so
they can be referenced directly.

An AI coding assistant (Anthropic Claude) drafted this change; I
reviewed it and checked that all qcom DTBs still build.

Signed-off-by: Ingo A. Kubbilun <ingo.kubbilun@gmail.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 40 ++++++++++++++---------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..cc7a89a5afaf 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -9155,7 +9155,7 @@ aoss0-critical {
 			};
 		};
 
-		cpu0-0-top-thermal {
+		cpu0_0_top_thermal: cpu0-0-top-thermal {
 			thermal-sensors = <&tsens0 1>;
 
 			trips {
@@ -9167,7 +9167,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-0-btm-thermal {
+		cpu0_0_btm_thermal: cpu0-0-btm-thermal {
 			thermal-sensors = <&tsens0 2>;
 
 			trips {
@@ -9179,7 +9179,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-1-top-thermal {
+		cpu0_1_top_thermal: cpu0-1-top-thermal {
 			thermal-sensors = <&tsens0 3>;
 
 			trips {
@@ -9191,7 +9191,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-1-btm-thermal {
+		cpu0_1_btm_thermal: cpu0-1-btm-thermal {
 			thermal-sensors = <&tsens0 4>;
 
 			trips {
@@ -9203,7 +9203,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-2-top-thermal {
+		cpu0_2_top_thermal: cpu0-2-top-thermal {
 			thermal-sensors = <&tsens0 5>;
 
 			trips {
@@ -9215,7 +9215,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-2-btm-thermal {
+		cpu0_2_btm_thermal: cpu0-2-btm-thermal {
 			thermal-sensors = <&tsens0 6>;
 
 			trips {
@@ -9227,7 +9227,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-3-top-thermal {
+		cpu0_3_top_thermal: cpu0-3-top-thermal {
 			thermal-sensors = <&tsens0 7>;
 
 			trips {
@@ -9239,7 +9239,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-3-btm-thermal {
+		cpu0_3_btm_thermal: cpu0-3-btm-thermal {
 			thermal-sensors = <&tsens0 8>;
 
 			trips {
@@ -9251,7 +9251,7 @@ cpu-critical {
 			};
 		};
 
-		cpuss0-top-thermal {
+		cpuss0_top_thermal: cpuss0-top-thermal {
 			thermal-sensors = <&tsens0 9>;
 
 			trips {
@@ -9263,7 +9263,7 @@ cpuss2-critical {
 			};
 		};
 
-		cpuss0-btm-thermal {
+		cpuss0_btm_thermal: cpuss0-btm-thermal {
 			thermal-sensors = <&tsens0 10>;
 
 			trips {
@@ -9329,7 +9329,7 @@ aoss0-critical {
 			};
 		};
 
-		cpu1-0-top-thermal {
+		cpu1_0_top_thermal: cpu1-0-top-thermal {
 			thermal-sensors = <&tsens1 1>;
 
 			trips {
@@ -9341,7 +9341,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-0-btm-thermal {
+		cpu1_0_btm_thermal: cpu1-0-btm-thermal {
 			thermal-sensors = <&tsens1 2>;
 
 			trips {
@@ -9353,7 +9353,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-1-top-thermal {
+		cpu1_1_top_thermal: cpu1-1-top-thermal {
 			thermal-sensors = <&tsens1 3>;
 
 			trips {
@@ -9365,7 +9365,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-1-btm-thermal {
+		cpu1_1_btm_thermal: cpu1-1-btm-thermal {
 			thermal-sensors = <&tsens1 4>;
 
 			trips {
@@ -9377,7 +9377,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-2-top-thermal {
+		cpu1_2_top_thermal: cpu1-2-top-thermal {
 			thermal-sensors = <&tsens1 5>;
 
 			trips {
@@ -9389,7 +9389,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-2-btm-thermal {
+		cpu1_2_btm_thermal: cpu1-2-btm-thermal {
 			thermal-sensors = <&tsens1 6>;
 
 			trips {
@@ -9401,7 +9401,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-3-top-thermal {
+		cpu1_3_top_thermal: cpu1-3-top-thermal {
 			thermal-sensors = <&tsens1 7>;
 
 			trips {
@@ -9413,7 +9413,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-3-btm-thermal {
+		cpu1_3_btm_thermal: cpu1-3-btm-thermal {
 			thermal-sensors = <&tsens1 8>;
 
 			trips {
@@ -9425,7 +9425,7 @@ cpu-critical {
 			};
 		};
 
-		cpuss1-top-thermal {
+		cpuss1_top_thermal: cpuss1-top-thermal {
 			thermal-sensors = <&tsens1 9>;
 
 			trips {
@@ -9437,7 +9437,7 @@ cpuss2-critical {
 			};
 		};
 
-		cpuss1-btm-thermal {
+		cpuss1_btm_thermal: cpuss1-btm-thermal {
 			thermal-sensors = <&tsens1 10>;
 
 			trips {
-- 
2.47.3

