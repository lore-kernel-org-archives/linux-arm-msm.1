Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915158;
	b=CJDKN+C4zfk8aTnrT4lCi4Ycb8XkSifefEFMR1UaFjkrQja6Z0jwn6iwudFjYPs0D5x2
	 sHpvCDgNA+VIwRdBsH6wEvqGBbCpdQHj6CR8CehoMFbb5NxB7JZEq9xhwAMZp6tNblXza
	 MF5+r1DITFzYzhbuphhxumfuFPAKC+KtTVPtj7nQFxZvB5U07wOsf17Z7y/VVAPTWOwaW
	 YLjkWi+kosO98QMIaGJH6PLWB3XXhYB58mIqOus3Nzp1qsgbpjgF1URXPQEbZeqwZ4Jhh
	 tDloSof25b2zJ+2pQ9fXya+aNOVYJPRcL863OAip3YuBTZKo7E5dC5XjwJ+6GtwdBxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
	b=TqgNutaHDVtRoKYV2V/p2PaNjeh8g1Z0URoVckknseelvzTMgK9G0inqEariC8FFeP6Z
	 lFHjM4QELGY+PsY7zlwL1zDUm6Evo245TfgYq2lD3lJcJ52EhJCAXPSw4FuEw5zHs1ELI
	 pBqBFCVZVhwhkfKuuzDTI3+qoWgiYUv2+cF9UEKPhksVtiNdrmBo0Otzow3z4RQ1RnBMn
	 DuXwJhvW4U8R4gxXm5rWDN5taxuKt9/S3OgynIjE8CHIysSQdPoSkLdZ1QUf0BJgUjp9N
	 5i0FXi01IDRf28lKQ8Z1JQR4xf885m1jXzm1MbFHYEldl3BTSMZuuKxgsTgzgdMJNPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E297606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E297606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso376366a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 20:52:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915157; cv=none;
        d=google.com; s=arc-20260327;
        b=mnwdfhrd1OZCoptRmpundDgym3jEJkd6q6cVaXHlQrz/iXQEfC6ftI78W6wlxpBmdN
         LxX2SGt70xUro+IwE1gU5IlMQDk6jWWCfcBm5BIUAJbTiBD6wGVMTKgDRAMQQDnqDVjp
         53YRRo2KkjNawklHM3UrA0dRaHrIBlBd02qfQ+RJaTqY1c42iAWXsnhA08hMPPHDPD1T
         969Gg7ywKPaMhpeWfyTqfAecjM+w9160KqmuadCbE88rqesmUI+DWZrsxGEso9yycvWd
         fbCd1mLiPmKuiWwLQ0IS8/2zXICn26Gn60zYK74SjYBzx/CPgw4zuySYu+Wjtf0u22nP
         wJsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        fh=fH6hMCA1JldhEa2w1ZhhIUfM0/nGR8PbP0Y663ZqWvk=;
        b=eKmq07eseV7lgPuUVV1gzhSGWs2Z9+OadAev4nI6LqFbnegXMGVCj9rMA7dmgVtNbj
         CaYQefwClPtPZU3SVV9yE3fqNsl1K9NhWxe4v6GVUSLck78y5vshE7wn/kfPSR1i9jCn
         rNx2OXmiAN6XqU2dxvzbaiEJfgc3RknLF30acIjOubdkJdUFzeDydMF+Mt6TrxwN0JPB
         s+Xr89w3IeyxGM5740mUQXRZARaHhA9qAUAR4RwdDba8q6Hly2F4jay7h3RdLhtQiYGV
         D8Hzy5UdAh5IuKhOy5GaOMx9HTKBefzA9r9OXEkPbR4Almtak6Ib7JPIJHYrKSMToCk3
         w2lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915157; x=1798519957; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=XKlCR5y2QVgBNkk2Sf0FhjY7TQiE4YyL+W/1GQoQr+CgETljixo2wtJZ4oYaunIVZm
         eMl9pEyO8I+cvwAQXKKJY7TJoQQH8Kh0LbLSwncPlYTIw68I/cmzSKcIadndVbwsBrXv
         DeA+1UggATIZ3uKTmn76sLFRmk8mwreNCnFEve7kq315E6pmHxQ/ArLBdL0sLtCw5vfT
         qCDHfgTnNgRGdGp0k5IPia2CL/Cc9RzEoAH5wrori4ZctTjYzbaQ1VKsTO1yG3SMMv3N
         +tojlhHqMQKYRQOR9hKjNMmVk8OZFyC5MiYfPrLMeUiOnF+izpnM5oMxD7bnQGjsJCAQ
         fBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915157; x=1798519957;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=FLWX2AbWBSNBNlqbMR6ZShOB0jrBLLBMEJZd37JnlknLZRhMzIyhv6gMoQPTv3xrSr
         byMJaLwJgOc9PhQak8o0zKRYg+tdOpy/q5+zir4pXonQSRV2GKnGTO8q4OvQDYMdhUV+
         69zANFZhDirhjbUrklEI9zBYUK8T42BQrNUVIZ+SRcv7cAKXfV3FUA7xXMS++Hh5cRyN
         XtNRZCfbHYLXwwhZ2Lbm+rRHYHKfAGgLESkJLmFyg6YwMZvU9GNl9MBjtyY2+Reh8L48
         Fxn6Jc/spV1x5N2b697Oy3GwaBKsfSqDe6OxgAv95leTQaXS4XONBl+WNkYhR06nOWao
         Nj4Q==
X-Forwarded-Encrypted: i=1; AL+hErFj85bgcauHleiw3BdQwxspQmpRyy1RMNtGoc2dlUkEZbYLlTNKO39YrM23Ovn1mBPb+oLolqTQ5rmbHfMM@vger.kernel.org
X-Gm-Message-State: AB4q+uG6m84S6onKpN4CwRAonGCLi7ZllmdNkEWXrHnqocXpfDlv3Ol8
	RSzOijh6tnLXjLffw5486ppZW0WHttMeG5le5drN9F4TFl81ee9OVZuslMSHoPiJOkgBqIQQswZ
	9xABDvYjsm5+e53inpd1/aseR40dJVyw=
X-Gm-Gg: AZFdTZeoC9gCsAVW5iSLNou0qj7rYiue/bv5r62RExhn1hR3Qk5c60HrgvU/pyJSRuD
	tfEdhT3mPx32NUCkzZhqOLvmSER3g9wtY4PA3jTlELw6/4sb/2Nqh6/miL/jzygi1Stqm29ivZ3
	z0Lv5t0DdHiX5XENOgKH86+tPWOffqLP1/FQAWEN6gyCypp0dcCzYjL1ISJ9zhxsNK8C5fiF9qS
	zQQHAPfWAC4weSusWQTJb8cBA6jh4D1RIO4zgCMQOtkuYt91CM49l8sFg52A0sQZuxNVad/CrTX
	CMKM7CKVr7RlOjLzmruMXXgvJwEtdl9zoCGOyMRDu/RuvsCTo+Ms0vJalG6eRcxPoz2NN7EoRR7
	/jvTJJW04+5NhDMjR/pfPlzkEgM8IQcC3eNH1OAkKM81DAnEP6w61TUP9eWUwCTwrG2GcCHW7Uj
	rxY5yZi+wDUuahEZf2svl6XXrHl2acoUjs7SMStyCHZCD6SsayYcXxox/LZpE6H/XYFf9o2q2aA
	rbBdjVQjjACRGDZ5GCcvtgkXyXgb92xnxcTHR3xEuSzjhrsfM/dbZL4QjNQkYwTc5Yyz8Eq3SzH
	GTV3Ng==
X-Received: by 2002:a05:6402:2b88:b0:6bc:ab23:9489 with SMTP id
 4fb4d7f45d1cf-6d2ff4efab6mr434804a12.15.1797915156723; Mon, 21 Dec 2026
 20:52:36 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:36 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
References: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Date: Mon, 21 Dec 2026 20:52:36 -0800
X-Gm-Features: Aa3M54puqFGQt2ZwIEFkIbQDdF73UnDZgk3iwjxur2lJxXyTUnWEnc1E5SVhTKA
Message-ID: <CAKtGcbmRC-HKXRbcCF8PnZAbXy8i-RhB6=UZPsFAK1thTeGK6w@mail.gmail.com>
Subject: [PATCH 1/2] dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the OPLUS-specific boolean property used by the charger
firmware to require vendor USB properties 17 and 24 before OTG host
mode works. Only boards that set this property are affected.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 .../devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 16ad4f5..60187a0 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -65,6 +65,12 @@ properties:
       The array should contain a gpio entry for each PMIC Glink
connector, in reg order.
       It is defined that GPIO active level means "CC2" or
Reversed/Flipped orientation.

+  qcom,oplus-otg-properties:
+    type: boolean
+    description:
+      OnePlus/OPLUS boards need the AP to set vendor USB properties 17 and 24
+      through the charger firmware before OTG host mode (VBUS output) works.
+
   nvmem-cells:
     minItems: 3
     maxItems: 3
-- 
2.56.1
