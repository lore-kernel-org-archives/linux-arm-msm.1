Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046398;
	b=QnhGUFcQhT1f138YhBHlQ3CbcfH3VB5R+lNa9Pp0QvZf7+pFUZ8zMcbJOLgV6MRZdJTu
	 Ble1SHleUQc4WVnMIkwsiXwl2A0oLiCZLt1KxolJdvYk+ur3WA+zKd4goZ/kIPxLTQOPi
	 FSWuyUWIpZZiDvej4yHKzNtIydYwvzqs3zleeFaQV0ttRPXaoG3wkYkdwmZnwZ0rv+r1a
	 Me1aHLl4ve9jmXPIkdYWBxGC44uc1CqcvtR0qaaKXIX6kzXPp12TIB36ArkEZUaVqwKuT
	 qBGk4HH+kCWEU5rg2gZPzh6u1SnELyuETHtDxIH0i6/AtACcXvu1jVuc8kxSk9Ljj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
	b=U4PZuLVbT8rGGkwY4VfPUzvP70WXyzNxgwry6+Yob1QNW8ds4qLM/yY86JRz+avcEcVG
	 EXsXwY6hCNxRmwjCzTg9NgkrAwnn4nVCXpxXY3k8X2+npT+e7KkrcuYeXVbpFBlqH38dI
	 zrGN7gZ0CtAE8SC9VJVOazbHsOKxq/wm2lRalGZ3pUR9eoLMP8Ga1YCY8KEZZkp5lVlqd
	 51Cp8thHypoajT5P/3xCHHpu81XRYLZ0NBsskjAN3qTO0RcKt5/ofPJ5DOW6RXd57g4ax
	 T57U5DfqE+wcT3RCLT0j13MrAHYT5OWAK5PnyzQqA2iiKJpv9KrXwefvcy8ZAPt8Zuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64974606A685
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64974606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so7009716f8f.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046397; x=1796651197; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=na2HDCPm8Z/WQgyR0fQKTy5GIMbOiDEkmfddaXAEw2letzklHGNEoWKiBk62rrPdzx
         fSuFR+okJfZxjdbBjUXriLisOTH7eTcyI5I8sFORIU+p/J1giwP0F7qsClo8Xxw9No7Z
         1xdnRMAQ9Ebjzrhb8MK/vkNMlSv2nBny6Ha6N+nhEFImvDJxK9pbSHwumjEnNGVCB7ig
         TWoLDgnJ0rL0/zcYvXexGpfkZfSuWIr9RR+Dn2uf/iNCvJH6uAXML1VhmU61wH6ZwBDP
         TDVLwiGJcGUJlSfWVrMwI7WLEXBVgIIIq8FOfqmidQZcSvi7yDU7rkE367gznvAsry+D
         oWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046397; x=1796651197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=CSBUJrp1MiHgoEYwAulKIozSC+Sktgt0bsqE66FxRH9QVxzlMbaSuMR/DfObsBh5xW
         8pbcP3DctN6Vd9cN0jKDcJ+wMBQOYmiY85h3gEg0Ztqd+4CkIe280dGTTzcMmGf5uyjj
         oe0yEz97AdeC9nf1rh9BLHpOe5/lV9Vbjst2q1Wh2xWF2wiXtuC9IRi0BidqoDG09hRM
         LemDGckvYE1buxK5GVDSayTUDzDO6wBPQ9mn2ObWpAz5h8AUF7oKxwCurHBrmNxXD+eO
         kThtm9DS51ejaSLAnjmEE12mRBBr/HfqCCr/u2iT/NjG6an0JWpQVZXfueBrbelNAqEE
         A+4A==
X-Gm-Message-State: APuU4Z/reL7PEK28TdQvqzR0p5pywrYUiiLii1cLDgu0wUXkfUjohFVX
	K6YLQzwVwwGi00NCWyVPGp3YUS/kGZQIc8xO+i7vZSslRclsDkHXvs5T
X-Gm-Gg: AZFdTZei7ZNBBj/3VDwH5A94KIvZURRW91tdsNygqLqzT07cPBc+OrbsrwFNcOIc71F
	HIlQpLXTyhGd4+tyznqNLfr24h2hIUvXfLIR0IA+plU6KdVKXddtJYbLk41AfDA1hpNuOo6jaHs
	xa1PoCf679l+YeXODPafGF8e6IKS3a6XCje9nBIK26XBzqVnIAylMF5b7gAwPhp0kaKbIdjE6hW
	Hr0XmOm9KhJuNFNKPpweOqB7d2MB34WOJWG8PJZ3PHPJMscTW05r1LvN/IcOWQr9thqGU2Mhmc3
	OR2mvcj88erTDymOPwP1Qc2ys3nu+C5Pc3Xvg45VAtsNZi/MkUmnNcj07eXXxhCMOGXNPYx6IU6
	KYtGjN1ew/FlcIgXRMwjbPAG7tDylbYYMR18I/JVlgTALdKP47No9szoD9Tc80mNZg0ao2vQ7Oo
	fz/C5QL1WkFvM0TgWs+JbllMuYLBj3Q6dp4SiUW0I7N7c4zm/NvfHZPpo+BiXrWjG23h5GAeCvH
	BZVQRBmI8whXZWCdyoIXD6D3WNCDOsg2KwLOkOFF5DPsQdxmy8LZvEiSBFdyRxVaSU7oQQxf88c
	BLoMJAFYyNX0ld/sswIJpHAx4cf6LeiIvdCMZA==
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44969395f8f.27.1796046396728;
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:17 +0000
Subject: [PATCH v4 03/12] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-3-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=rZ5xhc0Wj0SK9I/jsxkVVRd7EbEiuk5dcQZat95a7Og=;
 b=63RGW54oqAghAAcp++wpsuBx7AaMm2YFPKPJTtHulb1XqrYelvCChi0GVkk63ze1jj7up8xh8
 1TDb0wZAjkPCqLmF1W/5bM7WLbGBFdSDTZu41nxtM/+MpyGcvWqoVlS
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..7a8b72d2929d 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -209,6 +210,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -570,6 +572,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.55.0

