Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046692;
	b=u5l3hjRf8oE5Eq4N+EaltRjqstegOl5KS2eEtJbsIqnKbM4Omx277u8ei/2PNgAWxxlF
	 COJfUS3EJVFdHiH/w4gDVnOBcJCVe0MegbLoPdYw0j3SoTNaHiLN5iAp8CHl/rukQq/X+
	 uFK3hSjQ1N1RmOBIn5GTYDcNswEl0TNCMurBVVic9kafGhi9EbnbWjKfnNBJficSJxi/X
	 0PZNGlIqn4Cn+sdQHypgQcf6/hQJYVBVDBzPi6NeFsVNj8WrzLCQXJmb6a7JndVB7puGW
	 BQDiyRcExTheRtO7ygjO7sIYkCPWqXy6ICyQva2pZleWgoCNP05p4VCXrvzYAXNTOHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=onVvVGWi9haBT2y4v0QDvk1G9nC6ZXC6xFBEH4AlSEFj/G0izUSrObKSN4xURQrMDw61
	 IHcgLPJ5pbSRPhTwBw9plZmNDvla29RZlJdDuVR6OK/4ovr05zoWJsOfV66pboI3Dd0mY
	 jn1p7DRL1Vwsjq3VKmTVmI5uNsY4tngr+Brisb/vQwMoqarCCtVPr1xDfsD2iS8O9W1Nt
	 faY6D7WaVWAfUVdSZr+j93wNPDYhh7XoftLz72kP2UbERNiiAeuR9/zWW8Hlz8d5PZwLB
	 mgytpA2DMIy60Vmyb9orcQizF8hfJoBZ39nipXKOToV5YsgcX+IB/s6C4p9LTyR/CUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcApE087;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848F4606A68A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848F4606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcApE087
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso5407505e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046691; x=1797651491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=PcApE087CZ6bTRJuoHHCjRT/iKMuVq8MPmI5ejHEiQEAw3c5rbYS5TaiMECJ42n4dA
         oo8A1jwRn0WbG4XssLwLp7Ws9PUCZgqjMaVU1qhwCobHE1xIndh1AWPTAUxZutQZJEuP
         bIcPIwQrcKoLImhuR5UBqZzdNlCgETUAfFRZZJxxYixlnYDBUrw3GNUgkxvU6o3rgzwj
         Uj78Z8P580BJDbdJYG2P2SQpGqwc4dHYzh2CBLNv3EFZJ/jPrK9Seag9tsV+6PcVk2Pa
         5kYMjgcWms2NP9A57i1O4myuxyS/y1VQ8l97dIX/l8bf56xoZkbrJi3B+MY6Vdx/1YvT
         vb7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046691; x=1797651491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=uxOXZ2e8RcoUPi+PM3ye6dW7Vhn04SSaDtUd7Gsymh+C+gnDR296t+UNmnStGZrKgD
         lYt+/gbcy/HJzzQ6yQvLkBMj/Lh9FWmKe35yR3CHIJeB0R8MoupNyu4XKVUMHijvlNVJ
         H2ermrDmAa9b9gsYyoHWCJS1W54YT4KKSYQYNvFHDE3B5dUR0N75ATqv4mtzb7wCno9s
         VIhd6FkdWucMsVHxXpJAwESO3hipjC+G11EzIBjlhGr4f6xXnbvhy46d0meRWOSU8Ugz
         0nkFGsSMmEkawCHWHbkiwMxL3b4NNFGmftnypLKHcIkl032UBOL4IAm2ARlfbiLL9g0n
         8K7g==
X-Gm-Message-State: APuU4Z81HrUUOZp6vfTOt6frGbcIdLLNEyNYJJGj7w1Kfua6BSdd9e0L
	+bYqLQDvzL40z0Nj9eoS+iHTB9ecwcuEcWGCvfvtUB1wfzAFuZmTyRms8IMnfGpo
X-Gm-Gg: AZFdTZdbWQqdTU1PWmkUfHmeK6EmhzqJGhVFbYc8GDO+WQkSthr3d67VLnZaOEKDcqr
	/TMKVufIb1kRBUE3thWWSU72LtkvkJxXoE/NX/crzRmgDvfyhLA7q2QaZu2QxxQXfSDujeSXquc
	34Nqg1iXDkJdlr/IbAZQpyFq2dq0EBWi1u35lsVeVHqf0ewZ4r3PbmUmwkyBJc6IFjv1e960tDH
	QEvHFbIvytzr/W2FoMPcU6+ZknY1n+QiBFzw0MBgBcpoRS3Sopls49GZDBvWfcEM3wssbvEETR4
	x28u1ovPxAyalwyqvIFuFDHiHDcqNKQWPFz6R8yLUSVbGdtnSRYNp2N5w+Bw9XkM0qLZTX+/jlZ
	eAukTtojwOJPPVp7ADQ9skDPnDvYM6GFE1OL+o14/XcqUgRzdFceBt0lFPKoLteFa/tDDj2PbDP
	7nJY7Hwmszjqu7FHbfGIt31ebFuJvCau1u99x2MeWOrZWkr7KdTQn5JNSd2fSBhfv4pweqXDEI6
	cebfOI26N7kNUVfvfHdjeIvBJvy724h7n28aTSDeb9lW1AuxoctZTgd9NDs6kKGy5T9eYtuvlLr
	z32StIQfXlD9vQ/LHt/TM1ck6CNlzyj1JE/VwTo5b6d11XXI9OElkZ1rHL2soBb8q2yFjXDNDBZ
	2ikj/Fnqf+pWWXrOglbYU4bqeTQ==
X-Received: by 2002:a05:600c:6705:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc34d2d086mr5919435e9.14.1797046690891;
        Fri, 11 Dec 2026 19:38:10 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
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
Subject: [PATCH v7 1/6] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sat, 12 Dec 2026 04:38:02 +0100
Message-Id: <20261212033807.32422-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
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

