Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208124;
	b=VXcSLTdfy757uyXaTkSpub3Og4LDE92Jc1gi5nrGRT9DNhK8oKUozWBk8XjR+7WjQ2Qd
	 E1BC10sahY7blXCdldzdz90rH8A5TfvFb72jBIJJ2kq8U4P8JocGktLyAOg91PM+YVCiw
	 0VJrqaw2eDkzkeyyahApLn99p+r3DIBc2zbDbCEQLilpcO6tB7/njUMO+GYuauwnFjj8G
	 gVaLI368Y955J1AxI8WcUABItnjQCnYqeQH/YCht3OlLBLzN5KA0A5o0DuL3JdGg+VGDQ
	 0DV+LwLVJ7ARx08Y5u6JFScUvS1+wqLMEqfIReFVuByDsDjRKLPYdUtaP4hRvXBM/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
	b=A4YSpb8DoMPBo573MBTQ1M5rKl3nH4K+8IvWb692GLqhZjWMqavkwjLydUMbdqqhitWt
	 WeczE6YFvRmhaWjvtwbb82DOvOZ8D59fE7dBD/Y5dKH2mSSKTGUoqVdfLj0YQ6W58yOt6
	 CQ7sx1c3T5iju4A2LhOLSHvFVHKYJ8CvF11mTgVWGIq3oXS9uc/yDoDq4xb6HRGnsE0WV
	 MbH/y8KDSXj/LZn8zavpsm88tj9DUonZmN2HTkglLNkxgmF4SbJBXXAWpIH453/Yo2rSw
	 xcgVyQHq8nopBPKsg/RPQWHAQPYyM+TzdSrBLoi4hLnUv59WgrT5lljaS8eQ0b+pTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sx+RQkSa;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C33606A33E
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C33606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sx+RQkSa
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9264d6f5122so27352246d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 06:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208123; x=1798812923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
        b=sx+RQkSaeVz3t1pXPfXxRqVqoxVXQIHxXmzo+GrY5Q7qJJ2soVnXTfwcpE3w5/R3KY
         HnWypTm8sXq/DNramt2u6Mmq911p7svI1+szQ8ikEo7NOCqGOb4OGxfrJM0Pxo1OKqkR
         fubKs4vLOwALomD/+iMub23wOl6iwnRpTFkpRvpXbmRvKnVKlusCqNUy+EFfi1gOi1Tw
         afGWtPKC6D/f+viyER0Z+12fVxeNQPhFLF7QAJaQQba7uYVEDII1L3vDnyhHvxm+FJQt
         JXgh0sYheyxTUTp3sBYdPzgeO5WLl6g50zCidfS+DohQmDWTv6ZYih1+PD5RIwZiGHgH
         MS2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208123; x=1798812923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
        b=nX+zSTqt4Qdh3RAdz0DBHj9BITIMX4fJKuEtf1NLrmB1sRWoX1h9/9TKU6hGCl7M8X
         pevPTtUQz4jUe19eHr/PDjDvQwqr7UQd0OtgNpRcdvlsRE1KfIoqx3miM72/KRV2Mx0+
         EaEmriB42DPRItDOAbhcR5Lrsv1NRjOpxnxREgYhdNrGrR/b/1rp30RWoC/spCVi79NX
         UcvV88D1PaCtxC9qZQVCZfilggM6fkOPGkUEeB+JqXRBgztZTJKoQFNzcP6yusIphgZs
         b+eSUL5gmEoULK918ppPb2KV48jd8HEspbhXfCOOR88Aruf8dqHgJfXyRu+vwa9hKROU
         WvNQ==
X-Forwarded-Encrypted: i=1; AL+hErEPxCo4U1xYbiPBnIO3ngzy44qUGgIcrjr4aTOtaESBp2feIwMZL7kaUbcbL0KKuOj+UauAeGlLmahW3SqN@vger.kernel.org
X-Gm-Message-State: AB4q+uF6zL7Wc3c7cvM4VZ6eeidFV1fYzs/aYMcz5Fws2lQCeBiNAL4j
	IRCGMzDe2hLfNu7F81tejQlOZqCNFrusufFWvLXLpBRiNflaladtZDalmeM4ksBzcG8=
X-Gm-Gg: AZFdTZdnY4FXv4v5tTS8FljCNfYuB8+SHtBbSXZNd/Pa9ftp8qqPD/NtPcfPOhCVuh9
	GhLG15dKznL4gzEpLf8C4X1DeDAV55EdbQlwvpM8hT/xLg7QKwzNnKg8j/EGnCphY1+5I7iDJSc
	eBBCWsJyPbAJ5Sdp/gUm5Ks6ASktRZoIqpRyHyBm1cnx1oDXol0v5Makgo0o45NWJ/ESDPfcxxA
	qc9y9nc02TNIuaOf9quy/a48if5i1gqvo2L5yVJvL4ZPzV0ocvhvOXjpYZYyIwNlvTbo89kEleR
	fR9ObWquNvUZlmdKTj+pkf4m3GBG5On+CGmEq/yWeJNfFzuEy6Ygbja4D9U3mUYroV0oAJfPJGC
	bGR+4YSTCnK8Nrflw/Fhka+kdT5CnK8BLWjMQ+yfAAt+BN5iYpda3PPNUPwg71RnfcIfNteE7nC
	9FTi5aBcy9mgxrE6lrkh2677MookTYY+H880YcWnB/eaId5aVv/KgqNHh34yTAjStpsIPHif/hf
	czd7ewGX1cxXDayEWBiS5iOyBcgYJH+/iegX+0fFnpHbqIvUzNO1isA1mcq8D5TCfMszs5IX2Hp
	Pc8q0Wif9VSxAAPOPcEH2OuWeOtzog0f2EKcl2Hh3alaOMsM
X-Received: by 2002:a05:6214:c88:b0:924:81f0:39c3 with SMTP id 6a1803df08f44-9249fe7b624mr234067026d6.47.1798208123045;
        Fri, 25 Dec 2026 06:15:23 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:22 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] phy: qcom: qmp-combo: drop stale pipe_clk disable in qmp_combo_usb_power_on()
Date: Fri, 25 Dec 2026 09:15:06 -0500
Message-ID: <20261225141507.27527-2-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225141507.27527-1-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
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

Commit f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to
common") moved clk_prepare_enable(qmp->pipe_clk) out of
qmp_combo_usb_power_on() into qmp_combo_com_init() and its matching
clk_disable_unprepare() into qmp_combo_com_exit(), but left behind
the err_disable_pipe_clk error path in qmp_combo_usb_power_on().

If qmp_combo_usb_power_on() times out waiting for PHYSTATUS, it
disables and unprepares qmp->pipe_clk that belongs to
qmp_combo_com_init(), causing the subsequent qmp_combo_com_exit() to
trigger clk_core_disable() and clk_core_unprepare() warnings for
gcc_usb3_*_phy_pipe_clk.

Remove the stale err_disable_pipe_clk label and return ret directly.

Fixes: f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to common")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..d859557faca4 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4410,15 +4410,10 @@ static int qmp_combo_usb_power_on(struct phy *phy)
 			PHY_INIT_COMPLETE_TIMEOUT);
 	if (ret) {
 		dev_err(qmp->dev, "phy initialization timed-out\n");
-		goto err_disable_pipe_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_disable_pipe_clk:
-	clk_disable_unprepare(qmp->pipe_clk);
-
-	return ret;
 }
 
 static int qmp_combo_usb_power_off(struct phy *phy)
-- 
2.56.1

