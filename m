Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415827;
	b=osdFzuZ5cXHjpdtVMdKkejRO91enUSbBfjnmyuDBcqHBIB4grA+K4grP3TXwUcUvOl+6
	 2ctRCX/fL1WSEujJoWsOmLXgq5D5PrEXIB3c3UTq/YEqYHOaBEhhvxCOXDux2G3IUMF7r
	 nV/hIbx/T6FCi6XkG+Trr5D4iMUddzTUFgZiMQy65Azpi87hR65pwngcWNpSDehgGnLOC
	 pUaT+10voUrq2Fh1EgSkJd3dsF2czprVdtnSHPrExGXMF8F5FA//pQ6bwyWWI/RMDQ8ry
	 b/WB9608nbJyhfTSO0Eo8Ilq5slURZ56QgI3dFv7G8oqGPPBwVSlCJcuPYDHllYWA7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
	b=oQxomxjXLiw4Hnd/vi5LDCFr72D7X3wrisQ6LgrQp/PyweroSdFMadJoGd/pxINME70u
	 3WVhcRR0W82X+YFExebbnvrW06l3ZSrMuMqmcyhlfeW8PaV8vW2qy3uqDEApLi1KoP+ix
	 UGWfsQzDnE9aglKgNgmRCIuzMuAssxqubh8fUwHtCisXiz/PZqgwDId9D9a1m//QrLeD0
	 Y0DZXrRszIwi5GU5uhZgWrbwzVADjuPBQz/oUtioGP8ZGhLApyC0tnJuqopQzK9qLkDnh
	 +7ZMWnYQCTn0XGuxgh4lKhWkNtYD7NPjC57K9ndgpNU/uwWn2zR/aGLwK/ZuwbzBtqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzbot7l3;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8764606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 20:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8764606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzbot7l3
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso1764750eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 12:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415826; x=1797020626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=dzbot7l39lrMRkxFGPzOsT3YtaS06Mhb2a/xdy4MDPGBuBft/2/JgiPEU0jNSsDjnJ
         iJ/zbTnVMx7lxQsqDDxxD6M+EU6g1AcAThmnqTII+uLXOlJTnlvw8bkvwe6ifWOo9xnJ
         Q9qr4oLlN7khauKhzE+kpsgj/Eatvg1r84NUbHiBHRD6M8WK4sVeEzWb47ciou5Ck3qU
         VcGrzA0HqL3n9zGIeUmnpFvDI3yn+pmRsYzhmNzgNveRqY0P1re0WlAUmOsAHd5vN4NB
         BGeYYVOhfqs6i+GlCXPHzkCo2ggWSRjfGiERIF0KXLgcTkz9YQ9BNugaaqnAqM1RfjJR
         Q/dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415826; x=1797020626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=h2pSTgodo5BICef8jckB2zuCAM5LltHk3lykRPgpE2vQhPM9dd08NrgVOqIfkJpZl0
         J5oxaiJuQ+oLKJ3+LKJNDAt5mmmpwG3z0Nywsve1wG5PdTHD1O7fg3W+Fzl7XkrlFcr/
         T+m/z268DqRxpbTRbHgIM5RsuTv7f9KIwPbvTd3zCvcu776ngOCiEdt4I+0dHPZ4eOQF
         rDQuI0GqwQJnJYh6474f3d20WJpTZVlZY+tIk1kR//RBBZxuXrme7TfFMdXdXRZTuKlw
         jsW6WrT9jBHZPG0sg5YXqBTDCR2tCnPuF6cf8cOmXCbLSEgzLZfESD/fouUG4YDWjuAO
         0igw==
X-Forwarded-Encrypted: i=1; AL+hErHJyuGAyWAGk6hecESHVU6F0x/vXqva8tz5ylaWG7R/83Oz48ZHKF6yysu0zc3Z0useYvJmqpfjZuLxNxJN@vger.kernel.org
X-Gm-Message-State: AB4q+uFvlfHIHnvNTAnh4zwsm1JoNLpdaepAFBvv8Fo02NCWZaOEQg+v
	K57QlQpI9QD2MtZgCOac9XNojMVieEt/HXlCsj/c5tVRq7KfMzho8j2c
X-Gm-Gg: AZFdTZd4BtXyM/+tAdjEXdpx3/Sj1j+ff43cgqyYTfY1EE0Sw6fbpREVzCjFjPqaT8V
	a7dtRJbpqeLSl9ImlXv9+1d9hgGtNt723rWVtW05kh32xkvP0Yvu8OtM+V+uFd8LyKXJHmVve/3
	0wJlfp7uxXvTAzHiCB5BkfU3P6LWBIGWKn1BFAIqOxa1cbTYl4m95jjuKY75keLv5q7v7yTSdfc
	nePaiSWI9vUY7vhR01XOKfMKSfh0V+k4eYBGEQaZ6a9z/9TA+0vq8ybkWZFzYii/d4YpsNt995m
	pdEokNrW0L0J1xWq8Cb6GvASBACU8WFiPrdp81JAFIymPRNyFuzWVoD1AcZqPNZVJziUJKicipl
	+iarapqENw3J5jimhB8tvW8gA9MmWz4MrlGn7S0S3xTEEIMkb7vK/HkVo267lUCeIn9zarXSQKJ
	XIwhC2PtE8FDg4Lioxm+xYUS/u7lHksHD6b1GbwjMAzxZP//4AHVKFXJeZXSqPPR1syMSM5KD3p
	ub15hRAHdivrsJehnigFk2lAZOn/j13DL28FVA4HfiTdgY/3+tQV+/secfNJpcvHUq9zawf5s4M
	P+0Vsz0nFwZQbw8LnU4QYkqNzu454EkE9RlH
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr3754582eec.22.1796415825543;
        Fri, 04 Dec 2026 12:23:45 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm11037749eec.25.2026.12.04.12.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:23:44 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
Date: Sat,  5 Dec 2026 05:23:41 +0900
Message-ID: <20261204202341.1456-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
device is created for it. Boards whose firmware allows the access can
set it to "okay".

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Changes in v2:
- Mark the node as failed instead of setting arm,primecell-periphid to
  0x000f0e00, the ID that commit c8ea5f41b421 keeps out of the TPDM
  match (Sashiko)
- Drop the dt-bindings patch, no longer needed
- Link to v1: https://lore.kernel.org/all/20261203145953.1889-1-26rote@gmail.com/

 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..aa42f236a6926 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4768,6 +4768,8 @@ tpdm@10003000 {
 
 			qcom,cmb-element-bits = <32>;
 
+			status = "fail";
+
 			out-ports {
 				port {
 					tpdm_dcc_out: endpoint {

base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0

