Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797199841;
	b=R9VRe4NoL+2QimDufnL7MzVh6sSYMPYqK0V/ovzBjQQMqRnpKyoLeWNAmM0acq8c5Nlg
	 O8AXAIdoNHnZ+be5acLI1Lzjqx6iJdZqQbvt7ep38VHeX+BemYeXpQo0OTtiUt/hAQopk
	 2CmgjE8qkGBrkN4rn/Hpp7Xq+bJD9iD/myKldRcp8pc9ejYOuqMRxIszIV7PDyM2XoGsb
	 46NkXPHyG0R7K1qfQix4kF9jvveZkhThtKrPFyFrd6ZUX2H9dXBd8F4Vp4WC+cVZARlP9
	 /BUipKQYR1T2TOIurciM6tRiS8tWP7njy9HqufmUAZBpP3xmNtBi1YSqpjyPnw2P90w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R7SHfY+VtKvr5As8kLfnqitU58yzUTW9FrjRjkudVmk=;
	b=mgFoUPvnH1K92YmvfcezndIWLLEc+5S1cocOQX6thM+FWpkOxiLOtQxnDOHgfPzIxQ6T
	 6CwT9eiakUB8sW37vEkkO4i2gTZmg4gNtO4erPWBOvM+QdMhmgUL97TyEjHsGpuzR0dty
	 VPdG0FmFiOQPZOBtG9sKT5BezgT8NqGin8jPLLKQbIOLRTSTKwcOg7ndIfdmarU5csO0k
	 COzfpOSJnEk9Gswlm9HDrJ0Nrjws0ZurZhZi55ViZeiJKW9uRg0KZPuCYwx57b7ODpOBB
	 YxEScx/Ka98nqTnQc08OkPP7+/IDwoLwNY3//aMK6uONZiLRK7/XbPvsQ99Qgfnw58A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2W2vpTJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D299B606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 22:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2W2vpTJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797199841;
	b=JHMyj5xAmdpI7xCUOkr9vdiQ2tyXkSGaaSDHr3Y5+mWRh+lPFt6d4MlG+8TDahN2Mhq3
	 TQ3yGUuC5wSzrpRccSwwHVSw6qrKUaFDpy4DJ1YGVAN3a0d2aDLU+fOCsxCgbplp2hVpV
	 YKSCjQxU6j6kuXXO2U3zjPZ3AOyse6bpbtELnyjgl87y0Jhvb34k2FG47guMa0/Emcp5M
	 ETzSeTYWIuGhnymWwYagjBqml69lFzmlklKBNhr0mirUihnLSZVV6e1aW0ue00B8qtySP
	 EsBX1V3bFXKqIkfimQ0STFNPCp/3FIywWscDS2m5RSEj00fPXk+IB4mqsQ2+g2cQaEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R7SHfY+VtKvr5As8kLfnqitU58yzUTW9FrjRjkudVmk=;
	b=CdgR/k2w4V49SKL36HMVPzGPCvHgFTeRVIE0LA49YyMY4ONElSTN48P1bV8J4F+s9Xxv
	 jhnktt8HpaIMf30j/HnHadlVvbaW9Y+MqkemfEnC9gFINzkCxZgpqP0k0E0SQj4im7hxW
	 JgwqE9FUZ55bR358SFeA5jr1fB9IwoxFDg0RRcZ4UVlN1bGkjZ25cVHfLU2BzGavwRWeg
	 qyfY2p1kX8u96B3Og3tORl6VrTrGM4UQiIIg8UMmkX/nH5Dyk31xO5vcjX0wL0X2QQCJH
	 1iVY3ZSUZSARkB+1BnYrwH2V1P4yPf5ncTsag2iwlbt8H+rqyGfZSRRyZvty+lJkTqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 044891F00936;
	Sun, 13 Dec 2026 22:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797199841;
	bh=R7SHfY+VtKvr5As8kLfnqitU58yzUTW9FrjRjkudVmk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a2W2vpTJMtMsBReZxVUm6qZ9nogH62JJM87QcyEAleaPaIzL88N+BPhDA9FwYf6BJ
	 xRA2oKFPx6M/kwWY2a+1FsCqzc7BoEbmgxd6gwNLI63vX+Grg098bY0jAKb4cP7VW8
	 iv9aVQ+0KdCNkOOssXmmQYX5SH2SsWjYqF1xpuelLRwyAPeNsg4/Tsk5+ebVId3dMe
	 4qY16AOAfPYTeTO9owXFq06EMAlpn53wCvS1+sFquFgc+mXldkZWOr1N2UpKXYbRh6
	 8bud28Rd5K7Y8youJ09Klh5pW42yhArTh7i5JAYX9C5vQ7tzh0I/9MnOW4+mfRCukF
	 NMcLm5v3+64WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8840153708;
	Sun, 13 Dec 2026 22:10:40 +0000 (UTC)
From: Troels Vognbjerg via B4 Relay <devnull+hekatombe.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:10:38 +0100
Subject: [PATCH] soc: qcom: smem_dramc: Fix DRAM frequency overflow on
 Glymur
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
Message-Id: <20261213-b4-v1-1-6eb495c55a3f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3SQTXXPjlETjRKNEM/M0MyWgwoKi1LTMCrAh0bEQfnFpUlZqcgl
 Ip1JtLQCn5cjwZgAAAA==
X-Change-ID: 20261213-b4-73da3a2a67f6
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Troels Vognbjerg <hekatombe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1039;
 i=hekatombe@gmail.com; h=from:subject:message-id;
 bh=JSQnEhHFOLrW1p277JHoSYxGxCeu6dWC+yne3YjNjgI=;
 b=owGbwMvMwCVmo5KxuyxHyZ/xtFoSQ7a8+IPEnUW75qR372f7t20ie1CH+YT1iiUlfVysR8uOe
 KbYxMh1TGRhEONisBRTZDkVo2s5h+X92bdKsV9h5rAygQyRFmlgAAIWBr7cxLxSIx0jPVNtQz1D
 Ix1jHSMGLk4BmOrXVowMb67d+vLg+//5OVv+PMgt2dfeNPnIS7tOi5Q7Iee7FLinhzAybLnheXG
 SuU3Cpu5KdhnNjTpycw6ssu6IZOGKuGft89eKFQA=
X-Developer-Key: i=hekatombe@gmail.com; a=openpgp;
 fpr=CA5C2D399C04EFCDED225DF53C2468BB766C224F
X-Endpoint-Received: by B4 Relay for hekatombe@gmail.com/default with
 auth_id=1865
X-Original-From: Troels Vognbjerg <hekatombe@gmail.com>
Reply-To: hekatombe@gmail.com
Content-Transfer-Encoding: 7bit

From: Troels Vognbjerg <hekatombe@gmail.com>

Use 1000UL when converting kHz to Hz to avoid 32-bit overflow
for DRAM frequencies above 4294967 kHz.

Fixes: 713f6b15f361 ("soc: qcom: smem: support Glymur DRAM info")
Signed-off-by: Troels Vognbjerg <hekatombe@gmail.com>
---
 drivers/soc/qcom/smem_dramc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/smem_dramc.c b/drivers/soc/qcom/smem_dramc.c
index a1964faf2341..4e37a3532ed9 100644
--- a/drivers/soc/qcom/smem_dramc.c
+++ b/drivers/soc/qcom/smem_dramc.c
@@ -344,7 +344,7 @@ static void smem_dram_parse_v7_glymur_data(struct smem_dram *dram, void *data)
 		if (freq_entry->freq_khz && freq_entry->enabled) {
 			u32 freq_khz = le32_to_cpu(freq_entry->freq_khz);
 
-			dram->frequencies[dram->num_frequencies++] = 1000 * freq_khz;
+			dram->frequencies[dram->num_frequencies++] = 1000UL * freq_khz;
 		}
 	}
 }

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-b4-73da3a2a67f6

Best regards,
--  
Troels Vognbjerg <hekatombe@gmail.com>


