Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125113;
	b=0S0gp+DyfeXHtr9B9QxVwYZx7+McRBmqo0F6sD16x5FNHegCZjtYygLnSD5i8Nbbet3M
	 AMUHXTJQcmQfYRLDBJjfkUvJbhUNG6R9rKhexRIAaRQaDxzNRkSK6t53JrSl9x7UZ8EEB
	 xg0ckb+4dc2IE+sdECkl5URvAkRmm/q+3Gr3cdTAULETYc328XgAiQXVOxo5TMhSBI0IH
	 FA1idtgpS8Oad8t3o7nG7SSv613nJ/OWv3KuKWdd0BqBGnAQeZtLBVe8rDhzCHCzmsDUX
	 W6i47n7xP7ElibmTcVXGPM1JzJXA9F8KL7qyYX4cibYHp2MR8PhCcYuObJqSwypJIfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
	b=B2mT5mBRNOAAb1AyY1DlFZgndwN3Rd8Z4H+czoTplKisiadvhGxGEZgu54nJYEqyXEE3
	 jiPHAayGryiQaPgT91qk3ghvZXNEmHj6WMto3yih5sIiJkWbktBltIQxHu9r7DIpPJdLD
	 akYz/fUpDYTaxXn47KLVZ3P1IjHH77HLM4M9HmVIpavSnOQKvdnzbK4+vD8fX2Szv1FM8
	 CWpMo2aXoTK318P0AHGXtiLm8ZcOFMx5ZRpYs29Lor1HjgmmaK4srwEb4V4m2uwl6aIiy
	 EGnQzqS5juDPpP9c75mYltjXXoZA/IPf73Dkqsr3kMRLDiBFRZ3uOTBLrKHIpxFgisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtyKOw41;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216AD606A69D
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216AD606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtyKOw41
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so2817580eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125108; x=1798729908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
        b=VtyKOw41OmC+VmzZTwlb+6YB1tzHI67bnS+Iub7UmYlziiLNOR6vkFbXWWXYGj9qkO
         0I68mSZrsToOuEXvaYp5V/n4XzHoIXVwujT/mv3khIy8HWsMyP0hVo65pV3iFh59uW8J
         yxtxfRnXOoVul0McXb0Q99daonp2/V/Q5zakVaaOPDd6iogHoh9hFLnxVToCQKG4KVqL
         NjNrAmW1iwKx2FxUSC87d7ilk2QAr3xVWmay1z4Y+7WzKMnYSzFSeq7AHNAiiclMDodF
         rOqeHaZrTPftGmOQ90107rnVgiLdw0qxrH0IRSEKWr4x1vOjKYPDTo3rN7HAwohMbGoT
         /eBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125108; x=1798729908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
        b=nRdJIHKAdI2cipoL08yFXy9J6RuzGVk3AHZb4jgfvi9npBj+iYWBwY/7CwI/k0N0rq
         nLWtrh0C9WZBoLpWLKyYwUmOHkafCemBKJu6cCV5GJhNg34/HwceZh51P/cXhihstzaW
         CaxECgPd9GQJOlTSXBygQJXOHtt4teejVq5z608gDFuqZyd3EF0Jcug5BO9hK5Uc9Q4c
         teQFZUcr+pPv+h/5ayEEb44KKL2DmPsggjM+4iXIzGzcN3J+hoLhVYZz/YG3PRURb9E7
         3/jEZY7CUrA2neqo7tj4sX3UxSsjXk/AdorRLHdqjKppJrU48VBKWVOdc2oGKeDsJl8c
         3bzw==
X-Forwarded-Encrypted: i=1; AL+hErEiEm9wWDBxWO5kq72twXQCXbN7PkYevoEVbwZ26fXxoIGLjjnh7LpUG+nCSUwLub+DCem2t6bNx7mxybeq@vger.kernel.org
X-Gm-Message-State: AB4q+uEGA4G975M8kxuEIy/q3FfAfIj/7fGprtWTdNagzZ5GeVvxGDh4
	kBRYpan7fXYUeC2KWcNdFOvEQgk7ijen2bq4r7vhEMKw1h61gA5s/vua
X-Gm-Gg: AZFdTZf02j/ojoW9WVLXZba8S7Xxb/ZZC7yg/j6UsZp5D/t7uoMtfryccM5xdOA0sfv
	Rb9QQfM5k1KHbs5FufnMfGKHSOcUDYaM5C+3QukW+EA7M/j7b17c0u7dmyzqW3Ch1nBYomqnpTE
	mFxeir9Kvw2Ybw9JbqMwBxPMVeXdFwH90zqYr8uRje2z5AZUgzLQ+eY1tnUKReVW5E38Yi4E0p1
	bBRoleYzAiaDMGoxZeYFqOfxG5bTHX2EHosHB21KVNQ5+NCXySgdbcTI8jbR4/iHrOvjqDlKje/
	nGP6Gohw1D4s6jihkUmZvPpGkLJRieuhcx98lBlYSkrOWGp2CFYC31HAK/51t8gFav2ATpDNHfY
	58sfNX26eaw6ng/V6c2RN8tUDRbi4lboj+Lqg1pOIFBUNY6Xx9UQlU+lr0g+Qw1tCC22OGtUZe1
	1bqnC3AEeyUkRs9LyXjBirhILwFuQ+rFEGVSHcWgQ53BCkngQCTOLv5ZIdU1aWELUO//km3e9wp
	bzLRhte/unio+hKz31nBcGzKq6dcuaVsJ7lfsPyIZkbavuZnl7+XiKXAaMmNxTO6/NkI8MPgjLO
	cYq266G6zEmeSMKFaEYCqrbOhW5tMJPdGlD9QfcelNTKuXAITsgDsxG3fkFb
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr13181084eec.26.1798125108090;
        Thu, 24 Dec 2026 07:11:48 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:47 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 12:11:37 -0300
Subject: [PATCH 1/2] arm64: dts: qcom: sdm630: Add interconnects to the
 MDSS node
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
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-1-1784b7bd0b46@gmail.com>
References: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
In-Reply-To: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=952;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=nra+eTvONQnmmt/MqrxbwjY3+7gV3gm97K93NlmWJrw=;
 b=XsbJfLbu9ZR3yW2FAgbeAzjo/PkREgoCv1N2zpiDSqtCyDzaXXXtmWf/9wnpJGuLG0Dnd7gSH
 6mvV7dWmHEbCJFtEAa5rpouqng5J933YZQ8OlKWlIGtLDgGYt8GLhNL
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The display subsystem reads frame data from memory through the
multimedia NoC, and the CPU reaches its registers through another path
on the same NoC. The MDSS node describes neither.

Add both paths.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..517462eb7489 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -1596,6 +1596,11 @@ mdss: display-subsystem@c900000 {
 				      "vsync",
 				      "core";
 
+			interconnects = <&mnoc MASTER_MDP_P0 &bimc SLAVE_EBI>,
+					<&gnoc MASTER_APSS_PROC &mnoc SLAVE_DISPLAY_CFG>;
+			interconnect-names = "mdp0-mem",
+					     "cpu-cfg";
+
 			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH>;
 
 			interrupt-controller;

-- 
2.56.1

