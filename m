Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=obNzOHOp12fwQUw0rfAEt9sRCIntx4dsVApgPyen8HC8RhIdiDrDnNL/n2K1vfqttuDO
	 z9V+YK5/+eG768mDTmvfCnCD4SvHP4XCTr0AQbeg8k6ojdp0h//nBGX8OmTYHy5+QPCtB
	 f9YhNx3BlNEqPDVZkRNECTR+zEVykxbNmvnTA3e7v7Pw0lvA2mt3aGm8F8knyOninT++W
	 ADUBjXlLPcK/6t0RiuMPYnzNS0WgAGmyHcG36nVmH11ScxRKkrWkp5yq6muRVpaGQhdkK
	 l+f4B+en4kGjq1HJjZ1U/I0SjBYrPyBpXTSfyZsugDCpwVuk4a64bq6w0sdfFcfuqjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
	b=Su7elj3V5ajudfX12zP0aZxSYYuSYDPaKP2jDUdPUs5/4gyCaFG1eL888fggFCA4BoFM
	 stktKA3XxW9NqkuYEqfh08XRsNE8oW+FfCne/51G+gT/jW+HyC4UdfJbBoCyvhpq3Hmtm
	 BCVR1Mip3a+7gXf3cGixcdOVMIyg24ysOyVJ8I7HEgYcMmptITzbaoZUNbMPoWXfYp8Sk
	 O7UZ9XDrvZp0Jj0aNvHtlA580o39H95CQTq1+IMbCxv50XzFtcQZEXfIi1VzySbSVuNlr
	 yRYVNrfyPVnDzQdeexU1OQ6ZjH96KaTvXB5QRkXIhjcgGTxvshOdz6POKJHqqw8Jptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEF8606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEF8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598afac7ebso66624066b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611991; x=1798216791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=KaIqpOiyEbSsa4T1cBWttmepz3B5dw3STlCSDHFuv3f/Ftdjywq6SvnSQgSi7Khglk
         s0omhT5y4JVDX3iFiZYKUys/KOl1GjeD5MyJb8qYkA9uhIK3HuJjd+Wh1UiQP4dpkdf9
         gjf9T/CVxRhseSSsuHrKju1cyuWpmSCJNxwAcl2eq5Ju9aDSh+VY3GO9kGLAjAUHeykN
         yGEA9LHNaMkFCYRAKnHX8LMG6KcpN2ATb/52GC0Zk9e5yjOVqctY9OW4uu603UQU9eXi
         02VhzPW0DvEpRRq3iIBKPGWm9nAs1bylporHib11LiJeqk4absBqLbLJSga1EDkB95F4
         hElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611991; x=1798216791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=ldG2uKPzvbZD12JOTyX9v0o/eodXJCDoeeiVljawZIZ4a4SOrM8gyD4AEdOGw8Gllz
         TUZ+KTZYdEv7if6uBpzteb1EXOyoL1nDsS0bDiQjh5QDaUUb2qQrVvsiNtpuWXm61k1Y
         gotWnVUaE+0mfueE8WsiDJ0qynMZE179e5P7827YJq9sZj5WRdzwIqpJzJH78AEuEHm9
         GPTbA8nn92NC6CpO/rPTiPR9i69IJTp3ndNR86M8hY48YQYyA5F5PN4AdKwJJxlO4fdR
         Kbv0Yubz5Ua1Z7uk9ZA9hd+z2UMou+KOPRGA3WOsCiVfbUsPz8+BxZopO/C686iUuwvn
         CcZQ==
X-Forwarded-Encrypted: i=1; AL+hErGhH1504CUQ5xqkxFTUHzQln9ENCAOS3S54IRXzPKuk4GhvSGZme1sfTKxmgY6AHp62IzX3wLWUPcKvg55q@vger.kernel.org
X-Gm-Message-State: AB4q+uEFdamuHMmL5unjUQRtNgmL6QiIUhPfZPLnnfnXrr/eSL0T7BZA
	wiOYCvtUqrNQzx1WRNumrbsmrq9t10M4lguZn/c1wL5Z/cOvO+FNzKC2BkZthljbeS8=
X-Gm-Gg: AZFdTZdpvPdUB2Fer+u9W97tEjT9gZNWOKMe8KqJgBd8o/y3gT+x6Bvf7NZfI8pVwRc
	q844uA+qCLrRjaEP468sX3zmTAPFFW5LyqRuxRb1nbTkc2/+DI+ZVb/NM7wPW8QoI3Eq7XTU4yB
	xRQlfWwEwfCPyZa4QdatUDeXBnVswaJTen/7M9gwXbjjh6ct25zSiw3FKs+LqsiK4m4QUDx0OE5
	g7jmaA/4f6s18hacXcQxkfuYbqRZX+m4d3yKfedG80O1DKevOdu4UcIOVCx6Amf/Nf0HVpRlICH
	IafEUQVsPUUltmitjruM3ScmFN+k0xPf47ub/I1N6ibnTwASYLIb90OyRppYIxHGHaoeCOFWkRp
	wR53IR3Q7r/owQaOSvR+ONgDAp1id/ByMp8ql0jw+hs8IBqP8Rh517J47LfL8DddKirCnXAXkXO
	JFYfq4WNtfVK/dQVztZH1J0yQBG4FI9eZeFZts12YSO8u7JaPhRTS9LVqpwtbOQxVf+xgvDQTQO
	iT3D9Zo7vhFBIkDRRgNSERCErKxzDZdCe/jVImVZ/FXi0Lex2QjfF85zi20jUl1faByOA1BVJm9
	iRgGUQ5+bBHitnKey5U45+9aVwuEnQmJU78ygUbCEqf2nOYNF3gjujvTY7wEBb0rpeOB5JZX3ju
	ZsRNw0BaBCYJ2c9v8N1GHrRLKo97y
X-Received: by 2002:a17:907:3c8f:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c56a37589a8mr451362666b.37.1797611991245;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:39 +0100
Subject: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller
 to SPMI device types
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
Message-Id: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=930;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZuvFJ5rE2dsYcoRfIZO+6ep+Vr9H7Q8d6P0f/pKM0yE=;
 b=Y/H6G9mvAHq1MFLcmCSodl5O17zDU2OVi2je2e7bY2Hy5Pjaxocb6dMyOUGYPYZoRM150V6Pv
 Qc42S790btlDO7/MiDurnFU02lfVJE6NaqT8RZlcJWe4FzWv/CtCNxZ
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.56.1

