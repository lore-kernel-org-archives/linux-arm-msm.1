Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376088;
	b=B/bwPhfwImSK0glvUiCPmVZs1zFBC050oYDwI1GYXZHty9+j3IyEU8up9n75X5AQ4b+p
	 MFMSy+geI7OaE+oJQTRd3ATkwaPGjfpke3w2PLXIA6KyeD9I9LRvZn/VBfLdlyiJOJ/rN
	 xhxnYp2FegMvpfvnr9BEsNg09msc7R+lvFEsvAfyEewbFivgTsatOr5De/zqzxvFpJG9o
	 mEcIGlYgYDA3ujaSSEJ1wfkmkCRd1W3rpvp3jcri/y8PCMSYR8BlRCNUOrAkIsNU6ni3T
	 tCU4gkY71Fwu0ZivZmMbo41dOfV1KH8SKQ6HoSGRU4MHT2ARDFiybIUZaO3MKgNR5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
	b=O2J6F5KLzQW1X9iMZqFUUgLBmAeDc3wO2tH+ulA38RlorIYsLo3LdNMf2X0LCI7zzfVQ
	 ZiQCtEzkO+sP9ZLArTk4q0zCUTw12Hszq7zHaVYGCyBzDsT0zVZ65VmnA8DZP+ELluQhZ
	 1pNA6wZClNWt2FuGajKP8WxA2kKc1UOF0Ih7+ZnZa1wKhw749a4OvU05BStJ6eRoRKLxn
	 ajKbezg+VfmF/rhJ2LBZ2QWI//hEm7/iebPmkagesXkRffyjhPSqH+w/iuIv2G78SfWqM
	 8aYWjZV9vrfRrB0NiCtLLrz4PRyEYZiqWR+RhZhqwQa3aOlmYwEQC1Ml+yVurrZEFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxRlakWx;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6427606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6427606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxRlakWx
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so6998819eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376087; x=1798980887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
        b=cxRlakWx6+K34bg7Y3p0muOG6C5YSEDGFkTaIaHxCxR1MIMdqtDcMRHsGrB7sQX/Px
         a4lDUnGxq/trjaMtvYFZGL6pIJ0or+iU2lxGefWsv96UGtTwzFqgSRmn6a3XZD4FtMcO
         1SDkZbZhdIcHq6vdej19NuvRJdCon8tiLIAxW2uI221SOscAUVJVieHH/ZmlxghKS9mn
         /ABcwRPwrs566eBidtmS91sXOVsT6rxiholkP5ZzIm4h5woruTm8eaCCW/BbkzqZLHMN
         uHz4C+GbO+kWe+Nnbdf0AtU6z35wpW5Ng0tLdzBqwLMV0EvXOL4nWmb+uCdzHR6+LZ+o
         AaWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376087; x=1798980887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
        b=uzzwjuUcqRNtUQPq4e1UpHaXuqp1zpGwfGSUiCpOtm0w4SsYhRZEP72D2w6EtZQ3BS
         mDE4XiYxntMdUGbvvaSnj8Tasu+dNxFDsoQeeDQVbX9M5kVHS/K+/V5usGmqCUGWVeFv
         YOnbkz0dwkARGoREbuWpVWCy7XTjW2Db2eK5xHkJFBW3H/cK9eRr1rmcq4QP0ArDj4NJ
         8vvZ0aRN8GD+r5s9QaTL5TwXEkC42T6tRIgQ9V6IxEKzR+4HkmDACgNPWg9aMQt6WxX1
         CO3j0c3wz6eoXpDcDlU0t0WchPk+Zcrop/T6SupNOOCGc5kM1zBQmSTHKYazoTzDghZ+
         hv7g==
X-Forwarded-Encrypted: i=1; AL+hErFyDfudI/1hLhtim+mwFWl5mP+dFEGjE+t9Fzax90KxIdmBh8Hc+YwGSAH3prSGz5h9PNvohp9tZ+aeuQ3W@vger.kernel.org
X-Gm-Message-State: AB4q+uGV5chlZG0GvbWH/PXSnAjASTIC7xeholjpATUMeuQqz+/veXoI
	3p/ZmWEaPQMejJM6qP0XkZGoAYakitUe/jX96wN9LnTUgSdK/imvMaHm
X-Gm-Gg: AZFdTZeqPVGHjbKJAU2XEPVN4zq6Vzr5EtJufMy9MDfQtFERIDWE9elU1L0GDYsUfIl
	sGPDfu2ZTDjknLoDY2AQEBUHm4zRTJnJWlKj7tegtT8cSfz9mk0Bw9PBmKbsOkWgL3oxQ2S3rC4
	gskphr0atjkYC46t1Z7uBSc78DNdJpf8dhqZ1OlX/DsINMEe+LM6WQqfQa01a7oWGYFh40FypCu
	s20NWBImplnC02O1eIq1KKTBp9nWeHPWrbVlBaLJ89aaZzra1l7Qs13mJxCLEZUH+wzhph6rXli
	Vxcv0bL8KO/PnV2BMkTTaG7L6z1FG6djODQ6EZKNoBJKueEBnf6Kh0xq0U8C9tUDiMBZAOhWXzU
	k2B2OuQCcUD/51X5vlACZ4n2NAD1RHHlYzIoQptSLKQdKZiQP9Q0b8Pwb45hO5U0z3775kQBoL5
	gu/4nC3ZwphXS1tsBTwzB17ZcEijMZDwRE/zbpWTi4Pz/h9M1Eas6oY51Tm6Ht6hoBExaG60bQK
	mrrKUCgvVMw9IkMWiy+MLlFf9el2UCIroLub7Pqw4A/1rY5AnN1OzxZecbKFp+GJqcdj9rC4V3g
	o3mE2JZI5ox7Xb3xVDGetHhLM1gwfPzePmAjTJjYXbu8MoJjJTVzBSFsbCZ6q36elmEdAZB8/WO
	p0MsjK6/luMEVocSoeMu8VHfH83sT4D9GYdfJ+4UfCgJbGxmq9vSLxMVdw4ZbMz+ia0TBUKS32B
	8CyeZqQP8XLPBc9PTX+zZRE1Z/hLW9tRo=
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr18633345eec.23.1798376086828;
        Sun, 27 Dec 2026 04:54:46 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:46 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: arm: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:29 +0530
Message-ID: <20261227125433.396-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

Document the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the
Snapdragon X2 Elite X2E84100 (Mahua) SoC.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb00003..df6f046a38f 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-5-16-bf1xxx
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.53.0

