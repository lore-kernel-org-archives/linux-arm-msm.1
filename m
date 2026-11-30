Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046394;
	b=Lr/Q7fwikcsKABj3it/Bf8p/rc8/Ig+d11oe/J1+BhQo6wUuloWmfvj4pX5Htu01UU6r
	 qbDRvtsxOowIfXLKgD8SvST5Dgd5oxoEg07aP0Pp1SwL64fNGi1vO53MhQypu0U8KYNGa
	 GET+7xfxLwpmnxJUhyuDTU1ChapKg/8QiZx0Wy1lwJLyzEY/d99a77UqxdJ6bE5KcBXbk
	 YtN9Z7dTiDji1zEaHRcMx05EJiX88k19qj3dB9cOh6XVGE1ILhuRlMIxdap9jXu9nAI7c
	 pI66fO6Nb7gMPc/HnA5BGOl63qYminkQSBt104vHlpV9nvoojlefPpkNWqfia/YJR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
	b=Qnrzz1MEfiBcspRpdtWYoR5ZSu7mxD8T41/EW25SUzQwKzZChVmBu+HfA7VX46FIGz5A
	 koAG4bN2nT36VmOzON3UaqwXNytDMCWhZeOWm4fwqNxAYjveCWaIJxiTEwns7XSWfQckj
	 eotBCV8Ie9h812JNeIi+WjSRYzAlKelu/At0Ild2FH58a9Xf6YJ8fRkAQkZLpWHK69fOX
	 ic9QhSjG1tVAI0iuFlrdPPCdS6lj7ZyAFf51YGlTDAfWqXv9g9XVwY/mqKjiiZVe5lIjr
	 oacdhC7aGfTE3Ek9IbPhefpb7lcnC4lPKvGOm2r5CidOXGtiacobf6MFhAhP1EbYMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF116606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF116606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9014224f8f.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046392; x=1796651192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=CkXwieL2zToU2w9ntxi7r19jOGgeuGQZOEHeYMBNki88MRBnJGl5onW0BLJE+CqPzL
         mMaBg6vcB96q1rxcqrsnBl7WYw9/UkWT0KD6Bsr4xHh27FX1oUsCA9CIh/mws+ZoIzWr
         qrEABDNGXU4eRtZ/thnuYRYpffkvkm8Llwad2vP4HEHW3Cb6j7jvkEa3uLlYo+itUqfZ
         lE5/Z7QXx8yoOVvxpcBjSQfq3yEh69sTPwl5mYi0T08OcJO6bSpIJZSX2ynXsH/+XJei
         R40O8JSfC2egCo0NnXaOh4G5iTHbyG0iYmW3ACeF/IZsA3jgeXVGo9gHVp6w67deZtxy
         LbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046392; x=1796651192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=h5whWmAF/NuhG71zzPydFtLggZNOyBAvx1cLsUQbM8IBJTbP7qy+pN1Zn1wU4aqrmD
         UnBj4ezKbX9iIOY0DTnGnRUxdjOufxHs0PGAeH6pzytzOIuCkrpyGgS3wBQGGsAEmfFw
         6LXmJRjENMFSZJxMAOTbrHuCiHjaVTMT0g350Te89EPRhfTcnkUX7COMMF/Go0zRTRq3
         2NHyVbdmsRHNnuMzpPvoGqQu2Yf9wJHRPmv4sepebhwHrsqL2y9m5rdEGCKheEey07M7
         RVTzPUfQi5Nosg3Ps4s81wrqyO0xKS4Qwn7A02Ma4gjMtGl0vyMIHsfaNcRQZiN9jDYh
         VTUA==
X-Gm-Message-State: APuU4Z8PAiMjuAwy8FZObuI4qFZOVaSbwPZyn+66H04RF6TIYqH+KPo+
	vnO0oXbogAozIQyzkd2bjFgjahaTWOyhPxrIBaNlpFBK1WeVVTyrpzss
X-Gm-Gg: AZFdTZcOat/CODwzf8u5rpuLpj7NSKhBvN2f5MufMBnNSxRBW0uNVTk/ItPzJSxvI3o
	H3YL3RjiVuIBjZ8N5YoTaK3ZWgjVGjehM0od5z+dFElIRTB/hUGALPoCSbTsV7HmRV7rx/r82Tz
	7pVyfJt9ATSb+f04Lo7/S8/2Yx90E/uLHhXhcdXegTTB/CKq+HyXxjmGqRMHVtdCbqUf2jE4/m/
	FR0EwGdRl8P0xrh44DrqxX3H/DO5Iv18GAbLX/WFad5t3uAzOD7nElo36+6emOcFi87YbahvbrP
	iBLjyvMK+wopngo06Gc5alEulEN5zxfTNArlu0FjQJxY+liNC1aK7pZXhn8WNTVetalJ3fnkU/P
	Po1Naw/A4J7MVTjW/WCql7Ltqp+Yb+P4H5mV3QFOjnulGqkPDva9273bTzu8FsNYDBvEHlIVeqp
	d8OOg04xMKWXE08eo/fvtLwN4hwUbwFdBHCqC0p0C3OcCFr7WXYhroHl03fMOPRgiuPksg8kOCb
	M4F6SZ+yE1/sNrllv40IQnJIrIRvha116YYOK6obMkjKFB7PYHlpDguINx2Qua3WtfJNnAI6QZ1
	auVJB8eNo3Fxh5QIjNhtgoKJTRU/IwgyTsV7/A==
X-Received: by 2002:adf:e886:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4abb2dda339mr49983942f8f.37.1796046392237;
        Mon, 30 Nov 2026 05:46:32 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:16 +0000
Subject: [PATCH v4 02/12] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261130-halliday-dts-v4-2-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=48k8tRM2Ds8B2KdX/k6MNHyKgJdAqOSEc8lLmnEqak0=;
 b=EmHAEYk0tLIuRp1WX1kdJqjZVydT4dKf2RLVskIX1tOYogdvwrKF/yvtlyDYKR11gA4oxvCJI
 aZTabI/lkBbDBy6yvDkvEangKCHG6/6wsOA6I9vTVItDLXdhbZMw7A/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.55.0

