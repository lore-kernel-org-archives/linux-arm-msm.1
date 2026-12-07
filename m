Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650446;
	b=PLyh6zZJsDVPwm94kbHuKSo0zy8ihAnRPqD2iUcigACe1DuiH4iykDHLzG/aUqdHopEX
	 3EBfqmGwBeLXyK1dY7hYACGGZOA+n43spaQiuhgOwZYHq3u8ayPxnNrfdX1+myWKFwQaT
	 TBVZH/wkFAda4SxU8BEr2/vGsZ3QUJjmQVwJhVi70FLoYQZ1bZJmB6qV7xcAUvgaOOYRQ
	 S+Skt60g4RpXsm/0FeY/Bae0XL85/I7CTRa5v27vdHfGtT5oVj/z831mTMTGvbq0smwud
	 aQsg3zVDc0m/Js1eGBxrZQT8hOAE6GeJPAvNUbgNCwr2f3qnpZHOmsSttawJ0PysiRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
	b=VlyhH9P4rq6N1ZCoTDTJbFLt13OmNFbeXF1hnmMGmE1mHljZOpXdW2pZYcQfAE363skN
	 aW/AxlY/uk7lrdouIJjYWRyyvd1iYLnp2o8qyA13Mp4XAhFd/OjwUoLzZQkQX3kbiCUbz
	 HM926xTmtt4HdfUl04lYVYXqUS16X6/6moBiE3twW5aHMawgNJUwWs3+VuejQFIryjMRR
	 r97rg2h7s6hPsgP8FE996+94Lox5vizGljD7f7zNZhOyjBzWWag56tne9Jk4ARTY2c5KQ
	 O+4Q9c1Y6FwSOpz/2MLZQltf6raPOrfbL8crJvjOkccpOfPJXZbACXVFCSX2FxL0GFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjhsMe1j;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A0E606A324
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A0E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjhsMe1j
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso1733607eaf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650445; x=1797255245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=rjhsMe1juNeT+5+SXNrJKk0EsSev5vBdzMDKdMQvQA90ECkfDl2FOmYFoKjpD3rG8W
         CT0z5KqgaSmeiAlVf0kqAHeYGZWnmINsYbHbBtOXTS48YNAGAzM2Z73YJsG9dgmZJbpU
         oJt/a8Yg/BSNoB/7d+97WYJ/8mykJfG0etVsKe8Ut8GmhnJUTJQoxC4CeEYuJTxxqq98
         GtGs0Tk7vbXFc5bjeV4bPH1tVRlO6zk1B3oy9jIgGQiutAx1l9IOQORLROH3F+g++FbW
         STLuskNgt05vR2BpZyn4Y5c48GqH0+EFD26gaarcYCqLPPHC0IloGuyUDYmOkpg7mUH8
         JQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650445; x=1797255245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=QLIi4zzwC6Tq91EydQWV0jM7UAUQTDtsoI0B1jG6ycK0++DXjpWdAACusMLnUq1QzT
         fqjIggnxsDEWwQ+G1Hns3TYWyiR3LiKFzTb/mwCz7cT80+9keCQq/Ezr4JGbKtXmElke
         3gIIdxfEdbgtwEO7LRBIlYEkVRurq9mq8LA3YCJDbZLcQHh//IUlpeoQ+tAFlR35rJF9
         6t1DCOwD9bzNHE0nFSUWmQ9nEswe728htbanyJhH3Xfiq3+mRdFgsgarXsEG9szEmFVu
         kORCNWcmeAbkXptRffsHZf3JBv9kY+2H6HVIYfMcTmg6rtlfLu/2LZ32rxGOYgnAgW17
         fO3Q==
X-Forwarded-Encrypted: i=1; AL+hErGGLi+LiFyHZLsQ24kG9KIuhAY6mPT7s1R2c3w516OYVJ2hszlS2K6ELQRGLrnRpgq5hRVrqSptLEtfwlxM@vger.kernel.org
X-Gm-Message-State: APuU4Z9klXPQWhtnWamhbLs8tmiibjyPS9fQqANF1Y3krIFwoVY7AXHU
	0ttswjl71FvUlnz2juseuy6jq9tQLlsS6CnSJhXa1wolpQO5CYghMyFtX74J/IXD
X-Gm-Gg: AZFdTZdeUm17jzf1yHVfv3715jKWl6N8mqXTEZwPiWI7RATg96M2PZ3OXxp3IujC/Ro
	pCsxWeqes5xgc3y9ohTON88giFSdwkCAkWiW+t79L3C64toCgde1PWw5a0J9o2wVFZPpx6rTqYa
	z0ouSELy+lj/5W2L8zm1VNIILWVejFPjUNhQFWjQ1WSGi6A9wHgLoetupoNTYJq2DfxgOoF3xHX
	Dh4PBzBl0q1iKiz+scVSrgWM1koFfD9M7fTwAl65xE7PB0QF7gDVwMgPdS6Zh0mbHfdXMxaAFZw
	iOuMF+8xFdQqILz3rHuAy7QVsOvIiQ0KFu3aNN4yd8O0aiMhHQEaSj1XhttsHCDJA5lbgcxB74l
	LZlQdqVWgS97X2Rl7PoxID1hDB/ERdnHtC/0SnB6UC1fHJRejtR7s8bhoJs73cjaJoJnrkBDITP
	L5mOpMuyAmHRL0ehffnH3Nb7YQdZxbCfsmtI/MhREJc1qgsyrNgoF5OiV8JN5VMpAVFUusLcvJ1
	0LQR1WAs1Wi6uiluxe0t5usjH1WMxCz7dLjdEY+zhyYqLgkvos2oaxC0u03Zkq9KQCOXrpscyqB
	3d1j+VJnuGqUCyz9b3t7bsbL2j0xdAGbzfcZNitYmRrh0fdX
X-Received: by 2002:a05:6820:1606:b0:71a:efbe:ef1e with SMTP id 006d021491bc7-71bf1acf201mr7848402eaf.8.1796650445258;
        Mon, 07 Dec 2026 05:34:05 -0800 (PST)
Received: from jeffmr (63-152-9-78.cdrr.qwest.net. [63.152.9.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm9534828eaf.1.2026.12.07.05.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:34:04 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/2] dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
Date: Mon,  7 Dec 2026 07:33:40 -0600
Message-ID: <20261207133341.6866-2-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207133341.6866-1-jeff.roach0@gmail.com>
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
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

Document the HP OmniBook X 16-cp1 laptop, based on the Qualcomm Mahua
(Snapdragon X2 Elite, 12 cores) SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92d..ca13205022 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-x16-cp1
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.55.0

