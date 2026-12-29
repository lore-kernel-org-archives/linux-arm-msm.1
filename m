Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572202;
	b=HB1dMKcfxxIWH3jrjPwzvv3VetBcZSqLlM/V9+Q7OhR8GuMePioHkYEahiQUXIcOML+Q
	 joAIvBRRSYy92O2TS7ad1WjZNSJSiA1swFK/HQEcmetfsXocwxe4/teLCLxEqJmu+s+Ep
	 d1tXtOzXdF/eqWGE6SpK+U/NbGRYUpH6j2UVPlN35MpVssQmQLFZXJ976fV1QWjI7XeEv
	 SVbmgZbj1I0/8uzO8VFIDXa0zbStnoctYVHHinV0kvqBZ0mxFn/PbmeG58G1Gn+ST70K7
	 NvWm9abiez1xSEzE+YIJW1pn7DDP5T0svjz1QDaPk+8HlQhuwZ3txgPXBi+1diwLwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
	b=tV9jqS/PbJR8OB+iWhC2j6/PjdTPJczLPwOIiTYz2fa34ngsaUTzroPuNaEwXcoLZLw2
	 FBbXb/PewD2m/tcb0auZYSAlnNdoe1GQUucCxriy0Rs5U5/NXTGNaL4GpXGRpega/ItB0
	 tAQaDHe5cjlVu1IpRt63FtDZgOASxQY3sTT4+jWEg8+GyL/c1luCsV2LTlNBlf4zJm0N3
	 Wm7KEBnbPtN4/e2NQR/2QozW0pBx/pd0rRxorUtaHnIAD9t1t47mZFs7acDj/H0EvOg1d
	 jrKcwczWmeyzEXBb9jh68LcrUZynz3Z6zvwXitwxlP0yDIAOAQxjnDybm5E3ydfqSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24E6606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24E6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4932b13c4ccso4018215fac.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572201; x=1799177001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=b6XM1b1oCYV9QuN3mTPoYkalrJeS0M88L/xEku3y9g7lvB9WTH7RVh1pnVjo5c3Nwz
         g+q+qv/HGjzPvAQ6Sbp04COY6POgxxtQSacuRnyQWrOmqWXsQpFXO2mWHAxxY3aJQuF/
         w/BKGW+P04UgehzksghIrOD9QONjL/zklQBZ77HQgwtos8Se1CzE0r8L9gd18xSwn04N
         cNe0fy+lnGseofZ/8Y5B7PWc8SWan1/EHfRLda1KONZ7p9TUEllthLV608kXX1W2YKCg
         bS3Z3a6ZPTYwndB5obuodOh7bzxSatCNQx5iGQqOuCgQ7I4hKiAr921scyshHXfQsOLi
         Hshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572201; x=1799177001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=Y9dMEb74r+vn/07Tsv/Tg37GE6K22MKYluWPKdsipotLU34AF2NiH06x6ALRPjGOy6
         roMSY3PdumNUzV12hJF5SHoJYJwbYEbjhqfMe+BhptpM7csGxgACkBd+58zIEFkZvFCM
         dph1UUfRa0ATq6mSAI04b/QZ8Qj2BRBqS9sl6LLk5gMVN1tHig1T43lzz4+me0PLoW77
         MllrwDFBEWn9Wq419eFar7ns/D7RhByLQCCpZTw+I0QC4eEIoKT8dklun269PoStzExe
         m8y5rLxjk0mw2WrLLJV0wuHA92pMX1L271lgAuOo93m5b359zUS9YIP6LnWQUVzftCgt
         M/YQ==
X-Gm-Message-State: AB4q+uFso9JR5YJvqM840jHswsp9Wk6Wi2xAmwA9H9P4TrPTAtuGqY7x
	V+UwhZGkvJ3imS+YXKP+SX6clyfW6px0f8T/7StQ8/JeKVooZoAPsl+2
X-Gm-Gg: AZFdTZeRLtLKgcYoObEeavmCn2mAIVm843nMHmWBjSjodxZ4Kal0yCvzMCcE5TroZHH
	cZvl+U8ws3r8Yg2anZFEaLwymX2DrNdY1GV7INaYxo2jeUracpV1ZlvspK8ZshUvgIjUvyrc+Mb
	eBXaDLi2eUJYM2Rw5z2nOP89y+tueD+ol5mpm9ABjDZgU3Lu313KtYzPPOWF/W15IkijpCyCrMk
	YPg3AzrKLKo72B/v5K1lkuxvHMLEkCpHq0cXUCAJBCFWX/666zMIF4pT/mBp9GEspTTc8rA+RRA
	APi8qf3JA05Xx867MO1cWpFGcNQSERzdBbBhoRzhvpxP+hDUS9ku8c0zNOYqTeLAZob43Wd2v5Z
	XTtZH6cVAn32MRyJzR2s0bTsJgwS3NXuYMcjBFy+LcFR2UStUozV4hLlcoriHiVoUj20AUCOtQY
	iFD/2IiVzTkQ50qjzIXIOTeFXyp3CwU5T4ow5citsOiSh6IW8amVbWOaqsXNX/KMrwGehq+mVHb
	c16WTLaUFZNP8iMhCVJ/mpQ9ZX57Vkv+HozZIU1bzCp96fdz5Q/0fes6YmCuuQCZyUbjnyjFz5J
	CGMqvqjtimKln4GGZMlD7IvJdSQ6iQjKckgtDtjyAs6CTeCB2K3GRIw7b+PtDczOHmR8lAZJdb4
	45yyZXwcgmYZtaIjCTIeXxybNcgAlVGuA9gcpx6/i
X-Received: by 2002:a05:6870:16e4:b0:519:ec90:f3b7 with SMTP id 586e51a60fabf-51a7a5619e3mr19859246fac.57.1798572200557;
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767283fac.17.2026.12.29.11.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-clk@vger.kernel.org,
	bryan.odonoghue@linaro.org,
	wenmeng.liu@oss.qualcomm.com,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192318.19-1-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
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

camcc_camnoc_axi_clk_src uses clk_rcg2_ops, so it keeps its source
selected while it is disabled. Since commit e7b59e1d06fb ("media: qcom:
camss: Add support for VFE 690") the VFE code also scales "camnoc_axi"
on SC8280XP, which moves the RCG from XO to a PLL.

On a ThinkPad X13s running 7.3.11 the camera then works only once per
boot. CFG_RCGR (0xc174) reads 0x207, a PLL0 output, after the camera is
closed, and every later attempt to open it fails:

  titan_top_gdsc status stuck at 'off'
  qcom-camss ac5a000.camss: Failed to power up pipeline: -110

Use clk_rcg2_shared_ops to park the RCG on XO when it is disabled. The
register then reads 0 and the camera can be opened repeatedly.

Since commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources
by the highest rate") the VFE lowers the clock before powering off, which
hides the problem in current mainline. v7.4 and older do not have that
commit.

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Fixes: e7b59e1d06fb ("media: qcom: camss: Add support for VFE 690")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 drivers/clk/qcom/camcc-sc8280xp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/camcc-sc8280xp.c b/drivers/clk/qcom/camcc-sc8280xp.c
index e260b2983e4d..f3aa7a6b13ed 100644
--- a/drivers/clk/qcom/camcc-sc8280xp.c
+++ b/drivers/clk/qcom/camcc-sc8280xp.c
@@ -664,7 +664,7 @@ static struct clk_rcg2 camcc_camnoc_axi_clk_src = {
 		.name = "camcc_camnoc_axi_clk_src",
 		.parent_data = camcc_parent_data_2,
 		.num_parents = ARRAY_SIZE(camcc_parent_data_2),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.1

