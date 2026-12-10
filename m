Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912480;
	b=VkG5ZjZNLpKrbvEoqdVteY7jlfIzBwyh34NQuN6MYvoPsUKY8ySoU59Uzie9kp4gMrnR
	 SN1F8WCYn9aKgskP24wWAQav3bqEJhV8ybirsIEzPk6boyAt3KQ7GLD1KISh5czgnmgNt
	 q1+86XPmAVR2BLSQTDg7gS9Me4nqTDEiHghR9eiDD4JH5E+YseCZ6lcn/b1hsbvsPcvNE
	 zhMBNmpiLSv7TzmuXNrR2J9F2Q9Uq536tf9sUNHO0bmJjF9qPuMM39gNv6TU+3TClru/O
	 p2ffxeKk2WlgXDkS4PjCZqsNLeslNoYSjxvSmCNSas1KEC3IerVy+8gzwGCXyg3nVcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
	b=M3NnLymQrffjzLJEJVnEm66NzSoP70DTcVGJW1gBcBzH4R5hWXHsbd5+0nuZ6FyEJPq7
	 /vf+9pCGi07dQwxVFJGtQakgK9UmAKKMSv68AoDLIHAERTN3n4Pl6lxDHSmcJdPadi++U
	 0vLim7zufp2Gb6eFZeISHECvZK1cxvghiOnYbffoiWdKa8H7myH+ZLpu44qs9wRjk6SEF
	 UzwZSmePC9TX/imK3smKt0WJlhJvLITKcOOFx4sm3rtLv3ce2ZllW8NPtIpEaud8oxj5m
	 tSpFfShMjPmhawrBr7lfLkQCdAhErqfLb4sPo2cFzhR1N8MEvjBiZ+nRCmi79MVQJxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4969606A680
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4969606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6827795e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=hEeiUApEoUafHMPDVbz6nwsq4lXVKy4tMuoQ7tDW/oenuIQWETqWeTmWoau/LjTt0b
         wd/wq+MEWvViEAgFl4K80mHyKM7fdOLYJO9gWdm05UR7ILePSeA1zh8KpxSHNYymb1Zt
         MoCT+uBCl0lSKXtWpyWhpOyo5HjX1JB4vH3h+AufsGReO9dRIETyU70nb8Vq819s/lcw
         ECTAahFAQjUfKjolsZGLsZDeAohHGkFbESJ9y+/V2uqqo3zjIm4FCKcV0ng6hKISVyS3
         YtvnWHQALtiIftwkuKUnMwVAXolyUp4WaH1Rv8EKoUYGH5tMhCQLR8xuRzlKjjI4WiBh
         Oenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=UxAZTqz8Ocg8TmgJGn6G8Kq68NXKdbIc+XYPleHRGeyLCyRGT/czHGZRqXRRMaowcR
         f9Q+XAao0Qr7HI6Kc/glOdHKGsklzVr05s+K0hKvJQ6roOPTfnClZUCQ7EDQwH1avUvV
         Eq0OMxTs+LL36LSpujq15gQ7hTkzIbs91Mb8CgjhGdBc/97hMFGiVQb6VlN5TPvwSn8R
         aw3EeRvRF+w4vHBOOcCLoDe/od3PJJDYHRfJ9E6jxU7FL0PvJrJ4s8aZ9VfmsXOjb1Fc
         StumaTtdWkoDPAuu+ZLN96e+6wf8RSKw3IQfAl6qgt+Ii0WQ42BStAnPPRyL4vPhAaFs
         ejqw==
X-Gm-Message-State: APuU4Z/hHmDqpXqb+bzO//mEtfiOBVAklaPlDhcKAay7MMMQ7gQQsJBi
	BJxmyk0jEjxLkrXx1XirA4TcbJlV9sAB2T6ohhYQwhP2LtK3M91ltrce
X-Gm-Gg: AZFdTZf30GDbn9Idfjpg3J6ppNhEs3slc26fdXMh4KQEzooITQy9ijIHxhq7GJktC2/
	MaxwALnHIRyAJnoiLS+s8X0PxJkgmaaU43LqZKfNPcf8yoNskmw09rbANKx/5TMGuuMAOUvbUbr
	FNwpiWmdRFeKABKtDN3AARr7snACiKYPgTvN104mAnicKxmHC9Lk2ev9hZNCUZnASOFhFCHwzNe
	gb5NnbQ7pUVOwdGs+HIb0eGIHuf9HKkGvw3JGr8lsasnkykeLNzN7/VLPRN+rmwrMV6xdrI92Yk
	qHrrQZG1yTIOUVvYJshIHKTy1ANKl3aus4HUGEVwoTow0M3PM/nlI58KLJleH221URc2N2mfGka
	FkxcKGlk6r2BSfsftA3t/lx8EbosD4V8pEKPzhgZ8agRM7I+ur5P4qAEbODisy1/hlQW+Po/vq7
	ctLTXEmdFA8PfrlxPUUpJKqRMAFYob0h7rjOPThYtcowuAfnzkzp9tkh7xKkTcH/aLzT6WkvuxZ
	lcmUJN27IhV/hyE2tflhKRVYEu/PGuWVDOzZ+ZXJySsQuEzeVfguFzaa0e4aoknBy7WKZScf0HJ
	+9wzGhw7uP89eHa/WfZDX5dzqaOZ+luqNl4cl4an4GKUqQkq2Jt0CZYbfyjo8PvaOforaJ0I65S
	Q80KlaLUOnr7OPoGuWDL9ZQ==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1

