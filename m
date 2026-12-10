Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912495;
	b=nWTbU/eByz9T8q07zSN0AhzV0uU6e1lxxUjIl/wen5FDk+XSdbYfjMQwgGHhwZ6x+B3u
	 SXme0wNkWGOwtGPs30XohljAZLw1yPs92F7V6Qov/fvW4dRMNzlHPuOpWdD/gvEYqPP0U
	 VLjm8yy/LZG9R8mOtSTqOxay2e1uHqYed4k4qzqtjhDOyxRtN0emH0rncUBwmvL2+Mqyi
	 o5fh1tmBoCRz7Uy0yoPpXSDkeH0qJHyjx9QwD5v1cr42wl6EGA0T4UelVMp0aq+u3OnuK
	 gJB4Wkdr7DqPT/sVdXzvpwUJd2ZSn26hkpolnt7+MTgE99Y+MYNEPXWKIWZQagQp7EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
	b=Myq7PyTvH9vMq9BTMtEscqxpjcr5/SkfgMgHVTojtC7ivFm4pTAbSIEwRNnnmeO+jMJR
	 Tj139bMuAlH423Lgh7PvyVsCtQ+j1NHIs1bCgburdYeBthmEZQNdAUWcQ0wE6lftQIlUa
	 zJlrdET5MPT9G2Y+oda94yWE3ejbw8qHJhw4DVcs4awSo3Jxq2w/aMCYKJZDCEwH8nc2t
	 1DkvkdAe3RKWhBx3tm0qx6Eq4gYUNTBqB5b5ywSxXYWnjNqeb2hZC7PRXWXsBh0CzDAKG
	 rFjfsWrQ3308XHRZuIaeO37Q1xzEhR0w1aeeCc+R47s67iSJMaS8kGBurcVpk8bBxTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79D5606A681
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79D5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7063195e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=X4pIxQPXky2bY7qYF+hjOD78NdL1ELGF8FtxOxS9KyGGUBkY9w7QGQi/99oQTUMz4C
         6CaHUk/1BhGV60cahmyRkthys5fMIy/uJW8ScDhv/SXLWtmb2I/eNDOprwSDg8o4mvUH
         DxaPyH2YFVTecOJqbzoafS9Zkyt5Ggm+Y9ruOvXyexikjA41PRgP8XyPbdPFr/VSDduE
         XbZBk1uNLbMxXmUbZSbnoQV/z8eHaaCQF2mgHJVoRmVWynQx7hSWQzQSvvj9aaEx+WGY
         mLXivvr4LTxQnYhDTn/JmxgT9l1B7gXMT72bY4YOWsHfW76DvlxQLraCioHAI3qH+VUC
         ttNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=vbc89Q08O6xstqhx7MH50Qns5heWh3gqDqI8USPoFueW4aXQXUNc3syTspASwkHsfJ
         /QDEFMf7jn8aBAXBhfjfwX+P1txQ8B7W098RBvBL2bMVrFpJeEXPuF3jwIKjNYW0MiYn
         D+gGlFaQ/reEywLwU0HZTEkaDKDT+SPlkK17Ryo6v185E+qEDXQ81yJgyb46i619L1UI
         RuyY7QhWjb3Ytl7XqZ3AB0bqOjM0BzF61EdfVK8LwQnbQTRwS6Lup3apwfpHsr1Ig8d6
         /xfOtqegPZuSrPdJVKU84XToETUOXE9oSU4sfvYLNML19tXh+iVBH5P0SVPv+8qqRma6
         RTGA==
X-Gm-Message-State: APuU4Z9n/XfeDqEWtkGhKzkJBchsniFTzGYTV4Ybd/OC0m2TEGmgtU4K
	9JpqqJyRC34bPG2p4MwCzzAQ715YPW5S66LlAHXW7qYSEIY+sb6ZMJJy
X-Gm-Gg: AZFdTZd9E81zYzXUMd7//JcujqS7sLFgzTcdsZ9eIXl77z0DnzfKRj4lumZIBtGDKXT
	UNRzSjAZBBdhq0nA55VA9zWYxnHhjHv2xGKCma7g7jhEmX9ouJRj8ARtfo3Bk6N6Qc2KO99TCI2
	jZida8ZP7ayejWv73Qx/yA/LOvJZ+vQTUpVK95iiseIxJ/59Ipnr5UZlX/vhfeRIU0X4Tgi9B9M
	0bnM/QZmN5J8xtmGS6pYTstl8nWDFdWoK5R+4lSaeuxQtXVQjnOThVBY4Ps9Skg1kPc5jXFNu+2
	VnbV5wYausfC0LI+X+/zJwLzCOiWlXcfYayRXaCIAOzUP6kzeM3++FrrCJ7sOs7yERCj9zEXgn6
	yCpm7J8Z7GMUOlTPQbsLCODEgtPUagL9qROfasysgi26WpHMuIeCUyfFD4ptAg6DmJkYqEO/CMO
	P2EJJIQEbpIpwkVQU3xxcZNK0cBwpGx60Y92T1uMm9gLNsHZxBkLOWJtCbqSFN//GcHUWsp6xtp
	XYItcUbEUZMDFbUshJGrm/nV6opdVDSE7oRQ8/mSeuorW3asY7YHjPnFBhHj9v8BFOBbjmyTVmY
	NYjOVbH+Vp00Dk78X4qNPbQ2VJQu3DJakINydtiNNGzWNmOH6cPr3+uY9awuWbb8qhhKeB5+Sue
	3
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.56.1

